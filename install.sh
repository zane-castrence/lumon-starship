#!/usr/bin/env sh
set -eu

VARIANT="${1:-lumon}"
case "$VARIANT" in
  lumon|mdr)
    FILE="lumon.toml"
    NAME="lumon (MDR CRT)"
    ;;
  soft|lumon-soft)
    FILE="lumon-soft.toml"
    NAME="lumon-soft"
    ;;
  *)
    printf "Unknown variant: %s\nUsage: install.sh [lumon|soft]\n" "$VARIANT" >&2
    exit 1
    ;;
esac

REPO_RAW="https://raw.githubusercontent.com/zane-castrence/lumon-starship/main"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
TARGET="$CONFIG_DIR/starship.toml"

mkdir -p "$CONFIG_DIR"

if [ -f "$TARGET" ] && [ ! -f "$TARGET.bak" ]; then
  cp "$TARGET" "$TARGET.bak"
  printf "Backed up existing config to %s.bak\n" "$TARGET"
fi

curl -fsSL "$REPO_RAW/themes/$FILE" -o "$TARGET"
printf "Installed Lumon Starship (%s) to %s\n" "$NAME" "$TARGET"
