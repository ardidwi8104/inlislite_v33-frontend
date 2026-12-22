'use client';

import BeritaPage from '@/shared/BeritaPage';
import { getSessionRole } from '@/lib/libraryStore';

export default function BeritaSharedPage() {
  return <BeritaPage role={getSessionRole()} />;
}
