# Silicon Valley Triathlon Club (SVTC) — ClubRoster Site

Decoupled static website and Cloudflare Workers deployment configuration for **Silicon Valley Triathlon Club (`svtriclub.org`)**, powered by open-source [ClubRoster](https://github.com/28raining/clubroster).

## Structure

- `site/` — Pure static HTML, CSS (`styles.css`), minimal nav script (`nav.js`), and locally mirrored SVTC photos, portraits, and sponsor logos (`site/assets/`). Communicates with ClubRoster exclusively through `/sdk/clubroster.js` and `<cr-*>` Web Components.
- `wrangler.svtc.jsonc` — Cloudflare Workers + D1 (`svtc-db`) + Cloudflare Email Sending (`SEND_EMAIL`) configuration.
- `scripts/crawl-svtc.mjs` — Mirrors public SVTC image assets locally into `site/assets/`.
- `scripts/seed-svtc.sql` — Idempotent D1 seed script with SVTC's membership tiers, mailing lists, upcoming workouts, announcements, and initial admin/test accounts.
- `scripts/deploy-cf.sh` — Builds ClubRoster against `site/` and deploys to Cloudflare Workers.

## Local Preview

```bash
# Clone ClubRoster into .clubroster (gitignored) if not present
git clone https://github.com/28raining/clubroster.git .clubroster
cd .clubroster && pnpm install
STATIC_SITE_DIR=../site CLUB_NAME="Silicon Valley Triathlon Club" pnpm dev:api
```

## Deploy to Cloudflare Workers

```bash
# 1. Apply migrations & seed D1 (first time or after schema updates)
cd .clubroster
pnpm --filter @clubroster/api exec wrangler d1 migrations apply svtc-db --remote -c ../../../wrangler.svtc.jsonc
pnpm --filter @clubroster/api exec wrangler d1 execute svtc-db --remote --file=../../../scripts/seed-svtc.sql -c ../../../wrangler.svtc.jsonc

# 2. Set Worker secrets
openssl rand -hex 32 | pnpm --filter @clubroster/api exec wrangler secret put SESSION_SECRET -c ../../../wrangler.svtc.jsonc
openssl rand -hex 32 | pnpm --filter @clubroster/api exec wrangler secret put JWT_SECRET -c ../../../wrangler.svtc.jsonc
pnpm --filter @clubroster/api exec wrangler secret put STRIPE_SECRET_KEY -c ../../../wrangler.svtc.jsonc
pnpm --filter @clubroster/api exec wrangler secret put STRIPE_WEBHOOK_SECRET -c ../../../wrangler.svtc.jsonc

# 3. Build and deploy
../scripts/deploy-cf.sh
```
