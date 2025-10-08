if [[ ! -d "client_project_lam.wiki" ]]; then
  echo "run from docker_volume_app/git_root/.wiki"
  exit 1
fi

cd client_project_lam.wiki || exit 1

# --- Reset any partial state ---
git merge --abort 2>/dev/null || true
git rebase --abort 2>/dev/null || true

# --- Reattach and detect default branch (fallback to master) ---
git init
git remote remove origin 2>/dev/null || true
git remote add origin https://github.com/mondial-it/client_life_after_me.wiki.git
git fetch origin --prune

BRANCH=$(git remote show origin 2>/dev/null | sed -n '/HEAD branch/s/.*: //p')
[ -z "$BRANCH" ] && BRANCH=master

git checkout -B "$BRANCH"

# Commit your current working tree (skip if nothing to commit)
git add -A
git commit -m "Reattach repo; commit local working tree" || true

git config rerere.enabled true

# --- OPTION B: Auto-resolve by preferring LOCAL content everywhere conflicts occur ---
git reset --hard HEAD
git pull --allow-unrelated-histories -X ours origin "$BRANCH" || true

if git diff --name-only --diff-filter=U | grep . >/dev/null 2>&1; then
  for f in $(git diff --name-only --diff-filter=U); do
    git checkout --ours -- "$f"
    git add "$f"
  done
  git commit -m "Resolve conflicts automatically by preferring local"
fi

git push -u origin "$BRANCH"
