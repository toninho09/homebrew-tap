class Kartaro < Formula
  desc "Native kanban board shared by humans and AI agents, with MCP"
  homepage "https://github.com/toninho09/kartaro"
  url "https://github.com/toninho09/kartaro/releases/download/v0.5.0/kartaro-0.5.0-aarch64-apple-darwin.tar.gz"
  sha256 "3a1ad30aec6e8954e0bbba74e2191917112aef9bfe4bcd08094d8f2533cd99b4"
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
