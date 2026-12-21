class GhPrloop < Formula
  desc "Post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer"
  homepage "https://github.com/751836594/gh-prloop"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.6.0/darwin-arm64", using: :nounzip
      sha256 "fe4604336d65485cc8774df7b4e25335ca1ecde3f2758dc1a2b9a833ff488e77"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.6.0/darwin-amd64", using: :nounzip
      sha256 "a8baea559d6b403aad3a6e6a9b13c3e19a5b7df9417a96da241dfdd125372548"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.6.0/linux-arm64", using: :nounzip
      sha256 "69da91a50d165457d62af76d357d764489bc8668c0e715801d5807a0add49b60"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.6.0/linux-amd64", using: :nounzip
      sha256 "bc4fde9df1903a4bda15d2e6edf50d7ca8b9d7e2250f0d0f19c1a430482ec1e5"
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
