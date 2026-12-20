ALTER TABLE comments
    ADD COLUMN parent_comment_id uuid;

CREATE UNIQUE INDEX comments_id_post_unique ON comments(id, post_id);
ALTER TABLE comments
    ADD CONSTRAINT comments_parent_same_post
    FOREIGN KEY (parent_comment_id, post_id)
    REFERENCES comments(id, post_id) ON DELETE CASCADE;
CREATE INDEX comments_parent_idx ON comments(post_id, parent_comment_id, created_at, id)
    WHERE deleted_at IS NULL;
