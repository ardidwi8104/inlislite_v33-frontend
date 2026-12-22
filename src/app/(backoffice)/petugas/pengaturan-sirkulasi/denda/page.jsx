'use client';
import React from 'react';
import PageHeader from '@/components/PageHeader';

export default function DendaPage() {
  return (
    <>
      <PageHeader
        eyebrow="Pengaturan Sirkulasi"
        title="Denda"
        description="Pengaturan denda keterlambatan pengembalian."
        crumbs={[{ label: 'Pengaturan Sirkulasi', href: '/petugas/pengaturan-sirkulasi' }, { label: 'Denda' }]}
      />
      <div className="page-body">
        <div className="page-card text-center py-5">
          <i className="fa-solid fa-money-bill page-empty-icon" style={{ fontSize: '3rem', color: '#cbd5e1' }} aria-hidden="true" />
          <h2 className="page-subtitle mt-3 mb-2">Belum Tersedia</h2>
          <p className="text-muted mb-3">Fitur Denda sedang dalam pengembangan.</p>
          <span className="badge bg-secondary">Segera Hadir</span>
        </div>
      </div>
    </>
  );
}