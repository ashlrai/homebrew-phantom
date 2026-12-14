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
      url "https://github.com/ashlrai/phantom-secrets/releases/download/v0.8.13/phantom-aarch64-apple-darwin.tar.gz"
      sha256 "408a705fb65831d831885b5f30df1ecafefb215f89a8e7a5d9922651827c4343"
    end
    on_intel do
      url "https://github.com/ashlrai/phantom-secrets/releases/download/v0.8.13/phantom-x86_64-apple-darwin.tar.gz"
      sha256 "d7aea5c70c7021de1299c2324f42f3ba68fb2f5abf8b751ded6f71949dad181e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ashlrai/phantom-secrets/releases/download/v0.8.13/phantom-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73753b5109f5bf06a488c27bd5352236b3dd86f3debcfa3846c337cfc33cf680"
    end
    on_intel do
      url "https://github.com/ashlrai/phantom-secrets/releases/download/v0.8.13/phantom-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "309138371623160b0ff22afcccd5a1162e588fa1c1fef4d6454fb996353d5eec"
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
