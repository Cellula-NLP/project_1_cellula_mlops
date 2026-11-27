#!/bin/bash
mkdir SecurityLab
cd SecurityLab
touch public.txt
touch private.txt
touch script.sh
chmod 644 public.txt
chmod 600 private.txt
chmod 755 script.sh
ls -l
chmod u=rw,go= private.txt
ls -l private.txt
ln -s script.sh script_link
ln public.txt public_backup
ls -li
cd ..
