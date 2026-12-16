import React from 'react';
import Link from 'next/link';
import Image from 'next/image';

export default function GaleriPage() {
  const images = [
    'https://placehold.co/800x500/003366/ffffff?text=Galeri+1',
    'https://placehold.co/800x500/0b4f8a/ffffff?text=Galeri+2',
    'https://placehold.co/800x500/1b3878/ffffff?text=Galeri+3',
    'https://placehold.co/800x500/e67e22/ffffff?text=Galeri+4',
    'https://placehold.co/800x500/3498db/ffffff?text=Galeri+5',
    'https://placehold.co/800x500/155e75/ffffff?text=Galeri+6',
  ];

  return (
    <div className="py-8">
      <div className="container px-4 py-8 max-w-6xl mx-auto">
        <h1 className="text-3xl font-bold text-navy mb-6">Galeri Foto</h1>
        
        <div className="row g-4">
          {images.map((src, i) => (
            <div key={i} className="col-lg-4 col-md-6">
              <div className="bg-white rounded-3 overflow-hidden shadow-sm border" style={{ height: '400px', borderRadius: '0.5rem' }}>
                <Image
                  src={src}
                  alt={`Galeri ${i + 1}`}
                  style={{ width: '100%', height: '100%', objectFit: 'cover' }}
                />
                <div className="p-3 border-t border-border" style={{ background: 'var(--surface)' }}>
                  <p className="text-muted text-sm">Galeri Foto ${i + 1}</p>
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}