#ifndef CONFIG_H
#define CONFIG_H

// String used to delimit block outputs in the status.
#define DELIMITER "  "

// Maximum number of Unicode characters that a block can output.
#define MAX_BLOCK_OUTPUT_LENGTH 45

// Control whether blocks are clickable (needs dwm patched with statuscmd).
#define CLICKABLE_BLOCKS 1

// Control whether a leading delimiter should be prepended to the status.
#define LEADING_DELIMITER 0

// Control whether a trailing delimiter should be appended to the status.
#define TRAILING_DELIMITER 0

// X(icon, command, update interval in seconds, update signal)
#define BLOCKS(X)                                                              \
    X("󰙯 ", "~/.local/bin/statusbar/discord", 10, 4)                           \
    X(" ", "~/.local/bin/statusbar/cpu", 2, 2)                                 \
    X(" ", "free -h | awk '/^Mem:/ {print $3 \"/\" $2}'", 5, 3)                \
    X("󰃟 ", "brightnessctl -m | cut -d, -f4", 0, 6)                            \
    X(" ", "wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{if ($3==\"[MUTED]\") print \"muted\"; else printf \"%d%%\", $2*100}'", 0, 5) \
    X("󰃭 ", "date '+%a %d %b'", 60, 8)                                         \
    X("󰁹 ", "~/.local/bin/statusbar/battery", 30, 7)                           \
    X("󰥔 ", "date '+%H:%M'", 30, 9)
#endif
