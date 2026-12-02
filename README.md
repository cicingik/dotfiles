# Dotfiles
This is my personal configuration for code in terminal. Including wezterm, zsh, nvim and tmux.

[mise](https://mise.jdx.dev) manages everything here:

- `mise.toml` links each config into place (`[dotfiles]`), clones oh-my-zsh and the wezterm session manager (`[bootstrap.repos]`), and installs macOS-only Homebrew packages (`[bootstrap.packages]`).
- `config/mise/config.toml` becomes the global mise config at `~/.config/mise/config.toml`. Its `[tools]` table lists the CLI tools and language runtimes (neovim, lazygit, fd, ripgrep, node, python, go, kubectl, and the rest). It replaces nvm, pyenv, and gvm.

You also need a [Nerd Font](https://github.com/ryanoasis/nerd-fonts#font-installation). On macOS, bootstrap installs Hack Nerd Font.

## Installation

```bash
curl https://mise.run | sh
export PATH="$HOME/.local/bin:$PATH"

mkdir -p ~/personal && cd ~/personal
git clone https://github.com/cicingik/dotfiles.git
cd dotfiles

mise trust
mise bootstrap --dry-run   # preview
mise bootstrap             # clone repos, link dotfiles, install packages and tools
```

When a real file or directory already sits where a link should go, mise stops and lists it. Move it aside, or run `mise dot apply --force` to replace it.

## Day to day

```bash
mise dot status        # what is linked, what drifted
mise dot apply         # relink after adding an entry to [dotfiles]
mise install           # install tools after editing config/mise/config.toml
mise upgrade           # upgrade tools
```
