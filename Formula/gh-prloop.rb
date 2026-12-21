class GhPrloop < Formula
  desc "Post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer"
  homepage "https://github.com/751836594/gh-prloop"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.6.1/darwin-arm64", using: :nounzip
      sha256 "16922c1eba3f42c46d35898f19d1b28ece858522109afb35dbee7e06d6a41568"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.6.1/darwin-amd64", using: :nounzip
      sha256 "a32da16a47f6a2306e9be89d1f4448ed605e1e025a7209328d97fca1ff72843f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.6.1/linux-arm64", using: :nounzip
      sha256 "8f37750989f2e89e71a9ef19003af68db358f290d2eb3c557b8e05cd1f5f0b19"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.6.1/linux-amd64", using: :nounzip
      sha256 "e17ac94740141a355a8561df1d2387068a4808381f93a581dfeb6ffafcc176e4"
    end
  end

  def install
    binary = if OS.mac?
      Hardware::CPU.arm? ? "darwin-arm64" : "darwin-amd64"
    else
      Hardware::CPU.arm? ? "linux-arm64" : "linux-amd64"
    end
    bin.install binary => "gh-prloop"
    chmod 0755, bin/"gh-prloop"
    generate_completions_from_executable(bin/"gh-prloop", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gh-prloop version")
    assert_match "gh prloop", shell_output("#{bin}/gh-prloop help")
  end
end
