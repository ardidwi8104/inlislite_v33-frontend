# Spesifikasi Halaman Berita & Modal CRUD

## 1. Page Header Banner (Biru)
- **Container:** Background `#1D63ED` (Royal Blue), border-radius `12px`, padding `20px 24px`, teks putih `#FFFFFF`, Flex space-between.
- **Kiri:**
  - Kotak Ikon: `44px x 44px`, background `rgba(255,255,255,0.15)`, border `1px solid rgba(255,255,255,0.3)`, radius `10px`.
  - Ikon: `<i class="fa-regular fa-newspaper" style="font-size: 20px;"></i>`.
  - Judul: **"Berita"** (`20px`, Bold) | Subjudul: **"Daftar semua Berita"** (`12px`, opacity `0.85`).
- **Kanan (Breadcrumb):**
  - `<i class="fa-solid fa-house"></i> Beranda / Berita /` (`12px`, SemiBold).

## 2. Card Tabel Berita
- **Container:** Background `#FFFFFF`, border `1px solid #E2E8F0`, border-radius `12px`, margin-top `20px`, padding `20px 24px`.
- **Toolbar Atas:**
  - Kiri: `<i class="fa-solid fa-list" style="color: #1D63ED;"></i>` + **"TABEL BERITA"** (`#1E293B`, `13px`, Bold).
  - Kanan: Tombol **"+ Tambah Berita"** — Background `#22A047` (hover `#1B843A`), teks `#FFFFFF`, radius `6px`, padding `8px 16px`, ikon `<i class="fa-solid fa-plus"></i>`.
- **Filter & Pencarian:**
  - Kiri: `Show [ 10 v ] entries` (`#475569`, `13px`).
  - Kanan: Input `Search` dengan ikon `<i class="fa-solid fa-magnifying-glass"></i>` di kanan (`width: 220px`, border `#CBD5E1`, radius `6px`).
- **Struktur Kolom Tabel:**
  - Header Background `#F8FAFC`, teks `#475569` (`12px`, Bold, Uppercase), border `1px solid #E2E8F0`.
  - **NO.:** Rata tengah (`width: 60px`), teks angka warna biru `#1D4ED8`.
  - **JUDUL BERITA:** Rata kiri, teks link warna biru `#1D4ED8` (hover underline).
  - **TANGGAL:** Rata kiri (`width: 140px`), teks `#475569` (contoh: `31 Okt 2026`).
  - **AKSI:** Rata tengah (`width: 140px`), 3 tombol kotak (`30px x 30px`, radius `6px`, teks `#FFFFFF`, gap `6px`):
    1. **Detail / Preview:** Background `#06B6D4` (Cyan), ikon `<i class="fa-solid fa-eye"></i>`.
    2. **Edit:** Background `#1D63ED` (Blue), ikon `<i class="fa-solid fa-pen-to-square"></i>`.
    3. **Hapus:** Background `#EF4444` (Red), ikon `<i class="fa-solid fa-trash-can"></i>`.
- **Footer Tabel (Pagination):**
  - Kiri: `Showing 1 to 7 of 7 entries` (`#64748B`, `12px`).
  - Kanan: Tombol pagination kotak (`<<`, `<`, `1` aktif biru `#1D63ED`, `>`, `>>`).

## 3. Spesifikasi Popup / Modal (Tambah, Edit, Detail & Hapus)
- **Overlay:** `rgba(15, 23, 42, 0.6)` dengan `backdrop-filter: blur(2px)`.
- **Modal Tambah & Edit Berita (`max-width: 650px`, radius `12px`, background `#FFFFFF`):**
  - **Header:** Background `#1D63ED` (untuk Tambah) / `#1E40AF` (untuk Edit), teks putih `#FFFFFF`, ikon `<i class="fa-solid fa-newspaper"></i>`, judul **"Tambah Berita Baru"** / **"Edit Berita"**, tombol tutup `<i class="fa-solid fa-xmark"></i>`.
  - **Body Form:**
    1. `Judul Berita *` (Input text, border `#CBD5E1`, radius `6px`).
    2. `Tanggal Publikasi *` (Input date dengan ikon `<i class="fa-regular fa-calendar"></i>`).
    3. `Gambar Sampul / Thumbnail` (Dropzone upload file dengan ikon `<i class="fa-solid fa-cloud-arrow-up"></i>`, format JPG/PNG/WEBP, preview gambar saat edit).
    4. `Isi / Konten Berita *` (Rich Text Editor / Textarea tinggi `180px`).
  - **Footer Modal:** Rata kanan, border-top `1px solid #E2E8F0`:
    - Tombol **Batal:** Background `#F1F5F9`, teks `#475569`.
    - Tombol **Simpan Berita:** Background `#22A047` (Tambah) / `#1D63ED` (Edit), teks `#FFFFFF`, ikon `<i class="fa-solid fa-floppy-disk"></i>`.
- **Modal Hapus Berita (`max-width: 400px`, rata tengah):**
  - Ikon Lingkaran Merah Muda (`#FEE2E2`, `56px`): `<i class="fa-solid fa-triangle-exclamation" style="color: #EF4444; font-size: 24px;"></i>`.
  - Judul: **"Hapus Berita?"** (`#0F172A`, `18px`, Bold).
  - Deskripsi: *"Apakah Anda yakin ingin menghapus berita **[Judul Berita]**? Tindakan ini tidak dapat dibatalkan."*
  - Tombol Aksi: **Batal** (`#E2E8F0`, teks `#334155`) dan **Ya, Hapus** (`#EF4444`, teks `#FFFFFF`, ikon `<i class="fa-solid fa-trash-can"></i>`).