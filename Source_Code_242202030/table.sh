#!/bin/bash
# Program 5 - Multiplication table (for loop)

read -p "Enter a number: " n

echo "Multiplication table of $n"
for i in 1 2 3 4 5 6 7 8 9 10
do
    echo "$n x $i = $((n * i))"
done
