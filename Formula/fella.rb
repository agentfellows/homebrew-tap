# Written by scripts/homebrew-formula.sh in the agentfellows repository.
class Fella < Formula
  desc "Open-source backend for agent apps"
  homepage "https://github.com/agentfellows/agentfellows"
  version "0.4.2"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.2/fella-v0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "3425ad5f136722d45cd6ad1ea7e3864ac33cc8ac577ff8cabdb8b5a0f3b4612a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.2/fella-v0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "460defcd59de03714eb1631e62100d9ee22085bfe4aa55e0be8c72ae9b0d1627"
    end
    on_intel do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.2/fella-v0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3678e6d79669537b7535f8a60d36438eb199aa14cb15cb6fc570d4d3b4478051"
    end
  end

  def install
    bin.install "fella", "fella-server", "fella-broker", "fella-fs", "aw"
  end

  def caveats
    <<~EOS
      Docker must be running, and you need a model: Ollama, or an API key.

        fella init ~/my-desk
        fella up --foreground -c ~/my-desk/fella.toml
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fella version")
    # It finds the other programs, and writes a whole system.
    system bin/"fella", "init", testpath/"desk"
    assert_path_exists testpath/"desk/fella.toml"
  end
end
