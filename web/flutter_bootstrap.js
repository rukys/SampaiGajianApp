{{flutter_js}}
{{flutter_build_config}}

const offlineWorkerPath = 'offline_worker.js';

function loadedResourcePaths() {
  return performance
    .getEntriesByType('resource')
    .map((entry) => entry.name)
    .filter((address) => address.startsWith(document.baseURI));
}

async function keepGameForOfflinePlay() {
  if (!('serviceWorker' in navigator)) {
    return;
  }
  try {
    await navigator.serviceWorker.register(offlineWorkerPath);
    const registration = await navigator.serviceWorker.ready;
    registration.active.postMessage({ loadedResources: loadedResourcePaths() });
  } catch (error) {
    console.warn('Mode offline tidak aktif:', error);
  }
}

window.addEventListener('flutter-first-frame', keepGameForOfflinePlay, { once: true });

_flutter.loader.load();
