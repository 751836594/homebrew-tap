class GhPrloop < Formula
  desc "Post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer"
  homepage "https://github.com/751836594/gh-prloop"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.8.0/darwin-arm64", using: :nounzip
      sha256 "236881aebf36f61e096f01755ed6470e67ffb378ac571b53224ea8eb46d0d171"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.8.0/darwin-amd64", using: :nounzip
      sha256 "307f4729f7161133791bf2b920a1390f6a4c4ba041f27729d6ae76dd0e9b549c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.8.0/linux-arm64", using: :nounzip
      sha256 "228ca4784fd89d405467f48e8d30e1ad8bd9993eeb5c27ff811db8c788ed462a"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.8.0/linux-amd64", using: :nounzip
      sha256 "d344d92f87455361b3c3f782adc69e0b9c652e325b5b13b80253a3035b1b3fa3"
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
