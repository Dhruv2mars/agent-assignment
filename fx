#!/bin/sh
set -eu
umask 077
cd "$(dirname "$0")"
case ${1:-} in
  laptop|desktop|phone) export DEMO_KEY="$1"; shift ;;
  *) echo "Usage: ./fx laptop|desktop|phone [fx arguments]" >&2; exit 1 ;;
esac

version=v0.0.21
dir="$PWD/.demo/$version"
if [ ! -x "$dir/fx" ]; then
  case "$(uname -s)-$(uname -m)" in
    Linux-x86_64) platform=linux-x86_64; sha=60aed37d851e524c262187e4b7a3403ed6a85581f0dbf735a1f71b01467a22b1 ;;
    Linux-aarch64) platform=linux-aarch64; sha=4577b9ee7bdd052a4ff77301b7205ddf39fad1ad7060a1535e9a9b18ef015bfa ;;
    Darwin-arm64) platform=macos-aarch64; sha=a1f799cb78d43198de20aa1eca492fdbcc9a291dbfa24b2a183a2f80fa81d3eb ;;
    Darwin-x86_64) platform=macos-x86_64; sha=5b839e25648152e8d434f834e93652a48e1c6ab0dd8be6ee838b6212f7097997 ;;
    *) echo "fx requires macOS or Linux on arm64 or x86_64" >&2; exit 1 ;;
  esac
  mkdir -p "$dir"
  tmp=$(mktemp -d "$dir/download.XXXXXX")
  trap 'rm -rf "$tmp"' EXIT
  curl -fsSL "https://github.com/vercel-labs/fx/releases/download/$version/fx-$platform.tar.gz" -o "$tmp/fx.tar.gz"
  echo "$sha  $tmp/fx.tar.gz" | shasum -a 256 -c - >&2
  tar -xzf "$tmp/fx.tar.gz" -C "$tmp"
  mv "$tmp/fx" "$dir/fx"
  rm -rf "$tmp"
  trap - EXIT
fi

export FX_HOME="$PWD/.demo/$DEMO_KEY"
mkdir -p -m 700 "$FX_HOME"
if [ ! -f "$FX_HOME/settings.json" ]; then cp dev/settings.json "$FX_HOME/"; fi
exec "$dir/fx" "$@"
