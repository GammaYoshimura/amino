ALTER TABLE memberships
    ADD COLUMN last_visited_at timestamptz;

CREATE INDEX memberships_account_last_visited_idx
    ON memberships(account_id, last_visited_at DESC NULLS LAST, joined_at DESC);

GRANT UPDATE (last_visited_at) ON memberships TO amino;
