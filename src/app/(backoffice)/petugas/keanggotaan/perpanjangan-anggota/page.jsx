'use client';
import KeanggotaanPage from '@/petugas/keanggotaan';
import { useRouter } from 'next/navigation';
import { menuToPath } from '@/lib/routes';
export default function Page(){ const router=useRouter(); return <KeanggotaanPage view="perpanjangan-anggota" onNavigate={([a-zA-Z_][a-zA-Z0-9_]*)=>router.push(menuToPath(m))} />; }
