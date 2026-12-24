## dotfiles

Dotfiles for my macos setup.

![](./term.png)

- Terminal: Rex using zsh with [starship](https://starship.rs/) and [color-ls](https://github.com/athityakumar/colorls)
- Editor: [neovim](https://neovim.io/) with the built-in netrw file tree
- Tools: [mise](https://mise.jdx.dev/), [zoxide](https://github.com/ajeetdsouza/zoxide), [stow](https://www.gnu.org/software/stow/)

## Installation

```bash
./install.sh
```

The installer links shared settings into your home directory. It preserves
existing files and reports conflicts. Edit the files in this checkout to
change shared preferences. Run the installer again to apply package changes.

Keep machine-specific settings outside the checkout. Use `~/.zshenv.local`
for all Zsh sessions, `~/.zshrc.local` for interactive shells and
`~/.gitconfig.local` for Git identity, signing and credential helpers.
GitHub CLI manages its own `~/.config/gh/hosts.yml`.

## Neovim

Neovim 0.12+ uses its bundled Catppuccin theme (Mocha for dark terminals,
Latte for light). On first launch, Neovim's built-in package manager installs
netrw.nvim and nvim-web-devicons at the revisions in
[`nvim-pack-lock.json`](.config/nvim/nvim-pack-lock.json). If icons appear
as boxes, select Hack Nerd Font Mono in your terminal.

Run `nvim .` to browse a project or `nvim path/to/file` to start editing.
Press Enter on a folder to expand it or on a file to open it on the right.
In normal mode, Ctrl-H focuses the tree, Ctrl-L focuses the editor and Ctrl-N
toggles the sidebar. Use `:wqa` to save and quit or `:qa` to quit with no
unsaved changes.
