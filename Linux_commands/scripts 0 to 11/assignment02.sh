#!/bin/bash
cd Company
touch employee1.txt
touch employee2.txt
touch employee3.txt
touch employee4.txt
touch employee5.txt
echo "Name: Mohammad, Dept: HR" > employee1.txt
echo "Name: Ahmad, Dept: HR" > employee2.txt
echo "Name: Ammar, Dept: Engineering" > employee3.txt
echo "Name: Oday, Dept: Marketing" > employee4.txt
echo "Name: Oday, Dept: Manager" > employee5.txt
cp employee1.txt HR/
cp employee2.txt HR/
mv employee3.txt Engineering/
mv employee4.txt Marketing/
mv employee5.txt manager.txt
rm HR/employee2.txt
cd ..
