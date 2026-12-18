package auth

import (
	"context"
	"crypto/rand"
	"crypto/sha256"
	"encoding/base64"
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"net/mail"
	"regexp"
	"strings"
	"sync"
	"time"

	"github.com/GammaYoshimura/amino/backend/internal/password"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgconn"
	"github.com/jackc/pgx/v5/pgxpool"
)

type Service struct {
	DB     *pgxpool.Pool
	mu     sync.Mutex
	limit  map[string]window
	slots  chan struct{}
	global window
}
type window struct {
	start time.Time
	count int
}

var errSessionUnavailable = errors.New("session unavailable")

func New(db *pgxpool.Pool) *Service {
	return &Service{DB: db, limit: make(map[string]window), slots: make(chan struct{}, 2)}
}

type credentials struct {
	Email    string `json:"email"`
	Password string `json:"password"`
}

var sessionIDPattern = regexp.MustCompile(`(?i)^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$`)

type revokeSessionInput struct {
	SessionID string `json:"session_id"`
}

func parseRevokeSession(w http.ResponseWriter, r *http.Request) (string, bool) {
	if !strings.HasPrefix(strings.ToLower(r.Header.Get("Content-Type")), "application/json") {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return "", false
	}
	r.Body = http.MaxBytesReader(w, r.Body, 2048)
	d := json.NewDecoder(r.Body)
	d.DisallowUnknownFields()
	var input revokeSessionInput
	if d.Decode(&input) != nil {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return "", false
	}
	var extra any
	if d.Decode(&extra) != io.EOF {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return "", false
	}
	input.SessionID = strings.ToLower(strings.TrimSpace(input.SessionID))
	if !sessionIDPattern.MatchString(input.SessionID) {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return "", false
	}
	return input.SessionID, true
}

func parse(w http.ResponseWriter, r *http.Request) (credentials, bool) {
	var c credentials
	if !strings.HasPrefix(strings.ToLower(r.Header.Get("Content-Type")), "application/json") {
		http.Error(w, "invalid request", 400)
		return c, false
	}
	r.Body = http.MaxBytesReader(w, r.Body, 4096)
	d := json.NewDecoder(r.Body)
	d.DisallowUnknownFields()
	if d.Decode(&c) != nil {
		http.Error(w, "invalid request", 400)
		return c, false
	}
	var extra any
	if d.Decode(&extra) != io.EOF {
		http.Error(w, "invalid request", 400)
		return c, false
	}
	c.Email = strings.ToLower(strings.TrimSpace(c.Email))
	a, err := mail.ParseAddress(c.Email)
	if err != nil || a.Address != c.Email || len(c.Email) > 254 || len(c.Password) < 12 || len(c.Password) > 1024 {
		http.Error(w, "invalid request", 400)
		return c, false
	}
	return c, true
}
func (s *Service) permit(email string) bool {
	s.mu.Lock()
	defer s.mu.Unlock()
	now := time.Now()
	if now.Sub(s.global.start) >= time.Minute {
		s.global = window{start: now}
	}
	if s.global.count >= 60 {
		return false
	}
	s.global.count++
	v := s.limit[email]
	if now.Sub(v.start) >= time.Minute {
		v = window{start: now}
	}
	if v.count >= 5 {
		return false
	}
	v.count++
	s.limit[email] = v
	if len(s.limit) > 10000 {
		for k, x := range s.limit {
			if now.Sub(x.start) >= time.Minute {
				delete(s.limit, k)
			}
		}
		if len(s.limit) > 10000 {
			s.limit = make(map[string]window)
		}
	}
	return true
}
func token() (string, []byte, error) {
	raw := make([]byte, 32)
	if _, err := rand.Read(raw); err != nil {
		return "", nil, err
	}
	hash := sha256.Sum256(raw)
	return base64.RawURLEncoding.EncodeToString(raw), hash[:], nil
}
func setSession(w http.ResponseWriter, raw string) {
	http.SetCookie(w, &http.Cookie{Name: "__Host-amino", Value: raw, Path: "/", Secure: true, HttpOnly: true, SameSite: http.SameSiteStrictMode, MaxAge: 60 * 60 * 24 * 30})
}
func deviceLabel(r *http.Request) string {
	switch r.Header.Get("X-Client-Platform") {
	case "Android", "iOS", "Web", "Desktop":
		return r.Header.Get("X-Client-Platform")
	default:
		return "Other"
	}
}

func (s *Service) createSession(ctx context.Context, id, device string) (string, error) {
	raw, hash, err := token()
	if err != nil {
		return "", err
	}
	_, err = s.DB.Exec(ctx, "INSERT INTO sessions(token_hash,account_id,expires_at,device_label) VALUES($1,$2::uuid,now()+interval '30 days',$3)", hash, id, device)
	return raw, err
}

func (s *Service) revokeSession(ctx context.Context, accountID, sessionID string) error {
	var id string
	if err := s.DB.QueryRow(ctx, "UPDATE sessions SET revoked_at=COALESCE(revoked_at,now()) WHERE account_id=$1::uuid AND id=$2::uuid RETURNING id", accountID, sessionID).Scan(&id); err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			return errSessionUnavailable
		}
		return err
	}
	return nil
}

func (s *Service) ListSessions(w http.ResponseWriter, r *http.Request) {
	identity := Current(r)
	ctx, cancel := context.WithTimeout(r.Context(), 3*time.Second)
	defer cancel()
	rows, err := s.DB.Query(ctx, "SELECT id,device_label,created_at,expires_at,id=$2::uuid FROM sessions WHERE account_id=$1::uuid AND revoked_at IS NULL AND expires_at>now() ORDER BY created_at DESC,id DESC LIMIT 20", identity.ID, identity.SessionID)
	if err != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	defer rows.Close()
	type sessionItem struct {
		ID        string    `json:"id"`
		Device    string    `json:"device"`
		CreatedAt time.Time `json:"created_at"`
		ExpiresAt time.Time `json:"expires_at"`
		Current   bool      `json:"current"`
	}
	items := make([]sessionItem, 0)
	for rows.Next() {
		var item sessionItem
		if rows.Scan(&item.ID, &item.Device, &item.CreatedAt, &item.ExpiresAt, &item.Current) != nil {
			http.Error(w, "unavailable", http.StatusServiceUnavailable)
			return
		}
		items = append(items, item)
	}
	if rows.Err() != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	_ = json.NewEncoder(w).Encode(items)
}

func (s *Service) Revoke(w http.ResponseWriter, r *http.Request) {
	sessionID, ok := parseRevokeSession(w, r)
	if !ok {
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 3*time.Second)
	defer cancel()
	err := s.revokeSession(ctx, Current(r).ID, sessionID)
	if errors.Is(err, errSessionUnavailable) {
		http.Error(w, "unavailable", http.StatusNotFound)
		return
	}
	if err != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	if sessionID == Current(r).SessionID {
		clearSessionCookie(w)
	}
	w.WriteHeader(http.StatusNoContent)
}

func clearSessionCookie(w http.ResponseWriter) {
	http.SetCookie(w, &http.Cookie{Name: "__Host-amino", Value: "", Path: "/", Secure: true, HttpOnly: true, SameSite: http.SameSiteStrictMode, MaxAge: -1})
}
func (s *Service) Register(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Cache-Control", "no-store")
	c, ok := parse(w, r)
	if !ok {
		return
	}
	if !s.permit(c.Email) {
		http.Error(w, "try later", 429)
		return
	}
	select {
	case s.slots <- struct{}{}:
		defer func() { <-s.slots }()
	default:
		http.Error(w, "try later", 429)
		return
	}
	hash, err := password.Hash(c.Password)
	if err != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 5*time.Second)
	defer cancel()
	_, err = s.DB.Exec(ctx, "INSERT INTO accounts(id,email,password_hash) VALUES(gen_random_uuid(),$1,$2)", c.Email, hash)
	if err != nil {
		var pe *pgconn.PgError
		if errors.As(err, &pe) && pe.Code == "23505" {
			http.Error(w, "account already exists", 409)
			return
		}
		http.Error(w, "unavailable", 503)
		return
	}
	var id string
	if err = s.DB.QueryRow(ctx, "SELECT id FROM accounts WHERE email=$1", c.Email).Scan(&id); err != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	raw, err := s.createSession(ctx, id, deviceLabel(r))
	if err != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	setSession(w, raw)
	w.WriteHeader(http.StatusCreated)
}

func (s *Service) Login(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Cache-Control", "no-store")
	c, ok := parse(w, r)
	if !ok {
		return
	}
	if !s.permit(c.Email) {
		http.Error(w, "try later", 429)
		return
	}
	select {
	case s.slots <- struct{}{}:
		defer func() { <-s.slots }()
	default:
		http.Error(w, "try later", 429)
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 5*time.Second)
	defer cancel()
	var id, encoded string
	err := s.DB.QueryRow(ctx, "SELECT id,password_hash FROM accounts WHERE email=$1", c.Email).Scan(&id, &encoded)
	if err != nil || !password.Verify(c.Password, encoded) {
		http.Error(w, "invalid credentials", 401)
		return
	}
	raw, err := s.createSession(ctx, id, deviceLabel(r))
	if err != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	setSession(w, raw)
	w.WriteHeader(http.StatusNoContent)
}
func (s *Service) Authenticate(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Cache-Control", "no-store")
		c, err := r.Cookie("__Host-amino")
		if err != nil {
			http.Error(w, "unauthorized", 401)
			return
		}
		raw, err := base64.RawURLEncoding.Strict().DecodeString(c.Value)
		if err != nil || len(raw) != 32 {
			http.Error(w, "unauthorized", 401)
			return
		}
		h := sha256.Sum256(raw)
		ctx, cancel := context.WithTimeout(r.Context(), 3*time.Second)
		defer cancel()
		var id, email, displayName, sessionID string
		err = s.DB.QueryRow(ctx, "SELECT a.id,a.email,a.display_name,s.id FROM sessions s JOIN accounts a ON a.id=s.account_id WHERE s.token_hash=$1 AND s.revoked_at IS NULL AND s.expires_at>now()", h[:]).Scan(&id, &email, &displayName, &sessionID)
		if err != nil {
			http.Error(w, "unauthorized", 401)
			return
		}
		var sessionHash [32]byte
		copy(sessionHash[:], h[:])
		next.ServeHTTP(w, r.WithContext(context.WithValue(r.Context(), identityKey{}, Identity{ID: id, Email: email, DisplayName: displayName, SessionID: sessionID, SessionHash: sessionHash})))
	})
}

type identityKey struct{}
type Identity struct {
	ID          string
	Email       string
	DisplayName string
	SessionID   string
	SessionHash [32]byte
}

func Current(r *http.Request) Identity { v, _ := r.Context().Value(identityKey{}).(Identity); return v }
func (s *Service) Logout(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Cache-Control", "no-store")
	c, err := r.Cookie("__Host-amino")
	if err == nil {
		if raw, e := base64.RawURLEncoding.Strict().DecodeString(c.Value); e == nil && len(raw) == 32 {
			h := sha256.Sum256(raw)
			ctx, cancel := context.WithTimeout(r.Context(), 3*time.Second)
			defer cancel()
			_, _ = s.DB.Exec(ctx, "UPDATE sessions SET revoked_at=now() WHERE token_hash=$1 AND revoked_at IS NULL", h[:])
		}
	}
	clearSessionCookie(w)
	w.WriteHeader(http.StatusNoContent)
}
