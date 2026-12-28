# Lumon Starship

Severance / Lumon Industries (Macrodata Refinement) prompt themes for [Starship](https://starship.rs).

Works in any terminal running Starship (Ghostty, cmux, Kitty, WezTerm, Alacritty, iTerm2) across macOS, Linux, and Windows.

## Variants

| Variant | File | Aesthetic |
| :--- | :--- | :--- |
| **`lumon`** *(default)* | [`themes/lumon.toml`](themes/lumon.toml) | Screen-accurate MDR CRT chrome (`┌─` `└─` `═` `▕` `▏`), header progress ticks (`██▓▒││`), electric cyan `#00FFFF`, and LinkLamp (`●`) that turns `#FF3020` on errors or dirty Git trees. |
| **`lumon-soft`** | [`themes/lumon-soft.toml`](themes/lumon-soft.toml) | Muted institutional navy & slate panels (`#16242d`, `#1b2d40`, `#243d54`, `#4d86b0`, `#6fb8e3`) for lower-contrast daily use. |

## Prerequisites

1. [Starship](https://starship.rs/guide/#%F0%9F%9A%80-installation) installed and initialized in your shell (`eval "$(starship init zsh)"`).
2. A [Nerd Font](https://www.nerdfonts.com/) (such as **OpenMono Nerd** or **JetBrainsMono Nerd Font**) set in your terminal emulator.

## Quick Install

Install the default **Lumon MDR** theme (backs up any existing `~/.config/starship.toml` to `~/.config/starship.toml.bak`):

```sh
curl -fsSL https://raw.githubusercontent.com/zane-castrence/lumon-starship/main/install.sh | sh
```

Install the **Lumon Soft** variant:

```sh
curl -fsSL https://raw.githubusercontent.com/zane-castrence/lumon-starship/main/install.sh | sh -s -- soft
```

## Manual Install

```sh
mkdir -p ~/.config
curl -fsSL https://raw.githubusercontent.com/zane-castrence/lumon-starship/main/themes/lumon.toml -o ~/.config/starship.toml
```

Replace `lumon.toml` with `lumon-soft.toml` for the soft variant.

## Palette

### `lumon` (MDR CRT)
- **Primary / Rules:** `#00FFFF`
- **Dim Chrome:** `#3A8A9A`
- **Live / Active:** `#7DE3FF`
- **Glow:** `#CFF6FF`
- **Peak Text:** `#FFFFFF`
- **Backdrop / Lurk:** `#1B4149` / `#215059`
- **Urgent / Error:** `#FF3020`

### `lumon-soft`
- **Surfaces:** `#16242d` / `#1b2d40` / `#243d54`
- **Borders:** `#4d86b0`
- **Accents:** `#6fb8e3` / `#8bc9eb` / `#b4e4f6`
- **Text:** `#d6e2ee`
- **Error:** `#e58080`

## Restore Previous Prompt

```sh
mv ~/.config/starship.toml.bak ~/.config/starship.toml
```

## Credits

- Inspired by the Macrodata Refinement terminals in *Severance* (Apple TV+).
- `lumon` palette and CRT symbols based on [terminaltrove/lumon](https://github.com/terminaltrove/lumon).
- `lumon-soft` palette based on [OldJobobo/omarchy-lumon-theme](https://github.com/OldJobobo/omarchy-lumon-theme).

## License

MIT
