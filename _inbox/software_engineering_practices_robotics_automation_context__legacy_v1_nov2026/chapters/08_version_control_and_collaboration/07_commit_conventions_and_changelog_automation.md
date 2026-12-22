## Commit Conventions and Changelog Automation


### Overview

A **commit convention** is a team agreement on the structure and vocabulary of commit messages. A **changelog** is a human-readable record of notable changes between releases. When commit messages follow a machine-parseable convention, tooling can derive the changelog, the next version number, and release notes directly from Git history, removing a manual and error-prone step from release engineering.

In robotics and automation, this matters more than in many other domains. Firmware images, ROS packages, message definitions, and fleet software are consumed by downstream teams, integrators, and field technicians who need to know *what changed, whether it is breaking, and whether it affects safety behavior* before they deploy to physical hardware. A trustworthy, traceable changelog is part of release evidence.

**Key Points**

- Commit messages are **structured data** when a convention is enforced. The changelog, version bump, and release notes become derived artifacts.
- The most widely adopted convention is **Conventional Commits**, which maps naturally onto **Semantic Versioning (SemVer)**.
- Automation has three layers: **enforcement** (lint messages), **derivation** (compute version and changelog), and **publication** (tag, release, artifacts).
- Automation cannot fix poor commit content. Good messages still require human judgment about *why* a change was made.
- Tool options, defaults, and configuration keys change across versions, so verify against current documentation **[Unverified: version-specific tool behavior]**.

---

### Foundational Concepts

#### Refresher: Semantic Versioning

**Semantic Versioning** expresses a version as `MAJOR.MINOR.PATCH`. A MAJOR increment signals incompatible interface changes, MINOR signals backward-compatible new functionality, and PATCH signals backward-compatible bug fixes. Pre-release identifiers (`1.4.0-rc.1`) and build metadata (`1.4.0+build.7`) may be appended.

#### Refresher: Git Tags

A **tag** is a named reference to a specific commit, used to mark releases. *Annotated* tags are full Git objects with a tagger, date, and message, and can be signed. *Lightweight* tags are plain references. Release tooling normally relies on annotated tags to find the previous release.

#### Refresher: Merge Methods

Pull request platforms offer merge commits, squash merges, and rebase merges. The chosen method determines **which commit messages actually reach the mainline**, so it directly controls what changelog tooling sees.

#### Terminology

| Term | Meaning |
| --- | --- |
| **Conventional Commits** | A specification for structured commit messages |
| **Type** | Category of change (`feat`, `fix`, `docs`, and others) |
| **Scope** | Optional subsystem or component name in parentheses |
| **Breaking change** | A change that requires consumers to modify their code, configuration, or deployment |
| **Footer / trailer** | Key-value lines at the end of a message (`Refs:`, `BREAKING CHANGE:`) |
| **Changelog** | Curated or generated list of changes per release |
| **Release notes** | Audience-oriented narrative of a release, often built from the changelog |
| **Commit linting** | Automated validation of message format |
| **Release automation** | Tooling that computes the version, updates files, tags, and publishes |
| **Keep a Changelog** | A widely used changelog format with standard category headings |

---

### Anatomy of a Good Commit Message

#### General Structure

```text
<subject line: imperative, about 50 characters>

<body: explains WHY, wraps at about 72 characters>

<footer: references, breaking changes, co-authors>
```

| Element | Guidance |
| --- | --- |
| **Subject** | Imperative mood ("add", "fix"), no trailing period, about 50 characters (72 as a common hard limit) |
| **Blank line** | Separates subject from body, and many tools rely on it |
| **Body** | Explain motivation, context, and trade-offs. The diff already shows *what* changed |
| **Footer** | Ticket references, breaking change notes, sign-offs |

**Example**: a poor message versus a good one

```text
# Poor
fixed stuff

# Good
fix(gripper): clamp closing force to configured limit

The closing command previously forwarded the raw operator value to the
driver. An out-of-range value could exceed the fragile-part threshold.
Clamp in the driver layer so the limit holds regardless of the caller.

Refs: ROBO-214
```

#### Atomic Commits

Each commit should represent one logical change that builds and passes tests where practical. Atomic commits make `git bisect`, `git revert`, and changelog derivation more accurate, because a commit maps to exactly one entry.

---

### Conventional Commits

#### Format

```text
<type>[optional scope][!]: <description>

[optional body]

[optional footer(s)]
```

#### Common Types

| Type | Meaning | SemVer effect |
| --- | --- | --- |
| `feat` | New user-visible capability | MINOR |
| `fix` | Bug fix | PATCH |
| `perf` | Performance improvement | PATCH (by common configuration) |
| `refactor` | Code change with no behavior change | None (usually) |
| `docs` | Documentation only | None |
| `test` | Add or correct tests | None |
| `build` | Build system or dependency changes | None (usually) |
| `ci` | CI configuration changes | None |
| `chore` | Maintenance not covered elsewhere | None |
| `style` | Formatting, whitespace | None |
| `revert` | Reverts a previous commit | Depends on the reverted change |

The specification itself requires only `feat` and `fix` to carry meaning. The other types are conventional additions popularized by the Angular convention. Teams may define their own set. Which types trigger a release is a **tooling configuration choice** and not part of the specification **[Unverified: default release rules per tool]**.

#### Breaking Changes

A breaking change is indicated in one or both of two ways, and it triggers a MAJOR bump regardless of type.

```text
feat(interfaces)!: rename JointState.effort to JointState.torque

BREAKING CHANGE: The `effort` field is removed. Consumers must read
`torque` instead. Recorded bags using the old field need migration with
`tools/migrate_bags.py`.
```

- The `!` after the type or scope marks the change as breaking.
- A footer beginning with `BREAKING CHANGE:` (uppercase) describes the impact and migration path.

#### Scope Vocabulary

Scopes should come from a **controlled list**, so grouped changelog entries stay coherent.

```text
gripper, navigation, perception, planner, interfaces, firmware, bootloader,
fleet, telemetry, sim, ci, deps, docs
```

#### Robotics-Oriented Extensions

| Convention | Purpose | Example |
| --- | --- | --- |
| `safety` scope or trailer | Flag safety-relevant changes for reviewers and release notes | `fix(safety): reject non-finite force readings` |
| `Hardware:` trailer | Record affected hardware revisions | `Hardware: rev-B, rev-C` |
| `Refs:` / `Closes:` trailers | Link tickets and requirements for traceability | `Refs: ROBO-301` |
| `Migration:` trailer | Point to upgrade instructions | `Migration: docs/migrations/torque-field.md` |
| `Tested-on:` trailer | Record where verification occurred | `Tested-on: sim, hil-rig-02` |

These are team conventions and not part of the Conventional Commits specification. Document them in `CONTRIBUTING.md` and enforce them through linting.

```mermaid
flowchart LR
    A[Commit messages<br/>Conventional Commits] --> B[Parser]
    B --> C{Highest change type<br/>since last tag}
    C -->|BREAKING| D[MAJOR bump]
    C -->|feat| E[MINOR bump]
    C -->|fix / perf| F[PATCH bump]
    C -->|only docs / chore / ci| G[No release]
    D --> H[Generate changelog]
    E --> H
    F --> H
    H --> I[Tag and publish]
```

---

### Semantic Versioning Derivation

The next version is a function of the commits since the last release. Let $v = (M, m, p)$ be the current version and $C$ the set of commits since the last tag. The bump rule is:

$$v' =
\begin{cases}
(M+1,\ 0,\ 0) & \text{if } \exists\, c \in C \text{ that is breaking} \\
(M,\ m+1,\ 0) & \text{else if } \exists\, c \in C \text{ of type } \texttt{feat} \\
(M,\ m,\ p+1) & \text{else if } \exists\, c \in C \text{ of type } \texttt{fix} \text{ or } \texttt{perf} \\
v & \text{otherwise}
\end{cases}$$

Under SemVer, versions with `MAJOR = 0` (initial development) carry weaker stability guarantees, and tools often provide options to treat breaking changes as MINOR bumps in that range **[Unverified: per-tool 0.x handling]**.

**Key Points**

- The derived version is only as accurate as the commit types. A mislabeled breaking change ships as a MINOR release, so **review commit types in pull requests**.
- In robotics, message definitions, parameter names, launch arguments, and wire protocols are **public interfaces**. Treat changes to them as potentially breaking.

---

### Enforcing the Convention

#### Commit Message Linting

**Example**: `commitlint` configuration (`commitlint.config.js`)

```javascript
module.exports = {
  extends: ["@commitlint/config-conventional"],
  rules: {
    "type-enum": [
      2,
      "always",
      ["feat", "fix", "perf", "refactor", "docs", "test", "build", "ci", "chore", "revert"],
    ],
    "scope-enum": [
      2,
      "always",
      [
        "gripper", "navigation", "perception", "planner", "interfaces",
        "firmware", "bootloader", "fleet", "telemetry", "sim",
        "safety", "ci", "deps", "docs",
      ],
    ],
    "subject-case": [2, "never", ["upper-case", "pascal-case", "start-case"]],
    "header-max-length": [2, "always", 72],
    "body-max-line-length": [1, "always", 100],
  },
};
```

In `commitlint`, rule severity `2` is an error, `1` is a warning, and `0` disables the rule.

#### Local Enforcement with Hooks

**Example**: `pre-commit` framework configuration

```yaml
repos:
  - repo: https://github.com/alessandrojcm/commitlint-pre-commit-hook
    rev: v9.16.0
    hooks:
      - id: commitlint
        stages: [commit-msg]
        additional_dependencies: ["@commitlint/config-conventional"]
```

```bash
pre-commit install --hook-type commit-msg
```

Hook revisions are illustrative, so pin to current releases. Local hooks are **advisory**, because developers can bypass them with `--no-verify`. CI enforcement is the authoritative gate.

#### Python Ecosystem: Commitizen

**Example**: `pyproject.toml`

```toml
[tool.commitizen]
name = "cz_conventional_commits"
version = "1.4.2"
tag_format = "v$version"
version_files = [
  "pyproject.toml:version",
  "src/robot_pkg/__init__.py:__version__",
]
update_changelog_on_bump = true
changelog_incremental = true
```

```bash
cz commit                # guided interactive commit prompt
cz check --rev-range origin/main..HEAD    # validate a range of commits
cz bump --changelog      # compute version, update files and CHANGELOG, tag
```

#### CI Enforcement

**Example**: validating commits and the PR title on pull requests

```yaml
name: commit-lint

on:
  pull_request:
    branches: [main]

jobs:
  lint-commits:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: actions/setup-node@v4
        with:
          node-version: 20
      - name: Install commitlint
        run: npm install --no-save @commitlint/cli @commitlint/config-conventional
      - name: Lint commits in the PR range
        run: |
          npx commitlint \
            --from "${{ github.event.pull_request.base.sha }}" \
            --to "${{ github.event.pull_request.head.sha }}" \
            --verbose

  lint-title:
    runs-on: ubuntu-latest
    steps:
      - name: Lint PR title
        env:
          TITLE: ${{ github.event.pull_request.title }}
        run: |
          echo "$TITLE" | npx --yes @commitlint/cli@latest \
            --config-file <(echo 'module.exports={extends:["@commitlint/config-conventional"]}') \
|| exit 1
```

Action versions and package versions are illustrative. Pass the PR title through an environment variable and not by interpolating it directly into a shell command, because titles are untrusted input.

#### The Squash-Merge Consideration

```mermaid
flowchart TD
    A{Merge method} -->|Squash| B[PR title and description<br/>become the only commit on main]
    A -->|Rebase| C[Every branch commit lands on main]
    A -->|Merge commit| D[Branch commits plus a merge commit]
    B --> E[Lint the PR TITLE<br/>individual commits do not matter]
    C --> F[Lint EVERY commit]
    D --> G[Lint every commit;<br/>configure tool to ignore merge commits]
```

| Merge method | What changelog tooling reads | Enforcement target |
| --- | --- | --- |
| **Squash** | One commit whose message comes from the PR title and body | PR title (and body for breaking-change footers) |
| **Rebase** | Every commit from the branch | Every commit |
| **Merge commit** | Branch commits and the merge commit | Every commit, ignoring merge messages |

Squash merging pairs well with changelog automation for teams whose developers write informal work-in-progress commits. The trade-off is that granular history is lost from the mainline, and a single PR must represent a single changelog entry.

---

### Changelog Formats

#### Keep a Changelog

A common human-oriented format organizes entries under standard categories, with an `Unreleased` section at the top.

```markdown
# Changelog

All notable changes to this project are documented in this file.
The format is based on Keep a Changelog, and this project adheres to
Semantic Versioning.

## [Unreleased]

## [1.5.0] - 2026-09-29

### Added
- Adaptive grasp force with a hard cap enforced in the driver (ROBO-301).

### Changed
- Default closing-force limit lowered from 60 N to 40 N.

### Deprecated
- `JointState.effort` field, replaced by `torque`. Removal planned for 2.0.0.

### Removed
- Legacy serial protocol v1 support.

### Fixed
- Non-finite force readings are now rejected (ROBO-317).

### Security
- Updated the TLS library to address a published vulnerability.

[Unreleased]: https://example.com/org/robot/compare/v1.5.0...HEAD
[1.5.0]: https://example.com/org/robot/compare/v1.4.2...v1.5.0
```

#### Generated Versus Curated Changelogs

| Approach | Advantages | Disadvantages |
| --- | --- | --- |
| **Fully generated from commits** | Consistent, no manual effort, always in sync | Commit messages are written for developers and may be poor release notes |
| **Fully curated by hand** | Audience-focused, clear narrative | Time-consuming, easy to forget, drifts from reality |
| **Generated draft, curated before release** | Best balance of accuracy and readability | Requires a review step in the release process |

A common robotics practice is **generated changelog for engineering plus curated release notes for operators**. The changelog lists every change with ticket links. The release notes summarize impact, required actions, compatibility, and rollback guidance for the people who deploy to robots.

#### Suggested Release Notes Structure

```markdown
## Release 2026.10.0

### Summary
One-paragraph description of what this release is for.

### Compatibility
| Component | Required version |
|---|---|
| Firmware (base controller) | >= 3.1.0 |
| Message interfaces | 2.5.x |
| Hardware revision | rev-C |

### Upgrade actions
1. Migrate recorded bags with `tools/migrate_bags.py`.
2. Update `gripper.yaml`: rename `effort_limit` to `torque_limit`.

### Safety-relevant changes
- Closing-force limit enforced in the driver layer (ROBO-301).

### Known issues
- Adaptive force disabled on rev-A grippers pending validation.

### Rollback
Re-flash firmware 3.0.4 and pin software to tag `v1.4.2`.
```

---

### Release Automation Tools

| Tool | Ecosystem | Approach |
| --- | --- | --- |
| **semantic-release** | JavaScript, language-agnostic via plugins | Fully automated versioning, changelog, tag, and publish on every qualifying merge |
| **release-please** | Multiple languages, GitHub-centered | Opens and maintains a *release pull request* that accumulates changes; merging it cuts the release |
| **standard-version** | JavaScript | Local, manual-trigger bump and changelog (project is no longer actively maintained, so consider alternatives **[Unverified: current maintenance status]**) |
| **commit-and-tag-version** | JavaScript | Community continuation of `standard-version` |
| **Commitizen** | Python, language-agnostic | Guided commits, version bump, and changelog from the CLI |
| **git-cliff** | Any (Rust binary) | Highly configurable changelog generator from Git history |
| **conventional-changelog** | JavaScript | Library and CLI for generating changelogs from conventional commits |
| **Changesets** | JavaScript monorepos | Contributors add explicit change files, decoupled from commit messages |
| **towncrier** | Python | Fragment-based changelog, one file per change |
| **Release Drafter** | GitHub | Drafts release notes from merged PR labels |
| **bloom** | ROS | Release tooling that generates distribution packaging for ROS packages (`catkin_generate_changelog` and `catkin_prepare_release` support ROS-style changelogs) |
| **Google Release Please / GoReleaser and similar** | Various | Ecosystem-specific release pipelines |

Availability, maintenance status, and features change over time, so verify before adopting **[Unverified: current tool landscape]**.

#### Commit-Derived Versus Fragment-Based Changelogs

| Model | How entries are created | Best for |
| --- | --- | --- |
| **Commit-derived** (semantic-release, release-please, git-cliff) | Parsed from commit messages | Teams with disciplined conventions, squash-merge workflows |
| **Fragment-based** (Changesets, towncrier) | Contributors write a small file describing the change in the PR | Teams that want release-note-quality text, and monorepos with per-package versioning |

Fragment-based approaches decouple release-note wording from commit style, which suits audiences that differ from the developer team. Commit-derived approaches minimize contributor overhead.

#### Release PR Model

```mermaid
sequenceDiagram
    participant Dev as Developers
    participant Main as main branch
    participant Bot as Release bot
    participant RPR as Release PR
    participant Reg as Registry / Releases
    Dev->>Main: merge feat / fix PRs
    Main->>Bot: push event
    Bot->>RPR: open or update release PR<br/>(version bump + changelog)
    Dev->>RPR: review, curate wording
    Dev->>RPR: merge when ready to release
    RPR->>Main: version and changelog land
    Bot->>Reg: create tag and publish release
```

The release PR model keeps a **human decision point** on *when* to release and lets reviewers edit changelog wording, which fits environments where releases require validation gates (hardware testing, safety sign-off).

---

### Automation Examples

#### git-cliff Configuration

**Example**: `cliff.toml`

```toml
[changelog]
header = "# Changelog\n\n"
body = """
{% if version %}\
## [{{ version | trim_start_matches(pat="v") }}] - {{ timestamp | date(format="%Y-%m-%d") }}
{% else %}\
## [Unreleased]
{% endif %}\
{% for group, commits in commits | group_by(attribute="group") %}
### {{ group | upper_first }}
{% for commit in commits %}
- {% if commit.scope %}**{{ commit.scope }}:** {% endif %}\
{{ commit.message | upper_first }}\
{% if commit.breaking %} **(BREAKING)**{% endif %}
{% endfor %}
{% endfor %}
"""
trim = true

[git]
conventional_commits = true
filter_unconventional = true
commit_parsers = [
  { message = "^feat", group = "Features" },
  { message = "^fix", group = "Bug Fixes" },
  { message = "^perf", group = "Performance" },
  { message = "^refactor", group = "Refactoring" },
  { message = "^docs", group = "Documentation" },
  { message = "^chore\\(deps", skip = true },
  { message = "^chore|^ci|^test|^style", skip = true },
]
tag_pattern = "v[0-9]*"
```

```bash
git cliff --unreleased --tag v1.5.0 --prepend CHANGELOG.md   # add the upcoming release
git cliff --latest                                          # notes for the latest tag only
git cliff v1.4.2..v1.5.0                                    # a specific range
```

Template syntax and option names vary across versions, so consult current documentation **[Unverified: version-specific configuration keys]**.

#### semantic-release Configuration

**Example**: `.releaserc.json`

```json
{
  "branches": ["main", { "name": "next", "prerelease": "rc" }],
  "plugins": [
    "@semantic-release/commit-analyzer",
    "@semantic-release/release-notes-generator",
    ["@semantic-release/changelog", { "changelogFile": "CHANGELOG.md" }],
    ["@semantic-release/git", {
      "assets": ["CHANGELOG.md", "package.json"],
      "message": "chore(release): ${nextRelease.version} [skip ci]\n\n${nextRelease.notes}"
    }],
    "@semantic-release/github"
  ]
}
```

The `[skip ci]` marker prevents the release commit from triggering another pipeline run, and its handling depends on the CI platform.

#### release-please Configuration

**Example**: `release-please-config.json` and manifest for a multi-package repository

```json
{
  "release-type": "simple",
  "packages": {
    "ros_packages/perception": { "component": "perception" },
    "ros_packages/navigation": { "component": "navigation" },
    "firmware/gripper": { "component": "gripper-fw", "release-type": "simple" }
  },
  "changelog-sections": [
    { "type": "feat", "section": "Features" },
    { "type": "fix", "section": "Bug Fixes" },
    { "type": "perf", "section": "Performance" },
    { "type": "revert", "section": "Reverts" }
  ]
}
```

```json
{
  "ros_packages/perception": "1.9.2",
  "ros_packages/navigation": "1.7.0",
  "firmware/gripper": "1.4.2"
}
```

**Example**: GitHub Actions workflow

```yaml
name: release-please

on:
  push:
    branches: [main]

permissions:
  contents: write
  pull-requests: write

jobs:
  release-please:
    runs-on: ubuntu-latest
    steps:
      - uses: googleapis/release-please-action@v4
        with:
          config-file: release-please-config.json
          manifest-file: .release-please-manifest.json
```

Action versions are illustrative. Verify the current action name, inputs, and permissions.

#### A Minimal Custom Script

For small projects, a short script can validate the concept and clarify the mechanics.

```python
#!/usr/bin/env python3
"""Compute the next SemVer from Conventional Commits since the last tag."""
import re
import subprocess
import sys

HEADER = re.compile(r"^(?P<type>\w+)(\((?P<scope>[^)]+)\))?(?P<bang>!)?:\s.+")


def git(*args: str) -> str:
    return subprocess.check_output(["git", *args], text=True).strip()


def last_tag() -> str | None:
    try:
        return git("describe", "--tags", "--abbrev=0", "--match", "v[0-9]*")
    except subprocess.CalledProcessError:
        return None


def commits_since(tag: str | None) -> list[str]:
    rng = f"{tag}..HEAD" if tag else "HEAD"
    raw = git("log", rng, "--format=%B%x00")
    return [c.strip() for c in raw.split("\x00") if c.strip()]


def bump(current: tuple[int, int, int], messages: list[str]) -> tuple[int, int, int]:
    major, minor, patch = current
    level = None  # None < "patch" < "minor" < "major"
    order = {None: 0, "patch": 1, "minor": 2, "major": 3}
    for msg in messages:
        header = msg.splitlines()[0]
        m = HEADER.match(header)
        if not m:
            continue
        breaking = bool(m.group("bang")) or "BREAKING CHANGE:" in msg
        kind = m.group("type")
        candidate = (
            "major" if breaking
            else "minor" if kind == "feat"
            else "patch" if kind in {"fix", "perf"}
            else None
        )
        if order[candidate] > order[level]:
            level = candidate
    if level == "major":
        return (major + 1, 0, 0)
    if level == "minor":
        return (major, minor + 1, 0)
    if level == "patch":
        return (major, minor, patch + 1)
    return current


if __name__ == "__main__":
    tag = last_tag()
    cur = tuple(int(x) for x in (tag or "v0.0.0").lstrip("v").split("."))
    nxt = bump(cur, commits_since(tag))  # type: ignore[arg-type]
    if nxt == cur:
        print("No release-worthy changes.", file=sys.stderr)
        sys.exit(1)
    print("v{}.{}.{}".format(*nxt))
```

This sketch ignores pre-releases, revert semantics, and 0.x rules. For production use, prefer a maintained tool.

---

### Monorepo and Multi-Repository Considerations

#### Per-Package Versioning in a Monorepo

In a monorepo, one commit history feeds several independently versioned components. Tools need to map **changed paths to packages**.

| Strategy | Description | Tools |
| --- | --- | --- |
| **Single version for everything** | One tag, one changelog, all components move together | Basic `semantic-release`, `git-cliff` |
| **Per-package versions by path** | Commits touching a package's directory affect only that package | `release-please` manifest mode, Changesets, `semantic-release-monorepo` plugins |
| **Scopes as package selectors** | The commit scope names the package | Custom rules in `commitlint` and release tools |

Per-package versioning depends on **path-accurate commits**, so a commit that touches several packages should be split or should list each scope. Dependency relationships (package A depends on package B) require that a bump in B propagate to A, and tools differ in how they handle this **[Unverified: per-tool dependency propagation]**.

#### Coordinating Releases Across Repositories

In a multi-repository system, each repository has its own changelog. A **release manifest** in a meta-repository records the validated combination of component versions and links to each changelog.

```yaml
release: 2026.10
components:
  robot-interfaces: v2.5.0
  robot-perception: v1.10.0
  gripper-firmware: v1.4.2
changelogs:
  robot-interfaces: https://example.com/org/robot-interfaces/blob/v2.5.0/CHANGELOG.md
  robot-perception: https://example.com/org/robot-perception/blob/v1.10.0/CHANGELOG.md
```

---

### Robotics and Automation Considerations

#### Firmware Versioning

Firmware is often flashed to devices with limited storage and no network access, so the **version must be embedded in the binary** and reported at runtime.

```bash
# Inject the version and commit at build time (CMake example)
VERSION=$(git describe --tags --always --dirty)
cmake -DFW_VERSION="$VERSION" -DFW_COMMIT="$(git rev-parse --short HEAD)" ..
```

```c
/* firmware/version.h (generated) */
#define FW_VERSION "@FW_VERSION@"
#define FW_COMMIT  "@FW_COMMIT@"
```

`git describe --dirty` appends `-dirty` when the working tree has uncommitted changes, which helps detect non-reproducible builds. Log the version at boot and include it in telemetry, so field reports map to an exact changelog entry.

#### ROS Package Versions and Changelogs

ROS packages declare their version in `package.xml` and commonly keep a `CHANGELOG.rst`. The ROS tools `catkin_generate_changelog` and `catkin_prepare_release` (ROS 1 workflow) and `bloom` (release packaging) work with that layout. ROS 2 workflows use similar concepts with `ament` packages. Confirm the current recommended release process for your ROS distribution **[Unverified: distribution-specific release tooling]**.

```xml
<package format="3">
  <name>robot_perception</name>
  <version>1.10.0</version>
  <description>Perception nodes for the manipulator.</description>
</package>
```

Version files that must stay in sync (`package.xml`, `setup.py`, `pyproject.toml`, `CMakeLists.txt`, `version.h`) should be updated by the release tool, and never by hand.

#### Interface Compatibility Signals

| Change | Classification | Rationale |
| --- | --- | --- |
| Add an optional field to a message | `feat` (MINOR) | Existing consumers keep working |
| Rename or remove a message field | Breaking (MAJOR) | Consumers and recorded bags break |
| Change a parameter's default to a value that alters motion behavior | Treat as breaking or at least prominently flagged | Behavioral change on physical hardware |
| Tighten a safety limit | `fix` or `feat` with a `safety` scope and release-note callout | Affects system behavior even if the API is unchanged |
| Change QoS settings on a ROS 2 topic | Potentially breaking | Publisher and subscriber QoS mismatches can silently drop messages |
| Change a launch argument name | Breaking | Deployment scripts depend on it |

#### Safety-Relevant Changelog Entries

For safety-relevant changes, the changelog is part of the release evidence trail. Recommended practices:

- Tag safety-relevant commits with a `safety` scope or trailer, and generate a dedicated **Safety-relevant changes** section.
- Link each entry to its ticket, requirement, and verification evidence.
- Store the changelog and release notes with the release artifacts, since platforms may change or delete data.
- Sign release tags so the changelog can be tied to a verified point in history.

Verify the change-documentation obligations of the standards that apply to your product **[Unverified: specific obligations per standard and safety integrity level]**.

```bash
git tag -s v1.5.0 -m "Release 1.5.0"
git tag -v v1.5.0        # verify the signature
```

---

### Traceability and Auditing

```mermaid
flowchart LR
    R[Requirement / ticket] --> C[Commit with Refs trailer]
    C --> P[Pull request<br/>review + CI evidence]
    P --> M[Merge to main]
    M --> CL[Changelog entry<br/>generated from commit]
    CL --> T[Signed release tag]
    T --> A[Release artifacts<br/>firmware, packages, SBOM]
    A --> D[Deployment record<br/>per robot or fleet]
```

A robot in the field reports its firmware and software versions. With consistent conventions, one can trace from that version to a signed tag, the changelog entries in that release, the pull requests and reviews behind them, and the requirements they address.

**Example**: extract ticket references for a release

```bash
git log v1.4.2..v1.5.0 --format=%B | grep -Eo 'ROBO-[0-9]+' | sort -u
```

---

### Team Adoption

#### Rollout Plan

```mermaid
flowchart LR
    A[1. Agree on types,<br/>scopes, trailers] --> B[2. Document in CONTRIBUTING.md<br/>with examples]
    B --> C[3. Add local aids:<br/>commit template, cz commit, hooks]
    C --> D[4. Enforce in CI:<br/>commit or PR-title lint]
    D --> E[5. Generate changelog draft<br/>on every release]
    E --> F[6. Automate version bump<br/>and tagging]
    F --> G[7. Review and refine<br/>conventions quarterly]
```

Adopt in stages. Start with documentation and linting in warning mode, then tighten enforcement, then automate releases once the team's commit discipline is reliable.

#### Commit Message Template

```bash
git config --local commit.template .gitmessage
```

```text
# .gitmessage
# <type>(<scope>)[!]: <imperative summary, max 72 chars>
#
# Why is this change needed? (wrap at 72)
#
# Refs: ROBO-
# BREAKING CHANGE: <impact and migration>, if applicable
# Types: feat fix perf refactor docs test build ci chore revert
# Scopes: gripper navigation perception planner interfaces firmware safety
```

Lines beginning with `#` are stripped by Git when the commit message is saved.

#### Documentation for Contributors

**Example**: excerpt from `CONTRIBUTING.md`

```markdown
## Commit messages

We use Conventional Commits. Format: `type(scope): summary`.

- `feat` for new capabilities, `fix` for bug fixes.
- Append `!` and add a `BREAKING CHANGE:` footer for incompatible changes,
  including message, parameter, and launch-argument changes.
- Use the `safety` scope for changes to limits, interlocks, and watchdogs.
- Add `Refs: ROBO-123` for every change.
- We squash-merge: the PR title must be a valid Conventional Commit.
```

---

### Best Practices

- **Write for the reader of the changelog**, not only for the reviewer. Ask: "Would an operator understand this line?"
- **Lint the unit that reaches the mainline**: the PR title for squash merges, every commit for rebase or merge workflows.
- **Keep commits atomic** so one commit maps to one changelog entry.
- **Treat interfaces as contracts**: message definitions, parameters, launch files, and wire protocols drive the breaking-change classification.
- **Generate a draft and curate it** before publishing release notes for non-developers.
- **Automate version-file updates** so `package.xml`, `pyproject.toml`, and firmware headers never disagree.
- **Use annotated, signed tags** and protect them from deletion or force updates.
- **Include an `Unreleased` section** so contributors and reviewers can see pending changes.
- **Preserve changelogs with release artifacts** for long-term traceability.
- **Reassess the convention periodically**, and remove types or scopes nobody uses.

---

### Common Pitfalls

| Pitfall | Cause | Mitigation |
| --- | --- | --- |
| **Wrong version bump** | Breaking change labeled `fix` or `feat` without `!` | Reviewer checks commit types, add a breaking-change checklist to the PR template |
| **Noisy changelog** | Every commit type included, including chores and dependency bumps | Filter types in the tool configuration |
| **Unhelpful entries** | Messages like "update code" | Lint subjects, require bodies for `feat` and breaking changes |
| **Squash merge discards good commits** | Using the default squash message from the first commit | Configure the platform to use the PR title and description, and lint the title |
| **Local hooks bypassed** | `--no-verify` or hooks not installed | Enforce in CI as the authoritative check |
| **Release commit re-triggers CI** | Bot commit lands on the release branch | Use `[skip ci]` or path and actor filters, per platform |
| **Shallow clone breaks tooling** | Tag history missing in CI checkout | Use `fetch-depth: 0` and fetch tags |
| **Tags moved or deleted** | Mutable tag references | Protect tags, use signed annotated tags |
| **Version files drift** | Manual edits in multiple places | Let the release tool own all version fields |
| **Monorepo cross-package leaks** | Commits touching several packages without scopes | Split commits, require accurate scopes, configure path mapping |
| **Changelog conflicts** | Many PRs editing `CHANGELOG.md` | Generate at release time, or use fragment files |
| **Treating 0.x as stable** | Consumers assume SemVer guarantees | Document stability policy, move to 1.0.0 deliberately |
| **Behavioral changes hidden as fixes** | Motion or limit changes with no API change | Use a `safety` scope, call out in release notes |
| **Secrets or private data in messages** | Pasting logs or tokens into commit bodies | Secret scanning, review, and history rewrite with credential rotation if exposed |
| **Injecting untrusted text into shell** | Using PR titles directly in CI scripts | Pass through environment variables and quote properly |

---

### Worked Example: From Commits to a Release

**Scenario**

Between tags `v1.4.2` and the next release, the team merges four PRs (squash-merged, PR titles used as commit subjects).

```text
feat(gripper): add adaptive grasp force with hard cap

Refs: ROBO-301
Safety: force cap enforced in driver layer

fix(safety): reject non-finite force readings

Refs: ROBO-317

feat(interfaces)!: rename JointState.effort to JointState.torque

BREAKING CHANGE: `effort` removed; read `torque`. Migrate bags with
tools/migrate_bags.py.
Refs: ROBO-322

docs(gripper): document force limit configuration
```

**Step 1: Determine the bump**

The interface rename is breaking, so the next version is:

$$v' = (1{+}1,\ 0,\ 0) = 2.0.0$$

**Step 2: Generate the changelog draft**

```bash
git cliff --unreleased --tag v2.0.0 --prepend CHANGELOG.md
```

Resulting entry:

```markdown
## [2.0.0] - 2026-09-29

### Features
- **gripper:** Add adaptive grasp force with hard cap
- **interfaces:** Rename JointState.effort to JointState.torque **(BREAKING)**

### Bug Fixes
- **safety:** Reject non-finite force readings

### Documentation
- **gripper:** Document force limit configuration
```

**Step 3: Curate**

The release manager adds a compatibility table, upgrade actions, a safety-relevant section, and rollback notes to the release notes. The engineering changelog stays generated.

**Step 4: Tag and publish**

```bash
git add CHANGELOG.md
git commit -m "chore(release): 2.0.0"
git tag -s v2.0.0 -m "Release 2.0.0"
git push origin main v2.0.0
```

CI builds firmware and packages from the tag, embeds `v2.0.0` in the binaries, attaches artifacts and an SBOM to the release, and stores the changelog with them.

**Step 5: Verify**

```bash
git tag -v v2.0.0
git describe --tags       # prints v2.0.0 on the tagged commit
```

**Rationale**

Structured commits produced an unambiguous version decision and a consistent changelog draft. Human curation added the operator-facing context that commit messages cannot supply. Signed tags and stored artifacts preserve traceability. This is one reasonable process and not the only one **[Inference]**.

---

### Conclusion

Commit conventions turn the Git log into structured data, and changelog automation turns that data into version numbers, release notes, and traceable release records. Conventional Commits mapped onto Semantic Versioning give a simple, widely supported foundation: `feat` implies a MINOR bump, `fix` a PATCH bump, and any breaking change a MAJOR bump. Reliable automation depends on enforcing the convention at the point where commits reach the mainline (the PR title for squash merges, every commit otherwise), choosing tooling that matches the team's release model (fully automated, release-PR, or fragment-based), and keeping a human curation step for audiences beyond developers. In robotics and automation, the practice carries added weight: interface changes such as messages, parameters, and launch arguments must be classified as breaking correctly, safety-relevant changes need explicit visibility, firmware must embed and report its version, and signed tags with preserved changelogs support traceability from a robot in the field back to requirements and reviews.

**Related Topics**

- Semantic versioning and release management
- Pull request workflows and code review
- Branching strategies and release branches
- Continuous delivery and staged OTA rollout
- Monorepo per-package versioning strategies
- Software bill of materials (SBOM) and release artifacts
- Signed commits, signed tags, and supply chain security
- ROS package release tooling (bloom, catkin, ament)
- Safety documentation and verification evidence
- Git hooks and the pre-commit framework