class GhPrloop < Formula
  desc "Post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer"
  homepage "https://github.com/751836594/gh-prloop"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.10.0/darwin-arm64", using: :nounzip
      sha256 "be3527d12e4122d61239c304b86d025b6a222bf37c400668ffdac304850c7fc0"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.10.0/darwin-amd64", using: :nounzip
      sha256 "2b8e4c868f733866dada0ddb86bc6e5e1ab7e59bd39ab869eb92c74ac04410ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.10.0/linux-arm64", using: :nounzip
      sha256 "75898f7eba4434379e7add884d6b2cba50f0b0349e304aba3d9576eab0cec5c0"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.10.0/linux-amd64", using: :nounzip
      sha256 "92c19ef971cc69c117a188d515d43c5a33d11ad0dfb1b0016b9eb69e9233e895"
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
