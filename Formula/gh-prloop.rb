class GhPrloop < Formula
  desc "Post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer"
  homepage "https://github.com/751836594/gh-prloop"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.9.0/darwin-arm64", using: :nounzip
      sha256 "271c4ee0a688284c17b37907a368f29a772e50f19742efccbddb236e7ad6548c"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.9.0/darwin-amd64", using: :nounzip
      sha256 "e9a24e40025b7a6b509c5ff5a5e564af174f36edb1c44344bd6e81663347947a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.9.0/linux-arm64", using: :nounzip
      sha256 "800ac4fa5419f14c496e1a360590ed10be22ca3f29a0b49481803e4301ae85e5"
    end
    on_intel do
      url "https://github.com/751836594/gh-prloop/releases/download/v0.9.0/linux-amd64", using: :nounzip
      sha256 "c773c63dec1c3bbc06c792415560683b44ffd0c8a6d5089be33467fe47385698"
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
