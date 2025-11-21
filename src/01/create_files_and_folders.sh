#!/bin/bash

function create_folder_name {
    curr_date=$(date +"%d%m%y")
    local folder_num="$1"

    if [ ${#folder_letters} -lt 4 ]; then
        min_length_folder=4
    else
        min_length_folder=${#folder_letters}
    fi

    folder_name_part=""
    while [ ${#folder_name_part} -lt $min_length_folder ]; do
        folder_name_part="${folder_name_part}${folder_letters}"
    done

    folder_name_part="${folder_name_part:0:$min_length_folder}"

    local unique_folder=""
    for ((j=0; j<folder_num; j++)); do
        unique_folder="${unique_folder}${folder_letters}"
    done
    unique_folder="${unique_folder:0:folder_num}"

    echo "${folder_name_part}${unique_folder}_${curr_date}"
}

function create_file_name {
    file_name_part=$(echo "$file_letters" | cut -d. -f1)
    file_extension_part=$(echo "$file_letters" | cut -d. -f2)
    current_date=$(date +"%d%m%y")
    local file_num="$1"

    if [ ${#file_name_part} -lt 4 ]; then
        min_length_file=4
    else
        min_length_file=${#file_name_part}
    fi

    file_base_name=""
    while [ ${#file_base_name} -lt $min_length_file ]; do
        file_base_name="${file_base_name}${file_name_part}"
    done
    file_base_name="${file_base_name:0:$min_length_file}"

    local unique_file=""
    for ((j=0; j<file_num; j++)); do
        unique_file="${unique_file}${file_name_part}"
    done
    unique_file="${unique_file:0:file_num}"


    echo "${file_base_name}${unique_file}_${current_date}.${file_extension_part}"
}

function make_dir {
    local folder_counter="$2"
    folder_name=$(create_folder_name "$folder_counter")
    folder_path="$1/${folder_name}"

    sudo mkdir -p "$folder_path"

    echo "$folder_path - $(date +"%d-%m-%Y %H:%M:%S") - folder" >> log.txt

    echo "$folder_path"
}

function make_file {
    local file_counter="$2"
    file_name=$(create_file_name "$file_counter")
    file_path="$1/${file_name}"

    sudo dd if=/dev/zero of="$file_path" bs=1024 count=$const_size status=none 2>/dev/null

    echo "$file_path - $(date +"%d-%m-%Y %H:%M:%S") - ${const_size}kb" >> log.txt
}

function free_mem {
    df / -BM | awk 'NR==2 {print $4}' | sed 's/M//'
}

function mem_end {
    if [[ $(free_mem) -lt 1024 ]]; then
        echo "true"
    else
        echo "false"
    fi
}

function start_create {

    sudo mkdir -p "$absolute_path"

    local total_folder_counter=0
    local total_file_counter=0
   
    for (( i=1; i<=$folders_count; i++ )); do
        if [[ $(mem_end) == "true" ]]; then
            echo "Осталось менее 1ГБ свободного места!"
            exit 1
        fi

        total_folder_counter=$((total_folder_counter + 1))
        
        dir_path=$(make_dir "$absolute_path" "$total_folder_counter")

        for ((j=1; j<=$file_count; j++ )); do
            if [[ $(mem_end) == "true" ]]; then
                echo "Осталось менее 1ГБ свободного места!"
                exit 1
            fi
            total_file_counter=$((total_file_counter + 1))
            make_file "$dir_path" "$total_file_counter"
        done
    done 
}