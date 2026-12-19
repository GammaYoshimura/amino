package community

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"strings"
	"time"

	"github.com/GammaYoshimura/amino/backend/internal/auth"
	"github.com/jackc/pgx/v5"
)

var errDeletePostUnavailable = errors.New("post unavailable")
var errDeletePostKeyConflict = errors.New("post deletion key reused")

type deletePostInput struct {
	PostID string `json:"post_id"`
}

func parseDeletePost(w http.ResponseWriter, r *http.Request) (deletePostInput, string, bool) {
	var input deletePostInput
	if !strings.HasPrefix(strings.ToLower(r.Header.Get("Content-Type")), "application/json") {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return input, "", false
	}
	r.Body = http.MaxBytesReader(w, r.Body, 2048)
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
	input.PostID = strings.ToLower(strings.TrimSpace(input.PostID))
	key := strings.ToLower(strings.TrimSpace(r.Header.Get("Idempotency-Key")))
	if !requestKeyPattern.MatchString(input.PostID) || !requestKeyPattern.MatchString(key) {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return deletePostInput{}, "", false
	}
	return input, key, true
}

func (s *Service) deletePost(ctx context.Context, postID, authorID, requestKey string) error {
	tx, err := s.DB.BeginTx(ctx, pgx.TxOptions{})
	if err != nil {
		return err
	}
	defer func() { _ = tx.Rollback(ctx) }()
	requestHash := sha256.Sum256([]byte("delete-post\x00" + postID))
	var existingPost string
	var existingHash []byte
	err = tx.QueryRow(ctx, "SELECT post_id,request_hash FROM post_delete_requests WHERE author_id=$1::uuid AND request_key=$2::uuid", authorID, requestKey).Scan(&existingPost, &existingHash)
	if err == nil {
		if existingPost != postID || !bytes.Equal(existingHash, requestHash[:]) {
			return errDeletePostKeyConflict
		}
		if err = tx.Commit(ctx); err != nil {
			return err
		}
		return nil
	}
	if !errors.Is(err, pgx.ErrNoRows) {
		return err
	}
	var id string
	if err = tx.QueryRow(ctx, "SELECT id FROM posts WHERE id=$1::uuid AND author_id=$2::uuid FOR UPDATE", postID, authorID).Scan(&id); err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			return errDeletePostUnavailable
		}
		return err
	}
	err = tx.QueryRow(ctx, "SELECT post_id,request_hash FROM post_delete_requests WHERE author_id=$1::uuid AND request_key=$2::uuid", authorID, requestKey).Scan(&existingPost, &existingHash)
	if err == nil {
		if existingPost != postID || !bytes.Equal(existingHash, requestHash[:]) {
			return errDeletePostKeyConflict
		}
		if err = tx.Commit(ctx); err != nil {
			return err
		}
		return nil
	}
	if !errors.Is(err, pgx.ErrNoRows) {
		return err
	}
	_, err = tx.Exec(ctx, "UPDATE posts SET deleted_at=COALESCE(deleted_at,now()) WHERE id=$1::uuid AND author_id=$2::uuid", postID, authorID)
	if err != nil {
		return err
	}
	_, err = tx.Exec(ctx, "INSERT INTO post_delete_requests(author_id,request_key,post_id,request_hash) VALUES($1::uuid,$2::uuid,$3::uuid,$4)", authorID, requestKey, postID, requestHash[:])
	if err != nil {
		return err
	}
	return tx.Commit(ctx)
}

func (s *Service) handleDeletePost(w http.ResponseWriter, r *http.Request) {
	input, requestKey, ok := parseDeletePost(w, r)
	if !ok {
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 5*time.Second)
	defer cancel()
	err := s.deletePost(ctx, input.PostID, auth.Current(r).ID, requestKey)
	if errors.Is(err, errDeletePostUnavailable) {
		http.Error(w, "unavailable", http.StatusNotFound)
		return
	}
	if errors.Is(err, errDeletePostKeyConflict) {
		http.Error(w, "delete conflict", http.StatusConflict)
		return
	}
	if err != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	w.WriteHeader(http.StatusNoContent)
}
