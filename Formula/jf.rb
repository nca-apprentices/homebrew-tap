# Written by jjforge's release workflow for v0.9.0. Edits here are lost.
class Jf < Formula
  desc "Command-line client for jjforge, a forge for Jujutsu repositories"
  homepage "https://jjforge-docs.nca-apprentices.dev"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nca-apprentices/jjforge/releases/download/v0.9.0/jf-aarch64-apple-darwin"
      sha256 "528adc233a4d349976f01d857270e861c60e3a8ab1fd23d2c838609878b79252"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nca-apprentices/jjforge/releases/download/v0.9.0/jf-aarch64-unknown-linux-gnu"
      sha256 "1fa3dbc3bb62a40946de5d46faf9fd69a7d98ed15aac6f73536ad02e9a8689b4"
    end
    on_intel do
      url "https://github.com/nca-apprentices/jjforge/releases/download/v0.9.0/jf-x86_64-unknown-linux-gnu"
      sha256 "19f9b1ae89afe253c7ae6f12d99b71a6ad3b49c434afb201222865e93ea24118"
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
