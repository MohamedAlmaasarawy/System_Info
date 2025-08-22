#!/bin/bash
set -euo pipefail

config_file="rules.txt"
log_file="organizer.log"

# --- Logging function ---
log() {
    local message="$1"
    local timestamp
    timestamp=$(date +"%Y-%m-%d %H:%M:%S")
    echo "[$timestamp] $message" | tee -a "$log_file"
}

# --- Check if at least one argument is passed ---
if [ "$#" -eq 0 ]; then
    log "Usage: $0 <folder_path1> [folder_path2] ..."
    exit 1
fi

shopt -s nullglob

# --- Load rules ---
declare -A rules

if [ -f "$config_file" ]; then
    log "Loading rules from $config_file..."
    while IFS='=' read -r exts category; do
        for ext in $exts; do
            rules["$ext"]=$category
        done
    done < "$config_file"
else
    log "No $config_file found, using default rules."
    rules=( 
        [jpg]="images" [jpeg]="images" [png]="images" [gif]="images"
        [txt]="docs" [pdf]="docs" [docx]="docs" [odt]="docs"
        [sh]="scripts" [py]="scripts" [c]="scripts" [cpp]="scripts" [js]="scripts"
    )
fi

# Default/fallback category
default_category="others"

# --- Loop over all provided folders ---
for folder_path in "$@"; do
    if [ ! -d "$folder_path" ]; then
        log "Error: '$folder_path' is not a valid directory, skipping..."
        continue
    fi

    log "Organizing folder: $folder_path"

    for file in "$folder_path"/*; do
        if [ -f "$file" ]; then
            name=$(basename "$file")
            ext="${name##*.}"

            if [ "$ext" = "$name" ]; then
                ext="noext"
            fi
            ext="${ext,,}"   # lowercase

            # Find category
            category=${rules[$ext]:-$default_category}

            # Create dir + move safely
            target_dir="$folder_path/$category"
            mkdir -p "$target_dir"

            if [ -e "$target_dir/$name" ]; then
                timestamp=$(date +%s)
                new_name="${name%.*}_$timestamp.$ext"
                mv "$file" "$target_dir/$new_name"
                log "Moved (renamed): $name -> $category/$new_name"
            else
                mv "$file" "$target_dir/"
                log "Moved: $name -> $category/"
            fi
        fi
    done
done

