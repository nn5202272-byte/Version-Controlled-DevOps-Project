# 🚀 DevOps Internship — Task 4: Version-Controlled DevOps Project with Git

![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)
![Markdown](https://img.shields.io/badge/Markdown-000000?style=for-the-badge&logo=markdown&logoColor=white)

## 📌 Objective

Manage a DevOps project using Git best practices — including branching strategies, pull requests, tagging, and proper documentation.

---

## 📁 Project Structure

```
devops-git-project/
├── README.md                  # Project overview (this file)
├── .gitignore                 # Files/folders to ignore
├── docs/
│   ├── git-workflow.md        # Git workflow documentation
│   ├── branching-strategy.md  # Branching strategy guide
│   └── interview-answers.md   # Interview Q&A for Git
├── scripts/
│   ├── setup.sh               # Project setup script
│   └── deploy.sh              # Deployment script
├── configs/
│   └── sample-config.yaml     # Sample config file
└── .github/
    └── PULL_REQUEST_TEMPLATE/
        └── pull_request_template.md
```

---

## 🌿 Branching Strategy

| Branch | Purpose |
|--------|---------|
| `main` | Production-ready, stable code |
| `dev` | Integration branch for ongoing development |
| `feature/*` | Individual feature branches (e.g., `feature/add-ci-pipeline`) |
| `hotfix/*` | Emergency fixes for production issues |

---

## 🔄 Git Workflow (Step-by-Step)

```bash
# 1. Clone the repository
git clone https://github.com/<your-username>/devops-git-project.git
cd devops-git-project

# 2. Create and switch to dev branch
git checkout -b dev

# 3. Create a feature branch from dev
git checkout -b feature/add-readme

# 4. Make changes, stage and commit
git add .
git commit -m "feat: add detailed README and project structure"

# 5. Push feature branch to GitHub
git push origin feature/add-readme

# 6. Open a Pull Request: feature/add-readme → dev
# 7. After review, merge PR into dev
# 8. When dev is stable, open PR: dev → main

# 9. Tag the release on main
git checkout main
git tag -a v1.0.0 -m "Release v1.0.0 - Initial project setup"
git push origin v1.0.0
```

---

## 🏷️ Tags

| Tag | Description |
|-----|-------------|
| `v1.0.0` | Initial project setup with Git best practices |

---

## 📋 Tasks Completed

- [x] Initialized Git repository
- [x] Created `main`, `dev`, and `feature` branches
- [x] Added `.gitignore`
- [x] Written proper `README.md`
- [x] Documented Git workflow and branching strategy
- [x] Added PR template
- [x] Created and pushed version tags
- [x] Documented all tasks in Markdown

---

## 👤 Author

**DevOps Intern**
ElevateLabs Internship — Task 4

---

## 📄 License

This project is for educational purposes as part of a DevOps internship program.
