# Dark theme by End3r for weechat

![Preview](preview.png)

A dark WeeChat theme using a custom 256-color palette with muted greens, reds, and blues for nick colors, and a carefully tuned grayscale ramp for UI chrome. Designed to be easy on the eyes while keeping everything actually readable.

## Files

| File | Purpose |
|---|---|
| `snek-theme.sh` | Install script — applies the theme live via the WeeChat FIFO |
| `weechat.conf` | Full config — `[palette]` and `[color]` sections contain the theme |
| `logger.conf` | Backlog colors so scrollback history is legible after restart |

## Installation

WeeChat must be running.

```bash
bash snek-theme.sh
```

That's it. The script finds the WeeChat FIFO automatically and applies every setting live. No restart required.

## Manual installation

If you prefer to apply settings by hand, paste the `/set` commands from `snek-theme.sh` into WeeChat one block at a time.

Or, with WeeChat **stopped**, copy the `[palette]` and `[color]` sections from `weechat.conf` and the `[color]` section from `logger.conf` into your own config files.

## Requirements

- WeeChat 4.x
- A terminal with 256-color support and a dark background
- The `fifo` plugin enabled (on by default)
