"""
Shared configuration for all database seeders.
"""

import random
from faker import Faker

SEED = 42

# Set Python's random seed
random.seed(SEED)

# Create a shared Faker instance
fake = Faker("en_IN")

# Seed Faker for reproducible data
Faker.seed(SEED)