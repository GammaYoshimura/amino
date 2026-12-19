package community

import (
	"context"
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"strings"

	"github.com/jackc/pgx/v5"
)

var errDeletePostUnavailable = errors.New("post unavailable")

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

func (s *Service) deletePost(ctx context.Context, postID, authorID string) error {
	tx, err := s.DB.BeginTx(ctx, pgx.TxOptions{})
	if err != nil {
		return err
	}
	defer func() { _ = tx.Rollback(ctx) }()
	var id string
	if err = tx.QueryRow(ctx, "SELECT id FROM posts WHERE id=$1::uuid AND author_id=$2::uuid AND deleted_at IS NULL FOR UPDATE", postID, authorID).Scan(&id); err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			return errDeletePostUnavailable
		}
		return err
	}
	_, err = tx.Exec(ctx, "UPDATE posts SET deleted_at=now() WHERE id=$1::uuid AND author_id=$2::uuid AND deleted_at IS NULL", postID, authorID)
	if err != nil {
		return err
	}
	return tx.Commit(ctx)
}
