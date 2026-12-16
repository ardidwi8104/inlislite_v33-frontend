import '../globals.css';
import type { Metadata } from 'next';
import type { ReactNode } from 'react';
import Header from '@/components/Header';
import Navbar from '@/components/Navbar';
import Footer from '@/components/Footer';
import PageFade from '@/components/PageFade';

export const metadata: Metadata = {
  title: 'Perpustakaan Mitra | INLISLite 3.3',
  description:
    'Portal resmi Perpustakaan Daerah Kabupaten Penajam Paser Utara. Temukan koleksi, layanan, berita, dan statistik perpustakaan.',
};

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="id-ID">
      <body className="site-public d-flex flex-column min-vh-100">
        <a className="skip-link" href="#main-content">
          Langsung ke konten
        </a>
        <div className="site-topbar">
          <Header />
          <Navbar />
        </div>
        <main id="main-content" className="flex-fill w-100" tabIndex={-1}>
          <PageFade>{children}</PageFade>
        </main>
        <Footer />
      </body>
    </html>
  );
}
