CREATE INDEX comments_active_owner_idx ON comments(author_id, post_id, created_at DESC)
    WHERE deleted_at IS NULL;
