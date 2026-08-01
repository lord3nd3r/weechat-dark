#!/usr/bin/env bash
# dark-theme.sh — apply End3r's dark weechat theme via the FIFO
# Usage: bash dark-theme.sh
# WeeChat must be running.

FIFO=$(ls "${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"/weechat/weechat_fifo_* 2>/dev/null | head -1)

if [[ -z "$FIFO" ]]; then
    echo "Error: WeeChat FIFO not found. Is WeeChat running?" >&2
    exit 1
fi

send() { echo "core.weechat $1" > "$FIFO"; sleep 0.05; }

# Palette (custom RGB)
send '/set weechat.palette.67 "88,110,140"'
send '/set weechat.palette.73 "80,120,120"'
send '/set weechat.palette.108 "90,130,100"'
send '/set weechat.palette.131 "150,90,90"'
send '/set weechat.palette.137 "150,130,90"'
send '/set weechat.palette.139 "120,110,140"'
send '/set weechat.palette.143 "140,140,100"'
send '/set weechat.palette.232 "12,12,12"'
send '/set weechat.palette.233 "18,18,18"'
send '/set weechat.palette.234 "22,22,22"'
send '/set weechat.palette.235 "28,28,28"'
send '/set weechat.palette.236 "38,38,38"'
send '/set weechat.palette.238 "58,58,58"'
send '/set weechat.palette.240 "88,88,88"'
send '/set weechat.palette.242 "108,108,108"'
send '/set weechat.palette.244 "128,128,128"'
send '/set weechat.palette.245 "140,140,140"'
send '/set weechat.palette.247 "160,160,160"'
send '/set weechat.palette.250 "188,188,188"'
send '/set weechat.palette.252 "210,210,210"'

# Colors
send '/set weechat.color.bar_more 244'
send '/set weechat.color.chat 250'
send '/set weechat.color.chat_bg default'
send '/set weechat.color.chat_buffer 250'
send '/set weechat.color.chat_channel 245'
send '/set weechat.color.chat_day_change 244'
send '/set weechat.color.chat_delimiters 247'
send '/set weechat.color.chat_highlight 232'
send '/set weechat.color.chat_highlight_bg 137'
send '/set weechat.color.chat_host 250'
send '/set weechat.color.chat_inactive_buffer 247'
send '/set weechat.color.chat_inactive_window 247'
send '/set weechat.color.chat_nick 245'
send '/set weechat.color.chat_nick_colors "67,108,131,137,139,143,73,66,95,101,103,104,110,138,145,102"'
send '/set weechat.color.chat_nick_offline 247'
send '/set weechat.color.chat_nick_offline_highlight 250'
send '/set weechat.color.chat_nick_offline_highlight_bg 236'
send '/set weechat.color.chat_nick_other 245'
send '/set weechat.color.chat_nick_prefix 245'
send '/set weechat.color.chat_nick_self 252'
send '/set weechat.color.chat_nick_suffix 245'
send '/set weechat.color.chat_prefix_action 137'
send '/set weechat.color.chat_prefix_buffer 244'
send '/set weechat.color.chat_prefix_buffer_inactive_buffer 245'
send '/set weechat.color.chat_prefix_error 131'
send '/set weechat.color.chat_prefix_join 108'
send '/set weechat.color.chat_prefix_more 244'
send '/set weechat.color.chat_prefix_network 247'
send '/set weechat.color.chat_prefix_quit 131'
send '/set weechat.color.chat_prefix_suffix 245'
send '/set weechat.color.chat_read_marker 247'
send '/set weechat.color.chat_read_marker_bg default'
send '/set weechat.color.chat_server 244'
send '/set weechat.color.chat_tags 245'
send '/set weechat.color.chat_time 247'
send '/set weechat.color.chat_time_delimiters 245'
send '/set weechat.color.chat_value 245'
send '/set weechat.color.chat_value_null 245'
send '/set weechat.color.emphasized 232'
send '/set weechat.color.emphasized_bg 137'
send '/set weechat.color.input_actions 108'
send '/set weechat.color.input_text_not_found 131'
send '/set weechat.color.item_away 137'
send '/set weechat.color.nicklist_away 250'
send '/set weechat.color.nicklist_group 244'
send '/set weechat.color.separator 245'
send '/set weechat.color.status_count_highlight 137'
send '/set weechat.color.status_count_msg 245'
send '/set weechat.color.status_count_other 245'
send '/set weechat.color.status_count_private 67'
send '/set weechat.color.status_data_highlight 137'
send '/set weechat.color.status_data_msg 245'
send '/set weechat.color.status_data_other 245'
send '/set weechat.color.status_data_private 67'
send '/set weechat.color.status_filter 108'
send '/set weechat.color.status_more 137'
send '/set weechat.color.status_mouse 108'
send '/set weechat.color.status_name 250'
send '/set weechat.color.status_name_insecure 131'
send '/set weechat.color.status_name_tls 245'
send '/set weechat.color.status_number 244'

# Logger backlog
send '/set logger.color.backlog_line 247'
send '/set logger.color.backlog_end 245'

echo "Theme applied."
