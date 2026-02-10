import yaml
import psycopg2

conn = psycopg2.connect(
    dbname="cricket",
    user="postgres",
    password="password",
    host="localhost",
    port=5432
)
cur = conn.cursor()

with open("skills.txt", "r") as f:
    skills = yaml.safe_load(f)

for category, items in skills.items():
    for s in items:
        cur.execute("""
            INSERT INTO skill_definitions
            (skill_name, category, visibility, trainable, changes_with_matches,
             decays_if_not_trained, permanent, display_divisor, description)
            VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s);
        """, (
            s["name"],
            category,
            s["visibility"],
            s["trainable"],
            s["changes_with_matches"],
            s["decays_if_not_trained"],
            s["permanent"],
            s["display_divisor"],
            s["description"]
        ))

conn.commit()
cur.close()
conn.close()

print("Loaded skills from skills.txt")
