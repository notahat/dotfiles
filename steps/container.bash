#!/bin/bash

# shellcheck source=../lib/dotfiles.bash
source "$(dirname "$0")/../lib/dotfiles.bash"

link_file config/container/config.toml ~/.config/container/config.toml

if ! container system dns ls | grep -qx test; then
    sudo container system dns create test
fi
