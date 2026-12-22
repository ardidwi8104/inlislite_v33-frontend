'use client';
import React from 'react';
import PageHeader from '@/components/PageHeader';

export default function PreferensiPage() {
  return (
    <>
      <PageHeader
        eyebrow="Pengaturan Umum"
        title="Preferensi"
        description="Preferensi sistem dan pengaturan tampilan."
        crumbs={[{ label: 'Pengaturan Umum', href: '/petugas/pengaturan-umum' }, { label: 'Preferensi' }]}
      />
      <div className="page-body">
        <div className="page-card text-center py-5">
          <i className="fa-solid fa-sliders page-empty-icon" style={{ fontSize: '3rem', color: '#cbd5e1' }} aria-hidden="true" />
          <h2 className="page-subtitle mt-3 mb-2">Belum Tersedia</h2>
          <p className="text-muted mb-3">Fitur Preferensi sedang dalam pengembangan.</p>
          <span className="badge bg-secondary">Segera Hadir</span>
        </div>
      </div>
    </>
  );
}