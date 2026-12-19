package community

import (
	"encoding/json"
	"io"
	"net/http"
	"strings"
	"unicode/utf8"
)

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
