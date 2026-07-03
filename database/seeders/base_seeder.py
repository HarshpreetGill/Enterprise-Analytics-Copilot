import sqlite3
from pathlib import Path

class BaseSeeder:
    """
    Base class for all database seeders.
    """

    def __init__(self, db_path: str):

        self.conn = sqlite3.connect(db_path)

        self.cursor = self.conn.cursor()

    def execute(self, query, values=None):

        if values:
            self.cursor.execute(query, values)
        else:
            self.cursor.execute(query)

    def executemany(self, query, values):

        self.cursor.executemany(query, values)

    def fetchall(self):

        return self.cursor.fetchall()

    def commit(self):

        self.conn.commit()

    def close(self):

        self.conn.close()