package community

import (
	"context"
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"strings"
	"time"
	"unicode/utf8"

	"github.com/jackc/pgx/v5"
)

var errPostUnavailable = errors.New("post unavailable")
var errPostVersion = errors.New("post version conflict")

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

func (s *Service) editPost(ctx context.Context, postID, authorID string, input editPostInput) (int, time.Time, error) {
	tx, err := s.DB.BeginTx(ctx, pgx.TxOptions{})
	if err != nil {
		return 0, time.Time{}, err
	}
	defer func() { _ = tx.Rollback(ctx) }()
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
		return 0, time.Time{}, errPostVersion
	}
	var version int
	var editedAt time.Time
	err = tx.QueryRow(ctx, "UPDATE posts SET title=$3,body=$4,version=version+1,edited_at=now() WHERE id=$1::uuid AND author_id=$2::uuid AND version=$5 RETURNING version,edited_at", postID, authorID, input.Title, input.Body, input.Version).Scan(&version, &editedAt)
	if err != nil {
		return 0, time.Time{}, err
	}
	if err = tx.Commit(ctx); err != nil {
		return 0, time.Time{}, err
	}
	return version, editedAt, nil
}
