# Hyprland Dotfiles

My personal Hyprland configuration for Arch Linux. Clone and install to get my exact setup.

## What's Included

- **Hyprland** - Window manager config (Lua format)
- **Ashell** - Waybar alternative
- **Waypaper** - Wallpaper manager
- **Fastfetch** - System info display
- **GTK3/GTK4** - App theming with Breeze Dark
- **Xsettingsd** - GTK settings daemon
- **Shell** - .zshrc and .bashrc

## Quick Install

```bash
git clone https://github.com/YOUR_USERNAME/hyprland-dotfiles.git
cd hyprland-dotfiles
./install.sh
```

## What the Installer Does

1. Installs all required packages via pacman
2. Installs yay (AUR helper) if not present
3. Installs AUR packages (ashell)
4. Backs up existing configs to `~/.config-backup-YYYYMMDD-HHMMSS`
5. Copies dotfiles to their proper locations
6. Reloads Hyprland if running

## Keybindings

| Key | Action |
|-----|--------|
| SUPER + Q | Terminal (kitty) |
| SUPER + C | Close window |
| SUPER + E | File manager |
| SUPER + V | Toggle float |
| SUPER + R | Reload Hyprland |
| SUPER + D | App launcher (walker) |
| SUPER + B | Browser (Chrome) |
| SUPER + W | Random wallpaper |
| SUPER + L | Lock screen |
| SUPER + 1-0 | Switch workspace |
| SUPER + SHIFT + 1-0 | Move to workspace |
| CTRL+SHIFT+S | Screenshot (region) |

## Customization

Edit the files in `.config/` to customize:

- `hypr/hyprland.lua` - Window manager settings
- `ashell/config.toml` - Bar appearance
- `waypaper/config.ini` - Wallpaper settings
- `fastfetch/config.jsonc` - System info display

## Fonts Used

- Noto Sans (primary)
- JetBrains Mono Nerd Font (lock screen)
- Noto Sans CJK
- Noto Sans Emoji

## Wallpaper Setup

Wallpapers are not included. After install:

```bash
mkdir -p ~/wallpapers
# Copy your wallpapers there
waypaper  # to select one
```

## Notes

- Uses `awww` as wallpaper backend (install separately if needed)
- Walker is used as app launcher (install separately if needed)
- Assumes Arch Linux with systemd

## License

MIT
