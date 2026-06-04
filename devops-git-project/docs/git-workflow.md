# 🔄 Git Workflow Documentation

## Overview

This project follows the **Git Feature Branch Workflow** — a clean, structured approach used widely in DevOps and software teams.

---

## Workflow Diagram

```
main  ──────────────────────────────────────────────► (production)
        ↑                                    ↑
dev   ──┴──────────────────────────────────┬─► (integration)
              ↑                    ↑       │
feature/A ────┘        feature/B ──┘       │
                                    PR merge
```

---

## Step-by-Step Workflow

### 1. Start from a clean dev branch
```bash
git checkout dev
git pull origin dev
```

### 2. Create a feature branch
```bash
git checkout -b feature/<feature-name>
# e.g., git checkout -b feature/add-ci-pipeline
```

### 3. Work on your changes
```bash
# Edit files...
git status              # See what's changed
git diff                # See exact changes
git add <file>          # Stage specific file
git add .               # Stage all changes
```

### 4. Commit with a clear message
```bash
git commit -m "feat: add GitHub Actions CI pipeline"
```

**Commit Message Convention:**

| Prefix | Usage |
|--------|-------|
| `feat:` | New feature |
| `fix:` | Bug fix |
| `docs:` | Documentation only |
| `chore:` | Build/config changes |
| `refactor:` | Code restructure (no new feature/fix) |
| `test:` | Adding/updating tests |

### 5. Push to GitHub
```bash
git push origin feature/<feature-name>
```

### 6. Open a Pull Request
- Go to GitHub → your repo
- Click **"Compare & Pull Request"**
- Set base: `dev`, compare: `feature/<feature-name>`
- Add a title, description, and reviewers
- Submit the PR

### 7. Review & Merge
- Reviewer checks the code
- Once approved, click **"Merge Pull Request"**
- Delete the feature branch after merge

### 8. Sync dev to main (Release)
```bash
# Open PR: dev → main
# After merge, tag the release
git checkout main
git pull origin main
git tag -a v1.0.0 -m "Release version 1.0.0"
git push origin v1.0.0
```

---

## Useful Git Commands

```bash
git log --oneline --graph --all    # Visual branch history
git stash                          # Temporarily save changes
git stash pop                      # Re-apply stashed changes
git cherry-pick <commit-hash>      # Apply a specific commit
git revert <commit-hash>           # Undo a commit safely
git reset --soft HEAD~1            # Undo last commit (keep changes staged)
```

---

## Branch Protection Rules (Recommended for GitHub)

- ✅ Require pull request reviews before merging
- ✅ Require status checks to pass
- ✅ Do not allow direct push to `main`
- ✅ Require branches to be up to date before merging
