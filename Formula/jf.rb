# Written by jjforge's release workflow for v0.8.0. Edits here are lost.
class Jf < Formula
  desc "Command-line client for jjforge, a forge for Jujutsu repositories"
  homepage "https://jjforge-docs.nca-apprentices.dev"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nca-apprentices/jjforge/releases/download/v0.8.0/jf-aarch64-apple-darwin"
      sha256 "1cd2f395baa70375438a904a74552cf0114d774ad29fba2b2385f09ab6e7bb73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nca-apprentices/jjforge/releases/download/v0.8.0/jf-aarch64-unknown-linux-gnu"
      sha256 "3c891eea9f74bde9e8093f61c75bb81e1bf7dbd6a4e0269ecde9c77686166b27"
    end
    on_intel do
      url "https://github.com/nca-apprentices/jjforge/releases/download/v0.8.0/jf-x86_64-unknown-linux-gnu"
      sha256 "6407a2c4ac6ea53930b98ffcc571075ac97e77171dcf81a1d937214233c26652"
    end
  end

  conflicts_with "jfrog-cli", because: "both install a `jf` binary"

  def install
    bin.install Dir["jf-*"].first => "jf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jf --version")
  end
end
