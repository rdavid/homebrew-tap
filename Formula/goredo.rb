# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 David Rabkin
# SPDX-License-Identifier: 0BSD

# Installs a prebuilt goredo binary from the goredoer releases.
class Goredo < Formula
  desc "Go implementation of Daniel J. Bernstein's redo build system"
  homepage "https://rdavid.github.io/goredoer/"
  version "2.11.0"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    regex(/goredo[._-]v?(\d+(?:\.\d+)+)[._-]darwin[._-]arm64\.t/i)
    strategy :github_latest do |json, regex|
      json["assets"]&.filter_map { |asset| asset["name"]&.[](regex, 1) }
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/rdavid/goredoer/" \
          "releases/download/v0.9.20261212/goredo-2.11.0-darwin-arm64.tar.gz"
      sha256 "b94592ce6b85bd74cb92911b6b8a52abfdec401bf5a04a518da450a82f9d21f4"
    end
    on_intel do
      url "https://github.com/rdavid/goredoer/" \
          "releases/download/v0.9.20261212/goredo-2.11.0-darwin-amd64.tar.gz"
      sha256 "e8ab03795f752da253887339be48ab1b97f2b3dfa272546c594f31237c7c8324"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rdavid/goredoer/" \
          "releases/download/v0.9.20261212/goredo-2.11.0-linux-arm64.tar.gz"
      sha256 "2770d6ab3ea15dc42fd63ed105ca9da3e8a16129322ee8542a1aaefda6c3b04e"
    end
    on_intel do
      url "https://github.com/rdavid/goredoer/" \
          "releases/download/v0.9.20261212/goredo-2.11.0-linux-amd64.tar.gz"
      sha256 "a1d15c2bac794bbad71cc4645b18f8c7a4b862985c59dd820aa139f63cf4b7a9"
    end
  end

  conflicts_with "goredo",
                 because: "both install `goredo`, `redo` and `redo-*` binaries"
  conflicts_with "redo", because: "both install `redo` and `redo-*` binaries"

  def install
    bin.install "goredo"
    cd bin do
      system bin/"goredo", "-symlinks"
    end
  end

  test do
    (testpath/"gore.do").write <<~EOS
      echo YOU ARE LIKELY TO BE EATEN BY A GRUE >&2
    EOS
    assert_match "YOU ARE LIKELY TO BE EATEN BY A GRUE\n",
                 shell_output("#{bin}/redo -no-progress gore 2>&1")

    assert_match version.to_s, shell_output("#{bin}/goredo -version")
  end
end
