import React from 'react';
import ServicePage from '@/components/ServicePage';

export default function DigitalPage() {
  return (
    <ServicePage
      eyebrow="Layanan"
      title="Layanan Digital & E-Buku"
      description="Akses koleksi digital, repositori, dan sumber belajar elektronik dari mana saja."
      crumbs={[{ label: 'Layanan', href: '/layanan' }, { label: 'Digital & E-Buku' }]}
      sections={[
        {
          title: 'Koleksi digital',
          icon: 'fa-solid fa-tablet-screen-button',
          paragraphs: [
            'Layanan digital menyediakan akses ke koleksi e-book, dokumen repositori, dan sumber belajar elektronik. Pemustaka dapat memanfaatkan komputer layanan atau perangkat pribadi yang terhubung ke jaringan perpustakaan.',
          ],
          list: [
            'E-book dan buku digital berbahasa Indonesia.',
            'Repositori karya ilmiah dan dokumen daerah.',
            'Sumber belajar elektronik untuk pelajar dan mahasiswa.',
            'Katalog online (OPAC) yang dapat diakses 24 jam.',
          ],
        },
        {
          title: 'Fasilitas pendukung',
          icon: 'fa-solid fa-wifi',
          paragraphs: [
            'Perpustakaan menyediakan Wi-Fi gratis, komputer penelusuran, dan area baca yang nyaman. Petugas siap membantu pemustaka yang belum terbiasa mengakses layanan digital.',
          ],
        },
        {
          title: 'Etika penggunaan',
          icon: 'fa-solid fa-scale-balanced',
          list: [
            'Gunakan fasilitas digital untuk kegiatan belajar dan penelitian.',
            'Hormati hak cipta; dilarang menggandakan koleksi digital untuk tujuan komersial.',
            'Jaga keamanan data pribadi dan tidak mengakses situs terlarang.',
            'Matikan perangkat setelah selesai digunakan.',
          ],
        },
      ]}
      info={{
        title: 'Informasi layanan',
        items: [
          { label: 'Akses OPAC', value: '24 jam melalui portal' },
          { label: 'Wi-Fi', value: 'Gratis untuk pemustaka' },
          { label: 'Komputer layanan', value: 'Tersedia di ruang baca' },
          { label: 'Bantuan petugas', value: '08.00 – 19.00 WITA' },
        ],
        note: 'Sebagian koleksi digital hanya dapat diakses di jaringan perpustakaan karena ketentuan lisensi.',
      }}
      cta={{
        title: 'Mulai jelajahi koleksi digital',
        text: 'Gunakan katalog OPAC untuk menemukan koleksi, lalu ikuti tautan akses digital yang tersedia.',
        href: '/opac',
        label: 'Buka OPAC',
      }}
    />
  );
}
