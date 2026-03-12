#!/bin/bash

LOG_FILE='main.log'
USER_NAME=$(whoami)

echo "--- STARTING the test for $USER_NAME ---" | tee -a $LOG_FILE

echo '[1\3] тест сети'
if ping -c 1 google.com &> /dev/null
then
    echo 'сеть есть' >> $LOG_FILE
else
    echo 'сети нет' >> $LOG_FILE
fi

echo '[2\3] очистка кэша'
sudo dnf clean dbcache >> $LOG_FILE 2>&1

echo '[3\3] сводка:'
free -h >> $LOG_FILE

echo "--- END: $(date) ---" >> $LOG_FILE
echo "отчёт сохранён в $LOG_FILE"