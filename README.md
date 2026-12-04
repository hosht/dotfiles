# dotfiles for macOS

## Requirements

- Apple Silicon Mac
- An administrator account (Homebrew installation and `/etc/zshenv` need sudo)
- `xcode-select --install`

## Initial setup

### git clone

`git clone https://github.com/hosht/dotfiles $HOME/works/src/github.com/hosht/dotfiles`

### zsh

zsh reads its config from `~/.config/zsh`. Tell it with `/etc/zshenv`:

```
echo 'export ZDOTDIR=$HOME/.config/zsh' | sudo tee /etc/zshenv
```

### homebrew

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew bundle --global
```

### mise

```
/bin/bash -c "$HOME/works/src/github.com/hosht/dotfiles/scripts/mise-installer.sh"
cd $HOME/works/src/github.com/hosht/dotfiles
$HOME/.local/bin/mise trust .config/mise/config.toml
$HOME/.local/bin/mise bootstrap
```

`mise bootstrap` creates the XDG base directories, deploys the dotfiles
declared in `[dotfiles]` of `.config/mise/config.toml`, and installs tools.

- Preview: `mise bootstrap --dry-run` / `mise dot diff`
- Dotfiles only: `mise dot apply` (add `--force` to replace existing real files)
- Upgrade tools: `mise outdated --bump`, then `mise upgrade --bump`

## Machine-local files

Not tracked in this repository.

- `~/.config/mise/config.local.toml`: override `[vars]`, e.g.

  ```toml
  [vars]
  colima_cpu = 8
  ghostty_font_size = 14
  ```

- `~/.config/git/conf.d/work`: `includeIf` entries that apply `config_work` to work repositories
- `~/.config/zsh/.zshrc.local`: sourced at the end of `.zshrc`

## TODO

- [ ] Safari Preferences
- [ ] Key config: Caps Lock -> Left Ctrl
- [ ] Hide battery status in menu bar
- [ ] System Settings -> Software Update -> Enable Install app updates from App Store
- [ ] Do Not Disturb
- [ ] Night Shift
- [ ] Disable auto correct with Kotoeri
