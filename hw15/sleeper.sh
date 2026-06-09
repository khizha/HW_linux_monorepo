#!/bin/bash
for i in {1..10}
do
	echo "$(date +"%H:%M:%S") $(ps -e | wc -l)"
#	sleep 5
done

cat /proc/cpuinfo > cpu_info.txt

grep "^NAME=" /etc/os-release > os_info.txt

grep "^NAME=" /etc/os-release | awk -F= '{print $2}' | tr -d '"' | awk '{print $1}' > os_name_only.txt

for i in {50..100}
do
	touch "$i.txt"
done

