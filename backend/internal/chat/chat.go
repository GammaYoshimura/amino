package chat

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"regexp"
	"strconv"
	"strings"
	"sync"
	"time"

	"github.com/GammaYoshimura/amino/backend/internal/auth"
	"github.com/gorilla/websocket"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

var uuidPattern = regexp.MustCompile("(?i)^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$")
var errCommunityMembershipRequired = errors.New("community membership required")
var errChatIdempotencyConflict = errors.New("idempotency key reused")
var errMessageNonceConflict = errors.New("message nonce reused")

type Service struct {
	DB  *pgxpool.Pool
	hub *Hub
}
type message struct {
	ID        int64      `json:"id"`
	Body      string     `json:"body"`
	Author    string     `json:"author"`
	CreatedAt time.Time  `json:"created_at"`
	Nonce     *string    `json:"nonce"`
}
type readInput struct {
	ChatID string `json:"chat_id"`
	LastReadID int64 `json:"last_read_id"`
}

func parseReadInput(w http.ResponseWriter, r *http.Request) (readInput, bool) {
	var input readInput
	if !strings.HasPrefix(strings.ToLower(r.Header.Get("Content-Type")), "application/json") { http.Error(w, "invalid request", 400); return input, false }
	r.Body = http.MaxBytesReader(w, r.Body, 2048)
	d := json.NewDecoder(r.Body)
	d.DisallowUnknownFields()
	if d.Decode(&input) != nil || !uuidPattern.MatchString(input.ChatID) || input.LastReadID < 0 { http.Error(w, "invalid request", 400); return readInput{}, false }
	var extra any
	if d.Decode(&extra) != io.EOF { http.Error(w, "invalid request", 400); return readInput{}, false }
	input.ChatID = strings.ToLower(strings.TrimSpace(input.ChatID))
	return input, true
}

func (s *Service) saveReadPosition(ctx context.Context, accountID string, input readInput) (int64, error) {
	var saved int64
	err := s.DB.QueryRow(ctx, "INSERT INTO chat_read_positions(chat_id,account_id,last_read_message_id) SELECT cm.chat_id,cm.account_id,$3 FROM chat_members cm JOIN chats c ON c.id=cm.chat_id JOIN memberships m ON m.community_id=c.community_id AND m.account_id=cm.account_id WHERE cm.chat_id=$1::uuid AND cm.account_id=$2::uuid AND ($3=0 OR EXISTS(SELECT 1 FROM chat_messages msg WHERE msg.chat_id=cm.chat_id AND msg.id=$3)) ON CONFLICT(chat_id,account_id) DO UPDATE SET last_read_message_id=GREATEST(chat_read_positions.last_read_message_id,EXCLUDED.last_read_message_id),updated_at=now() RETURNING last_read_message_id", input.ChatID, accountID, input.LastReadID).Scan(&saved)
	return saved, err
}

func (s *Service) markRead(w http.ResponseWriter, r *http.Request) {
	input, ok := parseReadInput(w, r)
	if !ok { return }
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	lastRead, err := s.saveReadPosition(ctx, auth.Current(r).ID, input)
	if errors.Is(err, pgx.ErrNoRows) { http.Error(w, "unavailable", http.StatusNotFound); return }
	if err != nil { http.Error(w, "unavailable", http.StatusServiceUnavailable); return }
	w.Header().Set("Content-Type", "application/json")
	_ = json.NewEncoder(w).Encode(map[string]int64{"last_read_id": lastRead})
}
type event struct {
	ID        int64      `json:"id"`
	Body      string     `json:"body"`
	Author    string     `json:"author"`
	CreatedAt time.Time  `json:"created_at"`
	Nonce     *string    `json:"nonce"`
}
type client struct {
	conn        *websocket.Conn
	send        chan event
	hub         *Hub
	accountID   string
	sessionHash [32]byte
}
type Hub struct {
	mu    sync.RWMutex
	rooms map[string]map[*client]bool
}

func New(db *pgxpool.Pool) *Service {
	return &Service{DB: db, hub: &Hub{rooms: make(map[string]map[*client]bool)}}
}
func Register(m *http.ServeMux, db *pgxpool.Pool, authed func(http.Handler) http.Handler) {
	s := New(db)
	m.Handle("GET /v1/chats", authed(http.HandlerFunc(s.list)))
	m.Handle("GET /v1/unidas", authed(http.HandlerFunc(s.joined)))
	m.Handle("POST /v1/chats", authed(http.HandlerFunc(s.create)))
	m.Handle("POST /v1/chats/{id}/join", authed(http.HandlerFunc(s.join)))
	m.Handle("POST /v1/salir-sala", authed(http.HandlerFunc(s.leave)))
	m.Handle("POST /v1/lectura", authed(http.HandlerFunc(s.markRead)))
	m.Handle("GET /v1/chats/{id}/messages", authed(http.HandlerFunc(s.history)))
	m.Handle("GET /ws", authed(http.HandlerFunc(s.socket)))
}

func (s *Service) leave(w http.ResponseWriter, r *http.Request) {
	chatID, ok := parseLeaveChat(w, r)
	if !ok { return }
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	err := s.leaveRoom(ctx, chatID, auth.Current(r).ID)
	if errors.Is(err, pgx.ErrNoRows) { http.Error(w, "unavailable", http.StatusNotFound); return }
	if err != nil { http.Error(w, "unavailable", http.StatusServiceUnavailable); return }
	w.WriteHeader(http.StatusNoContent)
}

func (s *Service) leaveRoom(ctx context.Context, chatID, accountID string) error {
	var allowed bool
	if err := s.DB.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM chats c JOIN memberships m ON m.community_id=c.community_id WHERE c.id=$1::uuid AND m.account_id=$2::uuid)", chatID, accountID).Scan(&allowed); err != nil { return err }
	if !allowed { return pgx.ErrNoRows }
	// DELETE succeeds when the row is already absent, so a client can safely retry after a lost response.
	_, err := s.DB.Exec(ctx, "DELETE FROM chat_members cm USING chats c,memberships m WHERE cm.chat_id=c.id AND cm.account_id=$2::uuid AND c.id=$1::uuid AND m.community_id=c.community_id AND m.account_id=$2::uuid", chatID, accountID)
	return err
}

func parseLeaveChat(w http.ResponseWriter, r *http.Request) (string, bool) {
	if !strings.HasPrefix(strings.ToLower(r.Header.Get("Content-Type")), "application/json") {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return "", false
	}
	r.Body = http.MaxBytesReader(w, r.Body, 2048)
	var request struct { ChatID string `json:"chat_id"` }
	decoder := json.NewDecoder(r.Body)
	decoder.DisallowUnknownFields()
	if decoder.Decode(&request) != nil { http.Error(w, "invalid request", http.StatusBadRequest); return "", false }
	request.ChatID = strings.ToLower(strings.TrimSpace(request.ChatID))
	if !uuidPattern.MatchString(request.ChatID) { http.Error(w, "invalid request", http.StatusBadRequest); return "", false }
	return request.ChatID, true
}
func (s *Service) list(w http.ResponseWriter, r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.URL.Query().Get("community_id")))
	if communityID != "" && !uuidPattern.MatchString(communityID) {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	rows, e := s.DB.Query(ctx, "SELECT c.id,c.name,c.community_id,COUNT(chat_member.account_id)::int FROM chats c JOIN memberships cm ON cm.community_id=c.community_id AND cm.account_id=$1::uuid LEFT JOIN chat_members chat_member ON chat_member.chat_id=c.id WHERE ($2='' OR c.community_id=$2::uuid) GROUP BY c.id ORDER BY c.created_at DESC,c.id DESC LIMIT 100", auth.Current(r).ID, communityID)
	if e != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	defer rows.Close()
	type item struct {
		ID           string `json:"id"`
		Name         string `json:"name"`
		CommunityID  string `json:"community_id"`
		Participants int    `json:"participants"`
	}
	out := make([]item, 0)
	for rows.Next() {
		var v item
		if rows.Scan(&v.ID, &v.Name, &v.CommunityID, &v.Participants) != nil {
			http.Error(w, "unavailable", 503)
			return
		}
		out = append(out, v)
	}
	if rows.Err() != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.Header().Set("Cache-Control", "no-store")
	_ = json.NewEncoder(w).Encode(out)
}

func (s *Service) joined(w http.ResponseWriter, r *http.Request) {
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	rows, err := s.DB.Query(ctx, "SELECT c.id,c.name,c.community_id,co.name,COUNT(cm.account_id)::int,last.body,COALESCE(last.created_at,c.created_at) FROM chat_members mine JOIN chats c ON c.id=mine.chat_id JOIN communities co ON co.id=c.community_id JOIN memberships community_member ON community_member.community_id=c.community_id AND community_member.account_id=mine.account_id LEFT JOIN chat_members cm ON cm.chat_id=c.id LEFT JOIN LATERAL (SELECT body,created_at FROM chat_messages WHERE chat_id=c.id ORDER BY id DESC LIMIT 1) last ON true WHERE mine.account_id=$1::uuid GROUP BY c.id,co.id,last.body,last.created_at ORDER BY COALESCE(last.created_at,c.created_at) DESC,c.id DESC LIMIT 100", auth.Current(r).ID)
	if err != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	defer rows.Close()
	type joinedRoom struct {
		ChatID        string    `json:"chat_id"`
		ChatName      string    `json:"chat_name"`
		CommunityID   string    `json:"community_id"`
		CommunityName string    `json:"community_name"`
		Participants  int       `json:"participants"`
		LastMessage   *string   `json:"last_message"`
		LastActivity  time.Time `json:"last_activity"`
	}
	result := make([]joinedRoom, 0)
	for rows.Next() {
		var room joinedRoom
		if rows.Scan(&room.ChatID, &room.ChatName, &room.CommunityID, &room.CommunityName, &room.Participants, &room.LastMessage, &room.LastActivity) != nil {
			http.Error(w, "unavailable", http.StatusServiceUnavailable)
			return
		}
		result = append(result, room)
	}
	if rows.Err() != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.Header().Set("Cache-Control", "no-store")
	_ = json.NewEncoder(w).Encode(result)
}
func (s *Service) create(w http.ResponseWriter, r *http.Request) {
	if !strings.HasPrefix(strings.ToLower(r.Header.Get("Content-Type")), "application/json") {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return
	}
	var in struct {
		CommunityID string `json:"community_id"`
		Name        string `json:"name"`
	}
	r.Body = http.MaxBytesReader(w, r.Body, 2048)
	d := json.NewDecoder(r.Body)
	d.DisallowUnknownFields()
	if d.Decode(&in) != nil {
		http.Error(w, "invalid request", 400)
		return
	}
	var extra any
	if d.Decode(&extra) != io.EOF {
		http.Error(w, "invalid request", 400)
		return
	}
	in.CommunityID = strings.ToLower(strings.TrimSpace(in.CommunityID))
	in.Name = strings.TrimSpace(in.Name)
	if !uuidPattern.MatchString(in.CommunityID) || len(in.Name) < 2 || len(in.Name) > 60 {
		http.Error(w, "invalid request", 400)
		return
	}
	requestKey := strings.ToLower(strings.TrimSpace(r.Header.Get("Idempotency-Key")))
	if requestKey != "" && !uuidPattern.MatchString(requestKey) {
		http.Error(w, "invalid idempotency key", http.StatusBadRequest)
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 5*time.Second)
	defer cancel()
	requestHash := sha256.Sum256([]byte(in.CommunityID + "\x00" + in.Name))
	id, e := s.createRoom(ctx, in.CommunityID, auth.Current(r).ID, in.Name, requestKey, requestHash[:])
	if e != nil {
		if errors.Is(e, errCommunityMembershipRequired) {
			http.Error(w, "unavailable", http.StatusNotFound)
			return
		}
		if errors.Is(e, errChatIdempotencyConflict) {
			http.Error(w, "idempotency key reused", http.StatusConflict)
			return
		}
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	_ = json.NewEncoder(w).Encode(map[string]string{"id": id, "name": in.Name})
}

func (s *Service) createRoom(ctx context.Context, communityID, creatorID, name, requestKey string, requestHash []byte) (string, error) {
	tx, e := s.DB.Begin(ctx)
	if e != nil {
		return "", e
	}
	defer tx.Rollback(ctx)
	var id string
	if requestKey == "" {
		e = tx.QueryRow(ctx, "INSERT INTO chats(community_id,name,created_by) SELECT community_id,$2,$3::uuid FROM memberships WHERE community_id=$1::uuid AND account_id=$3::uuid RETURNING id", communityID, name, creatorID).Scan(&id)
	} else {
		e = tx.QueryRow(ctx, "INSERT INTO chats(community_id,name,created_by,create_request_key,create_request_hash) SELECT community_id,$2,$3::uuid,$4::uuid,$5 FROM memberships WHERE community_id=$1::uuid AND account_id=$3::uuid ON CONFLICT (created_by,create_request_key) WHERE create_request_key IS NOT NULL DO NOTHING RETURNING id", communityID, name, creatorID, requestKey, requestHash).Scan(&id)
	}
	if errors.Is(e, pgx.ErrNoRows) && requestKey != "" {
		var existingHash []byte
		e = tx.QueryRow(ctx, "SELECT id,create_request_hash FROM chats WHERE created_by=$1::uuid AND create_request_key=$2::uuid", creatorID, requestKey).Scan(&id, &existingHash)
		if e != nil {
			return "", e
		}
		if !bytes.Equal(existingHash, requestHash) {
			return "", errChatIdempotencyConflict
		}
		if e = tx.Commit(ctx); e != nil {
			return "", e
		}
		return id, nil
	}
	if e != nil {
		if errors.Is(e, pgx.ErrNoRows) {
			return "", errCommunityMembershipRequired
		}
		return "", e
	}
	_, e = tx.Exec(ctx, "INSERT INTO chat_members(chat_id,account_id) VALUES($1::uuid,$2::uuid)", id, creatorID)
	if e != nil {
		return "", e
	}
	if e = tx.Commit(ctx); e != nil {
		return "", e
	}
	return id, nil
}
func (s *Service) join(w http.ResponseWriter, r *http.Request) {
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	tag, e := s.DB.Exec(ctx, "INSERT INTO chat_members(chat_id,account_id) SELECT c.id,$2::uuid FROM chats c JOIN memberships m ON m.community_id=c.community_id AND m.account_id=$2::uuid WHERE c.id=$1::uuid ON CONFLICT DO NOTHING", r.PathValue("id"), auth.Current(r).ID)
	if e != nil {
		http.Error(w, "unavailable", 404)
		return
	}
	if tag.RowsAffected() == 0 {
		var ok bool
		if s.DB.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM chat_members cm JOIN chats c ON c.id=cm.chat_id JOIN memberships m ON m.community_id=c.community_id AND m.account_id=cm.account_id WHERE cm.chat_id=$1::uuid AND cm.account_id=$2::uuid)", r.PathValue("id"), auth.Current(r).ID).Scan(&ok) != nil || !ok {
			http.Error(w, "unavailable", 404)
			return
		}
	}
	w.WriteHeader(204)
}
func (s *Service) history(w http.ResponseWriter, r *http.Request) {
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	var ok bool
	if s.DB.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM chat_members cm JOIN chats c ON c.id=cm.chat_id JOIN memberships ms ON ms.community_id=c.community_id AND ms.account_id=cm.account_id WHERE cm.chat_id=$1::uuid AND cm.account_id=$2::uuid)", r.PathValue("id"), auth.Current(r).ID).Scan(&ok) != nil || !ok {
		http.Error(w, "unavailable", 404)
		return
	}
	after := int64(0)
	if raw := r.URL.Query().Get("after"); raw != "" {
		parsed, err := strconv.ParseInt(raw, 10, 64)
		if err != nil || parsed < 0 {
			http.Error(w, "invalid cursor", http.StatusBadRequest)
			return
		}
		after = parsed
	}
	query := "SELECT m.id,m.body,a.display_name,m.created_at,m.client_nonce FROM chat_messages m JOIN accounts a ON a.id=m.account_id WHERE m.chat_id=$1::uuid ORDER BY m.id DESC LIMIT 50"
	if after > 0 {
		query = "SELECT m.id,m.body,a.display_name,m.created_at,m.client_nonce FROM chat_messages m JOIN accounts a ON a.id=m.account_id WHERE m.chat_id=$1::uuid AND m.id>$2 ORDER BY m.id ASC LIMIT 100"
	}
	var rows pgx.Rows
	var e error
	if after > 0 {
		rows, e = s.DB.Query(ctx, query, r.PathValue("id"), after)
	} else {
		rows, e = s.DB.Query(ctx, query, r.PathValue("id"))
	}
	if e != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	defer rows.Close()
	out := make([]message, 0)
	for rows.Next() {
		var v message
		if rows.Scan(&v.ID, &v.Body, &v.Author, &v.CreatedAt, &v.Nonce) != nil {
			http.Error(w, "unavailable", 503)
			return
		}
		out = append(out, v)
	}
	if after == 0 {
		for i, j := 0, len(out)-1; i < j; i, j = i+1, j-1 {
			out[i], out[j] = out[j], out[i]
		}
	}
	w.Header().Set("Content-Type", "application/json")
	_ = json.NewEncoder(w).Encode(out)
}

func (s *Service) persistMessage(ctx context.Context, room, accountID, body, nonce string, requestHash []byte) (event, error) {
	var result event
	if nonce == "" {
		err := s.DB.QueryRow(ctx, "INSERT INTO chat_messages(chat_id,account_id,body) VALUES($1::uuid,$2::uuid,$3) RETURNING id,body,created_at", room, accountID, body).Scan(&result.ID, &result.Body, &result.CreatedAt)
		return result, err
	}
	err := s.DB.QueryRow(ctx, "INSERT INTO chat_messages(chat_id,account_id,body,client_nonce,request_hash) VALUES($1::uuid,$2::uuid,$3,$4::uuid,$5) ON CONFLICT(chat_id,account_id,client_nonce) WHERE client_nonce IS NOT NULL DO NOTHING RETURNING id,body,created_at,client_nonce", room, accountID, body, nonce, requestHash).Scan(&result.ID, &result.Body, &result.CreatedAt, &result.Nonce)
	if err == nil || !errors.Is(err, pgx.ErrNoRows) {
		return result, err
	}
	var existingHash []byte
	err = s.DB.QueryRow(ctx, "SELECT id,body,created_at,client_nonce,request_hash FROM chat_messages WHERE chat_id=$1::uuid AND account_id=$2::uuid AND client_nonce=$3::uuid", room, accountID, nonce).Scan(&result.ID, &result.Body, &result.CreatedAt, &result.Nonce, &existingHash)
	if err != nil {
		return event{}, err
	}
	if !bytes.Equal(existingHash, requestHash) {
		return event{}, errMessageNonceConflict
	}
	return result, nil
}

func (h *Hub) add(room string, c *client) bool {
	h.mu.Lock()
	defer h.mu.Unlock()
	connections, accountConnections := 0, 0
	for _, clients := range h.rooms {
		for current := range clients {
			connections++
			if current.accountID == c.accountID {
				accountConnections++
			}
		}
	}
	if connections >= 128 || accountConnections >= 5 {
		return false
	}
	if h.rooms[room] == nil {
		h.rooms[room] = make(map[*client]bool)
	}
	h.rooms[room][c] = true
	return true
}
func (h *Hub) remove(room string, c *client) {
	h.mu.Lock()
	defer h.mu.Unlock()
	delete(h.rooms[room], c)
	if len(h.rooms[room]) == 0 {
		delete(h.rooms, room)
	}
	close(c.send)
}
func (h *Hub) broadcast(room string, e event) {
	h.mu.RLock()
	defer h.mu.RUnlock()
	for c := range h.rooms[room] {
		select {
		case c.send <- e:
		default:
			_ = c.conn.WriteControl(websocket.CloseMessage, websocket.FormatCloseMessage(websocket.CloseTryAgainLater, "event queue full"), time.Now().Add(time.Second))
			_ = c.conn.Close()
		}
	}
}
func (s *Service) socket(w http.ResponseWriter, r *http.Request) {
	room := r.URL.Query().Get("chat_id")
	ctx, cancel := context.WithTimeout(r.Context(), 3*time.Second)
	var ok bool
	err := s.DB.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM chat_members cm JOIN chats c ON c.id=cm.chat_id JOIN memberships m ON m.community_id=c.community_id AND m.account_id=cm.account_id WHERE cm.chat_id=$1::uuid AND cm.account_id=$2::uuid)", room, auth.Current(r).ID).Scan(&ok)
	cancel()
	if err != nil || !ok {
		http.Error(w, "unavailable", 404)
		return
	}
	up := websocket.Upgrader{CheckOrigin: func(r *http.Request) bool {
		o := r.Header.Get("Origin")
		return o == "" || o == "https://amino.albertosolar.me"
	}, HandshakeTimeout: 5 * time.Second}
	conn, err := up.Upgrade(w, r, nil)
	if err != nil {
		return
	}
	identity := auth.Current(r)
	c := &client{conn: conn, send: make(chan event, 32), hub: s.hub, accountID: identity.ID, sessionHash: identity.SessionHash}
	if !s.hub.add(room, c) {
		_ = conn.WriteControl(websocket.CloseMessage, websocket.FormatCloseMessage(websocket.CloseTryAgainLater, "connection limit"), time.Now().Add(time.Second))
		_ = conn.Close()
		return
	}
	done := make(chan struct{})
	go func() {
		defer close(done)
		pingTicker := time.NewTicker(25 * time.Second)
		defer pingTicker.Stop()
		sessionTicker := time.NewTicker(10 * time.Second)
		defer sessionTicker.Stop()
		for {
			select {
			case e, ok := <-c.send:
				if !ok {
					return
				}
				conn.SetWriteDeadline(time.Now().Add(10 * time.Second))
				if conn.WriteJSON(e) != nil {
					return
				}
			case <-pingTicker.C:
				conn.SetWriteDeadline(time.Now().Add(10 * time.Second))
				if conn.WriteMessage(websocket.PingMessage, nil) != nil {
					return
				}
			case <-sessionTicker.C:
				if !s.sessionActive(c) {
					_ = conn.WriteControl(websocket.CloseMessage, websocket.FormatCloseMessage(websocket.CloseNormalClosure, "session expired"), time.Now().Add(time.Second))
					_ = conn.Close()
					return
				}
			}
		}
	}()
	defer func() { s.hub.remove(room, c); conn.Close(); <-done }()
	conn.SetReadLimit(4096)
	conn.SetReadDeadline(time.Now().Add(60 * time.Second))
	conn.SetPongHandler(func(string) error { conn.SetReadDeadline(time.Now().Add(60 * time.Second)); return nil })
	lastMessage := time.Time{}
	for {
		var in struct {
			Body  string `json:"body"`
			Nonce string `json:"nonce"`
		}
		if conn.ReadJSON(&in) != nil {
			return
		}
		in.Body = strings.TrimSpace(in.Body)
		if len(in.Body) < 1 || len(in.Body) > 2000 {
			return
		}
		in.Nonce = strings.ToLower(strings.TrimSpace(in.Nonce))
		if in.Nonce != "" && !uuidPattern.MatchString(in.Nonce) {
			return
		}
		if time.Since(lastMessage) < 500*time.Millisecond {
			return
		}
		if !s.sessionActive(c) {
			return
		}
		lastMessage = time.Now()
		ctx, cancel = context.WithTimeout(r.Context(), 4*time.Second)
		requestHash := sha256.Sum256([]byte(in.Body))
		e, persistErr := s.persistMessage(ctx, room, auth.Current(r).ID, in.Body, in.Nonce, requestHash[:])
		cancel()
		if persistErr != nil {
			return
		}
		e.Author = auth.Current(r).DisplayName
		s.hub.broadcast(room, e)
	}
}

func (s *Service) sessionActive(c *client) bool {
	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Second)
	defer cancel()
	var active bool
	err := s.DB.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM sessions WHERE token_hash=$1 AND account_id=$2::uuid AND revoked_at IS NULL AND expires_at>now())", c.sessionHash[:], c.accountID).Scan(&active)
	return err == nil && active
}
