# Written by scripts/homebrew-formula.sh in the agentfellows repository.
class Fella < Formula
  desc "Open-source backend for agent apps"
  homepage "https://github.com/agentfellows/agentfellows"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.5.0/fella-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "d12eba48d2c3ce311b8d233ac552322f70ca6f7bd4ff66b6a2d93580efc75a99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.5.0/fella-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3fbdd7571a954a24172b99b4e5748544e938406337d09841c0fbdaec5f752ce4"
    end
    on_intel do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.5.0/fella-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f7559c9c285517ed15dee83d89917d603dcb81d79679a319d48697e2a12f8847"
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
