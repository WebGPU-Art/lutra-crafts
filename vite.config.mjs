import glsl from "vite-plugin-glsl";
import { defineConfig } from "vite";
import { respoCssPlugin } from "./.calcit/modules/respo.calcit/vite-plugin-respo-css.mjs";

export default defineConfig({
  plugins: [
    respoCssPlugin(),
    glsl({
      // include: /wgsl/i,
    }),
  ],
  build: {
    minify: false,
    rollupOptions: {
      treeshake: false,
    },
  },
  optimizeDeps: {
    exclude: ["@triadica/lagopus"],
    esbuildOptions: {
      treeShaking: false,
    },
  },
});
