# Written by scripts/homebrew-formula.sh in the agentfellows repository.
class Fella < Formula
  desc "Open-source backend for agent apps"
  homepage "https://github.com/agentfellows/agentfellows"
  version "0.6.4"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.4/fella-v0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "aeb5db4ff14f6627c160f02a2407db935a27035a784c2e4515d844299485ec5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.4/fella-v0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "326e94f02d0a45033f5e1d55a3e2efc8657523609fac0a79537c2b263e193339"
    end
    on_intel do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.4/fella-v0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "951ee2358736be53b15433fc6626f58c24fd8ed450ac5d5a10b6952d45e66508"
    end
  end

  def install
    bin.install "fella", "fella-server", "fella-broker", "fella-fs", "aw"
    doc.install "LICENSE", "NOTICE", "THIRD-PARTY-LICENSES"
  end

  def caveats
    <<~EOS
      fella is installed. To make your first system and start it, follow
      the quickstart from its second step:

        https://agentfellows.dev/docs/quickstart.html#2-make-a-system
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fella version")
    # It finds the other programs, and writes a whole system.
    system bin/"fella", "init", testpath/"desk"
    assert_path_exists testpath/"desk/fella.toml"
  end
end
