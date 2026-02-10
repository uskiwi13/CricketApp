CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    team_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_teams_user ON teams(user_id);

CREATE TABLE players (
    player_id SERIAL PRIMARY KEY,
    team_id INT REFERENCES teams(team_id) ON DELETE SET NULL,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    batting_style VARCHAR(50),
    bowling_style VARCHAR(50),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_players_team ON players(team_id);

CREATE TABLE skill_definitions (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL,
    visibility VARCHAR(10) NOT NULL,
    trainable BOOLEAN NOT NULL DEFAULT TRUE,
    changes_with_matches BOOLEAN NOT NULL DEFAULT FALSE,
    decays_if_not_trained BOOLEAN NOT NULL DEFAULT FALSE,
    permanent BOOLEAN NOT NULL DEFAULT FALSE,
    display_divisor INT NOT NULL DEFAULT 100,
    description TEXT
);

CREATE INDEX idx_skill_definitions_category ON skill_definitions(category);
CREATE INDEX idx_skill_definitions_visibility ON skill_definitions(visibility);

CREATE TABLE player_skills (
    player_id INT NOT NULL REFERENCES players(player_id) ON DELETE CASCADE,
    skill_id INT NOT NULL REFERENCES skill_definitions(skill_id) ON DELETE CASCADE,
    value_1000 INT NOT NULL,
    last_updated TIMESTAMP NOT NULL DEFAULT NOW(),
    PRIMARY KEY (player_id, skill_id)
);

CREATE INDEX idx_player_skills_player ON player_skills(player_id);
CREATE INDEX idx_player_skills_skill ON player_skills(skill_id);
