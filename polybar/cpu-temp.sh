#!/bin/bash

cpuUsage=`mpstat 1 1 | awk '/Average/ {print 100 - $NF}'`
cpuUsage=${cpuUsage%.*}

cpuTemp=$(< /sys/class/thermal/thermal_zone0/temp)
cpuTemp=$(($cpuTemp / 1000))
echo "$cpuUsage% ${cpuTemp}C"
