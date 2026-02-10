CREATE TABLE skill_definitions (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    visibility VARCHAR(10) NOT NULL,
    trainable BOOLEAN NOT NULL,
    changes_with_matches BOOLEAN NOT NULL,
    decays_if_not_trained BOOLEAN NOT NULL,
    permanent BOOLEAN NOT NULL,
    display_divisor INT NOT NULL,
    description TEXT
);
