# 📚 Git Interview Questions & Answers

> Prepared for: ElevateLabs DevOps Internship — Task 4

---

## 1. What is Git?

**Git** is a **distributed version control system (DVCS)** that tracks changes in source code during software development. It was created by Linus Torvalds in 2005.

Key features:
- Every developer has a **full local copy** of the repository (distributed)
- Supports **branching and merging** efficiently
- Tracks the complete **history of changes**
- Enables **collaboration** across teams without overwriting each other's work

```bash
git init          # Initialize a new repo
git clone <url>   # Copy an existing repo
git status        # Check current state
git log           # View commit history
```

---

## 2. What is the difference between Merge and Rebase?

### `git merge`
- **Combines** two branches by creating a new **merge commit**
- Preserves the full history — you can see exactly when branches diverged and joined
- Safe to use on **shared/public** branches

```bash
git checkout dev
git merge feature/my-feature
# Creates a merge commit: "Merge branch 'feature/my-feature' into dev"
```

### `git rebase`
- **Moves** the entire feature branch to start from the tip of the target branch
- Creates a **linear, cleaner history** — no merge commits
- **Do NOT use** on public/shared branches (rewrites history)

```bash
git checkout feature/my-feature
git rebase dev
# Re-applies your commits on top of latest dev
```

### When to use which?
| Scenario | Use |
|----------|-----|
| Merging a feature into dev/main | `merge` (via PR) |
| Updating your feature branch with latest dev | `rebase` |
| Keeping history readable | `rebase` |
| Preserving full context | `merge` |

---

## 3. What is a Pull Request?

A **Pull Request (PR)** is a GitHub/GitLab feature that lets you **notify team members** that you've pushed changes to a branch and want to merge it into another branch.

It enables:
- **Code review** before merging
- **Discussion** about the changes
- **CI/CD checks** to run automatically
- A clean audit trail of what was merged and why

**Workflow:**
```
feature/my-feature → (PR) → dev → (PR) → main
```

---

## 4. How do you resolve merge conflicts?

A **merge conflict** happens when two branches modify the **same part of the same file** and Git can't automatically decide which version to keep.

### Steps to resolve:

```bash
# 1. Attempt the merge
git merge feature/my-feature

# 2. Git tells you: "Automatic merge failed; fix conflicts then commit"
# 3. Open the conflicted file — it looks like this:

<<<<<<< HEAD (current branch)
version = "1.0"
=======
version = "2.0"
>>>>>>> feature/my-feature (incoming branch)

# 4. Edit the file to keep the correct version:
version = "2.0"

# 5. Stage the resolved file
git add <filename>

# 6. Complete the merge
git commit -m "resolve: merge conflict in config file"
```

**Tips:**
- Use `git status` to see all conflicted files
- Use VS Code or IntelliJ's built-in merge conflict UI for easier resolution
- Use `git mergetool` for a visual diff tool

---

## 5. What are Git tags?

**Git tags** are references that point to **specific commits**, typically used to mark **release versions**.

### Types:
- **Lightweight tag** — just a pointer to a commit
- **Annotated tag** — includes tagger name, date, message (recommended)

```bash
# Create an annotated tag
git tag -a v1.0.0 -m "Release version 1.0.0"

# List all tags
git tag

# Push tag to GitHub
git push origin v1.0.0

# Push all tags
git push origin --tags

# Delete a tag
git tag -d v1.0.0
git push origin --delete v1.0.0
```

---

## 6. What is Git Workflow?

A **Git workflow** is a set of guidelines defining **how a team uses Git** — specifically how branches are created, used, and merged.

### Common workflows:

| Workflow | Best For |
|----------|---------|
| **Feature Branch Workflow** | Small-medium teams; one main + feature branches |
| **Git Flow** | Release-based projects; uses main, dev, feature, release, hotfix |
| **GitHub Flow** | Continuous deployment; simple main + feature branches |
| **Trunk-Based Development** | CI/CD heavy teams; everyone commits to main frequently |

**This project uses:** Feature Branch Workflow (simplified Git Flow)

```
main ← dev ← feature branches
```

---

## 7. Explain git stash

`git stash` **temporarily saves** your uncommitted changes so you can switch branches or do something else, then come back and **re-apply** them.

```bash
# Stash your current changes
git stash

# List all stashes
git stash list
# Output: stash@{0}: WIP on dev: 3a1b2c3 last commit message

# Re-apply the latest stash (and remove from stash list)
git stash pop

# Re-apply without removing from stash
git stash apply stash@{0}

# Stash with a description
git stash push -m "WIP: halfway through CI config"

# Drop a specific stash
git stash drop stash@{0}

# Clear all stashes
git stash clear
```

**Use case example:**
You're working on `feature/A` and urgently need to fix a bug on `dev`. Stash your work-in-progress, fix the bug, then pop your stash back.

---

## 8. What is the use of .gitignore?

`.gitignore` is a file that tells Git **which files and directories to ignore** — they won't be tracked, staged, or committed.

### Why it's important:
- Keeps **sensitive data** (API keys, `.env` files) out of the repo
- Prevents **OS/IDE files** (`.DS_Store`, `.idea/`) from cluttering the repo
- Avoids pushing **build artifacts** (`node_modules/`, `dist/`, `__pycache__/`)
- Reduces **repo size**

### Syntax examples:
```gitignore
# Ignore a specific file
secrets.env

# Ignore all .log files
*.log

# Ignore a folder
node_modules/

# Ignore everything in a folder but keep the folder
logs/*
!logs/.gitkeep

# Ignore files in any subdirectory
**/*.pyc
```

### Check if a file is being ignored:
```bash
git check-ignore -v filename
```

> 💡 Use [gitignore.io](https://www.toptal.com/developers/gitignore) to generate `.gitignore` files for your tech stack.
