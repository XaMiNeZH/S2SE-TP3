#!/bin/bash
# Script: monitoring.sh

while true; do
    clear
    echo "--- Monitoring du $(date +'%H:%M:%S') ---"
    echo "Charge Processeur :"
    uptime | awk -F'load average:' '{ print $2 }'
    
    echo -e "\nMémoire vive disponible :"
    free -h | grep "Mem:" | awk '{print $4}'
    
    sleep 0.5
done
