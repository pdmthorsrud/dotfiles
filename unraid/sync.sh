#!/usr/bin/env bash
# Run on the Mac: ./sync.sh <server>   e.g. ./sync.sh nas
# Copies the Neovim config and shell aliases to Unraid. Previous versions are kept as *.bak.
set -euo pipefail
host="root@${1:?usage: ./sync.sh <server>}"
here="$(cd "$(dirname "$0")" && pwd)"
n=/mnt/user/appdata/nvim

ssh "$host" "set -e
  mkdir -p $n/config $n/tools /boot/config/shell
  rm -rf $n/config/nvim.bak
  if [ -d $n/config/nvim ]; then mv $n/config/nvim $n/config/nvim.bak; fi
  if [ -f /boot/config/shell/unraid.bash ]; then cp /boot/config/shell/unraid.bash /boot/config/shell/unraid.bash.bak; fi"
scp -r "$here/nvim" "$host:$n/config/nvim"
scp "$here/shell/unraid.bash" "$host:/boot/config/shell/unraid.bash"
echo "Done. Open a new terminal on the server and run nvim."
