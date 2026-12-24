## Monorepo Versus Polyrepo


### Overview

A **repository layout strategy** determines how source code for multiple components, services, libraries, and tools is organized across version control repositories. The two primary approaches are:

- **Monorepo**: many projects live in a single repository under one shared history.
- **Polyrepo** (also called multi-repo): each project, or a small group of related projects, lives in its own repository with independent history.

In robotics and automation, the decision is influenced by a mix of components that rarely appear together in pure web software: ROS/ROS 2 packages, real-time firmware, message and interface definitions, simulation assets, calibration data, machine learning models, CAD exports, infrastructure-as-code, and fleet management services. These components evolve at different speeds, are built with different toolchains (CMake/colcon, Bazel, Cargo, Python packaging, PlatformIO), and are validated on different hardware.

**Key Points**

- Neither approach is universally superior. Each shifts complexity to a different place: monorepos move it into **tooling and scale**, polyrepos move it into **dependency coordination**.
- A monorepo is **not** the same as a monolith. A monorepo may contain many independently deployable services, and a polyrepo may hold a tightly coupled monolith.
- The main trade-off is between **atomic cross-project change** (monorepo) and **independent autonomy and isolation** (polyrepo).
- Hybrid layouts, such as a few domain-oriented repositories, are common and often the most pragmatic choice.

---

### Foundational Concepts

#### Refresher: Repository, Dependency Graph, and Build Graph

A **repository** is a version-controlled store of files with a shared commit history. A **dependency graph** describes which components rely on which others. A **build graph** is the directed acyclic graph (DAG) of build and test targets derived from those dependencies, used by build systems to decide what must be rebuilt.

#### Refresher: Atomic Commit

An **atomic commit** applies a set of changes to the repository as a single indivisible unit, so the repository moves from one consistent state to another. In a monorepo, a change spanning an interface definition and all its consumers can be one atomic commit. In a polyrepo, the same change necessarily spans multiple repositories and cannot be atomic.

#### Terminology

| Term | Meaning |
| --- | --- |
| **Monorepo** | A single repository containing multiple projects, often with shared tooling |
| **Polyrepo** | Many repositories, typically one per project or service |
| **Monolith** | A single deployable application (an architectural term, not a repository term) |
| **Trunk** | The primary shared branch |
| **Affected targets** | The set of build or test targets impacted by a given change |
| **Diamond dependency** | Two components depend on different versions of the same third component |
| **Vendoring** | Copying a dependency's source into your own repository |
| **Sparse checkout** | Checking out only a subset of a repository's files |
| **Partial clone** | Cloning without downloading all objects up front |
| **Code owners** | Designated reviewers responsible for specific paths |

---

### Layout Diagrams

**Monorepo layout**

```text
robot-platform/                 # single repository
├── .github/
│   └── CODEOWNERS
├── tools/                      # build scripts, linters, generators
├── third_party/                # vendored or pinned external code
├── interfaces/                 # shared message/IDL definitions
│   ├── msgs/
│   └── srvs/
├── libs/
│   ├── kinematics/
│   ├── motion_planning/
│   └── common_utils/
├── firmware/
│   ├── gripper_mcu/
│   └── base_controller/
├── ros_packages/
│   ├── perception/
│   ├── navigation/
│   └── manipulation/
├── services/
│   ├── fleet_manager/
│   └── telemetry_ingest/
├── simulation/
│   └── worlds/
└── docs/
```

**Polyrepo layout**

```text
org/robot-interfaces            # shared message definitions
org/robot-kinematics-lib        # library
org/robot-perception            # ROS package repo
org/robot-navigation            # ROS package repo
org/robot-manipulation          # ROS package repo
org/gripper-firmware            # firmware repo
org/base-controller-firmware    # firmware repo
org/fleet-manager               # service repo
org/telemetry-ingest            # service repo
org/robot-simulation            # simulation assets repo
org/robot-meta                  # optional manifest / integration repo
```

```mermaid
flowchart LR
    subgraph MONO[Monorepo: one history]
        direction TB
        MI[interfaces] --> ML[libs]
        ML --> MP[perception]
        ML --> MN[navigation]
        MI --> MF[firmware]
        MP --> MS[services]
        MN --> MS
    end
    subgraph POLY[Polyrepo: many histories]
        direction TB
        PI[(interfaces repo)] -. versioned artifact .-> PL[(libs repo)]
        PL -. versioned artifact .-> PP[(perception repo)]
        PL -. versioned artifact .-> PN[(navigation repo)]
        PI -. versioned artifact .-> PF[(firmware repo)]
        PP -. versioned artifact .-> PS[(services repo)]
        PN -. versioned artifact .-> PS
    end
```

---

### Monorepo in Depth

#### Core Characteristics

1. **Single source of truth**: one repository and one commit history for all included projects.
2. **Shared tooling**: one linter configuration, one CI framework, one code style, and shared build scripts.
3. **Unified versioning of source**: dependencies within the repository are consumed at the **same commit** (often called "live at head"), so there is no need to publish internal packages just to consume them.
4. **Atomic cross-project changes**: a single commit can change an API and update every caller.
5. **Visibility**: any engineer can discover, read, and reuse code across teams (subject to access controls).

#### Advantages

| Advantage | Explanation |
| --- | --- |
| **Atomic refactoring** | Renaming a message field or changing a function signature updates all consumers in one commit and one review |
| **Simplified dependency management** | Internal dependencies are always at head, which eliminates most internal version-matrix problems and diamond dependencies |
| **Code reuse and discoverability** | Shared libraries are easy to find and improve |
| **Consistent tooling and standards** | One place to enforce linting, formatting, security scanning, and license checks |
| **Easier large-scale change** | Automated codemods can update the entire codebase together |
| **Integrated testing** | Cross-component integration tests can run against a consistent snapshot |
| **Single issue and review context** | Traceability across components, useful for safety and compliance evidence |

#### Disadvantages

| Disadvantage | Explanation |
| --- | --- |
| **Scale limits of tooling** | Standard Git operations (`status`, `clone`, `checkout`) degrade as file counts and history grow |
| **Build and CI cost** | Without affected-target analysis, every change may trigger a build of everything |
| **Coarse access control** | Repository-level permissions are all-or-nothing unless path-based controls are added |
| **Blast radius** | A broken commit on trunk can block every team |
| **Tight coupling risk** | Easy access to internals can erode module boundaries without enforced visibility rules |
| **Toolchain heterogeneity** | Building C++, Python, Rust, embedded firmware, and web frontends under one system is difficult |
| **Large binary assets** | Simulation assets, ROS bags, and CAD files inflate the repository |
| **Onboarding surprise** | New contributors face a large, unfamiliar structure |

#### Build Systems That Enable Monorepos

Monorepos depend on build tools that understand the dependency graph and cache results.

| Tool | Notes |
| --- | --- |
| **Bazel** | Hermetic, multi-language, remote caching and execution; steep learning curve |
| **Buck2** | Similar goals to Bazel; originated at Meta |
| **Pants** | Strong Python support; multi-language |
| **Nx / Turborepo** | Popular in JavaScript/TypeScript ecosystems |
| **CMake + colcon** | Common for ROS 2 workspaces; supports per-package builds but has limited cross-language graph analysis and caching compared to Bazel |
| **Gradle** | JVM-centric monorepos |

Tool capabilities and maintenance status change over time, so verify current features before selecting one **[Unverified: current feature parity across tools]**.

**Example**: Bazel targets in a robotics monorepo

```python
# libs/kinematics/BUILD.bazel
cc_library(
    name = "kinematics",
    srcs = ["forward_kinematics.cc", "inverse_kinematics.cc"],
    hdrs = ["kinematics.h"],
    visibility = [
        "//ros_packages/manipulation:__subpackages__",
        "//firmware/gripper_mcu:__pkg__",
    ],
    deps = ["//libs/common_utils"],
)

cc_test(
    name = "kinematics_test",
    srcs = ["kinematics_test.cc"],
    deps = [
        ":kinematics",
        "@googletest//:gtest_main",
    ],
)
```

The `visibility` attribute enforces module boundaries, which mitigates the tight-coupling risk of a shared repository.

#### Affected-Target Analysis

The central scaling technique is to build and test only what a change can influence. Given a set of changed files $F$ and a reverse dependency graph, the affected set is:

$$A = \bigcup_{f \in F} \text{ReverseDeps}^{*}(f)$$

where $\text{ReverseDeps}^{*}$ is the transitive closure of reverse dependencies. Only targets in $A$ need rebuilding or retesting.

**Example**: computing affected targets

```bash
# Bazel: find test targets that depend on changed files
CHANGED=$(git diff --name-only origin/main...HEAD)
bazel query "rdeps(//..., set($CHANGED))" --output=label \
| grep -E '_test$' > affected_tests.txt

xargs bazel test < affected_tests.txt
```

This is a simplified illustration. Production setups handle deleted files, non-source inputs (build files, configs), and the mapping of file paths to labels more carefully.

```mermaid
flowchart TD
    A[Commit or PR] --> B[Diff changed files vs. merge base]
    B --> C[Map files to build targets]
    C --> D[Compute reverse-dependency closure]
    D --> E[Select affected build and test targets]
    E --> F{Remote cache hit?}
    F -- Yes --> G[Reuse cached result]
    F -- No --> H[Build and test]
    G --> I[Report status]
    H --> I
```

#### Scaling Git for Large Monorepos

```bash
# Partial clone: defer downloading file contents until needed
git clone --filter=blob:none https://example.com/org/robot-platform.git

# Sparse checkout: materialize only the directories you work on
cd robot-platform
git sparse-checkout init --cone
git sparse-checkout set ros_packages/perception libs/common_utils interfaces

# Enable filesystem monitor and background maintenance
git config core.fsmonitor true
git config core.untrackedCache true
git maintenance start

# Commit-graph acceleration
git commit-graph write --reachable
```

| Technique | Benefit |
| --- | --- |
| Partial clone | Faster clone, less disk use |
| Sparse checkout | Smaller working tree, faster `git status` |
| `fsmonitor` | Avoids scanning the whole tree for changes |
| Commit-graph and multi-pack index | Faster history traversal |
| Git LFS or external artifact store | Keeps large binaries out of core history |
| Shallow clone in CI | Reduces CI checkout time (some history-dependent operations may need extra fetching) |

Very large organizations use custom virtual filesystems or purpose-built version control backends. Those approaches are beyond typical team needs.

#### Ownership and Access Control

Path-based ownership restores clear responsibility inside a shared repository.

**Example**: `CODEOWNERS`

```text
# Interface changes affect everyone
/interfaces/                     @org/architecture-board

# Safety-relevant motion limits
/libs/motion_planning/limits/    @org/safety-reviewers
/firmware/                       @org/firmware-team

# Team-owned areas
/ros_packages/perception/        @org/perception-team
/ros_packages/navigation/        @org/navigation-team
/services/fleet_manager/         @org/platform-team
```

Read access is typically all-or-nothing per repository on hosted platforms. If parts of the code must be hidden from some contributors (for example, customer-specific code or export-controlled algorithms), a monorepo alone cannot enforce that, and this often forces a repository split.

---

### Polyrepo in Depth

#### Core Characteristics

1. **Independent repositories**: each project has its own history, permissions, issue tracker, and CI pipeline.
2. **Explicit dependency versions**: consumers depend on **published, versioned artifacts** (packages, container images, firmware binaries) rather than source at head.
3. **Team autonomy**: each team chooses its own branching strategy, toolchain, and release cadence.
4. **Bounded blast radius**: a broken build affects one repository and its consumers only when they upgrade.

#### Advantages

| Advantage | Explanation |
| --- | --- |
| **Clear ownership and boundaries** | A repository maps to a team or component, with explicit interfaces between them |
| **Independent release cycles** | Firmware, drivers, and cloud services ship on their own schedule |
| **Fine-grained access control** | Permissions, secrets, and visibility are managed per repository |
| **Smaller, faster repositories** | Cloning, searching, and Git operations stay fast |
| **Toolchain freedom** | Each repository uses the most suitable build system and language |
| **Focused CI** | Pipelines are small and specific, with less need for affected-target analysis |
| **Open-source friendliness** | Individual components can be published or shared externally without exposing everything |

#### Disadvantages

| Disadvantage | Explanation |
| --- | --- |
| **Cross-repository changes are hard** | An interface change requires coordinated pull requests, careful merge ordering, and staged releases |
| **Dependency version management** | Teams must track compatible version sets, and diamond dependencies become common |
| **Version skew and drift** | Different components pin different versions of shared libraries, so bugs and security fixes propagate slowly |
| **Duplicated tooling** | CI configs, linters, and templates diverge across repositories |
| **Reduced discoverability** | Finding usages of an API across the organization is difficult without dedicated code search |
| **Integration late in the cycle** | Incompatibilities surface only when versions are combined, often in an integration environment |
| **Release coordination overhead** | A system-level release requires assembling a set of component versions |

#### Managing Dependencies Across Repositories

Polyrepos require explicit mechanisms for composing components.

| Mechanism | Description | Trade-off |
| --- | --- | --- |
| **Package registry** | Publish libraries as versioned packages (PyPI-style, Conan, Cargo, npm, container registry) | Requires a publishing pipeline and semantic versioning discipline |
| **Git submodules** | Pin an exact commit of another repository inside a parent repository | Precise pinning, but easy to forget to initialize or update |
| **Manifest repository (`vcstool`, `west`, `repo`)** | A repo lists the repositories and versions that form a workspace | Common in ROS and embedded ecosystems |
| **Vendoring** | Copy dependency source into the repository | Simple builds, but manual synchronization |
| **Lock files** | Record the resolved dependency versions | Reproducible builds; needs regular updates |

**Example**: a ROS 2 workspace manifest for `vcstool` (`.repos` file)

```yaml
repositories:
  robot-interfaces:
    type: git
    url: https://example.com/org/robot-interfaces.git
    version: v2.4.0
  robot-perception:
    type: git
    url: https://example.com/org/robot-perception.git
    version: v1.9.2
  robot-navigation:
    type: git
    url: https://example.com/org/robot-navigation.git
    version: v1.7.0
```

```bash
mkdir -p ws/src && cd ws
vcs import src < robot-system.repos
colcon build --symlink-install
```

This pattern is widely used in ROS 2 development. Exact tool options and behavior may vary by version, so consult current documentation.

**Example**: a Git submodule for a vendor SDK

```bash
git submodule add https://example.com/vendor/motor-sdk.git third_party/motor-sdk
git -C third_party/motor-sdk checkout v3.2.1
git add third_party/motor-sdk .gitmodules
git commit -m "chore: pin motor SDK to v3.2.1"

# Consumers
git clone --recurse-submodules https://example.com/org/gripper-firmware.git
```

#### Coordinating a Cross-Repository Change

Consider changing a message definition in `robot-interfaces` that `robot-perception` and `robot-navigation` consume.

```mermaid
sequenceDiagram
    participant IF as robot-interfaces
    participant PE as robot-perception
    participant NA as robot-navigation
    participant IN as integration environment
    IF->>IF: PR: add new field (backward compatible)
    IF->>IF: Release v2.5.0
    PE->>PE: PR: bump interfaces to v2.5.0, use new field
    NA->>NA: PR: bump interfaces to v2.5.0, use new field
    PE->>IN: Publish v1.10.0
    NA->>IN: Publish v1.8.0
    IN->>IN: Run system integration tests with version set
    IF->>IF: Later PR: deprecate old field
    IF->>IF: Release v3.0.0 after all consumers migrate
```

Safe polyrepo evolution relies on **backward-compatible, staged changes** (expand, migrate, contract), where each step is independently deployable. In a monorepo, the same change can often be a single atomic commit, at the cost of requiring all consumers to be updated and tested before merge.

---

### Side-by-Side Comparison

| Dimension | Monorepo | Polyrepo |
| --- | --- | --- |
| **Cross-project change** | One atomic commit and review | Multiple coordinated PRs and releases |
| **Internal dependency versions** | Always at head (single version) | Explicit versions per consumer |
| **Diamond dependencies** | Largely avoided internally | Common, must be managed |
| **Code discoverability** | High | Lower without code search tooling |
| **Tooling consistency** | Enforced centrally | Varies per repository |
| **Build tool requirements** | Strong (graph-aware, caching) | Modest (per-repo) |
| **CI complexity** | Needs affected-target selection | Simple per repository, complex across repositories |
| **Git performance at scale** | Degrades without mitigation | Good per repository |
| **Access control granularity** | Coarse (path-level ownership only) | Fine (per repository) |
| **Team autonomy** | Lower (shared standards and trunk) | Higher |
| **Release independence** | Requires deliberate per-component release tooling | Natural |
| **Blast radius of a bad commit** | Potentially large | Contained |
| **Open-source of a single component** | Difficult (needs history filtering or mirroring) | Simple |
| **Onboarding** | One checkout, one set of tools; large scope | Many repos to discover and set up |
| **Large-scale refactoring** | Practical with codemods | Slow, needs cross-repo automation |
| **Traceability across components** | Single history | Requires linking across repositories |

---

### Robotics and Automation Considerations

#### Component Characteristics

| Component type | Typical fit | Reasoning |
| --- | --- | --- |
| **Shared message and interface definitions** | Monorepo, or one dedicated repo with strict versioning | Widely shared, so drift is costly |
| **ROS 2 packages that run together** | Monorepo or manifest-managed polyrepo | Tight runtime coupling and shared workspace builds |
| **Real-time firmware (MCU)** | Often separate repo or a separate top-level monorepo area | Different toolchain, release cadence tied to hardware revisions |
| **Cloud and fleet services** | Either, aligned with the team's structure | Deployable independently |
| **Simulation assets and worlds** | Separate repo with LFS, or external asset store | Large binaries inflate history |
| **Machine learning models and datasets** | Separate storage (artifact registry, DVC, object store) | Binary, large, versioned differently from code |
| **Calibration and per-robot configuration** | Separate repo or config service | Changes on a different lifecycle and may be site-specific |
| **Vendor SDKs and forks** | Separate repos pinned as dependencies | Upstream tracking and licensing concerns |
| **Infrastructure as code** | Separate repo or a dedicated monorepo directory | Different review and access requirements |

#### Hardware and Release Coupling

Firmware and software often must be released as a **validated set**. For example, firmware `1.4` may only be compatible with control software `2.x`.

| Approach | How compatibility is expressed |
| --- | --- |
| Monorepo | A single commit or tag represents a consistent whole |
| Polyrepo | A **release manifest** lists the compatible version of each component |

**Example**: a release manifest for a polyrepo system

```yaml
# releases/robot-system-2026.09.yaml
release: 2026.09
components:
  robot-interfaces:        v2.5.0
  robot-perception:        v1.10.0
  robot-navigation:        v1.8.0
  gripper-firmware:        v1.4.2
  base-controller-firmware: v3.1.0
validated_on:
  hardware_revision: rev-C
  hil_suite: hil-2026-09-25
```

This manifest is the polyrepo analogue of a monorepo tag, and it should be version controlled and produced by CI.

#### Safety and Compliance

- Standards such as ISO 13849, IEC 61508, and ISO 26262 (depending on the domain) emphasize traceability from requirements to code to tests. A single history in a monorepo simplifies traceability, while a polyrepo requires linking artifacts across repositories through consistent ticket references and release manifests. Verify the requirements of the standards applicable to your product **[Unverified: specific traceability obligations per standard and safety integrity level]**.
- Path-based `CODEOWNERS` with required reviews can enforce safety review on safety-critical directories in either layout.
- Separate repositories can simplify **access segregation** for safety-critical or export-controlled code.

#### Testing Tiers

Regardless of layout, robotics testing benefits from tiers matched to cost and scarcity of hardware:

| Tier | Runs on | Typical trigger |
| --- | --- | --- |
| Unit and static analysis | Cloud CI | Every commit |
| Simulation and software-in-the-loop | Cloud CI, possibly GPU | Every PR or merge |
| Hardware-in-the-loop | Scarce lab rigs | Merge to trunk, nightly, or release tag |
| Field or pilot deployment | Real robots | Release candidate |

In a monorepo, affected-target selection decides which tiers to run. In a polyrepo, each repository's pipeline handles its own tier, plus a separate integration pipeline validates the combined version set.

---

### CI/CD Patterns

#### Monorepo CI: Path Filtering

**Example**: GitHub Actions running jobs only for affected areas

```yaml
name: monorepo-ci

on:
  pull_request:
    branches: [main]

jobs:
  changes:
    runs-on: ubuntu-latest
    outputs:
      perception: ${{ steps.filter.outputs.perception }}
      firmware: ${{ steps.filter.outputs.firmware }}
      interfaces: ${{ steps.filter.outputs.interfaces }}
    steps:
      - uses: actions/checkout@v4
      - id: filter
        uses: dorny/paths-filter@v3
        with:
          filters: |
            perception:
              - 'ros_packages/perception/**'
              - 'libs/**'
              - 'interfaces/**'
            firmware:
              - 'firmware/**'
              - 'interfaces/**'
            interfaces:
              - 'interfaces/**'

  perception-tests:
    needs: changes
    if: needs.changes.outputs.perception == 'true'
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: ./tools/ci/test_perception.sh

  firmware-tests:
    needs: changes
    if: needs.changes.outputs.firmware == 'true'
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: ./tools/ci/build_firmware.sh
```

Path filters are simple and approximate. Hand-maintained filters can miss transitive dependencies (for example, a change in `libs/` affecting a package that is not listed), so graph-based analysis is more reliable at scale. Action versions shown are illustrative, so verify them against current documentation.

#### Polyrepo CI: Cross-Repository Integration

**Example**: an integration workflow that assembles a version set and tests it

```yaml
name: system-integration

on:
  workflow_dispatch:
  schedule:
    - cron: "0 2 * * *"   # nightly

jobs:
  integrate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          repository: org/robot-meta
      - name: Import pinned workspace
        run: |
          mkdir -p ws/src
          vcs import ws/src < releases/candidate.repos
      - name: Build
        run: cd ws && colcon build
      - name: Run system simulation tests
        run: cd ws && colcon test && colcon test-result --verbose
```

Nightly or per-release integration pipelines catch version incompatibilities that per-repository CI cannot see.

#### Caching and Artifact Reuse

| Strategy | Applies to | Effect |
| --- | --- | --- |
| Remote build cache (Bazel, `ccache`, `sccache`) | Both | Skips rebuilding unchanged targets |
| Container base images with preinstalled dependencies | Both | Faster CI startup |
| Artifact registry for built packages | Polyrepo (essential), monorepo (optional) | Reuse of published versions |
| Test result caching | Monorepo with graph-aware tools | Skips tests whose inputs are unchanged |

---

### Migration Strategies

#### From Polyrepo to Monorepo

```mermaid
flowchart LR
    A[1. Inventory repositories<br/>and dependency graph] --> B[2. Choose target layout<br/>and build tooling]
    B --> C[3. Import repos with history<br/>into subdirectories]
    C --> D[4. Unify CI and<br/>ownership rules]
    D --> E[5. Migrate shared deps<br/>to source-level references]
    E --> F[6. Archive old repositories<br/>read-only and redirect]
```

**Example**: importing a repository with history into a subdirectory

```bash
# In the target monorepo
git remote add perception-old https://example.com/org/robot-perception.git
git fetch perception-old

# Option A: subtree merge, preserving history
git merge -s ours --no-commit --allow-unrelated-histories perception-old/main
git read-tree --prefix=ros_packages/perception/ -u perception-old/main
git commit -m "chore: import robot-perception into monorepo"

# Option B: rewrite history first so paths already live under the subdirectory
# (in a fresh clone of the old repo)
git filter-repo --to-subdirectory-filter ros_packages/perception
# then fetch and merge with --allow-unrelated-histories in the monorepo
```

Notes:

- Rewriting history (Option B) with `git filter-repo` gives cleaner `git log --follow` and `git blame` behavior, but changes commit hashes. Existing references to old commits (tickets, documentation) will need mapping.
- Migrate incrementally. Start with tightly coupled repositories rather than everything at once.
- Preserve tags in a naming scheme that identifies the component, such as `perception/v1.9.2`.

#### From Monorepo to Polyrepo

**Example**: extracting a directory with history

```bash
git clone https://example.com/org/robot-platform.git perception-extract
cd perception-extract
git filter-repo --subdirectory-filter ros_packages/perception
git remote add origin https://example.com/org/robot-perception.git
git push -u origin --all
git push origin --tags
```

Also consider extracting shared dependencies first, establishing a package publication pipeline, and defining semantic versioning rules before consumers move to versioned dependencies.

#### Gradual Hybrid Path

Many organizations settle between the extremes:

| Pattern | Description |
| --- | --- |
| **Domain monorepos** | One repository per domain (for example, robot software, cloud platform, firmware) |
| **Monorepo plus satellites** | A core monorepo with separate repositories for vendor forks, ML assets, and open-source components |
| **Polyrepo with a meta-repository** | Independent repositories plus a manifest repo that defines validated combinations |

---

### Decision Framework

#### Factors Favoring a Monorepo

- Components are **tightly coupled** and change together frequently (interfaces plus all consumers).
- Team size and org structure support shared standards and a shared trunk.
- Investment in build tooling, caching, and CI is feasible.
- Traceability across components is a priority.
- Broad refactoring needs to be routine.
- The toolchain is relatively homogeneous, or the build system supports multiple languages.

#### Factors Favoring a Polyrepo

- Components have **independent lifecycles**, owners, and release cadences.
- Strict access separation is required (security, customer isolation, export control).
- Toolchains are very heterogeneous (embedded firmware, web, ML, ROS).
- Components are (or may be) **open-sourced or shared** externally.
- Teams are geographically distributed and highly autonomous.
- Repositories would otherwise be dominated by large binary assets.

```mermaid
flowchart TD
    Q1{Do components change together<br/>often, esp. shared interfaces?}
    Q1 -- Yes --> Q2{Can you invest in graph-aware<br/>build tooling and CI scaling?}
    Q1 -- No --> Q3{Need strict access separation<br/>or independent open-sourcing?}
    Q2 -- Yes --> MONO[Monorepo or domain monorepos]
    Q2 -- No --> HYB[Polyrepo with manifest repo<br/>and strong integration CI]
    Q3 -- Yes --> POLY[Polyrepo]
    Q3 -- No --> Q4{Independent release cadence<br/>per component?}
    Q4 -- Yes --> POLY
    Q4 -- No --> MONO2[Small monorepo is often simpler]
```

#### Scoring Worksheet

Rate each factor from 1 (low) to 5 (high) for your context, then compare totals. The result is a discussion aid, not an objective measure **[Inference]**.

| Factor | Score favoring monorepo | Score favoring polyrepo |
| --- | --- | --- |
| Frequency of cross-component changes | High score | Low score |
| Need for independent releases | Low score | High score |
| Access-control separation required | Low score | High score |
| Build tooling maturity | High score | Low score |
| Toolchain diversity | Low score | High score |
| Size of binary assets in code repos | Low score | High score |

---

### Best Practices

#### For Monorepos

- Enforce **module boundaries** with visibility rules, dependency linting, or build-system constraints.
- Adopt **affected-target CI** and **remote caching** before performance becomes a crisis.
- Use `CODEOWNERS` with required reviews for sensitive paths.
- Keep large binaries out of the core history using LFS or external artifact stores.
- Standardize project layout and metadata so tools can operate uniformly.
- Automate large-scale changes with codemods and review them in reasonable batches.
- Track trunk health and adopt a fast revert policy.
- Provide sparse checkout and partial clone documentation for contributors.

#### For Polyrepos

- Use **semantic versioning** and maintain changelogs for shared libraries.
- Publish artifacts to a registry with immutable versions.
- Maintain a **manifest or release repository** that records validated version sets.
- Automate dependency update pull requests (for example, Dependabot or Renovate) to limit version drift.
- Standardize repository templates, CI, and lint configuration through shared templates or reusable workflows.
- Establish a shared code search tool to keep cross-repository discovery practical.
- Run scheduled **integration pipelines** across the latest versions.
- Make interface changes backward compatible, and follow an expand, migrate, contract sequence.

#### For Either Layout

- Keep ownership and review responsibilities explicit.
- Record dependency versions in lock files for reproducible builds.
- Generate a **software bill of materials (SBOM)** for releases.
- Scan dependencies and secrets continuously.
- Treat the repository layout as revisable. Reassess it when team size, product lines, or compliance needs change.

---

### Common Pitfalls

| Pitfall | Layout | Cause | Mitigation |
| --- | --- | --- | --- |
| **Slow CI and builds** | Monorepo | No affected-target analysis or caching | Graph-aware build tools, remote cache |
| **Slow Git operations** | Monorepo | Huge history, many files, committed binaries | Partial clone, sparse checkout, `fsmonitor`, LFS |
| **Accidental tight coupling** | Monorepo | Unrestricted imports across modules | Visibility rules, dependency checks |
| **Trunk blocked by one commit** | Monorepo | Weak pre-merge checks | Merge queues, required checks, quick revert |
| **Version skew** | Polyrepo | Consumers pin old versions indefinitely | Automated update PRs, deprecation policy |
| **Diamond dependencies** | Polyrepo | Conflicting versions of a shared library | Compatibility ranges, coordinated upgrades, a shared BOM |
| **"Distributed monolith"** | Polyrepo | Repos so coupled that every change spans several | Merge tightly coupled repos or redefine boundaries |
| **Late integration failures** | Polyrepo | No cross-repo integration testing | Nightly integration pipelines and release manifests |
| **Tooling drift** | Polyrepo | Independent CI and lint configs diverge | Template repositories, reusable workflows |
| **Lost history in migration** | Both | Naive copy rather than history-preserving import | Use `git filter-repo` or subtree merge; map old hashes |
| **Binary bloat** | Both | Committing models, bags, or CAD exports | LFS, DVC, or artifact storage |
| **Treating the choice as permanent** | Both | Inertia | Schedule periodic architecture reviews |

---

### Worked Example: Choosing for a Mid-Size Robotics Company

**Scenario**

A company builds warehouse mobile manipulators. It has:

- 3 ROS 2 software teams (perception, navigation, manipulation) of about 8 engineers each.
- 1 firmware team supporting two microcontroller boards across two hardware revisions.
- A cloud platform team building a fleet manager and telemetry pipeline.
- Shared message definitions changed weekly.
- Simulation worlds totaling tens of gigabytes.
- A customer-specific integration team with contractual code isolation.

**Analysis**

| Concern | Finding | Implication |
| --- | --- | --- |
| Shared interfaces change weekly | High cross-team coupling among ROS teams | Favors a shared repository for ROS packages and interfaces |
| Firmware has hardware-tied release cadence | Independent lifecycle and different toolchain | Favors a separate firmware repository |
| Cloud platform is deployed continuously | Independent deployment | Separate repository or a distinct area with its own pipeline |
| Simulation assets are very large | Binary bloat | Separate assets store, referenced by version |
| Customer integration requires isolation | Access control requirement | Separate private repositories |

**Resulting layout (hybrid)**

```text
org/robot-software        # monorepo: interfaces, libs, ROS 2 packages
org/robot-firmware        # firmware monorepo for both MCU boards
org/fleet-platform        # cloud services monorepo
org/sim-assets            # LFS or external store, versioned separately
org/customer-<name>       # isolated private repositories
org/robot-releases        # manifest repo: validated component version sets
```

**Release manifest tying it together**

```yaml
release: 2026.10
components:
  robot-software:  tag: software/2026.10.0
  robot-firmware:  tag: firmware/3.1.0
  fleet-platform:  tag: platform/2026.10.1
  sim-assets:      version: 14
validated_on:
  hardware_revision: rev-C
```

**Rationale**

This layout puts tightly coupled ROS components into one atomic-change domain while giving firmware, cloud services, large assets, and isolated customer code the independence, access controls, and release cadences they need. The manifest repository provides a single source of truth for validated releases. This is one reasonable outcome and not the only one **[Inference]**.

---

### Conclusion

Monorepo and polyrepo are two ends of a spectrum, and each trades one kind of complexity for another. A monorepo provides atomic cross-project changes, consistent tooling, and high discoverability, but demands investment in graph-aware builds, CI scaling, and Git performance mitigations. A polyrepo provides autonomy, independent release cycles, and fine-grained access control, but requires disciplined versioning, dependency management, and integration testing to avoid version skew and late-stage surprises. In robotics and automation, differences in toolchains, hardware-tied release cadences, large binary assets, and safety-traceability requirements often lead to hybrid layouts: tightly coupled software in one repository, with firmware, large assets, and access-restricted code separated. The best choice follows from how components change together, who owns them, how they are released, and what the team can support in tooling, and it should be revisited as the organization grows.

**Related Topics**

- Build systems and dependency graphs (Bazel, CMake, colcon)
- Semantic versioning and release management
- Package registries and artifact management
- Git LFS, DVC, and large-asset management
- Code ownership, `CODEOWNERS`, and review policies
- Merge queues and trunk health management
- Dependency update automation (Dependabot, Renovate)
- Software bill of materials (SBOM) and supply chain security
- Large-scale automated refactoring and codemods
- Hardware-in-the-loop and simulation-based test strategies
- Release manifests and multi-component release engineering