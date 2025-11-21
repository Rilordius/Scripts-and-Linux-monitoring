#!/bin/bash

function check {
    if [ "$#" -ne 6 ]; then
        echo "Введите 6 параметров!"
        exit 1
    else
        if [[ "$1" =~ ^/ ]] && [ ! -z "$1" ]; then
            absolute_path=$1
        else
            echo "Такой директории не существует!"
            exit 1  
        fi

        if [[ $2 =~ ^[0-9]+$ ]];then
            folders_count=$2
        else
            echo "Неверное количество папок!"
            exit 1
        fi

        if [[ $3 =~ ^[a-zA-Z]{1,7}$ ]]; then
            folder_letters=$3
        else
            echo "Должно быть введено от 1 до 7 английских букв!"
            exit 1
        fi

        if [[ $4 =~ ^[0-9]+$ ]]; then
            file_count=$4
        else   
            echo "Неверное количество файлов!"
            exit 1
        fi

        if [[ $5 =~ ^([a-zA-Z]{1,7})\.([a-zA-Z]{1,3}$) ]]; then
            file_letters=$5
        else
            echo "В названии файла должно быть не более 7 английских букв, в расширении не более 3 английских букв"
            exit 1
        fi

        if [[ "$6" =~ ^([0-9]+)kb$ ]] && [ ${BASH_REMATCH[1]} -gt 0 ] && [ ${BASH_REMATCH[1]} -le 100 ]; then
            file_size=$6
            const_size=${BASH_REMATCH[1]}
        else
            echo "Некорректный размер файла, должен быть от 1kb до 100kb!"
            exit 1
        fi
    fi
}