# Spesifikasi Header & Footer Area Kerja (Backoffice)

## 1. Top Header (Navbar)
- **Tinggi:** `64px`.
- **Background:** Putih `#FFFFFF`.
- **Border Bawah:** `1px solid #E2E8F0`.
- **Padding:** `0 28px`, Flex space-between, align-items center.
- **Sisi Kiri:**
  - Judul Workspace: **"RUANG KERJA ADMIN"** (atau **"RUANG KERJA PETUGAS"**) — `#475569`, `14px`, Bold, `letter-spacing: 0.08em`, Uppercase.
- **Sisi Kanan (Widget Waktu & Profil):**
  - Gap antar elemen: `16px`, teks `#475569`, `13px`.
  - **Tanggal Realtime:** `<i class="fa-regular fa-calendar" style="color: #64748B;"></i>` + format `DD MMMM YYYY` (contoh: `09 November 2026`).
  - **Jam Realtime:** `<i class="fa-regular fa-clock" style="color: #64748B;"></i>` + format `HH.mm.ss WITA`.
  - **Pill Profil User:**
    - Container: Border `1px solid #E2E8F0`, radius `9999px`, padding `4px 14px 4px 6px`, background `#FFFFFF`.
    - Avatar Bulat Kecil: `26px x 26px`, background `#DBEAFE`, ikon `<i class="fa-solid fa-user" style="color: #1D4ED8; font-size: 12px;"></i>`.
    - Teks Username: **`admin`** (`#1E293B`, `13px`, SemiBold).

## 2. Main Content Wrapper
- **Background Halaman:** Abu-abu sangat muda `#F8FAFC`.
- **Padding Konten:** `24px 28px`.

## 3. Bottom Footer
- **Tinggi:** `52px`.
- **Background:** Putih `#FFFFFF` (atau transparan menyatu di bagian bawah viewport).
- **Border Atas:** `1px solid #E2E8F0`.
- **Konten Rata Tengah:**
  - Teks: **"© 2026 Licency By Perpustakaan Nasional RI. All rights reserved."** (`#64748B`, `12px`).