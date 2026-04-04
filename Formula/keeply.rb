# typed: false
# frozen_string_literal: true

class Keeply < Formula
  desc "CLI for Keeply — read, save, and manage your bookmarks from the terminal"
  homepage "https://keeply.tools"
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-macos-arm64"
      sha256 "07fa3c5371e885f87afd0dabb96c8d09d95c01ba00355248ade2d0b725fb829b"
    end
    on_intel do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-macos-x64"
      sha256 "e7d594d96d1efa6920d226ec512671fc0a0135d5b5f6fa8fe8d88343f339d61b"
    end
  end

  on_linux do
    on_arm do
      # ARM Linux not yet supported — open an issue if you need it
      odie "keeply does not yet support Linux ARM"
    end
    on_intel do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-linux-x64"
      sha256 "6e5cedb019c634b667ce1073189fd313287fe233d3ee4eb1ced234e8b2960e78"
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
