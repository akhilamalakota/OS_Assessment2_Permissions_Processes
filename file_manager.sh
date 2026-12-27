#!/usr/bin/env bash
# Operating Systems - Day to Day Assessment 2
# Shell script using variables, conditions and loops to automate file management.
# Usage: ./file_manager.sh <directory>
# Organises regular files into text_files/, log_files/, script_files/, other_files/.

set -u

TARGET=${1:-.}
OWNER="Akhil Amalakota"
LOG_NAME="file_manager.log"
MOVED=0

if [ ! -d "$TARGET" ]; then
    echo "Error: '$TARGET' is not a directory." >&2
    exit 1
fi

cd "$TARGET" || exit 1
echo "Automated File Manager - $OWNER"
echo "Target directory: $(pwd)"
echo

: > "$LOG_NAME"

# for loop + case + if conditions over every entry in the directory
for entry in *; do
    if [ -d "$entry" ]; then
        continue                      # skip directories
    fi
    if [ "$entry" = "$LOG_NAME" ]; then
        continue                      # do not move our own log
    fi
    if [ ! -f "$entry" ]; then
        continue                      # skip anything else
    fi

    case "$entry" in
        *.txt) FOLDER="text_files" ;;
        *.log) FOLDER="log_files" ;;
        *.sh)  FOLDER="script_files" ;;
        *)     FOLDER="other_files" ;;
    esac

    mkdir -p "$FOLDER"
    if mv -- "$entry" "$FOLDER/"; then
        echo "Moved: $entry -> $FOLDER/" | tee -a "$LOG_NAME"
        MOVED=$((MOVED + 1))
    else
        echo "Failed to move: $entry" | tee -a "$LOG_NAME"
    fi
done

echo
echo "--- Summary ---"
for FOLDER in text_files log_files script_files other_files; do
    if [ -d "$FOLDER" ]; then
        COUNT=$(find "$FOLDER" -maxdepth 1 -type f | wc -l)
        echo "$FOLDER: $COUNT file(s)"
    else
        echo "$FOLDER: 0 file(s) (not needed)"
    fi
done
echo "Total files moved: $MOVED"

echo
echo "--- Log contents (read using a while loop) ---"
while IFS= read -r LINE; do
    echo "  $LINE"
done < "$LOG_NAME"
