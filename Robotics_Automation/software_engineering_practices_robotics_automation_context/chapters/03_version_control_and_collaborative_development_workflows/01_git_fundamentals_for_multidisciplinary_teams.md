## Git Fundamentals for Multidisciplinary Teams


### Overview

Git is the dominant version control system for robotics software, but robotics projects present a distinct challenge for Git-based workflows: they involve multiple disciplines—firmware, perception, planning, mechanical CAD exports, calibration data, and simulation assets—often with substantially different file types, update cadences, and collaborator backgrounds (some highly experienced with Git, others primarily from mechanical or electrical engineering backgrounds with less command-line tooling familiarity). This section covers Git's core concepts as applied to this multidisciplinary context, along with the practices that make Git usable and effective across a robotics team with varied technical backgrounds.

### Core Git Concepts

**Key Points**

- **Repository**: A directory tracked by Git, containing the complete history of all committed changes, typically synchronized with a remote hosting service (e.g., GitHub, GitLab, or a self-hosted server).
- **Commit**: An immutable snapshot of the repository's tracked files at a point in time, identified by a unique hash, forming a directed acyclic graph of history through parent-commit references.
- **Branch**: A movable pointer to a commit, allowing parallel lines of development (e.g., a feature branch for a new perception algorithm) to proceed independently before being merged back into a shared branch.
- **Remote**: A reference to another copy of the repository, typically hosted centrally, used to synchronize work between collaborators via `push` and `pull`/`fetch` operations.
- **Merge/Rebase**: Two distinct mechanisms for integrating changes from one branch into another—merge preserves both branches' history explicitly via a merge commit, while rebase rewrites one branch's commits to appear as if they were made on top of the other, producing a linear history at the cost of rewriting commit identities.

```mermaid
flowchart LR
    A[Working Directory] -->|git add| B[Staging Area]
    B -->|git commit| C[Local Repository]
    C -->|git push| D[Remote Repository]
    D -->|git pull/fetch| C
```

### Why Git Fundamentals Require Extra Care in Robotics Teams

**Key Points**

- Robotics teams typically include contributors from mechanical engineering, electrical engineering, and robotics research backgrounds who may have less day-to-day Git fluency than dedicated software engineers, making clear conventions and tooling support disproportionately valuable relative to a software-only team.
- Robotics repositories commonly mix source code with large binary or semi-binary artifacts (CAD files, calibration data, recorded sensor logs, simulation assets), which interact poorly with Git's native design (optimized for tracking line-based diffs in text files) unless deliberately managed.
- Firmware, perception, and application-level code frequently have different release cadences and stability requirements within a single robotic system, motivating branching and repository structuring decisions distinct from a typical single-cadence software project.

### Repository Structuring for Multidisciplinary Projects

**Monorepo vs. Multi-repo**

| Approach | Advantages | Disadvantages |
| --- | --- | --- |
| Monorepo (single repository for firmware, perception, planning, tooling) | Simplifies cross-component atomic commits; single source of truth for compatible version combinations | Larger repository size; requires tooling to build/test only affected subprojects |
| Multi-repo (separate repositories per subsystem/discipline) | Clear ownership boundaries; independent versioning and release cadence per subsystem | Cross-repository changes require coordinated commits across multiple repositories; harder to guarantee overall system compatibility at a glance |

[Inference] The choice between these approaches is highly organization- and scale-dependent; there is no universally correct answer, and many robotics organizations use a hybrid (e.g., a monorepo for tightly coupled software components, separate repositories for firmware with a different release cadence, and separate repositories for large simulation/dataset assets).

**Directory Conventions Bridging Disciplines**

A common structuring pattern gives each discipline's artifacts a clearly named top-level directory, with a shared top-level document (commonly a `README.md`) orienting contributors from any discipline to the overall structure:



```
robot-project/
├── firmware/          # C/C++/Rust embedded code
├── perception/         # Python/C++ perception pipeline
├── planning/           # Task and motion planning logic
├── mechanical/          # CAD exports, URDF descriptions
├── electrical/          # Schematics, PCB design file exports
├── docs/                # Interface Control Documents, design docs
└── README.md
```

### Onboarding Non-Software-Centric Contributors

**Key Points**

- **Graphical Git clients** (e.g., GitHub Desktop, GitKraken, or IDE-integrated Git support) substantially lower the barrier for contributors more comfortable with visual tools than command-line workflows, and are commonly recommended as an on-ramp for mechanical/electrical engineering contributors making occasional commits (e.g., updating a CAD export or a calibration file).
- **Simplified, documented workflows** (a short, project-specific guide covering only the small set of Git operations a given contributor actually needs—e.g., "clone, create a branch, commit, open a pull request"—rather than Git's full feature surface) reduce onboarding friction significantly compared to expecting all contributors to learn Git comprehensively upfront.
- **Pair programming or paired commits** for a contributor's first few Git interactions, with a more Git-experienced team member present, helps build confidence and correct habits (meaningful commit messages, appropriately scoped commits) early.

### Commit Practices for Multidisciplinary Clarity

**Key Points**

- **Atomic commits**: Each commit should represent one logical change, making history easier to review, revert, and understand—particularly valuable when reviewers from a different discipline than the author need to understand the change's intent without deep familiarity with that discipline's code.
- **Descriptive commit messages**: Given the mix of disciplines, commit messages benefit from stating not just what changed but enough context for a reviewer from an adjacent discipline to understand why—e.g., "Update gripper URDF joint limits to match revised actuator torque rating from EE team" is more useful across disciplines than "update urdf."
- **Conventional commit prefixes** (e.g., `feat:`, `fix:`, `firmware:`, `calib:`) are sometimes adopted to allow quick discipline/type filtering of history, particularly useful in a monorepo spanning multiple disciplines.

**Example**



```
firmware: increase PID derivative gain to reduce joint oscillation

Oscillation observed during HIL testing at 2x rated payload (see
TC-CTRL-009). Root cause traced to insufficient derivative damping
at high inertial load. Value tuned empirically against the bench
test rig; requires re-validation if actuator or gearbox changes.
```

### Handling Non-Text Artifacts

**Key Points**

- Git's native diff and merge tooling is optimized for line-based text files; binary files (CAD models, compiled firmware images, recorded sensor bag files) are tracked as opaque blobs, meaning Git cannot show a meaningful diff between versions and every version is stored in full, which can cause repository size to grow rapidly.
- **Git LFS (Large File Storage)** is a widely used extension that stores large binary files outside the main Git history (in separate LFS storage) while leaving a small text pointer in the Git repository itself, mitigating repository bloat for assets such as CAD exports or short calibration/sensor log files.
- For very large recorded datasets (e.g., extensive sensor log recordings for perception algorithm development), dedicated data versioning tools or external artifact storage (separate from Git entirely) are often more appropriate than Git LFS, which is best suited to moderately sized binary assets rather than large-scale dataset management.

```mermaid
flowchart LR
    A[Contributor Commits CAD File] --> B{Git LFS Configured?}
    B -->|Yes| C[Small pointer stored in Git history;<br/>actual file in LFS storage]
    B -->|No| D[Full binary stored in Git history;<br/>repository grows unmanageably over time]
```

### Cross-Disciplinary Code Review Practices

**Key Points**

- Pull/merge request review in a multidisciplinary robotics project often benefits from at least one reviewer from the same discipline as the change (to verify technical correctness) and, for changes crossing discipline boundaries (e.g., a firmware change affecting a mechanical actuator's operating envelope), a reviewer or explicit sign-off from the adjacent discipline as well.
- Review checklists tailored to each discipline (e.g., a firmware-specific checklist covering timing/determinism concerns, distinct from a perception-specific checklist covering test coverage against recorded datasets) help reviewers from one discipline systematically evaluate changes even without deep expertise in every technical area the change touches.

### Common Pitfalls

- Committing large binary files (uncompiled CAD exports, sensor log recordings, compiled firmware images) directly into Git history without Git LFS or an alternative artifact storage strategy, causing repository size and clone time to grow unmanageably over time.
- Assuming all contributors have equivalent Git fluency, leading to inconsistent commit practices, accidental force-pushes overwriting shared history, or contributors avoiding Git entirely in favor of ad hoc file-sharing workarounds.
- Writing commit messages assuming deep context only available to the author's own discipline, reducing the usefulness of project history for cross-disciplinary review and future debugging.
- Choosing a monorepo or multi-repo structure without evaluating the project's actual cross-component coupling and discipline-specific release cadence needs, resulting in either excessive cross-repository coordination overhead or an unwieldy single repository.
- Neglecting to define and document a lightweight, project-specific Git workflow for occasional non-software contributors, resulting in either onboarding friction or inconsistent, poorly reviewed direct commits to shared branches.

**Related Topics**

- Git Branching Strategies for Robotics (Gitflow, Trunk-Based Development)
- Git LFS and Large Binary Asset Management
- Code Review Practices for Cross-Disciplinary Engineering Teams
- Monorepo vs. Multi-Repo Architecture Decisions
- Continuous Integration Pipelines for Multi-Language Robotics Repositories
- Data Versioning Tools for Robotics Sensor Datasets
- Interface Control Documents as Version-Controlled Artifacts