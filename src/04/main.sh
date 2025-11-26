#!/bin/bash

bold=$(tput bold)
normal=$(tput sgr0)

main() {
    source "$(project_path)/logs_generate.sh"
    create_logs
}

project_path() {
    SOURCE=${BASH_SOURCE[0]}
    while [ -L "$SOURCE" ]; do
        DIR=$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )
        SOURCE=$(readlink "$SOURCE")
        [[ $SOURCE != /* ]] && SOURCE=$DIR/$SOURCE
    done
    DIR=$( cd -P "$( dirname "$SOURCE" )" > /dev/null 2>&1 && pwd )
    echo $DIR
}

main "$@"