#!/bin/sh
# Publishes site/ to tactile.chanraksa.com: copies the files to the server, where an
# nginx container (stack ~/raksa/stacks/tactile-web) serves them behind Traefik.
set -e
cd "$(dirname "$0")/.."
rsync -az --delete --exclude .DS_Store site/ raksa:raksa/stacks/tactile-web/site/
echo "Deployed: https://tactile.chanraksa.com"
