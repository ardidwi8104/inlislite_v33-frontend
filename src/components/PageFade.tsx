'use client';

import { usePathname } from 'next/navigation';
import React, { useEffect, useRef } from 'react';

export default function PageFade({ children }: { children: React.ReactNode }) {
  const pathname = usePathname();
  const ref = useRef<HTMLDivElement | null>(null);

  useEffect(() => {
    const root = ref.current;
    if (!root) return;

    const selectors = [
      'section',
      '.page-head',
      '.page-body > *',
      '.row > [class*="col"]',
      '.home-stat',
      '.news-row',
      '.service-list > li',
      '.page-card',
      '.home-koleksi-card',
    ];

    const nodes = Array.from(root.querySelectorAll<HTMLElement>(selectors.join(',')));
    const targets = nodes.filter((el) => !el.closest('.no-reveal') && !el.dataset.revealBound);

    // Only animate elements that are below the fold (or near bottom edge) so
    // content already visible on load doesn't "flash" or animate before scroll.
    const vh = window.innerHeight || 800;
    const toAnimate = targets.filter((el) => {
      const r = el.getBoundingClientRect();
      return r.top > vh * 0.85;
    });

    toAnimate.forEach((el) => {
      el.dataset.revealBound = '1';
      el.classList.add('reveal-on-scroll');
    });

    // mark the rest as bound (no animation)
    targets.forEach((el) => {
      if (!el.dataset.revealBound) el.dataset.revealBound = '1';
    });

    if (!('IntersectionObserver' in window)) {
      toAnimate.forEach((el) => el.classList.add('is-visible'));
      return;
    }

    const io = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            (entry.target as HTMLElement).classList.add('is-visible');
            io.unobserve(entry.target);
          }
        });
      },
      { threshold: 0.12, rootMargin: '0px 0px -6% 0px' }
    );

    toAnimate.forEach((el) => io.observe(el));

    return () => io.disconnect();
  }, [pathname]);

  return (
    <div key={pathname} ref={ref} className="public-page-fade">
      {children}
    </div>
  );
}
