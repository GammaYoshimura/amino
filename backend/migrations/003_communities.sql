CREATE TABLE communities (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name text NOT NULL CHECK (length(btrim(name)) BETWEEN 2 AND 60),
    slug text NOT NULL UNIQUE CHECK (slug ~ '^[a-z0-9][a-z0-9-]{1,39}$'),
    visibility text NOT NULL DEFAULT 'public' CHECK (visibility IN ('public','private')),
    owner_id uuid NOT NULL REFERENCES accounts(id),
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE memberships (
    community_id uuid NOT NULL REFERENCES communities(id) ON DELETE CASCADE,
    account_id uuid NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
    role text NOT NULL DEFAULT 'member' CHECK (role IN ('leader','member')),
    joined_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (community_id, account_id)
);
CREATE INDEX memberships_account_idx ON memberships(account_id, joined_at DESC);
CREATE TABLE posts (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    community_id uuid NOT NULL REFERENCES communities(id) ON DELETE CASCADE,
    author_id uuid NOT NULL REFERENCES accounts(id),
    title text NOT NULL CHECK (length(btrim(title)) BETWEEN 1 AND 120),
    body text NOT NULL CHECK (length(btrim(body)) BETWEEN 1 AND 12000),
    created_at timestamptz NOT NULL DEFAULT now(),
    deleted_at timestamptz
);
CREATE INDEX posts_feed_idx ON posts(community_id, created_at DESC, id DESC) WHERE deleted_at IS NULL;
CREATE TABLE comments (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    post_id uuid NOT NULL REFERENCES posts(id) ON DELETE CASCADE,
    author_id uuid NOT NULL REFERENCES accounts(id),
    body text NOT NULL CHECK (length(btrim(body)) BETWEEN 1 AND 2000),
    created_at timestamptz NOT NULL DEFAULT now(),
    deleted_at timestamptz
);
CREATE INDEX comments_post_idx ON comments(post_id, created_at, id) WHERE deleted_at IS NULL;
GRANT SELECT, INSERT ON communities, memberships, posts, comments TO amino;
