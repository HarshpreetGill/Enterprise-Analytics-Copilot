import sqlite3
import sys
from pathlib import Path

# Allow imports from src
sys.path.append(str(Path(__file__).resolve().parent.parent / "src"))

from enterprise_analytics_copilot.config.settings import (
    DATABASE_PATH,
    SCHEMA_PATH,
)

def create_database():
    if DATABASE_PATH.exists():
        DATABASE_PATH.unlink()
        print("Old database deleted.")

    conn = sqlite3.connect(DATABASE_PATH)

    with open(SCHEMA_PATH, "r", encoding="utf-8") as f:
        schema = f.read()

    conn.executescript(schema)

    conn.commit()
    conn.close()

    print("Database created successfully!")

if __name__ == "__main__":
    create_database()