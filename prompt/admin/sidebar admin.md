# Spesifikasi Sidebar Admin & Petugas

## 1. Dimensi & Warna Dasar
- **Lebar Sidebar:** `250px` (Expanded) / `72px` (Collapsed).
- **Warna Background Utama:** Navy Gelap `#0F2156`.
- **Warna Border Pemisah:** `#1E3370` (`1px solid`).

## 2. Bagian Atas (Brand Header)
- **Layout:** Flex space-between, padding `16px 20px`, border-bottom `1px solid #1E3370`.
- **Kiri:** Kotak putih bulat (`radius: 8px`, `padding: 4px`) berisi logo INLISLite + Teks **"INLISLite"** (`#FFFFFF`, `18px`, Bold).
- **Kanan:** Tombol Toggle Sidebar (`32px x 32px`, background `#182D6B`, border `1px solid #28428E`, radius `6px`):
  - Ikon: `<i class="fa-solid fa-bars" style="color: #FFFFFF;"></i>`.

## 3. Daftar Menu Navigasi
- **Padding Container:** `16px 12px`, gap antar item `4px`.
- **State Normal:** Teks `#CBD5E1` (`14px`, Medium), ikon `#94A3B8`, background transparan.
- **State Active:**
  - Background: `#1C316E` (biru navy sedikit lebih terang).
  - Border Kiri (Active Indicator): Garis vertikal `4px` berwarna Kuning Emas `#F59E0B`.
  - Teks & Ikon: `#FFFFFF` (SemiBold).
  - Radius sudut kanan: `6px`.
- **Daftar Item Menu (Urutan & Ikon FontAwesome):**
  1. **Dashboard:** `<i class="fa-solid fa-desktop"></i>` (atau `fa-tv`)
  2. **Berita:** `<i class="fa-regular fa-newspaper"></i>`
  3. **Banner:** `<i class="fa-regular fa-image"></i>`
  4. **Akun Petugas** *(Khusus Role Admin)*: `<i class="fa-solid fa-user"></i>`
  5. **Setelan** *(Dropdown/Accordion)*: `<i class="fa-solid fa-wrench"></i>` + panah kanan `<i class="fa-solid fa-chevron-down"></i>`.

## 4. Bagian Bawah (User Profile & Logout)
- **Posisi:** Sticky di bagian paling bawah (`margin-top: auto`), padding `16px`, border-top `1px solid #1E3370`.
- **Layout:** Flex space-between, align-items center.
- **Kiri (Info User):**
  - Avatar Bulat: `36px x 36px`, background Kuning Emas `#F59E0B`, ikon tengah `<i class="fa-solid fa-user" style="color: #0F2156;"></i>`.
  - Nama User: **`admin`** (atau nama petugas) — `#FFFFFF`, `13px`, Bold.
  - Role Label: **`Administrator`** (atau `Petugas`) — `#94A3B8`, `11px`.
- **Kanan (Tombol Logout):**
  - Kotak tombol `36px x 36px`, background `#182D6B`, border `1px solid #28428E`, radius `8px`, hover `#DC2626`.
  - Ikon: `<i class="fa-solid fa-right-from-bracket" style="color: #FFFFFF;"></i>`.