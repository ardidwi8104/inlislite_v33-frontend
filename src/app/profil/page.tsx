import Link from 'next/link';
import React from 'react';
import PageHeader from '@/components/PageHeader';

const TUGAS = [
  'Menyelenggarakan layanan perpustakaan umum dan layanan informasi bagi masyarakat.',
  'Mengembangkan koleksi perpustakaan yang relevan, beragam, dan mutakhir.',
  'Membina minat baca serta menyelenggarakan kegiatan literasi masyarakat.',
  'Membina dan mengembangkan perpustakaan sekolah, desa, dan perpustakaan khusus di wilayah kabupaten.',
  'Melestarikan karya cetak dan karya rekam serta naskah budaya lokal.',
];

const SARANA = [
  { icon: 'fa-solid fa-snowflake', label: 'Ruang baca ber-pendingin udara' },
  { icon: 'fa-solid fa-wifi', label: 'Wi-Fi gratis untuk pemustaka' },
  { icon: 'fa-solid fa-desktop', label: 'Komputer penelusuran katalog' },
  { icon: 'fa-solid fa-people-group', label: 'Ruang diskusi dan kegiatan literasi' },
  { icon: 'fa-solid fa-child-reaching', label: 'Ruang layanan anak & pemuda' },
  { icon: 'fa-solid fa-wheelchair', label: 'Akses dan fasilitas ramah disabilitas' },
];

export default function ProfilPage() {
  return (
    <>
      <PageHeader
        eyebrow="Profil"
        title="Profil Dinas Perpustakaan dan Arsip"
        description="Sejarah, visi misi, tata kelola, dan sarana layanan Dinas Perpustakaan dan Arsip Kabupaten Penajam Paser Utara."
        crumbs={[{ label: 'Profil' }]}
      />

      <div className="page-body">
        <div className="row g-4">
          <div className="col-lg-7" id="sejarah">
            <section className="page-card h-100">
              <h2 className="page-card-title">
                <i className="fa-solid fa-book-open" aria-hidden="true" /> Sejarah Dinas Perpustakaan
              </h2>
              <p>
                Dinas Perpustakaan dan Arsip Kabupaten Penajam Paser Utara berdiri sebagai wujud
                komitmen pemerintah daerah dalam menyediakan layanan informasi dan literasi bagi
                masyarakat. Sejak didirikan, dinas ini terus berkembang menjadi pilar penting dalam
                pengembangan kualitas sumber daya manusia melalui akses buku dan informasi yang
                berkualitas.
              </p>
              <p className="mb-0">
                Seiring berjalannya waktu, layanan diperluas dari ruang baca konvensional menjadi
                layanan perpustakaan berbasis teknologi informasi melalui penerapan sistem otomasi
                INLISLite. Kini masyarakat dapat mencari koleksi, mendaftar anggota, mencatat
                kunjungan, dan mengakses layanan digital secara mandiri.
              </p>
            </section>
          </div>

          <div className="col-lg-5" id="visi-misi">
            <section className="page-card h-100">
              <h2 className="page-card-title">
                <i className="fa-solid fa-bullseye" aria-hidden="true" /> Visi &amp; Misi
              </h2>
              <h3 className="page-subtitle">Visi</h3>
              <p>
                Terwujudnya masyarakat yang cerdas, berkarakter, dan berwawasan melalui akses
                literasi yang merata dan berkelanjutan.
              </p>
              <h3 className="page-subtitle">Misi</h3>
              <ul className="page-list mb-0">
                <li>Meningkatkan minat baca dan literasi masyarakat.</li>
                <li>Menyediakan koleksi buku yang beragam dan aktual.</li>
                <li>Meningkatkan akses informasi melalui layanan perpustakaan digital.</li>
                <li>Mengembangkan kompetensi pengelola perpustakaan di daerah.</li>
              </ul>
            </section>
          </div>
        </div>

        <section className="page-card mt-4" id="tupoksi">
          <h2 className="page-card-title">
            <i className="fa-solid fa-list-check" aria-hidden="true" /> Tugas Pokok dan Fungsi
          </h2>
          <div className="row g-3">
            {TUGAS.map((tugas, index) => (
              <div className="col-md-6" key={tugas}>
                <div className="page-list-item">
                  <span className="page-list-number">{String(index + 1).padStart(2, '0')}</span>
                  <span>{tugas}</span>
                </div>
              </div>
            ))}
          </div>
        </section>

        <div className="row g-4 mt-0" id="struktur">
          <div className="col-lg-7">
            <section className="page-card h-100">
              <h2 className="page-card-title">
                <i className="fa-solid fa-sitemap" aria-hidden="true" /> Struktur Organisasi
              </h2>
              <p>
                Dinas Perpustakaan dan Arsip dipimpin oleh Kepala Dinas, dibantu Sekretaris, kelompok
                jabatan fungsional pustakawan dan arsiparis, serta bidang yang menjalankan fungsi
                layanan, pembinaan, dan pengembangan perpustakaan.
              </p>
              <div className="struktur-list">
                <div>
                  <strong>Kepala Dinas</strong>
                  <span>Pimpinan dan penanggung jawab kebijakan layanan</span>
                </div>
                <div>
                  <strong>Sekretariat</strong>
                  <span>Administrasi, perencanaan, dan keuangan</span>
                </div>
                <div>
                  <strong>Bidang Layanan &amp; Pembinaan</strong>
                  <span>Layanan pemustaka, pembinaan perpustakaan, dan literasi</span>
                </div>
                <div>
                  <strong>Pustakawan &amp; Arsiparis</strong>
                  <span>Pengelolaan koleksi, katalog, dan arsip</span>
                </div>
              </div>
            </section>
          </div>

          <div className="col-lg-5" id="sarana">
            <section className="page-card h-100">
              <h2 className="page-card-title">
                <i className="fa-solid fa-building" aria-hidden="true" /> Sarana dan Prasarana
              </h2>
              <ul className="page-list-icon mb-0">
                {SARANA.map((item) => (
                  <li key={item.label}>
                    <i className={item.icon} aria-hidden="true" />
                    {item.label}
                  </li>
                ))}
              </ul>
            </section>
          </div>
        </div>

        <div className="page-cta mt-4">
          <div>
            <h2>Ingin memanfaatkan layanan perpustakaan?</h2>
            <p>Daftar menjadi anggota secara online atau telusuri koleksi melalui katalog OPAC.</p>
          </div>
          <div className="page-cta-actions">
            <Link href="/keanggotaan-mandiri" className="btn btn-light">
              Daftar anggota
            </Link>
            <Link href="/opac" className="btn btn-outline-light">
              Buka OPAC
            </Link>
          </div>
        </div>
      </div>
    </>
  );
}
