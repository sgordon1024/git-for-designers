#!/bin/bash
# Fast reset between run-throughs: puts practice-repo back to the demo start
# state without changing any commit SHAs. Deletes any branches created live.
set -euo pipefail

cd "$(dirname "$0")/practice-repo"

git merge --abort 2>/dev/null || true
git checkout -q main
git reset --hard -q demo-start
git clean -fdq

for branch in $(git for-each-ref --format='%(refname:short)' refs/heads/); do
  case "$branch" in
    main|design/cta-copy|design/brand-refresh) ;;
    *) git branch -D -q "$branch" ;;
  esac
done

echo "practice-repo reset to demo-start."
git log --oneline
git branch
