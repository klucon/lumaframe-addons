#!/bin/bash
# Deploys the official Lumaframe add-on catalog: commits the working copy and pushes it to GitHub (klucon/lumaframe-addons,
# served by GitHub Pages at https://klucon.github.io/lumaframe-addons/v1/catalog.json). Used as publish.py --deploy.
set -euo pipefail
cd "$(dirname "$0")"
git add -A v1
if git diff --cached --quiet; then echo "nothing to deploy"; exit 0; fi
msg=$(git diff --cached --name-only -- 'v1/extensions/*' | sed -nE 's#^v1/extensions/([^/]+)/([^/]+)/.*\.zip$#\1 \2#p' | sort -u | paste -sd, -)
git -c user.name="Ondřej Klučka" -c user.email="info@klucon.cz" commit -q -m "${msg:-Catalog update}"
git -c credential.helper= -c credential.helper='!gh auth git-credential' push -q https://github.com/klucon/lumaframe-addons.git main
echo "deployed: ${msg:-catalog}"
