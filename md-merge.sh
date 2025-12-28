#!/bin/bash

target_dir="$1"

if [ -z "$target_dir" ] || [ ! -d "$target_dir" ]; then
    echo "Usage: $0 <folder_path>"
    exit 1
fi

# 1. สร้าง Timestamp
timestamp=$(date +"%Y%m%d_%H%M%S")

script_dir="$(cd "$(dirname "$0")" && pwd)"
folder_name=$(basename "$(cd "$target_dir" && pwd)")

# 2. กำหนดชื่อไฟล์ให้มี Timestamp
output_file="$script_dir/${folder_name}_${timestamp}.md"

rm -f "$output_file"
touch "$output_file"

found_files=false
output_abs_path=$(realpath "$output_file")

while IFS= read -r -d '' file; do
    file_abs_path=$(realpath "$file")
    
    if [[ "$file_abs_path" != "$output_abs_path" ]]; then
        echo "### Source: $file" >> "$output_file"
        cat "$file" >> "$output_file"
        echo -e "\n---\n" >> "$output_file"
        found_files=true
    fi
done < <(find "$target_dir" -type f -name "*.md" -print0 | sort -z)

if [ "$found_files" = true ]; then
    echo "Done: $output_file"
else
    echo "No .md files found in $target_dir or its subfolders."
    rm -f "$output_file"
fi
