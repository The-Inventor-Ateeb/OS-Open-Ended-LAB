#!/bin/bash
# Program 3 - Even and odd number checker

echo "Enter a number:"
read num

# the remainder after dividing by 2 decides the answer
if [ $((num % 2)) -eq 0 ]; then
    echo "$num is an Even number"
else
    echo "$num is an Odd number"
fi
