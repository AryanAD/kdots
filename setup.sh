#!/bin/bash
set -e

echo "=== Updating system and installing base packages ==="
sudo pacman -Syu --needed git base-devel ntfs-3g zsh wget curl vim nano

echo "=== Installing yay (AUR helper) ==="
if ! command -v yay &>/dev/null; then
    git clone https://aur.archlinux.org/yay.git /tmp/yay
    cd /tmp/yay
    makepkg -si
fi

echo "=== Installing AUR packages ==="
yay -S --needed - < pkglist-aur.txt

echo "=== Installing Pacman packages ==="
sudo pacman -S --needed - < pkglist-pacman.txt

echo "=== Creating mount points for NTFS partitions ==="
for dir in storage downloads cin space; do
    sudo mkdir -pv /media/$dir
done

echo "=== Copying fstab and reloading systemd ==="
sudo cp system/fstab /etc/fstab
sudo systemctl daemon-reload
sudo mount -a

echo "=== Restoring home dotfiles ==="
rsync -avh --progress home/ $HOME/

echo "=== Setting permissions for config folders ==="
chmod -R 700 $HOME/.config
chmod -R 700 $HOME/.oh-my-zsh

echo "=== Restoring wallpapers ==="
mkdir -p $HOME/.local/share/wallpapers
rsync -avh --progress home/.local/share/wallpapers/ $HOME/.local/share/wallpapers/

echo "=== Enabling MongoDB service ==="
sudo systemctl enable --now mongodb
sudo systemctl start --now mongodb

echo "=== Install XAMPP [MANUAL SETUP REQUIRED] ==="
echo "skipping..."
# wget https://sourceforge.net/projects/xampp/files/XAMPP%20Linux/8.2.12/xampp-linux-x64-8.2.12-0-installer.run
# chmod +x xampp-linux-x64-8.2.12-0-installer.run
# sudo ./xampp-linux-x64-8.2.12-0-installer.run

echo "=== Setup complete ==="
echo "Please log out and log back in for KDE configs to fully apply."
