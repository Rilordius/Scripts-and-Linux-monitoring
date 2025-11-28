## Part 7. Prometheus и Grafana

### 1. Установи и настрой Prometheus и Grafana на виртуальную машину.

Установим Prometheus командой `sudo apt install prometheus`.

Проверяем, что служба запущена и работает:

![1.1](Screenshots/1.1.png)   

Устанавливаем Grafana в папке /tmp командами:

`sudo apt-get install -y adduser libfontconfig1`
`wget https://dl.grafana.com/oss/release/grafana_10.0.0_amd64.deb`
`sudo dpkg -i grafana_10.0.0_amd64.deb`

Проверяем, что Grafana запущена и работает:

![1.2](Screenshots/1.2.png)  

Пробрасываем порты для работы в веб-интерфейсах Prometheus и Grafana и в браузере вводим `localhost:9090` - для Prometheus, `localhost:3000` - для Grafana.

![1.3](Screenshots/1.3.png)

![1.4](Screenshots/1.4.png)

![1.5](Screenshots/1.5.png)

### 2. Добавь на дашборд Grafana отображение ЦПУ, доступной оперативной памяти, свободное место и кол-во операций ввода/вывода на жестком диске.

![1.6](Screenshots/1.6.png)

### 3. Запусти свой bash-скрипт из Части 2.

### Посмотри на нагрузку жесткого диска (место на диске и операции чтения/записи).

![1.7](Screenshots/1.7.png)

После запуска скрипта виден рост нагрузки CPU, уменьшение объема свободной памяти на диске, уменьшение объема оперативной памяти, рост операций чтения и записи.

### 4. Установи утилиту stress и запусти команду stress -c 2 -i 1 -m 1 --vm-bytes 32M -t 10s

![1.8](Screenshots/1.8.png)

### Посмотри на нагрузку жесткого диска, оперативной памяти и ЦПУ.

![1.9](Screenshots/1.9.png)

Виден рост нагрузки CPU, уменьшение объема оперативной памяти, увеличение операций чтения и записи.