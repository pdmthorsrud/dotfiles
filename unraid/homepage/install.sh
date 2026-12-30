#!/usr/bin/env bash
# Run on the Mac from this folder: ./install.sh nas
# Asks for the password once. Your current config is copied to backup-<time> first.
set -euo pipefail
host="root@${1:?usage: ./install.sh <server>}"
cd "$(dirname "$0")"

COPYFILE_DISABLE=1 tar cf - settings.yaml widgets.yaml bookmarks.yaml custom.css | ssh "$host" '
  set -e
  d=/mnt/user/appdata/homepage
  cd "$d"
  b="backup-$(date +%Y%m%d-%H%M%S)"
  mkdir "$b"
  cp ./*.yaml "$b"/
  if [ -f custom.css ]; then cp custom.css "$b"/; fi
  tar --warning=no-unknown-keyword -xf - --no-same-owner
  chown --reference=services.yaml settings.yaml widgets.yaml bookmarks.yaml custom.css
  chmod 644 settings.yaml widgets.yaml bookmarks.yaml custom.css

  # services.yaml keeps your URLs and keys. Only the two icons change,
  # and each service gets an online/offline dot based on its own widget url.
  jf=$(grep -oE "http://[0-9.]+:8096" services.yaml | head -1)
  im=$(grep -oE "http://[0-9.]+:2283" services.yaml | head -1)
  sed -i -E \
    -e "s|^( *)icon: jellyfin\.png|\1icon: si-jellyfin-#c4a7e7${jf:+\n\1siteMonitor: $jf}|" \
    -e "s|^( *)icon: immich\.png|\1icon: si-immich-#c4a7e7${im:+\n\1siteMonitor: $im}|" \
    services.yaml
  echo "Done. Old files are in $d/$b"
'
