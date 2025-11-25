#!/bin/bash

function random_path {
    echo `sudo bash -c "find / -maxdepth 2 -type d -writable | sort -R | tail -1 | grep -v -e "bin" -e "sbin" -e "run""`
}

function get_random_path {
    i=0
    while true; do
        rand_path=$(random_path)

        if [[ -d "${rand_path}" && ! -L "${rand_path}" ]]; then
            echo $rand_path
            break
        fi
    done
}

function create_folder_name {
    curr_date=$(date +"%d%m%y")
    folder_num="$1"
    
    folder_name_part=""
     if [ ${#folder_letters} -lt 4 ]; then
        for ((i=0; i<4; i++)); do
            local char_index=$((i % ${#folder_letters}))
            folder_name_part="${folder_name_part}${folder_letters:$char_index:1}"
        done
    else
        folder_name_part="${folder_letters:0:4}"
    fi

    unique_folder=""
    for ((j=0; j<folder_num; j++)); do
        local char_index=$((j % ${#folder_letters}))
        unique_folder="${unique_folder}${folder_letters:$char_index:1}"
    done

    echo "${folder_name_part}${unique_folder}_${curr_date}"
}

function create_file_name {
    file_name_part=$(echo "$file_letters" | cut -d. -f1)
    file_extension_part=$(echo "$file_letters" | cut -d. -f2)
    current_date=$(date +"%d%m%y")
    file_num="$1"

    file_base_name=""
    if [ ${#file_name_part} -lt 4 ]; then
        for ((i=0; i<4; i++)); do
            local char_index=$((i % ${#file_name_part}))
            file_base_name="${file_base_name}${file_name_part:$char_index:1}"
        done
    else
        file_base_name="${file_name_part:0:4}"
    fi
    
    unique_file=""
    for ((j=0; j<file_num; j++)); do
        local char_index=$((j % ${#file_name_part}))
        unique_file="${unique_file}${file_name_part:$char_index:1}"
    done

    echo "${file_base_name}${unique_file}_${current_date}.${file_extension_part}"
}

function make_dir {
    local folder_counter="$2"
    folder_name=$(create_folder_name "$folder_counter")
    folder_path="$1/${folder_name}"

    sudo mkdir -p "$folder_path"

    if [ $? -eq 0 ]; then
        echo "$folder_path - $(date +"%d-%m-%Y %H:%M:%S") - folder" >> log.txt
        echo "$folder_path"
    else
        echo ""
    fi
}

function make_file {
    local file_counter="$2"
    file_name=$(create_file_name "$file_counter")
    file_path="$1/${file_name}"

    local size_kb=$((const_size * 1024))
    sudo dd if=/dev/zero of="$file_path" bs=1024 count=$size_kb status=none 2>/dev/null

    if [ $? -eq 0 ]; then
        echo "$file_path - $(date +"%d-%m-%Y %H:%M:%S") - ${const_size}Mb" >> log.txt
    fi
}

function free_mem {
    df / -BM | awk 'NR==2 {print $4}' | sed 's/M//'
}

function mem_end {
    local free_mb=$(free_mem)

    if [[ $free_mb -lt 1024 ]]; then
        echo "true"
    else
        echo "false"
    fi
}

function start_create {
    local total_folders_created=0
    local total_files_created=0
   
    for (( i=1; i<=100; i++ )); do
        if [[ $(mem_end) == "true" ]]; then
            echo "Осталось менее 1ГБ свободного места!"
            return
        fi

        total_folders_created=$((total_folders_created + 1))
        
        dir_path=$(make_dir "$(get_random_path)" "$total_folders_created")

        if [ -n "$dir_path" ]; then
            local files_in_folder=$((RANDOM % 100 + 1))

            for ((j=1; j<=$files_in_folder; j++ )); do
                if [[ $(mem_end) == "true" ]]; then
                    echo "Осталось менее 1ГБ свободного места!"
                    return
                fi
                total_files_created=$((total_files_created + 1))
                make_file "$dir_path" "$j"
            done
        fi
    done 
}