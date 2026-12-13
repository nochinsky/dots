#!/bin/sh
# Wire up a fresh install from this repo. Safe to re-run.
#
# On a new machine:
#   git -C ~/.config init && git -C ~/.config remote add origin <url>
#   git -C ~/.config fetch && git -C ~/.config checkout -f main
#   paru -S --needed - < ~/.config/pkglist.txt
#   ~/.config/install.sh
#
# Refresh the package list after installing or removing something:
#   pacman -Qqe > ~/.config/pkglist.txt
set -eu
cd "$HOME"

# bash only reads these from $HOME. An existing real file is kept as *.orig.
for f in bashrc bash_profile; do
    if [ -e ".$f" ] && [ ! -L ".$f" ]; then mv ".$f" ".$f.orig"; fi
    ln -sfn ".config/home/$f" ".$f"
done

# Enable links live in systemd/user/*.wants/, which git ignores.
systemctl --user enable gnome-keyring-daemon.socket
