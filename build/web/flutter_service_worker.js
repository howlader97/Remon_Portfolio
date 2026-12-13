'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"apple-touch-icon.png": "85544280750f3078f481310a897c59b9",
"assets/AssetManifest.bin": "f60c2d2e88345dcc49209fbd3db33115",
"assets/AssetManifest.bin.json": "f2c8f8a2d73f0e946737febac617a90c",
"assets/assets/fonts/Poppins-Black.ttf": "14d00dab1f6802e787183ecab5cce85e",
"assets/assets/fonts/Poppins-Bold.ttf": "08c20a487911694291bd8c5de41315ad",
"assets/assets/fonts/Poppins-Light.ttf": "fcc40ae9a542d001971e53eaed948410",
"assets/assets/fonts/Poppins-Medium.ttf": "bf59c687bc6d3a70204d3944082c5cc0",
"assets/assets/fonts/Poppins-Regular.ttf": "093ee89be9ede30383f39a899c485a82",
"assets/assets/icons/love.webp": "54620c3532641170c73aa795f09ffaf9",
"assets/assets/icons/love_fill.webp": "23734a9b3e58033622aeecd5a9c01af9",
"assets/assets/images/bannar_image.jpg": "15efb36785af44a47a26a256b425960b",
"assets/assets/images/bannar_images.jpg": "15efb36785af44a47a26a256b425960b",
"assets/assets/images/error.webp": "78a43427d141154ae4f5766aedc6d8a8",
"assets/assets/images/network_placeholder_image.jpg": "389e500865957228d38719766771291c",
"assets/assets/images/not_found.webp": "b12869d43bd846b5e2b9a79baa20d966",
"assets/assets/images/no_internet.webp": "2e23adac8a5c8cd3f14c77425d5b86ee",
"assets/assets/images/projects/dalsan_1.jpg": "7dad7ba06e8bf31d6c065c92de22147d",
"assets/assets/images/projects/dalsan_2.jpg": "b03ef640eea0b643eb5ed2d1de68c9a7",
"assets/assets/images/projects/dalsan_3.jpg": "25102612cd57bc8ac646403ba664d757",
"assets/assets/images/projects/dalsan_4.jpg": "4f4fb0ee70aad1285b8b15701597a0f3",
"assets/assets/images/projects/inara_1.jpg": "c6fae5bd40545a42ad29c52c94ef07b9",
"assets/assets/images/projects/inara_2.jpg": "cd0a6faeaa9e5013f5651ef8691592d6",
"assets/assets/images/projects/inara_3.jpg": "e27821f965831cd359653cce46a9e8a5",
"assets/assets/images/projects/nexprime_1.png": "672b99f414e93c06d536b1bb47115264",
"assets/assets/images/projects/nexprime_2.jpg": "f668930dee57362b39d93af847b33abf",
"assets/assets/images/projects/nexprime_3.jpg": "d26e4598aa118c20b113215c59f146df",
"assets/assets/images/projects/nexprime_4.jpg": "ebf5cd6050eaafe6dbcd6d509c21b32b",
"assets/assets/images/remon111.jpg": "b4b0bf61dc0615cdfe8f9837d3c3d508",
"assets/FontManifest.json": "ce337c512d73c528b42214b4f44e5ea2",
"assets/fonts/MaterialIcons-Regular.otf": "5af902e451fb4b128fd2fc2257c2d85d",
"assets/NOTICES": "496cb1368590f0c04aa85633269bec89",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Brands-Regular-400.otf": "b18ebc25551b5203d1a3180926702172",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Free-Regular-400.otf": "46be639d952abe98effde36da35e7701",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Free-Solid-900.otf": "48b92e8451309fdcb73d294f0f6e9830",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/shaders/stretch_effect.frag": "40d68efbbf360632f614c731219e95f0",
"canvaskit/canvaskit.js": "8331fe38e66b3a898c4f37648aaf7ee2",
"canvaskit/canvaskit.js.symbols": "a3c9f77715b642d0437d9c275caba91e",
"canvaskit/canvaskit.wasm": "9b6a7830bf26959b200594729d73538e",
"canvaskit/chromium/canvaskit.js": "a80c765aaa8af8645c9fb1aae53f9abf",
"canvaskit/chromium/canvaskit.js.symbols": "e2d09f0e434bc118bf67dae526737d07",
"canvaskit/chromium/canvaskit.wasm": "a726e3f75a84fcdf495a15817c63a35d",
"canvaskit/skwasm.js": "8060d46e9a4901ca9991edd3a26be4f0",
"canvaskit/skwasm.js.symbols": "3a4aadf4e8141f284bd524976b1d6bdc",
"canvaskit/skwasm.wasm": "7e5f3afdd3b0747a1fd4517cea239898",
"canvaskit/skwasm_heavy.js": "740d43a6b8240ef9e23eed8c48840da4",
"canvaskit/skwasm_heavy.js.symbols": "0755b4fb399918388d71b59ad390b055",
"canvaskit/skwasm_heavy.wasm": "b0be7910760d205ea4e011458df6ee01",
"favicon.ico": "b625397d93a8e22f2267da4f73d599ab",
"favicon.png": "efc827ef0153832ea525e848b076b5cc",
"flutter.js": "24bc71911b75b5f8135c949e27a2984e",
"flutter_bootstrap.js": "c0bf4660237c95e5d29ec09cca946e86",
"icon-192-maskable.png": "2e3c274f8a05af21a4a9be3302b63558",
"icon-192.png": "efc827ef0153832ea525e848b076b5cc",
"icon-512-maskable.png": "69a562a98bd935a6f17239ddd4656aa5",
"icon-512.png": "3f4b7b61ac7a2fc7b4f08594f7caf3d4",
"icons/icon-192-maskable.png": "2e3c274f8a05af21a4a9be3302b63558",
"icons/Icon-192.png": "efc827ef0153832ea525e848b076b5cc",
"icons/icon-512-maskable.png": "69a562a98bd935a6f17239ddd4656aa5",
"icons/Icon-512.png": "3f4b7b61ac7a2fc7b4f08594f7caf3d4",
"icons/Icon-maskable-192.png": "2e3c274f8a05af21a4a9be3302b63558",
"icons/Icon-maskable-512.png": "69a562a98bd935a6f17239ddd4656aa5",
"index.html": "d61049b2ad2d2d6480ab377dc8fb3d85",
"/": "d61049b2ad2d2d6480ab377dc8fb3d85",
"main.dart.js": "68b42ba2e9acc473bbf468454b3979b3",
"manifest.json": "6aa46c752395c8621af28bcbfe25ee1c",
"version.json": "39925ff90d2e86dd534fa6d24fbb45b2",
"_redirects": "53ed9c267f6aa9ca8b55fd1ce2f3c6c2"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
