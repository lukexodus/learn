## Version Control with Git


### Overview

Git is a distributed version control system that tracks changes to source code and, increasingly, to data science and machine learning artifacts such as notebooks, training scripts, and model configuration files. For predictive maintenance projects, Git provides reproducibility and collaboration infrastructure: tracking changes to feature-engineering pipelines, model training code, and configuration across a team, while enabling safe experimentation via branching.

### Core Concepts

**Key Points**

- **Repository (repo)**: a directory tracked by Git, containing the full history of tracked files.
- **Commit**: a snapshot of the repository's tracked files at a point in time, identified by a unique SHA-1 (or SHA-256, in newer configurations) hash.
- **Working directory**: the current state of files on disk.
- **Staging area (index)**: an intermediate area where changes are prepared before being committed.
- **Branch**: a movable pointer to a commit, enabling parallel lines of development.
- **HEAD**: a pointer to the currently checked-out commit/branch.

Below is a Mermaid diagram (fenced per specification) illustrating the relationship between the working directory, staging area, and repository:

```mermaid
flowchart LR
    A[Working Directory: edited files] -->|git add| B[Staging Area / Index]
    B -->|git commit| C[Local Repository: commit history]
    C -->|git push| D[Remote Repository]
    D -->|git fetch/pull| C
    C -->|git checkout/restore| A
```

### Basic Workflow

```bash
# Initialize a new repository
git init

# Clone an existing repository
git clone https://github.com/org/predictive-maintenance-model.git

# Check current status of working directory and staging area
git status

# Stage specific files or all changes
git add feature_engineering.py
git add .

# Commit staged changes with a descriptive message
git commit -m "Add rolling-window vibration features for RUL model"

# View commit history
git log --oneline --graph --all

# Push local commits to remote
git push origin main

# Pull latest changes from remote
git pull origin main
```

### Branching and Merging

**Key Points**

Branches allow isolated development of a feature or experiment without affecting the main codebase.

```bash
# Create and switch to a new branch
git checkout -b feature/lstm-rul-model
# Equivalent modern syntax:
git switch -c feature/lstm-rul-model

# Switch between existing branches
git switch main

# Merge a feature branch into main
git switch main
git merge feature/lstm-rul-model

# Delete a branch after merging
git branch -d feature/lstm-rul-model
```

**Merge Conflicts**

A merge conflict occurs when the same lines of a file have been modified differently on two branches being merged. Git marks the conflicting sections directly in the file:



```
\<\<<<<<< HEAD
learning_rate = 0.001
=======
learning_rate = 0.0005
\>\>>>>>> feature/lstm-rul-model
```

Resolving requires manually editing the file to the desired final content, removing the conflict markers, then staging and committing the resolution:

```bash
git add training_config.py
git commit -m "Resolve learning rate conflict between main and lstm branch"
```

Below is an SVG diagram illustrating a typical feature-branch workflow:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 220">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Feature Branch Workflow (svg_diagram)</text>
<line x1="40" y1="60" x2="420" y2="60" stroke="#4a90d9" stroke-width="3" />
<text x="10" y="55" font-family="sans-serif" font-size="11" fill="#4a90d9">main</text>
<circle cx="80" cy="60" r="5" fill="#4a90d9" />
<circle cx="380" cy="60" r="5" fill="#4a90d9" />
<path d="M 80 60 Q 150 130 220 130" fill="none" stroke="#e08a2f" stroke-width="3" />
<line x1="220" y1="130" x2="340" y2="130" stroke="#e08a2f" stroke-width="3" />
<text x="150" y="150" font-family="sans-serif" font-size="11" fill="#c0691a">feature/lstm-rul-model</text>
<circle cx="220" cy="130" r="5" fill="#e08a2f" />
<circle cx="340" cy="130" r="5" fill="#e08a2f" />
<path d="M 340 130 Q 360 100 380 60" fill="none" stroke="#27ae60" stroke-width="3" />
<text x="330" y="95" font-family="sans-serif" font-size="10" fill="#1e8449">merge</text>
</svg>

### Undoing Changes

```bash
# Discard uncommitted changes in a file (working directory)
git restore feature_engineering.py

# Unstage a file (keep changes in working directory)
git restore --staged feature_engineering.py

# Amend the most recent commit (before pushing)
git commit --amend -m "Corrected commit message"

# Revert a commit by creating a new inverse commit (safe for shared/pushed history)
git revert <commit-hash>

# Reset branch pointer to an earlier commit
git reset --soft <commit-hash>   # keeps changes staged
git reset --mixed <commit-hash>  # keeps changes unstaged (default)
git reset --hard <commit-hash>   # discards changes entirely
```

[Fact] `git revert` is documented to create a new commit that undoes the changes of a specified prior commit, preserving history, whereas `git reset --hard` rewrites the branch pointer and discards subsequent commits' changes from the working directory — a documented distinction that determines which command is safe to use on already-shared/pushed branches (`revert`) versus local-only branches (`reset`).

### Inspecting History and Differences

```bash
git log --oneline                      # condensed commit history
git log -p feature_engineering.py       # full diff history for one file
git diff                                # unstaged changes vs. last commit
git diff --staged                       # staged changes vs. last commit
git blame feature_engineering.py        # line-by-line commit attribution
git show <commit-hash>                  # full details of a specific commit
```

### Remote Repositories and Collaboration

```bash
git remote -v                              # list configured remotes
git remote add origin <url>                # add a remote
git fetch origin                           # download remote changes without merging
git push -u origin feature/lstm-rul-model  # push new branch, set upstream tracking
```

**Pull Requests / Merge Requests** (platform feature, not Git itself): the standard collaborative workflow of proposing changes from a feature branch for review before merging into a shared branch such as `main`, typically used on hosting platforms like GitHub or GitLab.

### Handling Data Science-Specific Files

**`.gitignore` for ML Projects**



```
# Environment
venv/
__pycache__/
*.pyc

# Large data files (typically tracked separately, e.g., DVC or cloud storage)
*.csv
*.parquet
data/raw/

# Model checkpoints and artifacts
*.pt
*.h5
checkpoints/

# Jupyter checkpoints
.ipynb_checkpoints/
```

[Inference] Large sensor datasets and trained model binaries are generally excluded from standard Git tracking because Git's history model is not well-suited to efficiently storing large binary files that change frequently, which is why dedicated tools exist specifically for this purpose (e.g., Git LFS for large file storage, or DVC for data/model versioning); the appropriate tool depends on team infrastructure and file size/update frequency.

**Notebook Version Control Considerations**

Jupyter notebooks (`.ipynb`) store output cells and execution metadata as JSON alongside code, which can produce noisy, hard-to-review diffs when committed directly. [Unverified] Whether to strip output cells before committing, use a diff tool specialized for notebooks, or convert to script format for version control depends on team workflow preferences and is not a single universally agreed-upon practice.

### Tagging Releases

```bash
# Create an annotated tag for a model release
git tag -a v1.2.0 -m "RUL model v1.2.0: added vibration lag features"
git push origin v1.2.0

# List tags
git tag -l
```

Tags provide immutable reference points useful for marking which exact code version produced a specific deployed predictive maintenance model, supporting reproducibility when investigating a production model's behavior after the fact.

### Common Pitfalls

- **Committing large binary files directly**: repeatedly committing large model checkpoints or raw sensor datasets bloats repository size indefinitely, since Git retains every version in history by default; use Git LFS, DVC, or external storage with reference pointers instead.
- **Force-pushing to shared branches**: `git push --force` rewrites remote history and can silently discard collaborators' commits; `git push --force-with-lease` is a safer alternative that fails if the remote has commits the local branch doesn't know about.
- **Committing secrets or credentials**: API keys or database credentials committed to history remain recoverable even after later removal from the current file state, requiring history-rewriting tools (e.g., `git filter-repo`) and credential rotation if leaked.
- **Vague commit messages**: messages like "fix" or "update" provide no useful context when investigating which change introduced a regression in model performance months later; descriptive, scoped commit messages aid debugging and reproducibility.
- **Not pinning dependency/environment state alongside code**: a Git commit alone does not guarantee reproducibility unless dependency versions (`requirements.txt`, `environment.yml`) are also tracked and consistent with the code at that commit.

**Related Topics**

- Python Programming for Data Science
- Experiment Tracking and Model Versioning (MLflow, DVC)
- Collaborative Software Development Workflows
- CI/CD for Machine Learning Pipelines
- Reproducibility in Machine Learning Research
- Model Deployment and Serving