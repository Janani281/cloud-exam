#!/bin/bash

usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

echo "Root (/) Partition Usage: $usage%"

if [ "$usage" -gt 80 ]; then
    echo "⚠️ Warning: Disk usage is above 80%!"
else
    echo "✅ Disk usage is under control."
fi