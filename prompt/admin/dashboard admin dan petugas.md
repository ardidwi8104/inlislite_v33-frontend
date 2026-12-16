# Spesifikasi Halaman Dashboard (Admin & Petugas)

## 1. Top Welcome Banner Card
- **Container:** Background `#FFFFFF`, border `1px solid #E2E8F0`, border-radius `12px`, padding `20px 24px`, box-shadow `0 1px 3px rgba(0,0,0,0.04)`.
- **Sisi Kiri:**
  - Kotak Ikon: `44px x 44px`, background `#4F46E5` (Indigo), border-radius `10px`, ikon `<i class="fa-solid fa-gauge-high" style="color: #FFFFFF; font-size: 20px;"></i>`.
  - Judul: **"Dashboard"** (`#0F172A`, `20px`, Bold).
  - Subjudul: **"Sistem Manajemen Perpustakaan Digital"** (`#64748B`, `13px`).
- **Sisi Kanan:**
  - **Tombol Kirim Laporan:** Background `#10B981` (Emerald Green, hover `#059669`), teks `#FFFFFF` (`13px`, SemiBold), radius `8px`, padding `8px 16px`, align-self flex-end.
    - Ikon: `<i class="fa-solid fa-paper-plane"></i>` + **"Kirim Laporan"**.
  - **Alert Peringatan (Tepat di bawah tombol):**
    - Background `#FEE2E2`, border `1px solid #FECACA`, radius `6px`, padding `6px 12px`, margin-top `8px`.
    - Ikon: `<i class="fa-solid fa-circle-exclamation" style="color: #DC2626;"></i>`.
    - Teks: **"Setiap Perpustakaan Wajib mengirimkan laporan total data setiap bulan"** (`#DC2626`, `12px`, Medium).

## 2. Grid Kartu Statistik (Baris 1 & 2 — 4 Kolom)
- **Layout Grid:** `grid-template-columns: repeat(4, 1fr)`, gap `20px`, margin-top `20px`.
- **Desain Kartu:** Tinggi `115px`, border-radius `12px`, padding `20px`, teks putih `#FFFFFF`, posisi relatif dengan kotak ikon transparan (`background: rgba(255,255,255,0.2)`, `width: 44px`, `height: 44px`, `border-radius: 10px`) di kanan atas.
- **Detail Kartu:**
  1. **Jumlah Anggota:**
     - Background: `#0284C7` (Sky Blue / `#0095E8`).
     - Angka: `0` (`32px`, Bold).
     - Ikon Kanan Atas: `<i class="fa-solid fa-users"></i>`.
  2. **User Aktif:**
     - Background: `#10B981` (Teal Green / `#0BB783`).
     - Angka: `6` (`32px`, Bold).
     - Ikon Kanan Atas: `<i class="fa-solid fa-user-check"></i>`.
  3. **Kunjungan Anggota:**
     - Background: `#EAB308` (Mustard Yellow / `#E2B926`).
     - Angka: `7` (`32px`, Bold).
     - Ikon Kanan Atas: `<i class="fa-solid fa-door-open"></i>`.
  4. **Kunjungan Non Anggota:**
     - Background: `#EA580C` (Deep Orange / `#E64A19`).
     - Angka: `6` (`32px`, Bold).
     - Ikon Kanan Atas: `<i class="fa-solid fa-user-xmark"></i>`.
  5. **Anggota Bebas Pustaka (Baris 2, Kolom 1):**
     - Background: `#6D28D9` (Deep Purple / `#6610F2`).
     - Angka: `0` (`32px`, Bold).
     - Ikon Kanan Atas: `<i class="fa-solid fa-graduation-cap"></i>`.

## 3. Grid Kartu Statistik (Baris 3 — 3 Kolom Besar)
- **Layout Grid:** `grid-template-columns: repeat(3, 1fr)`, gap `20px`, margin-top `20px`.
- **Desain Kartu:** Tinggi `120px`, border-radius `12px`, padding `22px`, teks putih `#FFFFFF`. Kotak ikon transparan (`36px x 36px`, `radius: 8px`, `rgba(255,255,255,0.2)`) berada di **kiri atas** sejajar dengan judul kartu.
- **Detail Kartu:**
  1. **Total Katalog:**
     - Background: `#4F46E5` (Indigo / `#5664D2`).
     - Ikon Kiri Atas: `<i class="fa-solid fa-book"></i>`.
     - Angka Bawah: `0` (`32px`, Bold).
  2. **Total Koleksi:**
     - Background: `#F43F5E` (Rose Pink / `#F25767`).
     - Ikon Kiri Atas: `<i class="fa-solid fa-layer-group"></i>`.
     - Angka Bawah: `0` (`32px`, Bold).
  3. **Total Peminjaman:**
     - Background: `#06B6D4` (Bright Cyan / `#00CFE8`).
     - Ikon Kiri Atas: `<i class="fa-solid fa-handshake"></i>`.
     - Angka Bawah: `0` (`32px`, Bold).