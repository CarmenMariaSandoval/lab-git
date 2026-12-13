#!/bin/bash
f="$1"
num=${USER//[!0-9]/}
num=$((10#$num))
if [ "$num" -eq 1 ]; then
    num=10
fi
total=$(wc -l < "$f")
lecturas=$(( total / 4 ))
quedan=$(( lecturas / num ))
lineas=$(( quedan * 4 ))
head -n "$lineas" "$f" > "$f.tmp"
mv "$f.tmp" "$f"
echo "$(hostname): $f  $total lineas -> $lineas lineas (1/$num)"
