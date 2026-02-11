-- ============================================
-- USERS (game players)
-- ============================================
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ============================================
-- TEAMS (owned by users)
-- ============================================
CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    team_name VARCHAR(100) NOT NULL,
    country VARCHAR(100),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_teams_user ON teams(user_id);

-- ============================================
-- PLAYERS
-- ============================================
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

-- ============================================
-- SKILL DEFINITIONS (dynamic ontology)
-- ============================================
CREATE TABLE skill_definitions (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL,
    visibility VARCHAR(10) NOT NULL,     -- visible / hidden
    trainable BOOLEAN NOT NULL DEFAULT TRUE,
    changes_with_matches BOOLEAN NOT NULL DEFAULT FALSE,
    decays_if_not_trained BOOLEAN NOT NULL DEFAULT FALSE,
    permanent BOOLEAN NOT NULL DEFAULT FALSE,
    display_divisor INT NOT NULL DEFAULT 100,
    description TEXT
);

CREATE INDEX idx_skill_definitions_category ON skill_definitions(category);
CREATE INDEX idx_skill_definitions_visibility ON skill_definitions(visibility);

-- ============================================
-- PLAYER SKILLS (value per skill)
-- ============================================
CREATE TABLE player_skills (
    player_id INT NOT NULL REFERENCES players(player_id) ON DELETE CASCADE,
    skill_id INT NOT NULL REFERENCES skill_definitions(skill_id) ON DELETE CASCADE,
    value_1000 INT NOT NULL,             -- internal scale 0–1000
    last_updated TIMESTAMP NOT NULL DEFAULT NOW(),
    PRIMARY KEY (player_id, skill_id)
);

CREATE INDEX idx_player_skills_player ON player_skills(player_id);
CREATE INDEX idx_player_skills_skill ON player_skills(skill_id);

-- ============================================
-- MATCHES (simulation metadata)
-- ============================================
CREATE TABLE matches (
    match_id SERIAL PRIMARY KEY,
    match_type VARCHAR(20) NOT NULL,     -- T20, ODI, FC, etc.
    match_date DATE NOT NULL,
    venue VARCHAR(100),
    team1_id INT REFERENCES teams(team_id),
    team2_id INT REFERENCES teams(team_id),
    toss_winner_team_id INT REFERENCES teams(team_id),
    toss_decision VARCHAR(10),           -- Bat / Bowl
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ============================================
-- MATCH PARTICIPANTS (rosters)
-- ============================================
CREATE TABLE match_participants (
    match_id INT NOT NULL REFERENCES matches(match_id) ON DELETE CASCADE,
    player_id INT NOT NULL REFERENCES players(player_id),
    team_id INT NOT NULL REFERENCES teams(team_id),
    is_captain BOOLEAN DEFAULT FALSE,
    is_keeper BOOLEAN DEFAULT FALSE,
    batting_position INT,
    played BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (match_id, player_id)
);

-- ============================================
-- BALL-BY-BALL (simulation output)
-- ============================================
CREATE TABLE ball_by_ball (
    ball_id SERIAL PRIMARY KEY,
    match_id INT NOT NULL REFERENCES matches(match_id) ON DELETE CASCADE,
    over_number INT NOT NULL,
    ball_number INT NOT NULL,
    bowler_id INT NOT NULL REFERENCES players(player_id),
    batter_id INT NOT NULL REFERENCES players(player_id),
    runs_scored INT DEFAULT 0,
    extra_type VARCHAR(20),
    extra_runs INT DEFAULT 0,
    dismissal_type VARCHAR(50),
    fielder_id INT REFERENCES players(player_id)
);

CREATE INDEX idx_bbb_match ON ball_by_ball(match_id);
CREATE INDEX idx_bbb_bowler ON ball_by_ball(bowler_id);
CREATE INDEX idx_bbb_batter ON ball_by_ball(batter_id);

-- ============================================
-- PLAYER MATCH STATS (derived performance)
-- ============================================
CREATE TABLE player_match_stats (
    match_id INT NOT NULL REFERENCES matches(match_id) ON DELETE CASCADE,
    player_id INT NOT NULL REFERENCES players(player_id),
    team_id INT NOT NULL REFERENCES teams(team_id),
    runs_scored INT DEFAULT 0,
    balls_faced INT DEFAULT 0,
    fours INT DEFAULT 0,
    sixes INT DEFAULT 0,
    wickets INT DEFAULT 0,
    overs_bowled INT DEFAULT 0,
    maidens INT DEFAULT 0,
    runs_conceded INT DEFAULT 0,
    catches INT DEFAULT 0,
    stumpings INT DEFAULT 0,
    PRIMARY KEY (match_id, player_id)
);
