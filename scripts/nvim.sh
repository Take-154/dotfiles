#!/bin/zsh

if (( $+command[nvim] )); then
    echo "nvim is not installed"
    exit 1
fi

mkdir -p ~/.config/nvim/pack/themes/start ~/.config/nvim/local/

ln -s ~/.dotfiles/nvim/init.lua ~/.config/nvim/init.lua

git clone https://github.com/Mofiqul/vscode.nvim \
    ~/.config/nvim/pack/themes/start/vscode.nvim

echo "local setting: ~/.config/nvim/local/"

