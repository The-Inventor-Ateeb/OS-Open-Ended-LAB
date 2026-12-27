#!/bin/bash
# Program 2 - Student marks calculator

echo "Enter student name:"
read name

read -p "Marks of subject 1 (out of 100): " m1
read -p "Marks of subject 2 (out of 100): " m2
read -p "Marks of subject 3 (out of 100): " m3

# marks must be between 0 and 100
if [ $m1 -lt 0 ] || [ $m1 -gt 100 ] || [ $m2 -lt 0 ] || [ $m2 -gt 100 ] || [ $m3 -lt 0 ] || [ $m3 -gt 100 ]; then
    echo "Invalid marks entered. Each subject must be between 0 and 100."
    exit 1
fi

total=$((m1 + m2 + m3))
percentage=$((total * 100 / 300))

echo "-----------------------------"
echo "Student name : $name"
echo "Total marks  : $total / 300"
echo "Percentage   : $percentage %"

# grade using elif
if [ $percentage -ge 80 ]; then
    grade="A"
elif [ $percentage -ge 70 ]; then
    grade="B"
elif [ $percentage -ge 60 ]; then
    grade="C"
elif [ $percentage -ge 40 ]; then
    grade="D"
else
    grade="F"
fi
echo "Grade        : $grade"

# pass mark is 40 percent
if [ $percentage -ge 40 ]; then
    echo "Result       : PASS"
else
    echo "Result       : FAIL"
fi
