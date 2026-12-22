'use client';

import { useRouter } from 'next/navigation';
import React from 'react';
import Statistik from '@/Statistik';
import { pageToPath } from '@/lib/publicRoutes';

export default function StatistikPage() {
  const router = useRouter();
  return <Statistik onPageChange={(page) => router.push(pageToPath(page))} />;
}
