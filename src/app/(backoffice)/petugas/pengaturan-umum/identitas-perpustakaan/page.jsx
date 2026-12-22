'use client';
import React from 'react';
import PageHeader from '@/components/PageHeader';

export default function IdentitasPerpustakaanPage() {
  return (
    <>
      <PageHeader
        eyebrow="Pengaturan Umum"
        title="Identitas Perpustakaan"
        description="Pengaturan identitas dan informasi dasar perpustakaan."
        crumbs={[{ label: 'Pengaturan Umum', href: '/petugas/pengaturan-umum' }, { label: 'Identitas Perpustakaan' }]}
      />
      <div className="page-body">
        <div className="page-card text-center py-5">
          <i className="fa-solid fa-building page-empty-icon" style={{ fontSize: '3rem', color: '#cbd5e1' }} aria-hidden="true" />
          <h2 className="page-subtitle mt-3 mb-2">Belum Tersedia</h2>
          <p className="text-muted mb-3">Fitur Identitas Perpustakaan sedang dalam pengembangan.</p>
          <span className="badge bg-secondary">Segera Hadir</span>
        </div>
      </div>
    </>
  );
}