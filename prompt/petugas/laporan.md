# Dokumentasi Spesifikasi & Optimasi UI/UX Sub-Menu Laporan

Dokumen ini berisi panduan redesain layout untuk sub-menu **Laporan Katalog**, **Laporan Eksemplar**, dan **Laporan Anggota**. Tujuan utamanya adalah mengoptimalkan ruang tampilan (space-efficiency) agar antarmuka ringkas, tidak memanjang ke bawah saat di-*screenshot*, namun tetap responsif di berbagai ukuran layar.

---

## 1. Panduan Layout & Grid Global (Anti-Memanjang)

Untuk mencegah halaman terlalu panjang ke bawah, gunakan aturan tata letak berikut:

* **Section Checkbox Kolom (Compact Grid & Collapse)**:
  * Tempatkan checkbox pilihan kolom dalam container ber-**scroll internal** (`max-height: 180px` atau `200px`) atau gunakan fitur **Accordion Toggle** (`[ Hide / Show Kolom ]`).
  * Tampilkan checkbox dalam grid 4 hingga 6 kolom pada layar desktop (`grid-cols-2 md:grid-cols-4 lg:grid-cols-6 gap-2`).
* **Section Filter (Multi-Column Compact Grid)**:
  * Kelompokkan filter yang sejenis ke dalam card/grid 3 atau 4 kolom (`grid-cols-1 md:grid-cols-3 lg:grid-cols-4 gap-3`).
  * Gunakan komponen *floating label* atau *inline label* untuk menghemat jarak vertikal (*margin/padding* diperketat).
* **Floating Action Bar (Optional)**:
  * Tombol aksi (`Export Excel`, `Export PDF`, `Clear Filters`) diletakkan sejajar dalam 1 baris di bagian atas atau menggunakan *sticky bar* bawah agar tidak memakan ruang tinggi vertikal form.
* **Preview Data Section**:
  * Berikan `max-height: 350px` dengan `overflow-x-auto` dan `overflow-y-auto` pada tabel preview.

---

## 2. Laporan Katalog (`laporan-katalog.md`)

### Informasi Utama
* **URL**: `/laporan/katalog`
* **Layout Goal**: Menampilkan 10 filter & 23 checkbox kolom dalam 1 area layar tanpa *scroll* berlebih.

### Komponen & Grid Layout

#### A. Pemilihan Kolom Ekspor (Collapsible Card)
* **Header**: `Pilih Kolom yang akan diekspor` | Action: Checkbox `Pilih Semua` & Button `[ Collapse/Expand ]`
* **Container**: `max-h-48 overflow-y-auto p-3 border rounded-lg bg-gray-50`
* **Grid Kolom**: `grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-6 gap-2 text-xs`
* **Daftar Field**: No. Kontrol, BIB ID, Judul, Pengarang, Edisi, Penerbit, Tempat Terbit, Tahun Terbit, Subjek, Deskripsi Fisik, ISBN, No. Panggil, Bahasa, Klas DDC, Abstrak, Status OPAC, Status BNI, Status KIN, Status RDA, Dibuat Oleh, Tanggal Dibuat, Diperbarui Oleh, Tanggal Diperbarui.

#### B. Filter Data (Compact 4-Column Grid)
Gunakan layout `grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-3`:
1. **Rentang Tanggal Dibuat**: Datepicker `Tanggal Mulai` & `Tanggal Akhir` (1 Card / 2 Col).
2. **Bulan & Tahun Dibuat**: Dropdown `Bulan` & Dropdown `Tahun`.
3. **Pengarang & Subjek**: Input `Pengarang` & Input `Subjek`.
4. **Penerbit & Tempat Terbit**: Input `Penerbit` & Input `Tempat Terbit`.
5. **User & Klasifikasi**: Dropdown `Dibuat Oleh`, Dropdown `Diperbarui Oleh`, Dropdown `Klas DDC`.

#### C. Tombol Aksi & Bar Informasi (Single Row)
* **Baris Tombol**: `flex flex-wrap items-center justify-between gap-2 border-t pt-3`
* **Elemen**: 
  * Left: Icon Info/Warning (*Compact Tooltip / Alert Inline*).
  * Right: `[ Export Excel ]` (Hijau) | `[ Export PDF ]` (Merah) | `[ Clear Filters ]` (Abu-abu).

---

## 3. Laporan Eksemplar (`laporan-eksemplar.md`)

### Informasi Utama
* **URL**: `/laporan/eksemplar`
* **Layout Goal**: Memadatkan 32 pilihan kolom dan 11 filter agar pas dalam 1 tangkapan layar desktop.

### Komponen & Grid Layout

#### A. Pemilihan Kolom Ekspor (Compact Scroll Box)
* **Header**: `Pilih Kolom Eksemplar` | Checkbox `Pilih Semua`
* **Container Grid**: `grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-6 gap-2 max-h-52 overflow-y-auto text-xs`
* **Daftar Field**: No. Barcode, Tanggal Pengadaan, No. Induk, Judul, Pengarang, Edisi, Penerbit, Tempat Terbit, Tahun Terbit, Subjek, ISBN, No. Panggil, Bahasa, No. Dewey, No. RFID, Jenis Sumber, Bentuk Fisik, Kategori, Akses, Lokasi Ruang, Nama Sumber, Ketersediaan, Status OPAC, Status DRM, Mata Uang, Harga, Satuan Harga, Lokasi Perpustakaan, Dibuat Oleh, Tanggal Dibuat, Diperbarui Oleh, Tanggal Diperbarui.

#### B. Filter Data (Compact Grid 4-Kolom)
Gunakan layout `grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-3`:
1. **Tanggal Dibuat**: `Mulai` - `Akhir` (Datepicker).
2. **Bulan/Tahun Dibuat**: `Bulan` & `Tahun` (Dropdown).
3. **Tanggal Pengadaan**: `Mulai` - `Akhir` (Datepicker).
4. **Lokasi**: Dropdown `Lokasi Perpustakaan` & `Lokasi Ruang`.
5. **Detail Buku**: Input `Pengarang`, `Tempat Terbit`, `Subjek`, `Penerbit`.
6. **User Info**: Dropdown `Dibuat Oleh` & `Diperbarui Oleh`.

#### C. Floating Action & Preview Section
* **Alert Banner**: Mini Alert Box (`text-xs p-2 bg-yellow-50 text-yellow-800 rounded`).
* **Control Buttons**: Row horizontal kompak.
* **Preview Data Box**: Fixed height `max-h-60 overflow-auto`.

---

## 4. Laporan Anggota (`laporan-anggota.md`)

### Informasi Utama
* **URL**: `/laporan/anggota`
* **Layout Goal**: Menata 21 kolom dan 15 input filter ke dalam kelompok visual yang efisien (*Compact Grouping*).

### Komponen & Grid Layout

#### A. Pemilihan Kolom Ekspor (Compact Scroll Box)
* **Header**: `Pilih Kolom Anggota` | Checkbox `Pilih Semua`
* **Container Grid**: `grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-6 gap-2 max-h-44 overflow-y-auto text-xs`
* **Daftar Field**: Nomor Anggota, Nama Lengkap, Tempat Lahir, Tanggal Lahir, Alamat, Telepon, Email, Provinsi, Kota, Kecamatan, Kelurahan, RT, RW, Nama Institusi, Nomor Identitas, Tanggal Registrasi, Tanggal Berakhir, Dibuat Oleh, Diperbarui Oleh, Jenis Kelamin, Jenis Anggota.

#### B. Filter Data (Grouped Section Grid)
Bagi form filter menjadi 3 sub-section kecil menggunakan 4-column responsive grid (`grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-2.5`):
* **Group Registrasi & Demografi**: 
  * `Tanggal Registrasi` (Mulai-Akhir), `Bulan & Tahun Registrasi`, `Tanggal Lahir` (Mulai-Akhir), Dropdown `Jenis Kelamin`, Dropdown `Jenis Anggota`.
* **Group Biodata & Lokasi**: 
  * Input `Nama Lengkap`, `Tempat Lahir`, `Alamat`, `Provinsi`, `Kota`, `Institusi`, `Email`.
* **Group Meta**: 
  * Dropdown `Dibuat Oleh`, Dropdown `Diperbarui Oleh`.

#### C. Action Bar & Preview Box
* **Action Buttons**: Sejajar di bagian bawah filter (`flex justify-end gap-2`).
* **Data Preview**: Table container `max-h-64 overflow-y-auto` dengan informasi `Preview Data (20 Baris Pertama)`.