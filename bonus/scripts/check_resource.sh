#!/bin/bash
set -e
min_disk=$1; min_ram=$2; min_cpu=$3;
status=0
if [ "$#" -ne 3 ]
    then echo "Usage: $0 min_disk min_ram min_cpu" ; exit 1
fi 
for arg in "$@"
do
if [[ ! "$arg" =~ ^[0-9]+$ ]]
    then exit 1
fi
done 
echo "===== SYSTEM INFORMATION ====="
echo "Hostname: $(hostname)"
echo "Operating system: $(uname)"

echo "------------------------------"

disk_res=$(df --output=avail -BG /| tail -1 | sed 's/[^0-9]//g')
echo "Your free space: ${disk_res} GiB" 
if [ "$disk_res" -lt "$min_disk" ]
    then echo "Not enouch space."; status=1
fi

ram_res=$(free -g | awk '/^Mem:/ {print $7}')
echo "Available RAM: ${ram_res} GiB"
if [ "$ram_res" -lt "$min_ram" ]
    then echo "Not enouch RAM"; status=1
fi

cpu_res=$(nproc)
echo "Your processing units: $cpu_res"
if [ "$cpu_res" -lt "$min_cpu" ]
    then echo "Not enouch processing units"; status=1
fi

echo "------------------------------"
if [ "$status" -eq 0 ]; then
    echo "All resource requirements are met."
else
    echo "Insufficient resources."
fi


echo "------------------------------"

exit "$status"