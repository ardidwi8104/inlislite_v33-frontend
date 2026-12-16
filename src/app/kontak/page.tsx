'use client';

import React, { useState } from 'react';

const MAP_EMBED =
  'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3988.7737641647927!2d116.7377538!3d-1.3111019000000002!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x2df13edc85cffef9%3A0x6dee952e5d5b841b!2sDinas%20Perpustakaan%20Dan%20Arsip!5e0!3m2!1sen!2sid!4v1794163772188!5m2!1sen!2sid';

const initialForm = { name: '', email: '', subject: '', message: '' };

export default function KontakPage() {
  const [form, setForm] = useState(initialForm);
  const [sent, setSent] = useState(false);

  const update = (field: keyof typeof initialForm, value: string) => {
    setForm((prev) => ({ ...prev, [field]: value }));
    setSent(false);
  };

  const submit = (event: React.FormEvent) => {
    event.preventDefault();
    setSent(true);
    setForm(initialForm);
  };

  return (
    <div className="kontak-page">
      <header className="kontak-head">
        <h1>Hubungi Kami</h1>
        <p>Dinas Perpustakaan dan Arsip Kabupaten Penajam Paser Utara</p>
      </header>

      <div className="row g-4">
        <div className="col-lg-6">
          <section className="page-card h-100">
            <h2 className="page-card-title">
              <i className="fa-solid fa-address-book" aria-hidden="true" /> Informasi Kontak
            </h2>

            <ul className="kontak-info">
              <li>
                <span className="kontak-icon">
                  <i className="fa-solid fa-location-dot" aria-hidden="true" />
                </span>
                <div>
                  <strong>Alamat Kantor</strong>
                  <p>
                    Jl. KORPRI KM. 9, Komplek Islamic Center, Kelurahan Nipah-Nipah, Kecamatan
                    Penajam, Kabupaten Penajam Paser Utara, Kalimantan Timur
                  </p>
                </div>
              </li>
              <li>
                <span className="kontak-icon">
                  <i className="fa-brands fa-facebook-f" aria-hidden="true" />
                </span>
                <div>
                  <strong>Facebook Resmi</strong>
                  <a
                    href="https://www.facebook.com/perpustakaankab/"
                    target="_blank"
                    rel="noopener noreferrer"
                  >
                    Dinas Perpustakaan Kabupaten PPU
                  </a>
                </div>
              </li>
              <li>
                <span className="kontak-icon is-danger">
                  <i className="fa-solid fa-bullhorn" aria-hidden="true" />
                </span>
                <div>
                  <strong>Layanan Pengaduan Resmi</strong>
                  <p>Kirim laporan atau aspirasi Anda melalui SP4N-LAPOR!:</p>
                  <a
                    href="https://www.lapor.go.id/instansi/dinas-perpustakaan-dan-arsip-kabupaten-penajam-paser-utara/done"
                    target="_blank"
                    rel="noopener noreferrer"
                  >
                    Portal SP4N-LAPOR! Dispusip PPU
                    <i className="fa-solid fa-arrow-up-right-from-square ms-1" aria-hidden="true" />
                  </a>
                </div>
              </li>
            </ul>

            <div className="kontak-hours">
              <i className="fa-regular fa-clock" aria-hidden="true" />
              Jam Pelayanan: Senin – Jumat (08.00 – 19.00 WITA), Sabtu – Minggu (09.00 – 15.30 WITA)
            </div>
          </section>
        </div>

        <div className="col-lg-6">
          <section className="kontak-map">
            <iframe
              src={MAP_EMBED}
              title="Peta lokasi Dinas Perpustakaan dan Arsip Kabupaten Penajam Paser Utara"
              allowFullScreen
              loading="lazy"
              referrerPolicy="strict-origin-when-cross-origin"
            />
          </section>
        </div>
      </div>

      <section className="page-card mt-4">
        <div className="kontak-form-wrap">
          <h2>Kirim Pesan</h2>
          <p className="text-center mb-4">
            Punya pertanyaan atau saran? Silakan isi formulir di bawah ini.
          </p>

          {sent ? (
            <div className="alert alert-success" role="status">
              <i className="fa-solid fa-circle-check me-2" aria-hidden="true" />
              Terima kasih. Pesan Anda telah kami terima dan akan ditindaklanjuti oleh petugas.
            </div>
          ) : null}

          <form onSubmit={submit}>
            <div className="row g-3">
              <div className="col-md-6">
                <label className="form-label" htmlFor="kontak-nama">
                  Nama Lengkap <span className="text-danger">*</span>
                </label>
                <input
                  id="kontak-nama"
                  className="form-control"
                  type="text"
                  required
                  placeholder="Masukkan nama Anda"
                  value={form.name}
                  onChange={(event) => update('name', event.target.value)}
                />
              </div>
              <div className="col-md-6">
                <label className="form-label" htmlFor="kontak-email">
                  Alamat Email <span className="text-danger">*</span>
                </label>
                <input
                  id="kontak-email"
                  className="form-control"
                  type="email"
                  required
                  placeholder="nama@email.com"
                  value={form.email}
                  onChange={(event) => update('email', event.target.value)}
                />
              </div>
              <div className="col-12">
                <label className="form-label" htmlFor="kontak-subjek">
                  Subjek / Perihal <span className="text-danger">*</span>
                </label>
                <input
                  id="kontak-subjek"
                  className="form-control"
                  type="text"
                  required
                  placeholder="Topik pesan Anda"
                  value={form.subject}
                  onChange={(event) => update('subject', event.target.value)}
                />
              </div>
              <div className="col-12">
                <label className="form-label" htmlFor="kontak-pesan">
                  Pesan <span className="text-danger">*</span>
                </label>
                <textarea
                  id="kontak-pesan"
                  className="form-control"
                  rows={5}
                  required
                  placeholder="Tuliskan pesan Anda di sini..."
                  value={form.message}
                  onChange={(event) => update('message', event.target.value)}
                />
              </div>
              <div className="col-12 text-center">
                <button type="submit" className="btn btn-navy px-4">
                  <i className="fa-solid fa-paper-plane me-2" aria-hidden="true" />
                  Kirim Pesan
                </button>
              </div>
            </div>
          </form>
        </div>
      </section>
    </div>
  );
}
