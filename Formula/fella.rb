# Written by scripts/homebrew-formula.sh in the agentfellows repository.
class Fella < Formula
  desc "Open-source backend for agent apps"
  homepage "https://github.com/agentfellows/agentfellows"
  version "0.4.3"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.3/fella-v0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "663b7c25293caca7411830813865674669433c61d76856a75b7ec470ba07e287"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.3/fella-v0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c0ece880bfe98f5e191e2f2fb1b06a329bd85341e3d7ed48439f79a008f956d"
    end
    on_intel do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.3/fella-v0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "846cbe66b51ab5b0e43d9f1e21df69137af7fc485f40826c443e2287faab9a78"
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
