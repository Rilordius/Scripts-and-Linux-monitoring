#!/bin/bash

function check {
    if [[ $1 =~ ^[1-3]+$ ]]; then
        export parameter=$1
    else
        echo "Введите числовой параметр от 1 до 3!"
        exit 1
    fi
}