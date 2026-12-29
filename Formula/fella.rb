# Written by scripts/homebrew-formula.sh in the agentfellows repository.
class Fella < Formula
  desc "Open-source backend for agent apps"
  homepage "https://github.com/agentfellows/agentfellows"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.0/fella-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "61736ceb3d1be25f9151b654f1f1323c3fe12739858a5c416b8ace1855d419e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.0/fella-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "faf4b7dd2a045baa70150df9ccf6baafc489b61a5777776bcbb784eecce1fa69"
    end
    on_intel do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.0/fella-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e664070e6eb6a35ee8e782f8060725336208d752ce15a0496bf60ea661cf310"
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
