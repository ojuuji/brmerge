// The lazy-loaded parts/images catalogs exceed CRA's 5 MiB precache limit.
module.exports = config => {
  const plugin = config.plugins.find(p => p.constructor.name === 'InjectManifest');
  if (plugin) plugin.config.maximumFileSizeToCacheInBytes = 10 * 1024 * 1024;
  return config;
};
