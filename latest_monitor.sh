#!/bin/bash

SERVICE="nginx"
LOG_FILE="/mnt/c/Users/User/linux-service-monitor/logs/service_monitor.log"

TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

if systemctl is-active --quiet $SERVICE
then
    echo "$TIMESTAMP : $SERVICE is RUNNING" >> $LOG_FILE
else
    echo "$TIMESTAMP : $SERVICE is DOWN. Restarting..." >> $LOG_FILE

    systemctl restart $SERVICE

    sleep 5

    if systemctl is-active --quiet $SERVICE
    then
        echo "$TIMESTAMP : $SERVICE restarted SUCCESSFULLY" >> $LOG_FILE
    else
        echo "$TIMESTAMP : FAILED to restart $SERVICE" >> $LOG_FILE
    fi
fi
