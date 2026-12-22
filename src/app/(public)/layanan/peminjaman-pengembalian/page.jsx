import React from 'react';
import ServicePage from '@/components/ServicePage';

export default function PeminjamanPage() {
  return (
    <ServicePage
      eyebrow="Layanan"
      title="Peminjaman & Pengembalian"
      description="Ketentuan peminjaman, perpanjangan, dan pengembalian koleksi bagi anggota perpustakaan."
      crumbs={[{ label: 'Layanan', href: '/layanan' }, { label: 'Peminjaman & Pengembalian' }]}
      sections={[
        {
          title: 'Ketentuan peminjaman',
          icon: 'fa-solid fa-book-open-reader',
          paragraphs: [
            'Peminjaman koleksi hanya dapat dilakukan oleh anggota yang statusnya aktif dan tidak memiliki tunggakan. Bawa kartu anggota atau tunjukkan nomor anggota saat melakukan peminjaman di meja layanan sirkulasi.',
          ],
          list: [
            'Maksimal 3 eksemplar buku untuk setiap anggota.',
            'Masa pinjam 7 hari kalender dan dapat diperpanjang 1 kali.',
            'Koleksi referensi, skripsi, dan terbitan berkala hanya dapat dibaca di tempat.',
            'Buku yang dipinjam wajib dikembalikan dalam kondisi baik.',
          ],
        },
        {
          title: 'Alur peminjaman',
          icon: 'fa-solid fa-list-check',
          steps: [
            'Telusuri koleksi melalui katalog OPAC dan catat nomor panggil buku.',
            'Sampaikan nomor panggil dan kartu anggota kepada petugas layanan sirkulasi.',
            'Petugas memverifikasi status anggota dan mencatat transaksi peminjaman.',
            'Simpan bukti peminjaman dan perhatikan tanggal jatuh tempo.',
          ],
        },
        {
          title: 'Perpanjangan & pengembalian',
          icon: 'fa-solid fa-rotate-left',
          paragraphs: [
            'Perpanjangan dapat dilakukan satu kali sebelum tanggal jatuh tempo, selama buku tidak sedang dipesan anggota lain. Pengembalian dilakukan di meja sirkulasi dengan membawa buku dan kartu anggota.',
            'Keterlambatan pengembalian dikenakan denda sesuai ketentuan yang berlaku. Anggota yang memiliki tunggakan tidak dapat meminjam koleksi baru.',
          ],
        },
      ]}
      info={{
        title: 'Informasi singkat',
        items: [
          { label: 'Masa pinjam', value: '7 hari kalender' },
          { label: 'Jumlah pinjam', value: 'Maksimal 3 buku' },
          { label: 'Perpanjangan', value: '1 kali' },
          { label: 'Denda keterlambatan', value: 'Rp1.000 / hari / buku' },
          { label: 'Jam layanan', value: '08.00 – 19.00 WITA' },
        ],
        note: 'Ketentuan dapat berubah sesuai kebijakan Dinas Perpustakaan dan Arsip Kabupaten PPU.',
      }}
      cta={{
        title: 'Siap meminjam koleksi?',
        text: 'Telusuri katalog terlebih dahulu untuk menemukan buku yang ingin dipinjam.',
        href: '/opac',
        label: 'Buka katalog OPAC',
      }}
    />
  );
}
