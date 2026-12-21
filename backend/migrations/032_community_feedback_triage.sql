ALTER TABLE community_feedback
    ADD COLUMN status text NOT NULL DEFAULT 'new'
        CHECK (status IN ('new','reviewed','resolved')),
    ADD COLUMN reviewed_by uuid REFERENCES accounts(id) ON DELETE SET NULL,
    ADD COLUMN reviewed_at timestamptz;
CREATE INDEX community_feedback_status_idx
    ON community_feedback(community_id, status, created_at DESC);
