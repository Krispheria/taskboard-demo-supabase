// Servidor estático mínimo para la app TaskBoard en vivo. Sin dependencias (Node 18+).
// Uso: node servidor.js  ->  http://localhost:3220
const http = require('http');
const fs = require('fs');
const path = require('path');

const DIR = __dirname;
const PORT = 3220;
const TYPES = { '.html':'text/html', '.js':'text/javascript', '.css':'text/css',
  '.svg':'image/svg+xml', '.ico':'image/x-icon', '.json':'application/json' };

http.createServer((req, res) => {
  let rel = decodeURIComponent(req.url.split('?')[0]);
  if (rel === '/') rel = '/index.html';
  const abs = path.join(DIR, rel);
  if (!abs.startsWith(DIR) || !fs.existsSync(abs) || fs.statSync(abs).isDirectory()) {
    res.writeHead(404); return res.end('404');
  }
  // Sin caché: así al editar config.js basta recargar (F5), sin Ctrl+F5.
  res.writeHead(200, {
    'Content-Type': (TYPES[path.extname(abs)] || 'application/octet-stream') + '; charset=utf-8',
    'Cache-Control': 'no-store, must-revalidate'
  });
  fs.createReadStream(abs).pipe(res);
}).listen(PORT, '127.0.0.1', () => {
  console.log(`TaskBoard en vivo -> http://localhost:${PORT}`);
});
