#!/usr/local/bin/bash

set -euo pipefail

total="$1"
if [ -z $total ] ; then
  total=100
fi

here="$(pwd)"

rm -rf "$here/gnu"
rm -rf "$here/rop"

mkdir -p "$here/gnu"
mkdir -p "$here/rop"

i=0
while [ $i -lt $total ] ; do
  printf "Run %s..." "$i"
  j=$(gshuf -i 0-1 -n 1)
  if [ $j -eq 0 ] ; then
    (/usr/local/bin/gtime -p ./loadform-gnu sqlite3.s > /dev/null) 2>> "$here/gnu/out.txt"
    (/usr/local/bin/gtime -p ./loadform-rop sqlite3.s > /dev/null) 2>> "$here/rop/out.txt"
  else
    (/usr/local/bin/gtime -p ./loadform-rop sqlite3.s > /dev/null) 2>> "$here/rop/out.txt"
    (/usr/local/bin/gtime -p ./loadform-gnu sqlite3.s > /dev/null) 2>> "$here/gnu/out.txt"
  fi
  i=$((i+1))
  echo " done"
done

./timing "$here/gnu/out.txt" $total | tee "$here/gnu/stats.txt"
./timing "$here/rop/out.txt" $total | tee "$here/rop/stats.txt"

rm -f timing
