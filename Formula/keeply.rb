# typed: false
# frozen_string_literal: true

class Keeply < Formula
  desc "CLI for Keeply — read, save, and manage your bookmarks from the terminal"
  homepage "https://keeply.tools"
  version "1.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-macos-arm64"
      sha256 "fab0e18757f8b92c36688a2512c5199c58332f424273a71721d129fe8713af95"
    end
    on_intel do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-macos-x64"
      sha256 "2d07e56c4d3a37ca657ff1266270bdf799403b4baab5a865556bf59832974a66"
    end
  end

  on_linux do
    on_arm do
      # ARM Linux not yet supported — open an issue if you need it
      odie "keeply does not yet support Linux ARM"
    end
    on_intel do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-linux-x64"
      sha256 "2c16d5fd64be88b6df5a0ed21621d1f8cd754e03446d49f9da0983b628ce0622"
    end
  end

  def install
    binary_name = if OS.mac?
      Hardware::CPU.arm? ? "keeply-macos-arm64" : "keeply-macos-x64"
    else
      "keeply-linux-x64"
    end

    bin.install binary_name => "keeply"
    chmod 0755, bin/"keeply"
  end

  test do
    assert_match version, shell_output("#{bin}/keeply --version")
  end
end
