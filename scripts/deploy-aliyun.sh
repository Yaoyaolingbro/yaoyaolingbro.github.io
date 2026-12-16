#!/usr/bin/env bash
# Deploy the homepage to the Aliyun server (duzongze.com) from this machine.
#
# The server cannot clone from GitHub reliably, so content is pushed over SSH.
# Only the homepage files are synced; other folders in the web root
# (for example powerline/) are never touched.
#
# Usage: scripts/deploy-aliyun.sh            (uses the "aliyun" SSH host)
#        ALIYUN_HOST=user@host scripts/deploy-aliyun.sh
set -euo pipefail

HOST="${ALIYUN_HOST:-aliyun}"
WEB_ROOT="${ALIYUN_WEB_ROOT:-/home/admin/website/home}"
RELEASES="${ALIYUN_RELEASES:-/home/admin/website/home-releases}"

cd "$(dirname "$0")/.."

git fetch -q origin main
if [ -n "$(git status --porcelain -- index.html assets data)" ]; then
  echo "Uncommitted changes in index.html, assets/ or data/. Commit and push first." >&2
  exit 1
fi
if [ "$(git rev-parse HEAD)" != "$(git rev-parse origin/main)" ]; then
  echo "Local main differs from origin/main. Pull and push first so GitHub and Aliyun match." >&2
  exit 1
fi

node tests/site-smoke.mjs

stamp="$(date +%Y%m%d-%H%M%S)"
echo "Backing up current homepage to $RELEASES/$stamp"
ssh "$HOST" "mkdir -p '$RELEASES/$stamp' && cp -a '$WEB_ROOT/index.html' '$WEB_ROOT/assets' '$WEB_ROOT/data' '$RELEASES/$stamp/'"

rsync -az --chmod=D755,F644 index.html "$HOST:$WEB_ROOT/index.html"
rsync -az --chmod=D755,F644 --delete assets/ "$HOST:$WEB_ROOT/assets/"
rsync -az --chmod=D755,F644 --delete data/ "$HOST:$WEB_ROOT/data/"

echo "Deployed $(git rev-parse --short HEAD) to $HOST:$WEB_ROOT"
