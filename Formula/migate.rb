class Migate < Formula
  desc "Offline release gate for database migrations"
  homepage "https://github.com/medazizktata/migate"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/medazizktata/migate/releases/download/v0.3.0/migate-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "b6bca1b7169b8b9e81adb54883cfd4947c8ba9d20a58b1444ba118748530f2c4"
    end
    on_intel do
      url "https://github.com/medazizktata/migate/releases/download/v0.3.0/migate-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "1206935e79366e4502d19a6e14bbc1573d394bfb07bd70b310df11e62fd0b22c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/medazizktata/migate/releases/download/v0.3.0/migate-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "606590e83d8b4c48fe4179f2b5308714639fc3b2334b18a758a5e5e459c087ce"
    end
    on_intel do
      url "https://github.com/medazizktata/migate/releases/download/v0.3.0/migate-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3ddf3c4795becf68b1ddce15856708f4748ee61325eb8276bbe981b40f853528"
    end
  end

  def install
    bin.install "migate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/migate --version")
  end
end
