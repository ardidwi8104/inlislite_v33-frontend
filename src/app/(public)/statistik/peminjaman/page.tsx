'use client';

import { useRouter } from 'next/navigation';
import React from 'react';
import StatistikPeminjaman from '@/StatistikPeminjaman';
import { pageToPath } from '@/lib/publicRoutes';

export default function StatistikPeminjamanPage() {
  const router = useRouter();
  return <StatistikPeminjaman onPageChange={(page: string) => router.push(pageToPath(page))} />;
}
