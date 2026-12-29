CREATE TABLE IF NOT EXISTS subscribers (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  email TEXT NOT NULL UNIQUE,
  status TEXT NOT NULL DEFAULT 'pending',
  source TEXT,
  token TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  confirmed_at TEXT,
  unsubscribed_at TEXT
);
CREATE TABLE IF NOT EXISTS sends (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  edition_slug TEXT NOT NULL UNIQUE,
  subject TEXT NOT NULL,
  sent_at TEXT,
  recipient_count INTEGER DEFAULT 0,
  status TEXT NOT NULL DEFAULT 'draft'
);
CREATE TABLE IF NOT EXISTS events (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  subscriber_id INTEGER,
  send_id INTEGER,
  type TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY(subscriber_id) REFERENCES subscribers(id),
  FOREIGN KEY(send_id) REFERENCES sends(id)
);
CREATE INDEX IF NOT EXISTS idx_subscribers_status ON subscribers(status);
CREATE INDEX IF NOT EXISTS idx_events_send ON events(send_id);
INSERT OR IGNORE INTO subscribers(email,status,source,confirmed_at) VALUES
('ritikakapoor1311@gmail.com','confirmed','seed',CURRENT_TIMESTAMP),
('sahil.231090@gmail.com','confirmed','seed',CURRENT_TIMESTAMP);
