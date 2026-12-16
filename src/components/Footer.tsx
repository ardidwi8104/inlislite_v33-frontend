import React from 'react';

export default function Footer() {
  return (
    <footer className="footer text-center py-4" style={{ background: 'linear-gradient(180deg, #0f172a 0%, #1e293b 100%)', color: '#fff' }}>
      <div className="container">
        <p className="mb-0">
          <strong>Perpustakaan Mitra</strong> | INLISLite 3.3 | Dibangun dengan ❤️ menggunakan Next.js & Supabase
        </p>
      </div>
    </footer>
  );
}