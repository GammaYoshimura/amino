CREATE INDEX posts_recent_idx
    ON posts(created_at DESC, id DESC)
    WHERE deleted_at IS NULL;
