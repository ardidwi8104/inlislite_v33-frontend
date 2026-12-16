import React from 'react';
import ServicePage from '@/components/ServicePage';

export default function AnakPemudaPage() {
  return (
    <ServicePage
      eyebrow="Layanan"
      title="Layanan Anak & Pemuda"
      description="Koleksi, ruang baca, dan kegiatan literasi yang dirancang khusus untuk anak-anak dan remaja."
      crumbs={[{ label: 'Layanan', href: '/layanan' }, { label: 'Anak & Pemuda' }]}
      sections={[
        {
          title: 'Ruang baca anak',
          icon: 'fa-solid fa-child-reaching',
          paragraphs: [
            'Ruang layanan anak menyediakan koleksi bergambar, buku cerita, buku pengetahuan, dan majalah anak dalam tata letak yang ramah dan aman. Orang tua atau pendamping diharapkan mendampingi anak selama berada di ruang baca.',
          ],
          list: [
            'Koleksi buku cerita, dongeng, dan buku bergambar.',
            'Buku pengetahuan dan ensiklopedia anak.',
            'Majalah dan bahan bacaan remaja.',
            'Area baca lesehan dan meja baca anak.',
          ],
        },
        {
          title: 'Kegiatan literasi',
          icon: 'fa-solid fa-calendar-days',
          paragraphs: [
            'Perpustakaan secara berkala menyelenggarakan kegiatan literasi seperti mendongeng, kelas menggambar, lomba bercerita, dan diskusi buku remaja. Informasi kegiatan diumumkan melalui halaman berita dan media sosial perpustakaan.',
          ],
        },
        {
          title: 'Aturan kunjungan',
          icon: 'fa-solid fa-shield-heart',
          list: [
            'Anak usia di bawah 10 tahun wajib didampingi orang tua atau pendamping.',
            'Jaga kebersihan dan ketenangan ruang baca.',
            'Kembalikan buku ke rak setelah dibaca.',
            'Makan dan minum dilakukan di area yang telah disediakan.',
          ],
        },
      ]}
      info={{
        title: 'Informasi layanan',
        items: [
          { label: 'Lokasi', value: 'Ruang layanan anak' },
          { label: 'Hari layanan', value: 'Senin – Minggu' },
          { label: 'Jam layanan', value: '08.00 – 19.00 WITA' },
          { label: 'Pendampingan', value: 'Wajib untuk usia < 10 tahun' },
        ],
        note: 'Jadwal kegiatan literasi dapat berubah; pantau halaman berita untuk informasi terbaru.',
      }}
      cta={{
        title: 'Cari bacaan untuk anak?',
        text: 'Telusuri koleksi anak dan remaja melalui katalog OPAC.',
        href: '/opac',
        label: 'Telusuri koleksi',
      }}
    />
  );
}
