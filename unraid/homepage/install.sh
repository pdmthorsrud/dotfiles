#!/usr/bin/env bash
# Run on the Mac from this folder: ./install.sh nas
# Asks for the password once. The current config is copied to backup-<time> first,
# then all five files are replaced, including services.yaml.
set -euo pipefail
host="root@${1:?usage: ./install.sh <server>}"
cd "$(dirname "$0")"

COPYFILE_DISABLE=1 tar cf - services.yaml settings.yaml widgets.yaml bookmarks.yaml custom.css | ssh "$host" '
  set -e
  d=/mnt/user/appdata/homepage
  cd "$d"
  owner=$(stat -c %u:%g .)
  b="backup-$(date +%Y%m%d-%H%M%S)"
  mkdir "$b"
  cp ./*.yaml "$b"/
  if [ -f custom.css ]; then cp custom.css "$b"/; fi
  tar --warning=no-unknown-keyword -xf - --no-same-owner
  chown "$owner" services.yaml settings.yaml widgets.yaml bookmarks.yaml custom.css
  chmod 644 services.yaml settings.yaml widgets.yaml bookmarks.yaml custom.css

  echo "Done. Old files are in $d/$b"
'
