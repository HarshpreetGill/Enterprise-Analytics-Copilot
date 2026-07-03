from seeders.base_seeder import BaseSeeder

from seeders.config import fake


class RegionSeeder(BaseSeeder):

    def seed(self):

        regions = []

        for _ in range(20):

            city = fake.city()

            state = fake.state()

            country = "India"

            postal = fake.postcode()

            regions.append(

                (
                    city,
                    state,
                    country,
                    postal
                )

            )

        query = """
        INSERT INTO Regions
        (
            city,
            state,
            country,
            postal_code
        )
        VALUES
        (?, ?, ?, ?)
        """

        self.executemany(query, regions)

        self.commit()

        print(f"Inserted {len(regions)} regions.")