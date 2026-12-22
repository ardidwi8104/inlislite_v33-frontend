const fs = require('fs');
const path = require('path');

// Get all existing page routes
function getPageRoutes(dir, prefix = '') {
  const routes = [];
  const items = fs.readdirSync(dir);
  for (const item of items) {
    const fullPath = path.join(dir, item);
    const stat = fs.statSync(fullPath);
    if (stat.isDirectory()) {
      // Check if it has page.jsx
      if (fs.existsSync(path.join(fullPath, 'page.jsx'))) {
        routes.push(prefix + '/' + item);
      }
      // Recurse
      const subRoutes = getPageRoutes(fullPath, prefix + '/' + item);
      routes.push(...subRoutes);
    }
  }
  return routes;
}

const backofficePath = path.join(__dirname, 'src/app/(backoffice)');
const petugasPath = path.join(backofficePath, 'petugas');
const adminPath = path.join(backofficePath, 'admin');

console.log('=== PETUGAS PAGES ===');
const petugasRoutes = getPageRoutes(petugasPath, '/petugas');
petugasRoutes.sort().forEach(r => console.log(r));

console.log('\n=== ADMIN PAGES ===');
const adminRoutes = getPageRoutes(adminPath, '/admin');
adminRoutes.sort().forEach(r => console.log(r));

console.log('\n=== SHARED PAGES ===');
const sharedPath = path.join(backofficePath, 'login-backoffice/shared');
const sharedRoutes = getPageRoutes(sharedPath, '/login-backoffice/shared');
sharedRoutes.sort().forEach(r => console.log(r));

console.log('\n=== PUBLIC PAGES ===');
const publicPath = path.join(__dirname, 'src/app/(public)');
const publicRoutes = getPageRoutes(publicPath, '');
publicRoutes.sort().forEach(r => console.log(r || '/'));
