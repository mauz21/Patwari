-- ══════════════════════════════════════════════════════════════
-- Land Records App — Supabase Schema + RLS Policies
-- ══════════════════════════════════════════════════════════════

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ── Land Records ──────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS land_records (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  khasra_no TEXT NOT NULL,
  khewat_no TEXT NOT NULL,
  mauza TEXT NOT NULL,
  tehsil TEXT NOT NULL,
  district TEXT NOT NULL,
  province TEXT NOT NULL,
  owner_name TEXT NOT NULL,
  owner_name_ur TEXT DEFAULT '',
  owner_cnic_masked TEXT NOT NULL,
  area_kanal NUMERIC(10,2) DEFAULT 0,
  area_marla NUMERIC(10,2) DEFAULT 0,
  land_type TEXT DEFAULT 'Agricultural',
  market_value NUMERIC(15,2) DEFAULT 0,
  encumbrance_status TEXT DEFAULT 'Clear',
  last_mutation_date TIMESTAMPTZ,
  mutation_no TEXT,
  is_verified BOOLEAN DEFAULT FALSE,
  share_percentage TEXT DEFAULT '100%',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ── Fard Requests ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS fard_requests (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  khasra_no TEXT NOT NULL,
  province TEXT NOT NULL,
  district TEXT NOT NULL,
  tehsil TEXT NOT NULL,
  mauza TEXT NOT NULL,
  status TEXT DEFAULT 'PENDING',
  processing_fee NUMERIC(10,2) DEFAULT 500,
  verification_fee NUMERIC(10,2) DEFAULT 1200,
  service_charges NUMERIC(10,2) DEFAULT 150,
  total_fee NUMERIC(10,2) DEFAULT 1850,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ── Transactions ──────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS transactions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  service_type TEXT NOT NULL,
  service_type_ur TEXT DEFAULT '',
  amount NUMERIC(15,2) NOT NULL,
  status TEXT DEFAULT 'PENDING',
  reference_id TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ── Disputes ──────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS disputes (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  khasra_no TEXT NOT NULL,
  description TEXT,
  status TEXT DEFAULT 'PENDING',
  hearing_date TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ── Activity Feed ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS activity_feed (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  type TEXT NOT NULL,
  title_en TEXT NOT NULL,
  title_ur TEXT DEFAULT '',
  status TEXT DEFAULT 'PENDING',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ══════════════════════════════════════════════════════════════
-- INDEXES
-- ══════════════════════════════════════════════════════════════
CREATE INDEX IF NOT EXISTS idx_land_records_khasra ON land_records(khasra_no);
CREATE INDEX IF NOT EXISTS idx_land_records_khewat ON land_records(khewat_no);
CREATE INDEX IF NOT EXISTS idx_land_records_district ON land_records(district);
CREATE INDEX IF NOT EXISTS idx_fard_requests_user ON fard_requests(user_id);
CREATE INDEX IF NOT EXISTS idx_transactions_user ON transactions(user_id);
CREATE INDEX IF NOT EXISTS idx_activity_feed_user ON activity_feed(user_id);

-- ══════════════════════════════════════════════════════════════
-- ROW LEVEL SECURITY (RLS)
-- ══════════════════════════════════════════════════════════════

-- Land Records: public read access
ALTER TABLE land_records ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Land records are publicly readable"
  ON land_records FOR SELECT
  USING (true);

-- Fard Requests: users can only access their own
ALTER TABLE fard_requests ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can read own fard requests"
  ON fard_requests FOR SELECT
  USING (auth.uid() = user_id);
CREATE POLICY "Users can insert own fard requests"
  ON fard_requests FOR INSERT
  WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Users can update own fard requests"
  ON fard_requests FOR UPDATE
  USING (auth.uid() = user_id);

-- Transactions: users can only read their own
ALTER TABLE transactions ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can read own transactions"
  ON transactions FOR SELECT
  USING (auth.uid() = user_id);
CREATE POLICY "Users can insert own transactions"
  ON transactions FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Disputes: users can only access their own
ALTER TABLE disputes ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can read own disputes"
  ON disputes FOR SELECT
  USING (auth.uid() = user_id);
CREATE POLICY "Users can insert own disputes"
  ON disputes FOR INSERT
  WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Users can update own disputes"
  ON disputes FOR UPDATE
  USING (auth.uid() = user_id);

-- Activity Feed: users can only read their own
ALTER TABLE activity_feed ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can read own activity"
  ON activity_feed FOR SELECT
  USING (auth.uid() = user_id);

-- ══════════════════════════════════════════════════════════════
-- ENABLE REALTIME
-- ══════════════════════════════════════════════════════════════
ALTER PUBLICATION supabase_realtime ADD TABLE land_records;
ALTER PUBLICATION supabase_realtime ADD TABLE fard_requests;
ALTER PUBLICATION supabase_realtime ADD TABLE activity_feed;

-- ══════════════════════════════════════════════════════════════
-- SEED DATA (Demo Records)
-- ══════════════════════════════════════════════════════════════
INSERT INTO land_records (khasra_no, khewat_no, mauza, tehsil, district, province, owner_name, owner_name_ur, owner_cnic_masked, area_kanal, area_marla, land_type, market_value, encumbrance_status, last_mutation_date, mutation_no, is_verified) VALUES
('442/19-B', 'KH-2024-1847', 'Mouza Kahna', 'Lahore City', 'Lahore', 'Punjab', 'Muhammad Ahmad Khan', 'محمد احمد خان', '35202-*******-1', 2, 14, 'Agricultural', 8450000, 'Clear', '2024-01-15', 'MT-2024-0847', true),
('128/7-A', 'KH-2024-0492', 'Mouza Kot Lakhpat', 'Lahore City', 'Lahore', 'Punjab', 'Fatima Bibi', 'فاطمہ بی بی', '35201-*******-2', 5, 8, 'Residential', 15200000, 'Clear', '2023-11-20', 'MT-2023-4521', false),
('89/3-C', 'KH-2023-7734', 'Mouza Ichhra', 'Lahore City', 'Lahore', 'Punjab', 'Ali Hassan', 'علی حسن', '35202-*******-3', 1, 6, 'Commercial', 22000000, 'Mortgage', '2024-02-01', 'MT-2024-1102', true);
