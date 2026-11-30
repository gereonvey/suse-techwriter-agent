#!/usr/bin/env bash
# Run DAPS on the host when available, otherwise in the SUSE toolchain container.
#
# Usage:
#   daps-container.sh <DC-file> <validate|html|pdf> [daps options...]
#
# Run this script from the repository root. The DC file path is relative to the
# current directory, and the current directory is mounted into the container.

set -euo pipefail

usage() {
  echo "Usage: $0 <DC-file> <validate|html|pdf> [daps options...]" >&2
  exit 2
}

if [ "$#" -lt 2 ]; then
  usage
fi

dc="$1"
target="$2"
shift 2

case "$target" in
  validate|html|pdf) ;;
  *) echo "Unsupported target: $target" >&2; usage ;;
esac

if [ ! -f "$dc" ]; then
  echo "DC file not found: $dc" >&2
  echo "Run this script from the repository root." >&2
  exit 2
fi

if command -v daps >/dev/null 2>&1; then
  exec daps -d "$dc" "$target" "$@"
fi

if ! command -v docker >/dev/null 2>&1; then
  echo "daps is not installed and docker is not available" >&2
  exit 1
fi

image="registry.opensuse.org/documentation/containers/15.6/opensuse-daps-toolchain"

exec docker run --rm \
  -u "$(id -u):$(id -g)" \
  -v "$PWD":/work \
  -w /work \
  "$image" \
  daps -d "$dc" "$target" "$@"
