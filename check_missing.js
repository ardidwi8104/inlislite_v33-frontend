const fs = require('fs');
const path = require('path');

// Sidebar menu items with CHILD_TO_MENU that should have pages
const expectedPages = {
  petugas: [
    // Koleksi
    '/(backoffice)/petugas/koleksi/daftar-katalog',
    '/(backoffice)/petugas/koleksi/karantina-katalog',
    '/(backoffice)/petugas/koleksi/salin-katalog',
    '/(backoffice)/petugas/koleksi/daftar-eksemplar',
    '/(backoffice)/petugas/koleksi/import-excel',
    '/(backoffice)/petugas/koleksi/karantina-eksemplar',
    // Keanggotaan
    '/(backoffice)/petugas/keanggotaan/validasi-anggota',
    '/(backoffice)/petugas/keanggotaan/anggota-aktif',
    '/(backoffice)/petugas/keanggotaan/entri-anggota',
    '/(backoffice)/petugas/keanggotaan/daftar-anggota',
    '/(backoffice)/petugas/keanggotaan/perpanjangan-anggota',
    '/(backoffice)/petugas/keanggotaan/import-anggota',
    '/(backoffice)/petugas/keanggotaan/keranjang-anggota',
    // Sirkulasi
    '/(backoffice)/petugas/sirkulasi/entri-peminjaman',
    '/(backoffice)/petugas/sirkulasi/entri-perpanjangan',
    '/(backoffice)/petugas/sirkulasi/entri-pengembalian',
    '/(backoffice)/petugas/sirkulasi/peminjaman',
    '/(backoffice)/petugas/sirkulasi/perpanjangan',
    '/(backoffice)/petugas/sirkulasi/pengembalian',
    '/(backoffice)/petugas/sirkulasi/pelanggaran',
    // Buku Tamu
    '/(backoffice)/petugas/buku-tamu/validasi',
    '/(backoffice)/petugas/buku-tamu/daftar',
    // Baca di Tempat
    '/(backoffice)/petugas/baca-di-tempat',
    // Laporan
    '/(backoffice)/petugas/laporan/katalog',
    '/(backoffice)/petugas/laporan/eksemplar',
    '/(backoffice)/petugas/laporan/anggota',
    '/(backoffice)/petugas/laporan/peminjaman-buku',
    '/(backoffice)/petugas/laporan/buku-tamu',
    '/(backoffice)/petugas/laporan/baca-ditempat',
    // MISSING: Stockopname (single menu)
    '/(backoffice)/petugas/stockopname',
    // MISSING: Pengaturan menus
    '/(backoffice)/petugas/pengaturan-umum',
    '/(backoffice)/petugas/pengaturan-katalog',
    '/(backoffice)/petugas/pengaturan-eksemplar',
    '/(backoffice)/petugas/pengaturan-keanggotaan',
    '/(backoffice)/petugas/pengaturan-sirkulasi',
    '/(backoffice)/petugas/pengaturan-bukutamu',
    '/(backoffice)/petugas/setelan',
  ],
  admin: [
    '/(backoffice)/admin/otorisasi/akun-petugas',
    // MISSING: Setelan
    '/(backoffice)/admin/setelan',
  ]
};

function pageExists(route) {
  const pagePath = path.join(__dirname, 'src/app', route, 'page.jsx');
  return fs.existsSync(pagePath);
}

console.log('=== MISSING PETUGAS PAGES ===');
expectedPages.petugas.forEach(p => {
  if (!pageExists(p)) console.log('MISSING:', p);
  else console.log('OK:', p);
});

console.log('\n=== MISSING ADMIN PAGES ===');
expectedPages.admin.forEach(p => {
  if (!pageExists(p)) console.log('MISSING:', p);
  else console.log('OK:', p);
});
