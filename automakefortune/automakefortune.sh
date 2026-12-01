#!/usr/bin/env bash
set -euo pipefail

cd /workspace/eric/tetosong-test
# update vocafortunes.
bash ./makefortune.sh -p Teto
bash ./makefortune.sh -p Gumi
bash ./makefortune.sh -p Miku

# check for changes
if git diff --quiet; then
    echo "No changes to commit."
    exit 0
fi

# commit update
git config user.name "gitea-actions[bot]"
git config user.email "gitea-actions[bot]@users.noreply.gitea.com"
git add -A
git commit -m "Automated update of fortune files"
git push -u origin main
