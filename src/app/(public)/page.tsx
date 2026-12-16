'use client';

import Link from 'next/link';
import { useRouter } from 'next/navigation';
import React, { useEffect, useState } from 'react';
import { newsData } from '@/data/beritaData';
import { katalogBuku } from '@/data/katalogData';

const BLUE = '#0D3B8E';
const BLUE_HOVER = '#092966';

const SLIDES = [
  { src: '/banner/20260527_1779891359_4b7007248d38c0dac1c4.webp', title: 'Selamat datang di INLISLite 3.3' },
  { src: '/banner/20260527_1779891390_317be78295d8b6700d3d.webp', title: 'Jelajahi Koleksi Perpustakaan' },
  { src: '/foto/IMG-20250425-WA0019.jpg', title: 'Layanan Perpustakaan Digital' },
  { src: '/foto/WhatsApp-Image-2022-04-18-at-04.59.57-780x470.jpeg', title: 'Perpustakaan Mitra untuk Semua' },
];

const STATS = [
  { icon: 'fa-solid fa-book', value: String(katalogBuku.length || 0), label: 'KOLEKSI BUKU' },
  { icon: 'fa-solid fa-users', value: '710', label: 'ANGGOTA AKTIF' },
  { icon: 'fa-solid fa-arrow-right-arrow-left', value: '62', label: 'BUKU DIPINJAM' },
  { icon: 'fa-solid fa-person-walking', value: '24', label: 'PENGUNJUNG HARI INI' },
];

const LAYANAN = [
  { icon: 'fa-solid fa-hand-holding-hand', title: 'Peminjaman & Pengembalian', desc: 'Layanan peminjaman, perpanjangan, dan pengembalian koleksi dengan alur yang jelas.' },
  { icon: 'fa-solid fa-id-card', title: 'Pendaftaran Anggota', desc: 'Daftar anggota baru secara online dan dapatkan akses penuh ke layanan perpustakaan.' },
  { icon: 'fa-solid fa-book-open-reader', title: 'Baca di Tempat / Ruang Baca', desc: 'Ruang baca nyaman untuk membaca koleksi langsung di perpustakaan.' },
  { icon: 'fa-solid fa-magnifying-glass', title: 'Layanan Referensi & Digital', desc: 'Bantuan penelusuran referensi serta akses koleksi digital dan e-buku.' },
];

function BlueButton({ href, children }: { href: string; children: React.ReactNode }) {
  return (
    <Link
      href={href}
      className="btn d-inline-flex align-items-center justify-content-center gap-2 text-white rounded-pill px-4 py-2 fw-semibold"
      style={{ backgroundColor: BLUE, borderColor: BLUE, minHeight: 48 }}
      onMouseEnter={(e) => (e.currentTarget.style.backgroundColor = BLUE_HOVER)}
      onMouseLeave={(e) => (e.currentTarget.style.backgroundColor = BLUE)}
    >
      {children}
    </Link>
  );
}

export default function Home() {
  const router = useRouter();
  const [active, setActive] = useState(0);
  const [query, setQuery] = useState('');
  const featured = newsData[0];
  const others = newsData.slice(1, 4);
  const koleksi = katalogBuku.slice(0, 5);

  useEffect(() => {
    const t = setInterval(() => setActive((i) => (i + 1) % SLIDES.length), 4500);
    return () => clearInterval(t);
  }, []);

  const go = (dir: number) => setActive((i) => (i + dir + SLIDES.length) % SLIDES.length);

  const onSearch = (e: React.FormEvent) => {
    e.preventDefault();
    const q = query.trim();
    router.push(q ? `/opac?q=${encodeURIComponent(q)}` : '/opac');
  };

  return (
    <main className="w-100" style={{ fontFamily: 'var(--font-sans)' }}>
      {/* 1. Hero Slider */}
      <section className="position-relative w-100" style={{ overflow: 'visible' }}>
        <div className="position-relative w-100 overflow-hidden" style={{ minHeight: 420, height: 'clamp(420px, 62vw, 640px)', backgroundColor: '#0f1f3d' }}>
          {SLIDES.map((sl, i) => (
            <div
              key={sl.src}
              className="position-absolute top-0 start-0 w-100 h-100"
              style={{ opacity: i === active ? 1 : 0, transition: 'opacity .7s ease', zIndex: i === active ? 1 : 0 }}
              aria-hidden={i !== active}
            >
              <img src={sl.src} alt={sl.title} className="w-100 h-100" style={{ objectFit: 'cover', display: 'block' }} />
              <div className="position-absolute top-0 start-0 w-100 h-100" style={{ background: 'linear-gradient(180deg, rgba(10,20,45,.45) 0%, rgba(10,20,45,.55) 55%, rgba(10,20,45,.35) 100%)' }} />
              <div className="position-absolute top-0 start-0 w-100 h-100 d-flex align-items-center justify-content-center text-center px-3 px-md-5">
                <div style={{ maxWidth: 980, marginBottom: 40 }}>
                  <p className="text-white mb-3 fw-semibold" style={{ letterSpacing: '.04em', opacity: .95 }}>INLISLite 3.3 — Perpustakaan Mitra</p>
                  <h1 className="text-white fw-bold mb-0" style={{ fontSize: 'clamp(1.8rem, 4.5vw, 3.4rem)', lineHeight: 1.15, textShadow: '0 2px 10px rgba(0,0,0,.35)' }}>
                    {sl.title}
                  </h1>
                </div>
              </div>
            </div>
          ))}

          <button type="button" aria-label="Slide sebelumnya" onClick={() => go(-1)}
            className="position-absolute top-50 start-0 translate-middle-y ms-2 ms-md-4 border-0 d-inline-flex align-items-center justify-content-center rounded-circle"
            style={{ width: 48, height: 48, zIndex: 5, backgroundColor: 'rgba(255,255,255,.22)', color: '#fff', backdropFilter: 'blur(2px)' }}>
            <i className="fa-solid fa-chevron-left" aria-hidden="true"></i>
          </button>
          <button type="button" aria-label="Slide berikutnya" onClick={() => go(1)}
            className="position-absolute top-50 end-0 translate-middle-y me-2 me-md-4 border-0 d-inline-flex align-items-center justify-content-center rounded-circle"
            style={{ width: 48, height: 48, zIndex: 5, backgroundColor: 'rgba(255,255,255,.22)', color: '#fff', backdropFilter: 'blur(2px)' }}>
            <i className="fa-solid fa-chevron-right" aria-hidden="true"></i>
          </button>

          <div className="position-absolute start-50 translate-middle-x d-flex gap-2" style={{ bottom: 72, zIndex: 5 }}>
            {SLIDES.map((_, i) => (
              <button key={i} type="button" aria-label={`Slide ${i + 1}`} onClick={() => setActive(i)}
                className="border-0 p-0 rounded-pill"
                style={{ width: i === active ? 28 : 10, height: 10, backgroundColor: i === active ? '#fff' : 'rgba(255,255,255,.55)', transition: 'all .25s ease' }} />
            ))}
          </div>
        </div>

        {/* Floating search bar */}
        <div className="container-fluid px-3 px-md-4 px-lg-5" style={{ marginTop: -34, position: 'relative', zIndex: 10 }}>
          <div className="mx-auto" style={{ maxWidth: 1120 }}>
            <form onSubmit={onSearch} className="bg-white rounded-pill shadow border border-light p-2 p-md-2 d-flex flex-column flex-md-row align-items-stretch align-items-md-center gap-2">
              <div className="d-flex align-items-center flex-grow-1 px-3" style={{ minWidth: 0 }}>
                <i className="fa-solid fa-magnifying-glass text-muted me-3" aria-hidden="true"></i>
                <input
                  type="text"
                  className="form-control border-0 shadow-none bg-transparent p-0"
                  style={{ minWidth: 0, fontSize: '1rem' }}
                  placeholder="Cari judul buku, penulis, pengarang, atau subjek..."
                  aria-label="Cari koleksi"
                  value={query}
                  onChange={(e) => setQuery(e.target.value)}
                />
              </div>
              <button type="submit" className="btn text-white rounded-pill px-4 py-2 fw-semibold flex-shrink-0" style={{ backgroundColor: BLUE, borderColor: BLUE, minHeight: 48 }}>
                Cari Buku
              </button>
            </form>
          </div>
        </div>
      </section>

      {/* 2. Statistik */}
      <section className="w-100" style={{ backgroundColor: '#f8fafc', paddingTop: 56, paddingBottom: 48 }}>
        <div className="container-fluid px-3 px-md-4 px-lg-5">
          <div className="row g-4">
            {STATS.map((s) => (
              <div key={s.label} className="col-12 col-sm-6 col-lg-3">
                <div className="bg-white rounded-4 shadow-sm border h-100 text-center p-4">
                  <div className="mx-auto mb-3 d-inline-flex align-items-center justify-content-center rounded-circle" style={{ width: 64, height: 64, backgroundColor: '#EEF4FF', color: BLUE, fontSize: '1.6rem' }}>
                    <i className={s.icon} aria-hidden="true"></i>
                  </div>
                  <div className="fw-bold" style={{ fontSize: '2rem', color: BLUE, lineHeight: 1.1 }}>{s.value}</div>
                  <div className="mt-2 fw-semibold text-muted" style={{ letterSpacing: '.03em' }}>{s.label}</div>
                </div>
              </div>
            ))}
          </div>
          <div className="text-center mt-4">
            <BlueButton href="/statistik">
              Lihat Semua Statistik <i className="fa-solid fa-arrow-right" aria-hidden="true"></i>
            </BlueButton>
          </div>
        </div>
      </section>

      {/* 3. Layanan */}
      <section className="w-100 bg-white" style={{ paddingTop: 56, paddingBottom: 56 }}>
        <div className="container-fluid px-3 px-md-4 px-lg-5">
          <div className="mb-4" style={{ maxWidth: 760 }}>
            <p className="fw-semibold mb-2" style={{ color: '#0e7490', letterSpacing: '.02em' }}>Layanan</p>
            <h2 className="fw-bold mb-2" style={{ color: BLUE, fontSize: 'clamp(1.8rem, 3vw, 2.5rem)', lineHeight: 1.15 }}>Layanan Perpustakaan</h2>
            <p className="text-muted mb-0" style={{ fontSize: '1.05rem' }}>Berbagai layanan perpustakaan untuk mendukung kebutuhan baca, belajar, dan penelusuran informasi Anda.</p>
          </div>
          <div className="row g-4">
            {LAYANAN.map((item) => (
              <div key={item.title} className="col-12 col-sm-6 col-lg-3">
                <div className="bg-white border rounded-4 h-100 p-4 shadow-sm" style={{ borderColor: '#e2e8f0' }}>
                  <div className="d-inline-flex align-items-center justify-content-center rounded-circle mb-3" style={{ width: 56, height: 56, backgroundColor: '#EEF4FF', color: BLUE, fontSize: '1.35rem' }}>
                    <i className={item.icon} aria-hidden="true"></i>
                  </div>
                  <h3 className="fw-bold mb-2" style={{ color: '#1b2b4a', fontSize: '1.15rem', lineHeight: 1.35 }}>{item.title}</h3>
                  <p className="text-muted mb-0" style={{ lineHeight: 1.7 }}>{item.desc}</p>
                </div>
              </div>
            ))}
          </div>
          <div className="text-center mt-4">
            <BlueButton href="/layanan">
              Lihat Semua Layanan <i className="fa-solid fa-arrow-right" aria-hidden="true"></i>
            </BlueButton>
          </div>
        </div>
      </section>

      {/* 4. Koleksi Terbaru */}
      <section className="w-100" style={{ backgroundColor: '#f8fafc', paddingTop: 56, paddingBottom: 56 }}>
        <div className="container-fluid px-3 px-md-4 px-lg-5">
          <div className="mb-4" style={{ maxWidth: 760 }}>
            <p className="fw-semibold mb-2" style={{ color: '#0e7490', letterSpacing: '.02em' }}>Koleksi</p>
            <h2 className="fw-bold mb-2" style={{ color: BLUE, fontSize: 'clamp(1.8rem, 3vw, 2.5rem)', lineHeight: 1.15 }}>Koleksi Terbaru</h2>
            <p className="text-muted mb-0" style={{ fontSize: '1.05rem' }}>Buku-buku yang baru saja ditambahkan.</p>
          </div>

          {koleksi.length > 0 ? (
            <>
              <div className="row g-4">
                {koleksi.map((buku) => (
                  <div key={buku.id} className="col-6 col-md-4 col-lg">
                    <Link href={`/opac?q=${encodeURIComponent(buku.judul)}`} className="text-decoration-none d-block h-100">
                      <div className="bg-white border rounded-4 shadow-sm h-100 overflow-hidden" style={{ borderColor: '#e2e8f0' }}>
                        <div className="d-flex align-items-center justify-content-center" style={{ height: 210, backgroundColor: '#EEF4FF', color: BLUE }}>
                          <i className="fa-solid fa-book-open" style={{ fontSize: '2.5rem' }} aria-hidden="true"></i>
                        </div>
                        <div className="p-3">
                          <h3 className="fw-semibold mb-1" style={{ color: '#1b2b4a', fontSize: '1rem', lineHeight: 1.45, display: '-webkit-box', WebkitLineClamp: 2, WebkitBoxOrient: 'vertical', overflow: 'hidden' }}>{buku.judul}</h3>
                          <p className="text-muted mb-1" style={{ fontSize: '1rem' }}>{buku.pengarang}</p>
                          <p className="mb-0 fw-semibold" style={{ color: BLUE, fontSize: '1rem' }}>{buku.tahun}</p>
                        </div>
                      </div>
                    </Link>
                  </div>
                ))}
              </div>
              <div className="text-center mt-4">
                <BlueButton href="/opac">
                  Lihat Semua Koleksi <i className="fa-solid fa-arrow-right" aria-hidden="true"></i>
                </BlueButton>
              </div>
            </>
          ) : (
            <div className="bg-white border rounded-4 shadow-sm d-flex flex-column align-items-center justify-content-center text-center p-5" style={{ minHeight: 320, borderColor: '#e2e8f0' }}>
              <div className="d-inline-flex align-items-center justify-content-center rounded-circle mb-4" style={{ width: 96, height: 96, backgroundColor: '#EEF4FF', color: BLUE, fontSize: '2.2rem' }}>
                <i className="fa-solid fa-book-open" aria-hidden="true"></i>
              </div>
              <p className="fw-semibold mb-3" style={{ color: '#475569', fontSize: '1.1rem' }}>Koleksi buku masih belum tersedia</p>
              <BlueButton href="/opac">
                Lihat Semua Koleksi <i className="fa-solid fa-arrow-right" aria-hidden="true"></i>
              </BlueButton>
            </div>
          )}
        </div>
      </section>

      {/* 5. Berita */}
      <section className="w-100 bg-white" style={{ paddingTop: 56, paddingBottom: 64 }}>
        <div className="container-fluid px-3 px-md-4 px-lg-5">
          <div className="mb-4" style={{ maxWidth: 760 }}>
            <p className="fw-semibold mb-2" style={{ color: '#0e7490', letterSpacing: '.02em' }}>Informasi</p>
            <h2 className="fw-bold mb-2" style={{ color: BLUE, fontSize: 'clamp(1.8rem, 3vw, 2.5rem)', lineHeight: 1.15 }}>Berita &amp; Pengumuman</h2>
            <p className="text-muted mb-0" style={{ fontSize: '1.05rem' }}>Informasi terbaru seputar kegiatan dan layanan perpustakaan.</p>
          </div>

          <div className="row g-4 align-items-stretch">
            <div className="col-12 col-lg-7">
              <Link href={`/berita/${featured.slug}`} className="text-decoration-none d-block position-relative rounded-4 overflow-hidden shadow-sm h-100" style={{ minHeight: 420 }}>
                <img src={featured.image} alt={featured.title} className="position-absolute top-0 start-0 w-100 h-100" style={{ objectFit: 'cover' }} />
                <div className="position-absolute top-0 start-0 w-100 h-100" style={{ background: 'linear-gradient(180deg, rgba(13,59,142,.18) 0%, rgba(10,24,56,.78) 100%)' }} />
                <span className="position-absolute top-0 end-0 m-3 d-inline-flex align-items-center justify-content-center rounded-circle bg-white" style={{ width: 46, height: 46, color: BLUE, boxShadow: '0 4px 12px rgba(0,0,0,.15)' }} aria-hidden="true">
                  <i className="fa-solid fa-arrow-right"></i>
                </span>
                <div className="position-absolute bottom-0 start-0 end-0 p-4 p-md-5">
                  <div className="d-inline-flex align-items-center gap-2 text-white mb-3 fw-semibold">
                    <i className="fa-regular fa-calendar" aria-hidden="true"></i>
                    <span>{featured.date}</span>
                  </div>
                  <h3 className="text-white fw-bold mb-3" style={{ fontSize: 'clamp(1.35rem, 2.6vw, 2rem)', lineHeight: 1.3, maxWidth: 760 }}>{featured.title}</h3>
                  <p className="text-white mb-0" style={{ opacity: .92, maxWidth: 760, lineHeight: 1.7 }}>{featured.desc}</p>
                </div>
              </Link>
            </div>

            <div className="col-12 col-lg-5">
              <div className="d-flex flex-column gap-3 h-100">
                {others.map((n) => (
                  <Link key={n.slug} href={`/berita/${n.slug}`} className="text-decoration-none bg-white border rounded-4 p-3 d-flex gap-3 align-items-stretch shadow-sm" style={{ borderColor: '#e2e8f0', minHeight: 126 }}>
                    <img src={n.thumbnail} alt={n.title} className="rounded-3 flex-shrink-0" style={{ width: 120, minHeight: 96, height: '100%', objectFit: 'cover' }} />
                    <div className="d-flex flex-column justify-content-center min-w-0">
                      <div className="d-flex align-items-center gap-2 text-muted mb-2">
                        <i className="fa-regular fa-calendar" aria-hidden="true"></i>
                        <span>{n.date}</span>
                      </div>
                      <h3 className="fw-semibold mb-2" style={{ color: '#1b2b4a', fontSize: '1.05rem', lineHeight: 1.45, display: '-webkit-box', WebkitLineClamp: 2, WebkitBoxOrient: 'vertical', overflow: 'hidden' }}>{n.title}</h3>
                      <span className="fw-semibold mt-auto" style={{ color: BLUE }}>
                        Baca Selengkapnya <i className="fa-solid fa-arrow-right ms-1" aria-hidden="true"></i>
                      </span>
                    </div>
                  </Link>
                ))}
              </div>
            </div>
          </div>

          <div className="text-center mt-5">
            <BlueButton href="/berita">
              Lihat Semua Berita <i className="fa-solid fa-arrow-right" aria-hidden="true"></i>
            </BlueButton>
          </div>
        </div>
      </section>
    </main>
  );
}
