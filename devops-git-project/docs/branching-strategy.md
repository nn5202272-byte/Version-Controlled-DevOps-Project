# 🌿 Branching Strategy

## Strategy Used: Git Feature Branch Workflow

This project uses a simplified **Git Flow** approach with three primary branch types.

---

## Branch Types

### `main` — Production Branch
- Contains only **stable, tested, release-ready** code
- No direct commits allowed — only merges via PR from `dev`
- Every merge to `main` is tagged with a version number

```bash
# This branch is protected — do not push directly
# Merge only via Pull Request from dev
```

---

### `dev` — Development Integration Branch
- The **central working branch** for all ongoing development
- All feature branches are created from `dev` and merged back into `dev`
- Regularly merged into `main` for releases

```bash
git checkout dev
git pull origin dev
```

---

### `feature/*` — Feature Branches
- Created for **every new feature, fix, or task**
- Always branched off from `dev`
- Merged back into `dev` via Pull Request

```bash
# Create a feature branch
git checkout dev
git checkout -b feature/setup-github-actions

# After completing the feature
git push origin feature/setup-github-actions
# → Open PR: feature/setup-github-actions → dev
```

---

### `hotfix/*` — Hotfix Branches *(optional)*
- Used for **urgent production fixes**
- Branched directly from `main`
- Merged into both `main` AND `dev`

```bash
git checkout main
git checkout -b hotfix/fix-broken-deploy
# Fix the issue...
git push origin hotfix/fix-broken-deploy
# → PR to main, then backport to dev
```

---

## Branch Naming Conventions

| Type | Format | Example |
|------|--------|---------|
| Feature | `feature/<short-description>` | `feature/add-dockerfile` |
| Bug Fix | `fix/<short-description>` | `fix/broken-env-variable` |
| Hotfix | `hotfix/<short-description>` | `hotfix/revert-bad-deploy` |
| Docs | `docs/<short-description>` | `docs/update-readme` |
| Chore | `chore/<short-description>` | `chore/update-gitignore` |

---

## Creating Branches — Quick Reference

```bash
# List all branches
git branch -a

# Create and switch to a new branch
git checkout -b feature/my-feature

# Switch between branches
git checkout dev

# Delete a local branch (after merge)
git branch -d feature/my-feature

# Delete a remote branch
git push origin --delete feature/my-feature
```

---

## Merge vs Rebase

| | Merge | Rebase |
|---|---|---|
| **History** | Preserves full history with merge commits | Creates linear history |
| **Use case** | Merging feature → dev (via PR) | Updating feature branch with latest dev |
| **Safety** | Safe on shared branches | Avoid on shared/public branches |

```bash
# Merge (preferred for PRs)
git checkout dev
git merge feature/my-feature

# Rebase (to update feature branch with latest dev)
git checkout feature/my-feature
git rebase dev
```
