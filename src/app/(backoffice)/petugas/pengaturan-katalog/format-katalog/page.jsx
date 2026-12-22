'use client';
import React from 'react';
import PageHeader from '@/components/PageHeader';

export default function FormatKatalogPage() {
  return (
    <>
      <PageHeader
        eyebrow="Pengaturan Katalog"
        title="Format Katalog"
        description="Pengaturan format dan struktur data katalog."
        crumbs={[{ label: 'Pengaturan Katalog', href: '/petugas/pengaturan-katalog' }, { label: 'Format Katalog' }]}
      />
      <div className="page-body">
        <div className="page-card text-center py-5">
          <i className="fa-solid fa-file-code page-empty-icon" style={{ fontSize: '3rem', color: '#cbd5e1' }} aria-hidden="true" />
          <h2 className="page-subtitle mt-3 mb-2">Belum Tersedia</h2>
          <p className="text-muted mb-3">Fitur Format Katalog sedang dalam pengembangan.</p>
          <span className="badge bg-secondary">Segera Hadir</span>
        </div>
      </div>
    </>
  );
}