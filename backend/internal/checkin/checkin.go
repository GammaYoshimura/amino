package checkin

import (
	"context"
	"encoding/json"
	"net/http"
	"time"

	"github.com/GammaYoshimura/amino/backend/internal/auth"
	"github.com/jackc/pgx/v5/pgxpool"
)

type Service struct{ db *pgxpool.Pool }

type state struct {
	Today        string   `json:"today"`
	CheckedIn    bool     `json:"checked_in"`
	Streak       int      `json:"streak"`
	Achievements []string `json:"achievements"`
}

func Register(m *http.ServeMux, db *pgxpool.Pool, authenticated func(http.Handler) http.Handler) {
	s := &Service{db: db}
	m.Handle("GET /v1/checkin", authenticated(http.HandlerFunc(s.get)))
	m.Handle("POST /v1/checkin", authenticated(http.HandlerFunc(s.claim)))
}

func (s *Service) get(w http.ResponseWriter, r *http.Request) {
	result, err := s.read(r.Context(), auth.Current(r).ID)
	if err != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	_ = json.NewEncoder(w).Encode(result)
}

func (s *Service) claim(w http.ResponseWriter, r *http.Request) {
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	_, err := s.db.Exec(ctx, "INSERT INTO daily_checkins(account_id) VALUES($1::uuid) ON CONFLICT DO NOTHING", auth.Current(r).ID)
	if err != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	result, err := s.read(ctx, auth.Current(r).ID)
	if err != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	if result.Streak >= 7 {
		_, err = s.db.Exec(ctx, "INSERT INTO account_achievements(account_id,achievement_code) VALUES($1::uuid,'seven_day_checkin') ON CONFLICT DO NOTHING", auth.Current(r).ID)
		if err != nil {
			http.Error(w, "unavailable", http.StatusServiceUnavailable)
			return
		}
		result, err = s.read(ctx, auth.Current(r).ID)
		if err != nil {
			http.Error(w, "unavailable", http.StatusServiceUnavailable)
			return
		}
	}
	w.Header().Set("Content-Type", "application/json")
	_ = json.NewEncoder(w).Encode(result)
}

func (s *Service) read(parent context.Context, accountID string) (state, error) {
	ctx, cancel := context.WithTimeout(parent, 4*time.Second)
	defer cancel()
	var result state
	var today time.Time
	if err := s.db.QueryRow(ctx, "SELECT CURRENT_DATE").Scan(&today); err != nil {
		return result, err
	}
	result.Today = today.Format("2006-01-02")
	rows, err := s.db.Query(ctx, "SELECT checkin_date FROM daily_checkins WHERE account_id=$1::uuid AND checkin_date >= CURRENT_DATE-366 ORDER BY checkin_date DESC", accountID)
	if err != nil {
		return result, err
	}
	days := make(map[string]bool)
	for rows.Next() {
		var day time.Time
		if err = rows.Scan(&day); err != nil {
			rows.Close()
			return result, err
		}
		days[day.Format("2006-01-02")] = true
	}
	if err = rows.Err(); err != nil {
		rows.Close()
		return result, err
	}
	rows.Close()
	result.CheckedIn = days[result.Today]
	start := today
	if !result.CheckedIn {
		start = today.AddDate(0, 0, -1)
	}
	for day := start; days[day.Format("2006-01-02")]; day = day.AddDate(0, 0, -1) {
		result.Streak++
	}
	rows, err = s.db.Query(ctx, "SELECT achievement_code FROM account_achievements WHERE account_id=$1::uuid ORDER BY earned_at", accountID)
	if err != nil {
		return result, err
	}
	defer rows.Close()
	result.Achievements = make([]string, 0, 4)
	for rows.Next() {
		var code string
		if err = rows.Scan(&code); err != nil {
			return result, err
		}
		result.Achievements = append(result.Achievements, code)
	}
	return result, rows.Err()
}
