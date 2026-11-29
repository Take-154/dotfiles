#!/bin/zsh

if (( $+command[tmux] )); then
    echo "tmux is not installed"
    exit 1
fi

mkdir -p ~/.config/tmux

ln -s ~/.dotfiles/tmux/tmux.conf ~/.config/tmux/tmux.conf

echo "local setting: ~/.config/tmux/local.conf"

