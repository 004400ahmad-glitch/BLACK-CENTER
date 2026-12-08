PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS customers (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  phone TEXT NOT NULL UNIQUE,
  visits INTEGER NOT NULL DEFAULT 0 CHECK (visits BETWEEN 0 AND 4),
  created_at TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS visits (
  id TEXT PRIMARY KEY,
  customer_id TEXT NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  date TEXT NOT NULL,
  type TEXT NOT NULL CHECK (type IN ('مدفوعة','مجانية')),
  barber TEXT NOT NULL DEFAULT 'الحلاق',
  created_at TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_visits_customer ON visits(customer_id, created_at);
CREATE TABLE IF NOT EXISTS queue (
  customer_id TEXT PRIMARY KEY REFERENCES customers(id) ON DELETE CASCADE,
  position INTEGER NOT NULL,
  created_at TEXT NOT NULL
);
