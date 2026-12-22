'use client';
import React from 'react';
import PageHeader from '@/components/PageHeader';

export default function BidangDataPage() {
  return (
    <>
      <PageHeader
        eyebrow="Pengaturan Katalog"
        title="Bidang Data"
        description="Pengaturan bidang data katalog perpustakaan."
        crumbs={[{ label: 'Pengaturan Katalog', href: '/petugas/pengaturan-katalog' }, { label: 'Bidang Data' }]}
      />
      <div className="page-body">
        <div className="page-card text-center py-5">
          <i className="fa-solid fa-database page-empty-icon" style={{ fontSize: '3rem', color: '#cbd5e1' }} aria-hidden="true" />
          <h2 className="page-subtitle mt-3 mb-2">Belum Tersedia</h2>
          <p className="text-muted mb-3">Fitur Bidang Data sedang dalam pengembangan.</p>
          <span className="badge bg-secondary">Segera Hadir</span>
        </div>
      </div>
    </>
  );
}