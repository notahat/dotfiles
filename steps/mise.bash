#!/bin/bash

# shellcheck source=../lib/dotfiles.bash
source "$(dirname "$0")/../lib/dotfiles.bash"

# On macOS, Homebrew has already installed mise. On Linux there's no Homebrew,
# so mise installs itself into ~/.local/bin, and gets a config of its own that
# carries the tools Homebrew would otherwise supply.
case $(uname -s) in
Darwin)
  link_file config/mise/config.toml ~/.config/mise/config.toml
  ;;
Linux)
  if ! command -v mise >/dev/null; then
    curl -fsSL https://mise.run | sh
  fi
  link_file config/mise/linux.toml ~/.config/mise/config.toml
  ;;
esac

mise install
