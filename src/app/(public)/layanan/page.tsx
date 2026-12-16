import Link from 'next/link';
import React from 'react';
import PageHeader from '@/components/PageHeader';

const SERVICES = [
  {
    href: '/keanggotaan-mandiri',
    icon: 'fa-solid fa-user-plus',
    title: 'Layanan keanggotaan',
    desc: 'Pendaftaran anggota baru secara mandiri, verifikasi data, dan penerbitan kartu anggota.',
    action: 'Daftar anggota',
  },
  {
    href: '/layanan/peminjaman-pengembalian',
    icon: 'fa-solid fa-book-open-reader',
    title: 'Peminjaman & pengembalian',
    desc: 'Ketentuan peminjaman, perpanjangan, dan pengembalian koleksi bagi anggota.',
    action: 'Lihat ketentuan',
  },
  {
    href: '/layanan/referensi',
    icon: 'fa-solid fa-file-lines',
    title: 'Layanan referensi',
    desc: 'Bantuan pencarian informasi dan referensi untuk penelitian maupun studi.',
    action: 'Buka layanan',
  },
  {
    href: '/layanan/penelusuran',
    icon: 'fa-solid fa-magnifying-glass-chart',
    title: 'Penelusuran informasi',
    desc: 'Pendampingan menelusuri sumber informasi cetak dan elektronik secara terarah.',
    action: 'Buka layanan',
  },
  {
    href: '/layanan/anak-pemuda',
    icon: 'fa-solid fa-child-reaching',
    title: 'Layanan anak & pemuda',
    desc: 'Koleksi, ruang baca, dan kegiatan literasi khusus untuk anak-anak dan remaja.',
    action: 'Buka layanan',
  },
  {
    href: '/layanan/digital',
    icon: 'fa-solid fa-tablet-screen-button',
    title: 'Layanan digital & e-buku',
    desc: 'Akses koleksi buku digital, repositori, dan sumber belajar elektronik.',
    action: 'Buka layanan',
  },
  {
    href: '/buku-tamu',
    icon: 'fa-solid fa-clipboard-user',
    title: 'Buku tamu digital',
    desc: 'Pencatatan kunjungan perorangan maupun rombongan melalui formulir mandiri.',
    action: 'Isi buku tamu',
  },
  {
    href: '/jam-operasional',
    icon: 'fa-regular fa-clock',
    title: 'Jam operasional & tata tertib',
    desc: 'Jadwal layanan perpustakaan dan tata tertib yang berlaku bagi pengunjung.',
    action: 'Lihat jadwal',
  },
];

export default function LayananPage() {
  return (
    <>
      <PageHeader
        eyebrow="Layanan"
        title="Layanan perpustakaan"
        description="Berbagai layanan yang kami sediakan untuk masyarakat. Pilih layanan untuk melihat ketentuan dan alur pengajuannya."
        crumbs={[{ label: 'Layanan' }]}
      />

      <div className="page-body">
        <div className="row g-4">
          {SERVICES.map((service, index) => (
            <div className="col-md-6 col-xl-4" key={service.href}>
              <Link href={service.href} className="page-service-card">
                <div className="page-service-top">
                  <span className="page-service-number">{String(index + 1).padStart(2, '0')}</span>
                  <i className={service.icon} aria-hidden="true" />
                </div>
                <h2>{service.title}</h2>
                <p>{service.desc}</p>
                <span className="page-service-action">
                  {service.action} <i className="fa-solid fa-arrow-right" aria-hidden="true" />
                </span>
              </Link>
            </div>
          ))}
        </div>

        <div className="page-cta mt-4">
          <div>
            <h2>Belum menemukan layanan yang Anda cari?</h2>
            <p>Hubungi petugas melalui halaman kontak atau datang langsung ke perpustakaan.</p>
          </div>
          <div className="page-cta-actions">
            <Link href="/kontak" className="btn btn-light">
              Hubungi petugas
            </Link>
          </div>
        </div>
      </div>
    </>
  );
}
