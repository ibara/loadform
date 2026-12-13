#!/usr/local/bin/bash

set -euo pipefail

echo "Collecting unique gadget counts..."

export LIBCAPSTONE_PATH="/usr/local/lib"

gnu="/opt/gnu"
rop="/opt/rop"
here="$(pwd)"

rm -rf "$here/gadgets"
mkdir -p "$here/gadgets"

files="$(cat size-matches-no-duplicates.txt | awk '{print $6}' | tail -n +2)"

for file in $files ; do
  bn="$(basename $file)"
  printf "%s..." "$bn"
  ROPgadget --binary "$gnu/$file" | tail -n1 | awk '{print $4}' > "$here/gadgets/gadget-$bn.txt"
  ROPgadget --binary "$rop/$file" | tail -n1 | awk '{print $4}' >> "$here/gadgets/gadget-$bn.txt"
  echo " done"
done
