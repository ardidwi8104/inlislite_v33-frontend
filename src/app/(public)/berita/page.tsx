'use client';

import Link from 'next/link';
import React, { useMemo, useState } from 'react';
import PageHeader from '@/components/PageHeader';
import { newsData } from '@/data/beritaData';

const PER_PAGE = 8;

export default function BeritaPage() {
  const [query, setQuery] = useState('');
  const [page, setPage] = useState(1);

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return newsData;
    return newsData.filter((item) => {
      const haystack = `${item.title} ${item.desc} ${item.kategori} ${item.lokasi}`.toLowerCase();
      return haystack.includes(q);
    });
  }, [query]);

  const totalPages = Math.max(1, Math.ceil(filtered.length / PER_PAGE));
  const safePage = Math.min(page, totalPages);
  const items = filtered.slice((safePage - 1) * PER_PAGE, safePage * PER_PAGE);

  return (
    <>
      <PageHeader
        eyebrow="Berita"
        title="Berita Terbaru"
        description="Informasi kegiatan, sosialisasi, dan pengumuman terbaru dari Dinas Perpustakaan dan Arsip Kabupaten Penajam Paser Utara."
        crumbs={[{ label: 'Berita' }]}
      />

      <div className="page-body">
        <div className="berita-toolbar">
          <label className="berita-search" htmlFor="berita-search">
            <i className="fa-solid fa-magnifying-glass" aria-hidden="true" />
            <input
              id="berita-search"
              type="search"
              className="form-control"
              placeholder="Cari berita..."
              value={query}
              onChange={(event) => {
                setQuery(event.target.value);
                setPage(1);
              }}
            />
          </label>
          <span className="berita-count">
            {filtered.length} berita ditemukan
          </span>
        </div>

        {items.length === 0 ? (
          <div className="page-card text-center py-5">
            <i className="fa-solid fa-newspaper page-empty-icon" aria-hidden="true" />
            <h2 className="page-subtitle mb-2">Berita tidak ditemukan</h2>
            <p className="mb-0">Coba gunakan kata kunci lain atau lihat seluruh berita.</p>
            <button type="button" className="btn btn-navy mt-3" onClick={() => setQuery('')}>
              Tampilkan semua berita
            </button>
          </div>
        ) : (
          <div className="row g-4">
            {items.map((item) => (
              <div className="col-sm-6 col-lg-3" key={item.id}>
                <article className="berita-card">
                  <Link href={`/berita/${item.slug}`} className="berita-card-media">
                    <img src={item.thumbnail} alt={item.title} loading="lazy" />
                    <span className="berita-card-kategori">{item.kategori}</span>
                  </Link>
                  <div className="berita-card-body">
                    <p className="berita-card-date">
                      <i className="fa-regular fa-calendar" aria-hidden="true" /> {item.date}
                    </p>
                    <h2>
                      <Link href={`/berita/${item.slug}`}>{item.title}</Link>
                    </h2>
                    <p className="berita-card-desc">{item.desc}</p>
                    <div className="berita-card-footer">
                      <span>
                        <i className="fa-regular fa-user" aria-hidden="true" /> {item.author}
                      </span>
                      <Link href={`/berita/${item.slug}`} className="berita-card-link">
                        Selengkapnya <i className="fa-solid fa-arrow-right" aria-hidden="true" />
                      </Link>
                    </div>
                  </div>
                </article>
              </div>
            ))}
          </div>
        )}

        {filtered.length > 0 ? (
          <nav className="page-pagination" aria-label="Navigasi halaman berita">
            <button
              type="button"
              className="page-page-btn"
              disabled={safePage <= 1}
              onClick={() => setPage((value) => Math.max(1, value - 1))}
            >
              Prev
            </button>
            {Array.from({ length: totalPages }, (_, index) => index + 1).map((number) => (
              <button
                type="button"
                key={number}
                className={`page-page-btn${number === safePage ? ' is-current' : ''}`}
                aria-current={number === safePage ? 'page' : undefined}
                onClick={() => setPage(number)}
              >
                {number}
              </button>
            ))}
            <button
              type="button"
              className="page-page-btn"
              disabled={safePage >= totalPages}
              onClick={() => setPage((value) => Math.min(totalPages, value + 1))}
            >
              Next
            </button>
          </nav>
        ) : null}
      </div>
    </>
  );
}
