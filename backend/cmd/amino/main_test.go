package main

import (
	"context"
	"errors"
	"net/http"
	"net/http/httptest"
	"testing"
)

func TestServer(t *testing.T) {
	for input, want := range map[string]string{
		"": "127.0.0.1:8080", "127.0.0.1:8765": "127.0.0.1:8765", "[::1]:8000": "[::1]:8000",
	} {
		srv, err := server(input, nil, nil)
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
		if _, err := server(addr, nil, nil); err == nil {
			t.Errorf("accepted %q", addr)
		}
	}
}

func TestHealth(t *testing.T) {
	for _, tc := range []struct {
		err    error
		status int
	}{{nil, 200}, {errors.New("secret"), 503}} {
		srv, err := server("", func(context.Context) error { return tc.err }, nil)
		if err != nil {
			t.Fatal(err)
		}
		rec := httptest.NewRecorder()
		srv.Handler.ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/health", nil))
		if rec.Code != tc.status || rec.Header().Get("Cache-Control") != "no-store" {
			t.Fatalf("status: %d", rec.Code)
		}
		if tc.err != nil && rec.Body.String() != "unavailable\n" {
			t.Fatal("internal error leaked")
		}
	}
}
