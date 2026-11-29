#!/bin/sh
# Installs the alice CLI (macOS arm64 / x64, Linux x64 / arm64):
#   curl -fsSL https://<site>/install.sh | sh
# Env: ALICE_VERSION (default: latest), ALICE_INSTALL_DIR (default: ~/.local/bin), ALICE_RELEASE_REPO.
# Downloads the binary and SHA256SUMS from GitHub Releases, checks the sum, and puts `alice` on your PATH.
set -eu

REPO="${ALICE_RELEASE_REPO:-airingursb/alice-cli}"
DIR="${ALICE_INSTALL_DIR:-$HOME/.local/bin}"
VERSION="${ALICE_VERSION:-latest}"

os=$(uname -s)
arch=$(uname -m)
case "$os" in
  Darwin) os=darwin ;;
  Linux) os=linux ;;
  *) echo "alice: no build for $os (macOS and Linux only)" >&2; exit 1 ;;
esac
case "$arch" in
  arm64 | aarch64) arch=arm64 ;;
  x86_64 | amd64) arch=x64 ;;
  *) echo "alice: no build for $arch" >&2; exit 1 ;;
esac
name="alice-$os-$arch"
if [ "$VERSION" = latest ]; then
  base="https://github.com/$REPO/releases/latest/download"
else
  base="https://github.com/$REPO/releases/download/v${VERSION#v}"
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
echo "Downloading ${name}…"
curl -fsSL "$base/$name" -o "$tmp/$name"
curl -fsSL "$base/SHA256SUMS" -o "$tmp/SHA256SUMS"

want=$(grep " $name\$" "$tmp/SHA256SUMS" | cut -d' ' -f1)
if command -v sha256sum >/dev/null 2>&1; then
  got=$(sha256sum "$tmp/$name" | cut -d' ' -f1)
else
  got=$(shasum -a 256 "$tmp/$name" | cut -d' ' -f1)
fi
if [ -z "$want" ] || [ "$want" != "$got" ]; then
  echo "alice: checksum mismatch, not installed" >&2
  exit 1
fi

mkdir -p "$DIR"
install -m 0755 "$tmp/$name" "$DIR/alice"
echo "alice $("$DIR/alice" --version | cut -d' ' -f2) installed to $DIR/alice"
case ":$PATH:" in
  *":$DIR:"*) ;;
  *) echo "Add it to your PATH:  export PATH=\"$DIR:\$PATH\"" ;;
esac
echo "Next: alice login"
