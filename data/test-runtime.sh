#!/usr/local/bin/bash

set -euo pipefail

here="$(pwd)"

rm -rf "$here/runtime"
mkdir -p "$here/runtime"

i=0
while [ $i -lt 500 ] ; do
  printf "Run %s..." "$i"
  j=$(gshuf -i 0-1 -n 1)
  if [ $j -eq 0 ] ; then
    CC='/opt/gnu/bin/gcc -O2 -pipe -std=gnu17 -Wno-implicit-function-declaration -Wno-implicit-int -DHZ=128' /usr/local/bin/bash "$here/dry.c" >> "$here/runtime/dhrystone-gnu.txt" 2>/dev/null
    CC='/opt/rop/bin/gcc -O2 -pipe -std=gnu17 -Wno-implicit-function-declaration -Wno-implicit-int -DHZ=128' /usr/local/bin/bash "$here/dry.c" >> "$here/runtime/dhrystone-rop.txt" 2>/dev/null
  else
    CC='/opt/rop/bin/gcc -O2 -pipe -std=gnu17 -Wno-implicit-function-declaration -Wno-implicit-int -DHZ=128' /usr/local/bin/bash "$here/dry.c" >> "$here/runtime/dhrystone-rop.txt" 2>/dev/null
    CC='/opt/gnu/bin/gcc -O2 -pipe -std=gnu17 -Wno-implicit-function-declaration -Wno-implicit-int -DHZ=128' /usr/local/bin/bash "$here/dry.c" >> "$here/runtime/dhrystone-gnu.txt" 2>/dev/null
  fi
  i=$((i+1))
  echo " done"
done
