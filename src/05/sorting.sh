#!/bin/bash

function sort_by_response () {
    for (( i=1; i<=5; i++ )); do
        log_file="../04/$i.log"
        if [[ -f $log_file ]]; then
            awk '{print $9 " " $0}' "$log_file"
        fi 
    done | sort -k1 >> sorted_by_response.log
}

function sort_by_unique_ip () {
    for (( i=1; i<=5; i++ )); do
        log_file="../04/$i.log"
        if [[ -f $log_file ]]; then
            awk '{print $1}' "$log_file"
        fi
    done | sort -u >> sorted_by_unique_ip.log
}

function sort_by_errors () {
    for (( i=1; i<=5; i++ )); do
        log_file="../04/$i.log"
        if [[ -f $log_file ]]; then
            awk '$9 >= 400' "$log_file"
        fi
    done >> sorted_by_errors.log
}

function sort_by_unique_ip_errors () {
    for (( i=1; i<=5; i++ )); do
        log_file="../04/$i.log"
        if [[ -f $log_file ]]; then
            awk '$9 >= 400 {print $1}' "$log_file"
        fi
    done | sort -u >> sorted_by_unique_ip_errors.log
}