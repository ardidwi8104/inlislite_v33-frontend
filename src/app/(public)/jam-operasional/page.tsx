import Link from 'next/link';
import React from 'react';
import PageHeader from '@/components/PageHeader';

const JADWAL = [
  { hari: 'Senin', jam: '08.00 – 19.00', buka: true },
  { hari: 'Selasa', jam: '08.00 – 19.00', buka: true },
  { hari: 'Rabu', jam: '08.00 – 19.00', buka: true },
  { hari: 'Kamis', jam: '08.00 – 19.00', buka: true },
  { hari: 'Jumat', jam: '08.00 – 19.00', buka: true },
  { hari: 'Sabtu', jam: '09.00 – 15.30', buka: true },
  { hari: 'Minggu', jam: '09.00 – 15.30', buka: true },
];

const TATA_TERTIB = [
  'Pengunjung wajib mengisi buku tamu digital sebelum memasuki ruang baca.',
  'Titipkan tas dan barang bawaan besar di loker yang disediakan.',
  'Jaga kebersihan, ketenangan, dan kenyamanan bersama di ruang baca.',
  'Dilarang membawa makanan dan minuman ke area koleksi.',
  'Koleksi yang telah dibaca dikembalikan ke rak atau keranjang pengembalian.',
  'Dilarang merokok, membawa senjata, dan melakukan aktivitas yang mengganggu layanan.',
  'Anak usia di bawah 10 tahun wajib didampingi orang tua atau pendamping.',
  'Patuhi arahan petugas dan ketentuan layanan yang berlaku.',
];

export default function JamOperasionalPage() {
  return (
    <>
      <PageHeader
        eyebrow="Layanan"
        title="Jam Operasional & Tata Tertib"
        description="Jadwal layanan perpustakaan dan tata tertib yang berlaku bagi seluruh pengunjung."
        crumbs={[{ label: 'Layanan', href: '/layanan' }, { label: 'Jam Operasional & Tata Tertib' }]}
      />

      <div className="page-body">
        <div className="row g-4">
          <div className="col-lg-7">
            <section className="page-card">
              <h2 className="page-card-title">
                <i className="fa-regular fa-clock" aria-hidden="true" /> Jadwal layanan
              </h2>
              <p>
                Layanan perpustakaan dibuka setiap hari. Jadwal di bawah ini berlaku untuk layanan
                umum, ruang baca, sirkulasi, dan layanan referensi.
              </p>
              <div className="jam-table">
                {JADWAL.map((item) => (
                  <div className="jam-row" key={item.hari}>
                    <span>{item.hari}</span>
                    <strong>{item.jam} WITA</strong>
                    <span className={`jam-badge${item.buka ? ' is-open' : ''}`}>
                      {item.buka ? 'Buka' : 'Tutup'}
                    </span>
                  </div>
                ))}
              </div>
              <p className="page-note mb-0">
                <i className="fa-solid fa-circle-info" aria-hidden="true" /> Perpustakaan tutup pada
                hari Libur Nasional dan Cuti Bersama.
              </p>
            </section>
          </div>

          <div className="col-lg-5">
            <section className="page-card h-100">
              <h2 className="page-card-title">
                <i className="fa-solid fa-shield-heart" aria-hidden="true" /> Tata tertib pengunjung
              </h2>
              <ul className="page-list">
                {TATA_TERTIB.map((item) => (
                  <li key={item}>{item}</li>
                ))}
              </ul>
            </section>
          </div>
        </div>

        <div className="page-cta mt-4">
          <div>
            <h2>Rencanakan kunjungan Anda</h2>
            <p>Isi buku tamu digital saat tiba, atau hubungi petugas untuk informasi lebih lanjut.</p>
          </div>
          <div className="page-cta-actions">
            <Link href="/buku-tamu" className="btn btn-light">
              Isi buku tamu
            </Link>
            <Link href="/kontak" className="btn btn-outline-light">
              Hubungi kami
            </Link>
          </div>
        </div>
      </div>
    </>
  );
}
