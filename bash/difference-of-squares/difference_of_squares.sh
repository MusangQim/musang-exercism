#!/usr/bin/env bash

square_of_sum()
{
    local number=$1
    local s
    local calculation

    s=$((number * (number + 1) / 2))
    calculation=$((s * s))
    echo "$calculation"
}

sum_of_squares()
{
    local number=$1
    local calculation

    calculation=$((number * (number + 1) * (2 * number + 1) / 6))
    echo "$calculation"
}

difference_of_squares()
{
    local number=$1
    local sum_result
    local square_result
    local calculation

    sum_result=$(sum_of_squares "$number")
    square_result=$(square_of_sum "$number")
    calculation=$((square_result - sum_result))
    echo "$calculation"
}

case "$1" in 
    square_of_sum)
        square_of_sum "$2"
        ;;
    sum_of_squares)
        sum_of_squares "$2"
        ;;
    difference)
        difference_of_squares "$2"
        ;;
esac
