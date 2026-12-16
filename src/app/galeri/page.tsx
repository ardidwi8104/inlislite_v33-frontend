'use client';

import { useRouter } from 'next/navigation';
import React from 'react';
import Galeri from '@/Galeri';
import { pageToPath } from '@/lib/publicRoutes';

export default function GaleriPage() {
  const router = useRouter();
  return <Galeri onPageChange={(page: string) => router.push(pageToPath(page))} />;
}
