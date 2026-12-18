package main

import (
	"net/http"
	"net/http/httptest"
	"testing"
)

func TestServer(t *testing.T) {
	for input, want := range map[string]string{
		"": "127.0.0.1:8080", "127.0.0.1:8765": "127.0.0.1:8765", "[::1]:8000": "[::1]:8000",
	} {
		srv, err := server(input)
		if err != nil || srv.Addr != want {
			t.Fatalf("address %q: %v", input, err)
		}
		rec := httptest.NewRecorder()
		srv.Handler.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/private", nil))
		if rec.Code != http.StatusNotFound {
			t.Fatal("unexpected exposed route")
		}
	}
}

func TestRejectInvalidListeners(t *testing.T) {
	for _, addr := range []string{":80", "0.0.0.0:80", "[::]:8080", "127.0.0.1:0", "localhost:8080", "192.0.2.1:80", "127.0.0.1:70000"} {
		if _, err := server(addr); err == nil {
			t.Errorf("accepted %q", addr)
		}
	}
}
