'use client';
import React from 'react';
import PageHeader from '@/components/PageHeader';

export default function StockopnamePage() {
  return (
    <>
      <PageHeader
        eyebrow="Stok Opname"
        title="Stok Opname Koleksi"
        description="Halaman untuk melakukan stok opname koleksi perpustakaan."
        crumbs={[{ label: 'Stok Opname' }]}
      />
      <div className="page-body">
        <div className="page-card text-center py-5">
          <i className="fa-solid fa-clipboard-list page-empty-icon" style={{ fontSize: '3rem', color: '#cbd5e1' }} aria-hidden="true" />
          <h2 className="page-subtitle mt-3 mb-2">Belum Tersedia</h2>
          <p className="text-muted mb-3">Fitur Stok Opname sedang dalam pengembangan.</p>
          <span className="badge bg-secondary">Segera Hadir</span>
        </div>
      </div>
    </>
  );
}