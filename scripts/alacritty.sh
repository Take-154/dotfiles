#!/bin/zsh

if (( $+command[alacritty] )); then
    echo "alacritty is not installed"
    exit 1
fi

mkdir -p ~/.config/alacritty/theme

ln -s ~/.dotfiles/alacritty/alacritty.toml ~/.config/alacritty/alacritty.toml
ln -s ~/.dotfiles/alacritty/common.toml ~/.config/alacritty/common.toml
ln -s ~/.dotfiles/alacritty/keybindings.toml ~/.config/alacritty/keybindings.toml

echo "theme: ~/.config/alacritty/theme.toml"
echo "local setting: ~/.config/alacritty/local.toml"

