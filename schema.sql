PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS categories (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS expenses (
  id INTEGER PRIMARY KEY,
  category_id INTEGER NOT NULL,
  amount REAL NOT NULL CHECK (amount > 0),
  description TEXT,
  expense_date TEXT NOT NULL DEFAULT (date('now')),
  FOREIGN KEY (category_id) REFERENCES categories(id)
);

INSERT OR IGNORE INTO categories (name) VALUES
  ('Food'),
  ('Travel'),
  ('Bills'),
  ('Shopping'),
  ('Entertainment');

INSERT INTO expenses (category_id, amount, description, expense_date) VALUES
  (1, 12.50, 'Lunch',         '2025-01-05'),
  (1, 30.00, 'Groceries',     '2025-01-12'),
  (2, 45.00, 'Bus pass',      '2025-01-15'),
  (3, 80.00, 'Electricity',   '2025-01-20'),
  (4, 60.00, 'New shoes',     '2025-02-02'),
  (5, 15.00, 'Movie ticket',  '2025-02-08'),
  (1, 22.75, 'Dinner',        '2025-02-14'),
  (3, 25.00, 'Internet bill', '2025-02-18');