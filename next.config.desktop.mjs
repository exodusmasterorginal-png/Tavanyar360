import base from './next.config.mjs';
export default {
  ...base,
  output: 'export',
  trailingSlash: true,
  images: { ...base.images, unoptimized: true },
};
