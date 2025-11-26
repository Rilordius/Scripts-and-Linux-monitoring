#!/bin/bash

function log_clearing {
    logs="$(cat ../log.txt | awk -F'  ' '{print $1}')"
    path='^\/'

    for i in $logs; do
        if [[ $i =~ $path ]]; then
            sudo rm -rf $i
        fi
    done
}

function date_time_clearing {

    read -p "Введите начало периода, в котором ищете файлы для удаления (пример: YYYY-MM-DD HH:MM): " start_time
    read -p "Введите конец периода, в котором ищете файлы для удаления (пример: YYYY-MM-DD HH:MM): " end_time

    if ! [[ "$start_time" =~ [0-9]{4}-[0-9]{2}-[0-9]{2}[[:space:]][0-9]{2}:[0-9]{2}$ ]] || ! [[ "$end_time" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}[[:space:]][0-9]{2}:[0-9]{2}$ ]]; then             
        echo "Формат даты должен быть "2025-11-26 14:47""
        exit 1
    fi

    sudo find / -type f -newermt "$start_time" -not -newermt "$end_time" 2>/dev/null -exec rm -f {} \;
}

function name_mask_clearing {
    read -p "Введите маску имени (например: foldername_$(date '+%d%m%Y') или filename_$(date '+%d%m%Y').ext): " name_mask

    find / -type f -name "*$name_mask*" 2>/dev/null | bash -c "sudo xargs rm -r 2>/dev/null"
    find / -type d -name "*$name_mask*" 2>/dev/null | bash -c "sudo xargs rm -r 2>/dev/null"
}