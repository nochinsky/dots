#!/bin/sh
# Rebuild a fresh Arch install from this repo: packages, /etc, services, shell.
# Run as your user, not root (it calls sudo itself). Safe to re-run.
#
# On a new machine, with a working network connection:
#   sudo pacman -Syu --needed base-devel git
#   git -C ~/.config init -b main && git -C ~/.config remote add origin https://github.com/nochinsky/dots.git
#   git -C ~/.config fetch && git -C ~/.config checkout -f main
#   ~/.config/install.sh
#   reboot
#
# Refresh the package list after installing or removing something:
#   pacman -Qqe > ~/.config/pkglist.txt
set -eu
cd "$HOME"
if [ "$(id -u)" = 0 ]; then echo "Run this as your user, not root." >&2; exit 1; fi

# --- Packages ---------------------------------------------------------------

# paru is itself in the AUR, so the first time it has to be built by hand.
if ! command -v paru >/dev/null; then
    sudo pacman -S --needed base-devel git
    tmp=$(mktemp -d)
    git clone https://aur.archlinux.org/paru.git "$tmp/paru"
    (cd "$tmp/paru" && makepkg -sir)
    rm -rf "$tmp"
fi
# shellcheck disable=SC2046  # one argument per package is the point
paru -S --needed $(cat .config/pkglist.txt)

# --- System config ----------------------------------------------------------

# etc/ mirrors /etc. This runs after the packages, because pacman would leave
# *.pacnew files next to configs that are already there. A file that differs is
# kept as *.~1~, *.~2~, ... The .network files match this PC's interface names
# (enp4s0, wlan0): check them against `ip link` on other hardware.
(cd .config/etc && find . -type f) | while read -r f; do
    f=${f#./}
    cmp -s ".config/etc/$f" "/etc/$f" && continue
    echo "installing /etc/$f"
    sudo install -D -m 644 --backup=numbered ".config/etc/$f" "/etc/$f" </dev/null
done

# --- Services ---------------------------------------------------------------

# Only what isn't already on by default. Enabled, not started: they take over
# at the next boot, so the installer's network stays up until then.
sudo systemctl enable \
    bluetooth.service \
    greetd.service \
    iwd.service \
    mullvad-daemon.service \
    mullvad-early-boot-blocking.service \
    power-profiles-daemon.service \
    systemd-boot-update.service \
    systemd-networkd.service \
    systemd-resolved.service \
    systemd-timesyncd.service \
    fstrim.timer \
    paccache.timer \
    reflector.timer
# Comes along with networkd. It can hold up boot while the cable is unplugged.
sudo systemctl disable systemd-networkd-wait-online.service
# Enable links live in systemd/user/*.wants/, which git ignores.
systemctl --user enable gnome-keyring-daemon.socket

# --- Home -------------------------------------------------------------------

# bash only reads these from $HOME. An existing real file is kept as *.orig.
for f in bashrc bash_profile; do
    if [ -e ".$f" ] && [ ! -L ".$f" ]; then mv ".$f" ".$f.orig"; fi
    ln -sfn ".config/home/$f" ".$f"
done

# foot refuses a missing include, and Noctalia only generates this theme once it
# has run. An empty file will do until then.
mkdir -p .config/foot/themes
[ -e .config/foot/themes/noctalia ] || : > .config/foot/themes/noctalia

# --- DNS --------------------------------------------------------------------

# Last, because it breaks name lookups until systemd-resolved is running.
stub=../run/systemd/resolve/stub-resolv.conf
[ "$(readlink /etc/resolv.conf)" = "$stub" ] || sudo ln -sfn "$stub" /etc/resolv.conf

echo "Done. Reboot to switch to the new services."
