#!/usr/bin/env bash
# Operating Systems - Day to Day Assessment 2, Task 2
# Process commands: ps, top, kill, jobs, bg, fg

set -u

echo ">>> ps (processes in this shell)"
ps -o pid,ppid,stat,cmd | head -n 10

echo
echo ">>> ps aux (first 6 lines)"
ps aux | head -n 6

echo
echo ">>> top -b -n 1 (batch mode, first 12 lines)"
top -b -n 1 | head -n 12

echo
echo ">>> Job control demo: enable monitor mode with set -m"
set -m
sleep 20 &
echo "Started 'sleep 20 &' as job %1"
jobs -l

echo
echo ">>> kill -STOP %1 (pause the job, equivalent to Ctrl-Z)"
kill -STOP %1
sleep 0.2
jobs -l

echo
echo ">>> bg %1 (resume the stopped job in background)"
bg %1
sleep 0.2
jobs -l

echo
echo ">>> kill %1 (terminate the background job)"
kill %1
sleep 0.2
jobs -l || echo "(no active jobs)"

echo
echo ">>> fg %1 (bring a background job to foreground)"
sleep 1 &
jobs -l
fg %1
echo "Foreground job completed"

echo
echo ">>> kill -l (signal names, first 20)"
kill -l | head -n 20
