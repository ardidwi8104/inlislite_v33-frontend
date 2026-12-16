import React from 'react';

export default function KontakPage() {
  return (
    <div className="py-8">
      <div className="container px-4 py-8 max-w-6xl mx-auto">
        <h1 className="text-3xl font-bold text-navy mb-6">Kontak Kami</h1>
        
        <div className="row g-4">
          <div className="col-lg-5">
            <div className="bg-white rounded-3 p-5 shadow-sm border border-border">
              <h3 className="text-xl font-semibold text-navy mb-4">Informasi Kontak</h3>
              
              <div className="d-flex align-items-start gap-3 mb-3">
                <div className="flex-shrink-0">
                  <i className="fa-solid fa-phone text-primary" style={{ fontSize: '1.2rem' }}></i>
                </div>
                <div>
                  <p className="mb-0 fw-semibold">Telepon</p>
                  <p className="text-muted text-sm">(022) 12345678</p>
                </div>
              </div>
              
              <div className="d-flex align-items-start gap-3 mb-3">
                <div className="flex-shrink-0">
                  <i className="fa-solid fa-envelope text-primary" style={{ fontSize: '1.2rem' }}></i>
                </div>
                <div>
                  <p className="mb-0 fw-semibold">Email</p>
                  <p className="text-muted text-sm">contact@perpus.example.id</p>
                </div>
              </div>
              
              <div className="d-flex align-items-start gap-3 mb-3">
                <div className="flex-shrink-0">
                  <i className="fa-solid fa-location-dot text-primary" style={{ fontSize: '1.2rem' }}></i>
                </div>
                <div>
                  <p className="mb-0 fw-semibold">Alamat</p>
                  <p className="text-muted text-sm">Jl. A. Yani No. 123, Penajam Paser Utara</p>
                </div>
              </div>
              
              <div className="mt-4 pt-3 border-t border-border">
                <p className="text-muted text-sm">Jam Operasional: Senin - Jumat, 08:00 - 18:00</p>
              </div>
            </div>
          </div>
          
          <div className="col-lg-7">
            <div className="bg-white rounded-3 p-5 shadow-sm border border-border">
              <h3 className="text-xl font-semibold text-navy mb-4"> Kirim Pesan</h3>
              
              <form className="row g-3">
                <div className="col-md-6">
                  <div className="form-floating">
                    <input 
                      type="text" 
                      className="form-control" 
                      placeholder="Nama" 
                      required 
                    />
                    <label>Nama</label>
                  </div>
                </div>
                <div className="col-md-6">
                  <div className="form-floating">
                    <input 
                      type="email" 
                      className="form-control" 
                      placeholder="Email" 
                      required 
                    />
                    <label>Email</label>
                  </div>
                </div>
                <div className="col-12">
                  <div className="form-floating">
                    <textarea className="form-control" placeholder="Pesan" required></textarea>
                    <label>Pesan</label>
                  </div>
                </div>
                <div className="col-12">
                  <button type="submit" className="btn w-100 py-2 px-4 bg-navy text-white rounded-3 fw-semibold">
                    Kirim Pesan
                  </button>
                </div>
              </form>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}