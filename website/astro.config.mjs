// @ts-check
import { defineConfig, envField } from "astro/config";
import tailwindcss from "@tailwindcss/vite";

// https://astro.build/config
export default defineConfig({
  site: "https://frontear.dev",

  vite: {
    plugins: [tailwindcss()]
  },

  env: {
    schema: {
      SOURCE_DATE_EPOCH: envField.number({ context: "client", access: "public" }),
    },
  },
});