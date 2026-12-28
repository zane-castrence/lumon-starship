# Lumon Starship

Severance / Lumon Industries (Macrodata Refinement) prompt themes for [Starship](https://starship.rs).

Works in any terminal running Starship (Ghostty, cmux, Kitty, WezTerm, Alacritty, iTerm2, Windows Terminal) across macOS, Linux, and Windows.

## Previews

### `lumon` (MDR CRT — default)

<img src="assets/lumon.png" alt="Lumon MDR Starship prompt" width="460" />

Screen-accurate MDR CRT chrome (`┌─` `└─` `═` `▕` `▏`), header progress ticks (`██▓▒││`), electric cyan `#00FFFF`, and a LinkLamp (`●`) that turns `#FF3020` on command errors or dirty Git trees.

### `lumon-soft`

<img src="assets/lumon-soft.png" alt="Lumon Soft Starship prompt" width="400" />

Muted institutional navy and slate panels (`#16242d`, `#1b2d40`, `#243d54`, `#4d86b0`, `#6fb8e3`) for lower-contrast daily use.

## Prerequisites

1. [Starship](https://starship.rs/guide/#%F0%9F%9A%80-installation) installed and initialized in your shell.
2. A [Nerd Font](https://www.nerdfonts.com/) (such as **OpenMono Nerd** or **JetBrainsMono Nerd Font**) selected in your terminal emulator.

## Quick Install

Backs up any existing `~/.config/starship.toml` to `~/.config/starship.toml.bak` before writing.

### macOS & Linux (and Windows WSL / Git Bash)

Default (`lumon`):

```sh
curl -fsSL https://raw.githubusercontent.com/zane-castrence/lumon-starship/main/install.sh | sh
```

Soft variant (`lumon-soft`):

```sh
curl -fsSL https://raw.githubusercontent.com/zane-castrence/lumon-starship/main/install.sh | sh -s -- soft
```

### Windows (PowerShell)

Default (`lumon`):

```powershell
irm https://raw.githubusercontent.com/zane-castrence/lumon-starship/main/install.ps1 | iex
```

Soft variant (`lumon-soft`):

```powershell
$env:LUMON_VARIANT="soft"; irm https://raw.githubusercontent.com/zane-castrence/lumon-starship/main/install.ps1 | iex
```

## Manual Install

Download [`themes/lumon.toml`](themes/lumon.toml) or [`themes/lumon-soft.toml`](themes/lumon-soft.toml) to `~/.config/starship.toml`:

```sh
mkdir -p ~/.config
curl -fsSL https://raw.githubusercontent.com/zane-castrence/lumon-starship/main/themes/lumon.toml -o ~/.config/starship.toml
```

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
