'use client';

import React from 'react';
import Opac from '@/Opac';

export default function OpacClient({ initialQuery }: { initialQuery: string }) {
  return <Opac initialQuery={initialQuery} />;
}
