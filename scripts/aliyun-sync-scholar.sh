#!/usr/bin/env bash
# Runs on the Aliyun server from cron. Copies the Google Scholar metrics that the
# GitHub Actions workflow commits every day from GitHub Pages into the web root.
# GitHub Pages is reachable from the server even when git clone is not.
set -euo pipefail

SOURCE_URL="${SCHOLAR_URL:-https://yaoyaolingbro.github.io/data/scholar.yml}"
TARGET="${SCHOLAR_TARGET:-/home/admin/website/home/data/scholar.yml}"

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

curl -fsS -m 30 "$SOURCE_URL" -o "$tmp"

# Refuse anything that does not look like the metrics file.
grep -Eq '^  citations: [0-9]+$' "$tmp"
grep -Eq '^  h_index: [0-9]+$' "$tmp"
grep -Eq '^updated_at: "[0-9]{4}-[0-9]{2}-[0-9]{2}"$' "$tmp"

if ! cmp -s "$tmp" "$TARGET"; then
  chmod 644 "$tmp"
  mv "$tmp" "$TARGET"
  echo "$(date -Is) updated $(grep citations: "$TARGET" | tr -d ' ')"
fi
