#!/bin/bash

percent=$( cat /sys/class/power_supply/BAT0/capacity )
charging=$( cat /sys/class/power_supply/BAT0/status )

if [ "$charging" = "Charging" ]; then
    echo -n "%{F#88ff88}+%{F-}"
else
    echo -n "%{F#ff5555}-%{F-}"
fi

if [ $percent -lt 10 ]; then
    echo "%{F#ff5555}$percent%{F-}"
else
    echo $percent
fi
