# Written by scripts/homebrew-formula.sh in the agentfellows repository.
class Fella < Formula
  desc "Open-source backend for agent apps"
  homepage "https://github.com/agentfellows/agentfellows"
  version "0.6.2"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.2/fella-v0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "d7169d07bf5434012942a231ece6f4d64564d0f7bccebecd2d32c8b753c95879"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.2/fella-v0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5149b3583a5b908c9f12f85ab87ce747e507d65a08cc92f5a4cc8886c8ee8081"
    end
    on_intel do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.2/fella-v0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf6ffc509962da1e70f0d9dbb3c878d2edc4458368c91f702e48905ddf8ee80d"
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
