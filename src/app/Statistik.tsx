import React from 'react';
import Link from 'next/link';

export default function StatistikPage() {
  return (
    <div className="py-8">
      <div className="container px-4 py-8 max-w-6xl mx-auto">
        <h1 className="text-3xl font-bold text-navy mb-6">Statistik Perpustakaan</h1>
        
        <div className="row g-4">
          {/* Statistik Kolom */}
          <div className="col-lg-4 col-md-6">
            <div className="bg-white rounded-3 p-4 shadow-sm border border-border" style={{ transition: 'transform 0.2s ease' }}>
              <div className="h-10 w-10 rounded-2 bg-navy flex items-center justify-center mb-3">
                <i className="fa-solid fa-users text-white text-xl" style={{ fontSize: '2rem' }}></i>
              </div>
              <h3 className="text-2xl font-bold text-navy mb-1">1.284</h3>
              <p className="text-muted text-sm">Anggota Aktif</p>
            </div>
          </div>
          
          <div className="col-lg-4 col-md-6">
            <div className="bg-white rounded-3 p-4 shadow-sm border border-border" style={{ transition: 'transform 0.2s ease' }}>
              <div className="h-10 w-10 rounded-2 bg-navy flex items-center justify-center mb-3">
                <i className="fa-solid fa-book text-white text-xl" style={{ fontSize: '2rem' }}></i>
              </div>
              <h3 className="text-2xl font-bold text-navy mb-1">5.632</h3>
              <p className="text-muted text-sm">Total Koleksi</p>
            </div>
          </div>
          
          <div className="col-lg-4 col-md-6">
            <div className="bg-white rounded-3 p-4 shadow-sm border border-border" style={{ transition: 'transform 0.2s ease' }}>
              <div className="h-10 w-10 rounded-2 bg-navy flex items-center justify-center mb-3">
                <i className="fa-solid fa-hand-holding-dollar text-white text-xl" style={{ fontSize: '2rem' }}></i>
              </div>
              <h3 className="text-2xl font-bold text-navy mb-1">Rp 45.678.000</h3>
              <p className="text-muted text-sm">Nilai Koleksi</p>
            </div>
          </div>
        </div>
        
        <div className="mt-8 pt-8 border-t border-border">
          <h2 className="text-xl font-semibold text-navy mb-4">Ringkasan Peminjaman</h2>
          <div className="bg-white rounded-3 p-4 shadow-sm border border-border">
            <div className="row g-3">
              <div className="col-6">
                <p className="text-muted text-sm">Total Peminjaman Bulan Ini</p>
                <p className="text-primary font-medium">342</p>
              </div>
              <div className="col-6 text-end">
                <p className="text-muted text-sm">Pengembalian Terlambat</p>
                <p className="text-danger font-medium">28</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}