#!/bin/sh
# Builds ven for this machine and packs it, with all licenses, into dist.
set -eu
cd "$(dirname "$0")/.."

case "$(uname -sm)" in
  "Darwin arm64") platform=darwin_arm64 ;;
  "Linux aarch64") platform=linux_arm64 ;;
  "Linux x86_64") platform=linux_amd64 ;;
  *) echo "Venule has no release for $(uname -sm)" >&2; exit 1 ;;
esac
# Otherwise ven would not start on PCs from before 2013, on some virtual machines, or on a Raspberry Pi 4.
if [ "$(uname -s)" = Linux ]; then export BLOOD_CPU=generic; fi

make build
version="$(out/ven --version | awk '{ print $2 }')"

# ven contains parts of Blood. Their licenses come with the compiler, beside the program that bin/blood links to.
blood="$(command -v blood || echo "$HOME/.blood/bin/blood")"
toolchain="$(cd "$(dirname "$blood")/../default" && pwd -P)"

mkdir -p out/package/licenses/blood out/package/licenses/lua dist
cp out/ven README.md out/package
if [ -f LICENSE ]; then cp LICENSE out/package; fi
cp "$toolchain/LICENSE" "$toolchain/THIRD-PARTY-NOTICES.md" "$toolchain/UNICODE-LICENSE.txt" out/package/licenses/blood
cp lua/LICENSE out/package/licenses/lua

tar -czf "dist/venule_${version}_$platform.tar.gz" -C out/package .
echo "dist/venule_${version}_$platform.tar.gz"
