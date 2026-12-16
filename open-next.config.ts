import { defineCloudflareConfig } from "@opennextjs/cloudflare";

export default defineCloudflareConfig({
  // Uncomment to enable incremental caching (ISR / revalidate) on Cloudflare R2:
  // incrementalCache: r2IncrementalCache,
});
