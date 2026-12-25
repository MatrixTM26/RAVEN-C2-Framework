import { defineConfig } from "vite";
import { svelte } from "@sveltejs/vite-plugin-svelte";

const BasePath = process.env.VITE_BASE_PATH || "/RAVEN-C2/";

export default defineConfig({
    base: BasePath,
    plugins: [svelte()],
    build: {
        outDir: "dist",
        emptyOutDir: true
    }
});
