# Written by scripts/homebrew-formula.sh in the agentfellows repository.
class Fella < Formula
  desc "Open-source backend for agent apps"
  homepage "https://github.com/agentfellows/agentfellows"
  version "0.4.4"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.4/fella-v0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "366d8b101d4da6391ec0dba8578238e6dac4a98de060d678689a4b3af6ea8e89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.4/fella-v0.4.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "75bb943e30450128fa20f6615baffcfaf8cf070b467b72b5278cb1b0a069712b"
    end
    on_intel do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.4/fella-v0.4.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed0973e40ff20508b5e6c52127c56eb46b84ef7bdc66b763010ae776501c154d"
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
