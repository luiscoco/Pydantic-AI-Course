# Sample database for the support agent project (prompts #112 to #114).
# Every call to create_db() returns a fresh in-memory SQLite database.

import sqlite3


def create_db() -> sqlite3.Connection:
    db = sqlite3.connect(":memory:", check_same_thread=False)  # tools run in worker threads
    db.row_factory = sqlite3.Row  # rows behave like dicts
    db.executescript("""
    CREATE TABLE customers (id INTEGER PRIMARY KEY, name TEXT, email TEXT UNIQUE, plan TEXT);
    CREATE TABLE orders (id TEXT PRIMARY KEY, customer_id INTEGER, product TEXT,
                         total REAL, status TEXT, eta TEXT);
    CREATE TABLE tickets (id INTEGER PRIMARY KEY AUTOINCREMENT, customer_id INTEGER,
                          priority TEXT, reason TEXT);

    INSERT INTO customers VALUES
      (1, 'Maria Lopez', 'maria@example.com', 'premium'),
      (2, 'Tom Becker',  'tom@example.com',   'basic');
    INSERT INTO orders VALUES
      ('A-1042', 1, 'Standing desk', 420.00, 'shipped',   '2027-04-24'),
      ('A-1043', 1, 'Desk lamp',      39.90, 'delivered', NULL),
      ('B-2001', 2, 'Office chair',  189.00, 'delayed',   '2027-05-09');
    """)
    return db
