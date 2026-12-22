'use client';
import KeanggotaanPage from '@/petugas/keanggotaan';
import { useRouter } from 'next/navigation';
import { menuToPath } from '@/lib/routes';
export default function Page(){ const router=useRouter(); return <KeanggotaanPage view="keranjang-anggota" onNavigate={(m)=>router.push(menuToPath(m))} />; }