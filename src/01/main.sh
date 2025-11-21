#!/bin/bash

sudo rm -f log.txt 2>/dev/null

sudo chmod +x *.sh

source ./validation.sh
source ./create_files_and_folders.sh

sudo touch log.txt
sudo chmod 666 log.txt

check $1 $2 $3 $4 $5 $6
start_create