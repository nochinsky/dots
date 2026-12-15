# dots

My Arch Linux dotfiles. I run niri with Noctalia and let the wallpaper pick the colors.

Copy whatever you like.

![My niri desktop](assets/screenshot.webp)

## What's here

Everything goes in `~/.config`, except `home/`.

| Folder | What it is |
| :--- | :--- |
| `niri/` | Window manager: layout, animations, keybinds. Copy the whole folder, the files include each other |
| `noctalia/` | Bar, launcher, lock screen, wallpaper colors |
| `foot/` | Terminal |
| `gtk-3.0/`, `gtk-4.0/` | Wallpaper colors for GTK apps |
| `fontconfig/` | Adwaita fonts, with the right Chinese, Japanese and Korean glyphs |
| `home/` | Bash. Copy to `~/.bashrc` and `~/.bash_profile` |
| `nvim/`, `btop/`, `fastfetch/` | Small configs, no plugins |

## The whole desktop

Back up your own configs first, this overwrites files with the same name.

```bash
sudo pacman -Syu --needed git niri xwayland-satellite noctalia foot nautilus \
    xdg-desktop-portal-gnome xdg-desktop-portal-gtk gnome-keyring adw-gtk-theme \
    pipewire pipewire-alsa pipewire-pulse wireplumber wl-clipboard \
    noto-fonts noto-fonts-cjk noto-fonts-emoji ttf-nerd-fonts-symbols-mono

git clone https://github.com/nochinsky/dots.git
cd dots
mkdir -p ~/.config/foot/themes
touch ~/.config/foot/themes/noctalia  # foot needs it, Noctalia fills it in
cp -r niri noctalia foot gtk-3.0 gtk-4.0 fontconfig ~/.config/
```

Then start `niri-session`. Wallpapers come from `~/Pictures`; pick another folder in the settings (Mod+I).

## Credits

Wallpaper by RevanLord. [Wallhaven](https://wallhaven.cc/w/96l5xd)

The configs are MIT licensed. The wallpaper and screenshot retain their original rights. [License](LICENSE)
