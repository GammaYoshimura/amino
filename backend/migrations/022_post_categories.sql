ALTER TABLE posts ADD COLUMN category text NOT NULL DEFAULT 'general'
    CHECK (category IN ('general','pregunta','anuncio','guia'));
CREATE INDEX posts_community_category_idx ON posts(community_id, category, created_at DESC)
    WHERE deleted_at IS NULL;
