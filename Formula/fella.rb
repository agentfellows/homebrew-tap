# Written by scripts/homebrew-formula.sh in the agentfellows repository.
class Fella < Formula
  desc "Open-source backend for agent apps"
  homepage "https://github.com/agentfellows/agentfellows"
  version "0.6.5"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.5/fella-v0.6.5-aarch64-apple-darwin.tar.gz"
      sha256 "51bb8465012dcef254da513048fbf2c83269eddb92076c74565915aebba5c561"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.5/fella-v0.6.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d7332df087713873a93b2ea39c796aedf31290e4400f0856d56b562d3a1fc8e9"
    end
    on_intel do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.5/fella-v0.6.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d9f9b7d32f50903da8dc5afff4dc48e662349c15a78dea129add2406011077e"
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
