import Link from 'next/link';
import React from 'react';
import { newsData } from '@/data/beritaData';
import { katalogBuku } from '@/data/katalogData';

const LAYANAN = [
  {
    href: '/keanggotaan-mandiri',
    title: 'Keanggotaan mandiri',
    desc: 'Daftar anggota baru secara online, lengkap dengan kartu anggota digital.',
  },
  {
    href: '/layanan/peminjaman-pengembalian',
    title: 'Peminjaman & pengembalian',
    desc: 'Ketentuan pinjam, perpanjangan, dan pengembalian koleksi perpustakaan.',
  },
  {
    href: '/layanan/referensi',
    title: 'Layanan referensi',
    desc: 'Bantuan penelusuran referensi untuk penelitian, tugas, dan studi.',
  },
  {
    href: '/layanan/digital',
    title: 'Layanan digital & e-buku',
    desc: 'Akses koleksi digital, repositori, dan sumber belajar elektronik.',
  },
  {
    href: '/buku-tamu',
    title: 'Buku tamu digital',
    desc: 'Catat kunjungan perorangan maupun rombongan secara mandiri.',
  },
  {
    href: '/jam-operasional',
    title: 'Jam operasional & tata tertib',
    desc: 'Jadwal layanan serta aturan yang berlaku bagi seluruh pengunjung.',
  },
];

const STATS = [
  { icon: 'fa-solid fa-book-open', value: String(katalogBuku.length), label: 'Koleksi katalog' },
  { icon: 'fa-solid fa-users', value: '710', label: 'Anggota terdaftar' },
  { icon: 'fa-solid fa-building-columns', value: '6', label: 'Layanan publik' },
  { icon: 'fa-regular fa-clock', value: '08.00–19.00', label: 'Jam layanan' },
];

export default function Home() {
  const featured = newsData[0];
  const others = newsData.slice(1, 5);
  const koleksi = katalogBuku.slice(0, 4);

  return (
    <>
      <section className="home-hero">
        <div className="home-hero-inner">
          <div>
            <p className="home-hero-overline">
              Dinas Perpustakaan dan Arsip Kabupaten Penajam Paser Utara
            </p>
            <h1 className="home-hero-title">Literasi untuk semua.</h1>
            <p className="home-hero-lead">
              Temukan buku, referensi, dan sumber belajar di Perpustakaan Mitra. Telusuri katalog,
              daftar menjadi anggota, dan catat kunjungan Anda dalam satu portal.
            </p>
            <form className="catalog-search" action="/opac" method="get" role="search">
              <div className="catalog-search-field">
                <i className="fa-solid fa-magnifying-glass" aria-hidden="true" />
                <input
                  type="search"
                  name="q"
                  placeholder="Cari judul, pengarang, subjek, atau ISBN..."
                  aria-label="Cari koleksi perpustakaan"
                />
              </div>
              <button type="submit" className="btn btn-navy">
                Cari
              </button>
            </form>
            <p className="home-hero-note">
              Ingin menjadi anggota? <Link href="/keanggotaan-mandiri">Daftar online sekarang</Link>{' '}
              atau baca <Link href="/jam-operasional">jam operasional &amp; tata tertib</Link>.
            </p>
          </div>

          <aside className="home-hero-aside" aria-label="Informasi singkat perpustakaan">
            <span className="home-hero-aside-label">Hari ini</span>
            <h2>Perpustakaan buka</h2>
            <ul>
              <li>
                <i className="fa-regular fa-clock" aria-hidden="true" /> Senin – Jumat, 08.00 – 19.00 WITA
              </li>
              <li>
                <i className="fa-regular fa-clock" aria-hidden="true" /> Sabtu – Minggu, 09.00 – 15.30 WITA
              </li>
              <li>
                <i className="fa-solid fa-location-dot" aria-hidden="true" /> Jl. Korpri KM. 9, Nipah-Nipah, Penajam
              </li>
            </ul>
            <div className="home-hero-aside-actions">
              <Link href="/buku-tamu" className="btn btn-navy">
                Isi buku tamu
              </Link>
              <Link href="/kontak" className="btn btn-outline-ink">
                Hubungi kami
              </Link>
            </div>
          </aside>
        </div>

        <div className="home-stats">
          {STATS.map((stat) => (
            <div className="home-stat" key={stat.label}>
              <i className={stat.icon} aria-hidden="true" />
              <div>
                <strong>{stat.value}</strong>
                <span>{stat.label}</span>
              </div>
            </div>
          ))}
        </div>
      </section>

      <section className="home-section">
        <div className="home-section-head">
          <div>
            <h2>Layanan perpustakaan</h2>
            <p>Pilih layanan yang Anda butuhkan. Semua formulir dapat diakses secara mandiri.</p>
          </div>
          <Link href="/layanan" className="text-link">
            Semua layanan
          </Link>
        </div>
        <ul className="service-list">
          {LAYANAN.map((item, index) => (
            <li key={item.href}>
              <Link href={item.href}>
                <span className="service-number">{String(index + 1).padStart(2, '0')}</span>
                <span>
                  <span className="service-title">{item.title}</span>
                  <span className="service-desc">{item.desc}</span>
                </span>
              </Link>
            </li>
          ))}
        </ul>
      </section>

      <section className="home-section">
        <div className="home-collection-grid">
          <div>
            <h2>Koleksi terbaru</h2>
            <p>
              Sebagian koleksi yang baru ditambahkan ke katalog. Gunakan OPAC untuk menelusuri seluruh
              koleksi berdasarkan judul, pengarang, penerbit, subjek, tahun, atau ISBN.
            </p>
            <Link href="/opac" className="btn btn-navy mt-3">
              Buka katalog OPAC <i className="fa-solid fa-arrow-right ms-2" aria-hidden="true" />
            </Link>
          </div>
          <div className="home-koleksi-grid">
            {koleksi.map((buku) => (
              <Link href={`/opac?q=${encodeURIComponent(buku.judul)}`} className="home-koleksi-card" key={buku.id}>
                <span className="home-koleksi-cover" aria-hidden="true">
                  <i className="fa-solid fa-book-open" />
                </span>
                <span className="home-koleksi-body">
                  <strong>{buku.judul}</strong>
                  <span>{buku.pengarang}</span>
                  <span className="home-koleksi-meta">
                    {buku.tahun} · {buku.ketersediaan}
                  </span>
                </span>
              </Link>
            ))}
          </div>
        </div>
      </section>

      <section className="home-section">
        <div className="home-section-head">
          <div>
            <h2>Berita &amp; pengumuman</h2>
            <p>Kegiatan, sosialisasi, dan informasi terbaru dari perpustakaan.</p>
          </div>
          <Link href="/berita" className="text-link">
            Semua berita
          </Link>
        </div>

        <div className="news-layout">
          <Link href={`/berita/${featured.slug}`} className="news-feature">
            <div className="news-feature-media">
              <img src={featured.image} alt={featured.title} loading="lazy" />
            </div>
            <p className="news-meta">{featured.date}</p>
            <h3>{featured.title}</h3>
            <p className="home-news-desc">{featured.desc}</p>
          </Link>

          <div className="news-list">
            {others.map((item) => (
              <Link href={`/berita/${item.slug}`} className="news-row" key={item.id}>
                <div className="news-row-media">
                  <img src={item.thumbnail} alt={item.title} loading="lazy" />
                </div>
                <div>
                  <p className="news-meta">{item.date}</p>
                  <h3>{item.title}</h3>
                </div>
              </Link>
            ))}
          </div>
        </div>
      </section>

      <section className="home-visit">
        <div className="home-visit-inner">
          <div>
            <h2>Sudah berkunjung hari ini?</h2>
            <p>
              Catat kunjungan Anda melalui buku tamu digital. Tersedia untuk anggota, non-anggota, dan
              rombongan instansi.
            </p>
          </div>
          <Link href="/buku-tamu" className="text-link text-link-light">
            Isi buku tamu <i className="fa-solid fa-arrow-right ms-1" aria-hidden="true" />
          </Link>
        </div>
      </section>
    </>
  );
}
