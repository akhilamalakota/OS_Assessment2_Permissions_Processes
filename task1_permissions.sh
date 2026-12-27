#!/usr/bin/env bash
# Operating Systems - Day to Day Assessment 2, Task 1
# File permissions and ownership: ls -l, chmod (symbolic and octal), chown, umask

set -u
BASE=$(mktemp -d /tmp/os_perm.XXXXXX)
trap 'rm -rf "$BASE"' EXIT
cd "$BASE"

echo ">>> umask (current mask)"
umask

printf '#!/usr/bin/env bash\necho "demo.sh executed successfully"\n' > demo.sh
touch notes.txt secret.txt
mkdir demo_dir
echo
echo ">>> ls -l (initial permissions)"
ls -l

echo
echo ">>> chmod symbolic: chmod 664 then chmod u+x,g-w,o-r demo.sh"
chmod 664 demo.sh
chmod u+x,g-w,o-r demo.sh
ls -l demo.sh
echo "Running ./demo.sh after u+x:"
./demo.sh

echo
echo ">>> chmod octal: chmod 755 demo.sh"
chmod 755 demo.sh
ls -l demo.sh

echo
echo ">>> chmod octal: chmod 640 notes.txt and chmod 600 secret.txt"
chmod 640 notes.txt
chmod 600 secret.txt
ls -l notes.txt secret.txt

echo
echo ">>> chown: chown \$USER:\$GROUP notes.txt"
chown "$USER:$(id -gn)" notes.txt
ls -l notes.txt
echo "(Changing ownership to another user requires root: sudo chown user:group file)"

echo
echo ">>> umask effect on newly created files (base 666) and directories (base 777)"
OLD_UMASK=$(umask)
umask 077
touch under_077.txt
mkdir dir_077
echo "With umask 077:"
ls -ld under_077.txt dir_077

umask 022
touch under_022.txt
mkdir dir_022
echo "With umask 022:"
ls -ld under_022.txt dir_022

umask "$OLD_UMASK"
echo "Restored umask: $(umask)"
