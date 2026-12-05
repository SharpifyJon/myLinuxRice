#!/bin/bash

brt=$(cat /sys/class/backlight/amdgpu_bl1/brightness)
max=$(cat /sys/class/backlight/amdgpu_bl1/max_brightness)

result=$(( ($brt * 100 / $max) + ($brt * 100 % $max > 0) ))
echo $result
