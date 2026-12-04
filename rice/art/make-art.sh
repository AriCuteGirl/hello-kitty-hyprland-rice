#!/usr/bin/env bash
# Builds the rice's images, so no Sanrio art ships in this repo.
#   fastfetch.png  terminal logo (your own picture, or a pixel bow)
#   lock.png       hyprlock background (your own picture, or berry polka dots)
#   preview.png    card picture for the rice switcher
#
# Usage: make-art.sh <output dir>
# Optional settings in ~/.config/hypr-rices/hello-kitty.local.conf (shell syntax):
#   FASTFETCH_IMAGE=/path/to/kitty.png   (a transparent PNG works best)
#   LOCK_IMAGE=/path/to/lockscreen.png
set -Eeuo pipefail

OUT="${1:?usage: make-art.sh <output dir>}"
mkdir -p "$OUT"
LOCAL_CONF="${XDG_CONFIG_HOME:-$HOME/.config}/hypr-rices/hello-kitty.local.conf"
# shellcheck disable=SC1090
[[ -f "$LOCAL_CONF" ]] && source "$LOCAL_CONF"

command -v ffmpeg >/dev/null || { echo "make-art.sh: ffmpeg is missing, no pictures made" >&2; exit 0; }
ff(){ ffmpeg -v error -y "$@"; }

BOW=0xFF3B5C; EDGE=0xB0123A; SHINE=0xFF8FB1; KNOT=0xE0284A

# ---------- fastfetch logo ----------
FASTFETCH_IMAGE="${FASTFETCH_IMAGE:+$(eval echo "$FASTFETCH_IMAGE")}"
if [[ -n "${FASTFETCH_IMAGE:-}" && -f "$FASTFETCH_IMAGE" ]]; then
  ff -i "$FASTFETCH_IMAGE" -vf "scale='if(gt(ih,600),-2,iw)':'min(ih,600)':flags=lanczos,format=rgba" "$OUT/fastfetch.png"
  echo "fastfetch.png: $FASTFETCH_IMAGE"
else
  # 16x11 pixel bow on a transparent background, blown up 30x
  b(){ printf 'drawbox=x=%s:y=%s:w=%s:h=%s:c=%s@1:t=fill:replace=1,' "$@"; }
  chain="format=rgba,"
  # outlines
  chain+=$(b 1 2 6 7 $EDGE)$(b 0 3 1 5 $EDGE)$(b 2 1 3 1 $EDGE)$(b 2 9 3 1 $EDGE)
  chain+=$(b 9 2 6 7 $EDGE)$(b 15 3 1 5 $EDGE)$(b 11 1 3 1 $EDGE)$(b 11 9 3 1 $EDGE)
  # wings
  chain+=$(b 1 3 5 5 $BOW)$(b 2 2 3 1 $BOW)$(b 2 8 3 1 $BOW)
  chain+=$(b 10 3 5 5 $BOW)$(b 11 2 3 1 $BOW)$(b 11 8 3 1 $BOW)
  # shine
  chain+=$(b 2 3 2 1 $SHINE)$(b 2 4 1 1 $SHINE)$(b 12 3 2 1 $SHINE)$(b 12 4 1 1 $SHINE)
  # knot
  chain+=$(b 6 3 4 5 $EDGE)$(b 7 4 2 3 $KNOT)$(b 7 4 1 1 $SHINE)
  chain+="scale=480:330:flags=neighbor"
  ff -f lavfi -i "color=c=black@0:s=16x11,format=rgba" -vf "$chain" -frames:v 1 "$OUT/fastfetch.png"
  echo "fastfetch.png: pixel bow (set FASTFETCH_IMAGE in $LOCAL_CONF to use your own picture)"
fi

# ---------- lock screen ----------
LOCK_IMAGE="${LOCK_IMAGE:+$(eval echo "$LOCK_IMAGE")}"
if [[ -n "${LOCK_IMAGE:-}" && -f "$LOCK_IMAGE" ]]; then
  ff -i "$LOCK_IMAGE" -vf "scale=1920:1080:force_original_aspect_ratio=increase,crop=1920:1080" "$OUT/lock.png"
  echo "lock.png: $LOCK_IMAGE"
else
  # lavender night with soft polka dots (every other row shifted half a step)
  dot='lte(hypot(mod(X+40*mod(floor(Y/80),2),80)-40,mod(Y,80)-40),11)'
  ff -f lavfi -i "color=c=0x221C2A:s=1920x1080" -vf "format=rgb24,\
geq=r='if($dot,0x4A,0x22)':g='if($dot,0x3F,0x1C)':b='if($dot,0x5A,0x2A)',\
vignette=PI/4" -frames:v 1 "$OUT/lock.png"
  echo "lock.png: polka dots (set LOCK_IMAGE in $LOCAL_CONF to use your own picture)"
fi

# ---------- switcher card ----------
if [[ -f "$OUT/lock.png" && -f "$OUT/fastfetch.png" ]]; then
  ff -i "$OUT/lock.png" -i "$OUT/fastfetch.png" -filter_complex "\
[0]scale=640:360,eq=brightness=0.05:saturation=1.2[bg];\
[1]scale=-2:220[ff];\
[bg][ff]overlay=x=(W-w)/2:y=(H-h)/2-10,\
drawbox=x=0:y=350:w=160:h=10:c=0xFFB5E8:t=fill,drawbox=x=160:y=350:w=160:h=10:c=0xE8A0B4:t=fill,\
drawbox=x=320:y=350:w=160:h=10:c=0xA8D8EA:t=fill,drawbox=x=480:y=350:w=160:h=10:c=0x6FA9C6:t=fill" \
    -frames:v 1 "$OUT/preview.png"
  echo "preview.png: switcher card"
fi
