# Spesifikasi Halaman Akun Petugas & Modal CRUD

## 1. Page Header Banner (Biru)
- **Container:** Background `#1D63ED`, border-radius `12px`, padding `20px 24px`, teks putih `#FFFFFF`, Flex space-between.
- **Kiri:**
  - Kotak Ikon: `44px x 44px`, background `rgba(255,255,255,0.15)`, border `1px solid rgba(255,255,255,0.3)`, radius `10px`.
  - Ikon: `<i class="fa-solid fa-user" style="font-size: 20px;"></i>`.
  - Judul: **"Akun Petugas"** (`20px`, Bold) | Subjudul: **"Daftar semua akun petugas"** (`12px`, opacity `0.85`).
- **Kanan (Breadcrumb):**
  - `<i class="fa-solid fa-house"></i> Beranda / Akun Petugas` (`12px`, SemiBold).

## 2. Card Tabel Akun Petugas
- **Toolbar Atas:**
  - Kiri: `<i class="fa-solid fa-list" style="color: #1D63ED;"></i>` + **"TABEL AKUN PETUGAS"** (`#1E293B`, `13px`, Bold).
  - Kanan: Tombol **"+ Tambah Petugas"** — Background `#22A047` (hover `#1B843A`), teks `#FFFFFF`, radius `6px`, padding `8px 16px`, ikon `<i class="fa-solid fa-plus"></i>`.
- **Struktur Kolom Tabel:**
  - **NO.:** Rata tengah (`width: 60px`), teks biru `#1D4ED8`.
  - **USERNAME:** Rata kiri, teks biru `#1D4ED8` SemiBold (contoh: `petugas`).
  - **NAMA:** Rata kiri, teks biru `#1D4ED8` (contoh: `Petugas Layanan`).
  - **PASSWORD:** Rata kiri, teks `#475569` (contoh: `petugas123`).
  - **STATUS:** Rata tengah (`width: 110px`), Pill/Square Badge:
    - Aktif: Background `#DCFCE7`, border `1px solid #86EFAC`, teks `#15803D` (`11px`, Bold, Uppercase: `AKTIF`).
    - Non-Aktif: Background `#FEE2E2`, border `1px solid #FCA5A5`, teks `#B91C1C` (`11px`, Bold, Uppercase: `NONAKTIF`).
  - **AKSI:** Rata tengah (`width: 110px`), tombol kotak (`30px x 30px`, radius `6px`, teks `#FFFFFF`, gap `6px`):
    - **Edit (Opsional):** Background `#1D63ED`, ikon `<i class="fa-solid fa-pen-to-square"></i>`.
    - **Hapus:** Background `#EF4444` (Red), ikon `<i class="fa-solid fa-trash-can"></i>`.

## 3. Spesifikasi Popup / Modal (Tambah, Edit & Hapus Petugas)
- **Modal Tambah & Edit Petugas (`max-width: 480px`, radius `12px`, background `#FFFFFF`):**
  - **Header:** Background `#1D63ED`, teks putih `#FFFFFF`, ikon `<i class="fa-solid fa-user-plus"></i>` (Tambah) / `<i class="fa-solid fa-user-pen"></i>` (Edit), judul **"Tambah Akun Petugas"** / **"Edit Akun Petugas"**, tombol tutup `<i class="fa-solid fa-xmark"></i>`.
  - **Body Form:**
    1. **Nama Lengkap Petugas \*:**
       - Input text dengan ikon kiri `<i class="fa-solid fa-id-card"></i>`, placeholder *"Contoh: Petugas Layanan"*.
    2. **Username \*:**
       - Input text dengan ikon kiri `<i class="fa-solid fa-user"></i>`, placeholder *"Masukkan username login"*.
    3. **Password \*:**
       - Input password dengan ikon kiri `<i class="fa-solid fa-lock"></i>` dan ikon kanan toggle show/hide `<i class="fa-solid fa-eye"></i>`.
    4. **Status Akun:**
       - Select/Toggle Switch: **AKTIF** (`#10B981`) / **NONAKTIF** (`#EF4444`).
  - **Footer Modal:** Rata kanan:
    - Tombol **Batal:** Background `#F1F5F9`, teks `#475569`.
    - Tombol **Simpan Akun:** Background `#22A047` (Tambah) / `#1D63ED` (Edit), teks `#FFFFFF`, ikon `<i class="fa-solid fa-floppy-disk"></i>`.
- **Modal Hapus Petugas (`max-width: 400px`, rata tengah):**
  - Ikon Lingkaran Merah Muda (`#FEE2E2`, `56px`): `<i class="fa-solid fa-user-xmark" style="color: #EF4444; font-size: 22px;"></i>`.
  - Judul: **"Hapus Akun Petugas?"** (`#0F172A`, `18px`, Bold).
  - Deskripsi: *"Akun petugas **[Nama Petugas]** (`@[username]`) akan dihapus permanen dan tidak lagi bisa mengakses sistem."*
  - Tombol Aksi: **Batal** (`#E2E8F0`, teks `#334155`) dan **Ya, Hapus Akun** (`#EF4444`, teks `#FFFFFF`, ikon `<i class="fa-solid fa-trash-can"></i>`).