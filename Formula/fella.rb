# Written by scripts/homebrew-formula.sh in the agentfellows repository.
class Fella < Formula
  desc "Open-source backend for agent apps"
  homepage "https://github.com/agentfellows/agentfellows"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.1/fella-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "d1a34f592591535756fc50d4fcdb195174d51395e51028509a1f0867f73c25af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.1/fella-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25045584d4b3bd23fa861bd6ed2ff0fd2d833720d026840d8bfe7ce95a0f42af"
    end
    on_intel do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.1/fella-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a440345b294df0058c40fdab650ef4d8c66e63b8887e00f442280fbe651ae5bf"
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
