#!/bin/sh
set -eu

DOTFILES_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
BACKUP_TIMESTAMP=$(date +%Y%m%d%H%M%S)

backup_path() {
	backup_source=$1
	backup_target="$backup_source.backup.$BACKUP_TIMESTAMP"
	backup_suffix=0
	while [ -e "$backup_target" ] || [ -L "$backup_target" ]; do
		backup_suffix=$((backup_suffix + 1))
		backup_target="$backup_source.backup.$BACKUP_TIMESTAMP.$backup_suffix"
	done
	mv "$backup_source" "$backup_target"
	printf 'Moved existing path to %s\n' "$backup_target"
}

link_dotfile() {
	link_source=$1
	link_target=$2
	if [ -L "$link_target" ] && [ "$(readlink "$link_target")" = "$link_source" ]; then
		return
	fi
	if [ -e "$link_target" ] || [ -L "$link_target" ]; then
		backup_path "$link_target"
	fi
	ln -s "$link_source" "$link_target"
}

ensure_repo() {
	repo_url=$1
	repo_path=$2
	if [ -e "$repo_path/.git" ]; then
		return
	fi
	if [ -e "$repo_path" ] || [ -L "$repo_path" ]; then
		backup_path "$repo_path"
	fi
	git clone --depth=1 "$repo_url" "$repo_path"
}

# https://ohmyz.sh/#install
if [ ! -d "$HOME/.oh-my-zsh" ]; then
	ZSH= sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

mkdir -p "$HOME/.oh-my-zsh/custom/themes" "$HOME/.oh-my-zsh/custom/plugins"
ensure_repo https://github.com/spaceship-prompt/spaceship-prompt.git "$HOME/.oh-my-zsh/custom/themes/spaceship-prompt"
link_dotfile "$HOME/.oh-my-zsh/custom/themes/spaceship-prompt/spaceship.zsh-theme" "$HOME/.oh-my-zsh/custom/themes/spaceship.zsh-theme"

ensure_repo https://github.com/zsh-users/zsh-autosuggestions.git "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions"

echo "Creating symlink to zshrc, bash_profile, bash_alias and bashrc in home directory."
link_dotfile "$DOTFILES_DIR/zshrc" "$HOME/.zshrc"
link_dotfile "$DOTFILES_DIR/aliases" "$HOME/.aliases"
link_dotfile "$DOTFILES_DIR/bash_profile" "$HOME/.bash_profile"
link_dotfile "$DOTFILES_DIR/bashrc" "$HOME/.bashrc"

NVIM_CONFIG="$HOME/.config/nvim"
mkdir -p "$HOME/.config"
link_dotfile "$DOTFILES_DIR/nvim" "$NVIM_CONFIG"

mkdir -p "$HOME/.config/ghostty"
link_dotfile "$DOTFILES_DIR/config.ghostty" "$HOME/.config/ghostty/config"

