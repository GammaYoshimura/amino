package community

import (
	"encoding/json"
	"io"
	"net/http"
	"strings"
)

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
