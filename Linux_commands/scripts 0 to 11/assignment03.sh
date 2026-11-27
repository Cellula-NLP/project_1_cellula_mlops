#!/bin/bash
mkdir Reports
cd Reports
seq 1 15 > january.txt
seq 16 30 > february.txt
seq 31 45 > march.txt
cat january.txt
head -n 5 february.txt
tail -n 7 march.txt
wc january.txt
wc february.txt
wc march.txt
cat january.txt february.txt march.txt > quarterly_report.txt
cat quarterly_report.txt
cd ..
