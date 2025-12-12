# Part 9. Дополнительно. Свой node_exporter

	1. Устанавливаем nginx:

![1.1](Screenshots/install_nginx.png) 

	2. Меняем конфигурационный файл Prometheus: 

![1.2](Screenshots/conf_prometheus.png) 

Указываем название metrics (наш файл, куда записываются метрики), указываем порт. Командa `sudo vim /etc/prometheus/prometheus.yml`.

	3. Меняем конфигурационный файл Nginx: 

![1.3](Screenshots/conf_nginx.png) 

Команда `sudo vim /etc/nginx/nginx.conf`.

Добавляем функцию server с указанием порта как в Prometheus (в нашем случае 8080), чтобы Nginx работал как прокси-сервер и передавал файл metrics.html по адресу `localhost:8080/metrics`

	4. Проверяем в Prometheus что все работает:

![1.4](Screenshots/prom_targets.png) 

Состояние Up.

	5. Запускаем скрипт из второго задания, смотрим на метрики:

![1.5](Screenshots/script.png) 


Как видим из метрик, выросла нагрзка ЦПУ, уменьшился объем свободной памяти, уменьшился объем свободной оперативной памяти


Запускаем команду `stress -c 2 -i 1 -m 1 --vm-bytes 32M -t 10s`, смотрим на метрики:

![1.6](Screenshots/stress.png) 

Как видим, нагрузка ЦПУ возрасла до 24%.