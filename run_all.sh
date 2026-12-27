#!/usr/bin/env bash
# Run both tasks and the shell-script demonstration of Assessment 2.
cd "$(dirname "$0")"
{
    echo "============================================================"
    echo "OPERATING SYSTEMS - DAY 2 DAY ASSESSMENT 2"
    echo "AM25417403 - Operating Systems"
    echo "File Permissions, Process Commands and Shell Scripting"
    echo "============================================================"
    echo
    echo "---------------------- TASK 1 ------------------------------"
    bash task1_permissions.sh
    echo
    echo "---------------------- TASK 2 ------------------------------"
    bash task2_processes.sh
    echo
    echo "-------------- SHELL SCRIPT DEMONSTRATION ------------------"
    DEMO=$(mktemp -d /tmp/os_filemgr.XXXXXX)
    touch "$DEMO/notes.txt" "$DEMO/report.txt" "$DEMO/server.log" "$DEMO/backup.sh" "$DEMO/data.csv"
    echo "Created sample files in $DEMO:"
    ls -1 "$DEMO"
    echo
    bash file_manager.sh "$DEMO"
    echo
    echo "Resulting tree:"
    find "$DEMO" -maxdepth 2 | sort
    rm -rf "$DEMO"
} | tee output.txt
