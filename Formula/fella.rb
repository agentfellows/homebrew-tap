# Written by scripts/homebrew-formula.sh in the agentfellows repository.
class Fella < Formula
  desc "Open-source backend for agent apps"
  homepage "https://github.com/agentfellows/agentfellows"
  version "0.6.3"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.3/fella-v0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "559823977eca7aa46c3cb3f247ad982d7231e2695c559d9bb1119c6a39fa32da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.3/fella-v0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5136782de8794e827609ec5b66c03a3184cf880c68975e932a02c1ed5514ca42"
    end
    on_intel do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.6.3/fella-v0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2636d0a4aa03e5b52b854d100ac069bfc6b2137972948485c91f27c43a12df89"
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
