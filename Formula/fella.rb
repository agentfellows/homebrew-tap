# Written by scripts/homebrew-formula.sh in the agentfellows repository.
class Fella < Formula
  desc "Run AI agents for your application, on your own machine"
  homepage "https://github.com/agentfellows/agentfellows"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.0/fella-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "d792c7a15079f8c9e5e9a8c3a4071516b3a294623684b873d04fcb4103ad354c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.0/fella-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "29fe96440db8c4b540e9244b9d73b1e84e53e05d05cc408a339e4a3839268070"
    end
    on_intel do
      url "https://github.com/agentfellows/agentfellows/releases/download/v0.4.0/fella-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8823613883c40a6d22511728125652ee04794aeb2a5f126baeec3e0faffa2d6"
    end
  end

  def install
    bin.install "fella", "fella-server", "fella-broker", "fella-fs", "aw"
  end

  def caveats
    <<~EOS
      Docker must be running, and you need a model: Ollama, or an API key.

        fella init ~/my-desk
        fella up --foreground -c ~/my-desk/fella.toml
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fella version")
    # It finds the other programs, and writes a whole system.
    system bin/"fella", "init", testpath/"desk"
    assert_path_exists testpath/"desk/fella.toml"
  end
end
