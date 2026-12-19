# Written by scripts/homebrew-formula.sh in the agentfellows repository.
class Fella < Formula
  desc "Open-source backend for agent apps"
  homepage "https://github.com/agentfellows/agentfellows"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.1/fella-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "e200f4a257133edd7bbad2bf57f0d47e9669f839b6ce590cdacf17df06c6184b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.1/fella-v0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46781170320f5f896ed103237fe874a602b457fad7777e428bd7131eeeaf6938"
    end
    on_intel do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.1/fella-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "972e81f378046723881dcbd596ed79d4f92322b5e5e44437c92320b21cb83e58"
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
