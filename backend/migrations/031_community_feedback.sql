CREATE TABLE community_feedback (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    community_id uuid NOT NULL REFERENCES communities(id) ON DELETE CASCADE,
    account_id uuid NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
    category text NOT NULL CHECK (category IN ('bug','idea','other')),
    body text NOT NULL CHECK (length(btrim(body)) BETWEEN 20 AND 2000),
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX community_feedback_feed_idx
    ON community_feedback(community_id, created_at DESC, id DESC);
CREATE INDEX community_feedback_account_time_idx
    ON community_feedback(account_id, created_at DESC);
GRANT SELECT, INSERT ON community_feedback TO amino;
