import Link from 'next/link';
import React from 'react';
import PageHeader from './PageHeader';

/**
 * @typedef {Object} ServiceSection
 * @property {string} title
 * @property {string} [icon]
 * @property {string[]} [paragraphs]
 * @property {string[]} [list]
 * @property {string[]} [steps]
 */

/**
 * @typedef {Object} ServiceInfo
 * @property {string} label
 * @property {string} value
 */

/**
 * @param {Object} props
 * @param {string} props.eyebrow
 * @param {string} props.title
 * @param {string} props.description
 * @param {import('./PageHeader').Crumb[]} props.crumbs
 * @property {ServiceSection[]} props.sections
 * @property {{ title: string; items: ServiceInfo[]; note?: string }} props.info
 * @property {{ title: string; text: string; href: string; label: string }} [props.cta]
 */
export default function ServicePage({
  eyebrow,
  title,
  description,
  crumbs,
  sections,
  info,
  cta,
}) {
  return (
    <>
      <PageHeader eyebrow={eyebrow} title={title} description={description} crumbs={crumbs} />

      <div className="page-body">
        <div className="row g-4">
          <div className="col-lg-8">
            <div className="page-stack">
              {sections.map((section) => (
                <section className="page-card" key={section.title}>
                  <h2 className="page-card-title">
                    {section.icon ? <i className={section.icon} aria-hidden="true" /> : null}
                    {section.title}
                  </h2>
                  {section.paragraphs?.map((paragraph) => (
                    <p key={paragraph.slice(0, 40)}>{paragraph}</p>
                  ))}
                  {section.list ? (
                    <ul className="page-list">
                      {section.list.map((item) => (
                        <li key={item}>{item}</li>
                      ))}
                    </ul>
                  ) : null}
                  {section.steps ? (
                    <ol className="page-steps">
                      {section.steps.map((step) => (
                        <li key={step}>{step}</li>
                      ))}
                    </ol>
                  ) : null}
                </section>
              ))}
            </div>
          </div>

          <div className="col-lg-4">
            <aside className="page-aside">
              <h2 className="page-card-title">
                <i className="fa-solid fa-circle-info" aria-hidden="true" /> {info.title}
              </h2>
              <dl className="page-info-list">
                {info.items.map((item) => (
                  <div key={item.label}>
                    <dt>{item.label}</dt>
                    <dd>{item.value}</dd>
                  </div>
                ))}
              </dl>
              {info.note ? <p className="page-aside-note">{info.note}</p> : null}
              <Link href="/kontak" className="btn btn-navy w-100">
                Hubungi petugas
              </Link>
            </aside>
          </div>
        </div>

        {cta ? (
          <div className="page-cta mt-4">
            <div>
              <h2>{cta.title}</h2>
              <p>{cta.text}</p>
            </div>
            <div className="page-cta-actions">
              <Link href={cta.href} className="btn btn-light">
                {cta.label}
              </Link>
            </div>
          </div>
        ) : null}
      </div>
    </>
  );
}