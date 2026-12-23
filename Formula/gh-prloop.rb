class GhPrloop < Formula
  desc "Post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer"
  homepage "https://github.com/junwen-lu/gh-prloop"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/junwen-lu/gh-prloop/releases/download/v0.12.0/darwin-arm64", using: :nounzip
      sha256 "0332f604ed0bfe0925c1f949cc228cb1d0d4f8b758c3e2c6a5f7bdb364b00e31"
    end
    on_intel do
      url "https://github.com/junwen-lu/gh-prloop/releases/download/v0.12.0/darwin-amd64", using: :nounzip
      sha256 "a2458ff6c3287430606df11ab8524d25833d456e2dd883790dbb1a53a1835e6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/junwen-lu/gh-prloop/releases/download/v0.12.0/linux-arm64", using: :nounzip
      sha256 "7c3c473d861a9c4e165b0b8ac1b2c36eb06bdcf4986c0712cdcf64d99a1e3c74"
    end
    on_intel do
      url "https://github.com/junwen-lu/gh-prloop/releases/download/v0.12.0/linux-amd64", using: :nounzip
      sha256 "c9b2baf41e995a76466d0d90bbb040530dfa48f684c0f42f77b152af43e153dc"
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
