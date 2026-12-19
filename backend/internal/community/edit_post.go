package community

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"strconv"
	"strings"
	"time"
	"unicode/utf8"

	"github.com/GammaYoshimura/amino/backend/internal/auth"
	"github.com/jackc/pgx/v5"
)

var errPostUnavailable = errors.New("post unavailable")
var errPostVersion = errors.New("post version conflict")
var errPostEditKeyConflict = errors.New("post edit key reused")

type editPostInput struct {
	Title   string `json:"title"`
	Body    string `json:"body"`
	Version int    `json:"version"`
}

func parseEditPost(w http.ResponseWriter, r *http.Request) (editPostInput, string, bool) {
	var input editPostInput
	if !strings.HasPrefix(strings.ToLower(r.Header.Get("Content-Type")), "application/json") {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return input, "", false
	}
	r.Body = http.MaxBytesReader(w, r.Body, 65536)
	decoder := json.NewDecoder(r.Body)
	decoder.DisallowUnknownFields()
	if decoder.Decode(&input) != nil {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return input, "", false
	}
	var extra any
	if decoder.Decode(&extra) != io.EOF {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return input, "", false
	}
	input.Title = strings.TrimSpace(input.Title)
	input.Body = strings.TrimSpace(input.Body)
	key := strings.ToLower(strings.TrimSpace(r.Header.Get("Idempotency-Key")))
	if utf8.RuneCountInString(input.Title) < 1 || utf8.RuneCountInString(input.Title) > 120 || utf8.RuneCountInString(input.Body) < 1 || utf8.RuneCountInString(input.Body) > 12000 || input.Version < 1 || !requestKeyPattern.MatchString(key) {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return editPostInput{}, "", false
	}
	return input, key, true
}

func (s *Service) editPost(ctx context.Context, postID, authorID string, input editPostInput, requestKey string) (int, time.Time, error) {
	tx, err := s.DB.BeginTx(ctx, pgx.TxOptions{})
	if err != nil {
		return 0, time.Time{}, err
	}
	defer func() { _ = tx.Rollback(ctx) }()
	requestHash := sha256.Sum256([]byte(postID + "\x00" + input.Title + "\x00" + input.Body + "\x00" + strconv.Itoa(input.Version)))
	var existingHash []byte
	var previousVersion int
	var previousEditedAt time.Time
	err = tx.QueryRow(ctx, "SELECT request_hash,resulting_version,resulting_edited_at FROM post_edit_requests WHERE post_id=$1::uuid AND author_id=$2::uuid AND request_key=$3::uuid", postID, authorID, requestKey).Scan(&existingHash, &previousVersion, &previousEditedAt)
	if err == nil {
		if !bytes.Equal(existingHash, requestHash[:]) {
			return 0, time.Time{}, errPostEditKeyConflict
		}
		if err = tx.Commit(ctx); err != nil {
			return 0, time.Time{}, err
		}
		return previousVersion, previousEditedAt, nil
	}
	if !errors.Is(err, pgx.ErrNoRows) {
		return 0, time.Time{}, err
	}
	var communityID string
	var currentVersion int
	err = tx.QueryRow(ctx, "SELECT p.community_id,p.version FROM posts p JOIN memberships m ON m.community_id=p.community_id AND m.account_id=$2::uuid WHERE p.id=$1::uuid AND p.author_id=$2::uuid AND p.deleted_at IS NULL FOR UPDATE OF p", postID, authorID).Scan(&communityID, &currentVersion)
	if errors.Is(err, pgx.ErrNoRows) {
		return 0, time.Time{}, errPostUnavailable
	}
	if err != nil {
		return 0, time.Time{}, err
	}
	if currentVersion != input.Version {
		err = tx.QueryRow(ctx, "SELECT request_hash,resulting_version,resulting_edited_at FROM post_edit_requests WHERE post_id=$1::uuid AND author_id=$2::uuid AND request_key=$3::uuid", postID, authorID, requestKey).Scan(&existingHash, &previousVersion, &previousEditedAt)
		if err == nil {
			if !bytes.Equal(existingHash, requestHash[:]) {
				return 0, time.Time{}, errPostEditKeyConflict
			}
			if err = tx.Commit(ctx); err != nil {
				return 0, time.Time{}, err
			}
			return previousVersion, previousEditedAt, nil
		}
		if !errors.Is(err, pgx.ErrNoRows) {
			return 0, time.Time{}, err
		}
		return 0, time.Time{}, errPostVersion
	}
	var version int
	var editedAt time.Time
	err = tx.QueryRow(ctx, "UPDATE posts SET title=$3,body=$4,version=version+1,edited_at=now() WHERE id=$1::uuid AND author_id=$2::uuid AND version=$5 RETURNING version,edited_at", postID, authorID, input.Title, input.Body, input.Version).Scan(&version, &editedAt)
	if err != nil {
		return 0, time.Time{}, err
	}
	_, err = tx.Exec(ctx, "INSERT INTO post_edit_requests(post_id,author_id,request_key,request_hash,resulting_version,resulting_edited_at) VALUES($1::uuid,$2::uuid,$3::uuid,$4,$5,$6)", postID, authorID, requestKey, requestHash[:], version, editedAt)
	if err != nil {
		return 0, time.Time{}, err
	}
	if err = tx.Commit(ctx); err != nil {
		return 0, time.Time{}, err
	}
	return version, editedAt, nil
}

func (s *Service) handleEditPost(w http.ResponseWriter, r *http.Request) {
	input, requestKey, ok := parseEditPost(w, r)
	if !ok {
		return
	}
	postID := strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	if !requestKeyPattern.MatchString(postID) {
		http.Error(w, "unavailable", http.StatusNotFound)
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 5*time.Second)
	defer cancel()
	version, editedAt, err := s.editPost(ctx, postID, auth.Current(r).ID, input, requestKey)
	if errors.Is(err, errPostUnavailable) {
		http.Error(w, "unavailable", http.StatusNotFound)
		return
	}
	if errors.Is(err, errPostVersion) || errors.Is(err, errPostEditKeyConflict) {
		http.Error(w, "edit conflict", http.StatusConflict)
		return
	}
	if err != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	out(w, map[string]any{"id": postID, "version": version, "edited_at": editedAt})
}
