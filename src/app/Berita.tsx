import React from 'react';
import Link from 'next/link';
import Image from 'next/image';

interface NewsItem {
  id: number;
  slug: string;
  title: string;
  date: string;
  author: string;
  image: string;
  thumbnail: string;
  desc: string;
  kategori: string;
  lokasi: string;
  p1?: string;
  p2?: string;
  galeri?: string[];
}

const newsData: NewsItem[] = [
  {
    id: 1,
    slug: 'sosialisasi-inlislite-3-3',
    title: 'Sosialisasi INLISLite 3.3',
    date: '25 Mei 2026',
    author: 'admin',
    image: 'https://placehold.co/800x450/003366/ffffff?text=Sosialisasi+INLISLite+3.3',
    thumbnail: 'https://placehold.co/600x400/003366/ffffff?text=Sosialisasi+INLISLite+3.3',
    desc: 'Sosialisasi implementasi sistem otomasi perpustakaan INLISLite versi 3.3 bagi pengelola perpustakaan.',
    kategori: 'Berita',
    lokasi: 'Penajam',
  },
  {
    id: 2,
    slug: 'fgd-pengelolaan-perpustakaan-khusus-instansi-pemerintah',
    title: 'FGD Pengelolaan Perpustakaan Khusus Instansi Pemerintah',
    date: '24 Nov 2025',
    author: 'admin',
    image: 'https://placehold.co/800x450/e67e22/ffffff?text=FGD+Perpustakaan+Khusus',
    thumbnail: 'https://placehold.co/600x400/e67e22/ffffff?text=FGD+Perpustakaan+Khusus',
    desc: 'Fokus Group Discussion mengenai integrasi sistem dan tata kelola perpustakaan khusus instansi pemerintah.',
    kategori: 'Berita',
    lokasi: 'Penajam',
  },
  {
    id: 3,
    slug: 'fgd-pengelolaan-repositori-dan-knowledge-management',
    title: 'FGD Pengelolaan Repositori dan Knowledge Management (KM)',
    date: '24 Nov 2025',
    author: 'admin',
    image: 'https://placehold.co/800x450/3498db/ffffff?text=Repositori+%26+KM',
    thumbnail: 'https://placehold.co/600x400/3498db/ffffff?text=Repositori+%26+KM',
    desc: 'Penguatan knowledge management dan repositori digital lokal untuk mendukung berbagi pengetahuan.',
    kategori: 'Berita',
    lokasi: 'Penajam',
  },
];

export default function BeritaPage() {
  return (
    <div>
      <section className="px-3 px-md-4 px-xl-5 py-4">
        <h2 className="fw-semibold mb-4" style={{ fontSize: '1.5rem', color: '#1E3A8A' }}>Berita &amp; Pengumuman</h2>
        <div className="row g-4 align-items-start">
          {/* Featured News (Kolom Kiri) */}
          <div className="col-12 col-lg-7">
            {newsData[0] && (
              <a
                href={`#berita/${newsData[0].slug}`}
                className="text-decoration-none d-block position-relative rounded-3 overflow-hidden shadow-sm"
                style={{
                  minHeight: 320,
                  backgroundImage: `url(${newsData[0].image})`,
                  backgroundSize: 'cover',
                  backgroundPosition: 'center',
                  transition: 'transform .2s ease, box-shadow .2s ease',
                }}
              >
                <div className="position-absolute bottom-0 start-0 end-0 p-4" style={{ background: 'linear-gradient(transparent 0%, rgba(0,0,0,.75) 100%)' }}>
                  <span className="badge mb-2" style={{ backgroundColor: '#1E3A8A', color: '#ffffff', fontSize: '.7rem', padding: '4px 10px', borderRadius: '999px' }}>{newsData[0].date}</span>
                  <h3 className="fw-semibold mb-2" style={{ color: '#ffffff', fontSize: '1.25rem', lineHeight: 1.35, margin: 0 }}>{newsData[0].title}</h3>
                  <p className="mb-0" style={{ color: 'rgba(255,255,255,.85)', fontSize: '.9rem', lineHeight: 1.5, maxWidth: '88%', margin: 0 }}>{newsData[0].desc}</p>
                </div>
              </a>
            )}
          </div>

          {/* Recent News List (Kolom Kanan) */}
          <div className="col-12 col-lg-5">
            <div className="d-flex flex-column gap-3">
              {newsData.slice(1, 4).map((n) => (
                <a
                  key={n.slug}
                  href={`#berita/${n.slug}`}
                  className="text-decoration-none bg-white rounded-3 border p-3 d-flex gap-3 align-items-start shadow-sm"
                  style={{ borderColor: '#E5E7EB', cursor: 'pointer', transition: 'border-color .2s ease, box-shadow .2s ease' }}
                >
                  <img src={n.thumbnail} alt="" className="rounded-2 flex-shrink-0" style={{ width: 80, height: 60, objectFit: 'cover' }} />
                  <div className="flex-grow-1 d-flex flex-column">
                    <div className="text-muted d-flex align-items-center gap-1 mb-1" style={{ fontSize: '.72rem' }}>
                      <i className="fa-regular fa-calendar" style={{ color: '#9ca3af' }}></i> {n.date}
                    </div>
                    <div className="fw-semibold" style={{ fontSize: '.88rem', color: '#111827', lineHeight: 1.4, display: '-webkit-box', WebkitLineClamp: 2, WebkitBoxOrient: 'vertical', overflow: 'hidden', maxHeight: '3.2rem', margin: 0 }}>{n.title}</div>
                    <span className="mt-auto text-decoration-none" style={{ fontSize: '.8rem', color: '#1E3A8A', fontWeight: 500, marginTop: '.5rem' }}>
                      Baca Selengkapnya <i className="fa-solid fa-arrow-right" style={{ fontSize: '.6rem', marginLeft: '.2rem' }}></i>
                    </span>
                  </div>
                </a>
              ))}
            </div>
          </div>
        </div>
        <div className="text-center mt-5">
          <Link href="/">
            <button type="button" className="btn text-white rounded-pill px-5 py-2" style={{ backgroundColor: '#1E3A8A', borderColor: '#1E3A8A' }}>
              Lihat Semua Berita <i className="fa-solid fa-arrow-right ms-2" style={{ transition: "transform .2s" }}></i>
            </button>
          </Link>
        </div>
      </section>
    </div>
  );
}