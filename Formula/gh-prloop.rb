class GhPrloop < Formula
  desc "Post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer"
  homepage "https://github.com/junwen-lu/gh-prloop"
  version "0.11.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/junwen-lu/gh-prloop/releases/download/v0.11.1/darwin-arm64", using: :nounzip
      sha256 "3bb310541482e80d6f6f5a48efd9fa92da8d1b139b5825e9cceb0d2f9f377b8f"
    end
    on_intel do
      url "https://github.com/junwen-lu/gh-prloop/releases/download/v0.11.1/darwin-amd64", using: :nounzip
      sha256 "6aa62548842f5b831eec5edda34aebe571d6fdcd0100ebd3766ea40a0bfc377c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/junwen-lu/gh-prloop/releases/download/v0.11.1/linux-arm64", using: :nounzip
      sha256 "6108fb2d495c35a98de37d8bb56f52ccb7af49e3ff60e880bcfdafcdbbb96ff4"
    end
    on_intel do
      url "https://github.com/junwen-lu/gh-prloop/releases/download/v0.11.1/linux-amd64", using: :nounzip
      sha256 "9f688d5205a26cf74ec0dcb9fb096547d16a7f38cc6d5510ea1660b7082e3644"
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
