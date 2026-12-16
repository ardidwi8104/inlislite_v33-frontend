import React from 'react';
import { newsData } from './data/beritaData';

const galleryData = newsData.map((item) => ({
  id: item.id,
  title: item.title,
  image: item.thumbnail,
}));

/* Foto galeri dari Berita (diunggah lewat popup tambah/edit Berita di backoffice).
   Data tersimpan di localStorage kunci 'inlislite.berita.v1'. */
function loadBeritaGaleri() {
  try {
    const raw = window.localStorage.getItem('inlislite.berita.v1');
    const parsed = raw ? JSON.parse(raw) : [];
    return (Array.isArray(parsed) ? parsed : []).flatMap((item) =>
      (item.galeri || []).map((src, i) => ({
        id: `${item.id}-galeri-${i}`,
        title: item.judul || 'Berita',
        image: src,
      }))
    );
  } catch (error) {
    return [];
  }
}

export default function Galeri({ onPageChange }) {
  const beritaGaleri = React.useMemo(loadBeritaGaleri, []);
  const seenImages = new Set();
  const allGallery = [...beritaGaleri, ...galleryData].filter((item) => {
    if (!item?.image || seenImages.has(item.image)) return false;
    seenImages.add(item.image);
    return true;
  });
  return (
    <section className="py-4" style={{ backgroundColor: '#f8f9fa', minHeight: '80vh', paddingBottom: '3rem' }}>
      <div className="container-fluid px-2 px-sm-3 px-md-4 px-lg-5">
        <div className="mb-4" style={{ maxWidth: '70ch' }}>
          <p
            className="fw-semibold mb-2"
            style={{ color: '#0e7490', fontSize: '0.78rem', letterSpacing: '0.02em' }}
          >
             Galeri
          </p>
          <h1
            className="mb-2"
            style={{ color: '#1b3878', fontSize: 'clamp(1.9rem, 3.2vw, 2.6rem)', lineHeight: 1.06 }}
          >
            Galeri kegiatan
          </h1>
          <p className="text-muted mb-0">
            Dokumentasi kegiatan Dinas Perpustakaan Kabupaten Penajam Paser Utara.
          </p>
        </div>

        <div className="row g-3 g-md-4">
          {allGallery.map((item) => (
            <div key={item.id} className="col-12 col-sm-6 col-lg-4 col-xl-3">
              <div className="card h-100 overflow-hidden">
                <div style={{ height: '220px', overflow: 'hidden', position: 'relative' }}>
                  <img
                    src={item.image}
                    alt={item.title}
                    className="w-100 h-100"
                    style={{ objectFit: 'cover' }}
                    onError={(e) => {
                      e.target.style.display = 'none';
                      e.target.parentElement.style.background = 'linear-gradient(135deg, #1b3878 0%, #14245a 100%)';
                    }}
                  />
                  <div className="position-absolute bottom-0 start-0 w-100 p-3" style={{ background: 'linear-gradient(180deg, rgba(0,0,0,0) 0%, rgba(0,0,0,0.8) 100%)' }}>
                    <h6 className="text-white mb-0 fw-semibold">{item.title}</h6>
                  </div>
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
