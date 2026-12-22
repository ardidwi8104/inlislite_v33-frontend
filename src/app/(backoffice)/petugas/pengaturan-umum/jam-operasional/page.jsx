'use client';
import React from 'react';
import PageHeader from '@/components/PageHeader';

export default function JamOperasionalPage() {
  return (
    <>
      <PageHeader
        eyebrow="Pengaturan Umum"
        title="Jam Operasional"
        description="Pengaturan jam operasional layanan perpustakaan."
        crumbs={[{ label: 'Pengaturan Umum', href: '/petugas/pengaturan-umum' }, { label: 'Jam Operasional' }]}
      />
      <div className="page-body">
        <div className="page-card text-center py-5">
          <i className="fa-solid fa-clock page-empty-icon" style={{ fontSize: '3rem', color: '#cbd5e1' }} aria-hidden="true" />
          <h2 className="page-subtitle mt-3 mb-2">Belum Tersedia</h2>
          <p className="text-muted mb-3">Fitur Jam Operasional sedang dalam pengembangan.</p>
          <span className="badge bg-secondary">Segera Hadir</span>
        </div>
      </div>
    </>
  );
}