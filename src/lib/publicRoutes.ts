const PAGE_TO_PATH: Record<string, string> = {
  home: '/',
  profil: '/profil',
  layanan: '/layanan',
  'peminjaman-pengembalian': '/layanan/peminjaman-pengembalian',
  'layanan-referensi': '/layanan/referensi',
  'layanan-penelusuran': '/layanan/penelusuran',
  'layanan-anak-pemuda': '/layanan/anak-pemuda',
  'layanan-digital': '/layanan/digital',
  'jam-operasional': '/jam-operasional',
  keanggotaanmandiri: '/keanggotaan-mandiri',
  'keanggotaan-mandiri': '/keanggotaan-mandiri',
  bukutamu: '/buku-tamu',
  'buku-tamu': '/buku-tamu',
  opac: '/opac',
  berita: '/berita',
  galeri: '/galeri',
  kontak: '/kontak',
  statistik: '/statistik',
  'statistik-pengunjung': '/statistik/pengunjung',
  'statistik-peminjaman': '/statistik/peminjaman',
  'statistik-anggota': '/statistik/anggota',
};

/** Mengubah kunci halaman internal (gaya hash lama) menjadi path Next.js. */
export function pageToPath(page: string): string {
  const key = String(page || 'home').trim();
  if (!key) return '/';
  if (key.startsWith('berita/')) return `/berita/${key.slice('berita/'.length)}`;
  if (key.startsWith('/')) return key;
  return PAGE_TO_PATH[key] || `/${key}`;
}
