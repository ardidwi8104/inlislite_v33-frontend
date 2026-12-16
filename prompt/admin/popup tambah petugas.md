# Prompt Pengembangan UI Component: Modal Tambah Petugas

## Deskripsi Tugas
Buat komponen Modal / Pop-up **"Tambah Petugas"** berbasis React (atau framework sesuai stack) dengan Tailwind CSS / styling yang selaras dengan antarmuka Sistem Informasi Perpustakaan[cite: 1]. 

---

## 1. Spesifikasi Judul & Header Modal
- **Judul Modal:** `+ Tambah Petugas`[cite: 1]
- **Tombol Tutup:** Icon `X` di sudut kanan atas[cite: 1].

---

## 2. Struktur Input & Form Field

Silakan susun form dengan tata letak grid 2 kolom untuk efisiensi ruang:

1. **Username** *(Wajib / Required)*
   - **Label:** `Username*`[cite: 1]
   - **Placeholder:** `Masukkan username`[cite: 1]
   - **Lebar:** Full Width (1 Kolom Penuh)[cite: 1]

2. **Nama Depan & Nama Belakang**
   - **Kolom Kiri Label:** `Nama Depan`[cite: 1]
     - **Placeholder:** `Nama Depan`[cite: 1]
   - **Kolom Kanan Label:** `Nama Belakang`[cite: 1]
     - **Placeholder:** `Nama Belakang`[cite: 1]

3. **Email & Nomor Telepon**
   - **Kolom Kiri Label:** `Email*` *(Wajib / Required)*[cite: 1]
     - **Placeholder:** `Email`[cite: 1]
     - **Type:** `email`
   - **Kolom Kanan Label:** `No. Telepon`[cite: 1]
     - **Placeholder:** `No. Telepon`[cite: 1]
     - **Type:** `tel`

4. **Password & Konfirmasi Password**
   - **Kolom Kiri Label:** `Password`[cite: 1]
     - **Placeholder:** `••••••••`[cite: 1]
     - **Type:** `password`
     - **Teks Bantuan (Help Text):** *"Minimal 8 karakter. Biarkan kosong jika tidak ada perubahan."*[cite: 1]
   - **Kolom Kanan Label:** `Konfirmasi Password`[cite: 1]
     - **Placeholder:** `Konfirmasi Password`[cite: 1]
     - **Type:** `password`

5. **Akses Lokasi Perpustakaan**
   - **Label:** `Akses Lokasi Perpustakaan`[cite: 1]
   - **Tipe Input:** Select / Multi-Select Dropdown[cite: 1]
   - **Placeholder:** `Pilih Akses Lokasi`[cite: 1]
   - **Lebar:** Full Width (1 Kolom Penuh)[cite: 1]

*(Catatan: Opsi pilihan Role telah dihapus dari spesifikasi ini sesuai kebutuhan)*[cite: 1].

---

## 3. Footer & Action Buttons
Letakkan di posisi kanan bawah (*align-right*):
- **Tombol Batal / Tutup:** Warna Abu-abu (`bg-gray-500`), Teks: `Tutup`[cite: 1]
- **Tombol Simpan:** Warna Biru (`bg-blue-600`), Teks: `Simpan`[cite: 1]

---

## 4. Ketentuan Validasi Form
- Validasi *field mandatory* pada Client-side (`Username` dan `Email`).
- Validasi format `Email` harus sesuai standar alamat email valid.
- Validasi pencocokan nilai antara `Password` dan `Konfirmasi Password`.