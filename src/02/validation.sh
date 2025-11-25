#!/bin/bash

function check {
    if [ "$#" -ne 3 ]; then
        echo "Введите 3 параметра!"
        exit 1
    else
        if [[ $1 =~ ^[a-zA-Z]{1,7}$ ]]; then
            export folder_letters=$1
        else
            echo "Должно быть введено от 1 до 7 английских букв!"
            exit 1
        fi

        if [[ $2 =~ ^([a-zA-Z]{1,7})\.([a-zA-Z]{1,3}$) ]]; then
            export file_letters=$2
        else
            echo "В названии файла должно быть не более 7 английских букв, в расширении не более 3 английских букв"
            exit 1
        fi

        if [[ "$3" =~ ^([0-9]+)Mb$ ]] && [ ${BASH_REMATCH[1]} -gt 0 ] && [ ${BASH_REMATCH[1]} -le 100 ]; then
            export file_size=$3
            export const_size=${BASH_REMATCH[1]}
        else
            echo "Некорректный размер файла, должен быть от 1Mb до 100Mb!"
            exit 1
        fi
    fi
}