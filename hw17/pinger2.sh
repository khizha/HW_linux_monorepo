#!/bin/bash

read -p "Enter IP address: " address

# счетчик неуспешных ping'ов
ping_failed=0

while true
do
   #ping_result=$(ping -c 1 "$address")

    # если пинг выполнится нормально, будем искать время его выполнения
    if ping -c 1 "$address" 
    then
        ping_failed=0

        #  получаем время выполнения ping'а
        ping_time=$(ping -c 1 "$address" | grep "time=" | cut -d "=" -f4 | cut -d " " -f1)
     
        # отбрасываем дробную часть ping_time, т.к. -gt работает только с целыми числами
        ping_time=${ping_time%.*}
 
        if [ "$ping_time" -gt 100 ] 2>/dev/null
        then
            echo "Ping time exceeds 100 ms: ${ping_time} ms"
        fi
    else
        #  если пинг был неуспешным, считаем неуспешные попытки
        ping_failed=$((ping_failed + 1))
     
        echo "Ping failed ($ping_failed/3)"

        if [ "$ping_failed" -eq 3 ]
        then
            echo "Ping failed three times in a row!"
            ping_failed=0 #обнуляем счетчик ошибочных ping'ов
        fi
    fi
    
    sleep 1
done
