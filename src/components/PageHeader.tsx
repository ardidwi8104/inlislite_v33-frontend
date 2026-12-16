import Link from 'next/link';
import React from 'react';

export type Crumb = { label: string; href?: string };

export default function PageHeader({
  eyebrow,
  title,
  description,
  crumbs = [],
  children,
}: {
  eyebrow?: string;
  title: string;
  description?: string;
  crumbs?: Crumb[];
  children?: React.ReactNode;
}) {
  return (
    <header className="page-head">
      <div className="page-head-inner">
        <nav className="page-breadcrumb" aria-label="Breadcrumb">
          <Link href="/">
            <i className="fa-solid fa-house" aria-hidden="true" /> Beranda
          </Link>
          {crumbs.map((crumb, index) => {
            const last = index === crumbs.length - 1;
            return (
              <React.Fragment key={`${crumb.label}-${index}`}>
                <span className="page-breadcrumb-sep" aria-hidden="true">/</span>
                {crumb.href && !last ? (
                  <Link href={crumb.href}>{crumb.label}</Link>
                ) : (
                  <span className="page-breadcrumb-current">{crumb.label}</span>
                )}
              </React.Fragment>
            );
          })}
        </nav>

        {eyebrow ? <p className="page-eyebrow">{eyebrow}</p> : null}
        <h1 className="page-title">{title}</h1>
        {description ? <p className="page-lead">{description}</p> : null}
        {children}
      </div>
    </header>
  );
}
