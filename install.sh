#!/bin/bash
# H.E.X.A Deployment Script - CyberNova Edition

# Sinkronisasi SDDM
sudo cp -rf sddm/hexa-sddm /usr/share/sddm/themes/
sudo mkdir -p /etc/sddm.conf.d
echo -e "[Theme]\nCurrent=hexa-sddm" | sudo tee /etc/sddm.conf.d/theme.conf

# Sinkronisasi Dotfiles
mkdir -p ~/.config
cp -rf dotfiles/* ~/.config/

# Perbaikan Izin Wallpaper
sudo chmod 644 /usr/share/sddm/themes/hexa-sddm/contents/images/background.jpg

echo "Mutasi Berhasil. Silakan Reload Hyprland."
