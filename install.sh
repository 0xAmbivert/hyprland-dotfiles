#!/bin/bash
set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_msg() {
    echo -e "${GREEN}[+]${NC} $1"
}

print_warn() {
    echo -e "${YELLOW}[!]${NC} $1"
}

print_err() {
    echo -e "${RED}[-]${NC} $1"
}

# Check if running as root
if [ "$EUID" -eq 0 ]; then
    print_err "Do not run this script as root!"
    exit 1
fi

# Get the directory of this script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

print_msg "Starting Hyprland dotfiles installation..."

# ─────────────────────────────────────────────────────────
#  Install packages
# ─────────────────────────────────────────────────────────

print_msg "Installing pacman packages..."
if [ -f "$SCRIPT_DIR/packages.txt" ]; then
    sudo pacman -S --needed - < "$SCRIPT_DIR/packages.txt"
else
    print_warn "packages.txt not found, skipping pacman packages"
fi

# Install yay if not present
if ! command -v yay &> /dev/null; then
    print_msg "Installing yay (AUR helper)..."
    git clone https://aur.archlinux.org/yay-bin.git /tmp/yay-bin
    cd /tmp/yay-bin
    makepkg -si --noconfirm
    cd "$SCRIPT_DIR"
    rm -rf /tmp/yay-bin
fi

print_msg "Installing AUR packages..."
if [ -f "$SCRIPT_DIR/yay-packages.txt" ]; then
    yay -S --needed - < "$SCRIPT_DIR/yay-packages.txt"
else
    print_warn "yay-packages.txt not found, skipping AUR packages"
fi

# ─────────────────────────────────────────────────────────
#  Backup existing configs
# ─────────────────────────────────────────────────────────

print_msg "Backing up existing configs..."
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

for dir in hypr ashell waypaper fastfetch gtk-3.0 gtk-4.0 xsettingsd dunst; do
    if [ -d "$HOME/.config/$dir" ]; then
        cp -r "$HOME/.config/$dir" "$BACKUP_DIR/"
        print_msg "Backed up .config/$dir"
    fi
done

for file in .zshrc .bashrc; do
    if [ -f "$HOME/$file" ]; then
        cp "$HOME/$file" "$BACKUP_DIR/"
        print_msg "Backed up $file"
    fi
done

# ─────────────────────────────────────────────────────────
#  Copy dotfiles
# ─────────────────────────────────────────────────────────

print_msg "Installing dotfiles..."

# Create .config directory if it doesn't exist
mkdir -p "$HOME/.config"

# Copy .config directories
for dir in hypr ashell waypaper fastfetch gtk-3.0 gtk-4.0 xsettingsd dunst; do
    if [ -d "$SCRIPT_DIR/.config/$dir" ]; then
        cp -r "$SCRIPT_DIR/.config/$dir" "$HOME/.config/"
        print_msg "Installed .config/$dir"
    fi
done

# Copy local scripts
if [ -d "$SCRIPT_DIR/.local/bin" ]; then
    mkdir -p "$HOME/.local/bin"
    cp -r "$SCRIPT_DIR/.local/bin/"* "$HOME/.local/bin/"
    chmod +x "$HOME/.local/bin/"*
    print_msg "Installed .local/bin scripts"
fi

# Copy shell configs
for file in .zshrc .bashrc; do
    if [ -f "$SCRIPT_DIR/$file" ]; then
        cp "$SCRIPT_DIR/$file" "$HOME/"
        print_msg "Installed $file"
    fi
done

# ─────────────────────────────────────────────────────────
#  Post-install setup
# ─────────────────────────────────────────────────────────

print_msg "Setting up permissions..."
chmod +x "$HOME/.config/hypr/"*.lua 2>/dev/null || true

# Reload Hyprland if running
if command -v hyprctl &> /dev/null; then
    print_msg "Reloading Hyprland..."
    hyprctl reload 2>/dev/null || print_warn "Could not reload Hyprland (not running?)"
fi

# Start xsettingsd if available
if command -v xsettingsd &> /dev/null; then
    print_msg "Starting xsettingsd..."
    pkill xsettingsd 2>/dev/null || true
    xsettingsd &
fi

print_msg "Installation complete!"
print_msg "Backup saved to: $BACKUP_DIR"
echo ""
print_msg "You may need to:"
echo "  - Log out and back in for all changes to take effect"
echo "  - Install any additional fonts you need"
echo "  - Set up your wallpaper with waypaper"
echo "  - Configure any app-specific settings"
