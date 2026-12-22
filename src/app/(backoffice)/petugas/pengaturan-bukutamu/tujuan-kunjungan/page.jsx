'use client';
import React from 'react';
import PageHeader from '@/components/PageHeader';

export default function TujuanKunjunganPage() {
  return (
    <>
      <PageHeader
        eyebrow="Pengaturan Buku Tamu"
        title="Tujuan Kunjungan"
        description="Pengaturan daftar tujuan kunjungan tamu."
        crumbs={[{ label: 'Pengaturan Buku Tamu', href: '/petugas/pengaturan-bukutamu' }, { label: 'Tujuan Kunjungan' }]}
      />
      <div className="page-body">
        <div className="page-card text-center py-5">
          <i className="fa-solid fa-bullseye page-empty-icon" style={{ fontSize: '3rem', color: '#cbd5e1' }} aria-hidden="true" />
          <h2 className="page-subtitle mt-3 mb-2">Belum Tersedia</h2>
          <p className="text-muted mb-3">Fitur Tujuan Kunjungan sedang dalam pengembangan.</p>
          <span className="badge bg-secondary">Segera Hadir</span>
        </div>
      </div>
    </>
  );
}