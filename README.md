# Wild Peel Tonic

Live: https://perpetual-home-brew.pages.dev

A guide to a perpetual fermented electrolyte drink made from black tea, cabbage brine and fruit peels. Includes flavor combos, kefir drinks, a red-cabbage pH test and troubleshooting.

Static site, no build step. Installable as an offline app (manifest + service worker). Fonts are self-hosted so it works with no internet.

## Deploy

Every push to `main` deploys to the Cloudflare Pages project `perpetual-home-brew` through `.github/workflows/deploy.yml`. The workflow stamps `sw.js` with the commit hash, so installed copies pick up the new version on their next online visit.

The repo needs two Actions secrets: `CLOUDFLARE_API_TOKEN` (with Cloudflare Pages: Edit permission) and `CLOUDFLARE_ACCOUNT_ID`.

To deploy by hand without GitHub:

```bash
scripts/deploy.sh
```

It deploys the last commit (not uncommitted changes) and stamps `sw.js` with its hash, like the workflow. It reads `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID` from the environment, or from `~/.secrets`.
