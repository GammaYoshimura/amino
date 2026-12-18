ALTER TABLE sessions
    ADD COLUMN id uuid NOT NULL DEFAULT gen_random_uuid(),
    ADD COLUMN device_label text NOT NULL DEFAULT 'Other'
        CHECK (device_label IN ('Android', 'iOS', 'Web', 'Desktop', 'Other'));

ALTER TABLE sessions ADD CONSTRAINT sessions_id_unique UNIQUE (id);
