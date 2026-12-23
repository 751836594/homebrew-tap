#!/usr/bin/env python3
"""Update Formula/gh-prloop.rb from a GitHub Release of junwen-lu/gh-prloop."""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import pathlib
import re
import sys
import urllib.request

SOURCE_REPO = "junwen-lu/gh-prloop"
SEMVER_RE = re.compile(r"^v?(\d+\.\d+\.\d+)$")
ASSETS = ("darwin-arm64", "darwin-amd64", "linux-arm64", "linux-amd64")


def github_headers() -> dict[str, str]:
    headers = {
        "Accept": "application/vnd.github+json",
        "User-Agent": "junwen-lu-homebrew-tap-updater",
    }
    token = os.environ.get("GH_TOKEN") or os.environ.get("GITHUB_TOKEN")
    if token:
        headers["Authorization"] = f"Bearer {token}"
    return headers


def fetch_json(url: str) -> dict:
    req = urllib.request.Request(url, headers=github_headers())
    with urllib.request.urlopen(req, timeout=30) as resp:
        return json.loads(resp.read().decode("utf-8"))


def sha256_url(url: str) -> str:
    req = urllib.request.Request(url, headers={"User-Agent": "junwen-lu-homebrew-tap-updater"})
    digest = hashlib.sha256()
    with urllib.request.urlopen(req, timeout=120) as resp:
        while True:
            chunk = resp.read(65536)
            if not chunk:
                break
            digest.update(chunk)
    return digest.hexdigest()


def resolve_release(raw_version: str | None) -> tuple[str, dict[str, str]]:
    if raw_version:
        m = SEMVER_RE.match(raw_version.strip())
        if not m:
            raise ValueError(f"invalid semantic version: {raw_version!r}")
        tag = f"v{m.group(1)}"
        rel = fetch_json(f"https://api.github.com/repos/{SOURCE_REPO}/releases/tags/{tag}")
    else:
        rel = fetch_json(f"https://api.github.com/repos/{SOURCE_REPO}/releases/latest")
        tag = rel["tag_name"]
        if not SEMVER_RE.match(tag):
            raise ValueError(f"latest release tag is not stable semver: {tag!r}")

    urls = {a["name"]: a["browser_download_url"] for a in rel.get("assets", [])}
    missing = [name for name in ASSETS if name not in urls]
    if missing:
        raise RuntimeError(f"release {tag} missing required assets: {missing}")

    hashes = {name: sha256_url(urls[name]) for name in ASSETS}
    return tag.lstrip("v"), hashes


def render_formula(version: str, hashes: dict[str, str]) -> str:
    tag = f"v{version}"
    base = f"https://github.com/{SOURCE_REPO}/releases/download/{tag}"
    return f"""class GhPrloop < Formula
  desc "Post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer"
  homepage "https://github.com/{SOURCE_REPO}"
  version "{version}"
  license "MIT"

  on_macos do
    on_arm do
      url "{base}/darwin-arm64", using: :nounzip
      sha256 "{hashes["darwin-arm64"]}"
    end
    on_intel do
      url "{base}/darwin-amd64", using: :nounzip
      sha256 "{hashes["darwin-amd64"]}"
    end
  end

  on_linux do
    on_arm do
      url "{base}/linux-arm64", using: :nounzip
      sha256 "{hashes["linux-arm64"]}"
    end
    on_intel do
      url "{base}/linux-amd64", using: :nounzip
      sha256 "{hashes["linux-amd64"]}"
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
    assert_match version.to_s, shell_output("#{{bin}}/gh-prloop version")
    assert_match "gh prloop", shell_output("#{{bin}}/gh-prloop help")
  end
end
"""


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Sync Formula/gh-prloop.rb with GitHub Releases")
    parser.add_argument("--version", help="Release tag or semver (defaults to latest release)")
    parser.add_argument(
        "--output",
        type=pathlib.Path,
        default=pathlib.Path(__file__).resolve().parent.parent / "Formula" / "gh-prloop.rb",
        help="Output formula path",
    )
    args = parser.parse_args(argv)

    version, hashes = resolve_release(args.version)
    rendered = render_formula(version, hashes)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    previous = args.output.read_text(encoding="utf-8") if args.output.exists() else ""
    if rendered == previous:
        print(f"Formula/gh-prloop.rb already up to date (v{version}).")
        return 0
    args.output.write_text(rendered, encoding="utf-8")
    print(f"Updated {args.output} to v{version}.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
