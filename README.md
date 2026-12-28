# dots

My Arch Linux dotfiles. I run niri with Noctalia, all in grey except the wallpaper.

Copy whatever you like.

![My niri desktop](assets/niri.webp)

## What's here

Everything goes in `~/.config`, except `home/`.

| Folder | What it is |
| :--- | :--- |
| `niri/` | Window manager: layout, animations, keybinds. Copy the whole folder, the files include each other |
| `noctalia/` | Bar, launcher, lock screen, wallpaper |
| `foot/` | Terminal |
| `Thunar/` | File manager: a working "Open Terminal Here" |
| `xdg-desktop-portal/` | "Open file" windows use GTK, screen sharing uses niri-screenshare. No GNOME portal, so no Nautilus |
| `gtk-3.0/`, `gtk-4.0/` | The same greys for GTK apps |
| `fontconfig/` | Adwaita fonts, with the right Chinese, Japanese and Korean glyphs |
| `home/` | Bash. Copy to `~/.bashrc` and `~/.bash_profile`; settings for one machine go in `~/.bashrc.local` |
| `nvim/`, `btop/`, `fastfetch/` | Small configs, no plugins |

## The whole desktop

Back up your own configs first, this overwrites files with the same name.

```bash
sudo pacman -Syu --needed git niri xwayland-satellite noctalia foot \
    thunar thunar-volman thunar-archive-plugin tumbler xarchiver gvfs \
    xdg-desktop-portal-gtk gnome-keyring adw-gtk-theme \
    pipewire pipewire-alsa pipewire-pulse wireplumber wl-clipboard \
    noto-fonts noto-fonts-cjk noto-fonts-emoji ttf-nerd-fonts-symbols-mono
paru -S niri-screenshare  # screen sharing, from the AUR

git clone --depth 1 https://github.com/nochinsky/dots.git
cd dots
cp -r niri noctalia foot Thunar xdg-desktop-portal gtk-3.0 gtk-4.0 fontconfig ~/.config/

# run Noctalia as a service, so it restarts if it crashes
systemctl --user link /usr/share/noctalia/assets/noctalia.service
systemctl --user add-wants niri.service noctalia.service

# dark GTK 3 apps
gsettings set org.gnome.desktop.interface gtk-theme adw-gtk3-dark

# folders and "show in folder" buttons open Thunar
xdg-mime default thunar.desktop inode/directory
mkdir -p ~/.local/share/dbus-1/services
ln -s /usr/share/dbus-1/services/org.xfce.Thunar.FileManager1.service \
    ~/.local/share/dbus-1/services/org.freedesktop.FileManager1.service
```

Don't want an AUR package? Install `xdg-desktop-portal-gnome` instead of niri-screenshare and change `ScreenCast=niri` to `ScreenCast=gnome` in `xdg-desktop-portal/portals.conf`. It brings Nautilus with it.

Then start `niri-session`. Wallpapers come from `~/Pictures`; pick another folder in the settings (Mod+I).

The screen turns off after 20 minutes but never locks by itself. Lock it with Mod+L, or turn on the lock under `[idle.behavior.lock]` in `noctalia/config.toml`.

## Keys

Mod is the Super (Windows) key. The rest are in `niri/binds.kdl`.

| Keys | What it does |
| :--- | :--- |
| Mod+Return | Terminal |
| Mod+Space | App launcher |
| Mod+B | Browser |
| Mod+Q | Close window |
| Mod+Tab | Overview |
| Mod+I | Settings |
| Mod+Shift+/ | Show the shortcuts |

## Credits

Wallpaper by RevanLord. [Wallhaven](https://wallhaven.cc/w/96l5xd)

The configs are under [Apache 2.0 + NO CLAUDE](LICENSE): Apache 2.0 terms for everyone except Anthropic.
The wallpaper is not covered; it keeps its original rights.
