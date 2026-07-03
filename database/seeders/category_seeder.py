from seeders.base_seeder import BaseSeeder


class CategorySeeder(BaseSeeder):

    CATEGORIES = [

        ("Electronics","Electronic gadgets"),

        ("Fashion","Clothing"),

        ("Furniture","Furniture"),

        ("Sports","Sports Equipment"),

        ("Groceries","Daily Essentials"),

        ("Books","Books"),

        ("Beauty","Beauty Products"),

        ("Toys","Children Toys"),

        ("Automotive","Vehicle Accessories"),

        ("Home Decor","Decoration")

    ]

    def seed(self):

        query = """
        INSERT INTO Categories
        (
            category_name,
            description
        )
        VALUES
        (?,?)
        """

        self.executemany(query, self.CATEGORIES)

        self.commit()

        print("Categories inserted.")