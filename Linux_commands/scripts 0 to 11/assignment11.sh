#!/bin/bash
mkdir -p Downloads
touch Downloads/{file1.pdf,file2.jpg,file3.png,file4.txt,file5.mp3,file6.mp4,file7.zip,file8.sh,file9.xyz,file10.abc}
touch Downloads/{file11.pdf,file12.jpg,file13.png,file14.txt,file15.mp3,file16.mp4,file17.zip,file18.sh,file19.xyz,file20.abc}

mkdir -p Documents Images Audio Videos Archives Scripts Others

report="organization_report.txt"
echo "Organization Report" > "$report"
echo "-------------------" >> "$report"

for file in Downloads/*; do
    if [ -f "$file" ]; then
        ext="${file##*.}"
        case "$ext" in
            pdf|txt) dest="Documents" ;;
            jpg|png) dest="Images" ;;
            mp3)     dest="Audio" ;;
            mp4)     dest="Videos" ;;
            zip)     dest="Archives" ;;
            sh)      dest="Scripts" ;;
            *)       dest="Others" ;;
        esac
        mv "$file" "$dest/"
    fi
done

for dir in Documents Images Audio Videos Archives Scripts Others; do
    count=$(ls -1 "$dir" | wc -l)
    echo "$dir: $count files moved." | tee -a "$report"
done

echo "Report saved in $report"
