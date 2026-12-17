#!/data/data/com.termux/files/usr/bin/bash

clear
echo "================================"
echo "         BI IMAGE GALLERY"
echo "================================"
echo

files=(images/*)

for i in "${!files[@]}"; do
    echo "$((i+1)). $(basename "${files[$i]}")"
done

echo
echo "0. Exit"
echo
read -p "Select image number: " choice

if [[ "$choice" =~ ^[1-9][0-9]*$ ]] && (( choice <= ${#files[@]} )); then
    termux-open "${files[$((choice-1))]}"
elif [[ "$choice" == "0" ]]; then
    exit
else
    echo "Invalid selection"
fi
