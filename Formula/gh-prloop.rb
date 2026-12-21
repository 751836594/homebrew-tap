class GhPrloop < Formula
  desc "Post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer"
  homepage "https://github.com/751836594/gh-prloop"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.7.1/darwin-arm64", using: :nounzip
      sha256 "421fe5101612aea0bdcd87295c6b25ea7d886c0d3b60420dd1d7b5d20314f7e2"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.7.1/darwin-amd64", using: :nounzip
      sha256 "bace275a3b5fb21c5d03d08a051c5d5074f262f4cad7b22e414353d280344a38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.7.1/linux-arm64", using: :nounzip
      sha256 "7aad1bd074d164d0c55f1e2236e332ad269fe3033f44efb2e2539966c465758a"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.7.1/linux-amd64", using: :nounzip
      sha256 "b61762b191999f3e97e66ef319bc0e30b6124fefa22473978dbb6fbc8bccb5b3"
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
