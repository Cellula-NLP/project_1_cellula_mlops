#!/bin/bash
mkdir -p DatabaseLab
cd DatabaseLab
cat << 'DATA' > employees.csv
ID,Name,Department,Salary
1,A,HR,5000
2,B,Engineering,12000
3,C,HR,6000
4,D,Marketing,11000
5,E,Engineering,15000
6,F,Engineering,12000
7,G,Engineering,13000
8,H,Engineering,8000
9,I,Engineering,2000
10,J,Engineering,1000
11,K,Marketing,5000
12,L,Marketing,7000
13,M,Marketing,10000
14,N,HR,20000
15,O,Marketing,4000
16,P,HR,3000
17,Q,HR,8000
18,R,HR,4000
19,S,Marketing,9000
20,T,HR,10000
DATA
cut -d',' -f2 employees.csv > names.txt
sort names.txt
cut -d',' -f3 employees.csv | sort | uniq -c
awk -F',' '$4 > 10000' employees.csv > high_salary.csv
cat high_salary.csv
cd ..
