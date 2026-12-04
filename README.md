# dotfiles for macOS

## Requirements

- macOS Catalina (10.15) (or higher)
- `xcode-select --install`

## Initial setup

### git clone

`git clone https://github.com/hosht/dotfiles $HOME/works/src/github.com/hosht/dotfiles`

## mise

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
- Machine-specific template variables (`[vars]`) can be overridden in
  `~/.config/mise/config.local.toml`, e.g.

  ```toml
  [vars]
  colima_cpu = 8
  ghostty_font_size = 14
  ```

### homebrew

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"`
brew bundle --global
```

## TODO

- [ ] Safari Preferences
- [ ] Key config: Caps Lock -> Left Ctrl
- [ ] Hide battery status in menu bar
- [ ] System Preferences -> Software Update -> Enable Install app updates from App Store
- [ ] Do Not Disturb
- [ ] Night Shift
- [ ] Disable auto correct with Kotoeri
