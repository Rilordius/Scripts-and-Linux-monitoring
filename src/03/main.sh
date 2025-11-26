#!/bin/bash

sudo chmod +x *.sh

source ./parameters.sh
source ./clean.sh

check $1

check_character_mask() {
        if ! [[ $1 =~ ^[a-zA-Z]+$ ]]; then
            error "Маска имени должна содержать только английские буквы."
        fi
        }

if [[ $parameter = 1 ]]; then
    log_clearing
elif [[ $parameter = 2 ]]; then
    date_time_clearing
elif [[ $parameter = 3 ]]; then
    name_mask_clearing
fi