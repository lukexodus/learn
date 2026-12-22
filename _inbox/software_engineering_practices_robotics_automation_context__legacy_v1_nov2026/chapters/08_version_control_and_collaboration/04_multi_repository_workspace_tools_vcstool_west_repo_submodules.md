## Multi Repository Workspace Tools (vcstool, west, repo, Submodules)


### Overview

A **multi-repository workspace tool** composes several independent Git repositories into a single, reproducible working environment. Instead of merging all code into one repository, the tool records *which repositories* belong to a workspace and *which revision* of each to use, then automates cloning, updating, and status reporting across all of them.

In robotics and automation, this pattern is pervasive. A typical system combines ROS 2 packages, vendor SDKs, real-time OS sources (for example Zephyr), firmware for several boards, simulation assets, and internal libraries. These components have separate owners, release cadences, and access rules, yet must be built and validated together as a coherent version set.

**Key Points**

- The core idea is a **manifest**: a version-controlled file that pins each repository to a branch, tag, or commit.
- Four widely used approaches are **Git submodules** (native to Git), **vcstool** (ROS ecosystem), **west** (Zephyr ecosystem), and **repo** (Android/AOSP ecosystem).
- Pinning to **commit SHAs or immutable tags** gives reproducible builds. Pinning to branches gives convenience but drifts over time.
- These tools solve **workspace assembly**. They do not replace dependency resolution, package registries, or build systems.
- Exact command options and file-format details vary across tool versions, so consult current documentation before adopting one **[Unverified: version-specific option behavior]**.

---

### Foundational Concepts

#### Refresher: Manifest

A **manifest** is a declarative file listing repositories, their remote URLs, and the revisions to check out. When the manifest is stored in version control, every commit of the manifest describes an exact, recoverable workspace state.

#### Refresher: Pinning and Reproducibility

**Pinning** fixes a dependency to a specific revision. A full commit SHA is immutable. A tag is normally stable but can be moved or deleted by a repository owner. A branch name is a moving target. The reproducibility of a workspace is only as strong as the weakest pin in its manifest.

#### Refresher: Meta-Repository

A **meta-repository** (or manifest repository) is a repository whose main purpose is to hold the manifest, plus shared documentation and CI configuration, and to define validated combinations of other repositories.

#### Terminology

| Term | Meaning |
| --- | --- |
| **Workspace** | A directory tree containing checkouts of several repositories |
| **Manifest** | File declaring repositories and revisions |
| **Pin** | Fixed reference (SHA, tag, or branch) for a repository |
| **Gitlink** | Special tree entry (mode `160000`) storing a submodule's commit SHA |
| **Superproject** | A repository that contains submodules |
| **Manifest repository** | Repository holding the manifest (used by west and repo) |
| **Project** | A single repository entry within a manifest |
| **Detached HEAD** | State in which HEAD points to a commit rather than a branch, common after checking out pins |

```mermaid
flowchart LR
    M[Manifest<br/>version controlled] --> T[Workspace tool]
    T --> R1[(repo A @ pinned rev)]
    T --> R2[(repo B @ pinned rev)]
    T --> R3[(repo C @ pinned rev)]
    R1 --> W[Assembled workspace]
    R2 --> W
    R3 --> W
    W --> B[Build and test]
```

---

### Tool Comparison at a Glance

| Dimension | Git submodules | vcstool | west | repo |
| --- | --- | --- | --- | --- |
| **Origin** | Git core | ROS community (successor to `rosinstall`/`wstool`) | Zephyr Project | Android Open Source Project (Google) |
| **Manifest** | `.gitmodules` plus gitlinks in tree | `.repos` YAML file | `west.yml` YAML in a manifest repo | `default.xml` XML in a manifest repo |
| **Where pins live** | Recorded in the superproject's commits | In the `.repos` file | In `west.yml` (revision field) | In the manifest XML (revision field) |
| **Multi-VCS support** | Git only | Git, Mercurial, SVN, Bazaar | Git | Git |
| **Central manifest repo required** | No (superproject is the manifest) | No (a file can live anywhere) | Yes (manifest repository) | Yes (manifest repository) |
| **Branch-following helpers** | Limited | `vcs pull`, `vcs status`, `vcs export` | `west update`, `west list`, `west forall` | `repo sync`, `repo start`, `repo upload` |
| **Code review integration** | None built in | None built in | None built in | Built-in Gerrit-oriented upload workflow |
| **Extensible with commands** | No | Limited | Yes (Python extension commands) | Limited |
| **Typical domain** | General purpose | ROS and ROS 2 workspaces | Zephyr and embedded projects | Very large multi-repo products (AOSP) |
| **Learning curve** | Moderate (Git pitfalls) | Low | Low to moderate | Moderate |

```mermaid
flowchart TD
    Q1{Native Git only,<br/>no extra tooling wanted?} -- Yes --> SM[Git submodules]
    Q1 -- No --> Q2{ROS or ROS 2<br/>ecosystem?}
    Q2 -- Yes --> VT[vcstool]
    Q2 -- No --> Q3{Zephyr or embedded<br/>with extension commands?}
    Q3 -- Yes --> WE[west]
    Q3 -- No --> Q4{Very large product with<br/>Gerrit-style review flow?}
    Q4 -- Yes --> RP[repo]
    Q4 -- No --> VT2[vcstool as a simple default]
```

---

### Git Submodules

#### Concept

A **submodule** embeds another repository at a fixed path inside a superproject. The superproject does not store the submodule's files. It stores a **gitlink** (tree entry with mode `160000`) that records the exact commit SHA, plus a `.gitmodules` file that maps the path to a URL.

```text
superproject/
├── .git/
├── .gitmodules              # path → URL mapping (versioned)
├── firmware/
└── third_party/
    └── motor-sdk/           # gitlink → commit abc1234 in the motor-sdk repo
```

**Example**: `.gitmodules`

```ini
[submodule "third_party/motor-sdk"]
    path = third_party/motor-sdk
    url = https://example.com/vendor/motor-sdk.git
    branch = main
```

The `branch` key is used only by `git submodule update --remote`. It does not pin the submodule. The pin is the gitlink SHA.

#### Core Workflow

**Example**

```bash
# Add a submodule and pin it to a tag
git submodule add https://example.com/vendor/motor-sdk.git third_party/motor-sdk
git -C third_party/motor-sdk checkout v3.2.1
git add third_party/motor-sdk .gitmodules
git commit -m "chore: pin motor SDK to v3.2.1"

# Clone a superproject with all submodules
git clone --recurse-submodules https://example.com/org/gripper-firmware.git

# Already cloned without submodules
git submodule update --init --recursive

# Update submodules to the commits recorded by the superproject
git submodule update --recursive

# Move a submodule to the newest commit on its tracked branch
git submodule update --remote third_party/motor-sdk
git add third_party/motor-sdk
git commit -m "chore: bump motor SDK"

# Run a command in every submodule
git submodule foreach 'git status --short'

# Show recorded vs. checked-out state
git submodule status
```

**Output** (representative)

```text
 4f1c2ab3d9... third_party/motor-sdk (v3.2.1)
+9a7be10c55... third_party/nav-lib (heads/main)
```

A leading `+` means the checked-out commit differs from the one recorded in the superproject. A leading `-` means the submodule is not initialized.

#### Useful Configuration

```bash
# Make pull, checkout, and other commands recurse into submodules
git config submodule.recurse true

# Show submodule changes in git diff and git status
git config diff.submodule log
git config status.submoduleSummary true

# Push safety: refuse to push a superproject if submodule commits are unpublished
git config push.recurseSubmodules check
```

#### Strengths

- Native to Git, so no extra tool needs installing.
- The pin lives in the superproject history, so **checking out an old superproject commit and running `git submodule update`** restores an exact historical workspace.
- Works with any Git hosting provider and integrates with CI checkout actions.
- Suitable for pinning a small number of stable dependencies such as vendor SDKs.

#### Weaknesses

| Weakness | Explanation |
| --- | --- |
| **Forgotten initialization** | A plain `git clone` leaves submodule directories empty |
| **Detached HEAD** | Submodules are checked out at a commit, so committing inside them without creating a branch risks losing work |
| **Two-step updates** | A change requires a commit in the submodule, a push of that commit, then a commit in the superproject |
| **Unpublished pointer** | Pushing the superproject before the submodule commit leaves everyone else with an unresolvable reference |
| **Poor ergonomics at scale** | Managing dozens of submodules across many workspaces becomes tedious |
| **Merge conflicts on pointers** | Two branches bumping the same submodule to different commits conflict on the gitlink |
| **Relative URL confusion** | Forks and mirrors require careful URL configuration |

#### Common Pitfalls and Recovery

```bash
# Submodule shows as modified, but you never touched it
git submodule update --init --recursive     # re-sync to the recorded commit

# Recover work committed on a detached HEAD inside a submodule
cd third_party/motor-sdk
git switch -c rescue-branch                 # keep the commits reachable

# Remove a submodule completely
git submodule deinit -f third_party/motor-sdk
git rm -f third_party/motor-sdk
rm -rf .git/modules/third_party/motor-sdk
git commit -m "chore: remove motor SDK submodule"
```

---

### vcstool

#### Concept

**vcstool** is a command-line tool that operates on many version control repositories at once. It reads a **`.repos` YAML file**, clones the listed repositories into a target directory, and provides batch commands for status, pull, diff, log, and export. It supports Git, Mercurial, Subversion, and Bazaar, and is the standard tool for assembling ROS 2 workspaces.

Repositories are managed as independent checkouts. The `.repos` file is not embedded in any of them, so it can live in a meta-repository, a documentation page, or a release artifact.

#### Installation

```bash
# Common installation routes (verify against current documentation)
pip install vcstool
# or, on Debian/Ubuntu with the ROS apt repository configured:
sudo apt install python3-vcstool
```

#### The `.repos` File Format

**Example**: `robot-system.repos`

```yaml
repositories:
  robot_interfaces:
    type: git
    url: https://example.com/org/robot_interfaces.git
    version: v2.4.0
  robot_perception:
    type: git
    url: https://example.com/org/robot_perception.git
    version: 7c9d2f41a8b0e3d5f6a1b2c3d4e5f60718293a4b
  robot_navigation:
    type: git
    url: https://example.com/org/robot_navigation.git
    version: main
  vendor_driver:
    type: git
    url: https://example.com/vendor/driver.git
    version: release/1.x
```

| Field | Meaning |
| --- | --- |
| Key (for example `robot_interfaces`) | Relative path (directory) where the repository is placed |
| `type` | VCS type: `git`, `hg`, `svn`, `bzr` |
| `url` | Remote URL |
| `version` | Branch, tag, or commit SHA to check out |

Pinning `version` to a tag or SHA gives reproducible results. Using a branch such as `main` tracks the latest commit each time `vcs import` or `vcs pull` runs.

#### Core Commands

**Example**

```bash
# Create a workspace and import repositories from a .repos file
mkdir -p ws/src
cd ws
vcs import src < robot-system.repos

# Import from a remote .repos file
vcs import src --input https://example.com/org/robot-meta/raw/main/robot-system.repos

# Status of every repository (branch, dirty state)
vcs status src

# Pull the latest changes for all repositories
vcs pull src

# Show diffs and logs across all repositories
vcs diff src
vcs log src --limit 3

# Run an arbitrary command in every repository
vcs custom src --git --args fetch --tags

# Export the current state to a .repos file
vcs export src > current.repos            # branch names
vcs export --exact src > pinned.repos     # exact commit SHAs

# Validate: check that all repositories are clean before switching
vcs status src --nested
```

**Output** (representative of `vcs status`)

```text
=== src/robot_interfaces (git) ===
## HEAD (no branch)
=== src/robot_perception (git) ===
## HEAD (no branch)
=== src/robot_navigation (git) ===
## main...origin/main
 M nav2_params.yaml
```

Because tags and SHAs yield a detached HEAD, `## HEAD (no branch)` is expected for pinned repositories.

#### The Export-Pin Workflow

`vcs export --exact` converts a working workspace into a fully reproducible manifest. This is a common technique for recording a **validated release**.

```mermaid
flowchart LR
    A[Develop with branch-tracking<br/>robot-dev.repos] --> B[Integration and HIL tests pass]
    B --> C[vcs export --exact]
    C --> D[Commit pinned.repos<br/>to robot-meta, tag release]
    D --> E[Fleet build and CI<br/>vcs import from pinned file]
```

#### ROS 2 Workspace Integration

**Example**: build script for a workspace

```bash
#!/usr/bin/env bash
set -euo pipefail

WS=${1:-$HOME/robot_ws}
REPOS_FILE=${2:-robot-system.repos}

mkdir -p "$WS/src"
cd "$WS"

vcs import src < "$REPOS_FILE"

# Install system dependencies declared in package.xml files
rosdep update
rosdep install --from-paths src --ignore-src -r -y

# Build and test
colcon build --symlink-install
colcon test
colcon test-result --verbose
```

`rosdep` resolves **system-level** dependencies declared in `package.xml`, while `vcs` fetches the **source** repositories. The two tools address different layers.

#### Strengths

- Low learning curve and minimal manifest syntax.
- Manifests are decoupled from the repositories, so any file, URL, or artifact can serve as a workspace definition.
- Batch commands (`status`, `pull`, `diff`, `custom`) speed up daily work.
- Broad adoption in ROS 2 documentation and tutorials.

#### Weaknesses

| Weakness | Explanation |
| --- | --- |
| **No transitive manifest imports** | A `.repos` file does not automatically include another manifest's contents unless you merge them yourself |
| **Weak conflict handling** | Overlapping repositories from multiple `.repos` files can clash when imported into the same directory |
| **No built-in extension commands** | Custom workflows require shell scripts |
| **Unpinned by default** | Branch-based versions drift, so pin SHAs or tags for releases |
| **Limited review integration** | No built-in push or review flow |

---

### west

#### Concept

**west** is the meta-tool of the Zephyr Project. It manages a workspace built from a **manifest repository** and the projects that the manifest lists. It also acts as a command framework, so it is used for building, flashing, and debugging as well as repository management. Projects outside Zephyr (custom embedded and robotics firmware) can adopt west as their own workspace manager.

A west workspace contains a hidden `.west/` directory that records which repository is the manifest repository.

```text
my-workspace/
├── .west/
│   └── config                  # records manifest path and file
├── my-app/                     # manifest repository (contains west.yml)
│   ├── west.yml
│   └── src/
├── zephyr/                     # project from the manifest
├── modules/
│   └── hal/
│       └── stm32/              # project from the manifest
└── bootloader/
    └── mcuboot/                # project from the manifest
```

#### Installation

```bash
pip install west     # verify against current Zephyr documentation
```

#### The `west.yml` Manifest

**Example**

```yaml
manifest:
  defaults:
    remote: upstream-zephyr

  remotes:
    - name: upstream-zephyr
      url-base: https://github.com/zephyrproject-rtos
    - name: org
      url-base: https://example.com/org

  projects:
    - name: zephyr
      remote: upstream-zephyr
      revision: v3.7.0
      import: true              # import this project's own west.yml (transitive)
    - name: motor-control-lib
      remote: org
      revision: 5e8a1c9d0f2b3a4c6d7e8f9a0b1c2d3e4f5a6b7c
      path: modules/lib/motor-control
    - name: sensor-fusion
      remote: org
      revision: v1.3.0
      groups:
        - perception

  self:
    path: my-app
```

| Key | Meaning |
| --- | --- |
| `remotes` | Named URL bases, so project URLs stay short and mirrors are easy to swap |
| `defaults` | Values applied when a project omits them |
| `projects[].name` | Repository name, appended to the remote's `url-base` |
| `projects[].revision` | Branch, tag, or SHA to check out |
| `projects[].path` | Checkout location relative to the workspace root |
| `projects[].import` | Import a project's own manifest, enabling **transitive** dependency composition |
| `projects[].groups` | Named subsets used to filter which projects are fetched |
| `self` | Settings for the manifest repository itself |

The `import` feature is a major differentiator from vcstool, because an application manifest can extend an upstream manifest and override individual project revisions.

#### Core Commands

**Example**

```bash
# Option A: start from an existing manifest repository
west init -m https://example.com/org/my-app --mr main my-workspace
cd my-workspace
west update

# Option B: start from a local manifest repository
west init -l my-app
west update

# Inspect projects and their revisions
west list
west status

# Run a command in every project
west forall -c 'git log -1 --oneline'

# Update only specific projects or groups
west update zephyr motor-control-lib
west config manifest.group-filter -- +perception
west update

# Compare workspace to manifest
west diff

# Build and flash using west's extension commands
west build -b nucleo_f429zi my-app
west flash
```

**Output** (representative of `west list`)

```text
manifest      my-app                 HEAD                   N/A
zephyr        zephyr                 v3.7.0                 https://github.com/zephyrproject-rtos/zephyr
motor-control-lib modules/lib/motor-control 5e8a1c9d0f...    https://example.com/org/motor-control-lib
```

#### Overriding Upstream Revisions

```yaml
manifest:
  projects:
    - name: zephyr
      remote: upstream-zephyr
      revision: v3.7.0
      import:
        name-allowlist:
          - cmsis
          - hal_stm32
    # Override a project that the imported manifest also defines
    - name: hal_stm32
      remote: upstream-zephyr
      revision: my-patched-branch
```

Project definitions in the importing manifest take precedence over those in imported manifests. This lets an application pin a patched HAL while inheriting everything else from upstream. Consult the west manifest documentation for the exact import and precedence rules in your version **[Unverified: version-specific import filtering behavior]**.

#### Extension Commands

West discovers Python-based commands declared in a project's manifest, which lets teams ship workspace-aware tooling (flash scripts, calibration helpers, test runners) alongside the code.

**Example**: `scripts/west-commands.yml` in the manifest repository

```yaml
west-commands:
  - file: scripts/robot_cmds.py
    commands:
      - name: hil-test
        class: HilTest
        help: run the hardware-in-the-loop smoke suite
```

**Example**: `scripts/robot_cmds.py`

```python
from west.commands import WestCommand


class HilTest(WestCommand):
    def __init__(self):
        super().__init__(
            "hil-test",
            "run the hardware-in-the-loop smoke suite",
            "Runs the HIL smoke suite against the connected rig.",
        )

    def do_add_parser(self, parser_adder):
        parser = parser_adder.add_parser(self.name, help=self.help,
                                         description=self.description)
        parser.add_argument("--rig", default="rig-01")
        return parser

    def do_run(self, args, unknown):
        self.inf(f"Running HIL smoke suite on {args.rig}")
        # invoke test runner here
```

The manifest then references it:

```yaml
manifest:
  self:
    west-commands: scripts/west-commands.yml
```

#### Strengths

- **Transitive manifests** through `import` let applications extend upstream manifests and override individual projects.
- Groups and allowlists allow partial workspaces for CI jobs or specific developers.
- The **manifest repository is versioned**, so a manifest commit describes an exact workspace.
- Extension commands unify repository management with build, flash, and test workflows.
- The `remotes` abstraction simplifies moving to mirrors.

#### Weaknesses

| Weakness | Explanation |
| --- | --- |
| **Requires a manifest repository** | Less convenient for ad hoc, throwaway workspaces |
| **Ecosystem bias** | Documentation and examples center on Zephyr, so adapting it to ROS workspaces takes extra setup |
| **Learning surface** | Imports, groups, and precedence rules add concepts |
| **Python dependency** | Requires a Python environment |

---

### repo

#### Concept

**repo** is a tool built by Google for the Android Open Source Project. It coordinates hundreds of Git repositories through an **XML manifest** stored in a manifest repository. Beyond cloning and syncing, `repo` provides a topic-branch workflow that spans repositories and, when paired with Gerrit, a built-in command to upload changes for review.

`repo` is typically fetched as a single launcher script that bootstraps the full tool.

#### Installation

```bash
# Launcher script (verify the source against current documentation)
mkdir -p ~/.bin
curl https://storage.googleapis.com/git-repo-downloads/repo > ~/.bin/repo
chmod a+rx ~/.bin/repo
export PATH="$HOME/.bin:$PATH"
```

#### The Manifest

**Example**: `default.xml` in the manifest repository

```xml
<?xml version="1.0" encoding="UTF-8"?>
<manifest>
  <remote name="org"
          fetch="https://example.com/org/"
          review="https://gerrit.example.com/" />

  <default remote="org" revision="main" sync-j="4" />

  <project name="robot-interfaces" path="interfaces" revision="refs/tags/v2.4.0" />
  <project name="robot-perception" path="ros/perception" groups="software,perception" />
  <project name="gripper-firmware" path="firmware/gripper" groups="firmware" />
  <project name="motor-sdk" path="third_party/motor-sdk"
           revision="3c1d7e9a5b2f4c6d8e0a1b3c5d7e9f102a4b6c8d" />

  <!-- File operations after checkout -->
  <project name="robot-build" path="build" groups="software,firmware">
    <linkfile src="Makefile" dest="Makefile" />
    <copyfile src="tools/setup.sh" dest="setup.sh" />
  </project>
</manifest>
```

| Element | Meaning |
| --- | --- |
| `remote` | Named remote with a fetch URL base and optional review server |
| `default` | Default remote, revision, and parallel jobs applied to projects |
| `project` | A repository to check out (`name` is appended to the remote URL) |
| `groups` | Labels for selecting subsets of projects |
| `linkfile` / `copyfile` | Create links or copies of files at the workspace root after sync |
| `include` | Compose manifests from other manifest files |

#### Core Commands

**Example**

```bash
# Initialize a workspace from a manifest repository
mkdir robot-workspace && cd robot-workspace
repo init -u https://example.com/org/robot-manifest.git -b main -m default.xml

# Select only certain groups
repo init -u https://example.com/org/robot-manifest.git -g software

# Fetch and check out all projects
repo sync -j4

# Overview of all projects
repo status
repo info

# Start a topic branch in selected repositories
repo start feature/new-gripper-limit interfaces ros/perception

# Run a command in every project
repo forall -c 'git log -1 --oneline'

# Upload topic branch changes for review (Gerrit workflow)
repo upload

# Save the exact state as a manifest snapshot
repo manifest -r -o snapshot.xml
```

`repo manifest -r` writes a manifest in which every project revision is resolved to an exact commit SHA. Store this as a release snapshot.

#### Cross-Repository Topic Branches

```mermaid
sequenceDiagram
    participant D as Developer
    participant R as repo
    participant I as interfaces
    participant P as ros/perception
    participant G as Gerrit
    D->>R: repo start feature/new-field interfaces ros/perception
    R->>I: create branch feature/new-field
    R->>P: create branch feature/new-field
    D->>I: commit interface change
    D->>P: commit consumer update
    D->>R: repo upload
    R->>G: upload changes as reviews (one per project)
    G-->>D: review, CI, approval
```

The topic-branch command is the closest thing to a coordinated cross-repository change among these tools. Each project still receives its own review and merge, so the change is coordinated but **not atomic**.

#### Strengths

- Proven at very large scale (hundreds of repositories).
- Topic branches span repositories, and `repo status` gives a workspace-wide view.
- Built-in review upload workflow when using Gerrit.
- Manifest includes and groups compose large workspaces.
- `linkfile` and `copyfile` set up workspace-level build files.

#### Weaknesses

| Weakness | Explanation |
| --- | --- |
| **Gerrit orientation** | The upload workflow assumes Gerrit, so GitHub or GitLab pull-request flows need other tooling |
| **XML manifests** | More verbose than YAML |
| **Heavier tool** | The launcher bootstraps a full tool from a Git repository, adding setup and update considerations |
| **Not designed for small setups** | Overhead outweighs benefits for a handful of repositories |
| **Detached HEAD by default** | Developers must start topic branches before committing |

---

### Detailed Comparison

#### Pin Storage and Reproducibility

| Tool | Where the exact workspace state is recorded | How to capture a validated release |
| --- | --- | --- |
| Submodules | Gitlinks in superproject commits | Tag the superproject commit |
| vcstool | `.repos` file (branches or SHAs) | `vcs export --exact` then commit the file |
| west | `west.yml` in the manifest repository | Pin SHAs or tags, tag the manifest repository |
| repo | Manifest XML in the manifest repository | `repo manifest -r` snapshot, tag the manifest repository |

#### Composition and Reuse

| Capability | Submodules | vcstool | west | repo |
| --- | --- | --- | --- | --- |
| Nested or transitive manifests | Recursive submodules (each with its own pins) | Manual merging of files | `import` (with overrides) | `include` |
| Subset selection | Choose which submodules to init | Separate `.repos` files or manual filtering | `groups`, `name-allowlist` | `groups` |
| Mirror or fork substitution | Edit `.gitmodules` URL or use config rewrites | Edit URLs in the file | Change `remotes` `url-base` | Change `remote` `fetch` |
| Post-checkout file setup | None | None | Via extension commands | `linkfile`, `copyfile` |

#### Daily Developer Experience

| Task | Submodules | vcstool | west | repo |
| --- | --- | --- | --- | --- |
| Fresh workspace setup | `git clone --recurse-submodules` | `vcs import` | `west init` and `west update` | `repo init` and `repo sync` |
| Update everything | `git submodule update --remote` | `vcs pull` | `west update` | `repo sync` |
| Status across all | `git submodule foreach` | `vcs status` | `west status` | `repo status` |
| Run a command everywhere | `git submodule foreach` | `vcs custom` | `west forall` | `repo forall` |
| Cross-repo topic branch | Manual | Manual (script) | Manual (extension) | `repo start` |

---

### Robotics and Automation Patterns

#### Pattern 1: ROS 2 Workspace with a Meta-Repository

```text
robot-meta/                       # manifest repository
├── README.md
├── repos/
│   ├── dev.repos                 # branch-tracking, for daily development
│   ├── candidate.repos           # SHAs, produced by nightly integration
│   └── releases/
│       ├── 2026.09.repos         # exact pins for a validated release
│       └── 2026.10.repos
└── .github/workflows/
    └── integration.yml
```

Development uses `dev.repos`. A nightly job builds and tests the combination, then writes `candidate.repos` with `vcs export --exact`. When HIL validation passes, the candidate is copied to `releases/` and tagged.

**Example**: nightly integration workflow

```yaml
name: nightly-integration

on:
  schedule:
    - cron: "0 2 * * *"
  workflow_dispatch:

jobs:
  integrate:
    runs-on: ubuntu-latest
    container: ros:humble       # illustrative image; choose the distro you target
    steps:
      - uses: actions/checkout@v4
      - name: Install tooling
        run: |
          apt-get update && apt-get install -y python3-vcstool python3-colcon-common-extensions
      - name: Import workspace
        run: |
          mkdir -p ws/src
          vcs import ws/src < repos/dev.repos
      - name: Build and test
        run: |
          cd ws
          . /opt/ros/humble/setup.sh
          colcon build
          colcon test
          colcon test-result --verbose
      - name: Export exact pins
        if: success()
        run: |
          vcs export --exact ws/src > repos/candidate.repos
      - uses: actions/upload-artifact@v4
        if: success()
        with:
          name: candidate-repos
          path: repos/candidate.repos
```

Action versions and container images are illustrative, so verify them against current documentation.

#### Pattern 2: Zephyr-Style Firmware Workspace

An application repository acts as the west manifest repository. It imports Zephyr's manifest at a pinned version and overrides only the modules it needs to patch. Team members run `west init -l` and `west update` to build an identical tree, and CI does the same from a clean container.

#### Pattern 3: Superproject with Few Stable Dependencies

For a firmware repository that vendors two or three third-party SDKs, submodules are often sufficient. The pins live in the same repository as the firmware, and one commit both changes firmware code and bumps an SDK.

#### Pattern 4: Large Product with Gerrit Review

A company with many repositories and an existing Gerrit review process uses `repo` with a manifest repository. Release engineering produces `repo manifest -r` snapshots as immutable descriptions of shipped builds.

#### Release Manifest as Compliance Evidence

A manifest with exact SHAs describes precisely which source went into a release. Combined with a signed tag on the manifest repository and stored build logs, it supports traceability expected by many safety and quality frameworks. Verify the traceability obligations of the standards applicable to your product **[Unverified: specific obligations per standard and safety integrity level]**.

```mermaid
flowchart LR
    A[Signed tag on manifest repository] --> B[Manifest with exact SHAs]
    B --> C[Workspace tool reconstructs source tree]
    C --> D[Reproducible build]
    D --> E[Artifacts + SBOM + test evidence]
    E --> F[Release record and traceability report]
```

---

### Best Practices

#### Manifest Hygiene

- **Store the manifest in version control**, and review changes to it like code.
- **Pin release manifests to SHAs or immutable tags.** Use branch-tracking manifests only for development.
- Keep a **separate development manifest and release manifests** so that day-to-day drift does not affect validated builds.
- Use **remote aliases** or URL bases, so switching to an internal mirror is a one-line change.
- Give repositories **clear, stable paths** to avoid breaking build scripts.

#### Workflow

- Automate workspace bootstrap in a single script (`bootstrap.sh`) that CI and developers both use.
- Document how to make a **cross-repository change**: which repository to merge first, how to bump pins, and who approves.
- Prefer **backward-compatible, staged changes** across repositories (expand, migrate, contract), since these tools do not provide atomic commits across repositories.
- Run a **scheduled integration pipeline** against the latest versions to detect incompatibilities early.
- Avoid committing directly inside pinned (detached HEAD) checkouts without first creating a branch.

#### Security and Supply Chain

- Prefer **HTTPS with tokens or SSH with deploy keys** scoped to read-only access for CI.
- Mirror third-party repositories internally to protect against upstream deletion, force-pushes, or tampering.
- Verify signed tags where upstream provides them.
- Review manifest changes carefully. A modified URL or revision is a supply-chain change.
- Generate an **SBOM** from the assembled workspace for each release.

#### CI Performance

| Technique | Benefit |
| --- | --- |
| Shallow clones (`--depth 1`) where history is not needed | Faster checkout (pins to SHAs may require fetching that commit specifically) |
| Cached workspace directories or repository mirrors | Reduced network use |
| Parallel fetch (`repo sync -j`, `west update -o=--depth=1`, `git submodule update --jobs`) | Faster sync **[Unverified: exact option syntax per tool version]** |
| Partial workspaces via groups | Run only what a job needs |

---

### Common Pitfalls

| Pitfall | Tool(s) | Cause | Mitigation |
| --- | --- | --- | --- |
| Empty submodule directories | Submodules | Clone without `--recurse-submodules` | Use `git submodule update --init --recursive`, document it, or set CI checkout options |
| Unresolvable submodule pointer | Submodules | Superproject pushed before submodule commit | `push.recurseSubmodules=check` or `on-demand` |
| Lost work in detached HEAD | All | Committing on a pinned checkout without a branch | Create a branch first, or use `repo start` |
| Silent drift | vcstool, west, repo | Manifest uses branch names | Pin SHAs or tags for releases, export exact pins |
| Overlapping repositories | vcstool | Two `.repos` files import the same path | Consolidate into one manifest or use distinct paths |
| Stale workspace | All | Manifest updated but `update` or `sync` not run | Add a check to build scripts, and run `status` before builds |
| Tag moved upstream | All | Tags are mutable | Pin to SHAs for critical dependencies |
| Force-pushed upstream branch | All | Upstream history rewritten | Mirror internally and pin SHAs |
| Manifest and code out of sync | west, repo | Application code changed without updating the manifest pin | Require manifest bump in the same change set or in a linked review |
| Non-atomic cross-repo change | All | Each repository merges independently | Staged compatible changes, integration CI, release manifests |
| Path breakage after refactor | All | Project paths moved without updating build scripts | Treat paths as part of the manifest interface |
| Credentials embedded in URLs | All | Tokens copied into manifest files | Use credential helpers, SSH keys, or CI secrets |

---

### Choosing a Tool

| Situation | Suggested fit |
| --- | --- |
| ROS 2 project with several repositories, want minimal setup | **vcstool** |
| Firmware built on Zephyr or a similar embedded framework | **west** |
| Hundreds of repositories, Gerrit-based review | **repo** |
| Application with a few pinned, stable dependencies | **Git submodules** |
| Need transitive manifests and overrides of upstream projects | **west** |
| Need to bundle workspace-level files (Makefile, scripts) at the root | **repo** (`linkfile`, `copyfile`) |
| Need to mix Git with Mercurial or SVN sources | **vcstool** |
| Want no extra tools on developer machines | **Git submodules** |

These suggestions are heuristics. Team familiarity, ecosystem conventions, and CI integration often outweigh minor feature differences **[Inference]**.

#### Combining Approaches

Real projects combine these tools. A ROS 2 workspace might use vcstool for software repositories, while a firmware component inside it uses west or submodules internally. Keep each tool's manifest in the repository that owns that layer, and let the release manifest in the meta-repository reference the resulting versions.

---

### Migration Guidance

#### Submodules to vcstool

```bash
# Generate a .repos file from existing submodules (illustrative script)
git submodule foreach --quiet '
  echo "  $sm_path:"
  echo "    type: git"
  echo "    url: $(git config --get remote.origin.url)"
  echo "    version: $(git rev-parse HEAD)"
' | sed '1i repositories:' > from-submodules.repos
```

After validating that `vcs import` reproduces the same tree, remove the submodules with `git submodule deinit` and `git rm`. Inspect the generated file manually, since this script is a starting point and not a complete converter.

#### vcstool to west

1. Create a manifest repository containing a `west.yml`.
2. Translate each `.repos` entry into a `projects` item, mapping `version` to `revision` and the key to `path`.
3. Introduce `remotes` for shared URL bases.
4. Run `west init -l` and `west update` in a clean directory, and compare the result with the vcstool workspace.

#### To a Monorepo

When cross-repository changes dominate the workflow, consider consolidating repositories, since atomic commits remove the coordination burden that these tools only mitigate. The trade-offs of that choice are covered under repository layout strategy.

---

### Conclusion

Multi-repository workspace tools give teams the autonomy and isolation of separate repositories while still allowing reproducible, assembled builds. Git submodules embed pins directly in a superproject and require no extra tooling, but their ergonomics degrade as dependencies multiply. vcstool offers a lightweight, decoupled `.repos` manifest that has become the default for ROS 2 workspaces. West adds transitive manifests, groups, and extension commands, suiting embedded and Zephyr-style firmware. `repo` scales to very large sets of repositories and integrates topic branches and Gerrit review. In robotics and automation, the most durable practice is a **version-controlled meta-repository holding a development manifest and immutable release manifests**, paired with scheduled integration testing, so that every shipped robot build can be traced to an exact combination of source revisions.

**Related Topics**

- Monorepo versus polyrepo trade-offs
- Semantic versioning and release manifests
- Package registries and artifact management (Conan, PyPI, container registries)
- ROS 2 workspaces, `colcon`, and `rosdep`
- Zephyr build system and module management
- Gerrit and pull-request review workflows
- Dependency update automation (Dependabot, Renovate)
- Software bill of materials (SBOM) and supply chain security
- Reproducible builds and hermetic build environments
- Hardware-in-the-loop integration pipelines