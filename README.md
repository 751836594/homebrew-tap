# junwen-lu/homebrew-tap

Official Homebrew tap for [`gh-prloop`](https://github.com/junwen-lu/gh-prloop) — post-PR triage, CI flake diagnosis, and coding-agent Markdown context packer.

## Install

```bash
brew install junwen-lu/tap/gh-prloop
```

Shell completions for `zsh`, `bash`, and `fish` are installed automatically.

## Upgrade

```bash
brew update && brew upgrade gh-prloop
```

## Formula Automation

`Formula/gh-prloop.rb` is automatically kept in sync with [`junwen-lu/gh-prloop` Releases](https://github.com/junwen-lu/gh-prloop/releases) via `.github/workflows/update-gh-prloop.yml` (dispatched on release and checked periodically on a 6-hour schedule).
