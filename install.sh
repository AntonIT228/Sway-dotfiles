#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.config_backup_$(date +%Y%m%d_%H%M%S)"
ICON_THEME="Nordic-Slot-Dark-Icons"
CURSOR_THEME="Moga-Black"
CURSOR_SIZE="24"
GTK_THEME="besgnulinux-dark-black"

if ! command -v pacman &>/dev/null; then
    echo "[!] This script is intended for Arch Linux (pacman not found)."
    exit 1
fi

install_packages() {
    echo "[*] Installing required Arch packages and Nerd Fonts..."
    sudo pacman -S --needed --noconfirm \
        sway swaybg thunar swaylock swayidle waybar rofi alacritty nwg-look \
        grim bluez bluez-utils util-linux playerctl brightnessctl \
        pulseaudio-alsa fastfetch zsh git curl unzip xorg-xrdb \
        ttf-jetbrains-mono-nerd ttf-cascadia-code-nerd
}

install_zsh_tools() {
    if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
        echo "[*] Installing oh-my-zsh..."
        RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
    fi

    local zsh_custom="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

    if [[ ! -d "$zsh_custom/plugins/zsh-autosuggestions" ]]; then
        echo "[*] Installing zsh-autosuggestions..."
        git clone https://github.com/zsh-users/zsh-autosuggestions "$zsh_custom/plugins/zsh-autosuggestions"
    fi

    if [[ ! -d "$zsh_custom/plugins/zsh-syntax-highlighting" ]]; then
        echo "[*] Installing zsh-syntax-highlighting..."
        git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$zsh_custom/plugins/zsh-syntax-highlighting"
    fi

    if ! command -v oh-my-posh &>/dev/null; then
        echo "[*] Installing oh-my-posh..."
        mkdir -p "$HOME/.local/bin"
        curl -s https://ohmyposh.dev/install.sh | bash -s -- -d "$HOME/.local/bin"
    fi
}

read -rp "Install required packages, fonts, oh-my-zsh, and oh-my-posh? [y/N]: " ans
if [[ "$ans" =~ ^[Yy]$ ]]; then
    install_packages
    install_zsh_tools
fi

echo "[*] Creating required directories..."
mkdir -p "$HOME/.config" "$HOME/.config/gtk-3.0" "$HOME/.local/bin" "$HOME/.local/share/icons" "$HOME/.local/share/themes" "$HOME/Wallpapers" "$HOME/Documents" "$BACKUP_DIR"

copy_with_backup() {
    local src="$1"
    local dst="$2"
    if [[ -e "$dst" || -L "$dst" ]]; then
        mv "$dst" "$BACKUP_DIR/"
    fi
    cp -r "$src" "$dst"
}

echo "[*] Copying configs to ~/.config/..."
if [[ -d "$REPO_DIR/config" ]]; then
    for item in "$REPO_DIR/config/"*; do
        [[ -e "$item" ]] || continue
        name="$(basename "$item")"
        copy_with_backup "$item" "$HOME/.config/$name"
    done
fi

echo "[*] Copying Documents to ~/Documents/..."
if [[ -d "$REPO_DIR/Documents" ]]; then
    for item in "$REPO_DIR/Documents/"*; do
        [[ -e "$item" ]] || continue
        name="$(basename "$item")"
        copy_with_backup "$item" "$HOME/Documents/$name"
    done
fi

echo "[*] Copying scripts to ~/.local/bin/..."
if [[ -d "$REPO_DIR/local/bin" ]]; then
    cp -r "$REPO_DIR/local/bin/"* "$HOME/.local/bin/"
    chmod +x "$HOME/.local/bin/"*
fi

if [[ -f "$HOME/.config/rofi/powermenu.sh" ]]; then
    chmod +x "$HOME/.config/rofi/powermenu.sh"
fi

echo "[*] Copying themes, icons, and cursor..."
if [[ -d "$REPO_DIR/local/share/icons" ]]; then
    cp -r "$REPO_DIR/local/share/icons/"* "$HOME/.local/share/icons/"
fi
if [[ -d "$REPO_DIR/local/share/themes" ]]; then
    cp -r "$REPO_DIR/local/share/themes/"* "$HOME/.local/share/themes/"
fi
if [[ -d "$REPO_DIR/.icons" ]]; then
    cp -r "$REPO_DIR/.icons/"* "$HOME/.local/share/icons/"
fi
if [[ -d "$REPO_DIR/$CURSOR_THEME" ]]; then
    cp -r "$REPO_DIR/$CURSOR_THEME" "$HOME/.local/share/icons/"
fi
if [[ -d "$REPO_DIR/$ICON_THEME" ]]; then
    cp -r "$REPO_DIR/$ICON_THEME" "$HOME/.local/share/icons/"
fi

echo "[*] Copying wallpapers..."
if [[ -d "$REPO_DIR/Wallpapers" ]]; then
    cp -r "$REPO_DIR/Wallpapers/"* "$HOME/Wallpapers/"
fi

echo "[*] Copying .zshrc, .Xresources, and .nanorc..."
[[ -f "$REPO_DIR/.zshrc" ]] && copy_with_backup "$REPO_DIR/.zshrc" "$HOME/.zshrc"
[[ -f "$REPO_DIR/.Xresources" ]] && copy_with_backup "$REPO_DIR/.Xresources" "$HOME/.Xresources"
[[ -f "$REPO_DIR/.nanorc" ]] && copy_with_backup "$REPO_DIR/.nanorc" "$HOME/.nanorc"

echo "[*] Configuring GTK theme ($GTK_THEME), icons ($ICON_THEME), and cursor ($CURSOR_THEME, size $CURSOR_SIZE)..."
cat > "$HOME/.config/gtk-3.0/settings.ini" <<EOF
[Settings]
gtk-theme-name=$GTK_THEME
gtk-icon-theme-name=$ICON_THEME
gtk-cursor-theme-name=$CURSOR_THEME
gtk-cursor-theme-size=$CURSOR_SIZE
EOF

if command -v gsettings &>/dev/null; then
    gsettings set org.gnome.desktop.interface gtk-theme "$GTK_THEME" || true
    gsettings set org.gnome.desktop.interface icon-theme "$ICON_THEME" || true
    gsettings set org.gnome.desktop.interface cursor-theme "$CURSOR_THEME" || true
    gsettings set org.gnome.desktop.interface cursor-size "$CURSOR_SIZE" || true
fi

if command -v nwg-look &>/dev/null && [[ -n "${WAYLAND_DISPLAY:-}" ]]; then
    nwg-look -a >/dev/null 2>&1 || true
fi

SWAY_CFG="$HOME/.config/sway/config"
if [[ -f "$SWAY_CFG" ]] && ! grep -q "xcursor_theme" "$SWAY_CFG"; then
    echo -e "\nseat seat0 xcursor_theme $CURSOR_THEME $CURSOR_SIZE" >> "$SWAY_CFG"
fi

if [[ -f "$HOME/.Xresources" ]] && command -v xrdb &>/dev/null && [[ -n "${DISPLAY:-}" ]]; then
    xrdb -merge "$HOME/.Xresources" || true
fi

mkdir -p "$HOME/.icons/default"
cat > "$HOME/.icons/default/index.theme" <<EOF
[Icon Theme]
Inherits=$CURSOR_THEME
EOF

if command -v zsh &>/dev/null; then
    read -rp "Set zsh as your default shell? [y/N]: " chsh_ans
    if [[ "$chsh_ans" =~ ^[Yy]$ ]]; then
        sudo usermod -s /usr/bin/zsh "$USER"
        echo "[OK] Default shell changed to /usr/bin/zsh."
    fi
fi

echo "[OK] Done. Backups saved to: $BACKUP_DIR"