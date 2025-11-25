#!/bin/bash

sudo rm -f log.txt 2>/dev/null

sudo chmod +x *.sh

source ./validation.sh
source ./creation.sh

start_time=$(date +%s)
run_time_start=`date +"%d-%m-%Y %H:%M:%S"`

sudo touch log.txt
sudo chmod 666 log.txt

check $1 $2 $3
start_create

end_time=$(date +%s)
run_time_end=`date +"%d-%m-%Y %H:%M:%S"`
run_time=$((end_time - start_time))

echo "Время старта скрипта: $run_time_start" >> log.txt
echo "Время окончания скрипта: $run_time_end" >> log.txt
echo "Время исполнения скрипта: $run_time" >> log.txt

echo "Время старта скрипта: $run_time_start"
echo "Время окончания скрипта: $run_time_end"
echo "Время исполнения скрипта: $run_time секунд"