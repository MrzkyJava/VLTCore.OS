#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

mkdir -p /usr/share/backgrounds/distro-custom \
         /usr/share/backgrounds/xfce \
         /usr/share/plymouth/themes/distro-splash \
         /etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml \
         /etc/lightdm

if [ -f "$REPO_DIR/assets/wallpaper-distro.jpg" ]; then
    cp "$REPO_DIR/assets/wallpaper-distro.jpg" /usr/share/backgrounds/distro-custom/wallpaper-distro.jpg
    chmod 644 /usr/share/backgrounds/distro-custom/wallpaper-distro.jpg
    ln -sf /usr/share/backgrounds/distro-custom/wallpaper-distro.jpg /usr/share/backgrounds/xfce/xfce-verticals.png
    ln -sf /usr/share/backgrounds/distro-custom/wallpaper-distro.jpg /usr/share/backgrounds/xfce/xfce-shapes.svg
fi

if [ -d "$REPO_DIR/assets" ]; then
    cp "$REPO_DIR/assets/logo-distro.png" /usr/share/plymouth/themes/distro-splash/ 2>/dev/null || true
    cp "$REPO_DIR/assets/distro-splash.plymouth" /usr/share/plymouth/themes/distro-splash/ 2>/dev/null || true
    cp "$REPO_DIR/assets/distro-splash.script" /usr/share/plymouth/themes/distro-splash/ 2>/dev/null || true
    chmod 644 /usr/share/plymouth/themes/distro-splash/* 2>/dev/null || true
fi

if [ -f "$REPO_DIR/configs/lightdm-gtk-greeter.conf" ]; then
    cp "$REPO_DIR/configs/lightdm-gtk-greeter.conf" /etc/lightdm/lightdm-gtk-greeter.conf
    chmod 644 /etc/lightdm/lightdm-gtk-greeter.conf
fi

if [ -f "$REPO_DIR/configs/xfce4-desktop.xml" ]; then
    cp "$REPO_DIR/configs/xfce4-desktop.xml" /etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml
    chmod 644 /etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml
fi

if [ -f "$REPO_DIR/scripts/first-login.sh" ]; then
    cp "$REPO_DIR/scripts/first-login.sh" /usr/local/bin/first-login.sh
    chmod 755 /usr/local/bin/first-login.sh
fi

if [ -f /usr/share/plymouth/themes/distro-splash/distro-splash.plymouth ]; then
    update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth \
        /usr/share/plymouth/themes/distro-splash/distro-splash.plymouth 200
    update-alternatives --set default.plymouth \
        /usr/share/plymouth/themes/distro-splash/distro-splash.plymouth
fi

update-initramfs -u -k all
echo "Penerapan konfigurasi VLTCore ke chroot selesai."
