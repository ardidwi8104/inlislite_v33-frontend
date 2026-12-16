import Link from 'next/link';
import React from 'react';

const LAYANAN_LINKS = [
  { label: 'Daftar Anggota Online', href: '/keanggotaan-mandiri' },
  { label: 'Katalog OPAC', href: '/opac' },
  { label: 'Buku Tamu Digital', href: '/buku-tamu' },
  { label: 'Layanan Digital & E-Buku', href: '/layanan/digital' },
  { label: 'Layanan Referensi', href: '/layanan/referensi' },
  { label: 'Layanan Penelusuran Informasi', href: '/layanan/penelusuran' },
  { label: 'Layanan Anak & Pemuda', href: '/layanan/anak-pemuda' },
  { label: 'Jam Operasional & Tata Tertib', href: '/jam-operasional' },
];

export default function Footer() {
  return (
    <footer className="site-footer w-100">
      <div className="site-footer-inner">
        <div className="site-footer-grid">
          <div>
            <div className="site-footer-brand">
              <img src="/logo/logo-inlislite-icon.png" alt="INLISLite 3.3" />
              <strong>Perpustakaan Mitra</strong>
            </div>
            <p>
              Dinas Perpustakaan Mitra berkomitmen untuk menyediakan layanan perpustakaan berkualitas
              bagi seluruh lapisan masyarakat di wilayah Daerah kami.
            </p>
            <div className="site-footer-social">
              <a href="https://www.facebook.com/perpustakaankab/" target="_blank" rel="noopener noreferrer" aria-label="Facebook">
                <i className="fa-brands fa-facebook-f" aria-hidden="true" />
              </a>
              <a href="https://www.instagram.com/perpustakaankabppu/" target="_blank" rel="noopener noreferrer" aria-label="Instagram">
                <i className="fa-brands fa-instagram" aria-hidden="true" />
              </a>
              <a href="https://www.lapor.go.id/" target="_blank" rel="noopener noreferrer" aria-label="SP4N-LAPOR">
                <i className="fa-solid fa-link" aria-hidden="true" />
              </a>
              <a href="mailto:kpa.kab.ppu@gmail.com" aria-label="Email">
                <i className="fa-solid fa-envelope" aria-hidden="true" />
              </a>
            </div>
          </div>

          <div>
            <h4 className="site-footer-title">Layanan</h4>
            <ul className="site-footer-links">
              {LAYANAN_LINKS.map((link) => (
                <li key={link.label}>
                  <Link href={link.href}>{link.label}</Link>
                </li>
              ))}
            </ul>
          </div>

          <div>
            <h4 className="site-footer-title">Kontak &amp; Lokasi</h4>
            <ul className="site-footer-contact">
              <li>
                <i className="fa-solid fa-location-dot" aria-hidden="true" />
                <span>
                  Jl. Korpri KM. 9, Kelurahan Nipah-Nipah, Kecamatan Penajam, Kabupaten Penajam Paser
                  Utara, Kalimantan Timur
                </span>
              </li>
              <li>
                <i className="fa-solid fa-envelope" aria-hidden="true" />
                <a href="mailto:kpa.kab.ppu@gmail.com">kpa.kab.ppu@gmail.com</a>
              </li>
              <li>
                <i className="fa-brands fa-instagram" aria-hidden="true" />
                <span>@perpustakaankabppu</span>
              </li>
              <li>
                <i className="fa-regular fa-clock" aria-hidden="true" />
                <div>
                  <span className="contact-strong">Jam Operasional:</span>
                  <div>• Senin – Jumat: Pukul 08.00 – 19.00 WITA</div>
                  <div>• Sabtu – Minggu: Pukul 09.00 – 15.30 WITA</div>
                  <div className="fst-italic mt-1" style={{ fontSize: '0.8rem' }}>
                    *Perpustakaan tutup pada hari Libur Nasional dan Cuti Bersama.
                  </div>
                </div>
              </li>
            </ul>
          </div>
        </div>

        <div className="site-footer-bottom">
          © 2026 Perpustakaan Mitra. All rights reserved.
        </div>
      </div>
    </footer>
  );
}
