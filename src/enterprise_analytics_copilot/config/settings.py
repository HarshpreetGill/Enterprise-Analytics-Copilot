from pathlib import Path

# Project Root
PROJECT_ROOT = Path(__file__).resolve().parents[3]

# Database Directory
DATABASE_DIR = PROJECT_ROOT / "database"

# Database Files
DATABASE_PATH = DATABASE_DIR / "company.db"
SCHEMA_PATH = DATABASE_DIR / "schema.sql"

# Data Directory
DATA_DIR = PROJECT_ROOT / "data"

# Documentation
DOCS_DIR = PROJECT_ROOT / "docs"

# Notebook Directory
NOTEBOOKS_DIR = PROJECT_ROOT / "notebooks"