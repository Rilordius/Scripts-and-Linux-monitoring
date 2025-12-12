#!/bin/bash

while true; do
    CPU="$(mpstat 1 1 | awk '/Average:/ {print 100-$NF}')"
    Disk_Space="$(df / | awk '/\// {print $2}')"
    Disk_Space_Used="$(df / | awk '/\// {print $3}')"
    Memory="$(free -b | awk '/Mem:/ {print $3}')"
    Memory_Used="$(free -b | awk '/Mem:/ {print $2}')"

    cat <<EOF >metrics.html
# HELP cpu
# TYPE cpu gauge
cpu $CPU
# HELP disk_space
# TYPE disk_space gauge
disk_space $Disk_Space
# HELP disk_space_used
# TYPE disk_space_used gauge
disk_space_used $Disk_Space_Used
# HELP memory
# TYPE memory gauge
memory $Memory
# HELP memory_used
# TYPE memory_used gauge
memory_used $Memory_Used
EOF

    sleep 3
done

