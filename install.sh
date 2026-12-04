#! /bin/bash

set -ex

# install deps first
pnpm add -g @biomejs/biome vscode-langservers-extracted pyright @tailwindcss/language-server typescript typescript-language-server cspell-lsp markdownlint-cli
paru -Sy --noconfirm --needed pnpm clang lua-language-server stylua ruff google-java-format checkstyle-bin fd

# I really don't care about existing shit
rm -rfv ~/.config/nvim ~/.local/share/nvim

mkdir -p ~/.config/nvim
tar --exclude '.git' \
	--exclude install.sh \
	--exclude README \
	--exclude preview.png \
	--exclude LICENSE.md \
	--exclude .gitignore \
	--exclude '*.log' \
	-cf - . | tar --verbose -C ~/.config/nvim -xf -
