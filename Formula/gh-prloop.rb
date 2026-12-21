class GhPrloop < Formula
  desc "Post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer"
  homepage "https://github.com/751836594/gh-prloop"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.6.2/darwin-arm64", using: :nounzip
      sha256 "0af37081630bfef2ccb6bc36a4c1069985543036c026bd76c3cb16103b6c3311"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.6.2/darwin-amd64", using: :nounzip
      sha256 "8a6dba2e0c492e51f4afbabcd987685607fb931e34ea2021723feb51182f08f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.6.2/linux-arm64", using: :nounzip
      sha256 "5b7d08ae35c94008503d9afadd5ea7f23b3021aaf3ab1ef082bcf2bd5b35895d"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.6.2/linux-amd64", using: :nounzip
      sha256 "1c93817046626fdf8a78802db6a7989530b556c26ce8cb663cfe4f8a762f9ba8"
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
