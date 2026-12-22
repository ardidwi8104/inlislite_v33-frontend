'use client';
import React from 'react';
import PageHeader from '@/components/PageHeader';

export default function TampilanPage() {
  return (
    <>
      <PageHeader
        eyebrow="Pengaturan Buku Tamu"
        title="Tampilan"
        description="Pengaturan tampilan buku tamu digital."
        crumbs={[{ label: 'Pengaturan Buku Tamu', href: '/petugas/pengaturan-bukutamu' }, { label: 'Tampilan' }]}
      />
      <div className="page-body">
        <div className="page-card text-center py-5">
          <i className="fa-solid fa-eye page-empty-icon" style={{ fontSize: '3rem', color: '#cbd5e1' }} aria-hidden="true" />
          <h2 className="page-subtitle mt-3 mb-2">Belum Tersedia</h2>
          <p className="text-muted mb-3">Fitur Tampilan sedang dalam pengembangan.</p>
          <span className="badge bg-secondary">Segera Hadir</span>
        </div>
      </div>
    </>
  );
}