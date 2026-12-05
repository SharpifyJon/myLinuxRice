#!/bin/bash

STATE_FILE="/tmp/polybarWlan.state"

# Create default state if file doesn't exist
if [ ! -f "$STATE_FILE" ]; then
    echo "short" > "$STATE_FILE"
fi

IFACE="wlan0"

# Read current state
STATE=$(cat "$STATE_FILE")

case "$STATE" in
    short)
        ESSID=$(nmcli -t -f active,ssid dev wifi | grep '^yes' | cut -d: -f2)

        if [ -n "$ESSID" ]; then
            echo "%{F-}${ESSID}%{F-}"
        else
            echo ""
        fi

	;;
    full)
        ESSID=$(nmcli -t -f active,ssid dev wifi | grep '^yes' | cut -d: -f2)
        IP=$(ip -4 -o addr show "$IFACE" | awk '{print $4}' | cut -d/ -f1)

        if [ -n "$ESSID" ]; then
            echo "%{F#F0C674}${IFACE}%{F-} ${ESSID} ${IP}"
        else
            echo ""
        fi
        ;;

    *)
        echo "Unknown state: $STATE"
        ;;
esac
