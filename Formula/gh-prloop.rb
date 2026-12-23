class GhPrloop < Formula
  desc "Post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer"
  homepage "https://github.com/751836594/gh-prloop"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.11.0/darwin-arm64", using: :nounzip
      sha256 "cceccd4029a13c4ad0623c6f2793d1fe9aa0e498ee8e38ccb4c5e8f252e9386c"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.11.0/darwin-amd64", using: :nounzip
      sha256 "88297c1b6bb7d259a9ecfd9e3917b4495e795a69567b2915aa2544152d616cb9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.11.0/linux-arm64", using: :nounzip
      sha256 "a4c9d9eecabfdbf7f9a32392aee1ce1b8ca8c234ca58ce8d354456f854327855"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.11.0/linux-amd64", using: :nounzip
      sha256 "4685ae227dc0ab3dda2322022eeefc9eb66687b59c34d95615c38b24506f38ab"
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
