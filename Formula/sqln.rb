class Sqln < Formula
  desc "Terminal database client with SQL consoles and a results grid"
  homepage "https://github.com/toninho09/sqln"
  url "https://github.com/toninho09/sqln/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "9f7e8f089a617128a90c39e91a2ba280cd8b17e93ed49d3b7f63741b55450365"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/toninho09/sqln.git", branch: "main"

    depends_on "cmake" => :build
    depends_on "rust" => :build
  end

  # librdkafka includes curl/curl.h even when curl support is off.
  uses_from_macos "curl" => :build

  # macOS arm64 installs the binary of the GitHub release.
  # The other platforms build the source archive.
  on_macos do
    on_arm do
      url "https://github.com/toninho09/sqln/releases/download/v0.7.0/sqln-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "b94fdf07f2cfd3fe08b6c843e980342e4e52ffb314a809c906d099e6f7b78a23"
    end
    on_intel do
      depends_on "cmake" => :build
      depends_on "rust" => :build
    end
  end

  on_linux do
    depends_on "cmake" => :build
    depends_on "rust" => :build
  end

  def install
    if File.exist?("Cargo.toml")
      # rdkafka builds its own OpenSSL (ssl-vendored), as the release binaries do.
      ENV.delete "OPENSSL_NO_VENDOR"
      system "cargo", "install", *std_cargo_args
    else
      bin.install "sqln"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sqln --version")
  end
end
