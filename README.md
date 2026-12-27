# Operating Systems — Day 2 Day Assessment 2
## File Permissions, Process Commands and Shell Scripting

### Aim
Inspect and change file permissions and ownership using `ls -l`, `chmod`
(symbolic and octal), `chown` and `umask`; monitor and control processes using
`ps`, `top`, `kill`, `jobs`, `bg` and `fg`; and write a shell script with
variables, conditions and loops to automate file management.

---

## Task 1 — Permissions and Ownership

### Reading `ls -l`
```
-rw-r--r--  1 akhil akhil  120 Dec 27 10:00 notes.txt
```
- 1st character: file type (`-` regular file, `d` directory, `l` symlink).
- Next 9 characters: three triads for **owner (u)**, **group (g)** and **others (o)**.
- Each triad is `r` (read = 4), `w` (write = 2), `x` (execute = 1), `-` = 0.

| Permission | On a file | On a directory |
|---|---|---|
| `r` (4) | Read file contents | List directory entries (`ls`) |
| `w` (2) | Modify / overwrite file | Create, rename or delete entries inside |
| `x` (1) | Execute the file as a program | Enter/traverse the directory (`cd`, access files inside) |

### `chmod` — symbolic and octal
- **Symbolic:** `chmod u+x,g-w,o-r demo.sh` → add execute for owner, remove write for group and read for others.
  Operators: `+` add, `-` remove, `=` set exactly. Who: `u`, `g`, `o`, `a` (all).
- **Octal:** `chmod 755 demo.sh` → `7=rwx` owner, `5=r-x` group, `5=r-x` others.
  Common modes: `755` executable script/directory, `644` normal file,
  `640` group-readable file, `600` private file, `700` private directory.

### `chown`
`chown user:group file` changes owner and group. Changing ownership to another
user requires root privileges (`sudo chown user:group file`); changing the group
to a group you belong to works as the file owner.

### `umask`
Default permissions before masking: **666 for files, 777 for directories**. Each
umask bit is removed from the default (logical AND with complement):

| umask | File (666 − mask) | Directory (777 − mask) |
|---|---|---|
| `022` | `644` (`rw-r--r--`) | `755` (`rwxr-xr-x`) |
| `077` | `600` (`rw-------`) | `700` (`rwx------`) |

`umask 077` makes new files private; `umask 022` makes them world-readable.

---

## Task 2 — Process Commands

| Command | Purpose |
|---|---|
| `ps` | Snapshot of running processes. `ps aux` shows all users and detailed state; `ps -o pid,ppid,stat,cmd` selects columns. |
| `top` | Real-time dynamic view of processes and CPU/memory use. `top -b -n 1` runs one batch iteration for scripts/logs. |
| `kill` | Sends a signal to a process by PID or job spec. `kill PID` → SIGTERM (15), `kill -9 PID` → SIGKILL (9, cannot be caught), `kill -STOP PID` → pause, `kill -l` lists all signals. |
| `jobs` | Lists jobs started in the current shell with job numbers (`%1`, `%2`) and states (Running, Stopped). |
| `bg` | Resumes a stopped job in the background (`bg %1`). |
| `fg` | Brings a background/stopped job to the foreground (`fg %1`). |

Job control requires monitor mode (`set -m`) in a non-interactive script; in an
interactive terminal it is enabled by default. The demonstration starts
`sleep 30 &`, pauses it with `SIGSTOP`, resumes with `bg %1`, terminates with
`kill`, and then brings a short `sleep 2 &` job to the foreground with `fg %1`.

---

## Shell Script — `file_manager.sh`
Uses **variables** (`TARGET`, `OWNER`, `LOG_NAME`, `MOVED`, `FOLDER`), **conditions**
(`if [ ! -d ... ]`, `if [ -d "$entry" ]`, `if mv ...`), **loops** (`for entry in *`,
`for FOLDER in ...`, `while IFS= read -r LINE`) and a `case` statement to classify
files by extension and move them into `text_files/`, `log_files/`,
`script_files/` or `other_files/`. Every move is appended to `file_manager.log`,
a summary counts files per folder, and the log is read back with a `while` loop.

## Files
| File | Description |
|---|---|
| `task1_permissions.sh` | Permission and ownership demonstration. |
| `task2_processes.sh` | Process monitoring and job-control demonstration. |
| `file_manager.sh` | Automated file-management shell script. |
| `run_all.sh` | Runs everything and writes `output.txt`. |
| `output.txt` | Real captured output from WSL Ubuntu. |
| `screenshots/` | Output image used in the day-to-day record sheet. |

## How to run
```bash
cd OS_Assessment2_Permissions_Processes
chmod +x *.sh
./run_all.sh
./file_manager.sh /path/to/some/folder   # try the script on your own folder
```
