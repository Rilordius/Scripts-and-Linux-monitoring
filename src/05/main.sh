#!/bin/bash

chmod +x *.sh

source ./parameters.sh
source ./validation.sh
source ./sorting.sh

check $1

if [[ $parameter = 1 ]]; then
    sort_by_response
elif [[ $parameter = 2 ]]; then
    sort_by_unique_ip
elif [[ $parameter = 3 ]]; then
    sort_by_errors
elif [[ $parameter = 4 ]]; then
    sort_by_unique_ip_errors
fi

dir_name=$(dirname $0)
. ${dir_name}/validation.sh
. ${dir_name}/parameters.sh

