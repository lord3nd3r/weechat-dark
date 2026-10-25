# Dark theme by End3r for weechat

[![Donate - PayPal](https://img.shields.io/badge/Donate-PayPal-0070ba?style=for-the-badge&logo=paypal&logoColor=white)](https://3nd3r.net/paypal) [![Donate - Cash App](https://img.shields.io/badge/Donate-Cash%20App-00d632?style=for-the-badge&logo=cashapp&logoColor=white)](https://3nd3r.net/cashapp) [![Donate - Venmo](https://img.shields.io/badge/Donate-Venmo-008cff?style=for-the-badge&logo=venmo&logoColor=white)](https://3nd3r.net/venmo) [![Donate - BTC](https://img.shields.io/badge/Donate-BTC-f7931a?style=for-the-badge&logo=bitcoin&logoColor=white)](https://3nd3r.net/btc)

![Preview](preview.png)

A dark WeeChat theme using a custom 256-color palette with muted greens, reds, and blues for nick colors, and a carefully tuned grayscale ramp for UI chrome. Designed to be easy on the eyes while keeping everything actually readable.

## Files

| File | Purpose |
|---|---|
| `dark-theme.sh` | Install script — applies the theme live via the WeeChat FIFO |
| `weechat.conf` | Full config — `[palette]` and `[color]` sections contain the theme |
| `logger.conf` | Backlog colors so scrollback history is legible after restart |

## Installation

WeeChat must be running.

```bash
bash dark-theme.sh
```

That's it. The script finds the WeeChat FIFO automatically and applies every setting live. No restart required.

## Manual installation

If you prefer to apply settings by hand, paste the `/set` commands from `dark-theme.sh` into WeeChat one block at a time.

Or, with WeeChat **stopped**, copy the `[palette]` and `[color]` sections from `weechat.conf` and the `[color]` section from `logger.conf` into your own config files.

## Requirements

- WeeChat 4.x
- A terminal with 256-color support and a dark background
- The `fifo` plugin enabled (on by default)
