package main

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"github.com/jackc/pgx/v5/pgxpool"
	"log"
	"net/http"
	"net/netip"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/GammaYoshimura/amino/backend/internal/auth"
	"github.com/GammaYoshimura/amino/backend/internal/chat"
	"github.com/GammaYoshimura/amino/backend/internal/checkin"
	"github.com/GammaYoshimura/amino/backend/internal/community"
	"github.com/GammaYoshimura/amino/backend/internal/database"
)

// Nginx terminates TLS. Never expose the application listener directly.
func server(addr string, ping func(context.Context) error, pool *pgxpool.Pool) (*http.Server, error) {
	if addr == "" {
		addr = "127.0.0.1:8080"
	}
	ap, err := netip.ParseAddrPort(addr)
	if err != nil || !ap.Addr().IsLoopback() || ap.Port() == 0 || ap.Addr().Zone() != "" {
		return nil, errors.New("AMINO_ADDR must specify a loopback IP and a nonzero port")
	}
	mux := http.NewServeMux()
	service := auth.New(pool)
	community.Register(mux, pool, service.Authenticate)
	chat.Register(mux, pool, service.Authenticate)
	checkin.Register(mux, pool, service.Authenticate)
	mux.HandleFunc("POST /auth/register", service.Register)
	mux.HandleFunc("POST /auth/login", service.Login)
	mux.Handle("POST /auth/logout", service.Authenticate(http.HandlerFunc(service.Logout)))
	mux.Handle("PATCH /auth/profile", service.Authenticate(http.HandlerFunc(service.UpdateProfile)))
	mux.Handle("GET /v1/sessions", service.Authenticate(http.HandlerFunc(service.ListSessions)))
	mux.Handle("POST /v1/sessions", service.Authenticate(http.HandlerFunc(service.Revoke)))
	mux.Handle("GET /auth/me", service.Authenticate(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		_ = json.NewEncoder(w).Encode(auth.Current(r))
	})))
	mux.HandleFunc("GET /health", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Cache-Control", "no-store")
		if ping == nil || ping(r.Context()) != nil {
			http.Error(w, "unavailable", http.StatusServiceUnavailable)
			return
		}
		w.WriteHeader(http.StatusOK)
		_, _ = w.Write([]byte("ok\n"))
	})
	return &http.Server{
		Addr:              ap.String(),
		Handler:           mux,
		ReadHeaderTimeout: 5 * time.Second,
		ReadTimeout:       15 * time.Second,
		WriteTimeout:      15 * time.Second,
		IdleTimeout:       60 * time.Second,
		MaxHeaderBytes:    16 << 10,
	}, nil
}

func run(ctx context.Context, srv *http.Server) error {
	stopped := make(chan error, 1)
	go func() { stopped <- srv.ListenAndServe() }()
	select {
	case err := <-stopped:
		return err
	case <-ctx.Done():
		grace, cancel := context.WithTimeout(context.Background(), 10*time.Second)
		defer cancel()
		if err := srv.Shutdown(grace); err != nil {
			return fmt.Errorf("shutdown: %w", err)
		}
		if err := <-stopped; !errors.Is(err, http.ErrServerClosed) {
			return err
		}
		return nil
	}
}

func main() {
	pool, err := database.Open(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	defer pool.Close()
	srv, err := server(os.Getenv("AMINO_ADDR"), func(ctx context.Context) error { return database.Ping(ctx, pool) }, pool)
	if err != nil {
		log.Fatal(err)
	}
	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()
	if err := run(ctx, srv); err != nil {
		log.Fatal(err)
	}
}
