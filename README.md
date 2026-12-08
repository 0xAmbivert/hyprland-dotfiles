# Hyprland Dotfiles

My personal Hyprland configuration for Arch Linux. Clone and install to get my exact setup.

## Preview

![Screenshot 1](screenshots/screenshot-1.png)
![Screenshot 2](screenshots/screenshot-2.png)
![Screenshot 3](screenshots/screenshot-3.png)

## What's Included

- **Hyprland** - Window manager config (Lua format)
- **Ashell** - Waybar alternative
- **Waypaper** - Wallpaper manager
- **Fastfetch** - System info display
- **GTK3/GTK4** - App theming with Breeze Dark
- **Xsettingsd** - GTK settings daemon
- **Dunst** - Notification daemon
- **Shell** - .zshrc and .bashrc

## Quick Install

```bash
git clone https://github.com/0xAmbivert/hyprland-dotfiles.git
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
| SUPER + B | Browser (Brave) |
| SUPER + W | Next wallpaper |
| SUPER + L | Lock screen |
| SUPER + 1-0 | Switch workspace |
| SUPER + SHIFT + 1-0 | Move to workspace |
| SUPER + SHIFT + S | Screenshot (region) |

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

### Hosting Your Wallpapers

If you want to share your wallpaper collection, here are the best options:

| Service | Best For | Limit |
|---------|----------|-------|
| **Google Drive** | Large collections, easy sharing | 15GB free |
| **Catbox.moe** | Quick uploads, no account needed | 200MB per file |
| **Litterbox.catbox.moe** | Temporary hosting | 1GB per file |
| **Imgur** | Albums, public sharing | 50MB per image |
| **GitHub + Git LFS** | Small curated sets | 1GB free |
| **Pixhost.to** | High-quality images | Unlimited |

**Recommended:** Google Drive for large collections, Catbox for quick shares.

## Notes

- Uses `awww` as wallpaper backend (install separately if needed)
- Walker is used as app launcher (install separately if needed)
- Assumes Arch Linux with systemd

## License

MIT
