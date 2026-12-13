#!/usr/bin/env bash
# Agent takımını GitHub Copilot CLI ile başlatır (PM ana oturum agent'ı olarak).
# Kullanım (hedef repo kökünde):
#   ./basla.sh                      -> etkileşimli oturum
#   ./basla.sh "TLP-123 talep..."   -> etkileşimsiz (-p), bitince çıkar
set -euo pipefail

deny=(
  'shell(git commit)' 'shell(git commit:*)' 'shell(git push)' 'shell(git push:*)' 'shell(git merge)' 'shell(git merge:*)' 'shell(git rebase)' 'shell(git rebase:*)'
  'shell(git reset)' 'shell(git reset:*)' 'shell(git cherry-pick)' 'shell(git cherry-pick:*)' 'shell(git tag)' 'shell(git tag:*)' 'shell(git stash drop)' 'shell(git stash drop:*)'
  'shell(git checkout main)' 'shell(git checkout main:*)' 'shell(git checkout master)' 'shell(git checkout master:*)' 'shell(git checkout develop)' 'shell(git checkout develop:*)'
  'shell(git switch main)' 'shell(git switch main:*)' 'shell(git switch master)' 'shell(git switch master:*)' 'shell(git switch develop)' 'shell(git switch develop:*)'
  'shell(rm -rf)' 'shell(rm -rf:*)'
  'shell(npm install)' 'shell(npm install:*)' 'shell(npm i)' 'shell(npm i:*)' 'shell(npm uninstall)' 'shell(npm uninstall:*)' 'shell(npm update)' 'shell(npm update:*)'
)
allow=(
  'shell(git status:*)' 'shell(git diff:*)' 'shell(git log:*)' 'shell(git branch:*)'
  'shell(git checkout -b:*)'
  'shell(mvn:*)' 'shell(./gradlew:*)' 'shell(gradlew.bat:*)'
  'shell(npm run:*)' 'shell(npm test:*)'
  'write'
)

args=(--agent pm)
for d in "${deny[@]}";  do args+=("--deny-tool=$d");  done
for a in "${allow[@]}"; do args+=("--allow-tool=$a"); done
if [ $# -gt 0 ]; then args+=(-p "$*"); fi

exec copilot "${args[@]}"
