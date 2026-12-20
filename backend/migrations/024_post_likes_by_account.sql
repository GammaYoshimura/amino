CREATE INDEX post_likes_account_idx ON post_likes(account_id, created_at DESC, post_id);
