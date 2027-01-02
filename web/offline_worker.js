'use strict';

const buildFiles = null;
const cachePrefix = 'sampai-gajian-';
const startPage = './';
const partialContentStatus = 206;
const rangeNotSatisfiableStatus = 416;

function cacheName() {
  return cachePrefix + buildFiles.version;
}

function addressOf(path) {
  return new URL(path, self.registration.scope).href;
}

function freshRequest(path) {
  return new Request(addressOf(path), { cache: 'no-cache' });
}

async function oldCacheNames() {
  const names = await caches.keys();
  return names.filter((name) => name.startsWith(cachePrefix) && name !== cacheName());
}

async function rendererPathsInUse() {
  const names = await oldCacheNames();
  const isInUse = await Promise.all(
    buildFiles.renderer.map(async (path) => {
      for (const name of names) {
        const cache = await caches.open(name);
        if (await cache.match(addressOf(path))) {
          return true;
        }
      }
      return false;
    }),
  );
  return buildFiles.renderer.filter((path, index) => isInUse[index]);
}

async function storeGame() {
  const paths = [startPage, ...buildFiles.core, ...(await rendererPathsInUse())];
  const cache = await caches.open(cacheName());
  await cache.addAll(paths.map(freshRequest));
}

async function removeOldGames() {
  const names = await oldCacheNames();
  await Promise.all(names.map((name) => caches.delete(name)));
}

async function storeRenderer(loadedResources) {
  const cache = await caches.open(cacheName());
  const loadedPaths = buildFiles.renderer.filter((path) =>
    loadedResources.includes(addressOf(path)),
  );
  for (const path of loadedPaths) {
    if (!(await cache.match(addressOf(path)))) {
      await cache.add(freshRequest(path));
    }
  }
}

async function partOf(response, range) {
  const wholeFile = await response.blob();
  const [, startText, endText] = /^bytes=(\d*)-(\d*)$/.exec(range) ?? [];
  const isSuffix = startText === '' && endText !== '';
  const lastByte = wholeFile.size - 1;
  const start = isSuffix ? Math.max(wholeFile.size - Number(endText), 0) : Number(startText || 0);
  const end = isSuffix || !endText ? lastByte : Math.min(Number(endText), lastByte);
  if (start > end) {
    return new Response(null, {
      status: rangeNotSatisfiableStatus,
      headers: { 'Content-Range': `bytes */${wholeFile.size}` },
    });
  }
  return new Response(wholeFile.slice(start, end + 1), {
    status: partialContentStatus,
    headers: {
      'Accept-Ranges': 'bytes',
      'Content-Length': String(end - start + 1),
      'Content-Range': `bytes ${start}-${end}/${wholeFile.size}`,
      'Content-Type': response.headers.get('Content-Type') ?? '',
    },
  });
}

async function answer(request) {
  const cache = await caches.open(cacheName());
  const isOpeningPage = request.mode === 'navigate';
  const stored = await cache.match(isOpeningPage ? addressOf(startPage) : request.url, {
    ignoreVary: true,
  });
  if (!stored) {
    return fetch(request);
  }
  const range = request.headers.get('Range');
  return range ? partOf(stored, range) : stored;
}

self.addEventListener('install', (event) => {
  event.waitUntil(buildFiles ? storeGame() : self.skipWaiting());
});

self.addEventListener('activate', (event) => {
  event.waitUntil(buildFiles ? removeOldGames() : self.registration.unregister());
});

self.addEventListener('message', (event) => {
  const loadedResources = event.data?.loadedResources;
  if (buildFiles && Array.isArray(loadedResources)) {
    event.waitUntil(storeRenderer(loadedResources));
  }
});

self.addEventListener('fetch', (event) => {
  const isInsideGame = event.request.url.startsWith(self.registration.scope);
  if (buildFiles && isInsideGame && event.request.method === 'GET') {
    event.respondWith(answer(event.request));
  }
});
