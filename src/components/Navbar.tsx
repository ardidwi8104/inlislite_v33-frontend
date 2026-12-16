import Link from 'next/link';
import React from 'react';

const NAVY = '#1E3A6E';
const NAVY_GRAD = '#244785';
const BLUE = '#2B5292';
const BLUE_HOVER = '#1E3A6E';

interface NavbarProps {
  currentPage: string;
  onPageChange?: (page: string) => void;
}

const NAV_ITEMS = [
  { key: 'home', href: '/', label: 'Beranda', icon: 'fa-house-door', page: '/home' },
  { key: 'opac', href: '/opac', label: 'OPAC', icon: 'fa-magnifying-glass', page: '/opac' },
  { key: 'berita', href: '/berita', label: 'Berita', icon: 'fa-newspaper', page: '/berita' },
  { key: 'statistik', href: '/statistik', label: 'Statistik', icon: 'fa-chart-bar', page: '/statistik' },
];

export default function Navbar({ currentPage, onPageChange }: NavbarProps) {
  return (
    <nav className="navbar navbar-expand-lg navbar-dark fixed-top" style={{ background: 'linear-gradient(180deg, #0f172a 0%, #1e293b 100%)', padding: '1rem 1.5rem' }}>
      <div className="container-fluid">
        <Link className="navbar-brand" href="/">
          <i className="fa-solid fa-book-open" style={{ color: '#FFFFFF', marginRight: '8px' }}></i>
          <span>INLISLite</span>
        </Link>

        <button className="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
          <span className="navbar-toggler-icon"></span>
        </button>

        <div className="collapse navbar-collapse" id="navbarNav">
          <ul className="navbar-nav me-auto">
            {NAV_ITEMS.map((item) => (
              <li className="nav-item" key={item.key}>
                <Link
                  href={item.href}
                  className={`nav-link${currentPage === item.key ? ' active' : ''}`}
                  onClick={() => onPageChange?.(item.page)}
                  style={{ color: 'white' }}
                >
                  <i className={`fa-solid ${item.icon} me-2`}></i>{item.label}
                </Link>
              </li>
            ))}
          </ul>

          <ul className="navbar-nav">
            <li className="nav-item">
              <a
                className="nav-link text-white"
                href="#kontak"
                style={{ color: 'rgba(255,255,255,.8)' }}
              >
                <i className="fa-solid fa-phone me-2"></i>Kontak
              </a>
            </li>
            <li className="nav-item">
              <a
                className="nav-link text-white"
                href="#galeri"
                style={{ color: 'rgba(255,255,255,.8)' }}
              >
                <i className="fa-solid fa-image me-2"></i>Galeri
              </a>
            </li>
          </ul>
        </div>
      </div>
    </nav>
  );
}
