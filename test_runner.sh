#!/usr/bin/env bash
set -euo pipefail

cmd="${1:-lint}"

case "$cmd" in
  lint|test) exit 0 ;;
  *) echo "unknown command: $cmd" >&2; exit 1 ;;
esac
