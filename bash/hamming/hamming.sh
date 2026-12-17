#!/usr/bin/env bash

hamming() {
    local i
    local lhs="$1"
    local rhs="$2"
    local distance=0

    if [[ ${#lhs} -ne ${#rhs} ]]
    then
        echo "strands must be of equal length"
        return 1
    fi
    for ((i = 0; i < ${#lhs}; i++))
    do
        if [[ "${lhs:i:1}" != "${rhs:i:1}" ]]
        then
            ((distance++))
        fi
    done

    echo "$distance"
}
if [[ $# -ne 2 ]]
then
    echo "Usage: hamming.sh <string1> <string2>"
    exit 1
fi

hamming "$1" "$2"
