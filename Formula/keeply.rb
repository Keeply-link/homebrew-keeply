# typed: false
# frozen_string_literal: true

class Keeply < Formula
  desc "CLI for Keeply — read, save, and manage your bookmarks from the terminal"
  homepage "https://keeply.tools"
  version "1.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-macos-arm64"
      sha256 "a94abdc0b11bab5ab759d5a89ca911b875bfa23c069e58a7081904e8c2e85a85"
    end
    on_intel do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-macos-x64"
      sha256 "913281b53f43f553ca1709c495260fec84bf7143dde4ac40307c2fea57af6b67"
    end
  end

  on_linux do
    on_arm do
      # ARM Linux not yet supported — open an issue if you need it
      odie "keeply does not yet support Linux ARM"
    end
    on_intel do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-linux-x64"
      sha256 "5909cabb54b24ffc8d514d769ea6cc18c7fdd4c6fd5320ceb4a9b49170d345fe"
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
