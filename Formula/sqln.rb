class Sqln < Formula
  desc "Terminal database client with SQL consoles and a results grid"
  homepage "https://github.com/toninho09/sqln"
  url "https://github.com/toninho09/sqln/archive/refs/tags/v0.7.1.tar.gz"
  sha256 "df3e1f710d914daf338358999528c0df3d2a0e4ffcf8e4cb3cf0dc405e138aae"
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
      url "https://github.com/toninho09/sqln/releases/download/v0.7.1/sqln-0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "4acecaff223d033593ddf6cc9f426794ccbea6069ab95d9cb619b4aff35a83e7"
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
