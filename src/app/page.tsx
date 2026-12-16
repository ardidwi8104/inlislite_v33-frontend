import type { ReactNode } from 'react';

export default function Home() {
  return (
    <main className="min-h-screen bg-white text-black">
      <div className="container px-4 py-8 max-w-2xl mx-auto">
        <h1 className="text-3xl font-bold mb-4">Inlislite Next.js</h1>
        <p className="text-gray-600">
          Beranda perpustakaan - berhasil di-migrasi ke Next.js dengan Supabase backend
        </p>
      </div>
    </main>
  );
}