package community

import (
	"bytes"
	"crypto/rand"
	"context"
	"crypto/sha256"
	"encoding/base64"
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"regexp"
	"strings"
	"time"
	"unicode/utf8"

	"github.com/GammaYoshimura/amino/backend/internal/auth"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

var slugPattern = regexp.MustCompile("^[a-z0-9][a-z0-9-]{1,39}$")
var requestKeyPattern = regexp.MustCompile("(?i)^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$")
var languagePattern = regexp.MustCompile("^[A-Za-z]{2,3}(-[A-Za-z0-9]{2,8})*$")
var accentColorPattern = regexp.MustCompile("^#[0-9A-Fa-f]{6}$")
var errCommunityUnavailable = errors.New("community unavailable")
var errIdempotencyConflict = errors.New("idempotency key reused")
var errCommentUnavailable = errors.New("comment unavailable")
var errAliasUnavailable = errors.New("alias community unavailable")
var errBioUnavailable = errors.New("bio community unavailable")
var errCommunityOwnerNeedsSuccessor = errors.New("community owner needs successor")
var errCommunityFeedbackRateLimit = errors.New("community feedback rate limit")

type Service struct{ DB *pgxpool.Pool }
type input struct {
	Name       string
	Slug       string
	Visibility string
	Title      string
	Body       string
}
type aliasInput struct {
	CommunityID string `json:"community_id"`
	Alias       string `json:"alias"`
}
type bioInput struct {
	CommunityID string `json:"community_id"`
	Bio         string `json:"bio"`
	Language    string `json:"language"`
}
type replyInput struct {
	PostID string `json:"post_id"`
	ParentCommentID string `json:"parent_comment_id"`
	Body string `json:"body"`
}
type removeCommentInput struct { CommentID string `json:"comment_id"` }
type categoryInput struct { PostID string `json:"post_id"`; Category string `json:"category"` }
type likeInput struct { PostID string `json:"post_id"` }
type leaveInput struct { CommunityID string `json:"community_id"` }
type communitySettingsInput struct { Description string `json:"description"`; Rules string `json:"rules"`; AccentColor string `json:"accent_color"` }
type communityLeaderInput struct { AccountID string `json:"account_id"` }
type communityFeedbackInput struct { Category string `json:"category"`; Body string `json:"body"` }
type communityFeedbackTriageInput struct { Status string `json:"status"` }
type communityInviteInput struct { MaxUses int `json:"max_uses"`; ExpiresInDays int `json:"expires_in_days"` }
type communityProfile struct {
	AccountID   string  `json:"account_id"`
	DisplayName string  `json:"display_name"`
	Alias       *string `json:"alias"`
	Bio         string  `json:"bio"`
	Language    string  `json:"language"`
}
type item struct {
	ID         string
	Name       string
	Slug       string
	Visibility string
	Role       string
	Title      string
	Body       string
	CreatedAt  time.Time
	Author     string
	AuthorID   string
	Version    int
	ParentCommentID *string `json:"parent_comment_id,omitempty"`
	Category string `json:"category,omitempty"`
	LikesCount int `json:"likes_count,omitempty"`
	LikedByMe bool `json:"liked_by_me,omitempty"`
}

func (s *Service) setCategory(ctx context.Context, postID, accountID, category string) error {
	// Assignment is idempotent: repeating the same category converges to the same stored value.
	_, err := s.DB.Exec(ctx, "UPDATE posts p SET category=$3 FROM memberships m WHERE p.id=$1::uuid AND m.community_id=p.community_id AND m.account_id=$2::uuid AND (p.author_id=$2::uuid OR m.role='leader') AND p.deleted_at IS NULL", postID, accountID, category)
	return err
}

func (s *Service) classifyPost(w http.ResponseWriter, r *http.Request) {
	input, ok := parseCategory(w, r)
	if !ok { return }
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	if err := s.setCategory(ctx, input.PostID, auth.Current(r).ID, input.Category); err != nil { http.Error(w, "unavailable", http.StatusNotFound); return }
	out(w, map[string]string{"post_id": input.PostID, "category": input.Category})
}

func parseReply(w http.ResponseWriter, r *http.Request) (replyInput, bool) {
	var value replyInput
	if !decode(w, r, &value) { return value, false }
	value.PostID = strings.ToLower(strings.TrimSpace(value.PostID))
	value.ParentCommentID = strings.ToLower(strings.TrimSpace(value.ParentCommentID))
	value.Body = strings.TrimSpace(value.Body)
	if !requestKeyPattern.MatchString(value.PostID) || !requestKeyPattern.MatchString(value.ParentCommentID) || utf8.RuneCountInString(value.Body) < 1 || utf8.RuneCountInString(value.Body) > 2000 {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return replyInput{}, false
	}
	return value, true
}

func Register(m *http.ServeMux, db *pgxpool.Pool, authed func(http.Handler) http.Handler) {
	s := &Service{DB: db}
	m.Handle("POST /v1/alias", authed(http.HandlerFunc(s.alias)))
	m.Handle("POST /v1/bio", authed(http.HandlerFunc(s.saveCommunityBio)))
	m.Handle("GET /v1/profile", authed(http.HandlerFunc(s.profile)))
	m.Handle("PATCH /v1/posts/{id}", authed(http.HandlerFunc(s.handleEditPost)))
	m.Handle("POST /v1/borrar", authed(http.HandlerFunc(s.handleDeletePost)))
	m.Handle("GET /v1/communities", authed(http.HandlerFunc(s.list)))
	m.Handle("GET /v1/discover", authed(http.HandlerFunc(s.discover)))
	m.Handle("GET /v1/recent", authed(http.HandlerFunc(s.recent)))
	m.Handle("POST /v1/communities", authed(http.HandlerFunc(s.create)))
	m.Handle("POST /v1/communities/{id}/join", authed(http.HandlerFunc(s.join)))
	m.Handle("GET /v1/communities/{id}/posts", authed(http.HandlerFunc(s.feed)))
	m.Handle("POST /v1/communities/{id}/posts", authed(http.HandlerFunc(s.post)))
	m.Handle("GET /v1/posts/{id}/comments", authed(http.HandlerFunc(s.comments)))
	m.Handle("POST /v1/posts/{id}/comments", authed(http.HandlerFunc(s.comment)))
	m.Handle("POST /v1/responder", authed(http.HandlerFunc(s.reply)))
	m.Handle("POST /v1/retirar", authed(http.HandlerFunc(s.removeComment)))
	m.Handle("POST /v1/clasificar", authed(http.HandlerFunc(s.classifyPost)))
	m.Handle("POST /v1/likes", authed(http.HandlerFunc(s.like)))
	m.Handle("POST /v1/unlike", authed(http.HandlerFunc(s.unlike)))
	m.Handle("GET /v1/miembros", authed(http.HandlerFunc(s.members)))
	m.Handle("POST /v1/salir", authed(http.HandlerFunc(s.leave)))
	m.Handle("PATCH /v1/communities/{id}/settings", authed(http.HandlerFunc(s.updateSettings)))
	m.Handle("POST /v1/communities/{id}/leaders", authed(http.HandlerFunc(s.addLeader)))
	m.Handle("DELETE /v1/communities/{id}/members/{account_id}", authed(http.HandlerFunc(s.removeMember)))
	m.Handle("PUT /v1/communities/{id}/owner/{account_id}", authed(http.HandlerFunc(s.transferOwner)))
	m.Handle("GET /v1/communities/{id}/moderation", authed(http.HandlerFunc(s.moderationEvents)))
	m.Handle("DELETE /v1/communities/{id}/leaders/{account_id}", authed(http.HandlerFunc(s.removeLeader)))
	m.Handle("POST /v1/communities/{id}/invites", authed(http.HandlerFunc(s.createInvite)))
	m.Handle("POST /v1/communities/{id}/invites/{invite_id}/revoke", authed(http.HandlerFunc(s.revokeInvite)))
	m.Handle("GET /v1/communities/{id}/invites", authed(http.HandlerFunc(s.listInvites)))
	m.Handle("GET /v1/invites/{token}", authed(http.HandlerFunc(s.previewInvite)))
	m.Handle("POST /v1/invites/{token}/accept", authed(http.HandlerFunc(s.acceptInvite)))
	m.Handle("POST /v1/communities/{id}/feedback", authed(http.HandlerFunc(s.submitFeedback)))
	m.Handle("GET /v1/communities/{id}/feedback", authed(http.HandlerFunc(s.listFeedback)))
	m.Handle("PATCH /v1/communities/{id}/feedback/{feedback_id}", authed(http.HandlerFunc(s.updateFeedbackStatus)))
	m.Handle("GET /v1/communities/{id}/feedback/mine", authed(http.HandlerFunc(s.myFeedback)))
	m.Handle("GET /v1/communities/{id}/feedback/counts", authed(http.HandlerFunc(s.feedbackCounts)))
}

func (s *Service) members(w http.ResponseWriter, r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.URL.Query().Get("community_id")))
	query := strings.TrimSpace(r.URL.Query().Get("q"))
	if !requestKeyPattern.MatchString(communityID) || utf8.RuneCountInString(query)>80 { http.Error(w, "invalid request", http.StatusBadRequest); return }
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	rows, err := s.DB.Query(ctx, "SELECT a.id,a.display_name,ca.alias,m.role,m.joined_at,(c.owner_id=m.account_id),(c.owner_id=$2::uuid) FROM memberships m JOIN communities c ON c.id=m.community_id JOIN accounts a ON a.id=m.account_id LEFT JOIN community_aliases ca ON ca.community_id=m.community_id AND ca.account_id=m.account_id WHERE m.community_id=$1::uuid AND EXISTS(SELECT 1 FROM memberships viewer WHERE viewer.community_id=m.community_id AND viewer.account_id=$2::uuid) AND ($3='' OR a.display_name ILIKE '%'||$3||'%' OR COALESCE(ca.alias,'') ILIKE '%'||$3||'%') ORDER BY lower(COALESCE(ca.alias,a.display_name)),m.joined_at,m.account_id LIMIT 100", communityID, auth.Current(r).ID, query)
	if err != nil { http.Error(w, "unavailable", http.StatusServiceUnavailable); return }
	defer rows.Close()
	type member struct { AccountID string `json:"account_id"`; DisplayName string `json:"display_name"`; Alias *string `json:"alias"`; Role string `json:"role"`; JoinedAt time.Time `json:"joined_at"`; IsOwner bool `json:"is_owner"`; CanManage bool `json:"can_manage"` }
	result := make([]member,0)
	for rows.Next() { var item member; if rows.Scan(&item.AccountID,&item.DisplayName,&item.Alias,&item.Role,&item.JoinedAt,&item.IsOwner,&item.CanManage)!=nil { http.Error(w,"unavailable",503); return }; result=append(result,item) }
	if rows.Err()!=nil { http.Error(w,"unavailable",503); return }
	out(w,result)
}

func (s *Service) addCommunityLeader(ctx context.Context, communityID, ownerID, accountID string) error {
	tx, err := s.DB.Begin(ctx)
	if err != nil { return err }
	defer tx.Rollback(ctx)
	var currentOwner string
	if err = tx.QueryRow(ctx, "SELECT owner_id FROM communities WHERE id=$1::uuid FOR UPDATE", communityID).Scan(&currentOwner); err != nil { return err }
	if currentOwner != ownerID { return pgx.ErrNoRows }
	tag, err := tx.Exec(ctx, "UPDATE memberships SET role='leader' WHERE community_id=$1::uuid AND account_id=$2::uuid AND role='member'", communityID, accountID)
	if err != nil { return err }
	if tag.RowsAffected() == 0 {
		var exists bool
		if err = tx.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM memberships WHERE community_id=$1::uuid AND account_id=$2::uuid AND role='leader')", communityID,accountID).Scan(&exists); err != nil { return err }
		if !exists { return pgx.ErrNoRows }
		return tx.Commit(ctx)
	}
	if _, err = tx.Exec(ctx, "INSERT INTO community_moderation_events(community_id,actor_id,target_id,action) VALUES($1::uuid,$2::uuid,$3::uuid,'leader_added')",communityID,ownerID,accountID); err != nil { return err }
	return tx.Commit(ctx)
}

func (s *Service) addLeader(w http.ResponseWriter, r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	var input communityLeaderInput
	if !requestKeyPattern.MatchString(communityID) || !decode(w,r,&input) { if !requestKeyPattern.MatchString(communityID) { http.Error(w,"unavailable",http.StatusNotFound) }; return }
	input.AccountID = strings.ToLower(strings.TrimSpace(input.AccountID))
	if !requestKeyPattern.MatchString(input.AccountID) { http.Error(w,"invalid request",http.StatusBadRequest); return }
	ctx,cancel := context.WithTimeout(r.Context(),5*time.Second); defer cancel()
	if err := s.addCommunityLeader(ctx,communityID,auth.Current(r).ID,input.AccountID); err != nil { http.Error(w,"unavailable",http.StatusNotFound); return }
	w.WriteHeader(http.StatusNoContent)
}

func (s *Service) removeCommunityMember(ctx context.Context, communityID, ownerID, accountID string) error {
	tx, err := s.DB.Begin(ctx)
	if err != nil { return err }
	defer tx.Rollback(ctx)
	var currentOwner string
	if err = tx.QueryRow(ctx, "SELECT owner_id FROM communities WHERE id=$1::uuid FOR UPDATE", communityID).Scan(&currentOwner); err != nil { return err }
	if currentOwner != ownerID || accountID == ownerID { return pgx.ErrNoRows }
	tag, err := tx.Exec(ctx, "DELETE FROM memberships WHERE community_id=$1::uuid AND account_id=$2::uuid AND role='member'", communityID, accountID)
	if err != nil { return err }
	if tag.RowsAffected() == 0 { return pgx.ErrNoRows }
	if _, err = tx.Exec(ctx, "INSERT INTO community_moderation_events(community_id,actor_id,target_id,action) VALUES($1::uuid,$2::uuid,$3::uuid,'member_removed')",communityID,ownerID,accountID); err != nil { return err }
	return tx.Commit(ctx)
}

func (s *Service) removeMember(w http.ResponseWriter, r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	accountID := strings.ToLower(strings.TrimSpace(r.PathValue("account_id")))
	if !requestKeyPattern.MatchString(communityID) || !requestKeyPattern.MatchString(accountID) { http.Error(w,"unavailable",http.StatusNotFound); return }
	ctx,cancel := context.WithTimeout(r.Context(),5*time.Second); defer cancel()
	if err := s.removeCommunityMember(ctx,communityID,auth.Current(r).ID,accountID); err != nil { http.Error(w,"unavailable",http.StatusNotFound); return }
	w.WriteHeader(http.StatusNoContent)
}

func (s *Service) transferCommunityOwner(ctx context.Context, communityID, ownerID, accountID string) error {
	tx, err := s.DB.Begin(ctx)
	if err != nil { return err }
	defer tx.Rollback(ctx)
	var currentOwner string
	if err = tx.QueryRow(ctx, "SELECT owner_id FROM communities WHERE id=$1::uuid FOR UPDATE", communityID).Scan(&currentOwner); err != nil { return err }
	if currentOwner != ownerID || currentOwner == accountID { return pgx.ErrNoRows }
	var eligible bool
	if err = tx.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM memberships WHERE community_id=$1::uuid AND account_id=$2::uuid AND role='leader')", communityID,accountID).Scan(&eligible); err != nil { return err }
	if !eligible { return pgx.ErrNoRows }
	if _, err = tx.Exec(ctx, "UPDATE communities SET owner_id=$2::uuid WHERE id=$1::uuid", communityID,accountID); err != nil { return err }
	if _, err = tx.Exec(ctx, "INSERT INTO community_moderation_events(community_id,actor_id,target_id,action) VALUES($1::uuid,$2::uuid,$3::uuid,'ownership_transferred')",communityID,ownerID,accountID); err != nil { return err }
	return tx.Commit(ctx)
}

func (s *Service) transferOwner(w http.ResponseWriter, r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	accountID := strings.ToLower(strings.TrimSpace(r.PathValue("account_id")))
	if !requestKeyPattern.MatchString(communityID) || !requestKeyPattern.MatchString(accountID) { http.Error(w,"unavailable",http.StatusNotFound); return }
	ctx,cancel := context.WithTimeout(r.Context(),5*time.Second); defer cancel()
	if err := s.transferCommunityOwner(ctx,communityID,auth.Current(r).ID,accountID); err != nil { http.Error(w,"unavailable",http.StatusNotFound); return }
	w.WriteHeader(http.StatusNoContent)
}

func (s *Service) removeCommunityLeader(ctx context.Context, communityID, ownerID, accountID string) error {
	tx, err := s.DB.Begin(ctx)
	if err != nil { return err }
	defer tx.Rollback(ctx)
	var currentOwner string
	if err = tx.QueryRow(ctx,"SELECT owner_id FROM communities WHERE id=$1::uuid FOR UPDATE",communityID).Scan(&currentOwner); err != nil { return err }
	if currentOwner != ownerID || currentOwner == accountID { return pgx.ErrNoRows }
	tag,err := tx.Exec(ctx,"UPDATE memberships SET role='member' WHERE community_id=$1::uuid AND account_id=$2::uuid AND role='leader'",communityID,accountID)
	if err != nil { return err }
	if tag.RowsAffected()==0 { return pgx.ErrNoRows }
	if _,err = tx.Exec(ctx,"INSERT INTO community_moderation_events(community_id,actor_id,target_id,action) VALUES($1::uuid,$2::uuid,$3::uuid,'leader_removed')",communityID,ownerID,accountID); err != nil { return err }
	return tx.Commit(ctx)
}

func (s *Service) removeLeader(w http.ResponseWriter,r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	accountID := strings.ToLower(strings.TrimSpace(r.PathValue("account_id")))
	if !requestKeyPattern.MatchString(communityID) || !requestKeyPattern.MatchString(accountID) { http.Error(w,"unavailable",http.StatusNotFound); return }
	ctx,cancel := context.WithTimeout(r.Context(),5*time.Second); defer cancel()
	if err := s.removeCommunityLeader(ctx,communityID,auth.Current(r).ID,accountID); err != nil { http.Error(w,"unavailable",http.StatusNotFound); return }
	w.WriteHeader(http.StatusNoContent)
}

func (s *Service) submitCommunityFeedback(ctx context.Context, communityID, accountID string, input communityFeedbackInput) (string,error) {
	tx,err := s.DB.Begin(ctx)
	if err != nil { return "",err }
	defer tx.Rollback(ctx)
	if _,err = tx.Exec(ctx,"SELECT pg_advisory_xact_lock(hashtext($1),hashtext($2))",accountID,"community-feedback"); err != nil { return "",err }
	var member bool
	if err = tx.QueryRow(ctx,"SELECT EXISTS(SELECT 1 FROM memberships WHERE community_id=$1::uuid AND account_id=$2::uuid)",communityID,accountID).Scan(&member); err != nil { return "",err }
	if !member { return "",pgx.ErrNoRows }
	var recent int
	if err = tx.QueryRow(ctx,"SELECT count(*) FROM community_feedback WHERE account_id=$1::uuid AND created_at>now()-interval '1 hour'",accountID).Scan(&recent); err != nil { return "",err }
	if recent >= 5 { return "",errCommunityFeedbackRateLimit }
	var id string
	if err = tx.QueryRow(ctx,"INSERT INTO community_feedback(community_id,account_id,category,body) VALUES($1::uuid,$2::uuid,$3,$4) RETURNING id",communityID,accountID,input.Category,input.Body).Scan(&id); err != nil { return "",err }
	return id,tx.Commit(ctx)
}

func (s *Service) submitFeedback(w http.ResponseWriter,r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	if !requestKeyPattern.MatchString(communityID) { http.Error(w,"unavailable",http.StatusNotFound); return }
	var input communityFeedbackInput
	if !decode(w,r,&input) { return }
	input.Category = strings.ToLower(strings.TrimSpace(input.Category))
	input.Body = strings.TrimSpace(input.Body)
	if !map[string]bool{"bug":true,"idea":true,"other":true}[input.Category] || utf8.RuneCountInString(input.Body)<20 || utf8.RuneCountInString(input.Body)>2000 { http.Error(w,"invalid request",http.StatusBadRequest); return }
	ctx,cancel := context.WithTimeout(r.Context(),5*time.Second); defer cancel()
	id,err := s.submitCommunityFeedback(ctx,communityID,auth.Current(r).ID,input)
	if errors.Is(err,errCommunityFeedbackRateLimit) { http.Error(w,"feedback rate limit",http.StatusTooManyRequests); return }
	if err != nil { http.Error(w,"unavailable",http.StatusNotFound); return }
	out(w,map[string]string{"id":id})
}

func (s *Service) listFeedback(w http.ResponseWriter,r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	if !requestKeyPattern.MatchString(communityID) { http.Error(w,"unavailable",http.StatusNotFound); return }
	statusFilter:=strings.ToLower(strings.TrimSpace(r.URL.Query().Get("status")))
	if statusFilter!="" && !map[string]bool{"new":true,"reviewed":true,"resolved":true}[statusFilter] { http.Error(w,"invalid request",http.StatusBadRequest); return }
	categoryFilter:=strings.ToLower(strings.TrimSpace(r.URL.Query().Get("category")))
	if categoryFilter!="" && !map[string]bool{"bug":true,"idea":true,"other":true}[categoryFilter] { http.Error(w,"invalid request",http.StatusBadRequest); return }
	ctx,cancel := context.WithTimeout(r.Context(),4*time.Second); defer cancel()
	viewerID:=auth.Current(r).ID
	var allowed bool
	if err:=s.DB.QueryRow(ctx,"SELECT EXISTS(SELECT 1 FROM memberships m JOIN communities c ON c.id=m.community_id WHERE m.community_id=$1::uuid AND m.account_id=$2::uuid AND (m.role='leader' OR c.owner_id=$2::uuid))",communityID,viewerID).Scan(&allowed); err!=nil || !allowed { http.Error(w,"unavailable",http.StatusNotFound); return }
	rows,err:=s.DB.Query(ctx,"SELECT f.id,f.category,f.body,f.created_at,f.account_id,a.display_name,f.status,f.reviewed_at,reviewer.display_name FROM community_feedback f JOIN accounts a ON a.id=f.account_id LEFT JOIN accounts reviewer ON reviewer.id=f.reviewed_by WHERE f.community_id=$1::uuid AND ($2='' OR f.status=$2) AND ($3='' OR f.category=$3) ORDER BY f.created_at DESC,f.id DESC LIMIT 100",communityID,statusFilter,categoryFilter)
	if err!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	defer rows.Close()
	type feedback struct { ID string `json:"id"`; Category string `json:"category"`; Body string `json:"body"`; CreatedAt time.Time `json:"created_at"`; AccountID string `json:"account_id"`; DisplayName string `json:"display_name"`; Status string `json:"status"`; ReviewedAt *time.Time `json:"reviewed_at"`; ReviewerName *string `json:"reviewer_name"` }
	result:=make([]feedback,0)
	for rows.Next() { var item feedback; if rows.Scan(&item.ID,&item.Category,&item.Body,&item.CreatedAt,&item.AccountID,&item.DisplayName,&item.Status,&item.ReviewedAt,&item.ReviewerName)!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }; result=append(result,item) }
	if rows.Err()!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	out(w,result)
}

func (s *Service) updateFeedbackStatus(w http.ResponseWriter,r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	feedbackID := strings.ToLower(strings.TrimSpace(r.PathValue("feedback_id")))
	if !requestKeyPattern.MatchString(communityID) || !requestKeyPattern.MatchString(feedbackID) { http.Error(w,"unavailable",http.StatusNotFound); return }
	var input communityFeedbackTriageInput
	if !decode(w,r,&input) { return }
	input.Status = strings.ToLower(strings.TrimSpace(input.Status))
	if !map[string]bool{"new":true,"reviewed":true,"resolved":true}[input.Status] { http.Error(w,"invalid request",http.StatusBadRequest); return }
	ctx,cancel := context.WithTimeout(r.Context(),5*time.Second); defer cancel()
	viewerID:=auth.Current(r).ID
	tx,err:=s.DB.Begin(ctx)
	if err!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	defer tx.Rollback(ctx)
	var targetID,oldStatus string
	err=tx.QueryRow(ctx,"SELECT f.account_id,f.status FROM community_feedback f WHERE f.id=$1::uuid AND f.community_id=$2::uuid AND EXISTS(SELECT 1 FROM memberships m JOIN communities c ON c.id=m.community_id WHERE m.community_id=f.community_id AND m.account_id=$3::uuid AND (m.role='leader' OR c.owner_id=$3::uuid)) FOR UPDATE",feedbackID,communityID,viewerID).Scan(&targetID,&oldStatus)
	if err!=nil { http.Error(w,"unavailable",http.StatusNotFound); return }
	if oldStatus!=input.Status {
		_,err=tx.Exec(ctx,"UPDATE community_feedback SET status=$3,reviewed_by=CASE WHEN $3='new' THEN NULL ELSE $4::uuid END,reviewed_at=CASE WHEN $3='new' THEN NULL ELSE now() END WHERE id=$1::uuid AND community_id=$2::uuid",feedbackID,communityID,input.Status,viewerID)
		if err==nil { _,err=tx.Exec(ctx,"INSERT INTO community_moderation_events(community_id,actor_id,target_id,action,details) VALUES($1::uuid,$2::uuid,$3::uuid,'feedback_status_changed',jsonb_build_object('from',$4::text,'to',$5::text))",communityID,viewerID,targetID,oldStatus,input.Status) }
		if err!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	}
	if err=tx.Commit(ctx); err!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	w.WriteHeader(http.StatusNoContent)
}

func (s *Service) myFeedback(w http.ResponseWriter,r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	if !requestKeyPattern.MatchString(communityID) { http.Error(w,"unavailable",http.StatusNotFound); return }
	ctx,cancel := context.WithTimeout(r.Context(),4*time.Second); defer cancel()
	accountID:=auth.Current(r).ID
	rows,err:=s.DB.Query(ctx,"SELECT f.id,f.category,f.body,f.created_at,f.status,f.reviewed_at,reviewer.display_name FROM community_feedback f JOIN memberships m ON m.community_id=f.community_id AND m.account_id=$2::uuid LEFT JOIN accounts reviewer ON reviewer.id=f.reviewed_by WHERE f.community_id=$1::uuid AND f.account_id=$2::uuid ORDER BY f.created_at DESC,f.id DESC LIMIT 50",communityID,accountID)
	if err!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	defer rows.Close()
	type feedback struct { ID string `json:"id"`; Category string `json:"category"`; Body string `json:"body"`; CreatedAt time.Time `json:"created_at"`; Status string `json:"status"`; ReviewedAt *time.Time `json:"reviewed_at"`; ReviewerName *string `json:"reviewer_name"` }
	result:=make([]feedback,0)
	for rows.Next() { var item feedback; if rows.Scan(&item.ID,&item.Category,&item.Body,&item.CreatedAt,&item.Status,&item.ReviewedAt,&item.ReviewerName)!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }; result=append(result,item) }
	if rows.Err()!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	out(w,result)
}

func (s *Service) feedbackCounts(w http.ResponseWriter,r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	if !requestKeyPattern.MatchString(communityID) { http.Error(w,"unavailable",http.StatusNotFound); return }
	ctx,cancel := context.WithTimeout(r.Context(),4*time.Second); defer cancel()
	viewerID:=auth.Current(r).ID
	var allowed bool
	if err:=s.DB.QueryRow(ctx,"SELECT EXISTS(SELECT 1 FROM memberships m JOIN communities c ON c.id=m.community_id WHERE m.community_id=$1::uuid AND m.account_id=$2::uuid AND (m.role='leader' OR c.owner_id=$2::uuid))",communityID,viewerID).Scan(&allowed); err!=nil || !allowed { http.Error(w,"unavailable",http.StatusNotFound); return }
	var newCount,reviewedCount,resolvedCount,bugCount,ideaCount,otherCount int
	if err:=s.DB.QueryRow(ctx,"SELECT count(*) FILTER(WHERE status='new'),count(*) FILTER(WHERE status='reviewed'),count(*) FILTER(WHERE status='resolved'),count(*) FILTER(WHERE category='bug'),count(*) FILTER(WHERE category='idea'),count(*) FILTER(WHERE category='other') FROM community_feedback WHERE community_id=$1::uuid",communityID).Scan(&newCount,&reviewedCount,&resolvedCount,&bugCount,&ideaCount,&otherCount); err!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	out(w,map[string]int{"new":newCount,"reviewed":reviewedCount,"resolved":resolvedCount,"bug":bugCount,"idea":ideaCount,"other":otherCount,"total":newCount+reviewedCount+resolvedCount})
}

func (s *Service) createInvite(w http.ResponseWriter,r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	if !requestKeyPattern.MatchString(communityID) { http.Error(w,"unavailable",http.StatusNotFound); return }
	var input communityInviteInput
	if !decode(w,r,&input) { return }
	if input.MaxUses<1 || input.MaxUses>500 || input.ExpiresInDays<1 || input.ExpiresInDays>90 { http.Error(w,"invalid request",http.StatusBadRequest); return }
	token:=make([]byte,32)
	if _,err:=rand.Read(token); err!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	tokenText:=base64.RawURLEncoding.EncodeToString(token)
	tokenHash:=sha256.Sum256(token)
	ctx,cancel:=context.WithTimeout(r.Context(),5*time.Second); defer cancel()
	var inviteID string
	var expiresAt time.Time
	accountID:=auth.Current(r).ID
	err:=s.DB.QueryRow(ctx,"INSERT INTO community_invites(community_id,created_by,token_hash,max_uses,expires_at) SELECT c.id,$2::uuid,$3,$4,now()+make_interval(days=>$5) FROM communities c WHERE c.id=$1::uuid AND (c.owner_id=$2::uuid OR EXISTS(SELECT 1 FROM memberships m WHERE m.community_id=c.id AND m.account_id=$2::uuid AND m.role='leader')) RETURNING id,expires_at",communityID,accountID,tokenHash[:],input.MaxUses,input.ExpiresInDays).Scan(&inviteID,&expiresAt)
	if err!=nil { http.Error(w,"unavailable",http.StatusNotFound); return }
	out(w,map[string]any{"id":inviteID,"invite_url":"amino://invite/"+tokenText,"expires_at":expiresAt,"max_uses":input.MaxUses})
}

func (s *Service) listInvites(w http.ResponseWriter,r *http.Request) {
	communityID:=strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	if !requestKeyPattern.MatchString(communityID) { http.Error(w,"unavailable",http.StatusNotFound); return }
	ctx,cancel:=context.WithTimeout(r.Context(),4*time.Second); defer cancel()
	accountID:=auth.Current(r).ID
	var allowed bool
	if err:=s.DB.QueryRow(ctx,"SELECT EXISTS(SELECT 1 FROM memberships m JOIN communities c ON c.id=m.community_id WHERE m.community_id=$1::uuid AND m.account_id=$2::uuid AND (m.role='leader' OR c.owner_id=$2::uuid))",communityID,accountID).Scan(&allowed); err!=nil || !allowed { http.Error(w,"unavailable",http.StatusNotFound); return }
	rows,err:=s.DB.Query(ctx,"SELECT id,created_at,expires_at,max_uses,used_count,revoked_at FROM community_invites WHERE community_id=$1::uuid ORDER BY created_at DESC,id DESC LIMIT 50",communityID)
	if err!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	defer rows.Close()
	type invite struct { ID string `json:"id"`; CreatedAt time.Time `json:"created_at"`; ExpiresAt time.Time `json:"expires_at"`; MaxUses int `json:"max_uses"`; UsedCount int `json:"used_count"`; RevokedAt *time.Time `json:"revoked_at"` }
	result:=make([]invite,0)
	for rows.Next() { var item invite; if rows.Scan(&item.ID,&item.CreatedAt,&item.ExpiresAt,&item.MaxUses,&item.UsedCount,&item.RevokedAt)!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }; result=append(result,item) }
	if rows.Err()!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	out(w,result)
}

func (s *Service) revokeInvite(w http.ResponseWriter,r *http.Request) {
	communityID:=strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	inviteID:=strings.ToLower(strings.TrimSpace(r.PathValue("invite_id")))
	if !requestKeyPattern.MatchString(communityID) || !requestKeyPattern.MatchString(inviteID) { http.Error(w,"unavailable",http.StatusNotFound); return }
	ctx,cancel:=context.WithTimeout(r.Context(),5*time.Second); defer cancel()
	accountID:=auth.Current(r).ID
	var id string
	err:=s.DB.QueryRow(ctx,"UPDATE community_invites i SET revoked_at=now() FROM communities c WHERE i.id=$1::uuid AND i.community_id=$2::uuid AND c.id=i.community_id AND i.revoked_at IS NULL AND (c.owner_id=$3::uuid OR EXISTS(SELECT 1 FROM memberships m WHERE m.community_id=c.id AND m.account_id=$3::uuid AND m.role='leader')) RETURNING i.id",inviteID,communityID,accountID).Scan(&id)
	if err!=nil { http.Error(w,"unavailable",http.StatusNotFound); return }
	w.WriteHeader(http.StatusNoContent)
}

func inviteTokenHash(value string) ([]byte,bool) {
	raw,err:=base64.RawURLEncoding.DecodeString(value)
	if err!=nil || len(raw)!=32 { return nil,false }
	hash:=sha256.Sum256(raw)
	return hash[:],true
}

func (s *Service) previewInvite(w http.ResponseWriter,r *http.Request) {
	tokenHash,ok:=inviteTokenHash(strings.TrimSpace(r.PathValue("token")))
	if !ok { http.Error(w,"invite unavailable",http.StatusNotFound); return }
	ctx,cancel:=context.WithTimeout(r.Context(),4*time.Second); defer cancel()
	var id,name,slug,visibility,description,accentColor string
	var expiresAt time.Time
	var maxUses,usedCount int
	err:=s.DB.QueryRow(ctx,"SELECT c.id,c.name,c.slug,c.visibility,c.description,c.accent_color,i.expires_at,i.max_uses,i.used_count FROM community_invites i JOIN communities c ON c.id=i.community_id WHERE i.token_hash=$1 AND i.revoked_at IS NULL AND i.expires_at>now() AND i.used_count<i.max_uses",tokenHash).Scan(&id,&name,&slug,&visibility,&description,&accentColor,&expiresAt,&maxUses,&usedCount)
	if err!=nil { http.Error(w,"invite unavailable",http.StatusNotFound); return }
	out(w,map[string]any{"community_id":id,"name":name,"slug":slug,"visibility":visibility,"description":description,"accent_color":accentColor,"expires_at":expiresAt,"uses_left":maxUses-usedCount})
}

func (s *Service) acceptInvite(w http.ResponseWriter,r *http.Request) {
	tokenHash,ok:=inviteTokenHash(strings.TrimSpace(r.PathValue("token")))
	if !ok { http.Error(w,"invite unavailable",http.StatusNotFound); return }
	ctx,cancel:=context.WithTimeout(r.Context(),5*time.Second); defer cancel()
	tx,err:=s.DB.Begin(ctx)
	if err!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	defer tx.Rollback(ctx)
	var inviteID,communityID string
	var maxUses,usedCount int
	var expiresAt time.Time
	var revokedAt *time.Time
	err=tx.QueryRow(ctx,"SELECT id,community_id,max_uses,used_count,expires_at,revoked_at FROM community_invites WHERE token_hash=$1 FOR UPDATE",tokenHash).Scan(&inviteID,&communityID,&maxUses,&usedCount,&expiresAt,&revokedAt)
	if err!=nil || revokedAt!=nil || !expiresAt.After(time.Now()) || usedCount>=maxUses { http.Error(w,"invite unavailable",http.StatusNotFound); return }
	accountID:=auth.Current(r).ID
	var alreadyMember bool
	if err=tx.QueryRow(ctx,"SELECT EXISTS(SELECT 1 FROM memberships WHERE community_id=$1::uuid AND account_id=$2::uuid)",communityID,accountID).Scan(&alreadyMember); err!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	if !alreadyMember {
		if _,err=tx.Exec(ctx,"INSERT INTO memberships(community_id,account_id,role) VALUES($1::uuid,$2::uuid,'member')",communityID,accountID); err!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
		if _,err=tx.Exec(ctx,"UPDATE community_invites SET used_count=used_count+1 WHERE id=$1::uuid",inviteID); err!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	}
	if err=tx.Commit(ctx); err!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	out(w,map[string]string{"community_id":communityID,"status":"active"})
}

func (s *Service) moderationEvents(w http.ResponseWriter, r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	if !requestKeyPattern.MatchString(communityID) { http.Error(w,"unavailable",http.StatusNotFound); return }
	ctx,cancel := context.WithTimeout(r.Context(),4*time.Second); defer cancel()
	viewerID := auth.Current(r).ID
	var allowed bool
	if err := s.DB.QueryRow(ctx,"SELECT EXISTS(SELECT 1 FROM memberships m JOIN communities c ON c.id=m.community_id WHERE m.community_id=$1::uuid AND m.account_id=$2::uuid AND (m.role='leader' OR c.owner_id=$2::uuid))",communityID,viewerID).Scan(&allowed); err != nil || !allowed { http.Error(w,"unavailable",http.StatusNotFound); return }
	rows,err := s.DB.Query(ctx,"SELECT e.id,e.action,e.created_at,e.actor_id,actor.display_name,e.target_id,target.display_name FROM community_moderation_events e LEFT JOIN accounts actor ON actor.id=e.actor_id LEFT JOIN accounts target ON target.id=e.target_id WHERE e.community_id=$1::uuid ORDER BY e.created_at DESC,e.id DESC LIMIT 100",communityID)
	if err != nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	defer rows.Close()
	type event struct { ID string `json:"id"`; Action string `json:"action"`; CreatedAt time.Time `json:"created_at"`; ActorID *string `json:"actor_id"`; ActorName *string `json:"actor_name"`; TargetID *string `json:"target_id"`; TargetName *string `json:"target_name"` }
	result:=make([]event,0)
	for rows.Next() { var item event; if rows.Scan(&item.ID,&item.Action,&item.CreatedAt,&item.ActorID,&item.ActorName,&item.TargetID,&item.TargetName)!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }; result=append(result,item) }
	if rows.Err()!=nil { http.Error(w,"unavailable",http.StatusServiceUnavailable); return }
	out(w,result)
}

func parseRemoveComment(w http.ResponseWriter, r *http.Request) (removeCommentInput, bool) {
	var input removeCommentInput
	if !decode(w, r, &input) { return input, false }
	input.CommentID = strings.ToLower(strings.TrimSpace(input.CommentID))
	if !requestKeyPattern.MatchString(input.CommentID) { http.Error(w, "invalid request", http.StatusBadRequest); return removeCommentInput{}, false }
	return input, true
}

func parseCategory(w http.ResponseWriter, r *http.Request) (categoryInput, bool) {
	var input categoryInput
	if !decode(w, r, &input) { return input, false }
	input.PostID = strings.ToLower(strings.TrimSpace(input.PostID))
	input.Category = strings.ToLower(strings.TrimSpace(input.Category))
	if !requestKeyPattern.MatchString(input.PostID) || !map[string]bool{"general":true,"pregunta":true,"anuncio":true,"guia":true}[input.Category] {
		http.Error(w, "invalid request", http.StatusBadRequest); return categoryInput{}, false
	}
	return input, true
}

func parseLike(w http.ResponseWriter, r *http.Request) (likeInput, bool) {
	var input likeInput
	if !decode(w, r, &input) { return input, false }
	input.PostID = strings.ToLower(strings.TrimSpace(input.PostID))
	if !requestKeyPattern.MatchString(input.PostID) { http.Error(w, "invalid request", http.StatusBadRequest); return likeInput{}, false }
	return input, true
}

func parseLeave(w http.ResponseWriter, r *http.Request) (leaveInput, bool) {
	var input leaveInput
	if !decode(w, r, &input) { return input, false }
	input.CommunityID = strings.ToLower(strings.TrimSpace(input.CommunityID))
	if !requestKeyPattern.MatchString(input.CommunityID) { http.Error(w, "invalid request", http.StatusBadRequest); return leaveInput{}, false }
	return input, true
}

func parseCommunitySettings(w http.ResponseWriter, r *http.Request) (communitySettingsInput, bool) {
	var input communitySettingsInput
	if !decode(w, r, &input) { return input, false }
	input.Description = strings.TrimSpace(input.Description)
	input.Rules = strings.TrimSpace(input.Rules)
	input.AccentColor = strings.ToUpper(strings.TrimSpace(input.AccentColor))
	if utf8.RuneCountInString(input.Description)>500 || utf8.RuneCountInString(input.Rules)>2000 || !accentColorPattern.MatchString(input.AccentColor) { http.Error(w,"invalid request",http.StatusBadRequest); return communitySettingsInput{},false }
	return input,true
}

func (s *Service) updateCommunitySettings(ctx context.Context, communityID, accountID string, input communitySettingsInput) error {
	tag, err := s.DB.Exec(ctx, "UPDATE communities c SET description=$3,rules=$4,accent_color=$5 FROM memberships m WHERE c.id=$1::uuid AND m.community_id=c.id AND m.account_id=$2::uuid AND (m.role='leader' OR c.owner_id=$2::uuid)", communityID,accountID,input.Description,input.Rules,input.AccentColor)
	if err == nil && tag.RowsAffected() == 0 { return pgx.ErrNoRows }
	return err
}

func (s *Service) leaveCommunity(ctx context.Context, communityID, accountID string) error {
	tx, err := s.DB.Begin(ctx)
	if err != nil { return err }
	defer tx.Rollback(ctx)
	var ownerID string
	err = tx.QueryRow(ctx, "SELECT owner_id FROM communities WHERE id=$1::uuid FOR UPDATE", communityID).Scan(&ownerID)
	if errors.Is(err, pgx.ErrNoRows) { return tx.Commit(ctx) }
	if err != nil { return err }
	if ownerID == accountID {
		var successor string
		err = tx.QueryRow(ctx, "SELECT account_id FROM memberships WHERE community_id=$1::uuid AND role='leader' AND account_id<>$2::uuid ORDER BY joined_at,account_id LIMIT 1", communityID, accountID).Scan(&successor)
		if errors.Is(err, pgx.ErrNoRows) { return errCommunityOwnerNeedsSuccessor }
		if err != nil { return err }
		if _, err = tx.Exec(ctx, "UPDATE communities SET owner_id=$2::uuid WHERE id=$1::uuid", communityID, successor); err != nil { return err }
	}
	if _, err = tx.Exec(ctx, "DELETE FROM memberships WHERE community_id=$1::uuid AND account_id=$2::uuid", communityID, accountID); err != nil { return err }
	return tx.Commit(ctx)
}

func (s *Service) leave(w http.ResponseWriter, r *http.Request) {
	input, ok := parseLeave(w, r)
	if !ok { return }
	ctx, cancel := context.WithTimeout(r.Context(), 5*time.Second)
	defer cancel()
	if err := s.leaveCommunity(ctx, input.CommunityID, auth.Current(r).ID); errors.Is(err, errCommunityOwnerNeedsSuccessor) {
		http.Error(w, "assign another community leader first", http.StatusConflict); return
	} else if err != nil { http.Error(w, "unavailable", http.StatusServiceUnavailable); return }
	w.WriteHeader(http.StatusNoContent)
}

func (s *Service) updateSettings(w http.ResponseWriter, r *http.Request) {
	communityID := strings.ToLower(strings.TrimSpace(r.PathValue("id")))
	if !requestKeyPattern.MatchString(communityID) { http.Error(w,"unavailable",http.StatusNotFound); return }
	input, ok := parseCommunitySettings(w,r)
	if !ok { return }
	ctx,cancel := context.WithTimeout(r.Context(),4*time.Second); defer cancel()
	if err := s.updateCommunitySettings(ctx,communityID,auth.Current(r).ID,input); err != nil { http.Error(w,"unavailable",http.StatusNotFound); return }
	out(w,map[string]string{"community_id":communityID,"description":input.Description,"rules":input.Rules,"accent_color":input.AccentColor})
}

func (s *Service) addLike(ctx context.Context, postID, accountID string) (int64, error) {
	tag, err := s.DB.Exec(ctx, "INSERT INTO post_likes(post_id,account_id) SELECT p.id,$2::uuid FROM posts p JOIN memberships m ON m.community_id=p.community_id AND m.account_id=$2::uuid WHERE p.id=$1::uuid AND p.deleted_at IS NULL ON CONFLICT(post_id,account_id) DO NOTHING", postID, accountID)
	return tag.RowsAffected(), err
}

func (s *Service) removeLike(ctx context.Context, postID, accountID string) error {
	// DELETE remains safe on retry after the like row has already been removed.
	// The join to memberships limits removal to the signed-in member's community.
	var allowed bool
	if err := s.DB.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM posts p JOIN memberships m ON m.community_id=p.community_id WHERE p.id=$1::uuid AND p.deleted_at IS NULL AND m.account_id=$2::uuid)", postID, accountID).Scan(&allowed); err != nil { return err }
	if !allowed { return pgx.ErrNoRows }
	_, err := s.DB.Exec(ctx, "DELETE FROM post_likes l USING posts p,memberships m WHERE l.post_id=p.id AND p.community_id=m.community_id AND l.account_id=m.account_id AND p.id=$1::uuid AND l.account_id=$2::uuid", postID, accountID)
	return err
}

func (s *Service) like(w http.ResponseWriter, r *http.Request) {
	input, ok := parseLike(w, r)
	if !ok { return }
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	_, err := s.addLike(ctx, input.PostID, auth.Current(r).ID)
	if err != nil { http.Error(w, "unavailable", http.StatusServiceUnavailable); return }
	out(w, map[string]string{"post_id": input.PostID, "status": "liked"})
}

func (s *Service) unlike(w http.ResponseWriter, r *http.Request) {
	input, ok := parseLike(w, r)
	if !ok { return }
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	if err := s.removeLike(ctx, input.PostID, auth.Current(r).ID); err != nil {
		if errors.Is(err, pgx.ErrNoRows) { http.Error(w, "unavailable", http.StatusNotFound); return }
		http.Error(w, "unavailable", http.StatusServiceUnavailable); return
	}
	w.WriteHeader(http.StatusNoContent)
}

func (s *Service) removeComment(w http.ResponseWriter, r *http.Request) {
	input, ok := parseRemoveComment(w, r)
	if !ok { return }
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	if err := s.markCommentRemoved(ctx, input.CommentID, auth.Current(r).ID); err != nil {
		http.Error(w, "unavailable", http.StatusNotFound)
		return
	}
	w.WriteHeader(http.StatusNoContent)
}

func (s *Service) markCommentRemoved(ctx context.Context, commentID, accountID string) error {
	// Ownership and active community membership are checked in the same statement as the update.
	var removedID string
	err := s.DB.QueryRow(ctx, "UPDATE comments c SET deleted_at=COALESCE(c.deleted_at,now()) FROM posts p JOIN memberships m ON m.community_id=p.community_id WHERE c.post_id=p.id AND c.id=$1::uuid AND c.author_id=$2::uuid AND m.account_id=$2::uuid RETURNING c.id", commentID, accountID).Scan(&removedID)
	return err
}

func (s *Service) alias(w http.ResponseWriter, r *http.Request) {
	request, ok := parseAlias(w, r)
	if !ok {
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	accountID := auth.Current(r).ID
	err := s.saveAlias(ctx, request.CommunityID, accountID, request.Alias)
	if errors.Is(err, errAliasUnavailable) {
		http.Error(w, "unavailable", http.StatusNotFound)
		return
	}
	if err != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	out(w, map[string]string{"community_id": request.CommunityID, "alias": request.Alias})
}

func (s *Service) saveCommunityBio(w http.ResponseWriter, r *http.Request) {
	request, ok := parseBio(w, r)
	if !ok {
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	accountID := auth.Current(r).ID
	err := s.saveBio(ctx, request.CommunityID, accountID, request.Bio, request.Language)
	if errors.Is(err, errBioUnavailable) {
		http.Error(w, "unavailable", http.StatusNotFound)
		return
	}
	if err != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	out(w, map[string]string{"community_id": request.CommunityID, "bio": request.Bio, "language": request.Language})
}

func (s *Service) profile(w http.ResponseWriter, r *http.Request) {
	communityID, accountID, ok := parseProfileIDs(w, r)
	if !ok {
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	profile, err := s.readProfile(ctx, auth.Current(r).ID, communityID, accountID)
	if errors.Is(err, pgx.ErrNoRows) {
		http.Error(w, "unavailable", http.StatusNotFound)
		return
	}
	if err != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	out(w, profile)
}
func (s *Service) discover(w http.ResponseWriter, r *http.Request) {
	q := strings.TrimSpace(r.URL.Query().Get("q"))
	sort := r.URL.Query().Get("sort")
	if sort == "" {
		sort = "recent"
	}
	if len(q) > 80 || (sort != "recent" && sort != "popular") {
		http.Error(w, "invalid request", 400)
		return
	}
	orderBy := "c.created_at DESC"
	if sort == "popular" {
		orderBy = "members DESC,c.created_at DESC"
	}
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	query := "SELECT c.id,c.name,c.slug,(SELECT count(*) FROM memberships m WHERE m.community_id=c.id) AS members,c.description,c.rules,c.accent_color FROM communities c WHERE c.visibility='public' AND NOT EXISTS (SELECT 1 FROM memberships mine WHERE mine.community_id=c.id AND mine.account_id=$1::uuid) AND ($2='' OR c.name ILIKE '%' || $2 || '%' OR c.slug ILIKE '%' || $2 || '%') ORDER BY " + orderBy + " LIMIT 50"
	rows, err := s.DB.Query(ctx, query, auth.Current(r).ID, q)
	if err != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	defer rows.Close()
	type result struct {
		ID      string
		Name    string
		Slug    string
		Members int64
		Description string `json:"description"`
		Rules string `json:"rules"`
		AccentColor string `json:"accent_color"`
	}
	values := make([]result, 0)
	for rows.Next() {
		var v result
		if rows.Scan(&v.ID, &v.Name, &v.Slug, &v.Members, &v.Description, &v.Rules, &v.AccentColor) != nil {
			http.Error(w, "unavailable", 503)
			return
		}
		values = append(values, v)
	}
	out(w, values)
}
func decode(w http.ResponseWriter, r *http.Request, v any) bool {
	if !strings.HasPrefix(strings.ToLower(r.Header.Get("Content-Type")), "application/json") {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return false
	}
	r.Body = http.MaxBytesReader(w, r.Body, 16384)
	d := json.NewDecoder(r.Body)
	d.DisallowUnknownFields()
	if d.Decode(v) != nil {
		http.Error(w, "invalid request", 400)
		return false
	}
	var extra any
	if d.Decode(&extra) != io.EOF {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return false
	}
	return true
}
func out(w http.ResponseWriter, v any) {
	w.Header().Set("Content-Type", "application/json")
	w.Header().Set("Cache-Control", "no-store")
	_ = json.NewEncoder(w).Encode(v)
}

func parseAlias(w http.ResponseWriter, r *http.Request) (aliasInput, bool) {
	var value aliasInput
	if !decode(w, r, &value) {
		return value, false
	}
	value.CommunityID = strings.ToLower(strings.TrimSpace(value.CommunityID))
	value.Alias = strings.TrimSpace(value.Alias)
	if !requestKeyPattern.MatchString(value.CommunityID) || utf8.RuneCountInString(value.Alias) < 1 || utf8.RuneCountInString(value.Alias) > 32 {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return aliasInput{}, false
	}
	return value, true
}

func parseBio(w http.ResponseWriter, r *http.Request) (bioInput, bool) {
	var value bioInput
	if !decode(w, r, &value) {
		return value, false
	}
	value.CommunityID = strings.ToLower(strings.TrimSpace(value.CommunityID))
	value.Bio = strings.TrimSpace(value.Bio)
	value.Language = strings.TrimSpace(value.Language)
	if !requestKeyPattern.MatchString(value.CommunityID) || utf8.RuneCountInString(value.Bio) > 500 || !languagePattern.MatchString(value.Language) {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return bioInput{}, false
	}
	return value, true
}

func parseProfileIDs(w http.ResponseWriter, r *http.Request) (string, string, bool) {
	communityID := strings.ToLower(strings.TrimSpace(r.URL.Query().Get("community_id")))
	accountID := strings.ToLower(strings.TrimSpace(r.URL.Query().Get("account_id")))
	if !requestKeyPattern.MatchString(communityID) || !requestKeyPattern.MatchString(accountID) {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return "", "", false
	}
	return communityID, accountID, true
}

func (s *Service) saveAlias(ctx context.Context, communityID, accountID, alias string) error {
	var savedCommunity string
	err := s.DB.QueryRow(ctx, "INSERT INTO community_aliases(community_id,account_id,alias) SELECT m.community_id,$2::uuid,$3 FROM memberships m WHERE m.community_id=$1::uuid AND m.account_id=$2::uuid ON CONFLICT (community_id,account_id) DO UPDATE SET alias=EXCLUDED.alias,updated_at=now() WHERE community_aliases.alias IS DISTINCT FROM EXCLUDED.alias RETURNING community_id", communityID, accountID, alias).Scan(&savedCommunity)
	if errors.Is(err, pgx.ErrNoRows) {
		err = s.DB.QueryRow(ctx, "SELECT community_id FROM community_aliases WHERE community_id=$1::uuid AND account_id=$2::uuid", communityID, accountID).Scan(&savedCommunity)
		if errors.Is(err, pgx.ErrNoRows) {
			return errAliasUnavailable
		}
	}
	return err
}

func (s *Service) saveBio(ctx context.Context, communityID, accountID, bio, language string) error {
	var savedCommunity string
	err := s.DB.QueryRow(ctx, "INSERT INTO community_profiles(community_id,account_id,bio,language) SELECT m.community_id,$2::uuid,$3,$4 FROM memberships m WHERE m.community_id=$1::uuid AND m.account_id=$2::uuid ON CONFLICT (community_id,account_id) DO UPDATE SET bio=EXCLUDED.bio,language=EXCLUDED.language,updated_at=now() WHERE community_profiles.bio IS DISTINCT FROM EXCLUDED.bio OR community_profiles.language IS DISTINCT FROM EXCLUDED.language RETURNING community_id", communityID, accountID, bio, language).Scan(&savedCommunity)
	if errors.Is(err, pgx.ErrNoRows) {
		err = s.DB.QueryRow(ctx, "SELECT community_id FROM community_profiles WHERE community_id=$1::uuid AND account_id=$2::uuid", communityID, accountID).Scan(&savedCommunity)
		if errors.Is(err, pgx.ErrNoRows) {
			return errBioUnavailable
		}
	}
	return err
}

func (s *Service) readProfile(ctx context.Context, viewerID, communityID, accountID string) (communityProfile, error) {
	var profile communityProfile
	err := s.DB.QueryRow(ctx, "SELECT a.id,a.display_name,ca.alias,COALESCE(cp.bio,''),COALESCE(cp.language,'es') FROM accounts a JOIN memberships target ON target.account_id=a.id AND target.community_id=$1::uuid LEFT JOIN community_aliases ca ON ca.community_id=target.community_id AND ca.account_id=target.account_id LEFT JOIN community_profiles cp ON cp.community_id=target.community_id AND cp.account_id=target.account_id WHERE a.id=$2::uuid AND EXISTS (SELECT 1 FROM memberships viewer WHERE viewer.community_id=target.community_id AND viewer.account_id=$3::uuid)", communityID, accountID, viewerID).Scan(&profile.AccountID, &profile.DisplayName, &profile.Alias, &profile.Bio, &profile.Language)
	return profile, err
}
func (s *Service) list(w http.ResponseWriter, r *http.Request) {
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	rows, e := s.DB.Query(ctx, "SELECT c.id,c.name,c.slug,c.visibility,m.role,m.last_visited_at,c.description,c.rules,c.accent_color FROM memberships m JOIN communities c ON c.id=m.community_id WHERE m.account_id=$1::uuid ORDER BY m.last_visited_at DESC NULLS LAST,m.joined_at DESC LIMIT 100", auth.Current(r).ID)
	if e != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	defer rows.Close()
	type membership struct {
		ID            string     `json:"id"`
		Name          string     `json:"name"`
		Slug          string     `json:"slug"`
		Visibility    string     `json:"visibility"`
		Role          string     `json:"role"`
		LastVisitedAt *time.Time `json:"last_visited_at"`
		Description string `json:"description"`
		Rules string `json:"rules"`
		AccentColor string `json:"accent_color"`
	}
	v := make([]membership, 0)
	for rows.Next() {
		var x membership
		if rows.Scan(&x.ID, &x.Name, &x.Slug, &x.Visibility, &x.Role, &x.LastVisitedAt, &x.Description, &x.Rules, &x.AccentColor) != nil {
			http.Error(w, "unavailable", 503)
			return
		}
		v = append(v, x)
	}
	out(w, v)
}

func (s *Service) recent(w http.ResponseWriter, r *http.Request) {
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	rows, e := s.DB.Query(ctx, "SELECT p.id,p.community_id,c.name,p.title,p.body,p.created_at,a.display_name,p.author_id FROM posts p JOIN memberships m ON m.community_id=p.community_id AND m.account_id=$1::uuid JOIN communities c ON c.id=p.community_id JOIN accounts a ON a.id=p.author_id WHERE p.deleted_at IS NULL ORDER BY p.created_at DESC,p.id DESC LIMIT 50", auth.Current(r).ID)
	if e != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	defer rows.Close()
	type recentItem struct {
		ID            string    `json:"id"`
		CommunityID   string    `json:"community_id"`
		CommunityName string    `json:"community_name"`
		Title         string    `json:"title"`
		Body          string    `json:"body"`
		CreatedAt     time.Time `json:"created_at"`
		Author        string    `json:"author"`
		AuthorID      string    `json:"author_id"`
	}
	values := make([]recentItem, 0)
	for rows.Next() {
		var value recentItem
		if rows.Scan(&value.ID, &value.CommunityID, &value.CommunityName, &value.Title, &value.Body, &value.CreatedAt, &value.Author, &value.AuthorID) != nil {
			http.Error(w, "unavailable", http.StatusServiceUnavailable)
			return
		}
		values = append(values, value)
	}
	if rows.Err() != nil {
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	out(w, values)
}

func (s *Service) create(w http.ResponseWriter, r *http.Request) {
	var x input
	if !decode(w, r, &x) {
		return
	}
	x.Name = strings.TrimSpace(x.Name)
	x.Slug = strings.ToLower(strings.TrimSpace(x.Slug))
	if len(x.Name) < 2 || len(x.Name) > 60 || !slugPattern.MatchString(x.Slug) {
		http.Error(w, "invalid request", 400)
		return
	}
	if x.Visibility == "" {
		x.Visibility = "public"
	}
	if x.Visibility != "public" && x.Visibility != "private" {
		http.Error(w, "invalid request", 400)
		return
	}
	requestKey := strings.ToLower(strings.TrimSpace(r.Header.Get("Idempotency-Key")))
	if !requestKeyPattern.MatchString(requestKey) {
		http.Error(w, "invalid idempotency key", http.StatusBadRequest)
		return
	}
	requestHash := sha256.Sum256([]byte(x.Name + "\x00" + x.Slug + "\x00" + x.Visibility))
	ctx, cancel := context.WithTimeout(r.Context(), 5*time.Second)
	defer cancel()
	tx, e := s.DB.Begin(ctx)
	if e != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	defer tx.Rollback(ctx)
	var id string
	e = tx.QueryRow(ctx, "INSERT INTO communities(name,slug,visibility,owner_id,create_request_key,create_request_hash) VALUES($1,$2,$3,$4::uuid,$5::uuid,$6) ON CONFLICT (owner_id,create_request_key) WHERE create_request_key IS NOT NULL DO NOTHING RETURNING id", x.Name, x.Slug, x.Visibility, auth.Current(r).ID, requestKey, requestHash[:]).Scan(&id)
	if e == pgx.ErrNoRows {
		var existingHash []byte
		var existing item
		e = tx.QueryRow(ctx, "SELECT id,name,slug,visibility,create_request_hash FROM communities WHERE owner_id=$1::uuid AND create_request_key=$2::uuid", auth.Current(r).ID, requestKey).Scan(&existing.ID, &existing.Name, &existing.Slug, &existing.Visibility, &existingHash)
		if e != nil {
			http.Error(w, "unavailable", http.StatusServiceUnavailable)
			return
		}
		if !bytes.Equal(existingHash, requestHash[:]) {
			http.Error(w, "idempotency key reused", http.StatusConflict)
			return
		}
		out(w, map[string]string{"id": existing.ID, "name": existing.Name, "slug": existing.Slug, "visibility": existing.Visibility})
		return
	}
	if e != nil {
		http.Error(w, "community unavailable", 409)
		return
	}
	_, e = tx.Exec(ctx, "INSERT INTO memberships(community_id,account_id,role) VALUES($1::uuid,$2::uuid,'leader')", id, auth.Current(r).ID)
	if e != nil || tx.Commit(ctx) != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	out(w, map[string]string{"id": id, "name": x.Name, "slug": x.Slug, "visibility": x.Visibility})
}
func (s *Service) join(w http.ResponseWriter, r *http.Request) {
	communityID := strings.ToLower(r.PathValue("id"))
	if !requestKeyPattern.MatchString(communityID) {
		http.Error(w, "community unavailable", http.StatusNotFound)
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 5*time.Second)
	defer cancel()
	if e := s.joinPublic(ctx, communityID, auth.Current(r).ID); e != nil {
		if errors.Is(e, errCommunityUnavailable) {
			http.Error(w, "community unavailable", http.StatusNotFound)
			return
		}
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	out(w, map[string]string{"community_id": communityID, "status": "active"})
}

func (s *Service) joinPublic(ctx context.Context, communityID, accountID string) error {
	tag, e := s.DB.Exec(ctx, "INSERT INTO memberships(community_id,account_id) SELECT id,$2::uuid FROM communities WHERE id=$1::uuid AND visibility='public' ON CONFLICT DO NOTHING", communityID, accountID)
	if e != nil {
		return e
	}
	if tag.RowsAffected() == 0 {
		var ok bool
		e = s.DB.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM memberships WHERE community_id=$1::uuid AND account_id=$2::uuid)", communityID, accountID).Scan(&ok)
		if e != nil {
			return e
		}
		if !ok {
			return errCommunityUnavailable
		}
	}
	return nil
}
func (s *Service) member(ctx context.Context, c, u string) bool {
	var ok bool
	return s.DB.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM memberships WHERE community_id=$1::uuid AND account_id=$2::uuid)", c, u).Scan(&ok) == nil && ok
}
func (s *Service) feed(w http.ResponseWriter, r *http.Request) {
	category := strings.TrimSpace(r.URL.Query().Get("category"))
	if category != "" && !map[string]bool{"general": true, "pregunta": true, "anuncio": true, "guia": true}[category] {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	if !s.member(ctx, r.PathValue("id"), auth.Current(r).ID) {
		http.Error(w, "unavailable", 404)
		return
	}
	if _, e := s.DB.Exec(ctx, "UPDATE memberships SET last_visited_at=now() WHERE community_id=$1::uuid AND account_id=$2::uuid", r.PathValue("id"), auth.Current(r).ID); e != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	rows, e := s.DB.Query(ctx, "SELECT p.id,p.title,p.body,p.created_at,a.display_name,p.author_id,p.version,p.category,(SELECT count(*)::int FROM post_likes l WHERE l.post_id=p.id),EXISTS(SELECT 1 FROM post_likes mine WHERE mine.post_id=p.id AND mine.account_id=$2::uuid) FROM posts p JOIN accounts a ON a.id=p.author_id JOIN memberships me ON me.community_id=p.community_id AND me.account_id=$2::uuid WHERE p.community_id=$1::uuid AND p.deleted_at IS NULL AND ($3='' OR p.category=$3) ORDER BY p.created_at DESC,p.id DESC LIMIT 50", r.PathValue("id"), auth.Current(r).ID, category)
	if e != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	defer rows.Close()
	v := make([]item, 0)
	for rows.Next() {
		var x item
		if rows.Scan(&x.ID, &x.Title, &x.Body, &x.CreatedAt, &x.Author, &x.AuthorID, &x.Version, &x.Category, &x.LikesCount, &x.LikedByMe) != nil {
			http.Error(w, "unavailable", 503)
			return
		}
		v = append(v, x)
	}
	out(w, v)
}
func (s *Service) post(w http.ResponseWriter, r *http.Request) {
	var x input
	if !decode(w, r, &x) {
		return
	}
	x.Title = strings.TrimSpace(x.Title)
	x.Body = strings.TrimSpace(x.Body)
	if len(x.Title) < 1 || len(x.Title) > 120 || len(x.Body) < 1 || len(x.Body) > 12000 {
		http.Error(w, "invalid request", 400)
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 5*time.Second)
	defer cancel()
	if !s.member(ctx, r.PathValue("id"), auth.Current(r).ID) {
		http.Error(w, "unavailable", 404)
		return
	}
	requestKey := strings.ToLower(strings.TrimSpace(r.Header.Get("Idempotency-Key")))
	if requestKey != "" && !requestKeyPattern.MatchString(requestKey) {
		http.Error(w, "invalid idempotency key", http.StatusBadRequest)
		return
	}
	requestHash := sha256.Sum256([]byte(r.PathValue("id") + "\x00" + x.Title + "\x00" + x.Body))
	id, e := s.createPost(ctx, r.PathValue("id"), auth.Current(r).ID, x.Title, x.Body, requestKey, requestHash[:])
	if e != nil {
		if errors.Is(e, errIdempotencyConflict) {
			http.Error(w, "idempotency key reused", http.StatusConflict)
			return
		}
		http.Error(w, "unavailable", 503)
		return
	}
	out(w, map[string]string{"id": id})
}

func (s *Service) createPost(ctx context.Context, communityID, authorID, title, body, requestKey string, requestHash []byte) (string, error) {
	var id string
	if requestKey == "" {
		e := s.DB.QueryRow(ctx, "INSERT INTO posts(community_id,author_id,title,body) VALUES($1::uuid,$2::uuid,$3,$4) RETURNING id", communityID, authorID, title, body).Scan(&id)
		return id, e
	}
	e := s.DB.QueryRow(ctx, "INSERT INTO posts(community_id,author_id,title,body,create_request_key,create_request_hash) VALUES($1::uuid,$2::uuid,$3,$4,$5::uuid,$6) ON CONFLICT (author_id,create_request_key) WHERE create_request_key IS NOT NULL DO NOTHING RETURNING id", communityID, authorID, title, body, requestKey, requestHash).Scan(&id)
	if e == nil || !errors.Is(e, pgx.ErrNoRows) {
		return id, e
	}
	var existingHash []byte
	e = s.DB.QueryRow(ctx, "SELECT id,create_request_hash FROM posts WHERE author_id=$1::uuid AND create_request_key=$2::uuid", authorID, requestKey).Scan(&id, &existingHash)
	if e != nil {
		return "", e
	}
	if !bytes.Equal(existingHash, requestHash) {
		return "", errIdempotencyConflict
	}
	return id, nil
}

func (s *Service) comments(w http.ResponseWriter, r *http.Request) {
	ctx, cancel := context.WithTimeout(r.Context(), 4*time.Second)
	defer cancel()
	var c string
	if e := s.DB.QueryRow(ctx, "SELECT community_id FROM posts WHERE id=$1::uuid AND deleted_at IS NULL", r.PathValue("id")).Scan(&c); e != nil || !s.member(ctx, c, auth.Current(r).ID) {
		http.Error(w, "unavailable", 404)
		return
	}
	rows, e := s.DB.Query(ctx, "SELECT c.id,c.body,c.created_at,a.display_name,c.author_id,c.parent_comment_id FROM comments c JOIN accounts a ON a.id=c.author_id WHERE c.post_id=$1::uuid AND c.deleted_at IS NULL ORDER BY c.created_at,c.id LIMIT 100", r.PathValue("id"))
	if e != nil {
		http.Error(w, "unavailable", 503)
		return
	}
	defer rows.Close()
	v := make([]item, 0)
	for rows.Next() {
		var x item
		if rows.Scan(&x.ID, &x.Body, &x.CreatedAt, &x.Author, &x.AuthorID, &x.ParentCommentID) != nil {
			http.Error(w, "unavailable", 503)
			return
		}
		v = append(v, x)
	}
	out(w, v)
}

func (s *Service) reply(w http.ResponseWriter, r *http.Request) {
	request, ok := parseReply(w, r)
	if !ok { return }
	ctx, cancel := context.WithTimeout(r.Context(), 5*time.Second)
	defer cancel()
	var allowed bool
	if err := s.DB.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM posts p JOIN memberships m ON m.community_id=p.community_id AND m.account_id=$3::uuid JOIN comments parent ON parent.id=$2::uuid AND parent.post_id=p.id AND parent.parent_comment_id IS NULL WHERE p.id=$1::uuid AND p.deleted_at IS NULL)", request.PostID, request.ParentCommentID, auth.Current(r).ID).Scan(&allowed); err != nil || !allowed {
		http.Error(w, "unavailable", http.StatusNotFound)
		return
	}
	requestKey := strings.ToLower(strings.TrimSpace(r.Header.Get("Idempotency-Key")))
	if requestKey != "" && !requestKeyPattern.MatchString(requestKey) { http.Error(w, "invalid idempotency key", http.StatusBadRequest); return }
	hash := sha256.Sum256([]byte(request.PostID + "\x00" + request.ParentCommentID + "\x00" + request.Body))
	id, err := s.createReply(ctx, request, auth.Current(r).ID, requestKey, hash[:])
	if errors.Is(err, errCommentUnavailable) { http.Error(w, "unavailable", http.StatusNotFound); return }
	if errors.Is(err, errIdempotencyConflict) { http.Error(w, "idempotency key reused", http.StatusConflict); return }
	if err != nil { http.Error(w, "unavailable", http.StatusServiceUnavailable); return }
	out(w, map[string]string{"id": id})
}

func (s *Service) createReply(ctx context.Context, request replyInput, authorID, requestKey string, requestHash []byte) (string, error) {
	var id string
	var err error
	if requestKey == "" {
		err = s.DB.QueryRow(ctx, "INSERT INTO comments(post_id,parent_comment_id,author_id,body) SELECT p.id,parent.id,$3::uuid,$4 FROM posts p JOIN memberships m ON m.community_id=p.community_id AND m.account_id=$3::uuid JOIN comments parent ON parent.id=$2::uuid AND parent.post_id=p.id AND parent.parent_comment_id IS NULL WHERE p.id=$1::uuid AND p.deleted_at IS NULL RETURNING comments.id", request.PostID, request.ParentCommentID, authorID, request.Body).Scan(&id)
	} else {
		err = s.DB.QueryRow(ctx, "INSERT INTO comments(post_id,parent_comment_id,author_id,body,create_request_key,create_request_hash) SELECT p.id,parent.id,$3::uuid,$4,$5::uuid,$6 FROM posts p JOIN memberships m ON m.community_id=p.community_id AND m.account_id=$3::uuid JOIN comments parent ON parent.id=$2::uuid AND parent.post_id=p.id AND parent.parent_comment_id IS NULL WHERE p.id=$1::uuid AND p.deleted_at IS NULL ON CONFLICT (author_id,create_request_key) WHERE create_request_key IS NOT NULL DO NOTHING RETURNING comments.id", request.PostID, request.ParentCommentID, authorID, request.Body, requestKey, requestHash).Scan(&id)
	}
	if errors.Is(err, pgx.ErrNoRows) && requestKey != "" {
		var priorHash []byte
		err = s.DB.QueryRow(ctx, "SELECT id,create_request_hash FROM comments WHERE author_id=$1::uuid AND create_request_key=$2::uuid", authorID, requestKey).Scan(&id, &priorHash)
		if errors.Is(err, pgx.ErrNoRows) { return "", errCommentUnavailable }
		if err != nil { return "", err }
		if !bytes.Equal(priorHash, requestHash) { return "", errIdempotencyConflict }
		return id, nil
	}
	if errors.Is(err, pgx.ErrNoRows) { return "", errCommentUnavailable }
	return id, err
}
func (s *Service) comment(w http.ResponseWriter, r *http.Request) {
	var x input
	if !decode(w, r, &x) {
		return
	}
	x.Body = strings.TrimSpace(x.Body)
	if len(x.Body) < 1 || len(x.Body) > 2000 {
		http.Error(w, "invalid request", 400)
		return
	}
	ctx, cancel := context.WithTimeout(r.Context(), 5*time.Second)
	defer cancel()
	requestKey := strings.ToLower(strings.TrimSpace(r.Header.Get("Idempotency-Key")))
	if requestKey != "" && !requestKeyPattern.MatchString(requestKey) {
		http.Error(w, "invalid idempotency key", http.StatusBadRequest)
		return
	}
	requestHash := sha256.Sum256([]byte(r.PathValue("id") + "\x00" + x.Body))
	id, e := s.createComment(ctx, r.PathValue("id"), auth.Current(r).ID, x.Body, requestKey, requestHash[:])
	if e != nil {
		if errors.Is(e, errCommentUnavailable) {
			http.Error(w, "unavailable", http.StatusNotFound)
			return
		}
		if errors.Is(e, errIdempotencyConflict) {
			http.Error(w, "idempotency key reused", http.StatusConflict)
			return
		}
		http.Error(w, "unavailable", http.StatusServiceUnavailable)
		return
	}
	out(w, map[string]string{"id": id})
}

func (s *Service) createComment(ctx context.Context, postID, authorID, body, requestKey string, requestHash []byte) (string, error) {
	var id string
	var e error
	if requestKey == "" {
		e = s.DB.QueryRow(ctx, "INSERT INTO comments(post_id,author_id,body) SELECT p.id,$2::uuid,$3 FROM posts p JOIN memberships m ON m.community_id=p.community_id AND m.account_id=$2::uuid WHERE p.id=$1::uuid AND p.deleted_at IS NULL RETURNING comments.id", postID, authorID, body).Scan(&id)
	} else {
		e = s.DB.QueryRow(ctx, "INSERT INTO comments(post_id,author_id,body,create_request_key,create_request_hash) SELECT p.id,$2::uuid,$3,$4::uuid,$5 FROM posts p JOIN memberships m ON m.community_id=p.community_id AND m.account_id=$2::uuid WHERE p.id=$1::uuid AND p.deleted_at IS NULL ON CONFLICT (author_id,create_request_key) WHERE create_request_key IS NOT NULL DO NOTHING RETURNING comments.id", postID, authorID, body, requestKey, requestHash).Scan(&id)
	}
	if errors.Is(e, pgx.ErrNoRows) && requestKey != "" {
		var existingHash []byte
		e = s.DB.QueryRow(ctx, "SELECT id,create_request_hash FROM comments WHERE author_id=$1::uuid AND create_request_key=$2::uuid", authorID, requestKey).Scan(&id, &existingHash)
		if errors.Is(e, pgx.ErrNoRows) {
			return "", errCommentUnavailable
		}
		if e != nil {
			return "", e
		}
		if !bytes.Equal(existingHash, requestHash) {
			return "", errIdempotencyConflict
		}
		return id, nil
	}
	if errors.Is(e, pgx.ErrNoRows) {
		return "", errCommentUnavailable
	}
	return id, e
}
