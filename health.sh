#!/bin/bash
# VM Health Check Script

cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
mem=$(free | grep Mem | awk '{print $3/$2 * 100.0}')
disk=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')

if [ $(echo "$cpu < 60" | bc) -eq 1 ] && \
   [ $(echo "$mem < 60" | bc) -eq 1 ] && \
   [ $disk -lt 60 ]; then
   echo "healthy"
else
   echo "not healthy"
fi

