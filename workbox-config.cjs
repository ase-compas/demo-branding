module.exports = {
  cacheId: 'compas',
  globDirectory: 'dist/',
  globPatterns: [
    'assets/**',
    'external-plugins/**/*.{js,css,json}',
    'conf/**',
    'css/**',
    'google/**',
    'img/**',
    'polyfill/**',
    'init-js/**',
    '*.{html,json,png,svg,ico}',
  ],
  maximumFileSizeToCacheInBytes: 10 * 1024 * 1024,
  swDest: 'dist/sw.js',
  navigateFallback: '/index.html',
  // Navigation to a file URL should fail as that file, not as the app shell.
  navigateFallbackDenylist: [/\.[^/]+$/],
  runtimeCaching: [
    {
      urlPattern: /package\.json\.proxy\.js$/,
      handler: 'NetworkFirst',
    },
    {
      urlPattern: /\/external-plugins\/.*/,
      handler: 'NetworkFirst',
      options: {
        cacheName: 'compas-external-plugins',
        fetchOptions: {
          cache: 'reload',
          credentials: 'include',
        },
      },
    },
  ],
  skipWaiting: true,
  clientsClaim: true,
  inlineWorkboxRuntime: true,
  cleanupOutdatedCaches: true,
  sourcemap: false,
};
