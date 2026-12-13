# dotfiles

Personal desktop configuration: bash, starship, fastfetch, micro, nano, Hyprland
and the charawc compositor theme.

## Contents

| Path | Installs to |
| --- | --- |
| `bash/bashrc` | `~/.bashrc` |
| `bash/bash_profile` | `~/.bash_profile` |
| `nanorc` | `~/.nanorc` |
| `config/starship.toml` | `~/.config/starship.toml` |
| `config/fastfetch/config.jsonc` | `~/.config/fastfetch/config.jsonc` |
| `config/micro/settings.json` | `~/.config/micro/settings.json` |
| `config/nano/boxedlang.nanorc` | `~/.config/nano/boxedlang.nanorc` |
| `config/hypr/hyprland.lua` | `~/.config/hypr/hyprland.lua` |
| `config/charawc/` | `~/.config/charawc/` |

## Install

```sh
git clone <this repo> ~/Projects/dotfiles
cd ~/Projects/dotfiles
./install.sh --dry-run   # preview
./install.sh             # symlink into $HOME
```

Existing files are moved to `<name>.bak-<timestamp>` the first time. Pass
`--force` to overwrite instead, or `--copy` to install copies rather than
symlinks.

## Notes

- `bashrc` expects binaries in `~/.local/bin` and honours `$HOME` everywhere, so
  no absolute paths need editing.
- The prompt uses the `charawc` palette, shared with `charawc/palette.lua`.
- `hyprland.lua` targets the Hyprland Lua config API.
- charawc's session prompt compares input against `~/.config/charawc/pin`
  (one line, `chmod 600`). That file is not part of this repo.
- `bash_profile` starts charawc on tty1 only when no display server is running.

## License

MIT — see `LICENSE`.
