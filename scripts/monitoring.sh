#!/bin/bash
DATE=$(date)
CPU=$(top -bn1 | grep load | awk '{printf "%.2f", $(NF-2)}')
MEM=$(free -m | awk 'NR==2{printf "%s/%sMB", $3,$2 }')
DISK=$(df -h / | awk 'NR==2{print $5}')


echo "$DATE CPU:$CPU MEM:$MEM DISK:$DISK" >> /var/log/system_monitor
