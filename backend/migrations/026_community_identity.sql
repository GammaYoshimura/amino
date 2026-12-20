ALTER TABLE communities
    ADD COLUMN description text NOT NULL DEFAULT '' CHECK (length(description) <= 500),
    ADD COLUMN rules text NOT NULL DEFAULT '' CHECK (length(rules) <= 2000),
    ADD COLUMN accent_color text NOT NULL DEFAULT '#6750A4' CHECK (accent_color ~ '^#[0-9A-Fa-f]{6}$');
GRANT UPDATE ON communities TO amino;
