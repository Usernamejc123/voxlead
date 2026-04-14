CREATE TABLE clients (
  id TEXT PRIMARY KEY,
  email TEXT NOT NULL UNIQUE,
  name TEXT,
  company TEXT,
  stripe_customer_id TEXT UNIQUE,
  stripe_subscription_id TEXT,
  plan TEXT CHECK(plan IN ('starter', 'growth', 'elite')),
  status TEXT DEFAULT 'pending_onboarding'
             CHECK(status IN ('pending_onboarding', 'active', 'paused', 'cancelled')),
  instantly_campaign_id TEXT,
  created_at INTEGER NOT NULL,
  onboarded_at INTEGER
);

CREATE TABLE onboarding (
  id TEXT PRIMARY KEY,
  client_id TEXT NOT NULL REFERENCES clients(id),
  target_industries TEXT,
  target_titles TEXT,
  target_company_size TEXT,
  target_locations TEXT,
  value_proposition TEXT,
  pain_points TEXT,
  sending_domain TEXT,
  daily_send_limit INTEGER DEFAULT 50,
  submitted_at INTEGER NOT NULL
);

CREATE TABLE sessions (
  id TEXT PRIMARY KEY,
  client_id TEXT NOT NULL REFERENCES clients(id),
  magic_token TEXT UNIQUE,
  token_expires_at INTEGER,
  session_expires_at INTEGER,
  created_at INTEGER NOT NULL
);

CREATE TABLE campaigns (
  id TEXT PRIMARY KEY,
  client_id TEXT NOT NULL REFERENCES clients(id),
  name TEXT,
  status TEXT,
  leads_total INTEGER DEFAULT 0,
  leads_contacted INTEGER DEFAULT 0,
  emails_sent INTEGER DEFAULT 0,
  open_rate REAL DEFAULT 0,
  reply_rate REAL DEFAULT 0,
  last_synced_at INTEGER
);

CREATE TABLE invoices (
  id TEXT PRIMARY KEY,
  client_id TEXT NOT NULL REFERENCES clients(id),
  amount_cents INTEGER NOT NULL,
  currency TEXT DEFAULT 'usd',
  status TEXT,
  invoice_url TEXT,
  period_start INTEGER,
  period_end INTEGER,
  created_at INTEGER NOT NULL
);

CREATE INDEX idx_sessions_magic_token ON sessions(magic_token);
CREATE INDEX idx_sessions_client ON sessions(client_id);
CREATE INDEX idx_campaigns_client ON campaigns(client_id);
CREATE INDEX idx_invoices_client ON invoices(client_id);
CREATE INDEX idx_onboarding_client ON onboarding(client_id);
