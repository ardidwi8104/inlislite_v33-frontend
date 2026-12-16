import Link from 'next/link';
import { useRouter } from 'next/navigation';
import React from 'react';

const NAVY = '#1E3A6E';
const NAVY_GRAD = '#244785';
const BLUE = '#2B5292';
const BLUE_HOVER = '#1E3A6E';

interface NavbarProps {
  currentPage: string;
  onPageChange?: (page: string) => void;
}

export default function Navbar({ currentPage, onPageChange }: NavbarProps) {
  const router = useRouter();

  const changePage = (newPage: string) => {
    router.push(`/#${newPage}`);
  };

  const handleBackToSite = () => {
    router.push('/');
  };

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
            <li className="nav-item">
              <Link 
                className={`nav-link${currentPage === 'home' ? ' active' : ''}`}
                onClick={(e) => { 
                  e.preventDefault(); 
                  onPageChange?.('/home');
                  router.push('/'); 
                }} 
                style={{ color: 'white' }}
              >
                <i className="fa-solid fa-house-door me-2"></i>Beranda
              </Link>
            </li>
            <li className="nav-item">
              <Link 
                className={`nav-link${currentPage === 'opac' ? ' active' : ''}`}
                onClick={(e) => { 
                  e.preventDefault(); 
                  onPageChange?.('/opac');
                  router.push('/opac'); 
                }} 
                style={{ color: 'white' }}
              >
                <i className="fa-solid fa-magnifying-glass me-2"></i>OPAC
              </Link>
            </li>
            <li className="nav-item">
              <Link 
                className={`nav-link${currentPage === 'berita' ? ' active' : ''}`}
                onClick={(e) => { 
                  e.preventDefault(); 
                  onPageChange?.('/berita');
                  router.push('/berita'); 
                }} 
                style={{ color: 'white' }}
              >
                <i className="fa-solid fa-newspaper me-2"></i>Berita
              </Link>
            </li>
            <li className="nav-item">
              <Link 
                className={`nav-link${currentPage === 'statistik' ? ' active' : ''}`}
                onClick={(e) => { 
                  e.preventDefault(); 
                  onPageChange?.('/statistik');
                  router.push('/statistik'); 
                }} 
                style={{ color: 'white' }}
              >
                <i className="fa-solid fa-chart-bar me-2"></i>Statistik
              </Link>
            </li>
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