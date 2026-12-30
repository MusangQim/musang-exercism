#!/usr/bin/env bash

# This script helps you keep track of the time spent making a lasagna.
#
# Arguments (both optional):
#   $1  the actual number of minutes the lasagna has been in the oven.
#       Default: 0
#   $2  the number of layers in the lasagna.
#       Default: 1
#
# Add your code below each task comment.
# Each task builds on the previous tasks, so keep the earlier output unchanged.
# Use variables to give names to the values you work with.

# Task 1: define a variable for the expected oven time (in minutes)
#         and print it.
expected_time_oven=40
echo "Expected minutes in oven: $expected_time_oven"

# Task 2: store the actual oven time from the first argument in a variable
#         (using a default value if it is missing),
#         then print the remaining oven time.
# use ${variable:-default_value}
actual_oven_time="${1:-0}"
remaining_oven_time=$(( expected_time_oven - actual_oven_time ))
echo "Remaining minutes in oven: $remaining_oven_time"


# Task 3: store the number of layers from the second argument in a variable
#         (using a default value if it is missing),
#         then print the preparation time.
# use ${variable:-default_value}
number_of_layers="${2:-1}"
preparation_time=$(( number_of_layers * 2 ))
echo "Preparation time in minutes: $preparation_time"


# Task 4: print the total working time.
total_time=$(( expected_time_oven - remaining_oven_time + preparation_time ))
echo "Total time in minutes: $total_time"
