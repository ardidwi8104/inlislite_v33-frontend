# Spesifikasi Halaman Banner & Modal CRUD

## 1. Page Header Banner (Biru)
- **Container:** Background `#1D63ED`, border-radius `12px`, padding `20px 24px`, teks putih `#FFFFFF`, Flex space-between.
- **Kiri:**
  - Kotak Ikon: `44px x 44px`, background `rgba(255,255,255,0.15)`, border `1px solid rgba(255,255,255,0.3)`, radius `10px`.
  - Ikon: `<i class="fa-solid fa-pen-to-square" style="font-size: 20px;"></i>` (atau `fa-images`).
  - Judul: **"Banner"** (`20px`, Bold) | Subjudul: **"Daftar semua Banner"** (`12px`, opacity `0.85`).
- **Kanan (Breadcrumb):**
  - `<i class="fa-solid fa-house"></i> Beranda / Banner /` (`12px`, SemiBold).

## 2. Card Tabel Banner
- **Toolbar Atas:**
  - Kiri: `<i class="fa-solid fa-list" style="color: #1D63ED;"></i>` + **"TABEL BANNER"** (`#1E293B`, `13px`, Bold).
  - Kanan: Tombol **"+ Tambah Banner"** — Background `#22A047` (hover `#1B843A`), teks `#FFFFFF`, radius `6px`, padding `8px 16px`, ikon `<i class="fa-solid fa-plus"></i>`.
- **Struktur Kolom Tabel (Dengan Ikon Sort `<i class="fa-solid fa-sort"></i>`):**
  - **No.:** Rata tengah (`width: 60px`).
  - **THUMBNAIL:** Rata tengah (`width: 160px`), gambar preview ukuran `120px x 60px`, `object-fit: cover`, border-radius `6px`, border `1px solid #CBD5E1`.
  - **Teks Banner (Opsional):** Rata kiri, teks warna biru `#1D4ED8` (atau `-` jika kosong).
  - **Ukuran:** Rata kiri (`width: 140px`), teks `#64748B` (contoh: `3168 x 1344 px`).
  - **AKSI:** Rata tengah (`width: 140px`), 3 tombol kotak (`30px x 30px`, radius `6px`, teks `#FFFFFF`, gap `6px`):
    1. **Preview Fullscreen:** Background `#10B981` (Green), ikon `<i class="fa-solid fa-eye"></i>`.
    2. **Edit:** Background `#8B5CF6` (Purple), ikon `<i class="fa-solid fa-pen-to-square"></i>`.
    3. **Hapus:** Background `#EF4444` (Red), ikon `<i class="fa-solid fa-trash-can"></i>`.

## 3. Spesifikasi Popup / Modal (Tambah, Edit & Hapus)
- **Modal Tambah & Edit Banner (`max-width: 540px`, radius `12px`, background `#FFFFFF`):**
  - **Header:** Background `#1D63ED`, teks putih `#FFFFFF`, ikon `<i class="fa-regular fa-image"></i>`, judul **"Tambah Banner Baru"** / **"Edit Banner"**, tombol tutup `<i class="fa-solid fa-xmark"></i>`.
  - **Body Form:**
    1. **Upload Gambar Banner \*:**
       - Area Dropzone dashed (`border: 2px dashed #93C5FD`, background `#EFF6FF`, radius `10px`, padding `24px`, rata tengah).
       - Ikon: `<i class="fa-solid fa-cloud-arrow-up" style="color: #1D63ED; font-size: 28px;"></i>`.
       - Info: *"Pilih gambar banner (Rekomendasi rasio 16:9 atau 1200x800 px, Max 5MB)"*.
       - Saat file dipilih/di-edit: Menampilkan preview gambar utuh + badge dimensi otomatis (misal: `1200 x 800 px`).
    2. **Teks Banner (Opsional):**
       - Input text, placeholder *"Contoh: Selamat datang di Perpustakaan Mitra"*, border `#CBD5E1`, radius `6px`.
  - **Footer Modal:** Rata kanan:
    - Tombol **Batal:** Background `#F1F5F9`, teks `#475569`.
    - Tombol **Simpan Banner:** Background `#22A047` (Tambah) / `#8B5CF6` (Edit), teks `#FFFFFF`, ikon `<i class="fa-solid fa-floppy-disk"></i>`.
- **Modal Hapus Banner (`max-width: 400px`, rata tengah):**
  - Ikon Lingkaran Merah Muda (`#FEE2E2`, `56px`): `<i class="fa-solid fa-trash-can" style="color: #EF4444; font-size: 22px;"></i>`.
  - Judul: **"Hapus Banner Ini?"** (`#0F172A`, `18px`, Bold).
  - Preview kecil thumbnail banner yang akan dihapus + teks konfirmasi.
  - Tombol Aksi: **Batal** (`#E2E8F0`, teks `#334155`) dan **Hapus Banner** (`#EF4444`, teks `#FFFFFF`).