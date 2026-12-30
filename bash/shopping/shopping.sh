#!/usr/bin/env bash

shopping_list_file=$1

# Task 1: print the first line of "$shopping_list_file".
# head -n [0] = how many line you want
# $ = take value of variable
head -n 1 "$shopping_list_file"

# Task 2: print a blank line, then count the lines in "$shopping_list_file".
# wc = word count
# -l = count lines
echo
wc -l "$shopping_list_file"

# Task 3: print a blank line, then use echo to print the buttermilk substitution.
# Preserve the four spaces before "regular milk" shown in the instructions.
echo 
echo "The substitution for buttermilk is    regular milk"
