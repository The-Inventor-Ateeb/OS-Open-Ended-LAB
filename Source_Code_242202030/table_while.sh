#!/bin/bash
# Program 5 (alternative) - Multiplication table using a while loop

read -p "Enter a number: " n

i=1
while [ $i -le 10 ]
do
    echo "$n x $i = $((n * i))"
    i=$((i + 1))
done
