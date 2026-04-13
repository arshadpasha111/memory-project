#!/bin/bash

LOGFILE="memory.log"
THRESHOLD=30

USAGE=$(free | awk '/Mem/ {printf("%.0f"), ($2-$7)/$2 * 100}')

echo "Current Usage: $USAGE%" >> $LOGFILE

if [ $USAGE -gt $THRESHOLD ]; then
    echo "WARNING: High Memory Usage - $USAGE%" >> $LOGFILE
    sync
    echo 3 | sudo tee /proc/sys/vm/drop_caches
    echo "Cache Cleared" >> $LOGFILE
fi

