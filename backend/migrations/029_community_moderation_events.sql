CREATE TABLE community_moderation_events (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    community_id uuid NOT NULL REFERENCES communities(id) ON DELETE CASCADE,
    actor_id uuid REFERENCES accounts(id) ON DELETE SET NULL,
    target_id uuid REFERENCES accounts(id) ON DELETE SET NULL,
    action text NOT NULL CHECK (action IN ('leader_added','member_removed','ownership_transferred')),
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX community_moderation_events_feed_idx
    ON community_moderation_events(community_id, created_at DESC, id DESC);
GRANT SELECT, INSERT ON community_moderation_events TO amino;
