#!/bin/sh

# 1. Add your status bar (e.g., slstatus or dwmblocks)
# slstatus &

# 2. Add your wallpaper daemon (e.g., feh or nitrogen)
# feh --bg-scale /path/to/your/wallpaper.jpg &

# 3. Add a compositor for transparency (e.g., picom)
# picom -b &

# 4. Launch DWM (MUST be the last line and must use 'exec')
#exec dwm

exec sh ~/.xinitrc
