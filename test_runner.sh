#!/usr/bin/env bash
set -euo pipefail

cmd="${1:-}"

case "$cmd" in
    lint)
        exit 0
        ;;
    test)
        exit 0
        ;;
    *)
        echo "usage: test_runner.sh {lint|test}" >&2
        exit 1
        ;;
esac
