import React from 'react';

/**
 * @typedef {Object} Crumb
 * @property {string} label
 * @property {string} [href]
 */

/**
 * @param {Object} props
 * @param {string} [props.eyebrow]
 * @param {string} props.title
 * @param {string} [props.description]
 * @param {Crumb[]} [props.crumbs]
 * @param {React.ReactNode} [props.children]
 */
export default function PageHeader({
  eyebrow,
  title,
  description,
  crumbs = [],
  children,
}) {
  return (
    <header className="page-head">
      <div className="page-head-inner">
        {eyebrow ? <p className="page-eyebrow">{eyebrow}</p> : null}
        <h1 className="page-title">{title}</h1>
        {description ? <p className="page-lead">{description}</p> : null}
        {children}
      </div>
    </header>
  );
}