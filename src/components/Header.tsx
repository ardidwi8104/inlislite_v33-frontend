import Image from 'next/image';
import Link from 'next/link';
import React from 'react';

export default function Header() {
  return (
    <header className="site-header">
      <div className="site-header-inner">
        <Link href="/" className="site-brand" aria-label="Perpustakaan Mitra — Beranda" passHref>
          <Image
            src="/logo/logo-inlislite-icon.png"
            alt="Logo INLISLITE"
            width={1116}
            height={905}
            className="me-2"
            style={{ width: 40, height: 40, borderRadius: '50%' }}
          />
          <span>
            <strong>Perpustakaan Mitra</strong>
            <span>INLISLITE 3.3</span>
          </span>
        </Link>

        <div className="site-header-title">
          <span style={{ fontWeight: 600 }}>Perpustakaan Daerah</span>
          <strong style={{ fontWeight: 600 }}>Kabupaten Penajam Paser Utara</strong>
        </div>

        <div className="site-header-logos">
          <Image
            src="/logo/logo PPU.png"
            alt="Logo Kabupaten Penajam Paser Utara"
            width={868}
            height={999}
            style={{ marginRight: '1rem', height: 40, width: 40 }}
          />
          <span className="site-header-divider" aria-hidden="true"></span>
          <Image
            src="/perpusnas header.svg"
            alt="Logo Perpustakaan Nasional RI"
            width={1201}
            height={1075}
            style={{ marginLeft: '1rem', height: 40, width: 40 }}
          />
        </div>
      </div>
    </header>
  );
}