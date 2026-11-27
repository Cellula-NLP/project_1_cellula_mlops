#!/bin/bash
mkdir ProcessLab
cd ProcessLab
echo "while true; do echo \"process1: \$(date)\"; sleep 5; done" > process1.sh
echo "while true; do echo \"process2: \$(date)\"; sleep 5; done" > process2.sh
echo "while true; do echo \"process3: \$(date)\"; sleep 5; done" > process3.sh
chmod +x process1.sh
chmod +x process2.sh
chmod +x process3.sh
./process1.sh &
PID1=$!
./process2.sh &
PID2=$!
./process3.sh &
PID3=$!
echo $PID1 > processes.txt
echo $PID2 >> processes.txt
echo $PID3 >> processes.txt
ps -ef | grep process
kill $PID2
ps -ef | grep process
kill $PID1
kill $PID3
ps -ef | grep process
cd ..
