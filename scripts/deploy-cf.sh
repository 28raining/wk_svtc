#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CLUBROSTER_DIR="${CLUBROSTER_DIR:-$ROOT_DIR/.clubroster}"
WRANGLER_CONFIG="$ROOT_DIR/wrangler.svtc.jsonc"

if [ ! -d "$CLUBROSTER_DIR" ]; then
  echo "Cloning ClubRoster into $CLUBROSTER_DIR..."
  git clone https://github.com/28raining/clubroster.git "$CLUBROSTER_DIR"
fi

echo "Building ClubRoster with SVTC static site..."
(
  cd "$CLUBROSTER_DIR"
  pnpm install --frozen-lockfile
  CLUB_SITE_DIR="$ROOT_DIR/site" pnpm build:cf
  pnpm --filter @clubroster/api exec wrangler deploy -c "$WRANGLER_CONFIG" "$@"
)
