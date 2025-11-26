#!/bin/bash

random_ip () {
    echo "$((RANDOM%223+1)).$((RANDOM%225)).$((RANDOM%225)).$((RANDOM%225))"
}

create_logs () {

    response_codes=(200 201 400 401 403 404 500 501 502 503)
    #200 OK: Означает, что обмен между пользователем и сервером завершен и прошел успешно.
    #201 Created: В результате успешного выполнения был создан новый ресурс. Сервер-источник должен создать ресурс перед тем, как отправлять код 201.
    #400 Bad request: Запрос не может быть исполнен ввиду синтаксической ошибки. Клиент должен исправить запрос, чтобы сервер мог его обработать.
    #401 Unauthorized: Попытка авторизации была отклонена по тем данным, которые предоставил пользователь. Пользователь совершает запрос к серверу, используя неправильные данные авторизации (имя пользователя и/или пароль).
    #403 Forbidden: Пользователь пытается осуществить доступ к ресурсу, к которому у него нет доступа. Сервер понял запрос, но отказывается его выполнять из-за ограничений в доступе клиента к указанному ресурсу.
    #404 Not Found: Запрошенный ресурс не может быть найден. Страницу переместили или удалили.
    #500 Internal server error: Данная ошибка говорит о внутренней ошибке сервера. Сервер столкнулся с непредвиденной ситуацией, которая помешала ему выполнить запрос.
    #501 Not Implemented: Сервер не поддерживает функциональность, необходимую для выполнения запроса клиента. Сервер не поддерживает нормальные протоколы запроса, вроде GET, OPTIONS, HEAD, POST и т.д.
    #502 Bad Gateway: Сервер, выступающий в роли шлюза, не может получить допустимый ответ от сервера выше по иерархии.
    #503 Server Unavailable: Сервер не имеет возможности обрабатывать запросы по техническим причинам. В основном, это состояние является временным.

    methods=("GET" "POST" "PUT" "PATCH" "DELETE")

    agents=("Mozilla" "Google Chrome" "Opera" "Safari" "Internet Explorer" "Microsoft Edge" "Crawler and bot" "Library and net tool")

    urls=("/about" "/contact" "/services" "/blog" "/products")

    for i in {1..5}; do

        entries_number=$((RANDOM%901+100))

        sort_file=$(mktemp)
        
        for (( j=1; j<=$entries_number; j++ )); do
            ip=$(random_ip)
            response_code=${response_codes[$RANDOM % ${#response_codes[@]} ]}
            method=${methods[$RANDOM % ${#methods[@]} ]}

            hour=$(printf "%02d" $((RANDOM%23)))
            minute=$(printf "%02d" $((RANDOM%59)))
            second=$(printf "%02d" $((RANDOM%59)))
            
            day=$(printf "%02d" "$i")
            month=$(date +%b)
            year=$(date +%Y)
            date="$day/$month/$year:$hour:$minute:$second"

            sortable_time=$(date -d "${year}-${month}-${day} ${hour}:${minute}:${second}" +"%Y%m%d%H%M%S" 2>/dev/null || echo "${year}${month}${day}${hour}${minute}${second}")
            
            agent=${agents[$RANDOM % ${#agents[@]} ]}
            url=${urls[$RANDOM % ${#urls[@]} ]}

            echo "$sortable_time | $ip - [$date] - \"$method $url HTTP/1.1\" - $response_code - \"$agent\"" >> $sort_file
        done
        sort $sort_file | cut -d'|' -f2- > $i.log
        rm $sort_file
    done
}