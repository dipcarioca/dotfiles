#!/bin/bash
set -e

GTK_THEME="Fluent-Dark"
ICON_THEME="Colloid-Dark"
CURSOR_THEME="oreo_black_cursors"
CURSOR_SIZE=24

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "qual é a sua distro?"
echo "  1) arch"
echo "  2) fedora"
read -rp "Opção [1-2]: " DISTRO

install_arch() {
  echo "==> atualizando o sistema..."
  sudo pacman -Syu --noconfirm

  echo "==> instalando pacotes..."
  sudo pacman -S --needed --noconfirm \
    git sassc hyprland noctalia kitty fastfetch fish  \
    dolphin dolphin-plugins qt5-wayland qt6-wayland ark pavucontrol-qt \
    playerctl brightnessctl python-pip ttf-jetbrains-mono-nerd xorg-xwayland \
    polkit-kde-agent qt6ct sddm neovim vim wget tar unzip nwg-look gwenview \
    xdg-desktop-portal-hyprland xdg-desktop-portal-gtk qt6-virtualkeyboard \
    qt6-multimedia qt6-svg mpv xsettingsd slurp uwsm imagemagick

  echo "==> instalando pywal..."
  pip install --break-system-packages pywal16
}

install_fedora() {
  echo "==> atualizando o sistema..."
  sudo dnf upgrade -y

  echo "==> habilitando COPRs..."
  sudo dnf install -y dnf-plugins-core
  sudo dnf copr enable -y lionheartp/Hyprland

  echo "==> instalando pacotes..."
  sudo dnf install -y \
    git sassc hyprland noctalia kitty fastfetch fish \
    dolphin dolphin-plugins qt5-qtwayland qt6-qtwayland ark pavucontrol-qt \
    playerctl brightnessctl python3-pip xorg-x11-server-Xwayland \
    polkit-kde qt6ct sddm neovim vim wget tar unzip nwg-look gwenview \
    xdg-desktop-portal-hyprland xdg-desktop-portal-gtk qt6-qtvirtualkeyboard \
    qt6-qtmultimedia qt6-qtsvg mpv xsettingsd slurp ImageMagick python3-pip qt6-qtimageformats

  echo "==> instalando pywal..."
  pip install --user pywal16

  echo "==> instalando JetBrainsMono Nerd Font..."
  mkdir -p ~/.local/share/fonts
  wget -qO "$TMP/jb.tar.xz" \
    https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz
  tar -xf "$TMP/jb.tar.xz" -C ~/.local/share/fonts
  fc-cache -f
}

case "$DISTRO" in
  1) install_arch ;;
  2) install_fedora ;;
  *) echo "opção inválida."; exit 1 ;;
esac

echo "==> criando as pastas..."
mkdir -p ~/.config ~/.local/share/icons ~/.themes
sudo mkdir -p /usr/share/sddm /usr/share/icons

# config
echo "==> copiando configs..."
cp -r "$DOTFILES/.config/." ~/.config/
sudo cp -r "$DOTFILES/usr/share/." /usr/share/

# theme
echo "==> instalando tema gtk..."
git clone --depth 1 https://github.com/vinceliuice/Fluent-gtk-theme "$TMP/fluent"
"$TMP/fluent/install.sh"

# icon
echo "==> instalando ícones..."
git clone --depth 1 https://github.com/vinceliuice/Colloid-icon-theme "$TMP/colloid"
"$TMP/colloid/install.sh" -d "$HOME/.local/share/icons"

# ---------- Cursor ----------
echo "==> instalando cursor..."
git clone --depth 1 https://github.com/milkmadedev/oreo-cursors-compiled "$TMP/oreo"
cp -r "$TMP/oreo/oreo_black_cursors" ~/.local/share/icons/

echo "==> aplicando tema GTK..."
gsettings set org.gnome.desktop.interface gtk-theme "$GTK_THEME"
gsettings set org.gnome.desktop.interface icon-theme "$ICON_THEME"
gsettings set org.gnome.desktop.interface cursor-theme "$CURSOR_THEME"
gsettings set org.gnome.desktop.interface cursor-size "$CURSOR_SIZE"
gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"

# qt
echo "==> aplicando tema Qt..."
QT_CONF="$HOME/.config/qt6ct/qt6ct.conf"
mkdir -p "$(dirname "$QT_CONF")"
if [ -f "$QT_CONF" ] && grep -q '^icon_theme=' "$QT_CONF"; then
  sed -i "s|^icon_theme=.*|icon_theme=$ICON_THEME|" "$QT_CONF"
else
  printf '[Appearance]\nicon_theme=%s\n' "$ICON_THEME" >> "$QT_CONF"
fi

# cursor
echo "==> aplicando cursor padrão..."
mkdir -p ~/.icons/default
printf '[Icon Theme]\nInherits=%s\n' "$CURSOR_THEME" > ~/.icons/default/index.theme

# xsettings
echo "==> configurando xsettingsd..."
mkdir -p ~/.config/xsettingsd
cat > ~/.config/xsettingsd/xsettingsd.conf <<EOF
Net/ThemeName "$GTK_THEME"
Net/IconThemeName "$ICON_THEME"
Gtk/CursorThemeName "$CURSOR_THEME"
Gtk/CursorThemeSize $CURSOR_SIZE
EOF

# fish
echo "==> definindo fish como shell padrão..."
FISH_PATH="$(command -v fish)"
grep -qx "$FISH_PATH" /etc/shells || echo "$FISH_PATH" | sudo tee -a /etc/shells >/dev/null
if [ "$SHELL" != "$FISH_PATH" ]; then
  chsh -s "$FISH_PATH"
fi

# wal
echo "==> configurando colaração do terminal..."
~/.local/bin/wal -i ~/.config/hypr/evangelion.jpg

# sddm
echo "==> configurando SDDM..."
sudo cp "$DOTFILES/etc/sddm.conf" /etc/sddm.conf
sudo mkdir -p /etc/sddm.conf.d
sudo cp -r "$DOTFILES/etc/sddm.conf.d/." /etc/sddm.conf.d/
sudo systemctl enable sddm

echo "==> pronto! reinicie a sessão para aplicar tudo."
