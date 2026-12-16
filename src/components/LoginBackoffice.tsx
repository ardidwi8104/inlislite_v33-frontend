'use client';

import React from 'react';
import { useRouter } from 'next/navigation';
import Login from '@/backoffice/Login';

export default function LoginBackoffice() {
  const router = useRouter();

  return (
    <Login
      onLogin={(role: string, username: string) => {
        try {
          window.localStorage.setItem(
            'inlislite.backoffice-session',
            JSON.stringify({ role, username })
          );
        } catch (error) {
          // abaikan
        }
        router.push('/login-backoffice/shared/dashboard');
      }}
      onBackToSite={() => router.push('/')}
    />
  );
}
