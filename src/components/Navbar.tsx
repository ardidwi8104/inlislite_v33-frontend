'use client';

import Link from 'next/link';
import { usePathname } from 'next/navigation';
import React, { useEffect, useRef, useState } from 'react';

type NavChild = { label: string; href: string };

type NavItem = {
  label: string;
  href: string;
  icon: string;
  items?: NavChild[];
  match?: string[];
};

const NAV_ITEMS: NavItem[] = [
  { label: 'Beranda', href: '/', icon: 'fa-solid fa-house' },
  {
    label: 'Profil',
    href: '/profil',
    icon: 'fa-solid fa-address-card',
    match: ['/profil'],
    items: [
      { label: 'Sejarah Dinas Perpustakaan', href: '/profil#sejarah' },
      { label: 'Visi & Misi', href: '/profil#visi-misi' },
      { label: 'Tugas Pokok dan Fungsi', href: '/profil#tupoksi' },
      { label: 'Struktur Organisasi', href: '/profil#struktur' },
      { label: 'Sarana dan Prasarana', href: '/profil#sarana' },
    ],
  },
  {
    label: 'Layanan',
    href: '/layanan',
    icon: 'fa-solid fa-desktop',
    match: ['/layanan', '/keanggotaan-mandiri', '/buku-tamu', '/jam-operasional'],
    items: [
      { label: 'Layanan Keanggotaan', href: '/layanan' },
      { label: 'Peminjaman & Pengembalian Buku', href: '/layanan/peminjaman-pengembalian' },
      { label: 'Layanan Referensi', href: '/layanan/referensi' },
      { label: 'Layanan Penelusuran Informasi', href: '/layanan/penelusuran' },
      { label: 'Layanan Anak & Pemuda', href: '/layanan/anak-pemuda' },
      { label: 'Layanan Digital & E-Buku', href: '/layanan/digital' },
      { label: 'Jam Operasional & Tata Tertib', href: '/jam-operasional' },
      { label: 'Keanggotaan Mandiri', href: '/keanggotaan-mandiri' },
      { label: 'Buku Tamu', href: '/buku-tamu' },
    ],
  },
  { label: 'OPAC', href: '/opac', icon: 'fa-solid fa-magnifying-glass' },
  {
    label: 'Berita',
    href: '/berita',
    icon: 'fa-regular fa-newspaper',
    match: ['/berita', '/galeri'],
    items: [
      { label: 'Berita Perpustakaan', href: '/berita' },
      { label: 'Galeri Kegiatan', href: '/galeri' },
    ],
  },
  { label: 'Kontak', href: '/kontak', icon: 'fa-solid fa-address-book' },
  { label: 'Statistik', href: '/statistik', icon: 'fa-solid fa-chart-pie' },
];

export default function Navbar() {
  const pathname = usePathname() || '/';
  const [openMenu, setOpenMenu] = useState<string | null>(null);
  const [mobileOpen, setMobileOpen] = useState(false);
  const navRef = useRef<HTMLElement | null>(null);

  useEffect(() => {
    setOpenMenu(null);
    setMobileOpen(false);
  }, [pathname]);

  useEffect(() => {
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === 'Escape') {
        setOpenMenu(null);
        setMobileOpen(false);
      }
    };
    const onOutside = (event: MouseEvent) => {
      if (navRef.current && !navRef.current.contains(event.target as Node)) {
        setOpenMenu(null);
      }
    };
    document.addEventListener('keydown', onKeyDown);
    document.addEventListener('click', onOutside);
    return () => {
      document.removeEventListener('keydown', onKeyDown);
      document.removeEventListener('click', onOutside);
    };
  }, []);

  const isActive = (item: NavItem) => {
    if (item.href === '/') return pathname === '/';
    const list = item.match || [item.href];
    return list.some((prefix) => pathname === prefix || pathname.startsWith(`${prefix}/`));
  };

  return (
    <nav className="navbar navbar-expand-lg site-nav" aria-label="Navigasi utama" ref={navRef}>
      <div className="container-fluid site-nav-inner">
        <button
          className="navbar-toggler"
          type="button"
          aria-controls="navbarNav"
          aria-expanded={mobileOpen}
          aria-label="Buka menu navigasi"
          onClick={() => setMobileOpen((value) => !value)}
        >
          <i className="fa-solid fa-bars navbar-toggler-icon-custom" aria-hidden="true" />
          <span className="navbar-toggler-label">Menu</span>
        </button>

        <div className={`collapse navbar-collapse justify-content-lg-center${mobileOpen ? ' show' : ''}`} id="navbarNav">
          <ul className="navbar-nav align-items-lg-center">
            {NAV_ITEMS.map((item) => {
              const active = isActive(item);

              if (!item.items) {
                return (
                  <li className="nav-item" key={item.label}>
                    <Link
                      href={item.href}
                      className={`nav-link d-inline-flex align-items-center gap-2${active ? ' active' : ''}`}
                      aria-current={active ? 'page' : undefined}
                      onClick={() => setMobileOpen(false)}
                    >
                      <i className={`${item.icon} small`} aria-hidden="true" />
                      {item.label}
                    </Link>
                  </li>
                );
              }

              const open = openMenu === item.label;
              return (
                <li
                  className="nav-item dropdown"
                  key={item.label}
                  onMouseEnter={() => setOpenMenu(item.label)}
                  onMouseLeave={() => setOpenMenu(null)}
                >
                  <button
                    type="button"
                    className={`nav-link dropdown-toggle d-inline-flex align-items-center gap-2 border-0 bg-transparent${active ? ' active' : ''}${open ? ' show' : ''}`}
                    aria-haspopup="true"
                    aria-expanded={open}
                    onClick={() => setOpenMenu(open ? null : item.label)}
                  >
                    <i className={`${item.icon} small`} aria-hidden="true" />
                    {item.label}
                  </button>
                  <ul className={`dropdown-menu${open ? ' show' : ''}`}>
                    {item.items.map((child) => (
                      <li key={child.label}>
                        <Link
                          className="dropdown-item"
                          href={child.href}
                          onClick={() => {
                            setOpenMenu(null);
                            setMobileOpen(false);
                          }}
                        >
                          {child.label}
                        </Link>
                      </li>
                    ))}
                  </ul>
                </li>
              );
            })}
          </ul>
        </div>
      </div>
    </nav>
  );
}
