import random
import psycopg2
from faker import Faker

fake = Faker()

conn = psycopg2.connect(
    dbname="cricket",
    user="postgres",
    password="password",
    host="localhost",
    port=5432
)
cur = conn.cursor()

# Create 8 teams
team_ids = []
for i in range(8):
    cur.execute("""
        INSERT INTO teams (user_id, team_name, location)
        VALUES (1, %s, %s)
        RETURNING team_id;
    """, (f"Team {i+1}", fake.city()))
    team_ids.append(cur.fetchone()[0])

# Load skill IDs
cur.execute("SELECT skill_id FROM skill_definitions;")
skill_ids = [row[0] for row in cur.fetchall()]

# Generate 1000 players
for i in range(1000):
    team_id = team_ids[i // 20] if i < 160 else None

    cur.execute("""
        INSERT INTO players (team_id, full_name, batting_style, bowling_style)
        VALUES (%s, %s, %s, %s)
        RETURNING player_id;
    """, (
        team_id,
        fake.name(),
        random.choice(["Right-hand bat", "Left-hand bat"]),
        random.choice(["Right-arm fast", "Right-arm medium", "Left-arm spin", "Right-arm spin"])
    ))

    pid = cur.fetchone()[0]

    # Assign random skill values
    for sid in skill_ids:
        cur.execute("""
            INSERT INTO player_skills (player_id, skill_id, value_1000)
            VALUES (%s, %s, %s);
        """, (pid, sid, random.randint(200, 900)))

conn.commit()
cur.close()
conn.close()

print("Generated 1000 players, 8 teams, and full skill sets.")
