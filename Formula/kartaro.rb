class Kartaro < Formula
  desc "Native kanban board shared by humans and AI agents, with MCP"
  homepage "https://github.com/toninho09/kartaro"
  url "https://github.com/toninho09/kartaro/releases/download/v0.4.0/kartaro-0.4.0-aarch64-apple-darwin.tar.gz"
  sha256 "e740cd31a34d66adb4e41da8f84c24b4f9c2b5c82c322458eb9dcfedce55c051"
  license any_of: ["MIT", "Apache-2.0"]

  # The release has a binary for macOS arm64 only. The source needs the beta channel of Rust.
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kartaro"
  end

  test do
    ENV["KARTARO_HOME"] = testpath/"data"
    assert_match version.to_s, shell_output("#{bin}/kartaro --version")
    system bin/"kartaro", "project", "add", "brew", "--no-link"
    system bin/"kartaro", "add", "Test the formula", "-p", "brew"
    assert_match "Test the formula", shell_output("#{bin}/kartaro list -p brew")
  end
end
