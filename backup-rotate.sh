#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: bash backup-rotate.sh <src-dir> <dest-dir> [keep=5]"
  echo "Create a timestamped tar.gz backup and prune older archives beyond keep count."
}

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" || $# -lt 2 ]]; then
  usage
  exit $([[ "${1:-}" == "--help" || "${1:-}" == "-h" ]] && echo 0 || echo 1)
fi

SRC="$1"
DEST="$2"
KEEP="${3:-5}"
mkdir -p "$DEST"
NAME="$(basename "$SRC")-$(date -u +%Y%m%dT%H%M%SZ).tar.gz"
tar -czf "$DEST/$NAME" -C "$(dirname "$SRC")" "$(basename "$SRC")"
echo "Created $DEST/$NAME"

ls -1t "$DEST/$(basename "$SRC")-"*.tar.gz 2>/dev/null | tail -n +"$((KEEP + 1))" | xargs -r rm -f
