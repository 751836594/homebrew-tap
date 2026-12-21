# 751836594/homebrew-tap

Official Homebrew tap for [`gh-prloop`](https://github.com/751836594/gh-prloop) — post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer.

## Install

```bash
brew install 751836594/tap/gh-prloop
```

Shell completions for `zsh`, `bash`, and `fish` are installed automatically.

## Upgrade

```bash
brew update && brew upgrade gh-prloop
```

## Formula Automation

`Formula/gh-prloop.rb` is automatically kept in sync with [`751836594/gh-prloop` Releases](https://github.com/751836594/gh-prloop/releases) via `.github/workflows/update-gh-prloop.yml` (dispatched on release and checked periodically on a 6-hour schedule).
