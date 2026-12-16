-- ============================================================================
-- INLISLite v3.3 - PostgreSQL / Supabase Schema
-- Diadaptasi dari inlislite_v33.sql (MySQL) ke PostgreSQL (Supabase)
-- ============================================================================

-- 1. Tabel Katalog (catalogs)
CREATE TABLE IF NOT EXISTS catalogs (
  id BIGSERIAL PRIMARY KEY,
  bibid VARCHAR(50) UNIQUE NOT NULL,
  title TEXT NOT NULL,
  author TEXT,
  edition VARCHAR(255),
  publisher VARCHAR(255),
  publish_location VARCHAR(255),
  publish_year VARCHAR(20),
  physical_description VARCHAR(255),
  isbn VARCHAR(100),
  call_number VARCHAR(100),
  subject TEXT,
  catalog_guideline VARCHAR(20) DEFAULT 'RDA', -- RDA / AACR
  is_opac BOOLEAN DEFAULT TRUE,
  is_quarantined BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. Tabel Eksemplar / Koleksi Fisik (collections)
CREATE TABLE IF NOT EXISTS collections (
  id BIGSERIAL PRIMARY KEY,
  catalog_id BIGINT REFERENCES catalogs(id) ON DELETE CASCADE,
  nomor_barcode VARCHAR(100) UNIQUE NOT NULL,
  no_induk VARCHAR(100) UNIQUE NOT NULL,
  tanggal_pengadaan DATE DEFAULT CURRENT_DATE,
  drm VARCHAR(50) DEFAULT 'Bebas',
  status VARCHAR(50) DEFAULT 'Tersedia', -- Tersedia, Dipinjam, Dalam Perbaikan, Hilang
  lokasi_perpustakaan VARCHAR(255) DEFAULT 'Perpustakaan Utama',
  lokasi_ruang VARCHAR(255) DEFAULT 'Rak Umum',
  is_opac BOOLEAN DEFAULT TRUE,
  is_quarantined BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. Tabel Anggota (members)
CREATE TABLE IF NOT EXISTS members (
  id BIGSERIAL PRIMARY KEY,
  member_no VARCHAR(100) UNIQUE,
  registration_code VARCHAR(100) UNIQUE,
  fullname VARCHAR(255) NOT NULL,
  identity_type VARCHAR(50) DEFAULT 'KTP',
  identity_no VARCHAR(100) NOT NULL,
  email VARCHAR(255),
  phone VARCHAR(50),
  place_of_birth VARCHAR(100),
  date_of_birth DATE,
  gender VARCHAR(20),
  address TEXT,
  province VARCHAR(100),
  city VARCHAR(100),
  district VARCHAR(100),
  village VARCHAR(100),
  member_type VARCHAR(100) DEFAULT 'Umum', -- Mahasiswa, Pelajar, Umum, PNS
  status VARCHAR(30) DEFAULT 'pending', -- pending, active, rejected, inactive
  valid_until DATE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. Tabel Sirkulasi Peminjaman (collectionloans & collectionloanitems)
CREATE TABLE IF NOT EXISTS collectionloans (
  id BIGSERIAL PRIMARY KEY,
  loan_number VARCHAR(100) UNIQUE NOT NULL,
  member_id BIGINT REFERENCES members(id) ON DELETE SET NULL,
  member_no VARCHAR(100) NOT NULL,
  loan_date TIMESTAMPTZ DEFAULT NOW(),
  created_by VARCHAR(100) DEFAULT 'petugas',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS collectionloanitems (
  id BIGSERIAL PRIMARY KEY,
  loan_id BIGINT REFERENCES collectionloans(id) ON DELETE CASCADE,
  collection_id BIGINT REFERENCES collections(id) ON DELETE SET NULL,
  nomor_barcode VARCHAR(100) NOT NULL,
  loan_date DATE DEFAULT CURRENT_DATE,
  due_date DATE NOT NULL,
  actual_return DATE,
  extended_count INT DEFAULT 0,
  late_days INT DEFAULT 0,
  fine_amount NUMERIC(12, 2) DEFAULT 0,
  loan_status VARCHAR(30) DEFAULT 'Loan', -- Loan, Return, Extended
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 5. Tabel Buku Tamu (memberguesses, nonmemberguesses, groupguesses)
CREATE TABLE IF NOT EXISTS visits (
  id BIGSERIAL PRIMARY KEY,
  booking_code VARCHAR(20) UNIQUE NOT NULL,
  barcode VARCHAR(100) UNIQUE NOT NULL,
  visit_type VARCHAR(30) NOT NULL, -- anggota, nonanggota, rombongan
  visitor_name VARCHAR(255) NOT NULL,
  member_no VARCHAR(100),
  identity_no VARCHAR(100),
  profession VARCHAR(100),
  education VARCHAR(50),
  institution VARCHAR(255),
  group_size INT DEFAULT 1,
  purpose VARCHAR(255),
  location VARCHAR(255) DEFAULT 'Perpustakaan Pusat',
  room VARCHAR(255) DEFAULT 'Lobby Utama',
  visit_date DATE DEFAULT CURRENT_DATE,
  status VARCHAR(30) DEFAULT 'pending', -- pending, verified, rejected
  verified_by VARCHAR(100),
  verified_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 6. Tabel Baca di Tempat (bacaditempat)
CREATE TABLE IF NOT EXISTS bacaditempat (
  id BIGSERIAL PRIMARY KEY,
  visitor_type VARCHAR(30) DEFAULT 'anggota', -- anggota, nonanggota
  visitor_name VARCHAR(255) NOT NULL,
  member_no VARCHAR(100),
  nomor_barcode VARCHAR(100) NOT NULL,
  lokasi_perpustakaan VARCHAR(255) DEFAULT 'Perpustakaan Pusat',
  lokasi_ruang VARCHAR(255) DEFAULT 'Lobby Utama',
  return_status VARCHAR(30) DEFAULT 'belum', -- belum, sudah
  visit_date TIMESTAMPTZ DEFAULT NOW(),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 7. Tabel Berita & Banner
CREATE TABLE IF NOT EXISTS berita (
  id BIGSERIAL PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  slug VARCHAR(255) UNIQUE NOT NULL,
  summary TEXT,
  content TEXT,
  location VARCHAR(100) DEFAULT 'Penajam',
  thumbnail_url TEXT,
  publisher VARCHAR(100) DEFAULT 'admin',
  status VARCHAR(20) DEFAULT 'ACTIVE',
  published_at DATE DEFAULT CURRENT_DATE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS banners (
  id BIGSERIAL PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  image_url TEXT NOT NULL,
  caption TEXT,
  sort_order INT DEFAULT 1,
  status VARCHAR(20) DEFAULT 'ACTIVE',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Aktifkan Row Level Security (RLS) dasar (bisa disesuaikan dengan Auth)
ALTER TABLE catalogs ENABLE ROW LEVEL SECURITY;
ALTER TABLE collections ENABLE ROW LEVEL SECURITY;
ALTER TABLE members ENABLE ROW LEVEL SECURITY;
ALTER TABLE collectionloans ENABLE ROW LEVEL SECURITY;
ALTER TABLE collectionloanitems ENABLE ROW LEVEL SECURITY;
ALTER TABLE visits ENABLE ROW LEVEL SECURITY;
ALTER TABLE bacaditempat ENABLE ROW LEVEL SECURITY;
ALTER TABLE berita ENABLE ROW LEVEL SECURITY;
ALTER TABLE banners ENABLE ROW LEVEL SECURITY;

-- Policy publik baca & tulis sementara untuk development (ubah di produksi)
CREATE POLICY "Public read catalogs" ON catalogs FOR SELECT USING (true);
CREATE POLICY "Public all catalogs" ON catalogs FOR ALL USING (true);
CREATE POLICY "Public all collections" ON collections FOR ALL USING (true);
CREATE POLICY "Public all members" ON members FOR ALL USING (true);
CREATE POLICY "Public all collectionloans" ON collectionloans FOR ALL USING (true);
CREATE POLICY "Public all collectionloanitems" ON collectionloanitems FOR ALL USING (true);
CREATE POLICY "Public all visits" ON visits FOR ALL USING (true);
CREATE POLICY "Public all bacaditempat" ON bacaditempat FOR ALL USING (true);
CREATE POLICY "Public all berita" ON berita FOR ALL USING (true);
CREATE POLICY "Public all banners" ON banners FOR ALL USING (true);
