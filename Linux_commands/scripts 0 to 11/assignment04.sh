#!/bin/bash
mkdir -p ProjectFiles/Backup ProjectFiles/Config ProjectFiles/Scripts
cd ProjectFiles
touch file1.txt file2.txt file3.log file4.log server.conf app.conf script1.sh script2.sh data.csv data2.csv notes.txt
touch Backup/file5.txt Backup/file6.log Backup/old.conf
touch Config/server.conf Config/new.conf Config/app2.conf
touch Scripts/test.sh Scripts/run.sh Scripts/helper.sh
find . -name "*.txt"
find . -name "server.conf"
find . -size +1k
grep "ERROR" *.log Backup/*.log > errors.txt
cat errors.txt
cd ..
