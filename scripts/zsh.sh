#!/bin/zsh

if (( $+command[zsh] )); then
    echo "zsh is not installed"
    exit 1
fi

mkdir -p ~/.zsh/config

ln -s ~/.dotfiles/zsh/zshrc ~/.zshrc

git clone https://github.com/sindresorhus/pure.git \
    ~/.zsh/pure

git clone https://github.com/zsh-users/zsh-autosuggestions \
    ~/.zsh/zsh-autosuggestions

git clone https://github.com/zsh-users/zsh-syntax-highlighting.git \
    ~/.zsh/zsh-syntax-highlighting

echo "local setting: ~/.zsh/config/"

