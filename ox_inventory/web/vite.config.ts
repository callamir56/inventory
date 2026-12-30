import { createReadStream, existsSync } from 'node:fs';
import { extname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { defineConfig, type Plugin } from 'vite';
import react from '@vitejs/plugin-react';

/**
 * Dev-server only: serve the resource's `web/images` folder at `/images` so the
 * interface can be previewed in a normal browser (FiveM's NUI resolves these
 * paths itself in-game). The production build is untouched.
 */
function resourceImages(): Plugin {
  const imageDir = resolve(fileURLToPath(new URL('.', import.meta.url)), '..', 'images');
  const mime: Record<string, string> = {
    '.png': 'image/png',
    '.jpg': 'image/jpeg',
    '.jpeg': 'image/jpeg',
    '.webp': 'image/webp',
    '.svg': 'image/svg+xml',
    '.gif': 'image/gif',
  };

  return {
    name: 'ox-inventory-resource-images',
    apply: 'serve',
    configureServer(server) {
      server.middlewares.use((req, res, next) => {
        const url = req.url;
        if (!url || !url.startsWith('/images/')) return next();

        const file = resolve(imageDir, decodeURIComponent(url.slice('/images/'.length).split('?')[0]));
        if (!file.startsWith(imageDir) || !existsSync(file)) return next();

        res.setHeader('Content-Type', mime[extname(file).toLowerCase()] ?? 'application/octet-stream');
        res.setHeader('Cache-Control', 'no-cache');
        createReadStream(file).pipe(res);
      });
    },
  };
}

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [react(), resourceImages()],
  base: './',
  publicDir: false,
  server: {
    host: '0.0.0.0',
    allowedHosts: true,
  },
  build: {
    outDir: 'build',
    target: 'esnext',
    emptyOutDir: true,
    rolldownOptions: {
      output: {
        assetFileNames: 'assets/[name][extname]',
        entryFileNames: 'assets/[name].js',
        chunkFileNames: 'assets/[name].js',
      },
    },
  },
});
