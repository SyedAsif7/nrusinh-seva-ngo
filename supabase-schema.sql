-- ============================================================================
-- Nrusinh Seva Pratishthan Parbhani — Supabase CMS Schema
-- Paste this entire script into the Supabase SQL Editor and click "Run".
-- ============================================================================

-- 1. Site Settings (Single-row configuration)
CREATE TABLE IF NOT EXISTS site_settings (
  id INTEGER PRIMARY KEY DEFAULT 1 CHECK (id = 1),
  logo_url TEXT DEFAULT './image_54cec4.jpg',
  tagline_en TEXT DEFAULT 'Empowering Lives Through Skills, Self-Reliance, and Sustainable Livelihoods.',
  tagline_mr TEXT DEFAULT 'कौशल्य, स्वावलंबन आणि शाश्वत उपजीविकेद्वारे जीवन सक्षम करणे.',
  phone TEXT DEFAULT '+91 9673330044',
  email TEXT DEFAULT 'krishnapaul1770@gmail.com',
  address TEXT DEFAULT 'At Kakde Nagar, Parbhani, Maharashtra – 431401',
  reg_no TEXT DEFAULT 'Parbhani/0000068/2025',
  reg_date TEXT DEFAULT '28 February 2025',
  pan_no TEXT DEFAULT 'AAFTN0487P',
  darpan_id TEXT DEFAULT 'MH/2025/0856473',
  cert_12a TEXT DEFAULT '',
  cert_80g TEXT DEFAULT '',
  cert_csr1 TEXT DEFAULT '',
  bank_account_name TEXT DEFAULT 'Nrusinh Seva Pratishthan Parbhani',
  bank_name TEXT DEFAULT '[Bank Name Placeholder]',
  bank_account_no TEXT DEFAULT '[Account Number Placeholder]',
  bank_ifsc TEXT DEFAULT '[IFSC Code Placeholder]',
  upi_id TEXT DEFAULT '[upi-id@bank Placeholder]',
  qr_url TEXT DEFAULT '',
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

INSERT INTO site_settings (id) VALUES (1) ON CONFLICT (id) DO NOTHING;

-- 2. Hero Carousel Slides
CREATE TABLE IF NOT EXISTS hero_slides (
  id SERIAL PRIMARY KEY,
  sort_order INTEGER DEFAULT 0,
  is_active BOOLEAN DEFAULT TRUE,
  image_url TEXT NOT NULL,
  badge_en TEXT DEFAULT '',
  badge_mr TEXT DEFAULT '',
  title_en TEXT NOT NULL,
  title_mr TEXT NOT NULL,
  subtitle_en TEXT NOT NULL,
  subtitle_mr TEXT NOT NULL
);

-- 3. Reach 2025-26 Metrics
CREATE TABLE IF NOT EXISTS reach_metrics (
  id SERIAL PRIMARY KEY,
  sort_order INTEGER DEFAULT 0,
  target_value INTEGER NOT NULL,
  suffix TEXT DEFAULT '',
  label_en TEXT NOT NULL,
  label_mr TEXT NOT NULL
);

-- 4. Programs
CREATE TABLE IF NOT EXISTS programs (
  id SERIAL PRIMARY KEY,
  sort_order INTEGER DEFAULT 0,
  category TEXT NOT NULL,
  title_en TEXT NOT NULL,
  title_mr TEXT NOT NULL,
  summary_en TEXT NOT NULL,
  summary_mr TEXT NOT NULL,
  description_en TEXT DEFAULT '',
  description_mr TEXT DEFAULT '',
  image_url TEXT NOT NULL
);

-- 5. Stories of Change (Testimonials)
CREATE TABLE IF NOT EXISTS stories (
  id SERIAL PRIMARY KEY,
  sort_order INTEGER DEFAULT 0,
  quote_mr TEXT NOT NULL,
  quote_en TEXT NOT NULL,
  author TEXT NOT NULL
);

-- 6. Press & Media
CREATE TABLE IF NOT EXISTS media_items (
  id SERIAL PRIMARY KEY,
  sort_order INTEGER DEFAULT 0,
  publication_en TEXT NOT NULL,
  publication_mr TEXT NOT NULL,
  title TEXT DEFAULT '',
  published_date TEXT DEFAULT '',
  image_url TEXT DEFAULT ''
);

-- 7. Office Bearers (Governance)
CREATE TABLE IF NOT EXISTS office_bearers (
  id SERIAL PRIMARY KEY,
  sort_order INTEGER DEFAULT 0,
  name TEXT NOT NULL,
  designation TEXT NOT NULL,
  photo_url TEXT DEFAULT ''
);

-- ============================================================================
-- ROW LEVEL SECURITY (RLS)
-- Anyone can READ public site data; only authenticated admins can WRITE.
-- ============================================================================
ALTER TABLE site_settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE hero_slides ENABLE ROW LEVEL SECURITY;
ALTER TABLE reach_metrics ENABLE ROW LEVEL SECURITY;
ALTER TABLE programs ENABLE ROW LEVEL SECURITY;
ALTER TABLE stories ENABLE ROW LEVEL SECURITY;
ALTER TABLE media_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE office_bearers ENABLE ROW LEVEL SECURITY;

-- Public Read Policies
CREATE POLICY "Public read site_settings" ON site_settings FOR SELECT USING (true);
CREATE POLICY "Public read hero_slides" ON hero_slides FOR SELECT USING (true);
CREATE POLICY "Public read reach_metrics" ON reach_metrics FOR SELECT USING (true);
CREATE POLICY "Public read programs" ON programs FOR SELECT USING (true);
CREATE POLICY "Public read stories" ON stories FOR SELECT USING (true);
CREATE POLICY "Public read media_items" ON media_items FOR SELECT USING (true);
CREATE POLICY "Public read office_bearers" ON office_bearers FOR SELECT USING (true);

-- Authenticated Admin Write Policies
CREATE POLICY "Admin write site_settings" ON site_settings FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin write hero_slides" ON hero_slides FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin write reach_metrics" ON reach_metrics FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin write programs" ON programs FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin write stories" ON stories FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin write media_items" ON media_items FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Admin write office_bearers" ON office_bearers FOR ALL USING (auth.role() = 'authenticated') WITH CHECK (auth.role() = 'authenticated');

-- ============================================================================
-- STORAGE BUCKET: ngo-media (Public read, Authenticated upload/delete)
-- ============================================================================
INSERT INTO storage.buckets (id, name, public)
VALUES ('ngo-media', 'ngo-media', true)
ON CONFLICT (id) DO NOTHING;

CREATE POLICY "Public read ngo-media" ON storage.objects
  FOR SELECT USING (bucket_id = 'ngo-media');

CREATE POLICY "Admin upload ngo-media" ON storage.objects
  FOR INSERT WITH CHECK (bucket_id = 'ngo-media' AND auth.role() = 'authenticated');

CREATE POLICY "Admin delete ngo-media" ON storage.objects
  FOR DELETE USING (bucket_id = 'ngo-media' AND auth.role() = 'authenticated');
