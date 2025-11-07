#!/bin/bash


vncserver -kill :1
bash clear.sh

echo "$(date '+%Y-%m-%d %H:%M:%S') - executed successfully" >> /home/JatinPersonal/automate/runstatus.log

