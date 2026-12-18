CREATE TABLE daily_checkins (
    account_id uuid NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
    checkin_date date NOT NULL DEFAULT CURRENT_DATE,
    created_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (account_id, checkin_date)
);
CREATE INDEX daily_checkins_recent ON daily_checkins(account_id, checkin_date DESC);

CREATE TABLE account_achievements (
    account_id uuid NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
    achievement_code text NOT NULL CHECK (achievement_code IN ('seven_day_checkin')),
    earned_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (account_id, achievement_code)
);

GRANT SELECT, INSERT ON daily_checkins, account_achievements TO amino;
