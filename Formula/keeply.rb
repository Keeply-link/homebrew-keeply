# typed: false
# frozen_string_literal: true

class Keeply < Formula
  desc "CLI for Keeply — read, save, and manage your bookmarks from the terminal"
  homepage "https://keeply.tools"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-macos-arm64"
      sha256 "e983b156ad4361b0ef52d8dae6c53ab3b32fde6d22cf28b39840a7dd1975e388"
    end
    on_intel do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-macos-x64"
      sha256 "8e42e0eed1405dfaec52ec1bf713f324c56c7b87bae2417cdfcfd6918ab1137c"
    end
  end

  on_linux do
    on_arm do
      # ARM Linux not yet supported — open an issue if you need it
      odie "keeply does not yet support Linux ARM"
    end
    on_intel do
      url "https://github.com/keeply-link/keeply-cli/releases/download/v#{version}/keeply-linux-x64"
      sha256 "7c6d3b6f81e7508d51b0df6b393940fcbffd506b99a5e918370c69b852f8003d"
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
    assert_match "1.0.0", shell_output("#{bin}/keeply --version")
  end
end
