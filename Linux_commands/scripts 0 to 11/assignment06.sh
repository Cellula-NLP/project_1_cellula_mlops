#!/bin/bash
mkdir PipelineLab
cd PipelineLab
seq 1 100 > numbers.txt
grep '[02468]$' numbers.txt > even.txt
grep '[13579]$' numbers.txt > odd.txt
wc -l even.txt > summary.txt
wc -l odd.txt >> summary.txt
cat summary.txt
ls nofile.txt 2> errors.log
cat errors.log
sort -nr numbers.txt | head -n 10
cd ..
