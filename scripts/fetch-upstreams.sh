#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/upstream"
command -v git >/dev/null || { echo "git required" >&2; exit 1; }
for dir in Telegram-shop telegram-shop-bot; do
  if [[ -e "$dir" ]]; then echo "Existing $dir; refusing overwrite. Audit manually." >&2; exit 1; fi
done
if [[ -e LOCK.tsv ]]; then echo "Existing lock; refusing overwrite." >&2; exit 1; fi
# Fetch only; no dependency install, archive extraction, or upstream code execution.
git clone https://github.com/interlumpen/Telegram-shop.git Telegram-shop
git clone https://github.com/kentzu213/telegram-shop-bot.git telegram-shop-bot
{
  printf 'name\torigin\tsha\tfetched_utc\n'
  for dir in Telegram-shop telegram-shop-bot; do
    printf '%s\t%s\t%s\t%s\n' "$dir" "$(git -C "$dir" remote get-url origin)" "$(git -C "$dir" rev-parse HEAD)" "$(date -u +%FT%TZ)"
  done
} > LOCK.tsv
printf 'Fetched only. Review LOCK.tsv, LICENSE, source and dependencies before running anything.\n'
