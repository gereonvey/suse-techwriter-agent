#!/usr/bin/env bash
# Validate a SUSE guide and build the requested output.
#
# Usage:
#   build-guide.sh <DC-file> [html|pdf|all]
#
# Run this script from the repository root. The default target is html. The
# script always runs validate first.

set -euo pipefail

usage() {
  echo "Usage: $0 <DC-file> [html|pdf|all]" >&2
  exit 2
}

if [ "$#" -lt 1 ]; then
  usage
fi

dc="$1"
target="${2:-html}"

case "$target" in
  html|pdf|all) ;;
  *) echo "Unsupported target: $target" >&2; usage ;;
esac

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
runner="$script_dir/daps-container.sh"

"$runner" "$dc" validate

if [ "$target" = "all" ]; then
  "$runner" "$dc" html
  "$runner" "$dc" pdf
else
  "$runner" "$dc" "$target"
fi
