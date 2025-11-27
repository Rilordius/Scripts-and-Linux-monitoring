#!/bin/bash

chmod +x *.sh

source ./report.sh

function main () {
    goaccess ../04/*.log \
    --log-format='%h - [%d:%t] - "%m %U %H" - %s - "%u"' \
    --date-format="%d/%b/%Y" \
    --time-format="%H:%M:%S"
}
main "$@"