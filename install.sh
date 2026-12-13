#!/usr/bin/env bash
# install.sh - link the tracked configs into $HOME.
#
#   ./install.sh            symlink everything
#   ./install.sh --copy     copy instead of symlinking
#   ./install.sh --dry-run  print what would happen, change nothing
#   ./install.sh --force    replace existing files without a .bak-* backup
#
# Existing real files are moved aside to <path>.bak-<timestamp> unless --force.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODE="link"
DRY_RUN=0
FORCE=0

for arg in "$@"; do
    case "$arg" in
        --copy)    MODE="copy" ;;
        --link)    MODE="link" ;;
        --dry-run) DRY_RUN=1 ;;
        --force)   FORCE=1 ;;
        -h|--help)
            sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'
            exit 0
            ;;
        *)
            printf 'unknown option: %s\n' "$arg" >&2
            exit 2
            ;;
    esac
done

# source path inside the repo -> destination in $HOME
FILES=(
    "bash/bashrc:.bashrc"
    "bash/bash_profile:.bash_profile"
    "nanorc:.nanorc"
    "config/starship.toml:.config/starship.toml"
    "config/fastfetch/config.jsonc:.config/fastfetch/config.jsonc"
    "config/micro/settings.json:.config/micro/settings.json"
    "config/nano/boxedlang.nanorc:.config/nano/boxedlang.nanorc"
    "config/hypr/hyprland.lua:.config/hypr/hyprland.lua"
    "config/charawc/config.lua:.config/charawc/config.lua"
    "config/charawc/palette.lua:.config/charawc/palette.lua"
    "config/charawc/theme-palette.lua:.config/charawc/theme-palette.lua"
)

install_one() {
    local src="$REPO_DIR/$1" dest="$HOME/$2"

    if [ ! -e "$src" ]; then
        printf '  skip  %s (missing in repo)\n' "$2"
        return 0
    fi

    # already pointing at the right place: nothing to do
    if [ -L "$dest" ] && [ "$(readlink -f "$dest")" = "$(readlink -f "$src")" ]; then
        printf '  ok    %s\n' "$2"
        return 0
    fi

    if [ "$DRY_RUN" -eq 1 ]; then
        printf '  plan  %s <- %s (%s)\n' "$2" "$1" "$MODE"
        return 0
    fi

    mkdir -p "$(dirname "$dest")"

    if [ -e "$dest" ] || [ -L "$dest" ]; then
        if [ "$FORCE" -eq 1 ]; then
            rm -f "$dest"
        else
            local backup="$dest.bak-$(date +%Y%m%d%H%M%S)"
            mv "$dest" "$backup"
            printf '  backup %s -> %s\n' "$2" "$(basename "$backup")"
        fi
    fi

    if [ "$MODE" = "copy" ]; then
        cp "$src" "$dest"
    else
        ln -s "$src" "$dest"
    fi
    printf '  %s  %s\n' "$MODE" "$2"
}

printf 'repo: %s\nmode: %s\n' "$REPO_DIR" "$MODE"
for entry in "${FILES[@]}"; do
    install_one "${entry%%:*}" "${entry#*:}"
done

cat <<'NOTE'

Done.

Optional extras used by these configs:
  starship, fastfetch, micro, nano, kitty, rofi, hyprland/hypr tools.

charawc's login prompt reads its PIN from ~/.config/charawc/pin
(one line, mode 600). That file is intentionally untracked.
NOTE
