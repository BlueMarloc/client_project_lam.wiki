# Automatically reattach repo, merge remote history, and push without asking for messages

git merge --abort 2>/dev/null || true
git rebase --abort 2>/dev/null || true

git init
git remote remove origin 2>/dev/null || true
git remote add origin https://github.com/mondial-it/client_life_after_me.wiki.git
git fetch origin --prune

BRANCH=$(git remote show origin 2>/dev/null | sed -n '/HEAD branch/s/.*: //p')
[ -z "$BRANCH" ] && BRANCH=master

git checkout -B "$BRANCH"

git add -A
git commit -m "Reattach repo; commit local working tree" || true

# Automatically merge with remote allowing unrelated histories
# and suppress any interactive commit prompts
git pull --allow-unrelated-histories -X theirs origin "$BRANCH" --no-edit || true

# If still unmerged, accept remote (“theirs”) for all conflicts automatically
if git diff --name-only --diff-filter=U | grep . >/dev/null 2>&1; then
  for f in $(git diff --name-only --diff-filter=U); do
    git checkout --theirs -- "$f"
    git add "$f"
  done
  git commit -m "Auto-resolved conflicts preferring remote"
fi

git push -u origin "$BRANCH" -f
