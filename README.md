# Hello Kitty Hyprland Rice

A pastel Hello Kitty rice for **Hyprland 0.57+** (Lua config) with the Noctalia shell, made for the [Rice Switcher](https://github.com/AriCuteGirl/hypr-rice-switcher): pink borders on the window you're using, baby blue on the rest, a lavender-dark bar and launcher, light-blue text and a Hello Kitty fastfetch.

## Preview

[![Hello Kitty rice preview](docs/preview.jpg)](https://github.com/AriCuteGirl/hello-kitty-hyprland-rice/releases/download/v1.0.0/hello-kitty-rice-preview.mp4)

▶ **[Watch the preview video](https://github.com/AriCuteGirl/hello-kitty-hyprland-rice/releases/download/v1.0.0/hello-kitty-rice-preview.mp4)** (1:39): terminal, Spotify, launcher, Burrow, Islet and switching rices.

## What it themes

| Part | Look |
|---|---|
| Windows | 10 px rounding, pink `#FFB5E8` border on the focused window, baby blue `#A8D8EA` on the rest, no glow |
| Bar, launcher, notifications, panels | Noctalia palette *HelloKitty*: lavender-dark background, pink selection and highlights, blue outlines, light-blue text, Nunito font |
| Launcher (Noctalia) | settings in `noctalia/zz-rice-launcher.toml`, every option commented |
| Terminal (kitty) | colours only, plus a pink cursor trail on every key |
| Fish | pink commands, blue while typing, pink folders and yellow shared folders in `ls` |
| fastfetch | your Hello Kitty picture, pastel keys |
| Lock screen | lavender polka dots, rounded clock card, pink password ring |
| Halloy (IRC) | theme *Hello Kitty* |
| Spotify (Spicetify) | theme *HelloKitty*: your own background picture behind see-through panels, with transparency sliders |
| Fuzzel | your own fuzzel look, recoloured |
| Wallpaper | left alone: keeps whatever you have |

Extra, not applied by the switcher: `brave-theme/`, a Brave / Chromium theme in the same colours.

## Install

```bash
git clone https://github.com/AriCuteGirl/hello-kitty-hyprland-rice.git
hypr-rice add ./hello-kitty-hyprland-rice
hypr-rice apply hello-kitty
```

Or in the Rice Switcher window (Super + Shift + T): **+ Add rice** → **Folder**. Undo with `hypr-rice restore`.

Needs: `ttf-nunito` (bar and lock-screen font), `ttf-jetbrains-mono-nerd`, `noto-fonts-emoji` (the 🎀 on the lock screen), `ffmpeg` (builds the pictures).

### Optional parts

- **Halloy**: set `theme = "Hello Kitty"` at the top of `~/.config/halloy/config.toml`.
- **Spicetify**: `spicetify config current_theme HelloKitty color_scheme HelloKitty extensions hk-background.js && spicetify apply`.
  For a background picture, put any image at `~/.config/spicetify/Themes/HelloKitty/assets/background.jpg` (none ships here) and run `spicetify apply` again.
  The ◐ button in Spotify's top bar opens sliders for how bright the picture is and how see-through the panels are.
- **Brave**: `brave://extensions` → Developer mode → **Load unpacked** → pick the `brave-theme` folder.

## Pictures

The fastfetch picture is the Hello Kitty in `rice/art/kitty.png`. The lock screen gets lavender polka dots. To use your own pictures, create `~/.config/hypr-rices/hello-kitty.local.conf`:

```bash
FASTFETCH_IMAGE="$HOME/Pictures/my-kitty.png"   # a transparent PNG works best
LOCK_IMAGE="$HOME/Pictures/my-lockscreen.png"
```

then add the rice again (`hypr-rice add ...`) to rebuild them.

## Editing

| To change | File |
|---|---|
| Borders, rounding, gaps, blur, animations | `rice/hypr/look.lua` |
| Bar, launcher and notification colours | `rice/noctalia/palettes/HelloKitty.json` (each colour has a note) |
| Bar shape and outline | `rice/noctalia/zz-rice.toml` |
| Terminal colours and cursor trail | `rice/kitty/rice-theme.conf` |
| Fish and `ls` colours | `rice/fish/zz-rice.fish` |
| Lock screen | `rice/hyprlock/hyprlock.conf` |

Then run `hypr-rice apply hello-kitty`.

## License

MIT for the code and configs. Hello Kitty is a trademark of Sanrio; this is an unofficial fan rice. The pictures belong to their owners.
