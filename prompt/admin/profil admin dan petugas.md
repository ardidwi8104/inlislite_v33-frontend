# Spesifikasi UI/UX & Prompt Pembangunan Halaman "Profil Saya" (Admin & Petugas)

Dokumen ini berisi spesifikasi desain UI/UX dan prompt lengkap untuk pembuatan atau re-design halaman **Profil Saya** yang diakses oleh **Admin** dan **Petugas** saat mengeklik tombol *Profile* di header (sebelah kanan penunjuk waktu/jam).

---

## 1. Ringkasan & Struktur Halaman

Halaman ini berfungsi sebagai pusat informasi akun serta pengaturan profil pengelola aplikasi (Admin / Petugas).

### Komponen Utama Halaman:
1. **Header System Bar (Top Header)**
   - Branding Aplikasi (`Perpustakaan Mitra`) di sebelah kiri.
   - Penunjuk Waktu real-time (`DD MMMM YYYY | HH:mm:ss WIB`).
   - Tombol Quick Profile & Dropdown / Navigation Link di paling kanan.

2. **Breadcrumb & Title Header**
   - Judul Sub-halaman (`Profil Saya`).
   - Navigasi breadcrumb (`Home / Profil Saya`).

3. **Card Banner Utama (Hero Profile Card)**
   - **Avatar / Foto Profil**: Menampilkan foto pengelola dengan border melingkar yang kontras.
   - **Nama Lengkap & Role**: Teks tebal untuk Nama, serta badge/teks subtitle untuk Role (`Admin Pusat` / `Petugas Perpustakaan`).
   - **Aksi Cepat (Action Buttons)**:
     - Tombol **Update Avatar** (Biru Cerah / Accent Color).
     - Tombol **Update Profil** (Kuning Amber / Gold dengan kontras teks gelap yang jelas).

4. **Tabel Details / Ringkasan Data Akun**
   Menampilkan daftar atribut pengguna secara terstruktur dalam bentuk list/tabel ringkas:
   - **Username**: Nama pengguna untuk login.
   - **Email**: Alamat email terdaftar.
   - **No. Telepon / WhatsApp**: Nomor kontak aktif.
   - **Status**: Badge indikator status akun (contoh: `ACTIVE` dengan warna hijau yang kontras/jelas).
   - **Group / Hak Akses**: Badge role (`ADMIN` / `PETUGAS`).
   - **Provinsi**: Lokasi wilayah tugas/wilayah perpustakaan.
   - **Kabupaten / Kota**: Lokasi spesifik kabupaten/kota.

---

## 2. Peningkatan Skema Warna (Color Palette & Contrast Guidelines)

Agar tampilan terlihat **jelas, profesional, dan mudah dibaca (high contrast)**:

* **Background Header/Top Banner**: `Deep Navy Blue` (`#1E3A8A` atau `#1F4EAD`) - memberikan kesan profesional dan memisahkan header dengan konten body.
* **Background Card Profile**: `Pure White` (`#FFFFFF`) dengan Soft Drop Shadow (`shadow-lg`).
* **Text Utama (Labels & Values)**: `Slate 900` (`#0F172A`) atau `Gray 800` (`#1F2937`) - sangat kontras di atas background putih.
* **Teks Icon**: `Slate 600` (`#475569`) - agar tetap terdefinisi dengan jelas.
* **Tombol Update Avatar**: Primary Blue (`#2563EB`) dengan teks putih (`#FFFFFF`).
* **Tombol Update Profil**: Accent Yellow/Amber (`#F59E0B`) dengan teks gelap (`#1E293B`) atau Teks Putih Tebal agar tidak samar.
* **Status Badge (`ACTIVE`)**: Background Hijau Emerald Terang (`#10B981` atau `#DCFCE7` dengan teks `#15803D`).
* **Group Badge (`ADMIN` / `PETUGAS`)**: Background Dark Slate (`#334155`) dengan teks putih (`#FFFFFF`).

---

## 3. Prompt untuk AI Generator / Frontend Developer

Gunakan prompt di bawah ini jika Anda ingin meng-generate komponen UI ini menggunakan Tailwind CSS / React / HTML Dashboard framework:

```text
Create a clean, modern, and high-contrast User Profile page UI for a library management dashboard ("Perpustakaan Mitra") targeting Admin and Officer (Petugas) roles.

Key Requirements:
1. Layout Structure:
   - Header Bar: Dark Navy Blue (#1E3A8A). Shows app title "Perpustakaan Mitra" on the left, date/clock "8 November 2026 | 23:32:41 WIB" and a styled profile action button on the right.
   - Breadcrumb section: Title "User / Profil Saya" with "Home / Profil Saya" links.
   - Main Content Container: Clean light gray background (#F8FAFC) featuring a prominent white card container with sharp typography and high-contrast colors.

2. Profile Header Banner Inside Card:
   - Gradient blue background (#3B82F6 to #1D4ED8) for the top banner inside the profile card.
   - Circular avatar on the left with a crisp border.
   - User Details: Display Full Name (e.g., "Admin Pusat") in bold white font and role subtitle ("admin" / "petugas").
   - Action Buttons on top-right of the banner:
     * "Update Avatar" button: Solid Blue (#2563EB) with white text and icon.
     * "Update Profil" button: Vibrant Amber (#F59E0B) with dark navy text (#0F172A) for high contrast and readability.

3. Profile Information List:
   - High-contrast list layout with icons and bold labels on the left, and values aligned neatly on the right.
   - Rows to include:
     * Username (Icon: User, Value: "admin")
     * Email (Icon: Mail, Value: "admin@admin.com")
     * No Telepon (Icon: Phone, Value: "08118055666")
     * Status (Icon: Check-Circle, Value: Badge green "ACTIVE")
     * Group (Icon: Users, Value: Badge slate "ADMIN")
     * Provinsi (Icon: MapPin, Value: "DKI Jakarta")
     * Kabupaten / Kota (Icon: MapPin, Value: "Kota Jakarta Selatan")
   - Ensure clear light borders between rows for optimal readability.
```

---

## 4. Alur Interaksi (User Flow)

1. **Klik Tombol "Profile" di Top Header:**
   - User mengarah ke route `/profile` atau `/admin/profile`.
2. **Klik Tombol "Update Avatar":**
   - Membuka Modal/Popup untuk mengunggah berkas foto baru (`.jpg`, `.png`, maks 2MB) dengan fitur preview.
3. **Klik Tombol "Update Profil":**
   - Mengubah mode tampilan ringkasan menjadi mode Form Edit (atau membuka Modal Edit Profil) untuk mengubah Nama, No Telepon, Email, Provinsi, dan Kabupaten/Kota.