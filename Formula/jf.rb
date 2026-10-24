# Written by jjforge's release workflow for v0.7.0. Edits here are lost.
class Jf < Formula
  desc "Command-line client for jjforge, a forge for Jujutsu repositories"
  homepage "https://jjforge-docs.nca-apprentices.dev"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nca-apprentices/jjforge/releases/download/v0.7.0/jf-aarch64-apple-darwin"
      sha256 "b34737d8971d13da01d265781367c49eae2769c14f3c8162991aa5ddfcf417bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nca-apprentices/jjforge/releases/download/v0.7.0/jf-aarch64-unknown-linux-gnu"
      sha256 "d5c1e1263138abb89420d66cd96c6f523f380f740b5c613098ff2b11366f061c"
    end
    on_intel do
      url "https://github.com/nca-apprentices/jjforge/releases/download/v0.7.0/jf-x86_64-unknown-linux-gnu"
      sha256 "180fcbed9c070917e7b7c4b3b48b577cee4116029dd48f347f7c5c044d9bab45"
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
