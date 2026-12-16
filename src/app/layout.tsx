"use client";

import './globals.css';
import '@/index.css';
import type { ReactNode } from 'react';
import { useEffect } from 'react';
import Navbar from '@/components/Navbar';
import Header from '@/components/Header';
import Footer from '@/components/Footer';
import { supabase } from '@/lib/supabaseClient';

export default function RootLayout({
  children,
}: {
  children: ReactNode;
}) {
  // Initialize Supabase session on client side
  useEffect(() => {
    // Check for existing session
    supabase.auth.getSession().then(({ data: { session } }) => {
      if (session) {
        // Session exists - could set up user context
      }
    });
  }, []);

  return (
    <html lang="id-ID">
      <body className="font-sans antialiased">
        <Header />
        <Navbar currentPage="home" />
        <main className="pt-6">{children}</main>
        <Footer />
      </body>
    </html>
  );
}