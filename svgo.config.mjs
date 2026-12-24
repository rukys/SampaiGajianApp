export default {
  multipass: true,
  plugins: [
    {
      name: 'preset-default',
      params: {
        overrides: {
          cleanupIds: { minify: false },
          convertColors: {
            names2hex: true,
            rgb2hex: true,
            shorthex: false,
            shortname: false,
            currentColor: false,
          },
        },
      },
    },
  ],
};
