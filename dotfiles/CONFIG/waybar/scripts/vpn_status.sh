#!/bin/bash

VPN_PID_FILE="/tmp/vpn_waybar.pid"

if [ -f "$VPN_PID_FILE" ] && ps -p "$(cat $VPN_PID_FILE)" > /dev/null 2>&1; then
    echo "Connected 󰆧"
else
    echo "Disconnected 󰆧"
fi
