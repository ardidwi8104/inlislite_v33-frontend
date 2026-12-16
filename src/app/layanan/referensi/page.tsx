import React from 'react';
import ServicePage from '@/components/ServicePage';

export default function ReferensiPage() {
  return (
    <ServicePage
      eyebrow="Layanan"
      title="Layanan Referensi"
      description="Bantuan pencarian informasi dan referensi untuk penelitian, tugas akademik, maupun kebutuhan pengetahuan umum."
      crumbs={[{ label: 'Layanan', href: '/layanan' }, { label: 'Layanan Referensi' }]}
      sections={[
        {
          title: 'Apa yang kami bantu?',
          icon: 'fa-solid fa-file-lines',
          paragraphs: [
            'Layanan referensi membantu pemustaka menemukan sumber informasi yang tepat, baik koleksi tercetak maupun elektronik. Petugas referensi akan mendampingi Anda menentukan kata kunci, memilih sumber, dan mengutip informasi secara benar.',
          ],
          list: [
            'Pencarian buku, ensiklopedia, kamus, dan koleksi referensi lainnya.',
            'Bantuan penelusuran jurnal, skripsi, dan sumber daring.',
            'Bimbingan sitasi dan penyusunan daftar pustaka.',
            'Konsultasi topik penelitian dan tugas akhir.',
          ],
        },
        {
          title: 'Alur layanan',
          icon: 'fa-solid fa-list-check',
          steps: [
            'Sampaikan kebutuhan informasi atau topik yang sedang Anda kerjakan.',
            'Petugas melakukan penelusuran awal dan menawarkan sumber yang relevan.',
            'Pemustaka membaca koleksi di ruang referensi atau mengakses sumber digital.',
            'Petugas membantu pencatatan sumber untuk keperluan kutipan.',
          ],
        },
        {
          title: 'Koleksi referensi',
          icon: 'fa-solid fa-book-bookmark',
          paragraphs: [
            'Koleksi referensi ditandai dengan label khusus dan hanya dapat dibaca di tempat. Jika membutuhkan salinan halaman tertentu, silakan ajukan kepada petugas sesuai ketentuan hak cipta.',
          ],
        },
      ]}
      info={{
        title: 'Informasi layanan',
        items: [
          { label: 'Lokasi', value: 'Meja layanan referensi' },
          { label: 'Hari layanan', value: 'Senin – Minggu' },
          { label: 'Jam layanan', value: '08.00 – 19.00 WITA' },
          { label: 'Biaya', value: 'Gratis' },
        ],
        note: 'Untuk penelitian dengan topik khusus, disarankan membuat janji dengan petugas referensi.',
      }}
      cta={{
        title: 'Butuh referensi tertentu?',
        text: 'Cari koleksi mandiri melalui OPAC atau hubungi petugas referensi untuk pendampingan.',
        href: '/opac',
        label: 'Telusuri koleksi',
      }}
    />
  );
}
