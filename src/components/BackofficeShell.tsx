'use client';

import React, { useEffect, useState } from 'react';
import { usePathname, useRouter } from 'next/navigation';
import SidebarPetugas from '@/petugas/SidebarPetugas';
import SidebarAdmin from '@/admin/SidebarAdmin';
import BackofficeHeader from '@/backoffice/BackofficeHeader';
import BackofficeFooter from '@/shared/BackofficeFooter';
import { pathToMenu, menuToPath } from '@/lib/routes';
import { getLibraryStats, getSessionRole } from '@/lib/libraryStore';

export default function BackofficeShell({ children }: { children: React.ReactNode }) {
  const router = useRouter();
  const pathname = usePathname() || '/';
  const [role] = useState(() => getSessionRole());
  const isAdmin = role === 'admin';

  const activeMenu = (() => {
    try {
      return pathToMenu(pathname, role) || 'dashboard';
    } catch (error) {
      return 'dashboard';
    }
  })();

  const [sidebarOpen, setSidebarOpen] = useState(false);
  const [sidebarCollapsed, setSidebarCollapsed] = useState(false);
  const [stats] = useState(() => getLibraryStats());

  // Render shell hanya setelah mount agar tidak ada perbedaan
  // antara HTML server dan client (lihat hydration mismatch).
  const [mounted, setMounted] = useState(false);
  useEffect(() => {
    setMounted(true);
  }, []);

  if (!mounted) {
    return null;
  }

  const setActiveMenu = (menu: string) => {
    router.push(menuToPath(menu));
  };

  const handleLogout = () => {
    try {
      window.localStorage.removeItem('inlislite.backoffice-session');
    } catch (error) {
      // abaikan (mode SSR atau penyimpanan tidak tersedia)
    }
    router.push('/');
  };

  const toggleSidebar = () => {
    if (sidebarCollapsed) {
      setSidebarCollapsed(false);
    } else {
      setSidebarOpen(true);
    }
  };

  return (
    <div className={`backoffice${sidebarCollapsed ? ' is-collapsed' : ''}`}>
      {sidebarOpen ? (
        <button
          type="button"
          className="bo-backdrop"
          aria-label="Tutup menu"
          onClick={() => setSidebarOpen(false)}
        />
      ) : null}

      {isAdmin ? (
        <SidebarAdmin
          activeMenu={activeMenu}
          setActiveMenu={setActiveMenu}
          sidebarOpen={sidebarOpen}
          setSidebarOpen={setSidebarOpen}
          sidebarCollapsed={sidebarCollapsed}
          setSidebarCollapsed={setSidebarCollapsed}
          onLogout={handleLogout}
          onProfile={() => setActiveMenu('profil')}
        />
      ) : (
        <SidebarPetugas
          activeMenu={activeMenu}
          setActiveMenu={setActiveMenu}
          sidebarOpen={sidebarOpen}
          setSidebarOpen={setSidebarOpen}
          sidebarCollapsed={sidebarCollapsed}
          setSidebarCollapsed={setSidebarCollapsed}
          stats={stats}
          onLogout={handleLogout}
          onProfile={() => setActiveMenu('profil')}
        />
      )}

      <div className="bo-main">
        <BackofficeHeader
          role={isAdmin ? 'ADMIN' : 'PETUGAS'}
          onLogout={handleLogout}
          onMenu={toggleSidebar}
          onProfile={() => setActiveMenu('profil')}
        />
        <main className="bo-content">{children}</main>
        <BackofficeFooter />
      </div>
    </div>
  );
}
