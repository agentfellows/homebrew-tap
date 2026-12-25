# Written by scripts/homebrew-formula.sh in the agentfellows repository.
class Fella < Formula
  desc "Open-source backend for agent apps"
  homepage "https://github.com/agentfellows/agentfellows"
  version "0.4.5"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.5/fella-v0.4.5-aarch64-apple-darwin.tar.gz"
      sha256 "5ad9853ca9f5046d713d5a92a44c3aa9f38fb904daa0a86e0ceb4738732713ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.5/fella-v0.4.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a0b9a2cb124fafc675b406f82e7af7a53b1fc9e272aa9aac364634ba0c07a03"
    end
    on_intel do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.5/fella-v0.4.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e01554f4febc933e27c85a7db16710fd17bf90ad41eb59ea46b95606e069bcf2"
    end
  end

  def install
    bin.install "fella", "fella-server", "fella-broker", "fella-fs", "aw"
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
