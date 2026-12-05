class Migate < Formula
  desc "Offline release gate for database migrations"
  homepage "https://github.com/medazizktata/migate"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/medazizktata/migate/releases/download/v0.2.0/migate-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "ab75bc00156af6a01b34391f543ae512bfe6106caa4bdf5e1e028ef2c3ec5e13"
    end
    on_intel do
      url "https://github.com/medazizktata/migate/releases/download/v0.2.0/migate-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "b007e065f445d6b334d2f6002d8813a75372e6ba3d45a591602c66f96f98e683"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/medazizktata/migate/releases/download/v0.2.0/migate-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "94aead00a1d38a3ce80210943a69c4624b36ea2598e9250cd1637edb5572dd87"
    end
    on_intel do
      url "https://github.com/medazizktata/migate/releases/download/v0.2.0/migate-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c8937b99e12f2e83331b38a680a94ebed150b7292898645a8c62ea9dea30bf6f"
    end
  end

  def install
    bin.install "migate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/migate --version")
  end
end
