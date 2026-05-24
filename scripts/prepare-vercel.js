/**
 * Builds vercel-dist/ for Vercel: copies index.html + generates proxy rewrites to Java backend.
 * Set env BACKEND_URL before deploy, e.g. https://ems-backend.onrender.com
 */
const fs = require('fs');
const path = require('path');

const root = path.join(__dirname, '..');
const outDir = path.join(root, 'vercel-dist');
const backend = (process.env.BACKEND_URL || 'https://YOUR-BACKEND.onrender.com').replace(/\/$/, '');
const appBase = backend + '/EmployeeManagementSystem';

const proxyPaths = [
  '/LoginServlet',
  '/LogoutServlet',
  '/EmployeeServlet',
  '/index.jsp',
  '/employeeList.jsp',
  '/addEmployee.jsp',
  '/dashboard.jsp',
  '/departmentList.jsp',
  '/changePassword.jsp',
  '/error.jsp',
  '/css/:path*',
  '/js/:path*',
  '/includes/:path*'
];

const rewrites = [
  { source: '/', destination: '/index.html' },
  ...proxyPaths.map((source) => ({
    source,
    destination: appBase + (source.includes(':path*') ? source.replace(':path*', ':path*') : source)
  }))
];

// Fix :path* destinations for subfolders
rewrites.forEach((r) => {
  if (r.source === '/css/:path*') r.destination = appBase + '/css/:path*';
  if (r.source === '/js/:path*') r.destination = appBase + '/js/:path*';
  if (r.source === '/includes/:path*') r.destination = appBase + '/includes/:path*';
});

fs.mkdirSync(outDir, { recursive: true });
fs.copyFileSync(
  path.join(root, 'src', 'main', 'webapp', 'index.html'),
  path.join(outDir, 'index.html')
);

const vercelConfig = {
  buildCommand: 'node scripts/prepare-vercel.js',
  outputDirectory: 'vercel-dist',
  installCommand: '',
  framework: null,
  rewrites
};

fs.writeFileSync(path.join(root, 'vercel.json'), JSON.stringify(vercelConfig, null, 2));

console.log('Vercel build OK');
console.log('  Output:', outDir);
console.log('  Backend proxy:', appBase);
if (backend.includes('YOUR-BACKEND')) {
  console.warn('  WARNING: Set BACKEND_URL in Vercel Environment Variables!');
}
