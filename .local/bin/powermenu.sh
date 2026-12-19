#!/bin/sh
# Power menu using dmenu

LOCKER="slock"   # change to i3lock, xsecurelock, etc. if you use another locker

# Shared dmenu options: vertical list, case-insensitive
DMENU="dmenu -i -l 6"

# Ask a Yes/No question, succeeds only if "Yes" is chosen
confirm() {
    [ "$(printf 'No\nYes\n' | $DMENU -l 2 -p "$1?")" = "Yes" ]
}

choice=$(printf '%s\n' "Lock" "Logout" "Suspend" "Hibernate" "Reboot" "Shutdown" \
    | $DMENU -p "Power:")

# Exit quietly if the menu was closed with Escape
[ -z "$choice" ] && exit 0

case "$choice" in
    Lock)      "$LOCKER" ;;
    Logout)    confirm "Logout" && pkill -x dwm ;;
    Suspend)   systemctl suspend ;;
    Hibernate) confirm "Hibernate" && systemctl hibernate ;;
    Reboot)    confirm "Reboot" && systemctl reboot ;;
    Shutdown)  confirm "Shutdown" && systemctl poweroff ;;
esac
