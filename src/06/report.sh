#!/bin/bash

goaccess ../04/*.log -o ../06/report.html --log-format='%h - [%d:%t] - "%m %U %H" - %s - "%u"' --date-format="%d/%b/%Y" --time-format="%H:%M:%S"

echo "Отчёт сохранен в файле report.html"