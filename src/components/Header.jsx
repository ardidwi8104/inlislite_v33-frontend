import Link from 'next/link';
import React from 'react';

export default function Header() {
  return (
    <header className="site-header">
      <div className="site-header-inner">
        <Link href="/" className="site-brand" aria-label="Perpustakaan Mitra — Beranda">
          <img src="/logo/logo-inlislite-icon.png" alt="Logo INLISLite" />
          <span className="site-brand-copy">
            <strong>Perpustakaan Mitra</strong>
            <span>INLISLITE 3.3</span>
          </span>
        </Link>

        <div className="site-header-title">
          <span>Perpustakaan Daerah</span>
          <strong>Kabupaten Penajam Paser Utara</strong>
        </div>

        <div className="site-header-logos">
          <img
            src="/logo/logo-ppu.png"
            alt="Logo Kabupaten Penajam Paser Utara"
            style={{ marginRight: '0.25rem' }}
          />
          <span className="site-header-divider" aria-hidden="true" />
          <img
            src="/perpusnas-header.svg"
            alt="Logo Perpustakaan Nasional RI"
            style={{ marginLeft: '0.25rem' }}
          />
        </div>
      </div>
    </header>
  );
}
