#!/bin/bash
PID=$(pgrep test)
OLD_PID=$(cat /opt/monitoring/pid_file)
PID_FILE=/opt/monitoring/pid_file
TEST_MONITORING=$(curl -s --connect-timeout 10 https://test.com/monitoring/test/api)
MONITORING_LOG=/var/log/monitoring.log
if [ $PID ]; then
        if [ $PID -ne $OLD_PID ]; then
        echo $(date '+%Y-%m-%d %H:%M:%S') Процесс test перезагрузился >> $MONITORING_LOG
        echo $PID > $PID_FILE
        fi

        if [ "$TEST_MONITORING" ]; then
        curl -s -X POST -d "test_status=running" https://test.com/monitoring/test/api > /dev/null
        else
        echo $(date '+%Y-%m-%d %H:%M:%S') Сервис мониторинга не дступен  >> $MONITORING_LOG      
        fi
fi
