#!/bin/bash

 vncserver :1 -geometry 1600x800 

sleep 1s

SESSION="novnc"
CMD="sudo websockify --web=/usr/share/novnc/ 443 localhost:5901 \
  --cert=/etc/ssl/novnc/self.crt \
  --key=/etc/ssl/novnc/self.key \
  >> /home/JatinPersonal/automate/websockify.txt"

# Kill existing session if it exists
tmux has-session -t $SESSION 2>/dev/null
if [ $? -eq 0 ]; then
    tmux kill-session -t $SESSION
fi

# Create new session and run the command
tmux new-session -d -s $SESSION "$CMD"

