CREATE TABLE players (
    player_id SERIAL PRIMARY KEY,
    team_id INT REFERENCES teams(team_id) ON DELETE SET NULL,
    full_name VARCHAR(100) NOT NULL,
    batting_style VARCHAR(50),
    bowling_style VARCHAR(50),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);
