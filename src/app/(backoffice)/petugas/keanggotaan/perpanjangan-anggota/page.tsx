'use client';
import KeanggotaanPage from '@/petugas/keanggotaan';
import { useRouter } from 'next/navigation';
import { menuToPath } from '@/lib/routes';
export default function Page(){ const router=useRouter(); return <KeanggotaanPage view="perpanjangan-anggota" onNavigate={(m: string)=>router.push(menuToPath(m))} />; }
