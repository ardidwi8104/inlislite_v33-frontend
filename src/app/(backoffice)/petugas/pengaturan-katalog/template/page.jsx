'use client';
import React from 'react';
import PageHeader from '@/components/PageHeader';

export default function TemplatePage() {
  return (
    <>
      <PageHeader
        eyebrow="Pengaturan Katalog"
        title="Template"
        description="Template cetak dan tampilan katalog."
        crumbs={[{ label: 'Pengaturan Katalog', href: '/petugas/pengaturan-katalog' }, { label: 'Template' }]}
      />
      <div className="page-body">
        <div className="page-card text-center py-5">
          <i className="fa-solid fa-file page-empty-icon" style={{ fontSize: '3rem', color: '#cbd5e1' }} aria-hidden="true" />
          <h2 className="page-subtitle mt-3 mb-2">Belum Tersedia</h2>
          <p className="text-muted mb-3">Fitur Template sedang dalam pengembangan.</p>
          <span className="badge bg-secondary">Segera Hadir</span>
        </div>
      </div>
    </>
  );
}