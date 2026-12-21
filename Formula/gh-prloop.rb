class GhPrloop < Formula
  desc "Post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer"
  homepage "https://github.com/751836594/gh-prloop"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.7.0/darwin-arm64", using: :nounzip
      sha256 "cd269cf1a47e982f693385b1443059643bfaa43589a25b1fc32ac78d0270b25f"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.7.0/darwin-amd64", using: :nounzip
      sha256 "3598fed03f33aa9ada4084bd74548e2d6041966c73cf97423f26439621560d60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.7.0/linux-arm64", using: :nounzip
      sha256 "0955690176d662d292c634bb654a0bec52dc20a4de232e0800a8d13050d54541"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.7.0/linux-amd64", using: :nounzip
      sha256 "49c983a72200c60f0967051e7635e8233d57f8e8bd6dd14400b9b1ca02310a73"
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
