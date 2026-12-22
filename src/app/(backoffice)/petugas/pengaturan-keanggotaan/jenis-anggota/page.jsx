'use client';
import React from 'react';
import PageHeader from '@/components/PageHeader';

export default function JenisAnggotaPage() {
  return (
    <>
      <PageHeader
        eyebrow="Pengaturan Keanggotaan"
        title="Jenis Anggota"
        description="Pengaturan jenis dan kategori keanggotaan."
        crumbs={[{ label: 'Pengaturan Keanggotaan', href: '/petugas/pengaturan-keanggotaan' }, { label: 'Jenis Anggota' }]}
      />
      <div className="page-body">
        <div className="page-card text-center py-5">
          <i className="fa-solid fa-users page-empty-icon" style={{ fontSize: '3rem', color: '#cbd5e1' }} aria-hidden="true" />
          <h2 className="page-subtitle mt-3 mb-2">Belum Tersedia</h2>
          <p className="text-muted mb-3">Fitur Jenis Anggota sedang dalam pengembangan.</p>
          <span className="badge bg-secondary">Segera Hadir</span>
        </div>
      </div>
    </>
  );
}