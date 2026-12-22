import React from 'react';
import OpacClient from './OpacClient';

export default async function OpacPage({ searchParams }) {
  const params = await searchParams;
  const q = Array.isArray(params?.q) ? params.q[0] : params?.q;
  return <OpacClient initialQuery={typeof q === 'string' ? q : ''} />;
}
