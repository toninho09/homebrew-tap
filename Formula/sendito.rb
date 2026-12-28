class Sendito < Formula
  desc "Terminal API client for HTTP, gRPC, WebSocket, SSE, MQTT and MCP"
  homepage "https://github.com/toninho09/sendito"
  url "https://github.com/toninho09/sendito/archive/refs/tags/v0.4.3.tar.gz"
  sha256 "1c6a8b9d942662d289ff02e6f894d275ea6e4a197d441791b036c30614d20565"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/toninho09/sendito.git", branch: "main"

    depends_on "rust" => :build
  end

  # macOS arm64 installs the binary of the GitHub release.
  # The other platforms build the source archive.
  on_macos do
    on_arm do
      url "https://github.com/toninho09/sendito/releases/download/v0.4.3/sendito-v0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "3bd4711bd3c8fb518d535097515d83177cbc8bfba7f1749a75ba13de2a5f4165"
    end
    on_intel do
      depends_on "rust" => :build
    end
  end

  on_linux do
    depends_on "rust" => :build
  end

  def install
    if File.exist?("Cargo.toml")
      system "cargo", "install", *std_cargo_args
    else
      bin.install "sendito"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sendito --version")
    system bin/"sendito", "init", "my-api"
    assert_path_exists testpath/"my-api/.sendito/collection.toml"
  end
end
