'use client';

import { useRouter } from 'next/navigation';
import React from 'react';
import StatistikAnggota from '@/StatistikAnggota';
import { pageToPath } from '@/lib/publicRoutes';

export default function StatistikAnggotaPage() {
  const router = useRouter();
  return <StatistikAnggota onPageChange={(page: string) => router.push(pageToPath(page))} />;
}
