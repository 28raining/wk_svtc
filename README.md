# Silicon Valley Triathlon Club (SVTC) — ClubRoster Site

Decoupled static website and Cloudflare Workers deployment configuration for **Silicon Valley Triathlon Club (`svtriclub.org`)**, powered by the open-source [`clubroster`](https://www.npmjs.com/package/clubroster) npm package.

## Structure

- `site/` — Pure static HTML, CSS (`styles.css`), minimal nav script (`nav.js`), and locally mirrored SVTC photos, portraits, club kits, and sponsor logos (`site/assets/`). Communicates with ClubRoster exclusively through `/sdk/clubroster.js` and `<cr-*>` Web Components.
- `package.json` — Pins the published `clubroster` npm release (no git clone of the ClubRoster monorepo needed).
- `wrangler.jsonc` — Cloudflare Workers + D1 (`svtc-db`) + 15-minute Cron Trigger configuration.
- `scripts/crawl-svtc.mjs` — Mirrors public SVTC image assets locally into `site/assets/`.
- `scripts/seed-svtc.sql` — Idempotent D1 seed script with SVTC's membership tiers, mailing lists, upcoming workouts, announcements, and initial admin/test accounts.
- `.github/workflows/deploy.yml` — Automatically runs `npm ci`, applies pending D1 migrations, and deploys to Cloudflare Workers on every push to `main` (or manual dispatch).
- `.github/dependabot.yml` — Automatically opens a PR whenever a new `clubroster` npm version is published.

## Auto-Deploy via GitHub Actions

Pushes (and merged PRs) to `main` automatically install `clubroster`, apply pending D1 migrations, and deploy `svtc-clubroster` to Cloudflare Workers. Collaborators only need GitHub write access — no local Cloudflare credentials required.

Required repository Actions secrets (`Settings → Secrets and variables → Actions`):
- `CLOUDFLARE_ACCOUNT_ID` — Cloudflare account ID
- `CLOUDFLARE_API_TOKEN` — Single Cloudflare API token with **Workers Scripts: Edit**, **D1: Edit**, **Account Settings: Read**, **Account Analytics: Read**, **Email Routing Addresses: Edit**, **Zone: Read**, **Zone Settings: Read**, and **Email Routing Rules: Read**

Optional Actions secrets (synced via `wrangler secret bulk` only when set; existing Worker secrets are left untouched if omitted):
- `SESSION_SECRET`, `JWT_SECRET`, `STRIPE_SECRET_KEY`, `STRIPE_WEBHOOK_SECRET`, `RESEND_API_KEY`, `POSTMARK_SERVER_TOKEN`

## Local Preview & Manual Upgrade

```bash
# Install dependencies & preview locally
npm install
npm run dev

# Upgrade to the latest published ClubRoster npm release
npm install clubroster@latest
npm run deploy
```
