## Git Hooks and Pre Commit Frameworks


Git hooks are executable scripts that Git runs automatically at defined points in its workflow (before a commit is created, before a push is sent, after a merge completes, and so on). Pre-commit frameworks build on this mechanism by providing a declarative configuration file, versioned hook repositories, and managed tool environments, so an entire team runs identical checks without hand-maintaining shell scripts. In robotics and automation software, hooks catch problems at the cheapest possible moment: a malformed URDF, a YAML parameter file with a wrong unit, a C++ style violation in firmware, or an accidentally committed fleet credential can be stopped on the developer's machine before it reaches CI, a simulator, or a physical robot.

### 1. Git Hooks Fundamentals

#### 1.1 What a Hook Is

A hook is an executable file placed in a hooks directory whose **file name** matches a hook event. Git invokes it at the corresponding moment, passes context through arguments, environment variables, and standard input, and interprets the **exit code**.

**Key Points**

- Exit code `0` means success and Git proceeds.
- A non-zero exit code from a *blocking* hook (for example `pre-commit`, `commit-msg`, `pre-push`) aborts the operation.
- Non-blocking hooks (for example `post-commit`, `post-merge`, `post-checkout`) cannot abort the operation; their exit code is ignored for control flow.
- Hooks may be written in any language, provided the file is executable and has a valid shebang line (`#!/usr/bin/env bash`, `#!/usr/bin/env python3`).
- Hooks are **local**: they live in `.git/hooks/`, which is not version controlled or cloned, so they are not shared automatically.
- Hooks can be skipped by the developer (`--no-verify`), so client-side hooks are a convenience and quality gate, not a security boundary. Enforcement must be repeated in CI or server-side controls.

#### 1.2 Hook Locations

| Location | Scope | Shared via Git? |
| --- | --- | --- |
| `.git/hooks/` | Single local clone (default) | No |
| Directory set by `core.hooksPath` | Any directory, including a tracked one such as `.githooks/` | Yes, if the directory is committed (each clone must set the config) |
| `init.templateDir` templates | Copied into every newly initialized or cloned repository | Via machine-level config |

```bash
# Inspect the default sample hooks
ls .git/hooks/

# Point Git at a version-controlled hooks directory
git config core.hooksPath .githooks

# Set it globally for all repositories on this machine
git config --global core.hooksPath ~/.config/git/hooks
```

**Note:** Setting `core.hooksPath` replaces the default `.git/hooks/` directory for that scope; hooks in the default location stop running unless copied or referenced.

### 2. Hook Catalog

#### 2.1 Client-Side Hooks

| Hook | Runs | Arguments / input | Can abort? | Typical use |
| --- | --- | --- | --- | --- |
| `pre-commit` | Before a commit message is requested | None | Yes | Lint, format, secret scan, fast tests |
| `prepare-commit-msg` | After default message is built, before editor opens | Message file path, source, optional commit hash | Yes | Insert ticket ID, template text |
| `commit-msg` | After the message is entered | Message file path | Yes | Validate Conventional Commits format |
| `post-commit` | After a commit completes | None | No | Notifications, local bookkeeping |
| `pre-rebase` | Before rebase starts | Upstream, branch | Yes | Prevent rebasing published branches |
| `post-checkout` | After `git checkout` or `git switch` | Previous ref, new ref, branch-flag | No | Regenerate files, refresh dependencies |
| `post-merge` | After a successful merge | Squash flag | No | Reinstall dependencies when lockfiles change |
| `pre-push` | Before pushing | Remote name, URL; refs on stdin | Yes | Slower tests, block pushes to protected branches |
| `pre-auto-gc` | Before automatic garbage collection | None | Yes | Skip GC under load |

#### 2.2 Server-Side Hooks

| Hook | Runs | Purpose |
| --- | --- | --- |
| `pre-receive` | Once, before any refs are updated | Reject an entire push (policy, signatures, size limits) |
| `update` | Once per ref being updated | Per-branch or per-tag policy |
| `post-receive` | After all refs are updated | Trigger CI, deployments, notifications |

Hosted platforms (GitHub, GitLab, Bitbucket) generally do not let users install arbitrary server-side hook scripts on shared cloud plans; equivalent behavior is provided through branch protection, rulesets, push rules, and CI. Self-hosted Git servers allow direct hook installation.

### 3. Hook Execution Flow

```mermaid
flowchart TD
    A[git commit] --> B[pre-commit hook]
    B --> C{Exit code 0?}
    C -- No --> X[Commit aborted]
    C -- Yes --> D[prepare-commit-msg hook]
    D --> E[Editor opens for message]
    E --> F[commit-msg hook]
    F --> G{Exit code 0?}
    G -- No --> X
    G -- Yes --> H[Commit object created]
    H --> I[post-commit hook]
    I --> J[git push]
    J --> K[pre-push hook]
    K --> L{Exit code 0?}
    L -- No --> Y[Push aborted]
    L -- Yes --> M[Server: pre-receive / update]
    M --> N[Refs updated]
    N --> O[post-receive]
```

### 4. Writing Native Hooks

#### 4.1 A Minimal `pre-commit` Hook

The hook below rejects commits containing leftover debug markers in staged Python files. It checks the **staged content** (the index), not the working tree, which avoids validating changes the developer chose not to stage.

```bash
#!/usr/bin/env bash
# .githooks/pre-commit
set -euo pipefail

# Staged files that were added, copied, modified, or renamed
mapfile -d '' files < <(git diff --cached --name-only --diff-filter=ACMR -z -- '*.py')

status=0
for f in "${files[@]}"; do
  if git show ":${f}" | grep -nE 'breakpoint\(\)|pdb\.set_trace\(\)' >/dev/null; then
    echo "Debug statement found in staged file: ${f}" >&2
    status=1
  fi
done

exit "$status"
```

```bash
chmod +x .githooks/pre-commit
git config core.hooksPath .githooks
```

**Output (when a staged file contains `breakpoint()`)**

```text
Debug statement found in staged file: src/planner/trajectory.py
```

The commit is aborted because the script exits with status `1`.

**Key Points**

- Use `git diff --cached --name-only --diff-filter=ACMR -z` with NUL-delimited handling to be safe with spaces and unusual file names.
- Read staged content with `git show ":path"` rather than reading the working-tree file.
- Keep `pre-commit` fast (seconds); move slow suites to `pre-push` or CI.

#### 4.2 A `commit-msg` Hook for Conventional Commits

```bash
#!/usr/bin/env bash
# .githooks/commit-msg
set -euo pipefail

msg_file="$1"
first_line="$(head -n1 "$msg_file")"
pattern='^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\([a-z0-9._-]+\))?!?: .{1,72}$'

# Allow merge and revert commits generated by Git
if [[ "$first_line" =~ ^(Merge|Revert) ]]; then
  exit 0
fi

if [[ ! "$first_line" =~ $pattern ]]; then
  cat >&2 <<'EOF'
Invalid commit message. Expected: type(scope)!: description
Examples:
  feat(gripper): add calibration service
  fix(nav)!: change waypoint units to metres
EOF
  exit 1
fi
```

#### 4.3 A `pre-push` Hook Reading Standard Input

For `pre-push`, Git supplies one line per ref on standard input in the form `<local ref> <local sha> <remote ref> <remote sha>`.

```bash
#!/usr/bin/env bash
# .githooks/pre-push
set -euo pipefail

remote="$1"
zero="0000000000000000000000000000000000000000"

while read -r local_ref local_sha remote_ref remote_sha; do
  # Block direct pushes to main
  if [[ "$remote_ref" == "refs/heads/main" ]]; then
    echo "Direct pushes to main are blocked. Open a pull request." >&2
    exit 1
  fi
done

# Run the fast unit-test subset
make test-fast
```

**Note:** Zero-length object IDs appear when a ref is being created or deleted; hooks that inspect commit ranges must handle that case. On repositories using SHA-256 object format the zero ID is longer.

#### 4.4 Sharing Native Hooks with the Team

Because `core.hooksPath` is per-clone configuration, teams typically bootstrap it with a setup step:

```bash
# scripts/bootstrap.sh
#!/usr/bin/env bash
set -euo pipefail
git config core.hooksPath .githooks
echo "Git hooks installed from .githooks/"
```

Include this in the project setup documentation, a `make setup` target, or a package-manager `postinstall` script.

### 5. Limitations of Hand-Written Hooks

| Limitation | Effect |
| --- | --- |
| Not distributed by cloning | Each developer must install manually |
| No dependency management | Scripts assume tools are already installed at compatible versions |
| Runs on the whole repo or requires manual file filtering | Slow and error-prone |
| No standard configuration | Every project reinvents skip logic, file filtering, and parallelism |
| Cross-platform fragility | Shell scripts behave differently on Windows, macOS, and Linux |
| Bypassable | `git commit --no-verify` skips `pre-commit` and `commit-msg` |

These limitations motivate hook-management frameworks.

### 6. Pre-Commit Frameworks Overview

| Framework | Language / runtime | Configuration | Notes |
| --- | --- | --- | --- |
| **pre-commit** | Python (hooks in many languages) | `.pre-commit-config.yaml` | Most widely used; manages isolated environments per hook |
| **Husky** | Node.js | `.husky/` directory of scripts | Popular in JavaScript projects; installs via `prepare` script |
| **lint-staged** | Node.js | `package.json` or config file | Runs commands only on staged files; often paired with Husky |
| **Lefthook** | Go binary | `lefthook.yml` | Fast, parallel execution, language-agnostic |
| **Overcommit** | Ruby | `.overcommit.yml` | Ruby-oriented ecosystems |
| **hk** | Rust | Pkl-based configuration | Newer entrant; verify current documentation before adoption [Unverified: feature set evolves quickly] |
| **prek** | Rust | Compatible with `.pre-commit-config.yaml` | Reimplementation of the pre-commit workflow; verify current status and compatibility [Unverified] |

The remainder of this reference focuses on the **pre-commit** framework (pre-commit.com), then contrasts Husky, lint-staged, and Lefthook.

### 7. The `pre-commit` Framework

#### 7.1 Architecture

```mermaid
flowchart LR
    A[.pre-commit-config.yaml] --> B[pre-commit CLI]
    B --> C[Clone hook repos at pinned rev]
    C --> D[Cache in ~/.cache/pre-commit]
    D --> E[Build isolated env per hook language]
    F[Installed shim in .git/hooks/pre-commit] --> B
    G[git commit] --> F
    B --> H[Filter staged files by types, files, exclude]
    H --> I[Run each hook on matching files]
    I --> J{Any hook failed or modified files?}
    J -- Yes --> K[Abort commit]
    J -- No --> L[Commit proceeds]
```

**Key Points**

- `pre-commit install` writes a small shim script into `.git/hooks/`; the shim delegates to the `pre-commit` executable, which reads the YAML configuration.
- Each hook repository is cloned at a pinned `rev` (tag or commit SHA) and cached, making runs reproducible.
- Hooks run in **isolated environments** created per language (Python virtualenv, Node, Ruby, Go, Rust, Docker, system, and others), so tool versions are not dependent on the developer's global installation.
- Only **staged files** are passed to hooks by default; unstaged changes are stashed during the run and restored afterward.
- If a hook **modifies files** (for example a formatter), pre-commit treats the run as failed so the developer can review and re-stage the changes.

#### 7.2 Installation and Setup

```bash
# Install the tool
pip install pre-commit          # or: pipx install pre-commit, brew install pre-commit

# Verify
pre-commit --version

# Install the git hook shim(s) into the current clone
pre-commit install

# Also install for other hook types
pre-commit install --hook-type commit-msg
pre-commit install --hook-type pre-push
```

**Note:** Alternatively set `default_install_hook_types` in the configuration file so a single `pre-commit install` installs all required hook types.

#### 7.3 Configuration File Anatomy

```yaml
# .pre-commit-config.yaml
minimum_pre_commit_version: "3.0.0"
default_install_hook_types: [pre-commit, commit-msg, pre-push]
default_stages: [pre-commit]
fail_fast: false

repos:
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: v5.0.0           # pin to a tag or full commit SHA
    hooks:
      - id: trailing-whitespace
      - id: end-of-file-fixer
      - id: check-yaml
        args: [--allow-multiple-documents]
      - id: check-xml
      - id: check-json
      - id: check-added-large-files
        args: [--maxkb=500]
      - id: check-merge-conflict
      - id: detect-private-key
```

| Field | Level | Meaning |
| --- | --- | --- |
| `repos` | Top | List of hook repositories |
| `repo` | Repo | Git URL, or `local` / `meta` for special cases |
| `rev` | Repo | Tag or commit SHA to check out |
| `hooks[].id` | Hook | Hook identifier defined by the hook repository |
| `args` | Hook | Extra arguments appended to the command |
| `files` / `exclude` | Hook or top | Python-regex path filters |
| `types` / `types_or` / `exclude_types` | Hook | File-type filters based on identify tags (`python`, `yaml`, `c++`, and others) |
| `stages` | Hook | Which Git hook stages to run at |
| `pass_filenames` | Hook | Whether to pass matched file names to the command |
| `always_run` | Hook | Run even when no files match |
| `require_serial` | Hook | Disable parallel execution for this hook |
| `additional_dependencies` | Hook | Extra packages installed into the hook's environment |
| `verbose` | Hook | Print output even on success |
| `fail_fast` | Top | Stop after the first failing hook |

Field names and stage naming (for example `pre-commit` versus the older `commit`) changed across versions; confirm against the documentation for the installed version.

#### 7.4 Robotics and Automation Example Configuration

```yaml
# .pre-commit-config.yaml
minimum_pre_commit_version: "3.0.0"
default_install_hook_types: [pre-commit, commit-msg]

repos:
  # General hygiene
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: v5.0.0
    hooks:
      - id: trailing-whitespace
      - id: end-of-file-fixer
      - id: check-yaml
      - id: check-xml            # URDF, launch XML, package.xml
      - id: check-added-large-files
        args: [--maxkb=1000]
      - id: detect-private-key

  # Python formatting and linting (planners, ROS nodes, tooling)
  - repo: https://github.com/astral-sh/ruff-pre-commit
    rev: v0.6.9
    hooks:
      - id: ruff
        args: [--fix]
      - id: ruff-format

  # C and C++ formatting for firmware and drivers
  - repo: https://github.com/pre-commit/mirrors-clang-format
    rev: v18.1.8
    hooks:
      - id: clang-format
        types_or: [c, c++]

  # Shell scripts
  - repo: https://github.com/shellcheck-py/shellcheck-py
    rev: v0.10.0.1
    hooks:
      - id: shellcheck

  # Secret scanning for fleet and cloud credentials
  - repo: https://github.com/gitleaks/gitleaks
    rev: v8.21.2
    hooks:
      - id: gitleaks

  # Conventional Commits enforcement
  - repo: https://github.com/compilerla/conventional-pre-commit
    rev: v3.6.0
    hooks:
      - id: conventional-pre-commit
        stages: [commit-msg]

  # Project-specific checks
  - repo: local
    hooks:
      - id: validate-robot-params
        name: Validate robot parameter files
        entry: python tools/validate_params.py
        language: system
        files: ^config/.*\.ya?ml$
        pass_filenames: true

      - id: urdf-check
        name: Check URDF files
        entry: bash -c 'for f in "$@"; do check_urdf "$f" || exit 1; done' --
        language: system
        files: \.urdf(\.xacro)?$
```

**Note:** The `rev` values above are illustrative; pin to the current release or a full commit SHA when adopting each hook, and run `pre-commit autoupdate` to refresh them. The `urdf-check` hook assumes the ROS `urdfdom` tools are installed on the developer machine, and xacro files generally must be expanded (for example with `xacro`) before URDF validation, so adapt that entry to your workspace.

#### 7.5 A Local Validation Script

```python
#!/usr/bin/env python3
# tools/validate_params.py
"""Validate robot parameter YAML files: required keys and safe ranges."""
import sys
import yaml

LIMITS = {
    "max_joint_speed_rad_s": (0.0, 3.14),
    "max_torque_nm": (0.0, 50.0),
}

def validate(path: str) -> list[str]:
    errors = []
    with open(path, "r", encoding="utf-8") as fh:
        data = yaml.safe_load(fh) or {}
    for key, (lo, hi) in LIMITS.items():
        if key not in data:
            continue
        value = data[key]
        if not isinstance(value, (int, float)) or not (lo <= value <= hi):
            errors.append(f"{path}: {key}={value!r} outside [{lo}, {hi}]")
    return errors

def main(paths: list[str]) -> int:
    all_errors = []
    for p in paths:
        all_errors.extend(validate(p))
    for e in all_errors:
        print(e, file=sys.stderr)
    return 1 if all_errors else 0

if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
```

**Output (when a file specifies `max_torque_nm: 120`)**

```text
Validate robot parameter files...........................................Failed
- hook id: validate-robot-params
- exit code: 1

config/arm.yaml: max_torque_nm=120 outside [0.0, 50.0]
```

Client-side validation of limits is a convenience and an early warning; authoritative limit enforcement for safety must live in reviewed code, CI, and the controller itself.

### 8. Everyday Commands

| Command | Purpose |
| --- | --- |
| `pre-commit install` | Install the hook shim into the current clone |
| `pre-commit run` | Run hooks against currently staged files |
| `pre-commit run --all-files` | Run hooks against every tracked file |
| `pre-commit run <hook-id>` | Run a single hook |
| `pre-commit run --files a.py b.py` | Run hooks on specific files |
| `pre-commit run --from-ref origin/main --to-ref HEAD` | Run on files changed in a range (common in CI) |
| `pre-commit autoupdate` | Update `rev` fields to the latest tags |
| `pre-commit autoupdate --freeze` | Update and pin to commit SHAs |
| `pre-commit clean` | Remove cached hook environments |
| `pre-commit gc` | Remove unused cached repositories |
| `pre-commit uninstall` | Remove installed shim |
| `pre-commit validate-config .pre-commit-config.yaml` | Check configuration syntax |
| `pre-commit try-repo <url>` | Try hooks from a repository without adding them to configuration |
| `SKIP=hook-id git commit ...` | Skip specific hooks for one commit |
| `git commit --no-verify` | Skip all client-side hooks |

**Example**

```bash
git add src/planner/trajectory.py
git commit -m "fix(planner): clamp joint limits"
```

**Output**

```text
trim trailing whitespace.................................................Passed
fix end of files.........................................................Passed
check yaml...........................................(no files to check)Skipped
ruff.....................................................................Failed
- hook id: ruff
- exit code: 1
- files were modified by this hook

Found 2 errors (2 fixed, 0 remaining).

ruff-format..............................................................Failed
- hook id: ruff-format
- files were modified by this hook

1 file reformatted
```

Since hooks modified files, the commit is aborted. Review the changes, re-stage, and commit again:

```bash
git add -u
git commit -m "fix(planner): clamp joint limits"
```

### 9. Writing Your Own Hook Repository

A reusable hook repository contains a `.pre-commit-hooks.yaml` at its root that declares hooks for consumers.

```yaml
# .pre-commit-hooks.yaml
- id: check-ros-package-xml
  name: Check ROS package.xml
  description: Validates package.xml format and version consistency.
  entry: check-ros-package-xml
  language: python
  files: (^|/)package\.xml$
  pass_filenames: true
```

Consumers reference it:

```yaml
repos:
  - repo: https://github.com/org/robotics-hooks
    rev: v1.2.0
    hooks:
      - id: check-ros-package-xml
```

**Key Points**

- `entry` names an executable installed by the package (for Python hooks, a console script defined in `pyproject.toml`).
- `language` selects how the environment is built (`python`, `node`, `golang`, `rust`, `docker`, `docker_image`, `system`, `script`, `fail`, `pygrep`, and others).
- Tag releases of the hook repository with SemVer so consumers can pin and update predictably.

### 10. Filtering, Performance, and Parallelism

**Practices**

- Prefer `types` / `types_or` over hand-written `files` regexes where possible; they rely on file-content identification and handle extensions such as `.hpp`, `.cc`, and shebang scripts.
- Set `exclude` for generated code, vendored dependencies, and third-party firmware SDKs.
- pre-commit runs hooks on batches of files and can parallelize across processors; hooks that must see all files at once (for example a whole-project type checker) should set `pass_filenames: false` and `require_serial: true`.
- Place fast, fixing hooks first and slow hooks later; use `fail_fast: true` sparingly since it hides subsequent problems.
- Reserve heavy work (full simulation runs, hardware-in-the-loop) for `pre-push` or CI rather than `pre-commit`.

```yaml
  - repo: local
    hooks:
      - id: mypy-project
        name: mypy (whole project)
        entry: mypy src/
        language: system
        types: [python]
        pass_filenames: false
        require_serial: true

      - id: sim-smoke-test
        name: Simulation smoke test
        entry: make sim-smoke
        language: system
        stages: [pre-push]
        pass_filenames: false
        always_run: true
```

### 11. Running Hooks in CI

Client-side hooks are skippable, so CI must run the same configuration as the authoritative check.

```yaml
# .github/workflows/pre-commit.yml
name: pre-commit

on:
  pull_request:
  push:
    branches: [main]

permissions:
  contents: read

jobs:
  pre-commit:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - uses: pre-commit/action@v3.0.1
        with:
          extra_args: --from-ref origin/${{ github.base_ref }} --to-ref HEAD
```

**Note:** The `--from-ref` / `--to-ref` arguments depend on the event type; on `push` events `github.base_ref` is empty, so use conditional arguments or `--all-files` for that trigger. Some teams use a hosted service (pre-commit.ci) that also auto-fixes and updates hook versions; availability and terms depend on the provider.

Because the CI job runs the same YAML, the repository has a single source of truth for checks, and developers can reproduce any CI failure locally with `pre-commit run --all-files`.

### 12. Alternative Frameworks

#### 12.1 Husky and lint-staged (Node.js)

```bash
npm install --save-dev husky lint-staged
npx husky init
```

```bash
# .husky/pre-commit
npx lint-staged
```

```json
{
  "lint-staged": {
    "*.{ts,tsx,js}": ["eslint --fix", "prettier --write"],
    "*.{json,md,yml}": ["prettier --write"]
  }
}
```

Husky manages the `core.hooksPath` setting (typically pointing at `.husky/_`) via the `prepare` npm lifecycle script, so hooks are installed after `npm install`. lint-staged runs commands only on staged files and re-adds automatically fixed files to the commit. Exact behavior of `husky init` and the layout of `.husky/` differ between Husky major versions.

#### 12.2 Lefthook

```yaml
# lefthook.yml
pre-commit:
  parallel: true
  commands:
    ruff:
      glob: "*.py"
      run: ruff check --fix {staged_files}
      stage_fixed: true
    clang-format:
      glob: "*.{c,cpp,h,hpp}"
      run: clang-format -i {staged_files}
      stage_fixed: true

commit-msg:
  commands:
    conventional:
      run: ./scripts/check_commit_msg.sh {1}

pre-push:
  commands:
    fast-tests:
      run: make test-fast
```

```bash
lefthook install
```

#### 12.3 Comparison

| Criterion | pre-commit | Husky + lint-staged | Lefthook |
| --- | --- | --- | --- |
| Runtime required | Python | Node.js | None (single binary) |
| Tool isolation | Per-hook managed environments | Uses project `node_modules` | Uses tools already on the system |
| Shared hook ecosystem | Large public catalog of hook repositories | npm packages invoked as commands | Commands defined per project |
| Parallelism | Batches files; parallel by default within a hook | Sequential per configured command list | Explicit `parallel: true` |
| Best fit | Polyglot repositories, Python-centric robotics stacks | JavaScript and TypeScript projects | Polyglot monorepos wanting speed and no runtime dependency |

### 13. Security Considerations

**Key Points**

- **Hooks execute arbitrary code.** Cloning a repository does not activate hooks automatically, but running `pre-commit install` or setting `core.hooksPath` and then committing does execute the configured commands. Review `.pre-commit-config.yaml` and any `repo: local` entries in untrusted repositories before installing.
- **Pin hook versions** to tags or, more strongly, full commit SHAs (`pre-commit autoupdate --freeze`). A mutable tag could otherwise change what code runs on every developer machine.
- **Vet third-party hook repositories** as you would any dependency: maintainers, release practices, and the tools they download.
- **Do not treat hooks as enforcement.** `--no-verify` and `SKIP=` bypass them; repeat checks in CI and protect branches with required status checks.
- **Avoid printing secrets** in hook output, and never embed credentials in hook scripts.
- **Scope secret scanners** to staged content and complement them with server-side push protection.

### 14. Troubleshooting

| Symptom | Likely cause | Resolution |
| --- | --- | --- |
| Hook never runs | Shim not installed, or `core.hooksPath` overrides it | `pre-commit install`; check `git config --get core.hooksPath` |
| `Cowardly refusing to install hooks with core.hooksPath set` | pre-commit refuses when `core.hooksPath` is configured | Unset it (`git config --unset-all core.hooksPath`) or choose a single hook manager |
| Hook script not executed | Missing execute bit or shebang (native hooks) | `chmod +x`; fix the shebang line |
| Commit aborted but no error shown | Hook modified files (formatter) | Run `git status`, review, `git add`, and commit again |
| Hooks are slow on first run | Environments being built and cached | Expected once; cache persists in the pre-commit cache directory |
| Stale or broken environment | Interpreter upgraded or cache corrupted | `pre-commit clean` then rerun |
| Works locally but fails in CI (or reverse) | Different tool versions or unpinned `system` hooks | Prefer managed-language hooks; pin versions; align CI image |
| Windows line-ending failures | CRLF conversion in scripts | Add `.gitattributes` rules such as `*.sh text eol=lf` |
| Hook conflicts with IDE Git client | Client runs hooks with a different `PATH` | Configure `PATH` for the client, or use managed environments |

```bash
# Diagnostic commands
git config --show-origin --get-all core.hooksPath
ls -l .git/hooks/pre-commit
pre-commit run --all-files --verbose
GIT_TRACE=1 git commit --allow-empty -m "test: trace hook execution"
```

### 15. Adoption Strategy

1. **Start small.** Enable non-controversial hooks first (whitespace, end-of-file, YAML/XML validity, large-file and private-key checks).
2. **Baseline the repository.** Run `pre-commit run --all-files` once in a dedicated commit so later diffs contain only real changes.
3. **Record the baseline commit** so blame tools can ignore it:

```bash
echo "<baseline-commit-sha>  # apply pre-commit formatting" >> .git-blame-ignore-revs
git config blame.ignoreRevsFile .git-blame-ignore-revs
```

4. **Add formatters, then linters, then heavier checks**, communicating each addition to the team.
5. **Mirror in CI** as the authoritative gate.
6. **Automate updates** with `pre-commit autoupdate` on a schedule (through a bot or scheduled workflow) and review the resulting pull request.
7. **Document the setup** in the contributing guide, including how to install hooks and when skipping is acceptable.

### 16. Worked Example: Adding pre-commit to a Robot-Arm Repository

**Scenario:** A repository contains Python planners in `src/`, C++ firmware in `firmware/`, ROS launch and parameter files in `config/`, and shell scripts in `scripts/`. The team wants consistent formatting, secret scanning, parameter validation, and Conventional Commits.

**Step 1 – Install the tool and create the configuration.**

```bash
pipx install pre-commit
cat > .pre-commit-config.yaml \<\<'EOF'
default_install_hook_types: [pre-commit, commit-msg]
repos:
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: v5.0.0
    hooks:
      - id: trailing-whitespace
      - id: end-of-file-fixer
      - id: check-yaml
      - id: check-added-large-files
      - id: detect-private-key
  - repo: https://github.com/astral-sh/ruff-pre-commit
    rev: v0.6.9
    hooks:
      - id: ruff
        args: [--fix]
      - id: ruff-format
  - repo: https://github.com/pre-commit/mirrors-clang-format
    rev: v18.1.8
    hooks:
      - id: clang-format
        types_or: [c, c++]
  - repo: https://github.com/compilerla/conventional-pre-commit
    rev: v3.6.0
    hooks:
      - id: conventional-pre-commit
        stages: [commit-msg]
  - repo: local
    hooks:
      - id: validate-robot-params
        name: Validate robot parameter files
        entry: python tools/validate_params.py
        language: system
        files: ^config/.*\.ya?ml$
EOF
```

**Step 2 – Install the hooks and baseline the repository.**

```bash
pre-commit install
pre-commit run --all-files
git add -A
git commit -m "style: apply pre-commit formatting baseline"
```

**Step 3 – Verify commit-message enforcement.**

```bash
git commit --allow-empty -m "updated stuff"
```

**Output (message wording depends on the hook version)**

```text
Conventional Commit......................................................Failed
- hook id: conventional-pre-commit
- duration: 0.05s
- exit code: 1

[Bad commit message] \>\> updated stuff
Your commit message does not follow Conventional Commits formatting
```

**Step 4 – Add the CI mirror** using the workflow in section 11, and make the `pre-commit` job a required status check on protected branches.

**Step 5 – Schedule updates.** Run `pre-commit autoupdate --freeze` periodically and review the resulting diff before merging.

**Conclusion**

Git hooks provide the raw mechanism for running automated checks at defined points in the Git workflow, but they are local, unmanaged, and skippable. Pre-commit frameworks solve distribution and reproducibility through a declarative configuration, pinned and isolated tool environments, and staged-file filtering, turning hooks into a practical team-wide quality gate. In robotics and automation projects, this catches format violations, invalid configuration, leaked credentials, and malformed commit messages before they reach CI or a physical machine. Because hooks can always be bypassed, the same configuration must be enforced in CI and backed by branch protection, so that local hooks give fast feedback while CI remains the authoritative check.

**Related Topics**

- Conventional Commits and commit message linting
- Secret scanning tools and server-side push protection
- Continuous integration pipelines and required status checks
- Code formatting and static analysis tooling (Ruff, clang-format, clang-tidy, cppcheck)
- Branch protection rules and rulesets
- Signed commits and tags
- Monorepo tooling and change-detection strategies
- Software supply-chain security for hook and tool dependencies
- Merge queues and pre-merge validation
- Hardware-in-the-loop and simulation testing stages in CI