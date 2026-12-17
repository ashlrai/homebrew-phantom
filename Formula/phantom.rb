# frozen_string_literal: true

# Phantom — Homebrew formula
#
# This formula lives in the ashlrai/homebrew-phantom tap repo.
# It is mirrored here in the main repo so changes can be reviewed
# alongside the code that produces the binaries it downloads.
#
# Updates are reviewed and applied manually after the exact release archives
# and checksums are published. The current release workflow does not open a tap
# pull request automatically.

class Phantom < Formula
  desc "Reduce API-key exposure when working with AI coding agents"
  homepage "https://phm.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ashlrai/phantom-secrets/releases/download/v0.8.24/phantom-aarch64-apple-darwin.tar.gz"
      sha256 "da1c66bb60b37d79f4953629f4ca7eec31d8596121b0caeb8aebf89be714992f"
    end
    on_intel do
      url "https://github.com/ashlrai/phantom-secrets/releases/download/v0.8.24/phantom-x86_64-apple-darwin.tar.gz"
      sha256 "d1db6c7b1f0291aae9bb2ac0f1643f299d3b5257c88d40b819a33ca7dc04fb00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ashlrai/phantom-secrets/releases/download/v0.8.24/phantom-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "744c1cf760ae68eee8f9ae24f87651b639f9aa125ddbad9f1998ce7ae8d4dfcd"
    end
    on_intel do
      url "https://github.com/ashlrai/phantom-secrets/releases/download/v0.8.24/phantom-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e19e68fdc67d4e03cf33dfc265ad87c9acf9962329088c5fa089104607bae307"
    end
  end

  def install
    bin.install "phantom"
    bin.install "phantom-mcp"
  end

  test do
    assert_match "phantom #{version}", shell_output("#{bin}/phantom --version")
    assert_match "phantom-mcp #{version}", shell_output("#{bin}/phantom-mcp --version")
  end
end
