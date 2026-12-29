#!/bin/sh
# Prints the Homebrew formula for a version whose three archives are in dist.
set -eu
cd "$(dirname "$0")/../dist"

version="$1"
source_of() {
  file="venule_${version}_$1.tar.gz"
  if command -v sha256sum >/dev/null; then sum="$(sha256sum "$file")"; else sum="$(shasum -a 256 "$file")"; fi
  echo "      url \"https://github.com/venule-editor/venule/releases/download/v$version/$file\""
  echo "      sha256 \"${sum%% *}\""
}
# Not inside of the text below, where a missing file would go unnoticed.
darwin_arm64="$(source_of darwin_arm64)"
linux_arm64="$(source_of linux_arm64)"
linux_amd64="$(source_of linux_amd64)"

cat <<EOF
# typed: strict
# frozen_string_literal: true

# Written by scripts/formula.sh in venule-editor/venule. Changes here are lost with the next release.
class Venule < Formula
  desc "Small modal editor for the terminal that shows you the keys as you go"
  homepage "https://github.com/venule-editor/venule"
  # Homebrew would read 64 from the file name.
  version "$version"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
$darwin_arm64
    end
  end

  on_linux do
    on_arm do
$linux_arm64
    end
    on_intel do
$linux_amd64
    end
  end

  def install
    bin.install "ven"
    prefix.install "licenses"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ven --version")
  end
end
EOF
