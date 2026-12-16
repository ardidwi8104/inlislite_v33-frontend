import React from 'react';
import ServicePage from '@/components/ServicePage';

export default function PenelusuranPage() {
  return (
    <ServicePage
      eyebrow="Layanan"
      title="Layanan Penelusuran Informasi"
      description="Pendampingan menelusuri sumber informasi cetak dan elektronik secara terarah dan efisien."
      crumbs={[{ label: 'Layanan', href: '/layanan' }, { label: 'Penelusuran Informasi' }]}
      sections={[
        {
          title: 'Penelusuran terarah',
          icon: 'fa-solid fa-magnifying-glass-chart',
          paragraphs: [
            'Layanan penelusuran informasi membantu pemustaka yang membutuhkan sumber spesifik namun belum menemukan kata kunci yang tepat. Petugas akan membantu menyusun strategi penelusuran, memilih basis data, dan menilai relevansi hasil.',
          ],
          list: [
            'Penyusunan kata kunci dan strategi boolean sederhana.',
            'Penelusuran katalog OPAC dan repositori digital.',
            'Identifikasi sumber primer dan sekunder.',
            'Bantuan menilai kredibilitas sumber informasi.',
          ],
        },
        {
          title: 'Cara mengajukan',
          icon: 'fa-solid fa-list-check',
          steps: [
            'Isi formulir permintaan penelusuran di meja layanan atau hubungi petugas.',
            'Jelaskan topik, batas waktu, dan jenis sumber yang dibutuhkan.',
            'Petugas melakukan penelusuran dan menyiapkan daftar sumber.',
            'Pemustaka menerima hasil penelusuran dan arahan akses.',
          ],
        },
        {
          title: 'Literasi informasi',
          icon: 'fa-solid fa-graduation-cap',
          paragraphs: [
            'Selain penelusuran, petugas menyediakan bimbingan singkat literasi informasi: cara mengevaluasi sumber, menghindari plagiarisme, dan memanfaatkan fitur pencarian lanjutan pada katalog.',
          ],
        },
      ]}
      info={{
        title: 'Informasi layanan',
        items: [
          { label: 'Sasaran', value: 'Pelajar, mahasiswa, peneliti, umum' },
          { label: 'Lokasi', value: 'Meja layanan referensi' },
          { label: 'Jam layanan', value: '08.00 – 19.00 WITA' },
          { label: 'Biaya', value: 'Gratis' },
        ],
        note: 'Permintaan penelusuran dengan cakupan luas sebaiknya diajukan minimal dua hari sebelum dibutuhkan.',
      }}
      cta={{
        title: 'Mulai penelusuran mandiri',
        text: 'Gunakan OPAC untuk mencari koleksi berdasarkan judul, pengarang, subjek, atau tahun terbit.',
        href: '/opac',
        label: 'Buka OPAC',
      }}
    />
  );
}
