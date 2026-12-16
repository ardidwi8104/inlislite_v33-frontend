# Dokumentasi Spesifikasi Sub-Menu Laporan (Bagian 2)

Dokumen ini berisi spesifikasi teknis dan panduan implementasi UI/UX untuk tiga modul lanjutan pada sub-menu Laporan aplikasi Perpustakaan Mitra: **Laporan Peminjaman Buku (Sirkulasi)**, **Laporan Buku Tamu**, dan **Laporan Baca Ditempat**.

---

## 1. Laporan Peminjaman Buku / Sirkulasi (`laporan-sirkulasi.md`)

### Informasi Umum
* **Judul Halaman**: Laporan Peminjaman Buku
* **Sub-judul**: Export Data Peminjaman dengan Multiple Filter
* **Path / URL**: `/laporan/sirkulasi`

### Struktur Antarmuka & Komponen

#### A. Pemilihan Kolom Ekspor (`Pilih Kolom yang akan diekspor`)
* **Checkbox Master**: `Pilih Semua Kolom` (Fitur *Select/Deselect All*).
* **Daftar Checkbox Kolom**:
  * Nama Anggota, Nomor Anggota, Nomor Barcode, Judul Buku, Tanggal Peminjaman, Tanggal Jatuh Tempo, Tanggal Pengembalian, Petugas Peminjaman, Petugas Pengembalian, Jenis Kelamin, Status Peminjaman.

#### B. Form Filter Data
1. **Filter Berdasarkan Tanggal Peminjaman**: `Tanggal Mulai` (Datepicker) & `Tanggal Akhir` (Datepicker).
2. **Filter Berdasarkan Status Peminjaman**: Dropdown `Status Peminjaman` (Default: `-- Semua Status --`).
3. **Filter Berdasarkan Nama Anggota**: Input Text `Nama Anggota` (Placeholder: *"Masukkan nama anggota..."*).
4. **Filter Berdasarkan Judul Buku**: Input Text `Judul Buku` (Placeholder: *"Masukkan judul buku..."*).

#### C. Tombol Aksi (Action Buttons)
* **Preview Data (100 Baris Pertama)**: Tombol Biru (Icon Mata).
* **Export ke Excel (Semua Data)**: Tombol Hijau (Icon Excel).
* **Export ke PDF (Semua Data)**: Tombol Merah (Icon PDF).
* **Clear All Filters**: Tombol Abu-abu (Icon Reset).

---

## 2. Laporan Buku Tamu (`laporan-buku-tamu.md`)

### Informasi Umum
* **Judul Halaman**: Laporan Buku Tamu
* **Sub-judul**: Daftar Semua Kunjungan
* **Path / URL**: `/laporan/buku-tamu`

### Struktur Antarmuka & Komponen

#### A. Pemilihan Kolom Ekspor (`Pilih Kolom yang akan diekspor`)
* **Checkbox Master**: `Pilih Semua Kolom` (Fitur *Select/Deselect All*).
* **Daftar Checkbox Kolom**:
  * Nomor Kunjungan, Lokasi Perpustakaan, Lokasi Ruang, Tanggal Kunjungan, Kriteria Pengunjung, Nama, Jenis Kelamin, Pekerjaan, Pendidikan, Tujuan Kunjungan, Informasi Dicari.

#### B. Form Filter Data
1. **Filter Berdasarkan**: Dropdown Kategori Filter Utama (Default: `Tanggal`).
2. **Filter Berdasarkan Tanggal**: `Tanggal Mulai` (Datepicker) & `Tanggal Akhir` (Datepicker).
3. **Filter Berdasarkan Jenis Kelamin**: Dropdown `Jenis Kelamin` (Default: `-- Semua Jenis Kelamin --`).
4. **Filter Berdasarkan Kriteria Pengunjung**: Dropdown `Kriteria Pengunjung` (Default: `-- Semua Kriteria Pengunjung --`).
5. **Filter Berdasarkan Lokasi Perpustakaan**: Dropdown `Lokasi Perpustakaan` (Default: `-- Semua Lokasi Perpustakaan --`).
6. **Filter Berdasarkan Ruang Perpustakaan**: Dropdown `Lokasi Ruang` (Default: `-- Semua Ruang Perpustakaan --`).
7. **Filter Berdasarkan Tujuan Kunjungan**: Dropdown `Tujuan Kunjungan` (Default: `-- Semua Tujuan Kunjungan --`).
8. **Tampilkan Kop Laporan**: Dropdown `Kop Laporan` (Default: `-- Pilih Kop Laporan --`).

#### C. Tombol Aksi (Action Buttons)
* **Export Excel**: Tombol Hijau.
* **Export PDF**: Tombol Merah.

#### D. Area Preview Data
* **Judul**: Preview Data (20 Baris Pertama)
* **Tampilan Default**: Pesan *"Pilih minimal satu kolom untuk melihat preview data"*.

---

## 3. Laporan Baca Ditempat (`laporan-baca-ditempat.md`)

### Informasi Umum
* **Judul Halaman**: Laporan Baca Ditempat
* **Sub-judul**: Daftar Semua Baca Ditempat
* **Path / URL**: `/laporan/baca-ditempat`

### Struktur Antarmuka & Komponen

#### A. Pemilihan Kolom Ekspor (`Pilih Kolom yang akan diekspor`)
* **Checkbox Master**: `Pilih Semua Kolom` (Fitur *Select/Deselect All*).
* **Daftar Checkbox Kolom**:
  * Nomor Pengunjung, Lokasi Perpustakaan, Lokasi Ruang, Tanggal Kunjungan, Nama, No. Induk, No. Anggota.

#### B. Form Filter Data
1. **Filter Berdasarkan Tanggal Kunjungan**: `Tanggal Mulai` (Datepicker) & `Tanggal Akhir` (Datepicker).
2. **Filter Berdasarkan Bulan & Tahun Kunjungan**: Dropdown `Bulan` & Dropdown `Tahun`.
3. **Filter Berdasarkan Tahun Kunjungan Saja**: Dropdown `Tahun`.
4. **Filter Berdasarkan Jenis Anggota**: Dropdown `Jenis Anggota` (Default: `-- Semua Jenis Anggota --`).
5. **Filter Berdasarkan Lokasi Perpustakaan**: Dropdown `Lokasi Perpustakaan` (Default: `-- Semua Lokasi Perpustakaan --`).
6. **Filter Berdasarkan Lokasi Ruang**: Dropdown `Lokasi Ruang` (Default: `-- Semua Lokasi Ruang --`).
7. **Filter Berdasarkan Nomor Induk**: Input Text `Nomor Induk` (Placeholder: *"Masukkan no induk..."*).
8. **Filter Berdasarkan Penerbit**: Input Text `Penerbit` (Placeholder: *"Masukkan nama penerbit..."*).

#### C. Tombol Aksi (Action Buttons)
* **Export Excel**: Tombol Hijau.
* **Export PDF**: Tombol Merah.
* **Clear All Filters**: Tombol Abu-abu.

#### D. Peringatan & Preview Data
* **Alert Warning**: *"Perhatian: Export data dalam jumlah besar membutuhkan waktu lebih lama. Maksimum export: 50,000 records. Gunakan filter untuk mengurangi jumlah data jika diperlukan."*
* **Judul Preview**: Preview Data (20 Baris Pertama)
* **Info Box**: *"Preview akan otomatis terupdate setiap kali Anda mengubah pilihan kolom atau filter."*
* **Tampilan Default**: Pesan *"Pilih minimal satu kolom untuk melihat preview data"*.