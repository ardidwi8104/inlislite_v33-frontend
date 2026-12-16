'use client';

import { useRouter } from 'next/navigation';
import React from 'react';
import StatistikPengunjung from '@/StatistikPengunjung';
import { pageToPath } from '@/lib/publicRoutes';

export default function StatistikPengunjungPage() {
  const router = useRouter();
  return <StatistikPengunjung onPageChange={(page: string) => router.push(pageToPath(page))} />;
}
