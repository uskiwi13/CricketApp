CREATE TABLE player_skills (
    player_id INT NOT NULL REFERENCES players(player_id) ON DELETE CASCADE,
    skill_id INT NOT NULL REFERENCES skill_definitions(skill_id) ON DELETE CASCADE,
    value_1000 INT NOT NULL,
    PRIMARY KEY (player_id, skill_id)
);
