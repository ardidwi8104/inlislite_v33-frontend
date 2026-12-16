'use client';

import Link from 'next/link';
import { useParams } from 'next/navigation';
import React, { useEffect, useState } from 'react';
import { newsData } from '@/data/beritaData';

export default function DetailBeritaPage() {
  const params = useParams<{ slug: string }>();
  const slug = typeof params?.slug === 'string' ? params.slug : '';
  const current = newsData.find((item) => item.slug === slug) || newsData[0];
  const others = newsData.filter((item) => item.slug !== current.slug).slice(0, 4);
  const [shareUrl, setShareUrl] = useState('');
  const [copied, setCopied] = useState(false);

  useEffect(() => {
    setShareUrl(window.location.href);
  }, [slug]);

  const encodedUrl = encodeURIComponent(shareUrl);
  const encodedTitle = encodeURIComponent(current.title);

  const copyLink = async () => {
    try {
      await navigator.clipboard.writeText(shareUrl || window.location.href);
      setCopied(true);
      window.setTimeout(() => setCopied(false), 2000);
    } catch {
      setCopied(false);
    }
  };

  const scrollTop = () => window.scrollTo({ top: 0, behavior: 'smooth' });

  return (
    <div className="page-body berita-detail">
      <nav className="page-breadcrumb mb-4" aria-label="Breadcrumb">
        <Link href="/">
          <i className="fa-solid fa-house" aria-hidden="true" /> Beranda
        </Link>
        <span className="page-breadcrumb-sep" aria-hidden="true">/</span>
        <Link href="/berita">Berita</Link>
        <span className="page-breadcrumb-sep" aria-hidden="true">/</span>
        <span className="page-breadcrumb-current">Detail Berita</span>
      </nav>

      <div className="row g-4">
        <div className="col-lg-8">
          <article className="page-card berita-article">
            <img className="berita-article-image" src={current.image} alt={current.title} />

            <div className="berita-article-meta">
              <div>
                <span>
                  <i className="fa-regular fa-calendar" aria-hidden="true" /> {current.date}
                </span>
                <span>
                  <i className="fa-regular fa-user" aria-hidden="true" /> {current.author}
                </span>
                <span>
                  <i className="fa-solid fa-location-dot" aria-hidden="true" /> {current.lokasi}
                </span>
              </div>
              <button
                type="button"
                className="btn btn-outline-ink btn-sm"
                onClick={copyLink}
                title="Salin tautan berita"
              >
                <i className={`fa-solid ${copied ? 'fa-check' : 'fa-share-nodes'} me-2`} aria-hidden="true" />
                {copied ? 'Tautan disalin' : 'Bagikan'}
              </button>
            </div>

            <span className="badge bg-primary mb-3">{current.kategori}</span>
            <h1 className="berita-article-title">{current.title}</h1>

            <p className="berita-article-lead">{current.desc}</p>
            <p>{current.p1}</p>
            <p>{current.p2}</p>

            {current.galeri?.length ? (
              <section className="mt-4">
                <h2 className="page-card-title">
                  <i className="fa-regular fa-images" aria-hidden="true" /> Galeri Foto
                </h2>
                <div className="berita-gallery">
                  {current.galeri.map((src, index) => (
                    <a
                      key={src}
                      href={src}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="berita-gallery-item"
                      aria-label={`Buka foto ${index + 1}`}
                    >
                      <img src={src} alt={`Dokumentasi ${current.title} ${index + 1}`} loading="lazy" />
                    </a>
                  ))}
                </div>
              </section>
            ) : null}

            <footer className="berita-article-footer">
              <div className="berita-share">
                <span>Bagikan:</span>
                <a
                  href={`https://wa.me/?text=${encodedTitle}%20${encodedUrl}`}
                  target="_blank"
                  rel="noopener noreferrer"
                  aria-label="Bagikan ke WhatsApp"
                >
                  <i className="fa-brands fa-whatsapp" aria-hidden="true" />
                </a>
                <a
                  href={`https://www.facebook.com/sharer/sharer.php?u=${encodedUrl}`}
                  target="_blank"
                  rel="noopener noreferrer"
                  aria-label="Bagikan ke Facebook"
                >
                  <i className="fa-brands fa-facebook-f" aria-hidden="true" />
                </a>
                <a
                  href={`https://www.instagram.com/perpustakaankabppu/`}
                  target="_blank"
                  rel="noopener noreferrer"
                  aria-label="Instagram perpustakaan"
                >
                  <i className="fa-brands fa-instagram" aria-hidden="true" />
                </a>
                <a
                  href={`https://twitter.com/intent/tweet?url=${encodedUrl}&text=${encodedTitle}`}
                  target="_blank"
                  rel="noopener noreferrer"
                  aria-label="Bagikan ke X"
                >
                  <i className="fa-brands fa-x-twitter" aria-hidden="true" />
                </a>
                <a
                  href={`https://t.me/share/url?url=${encodedUrl}&text=${encodedTitle}`}
                  target="_blank"
                  rel="noopener noreferrer"
                  aria-label="Bagikan ke Telegram"
                >
                  <i className="fa-brands fa-telegram" aria-hidden="true" />
                </a>
                <button type="button" onClick={copyLink} aria-label="Salin tautan">
                  <i className={`fa-solid ${copied ? 'fa-check' : 'fa-link'}`} aria-hidden="true" />
                </button>
              </div>
              <button type="button" className="btn btn-outline-ink btn-sm" onClick={scrollTop}>
                <i className="fa-solid fa-arrow-up me-2" aria-hidden="true" /> Ke Atas
              </button>
            </footer>
          </article>
        </div>

        <div className="col-lg-4">
          <aside className="page-aside berita-sidebar">
            <h2 className="page-card-title">
              <i className="fa-solid fa-book-bookmark" aria-hidden="true" /> Berita Lainnya
            </h2>
            <div className="berita-sidebar-list">
              {others.map((item) => (
                <Link href={`/berita/${item.slug}`} className="berita-sidebar-item" key={item.id}>
                  <img src={item.thumbnail} alt={item.title} loading="lazy" />
                  <div>
                    <p>
                      <i className="fa-regular fa-calendar" aria-hidden="true" /> {item.date}
                    </p>
                    <strong>{item.title}</strong>
                  </div>
                </Link>
              ))}
            </div>
            <Link href="/berita" className="btn btn-navy w-100 mt-3">
              Lihat semua berita
            </Link>
          </aside>

          <aside className="page-aside mt-4">
            <h2 className="page-card-title">
              <i className="fa-solid fa-tags" aria-hidden="true" /> Kategori
            </h2>
            <div className="berita-tags">
              {['Berita', 'Kegiatan', 'Pengumuman', 'Literasi', 'Layanan'].map((tag) => (
                <span key={tag}>{tag}</span>
              ))}
            </div>
          </aside>
        </div>
      </div>
    </div>
  );
}
