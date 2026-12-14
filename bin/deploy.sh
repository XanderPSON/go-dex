#!/bin/bash
# Push the source and the Pokémon icons to the NAS and rebuild the container there.
# Never touches var/ (the collection) or config.env on the NAS.
set -euo pipefail
HOST="${GODEX_HOST:-synology}"
DEST="${GODEX_DEST:-/volume2/docker/go-dex}"
cd "$(dirname "$0")/.."
COPYFILE_DISABLE=1 tar czf - --no-xattrs --exclude .git --exclude .venv --exclude var --exclude config.env \
  --exclude .worktrees --exclude .DS_Store --exclude __pycache__ --exclude docs/screenshots . \
  | ssh "$HOST" "set -e; mkdir -p '$DEST/var'; chmod 700 '$DEST'; tar xzf - -C '$DEST'; find '$DEST' -name '._*' -delete
    cd '$DEST'; test -f config.env || { echo 'missing config.env (see config.env.example)'; exit 1; }
    sudo /usr/local/bin/docker-compose build --pull 2>&1 | tail -3; sudo /usr/local/bin/docker-compose up -d 2>&1 | tail -3"
