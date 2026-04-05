# typed: false
# frozen_string_literal: true

class Keeply < Formula
  desc "CLI for Keeply — read, save, and manage your bookmarks from the terminal"
  homepage "https://keeply.tools"
  version "1.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-macos-arm64"
      sha256 "0defb7df7da92dfe996054b91aa107ff58ef52b1d7ac1f1b990e5b5c43293ac4"
    end
    on_intel do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-macos-x64"
      sha256 "6930723254a41c5c23f9e5e0de7ec3ecace6fa2c742290b909d41de36c7af4ec"
    end
  end

  on_linux do
    on_arm do
      # ARM Linux not yet supported — open an issue if you need it
      odie "keeply does not yet support Linux ARM"
    end
    on_intel do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-linux-x64"
      sha256 "1c02f7d29eab48c654cc3416a0a91e7ee75bc9d0d0f88295b2a560951fced4ba"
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
