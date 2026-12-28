# Dotfiles

Portable shell, Ghostty, and Neovim configuration for Manjaro Linux and macOS.

## Required Tools

- Neovim 0.11 or newer
- Git
- LazyGit
- Node.js
- pnpm
- ripgrep and fd, used by LazyVim's search and picker features
- A C compiler, `make`, `curl`, and `unzip` for Treesitter and Mason-managed tools

A Nerd Font is recommended for the icons in LazyVim's interface.

On macOS, these tools can be installed with Homebrew:

```sh
brew install neovim git node pnpm ripgrep fd
```

On Manjaro, install the equivalent packages with pacman:

```sh
sudo pacman -S neovim git nodejs npm pnpm ripgrep fd base-devel curl unzip
```

## Install

Clone this repository, then run the installer from the checkout:

```sh
git clone <repository-url> ~/dotfiles
cd ~/dotfiles
./install.sh
```

The installer links the tracked Neovim config to `~/.config/nvim`. An existing Neovim config directory is moved to a timestamped backup first. On first launch, LazyVim and its plugins are installed automatically. Its TypeScript, Ansible, JSON, and YAML extras provide language-server and syntax support; Mason installs the configured language tools.

## TypeScript Tooling

Oxfmt formatting and Oxlint diagnostics use project-local executables. In a JavaScript or TypeScript project, add them with pnpm:

```sh
pnpm add -D oxfmt oxlint
```

The Neovim config detects these binaries under the project's `node_modules/.bin`. Legacy CoC, TSLint, Prettier, and ESLint configuration is not required.

## Kotlin

Kotlin support uses [kotlin.nvim](https://github.com/AlexandrosAlexiou/kotlin.nvim) and requires Neovim 0.11 or newer. Open Neovim and run `:MasonInstall kotlin-lsp` once to install JetBrains' Kotlin language server. Kotlin projects that use Gradle or Maven also need a JDK for project builds and imports.
