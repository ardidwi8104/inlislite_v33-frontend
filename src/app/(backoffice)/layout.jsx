'use client';

import '../globals.css';
import React from 'react';
import { usePathname } from 'next/navigation';
import LoginBackoffice from '@/components/LoginBackoffice';
import BackofficeShell from '@/components/BackofficeShell';

export default function BackofficeGroupLayout({ children }) {
  const pathname = usePathname() || '';

  if (pathname === '/login-backoffice') {
    return (
      <html lang="id-ID">
        <body>
          <LoginBackoffice />
        </body>
      </html>
    );
  }

  return (
    <html lang="id-ID">
      <body>
        <BackofficeShell>{children}</BackofficeShell>
      </body>
    </html>
  );
}