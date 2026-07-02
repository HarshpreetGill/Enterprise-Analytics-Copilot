import sqlite3
from pathlib import Path

# Project root
PROJECT_ROOT = Path(__file__).resolve().parent

DB_PATH = PROJECT_ROOT / "company.db"
SCHEMA_PATH = PROJECT_ROOT / "schema.sql"


def create_database():

    conn = sqlite3.connect(DB_PATH)

    with open(SCHEMA_PATH, "r", encoding="utf-8") as f:

        schema = f.read()

    conn.executescript(schema)

    conn.commit()

    conn.close()

    print("Database created successfully!")


if __name__ == "__main__":

    create_database()