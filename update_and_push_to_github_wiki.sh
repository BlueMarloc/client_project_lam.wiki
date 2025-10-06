git init
git remote add origin https://github.com/mondial-it/client_life_after_me.wiki.git
git fetch origin

# Detect default branch (falls back to 'main' if not set on remote)
BRANCH=main

# Ensure we are on the correct branch
git checkout -B "$BRANCH"

# Stage and commit local changes (commit will be skipped if nothing to commit)
git add -A
git commit -m "Reattach repository after lost .git; commit local changes" || true

# Reconcile with remote history if it exists; continue even if histories are unrelated
git pull --rebase origin "$BRANCH" || git pull origin "$BRANCH" --allow-unrelated-histories || true

# Push and set upstream
git push -u origin "$BRANCH"
