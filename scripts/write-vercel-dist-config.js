const fs = require('fs');
const path = require('path');
const root = path.join(__dirname, '..');
const cfg = JSON.parse(fs.readFileSync(path.join(root, 'vercel.json'), 'utf8'));
const out = { rewrites: cfg.rewrites };
fs.writeFileSync(path.join(root, 'vercel-dist', 'vercel.json'), JSON.stringify(out, null, 2));
