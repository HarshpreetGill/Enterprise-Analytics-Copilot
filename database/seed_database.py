from pathlib import Path

from seeders.region_seeder import RegionSeeder
from seeders.category_seeder import CategorySeeder

DATABASE = Path(__file__).resolve().parent / "company.db"


def seed_database():

    RegionSeeder(DATABASE).seed()

    CategorySeeder(DATABASE).seed()

    print("\nFoundation data inserted successfully.")


if __name__ == "__main__":

    seed_database()