class Kartaro < Formula
  desc "Native kanban board shared by humans and AI agents, with MCP"
  homepage "https://github.com/toninho09/kartaro"
  url "https://github.com/toninho09/kartaro/releases/download/v0.2.0/kartaro-0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "c01f4ee40984727ee3ca0d4313c3b2aa65e4ef9769038da9003f33ccfeaec0d8"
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
