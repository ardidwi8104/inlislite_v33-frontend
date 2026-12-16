'use client';

import ProfilSaya from '@/shared/ProfilSaya';
import { getSessionRole } from '@/lib/libraryStore';

export default function ProfilSharedPage() {
  return <ProfilSaya role={getSessionRole()} />;
}
