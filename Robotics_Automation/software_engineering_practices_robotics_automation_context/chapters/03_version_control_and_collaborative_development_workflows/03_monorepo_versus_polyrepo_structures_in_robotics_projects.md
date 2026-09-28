## Monorepo Versus Polyrepo Structures in Robotics Projects


### Overview

Robotics software stacks span perception, control, planning, drivers, simulation, and firmware—components with different languages, release cadences, and hardware dependencies. The choice between a **monorepo** (all components in one repository) and a **polyrepo** (each component/package in its own repository) is a foundational architectural decision that affects build tooling, dependency management, CI/CD design, and cross-team coordination for the life of the project.

### Definitions

- **Monorepo**: A single version-controlled repository containing multiple logically distinct packages, modules, or subsystems (e.g., `perception/`, `planning/`, `drivers/`, `firmware/` all under one `.git` root).
- **Polyrepo**: Each subsystem or package lives in its own repository, with cross-repo dependencies managed via package managers, submodules, or version-pinned artifact references.

### Monorepo Structure in Robotics

**Typical layout (ROS 2 example)**



```
robot_ws/
├── src/
│   ├── perception_pkg/
│   ├── planning_pkg/
│   ├── control_pkg/
│   ├── hal_pkg/
│   └── firmware/
├── tools/
├── .ci/
└── package.xml (workspace-level)
```

**Key Points**

- Atomic commits across interdependent packages: a message-interface change and its consumers update in a single commit.
- Simplified dependency resolution: no version-pinning matrix needed between internal packages since they always build from the same tree state (HEAD).
- Unified CI: one pipeline can validate cross-package integration on every commit.
- Easier large-scale refactors (e.g., renaming a ROS message field) since all call sites are visible and searchable in one tree.

**Challenges**

- Repository size grows quickly, especially with binary artifacts (firmware images, bag files, ML model weights)—typically mitigated with Git LFS or an external artifact store.
- Build tooling must support **partial/selective builds** (e.g., Bazel, Colcon with `--packages-select`, Buck2) so that changing one package doesn't force a full workspace rebuild.
- Access control is coarser—teams needing restricted visibility (e.g., proprietary hardware drivers under NDA) may need repo-level splitting or Git submodule boundaries regardless.
- CI must use **path-based triggers** to avoid running the entire test suite (including slow HIL tests) on every unrelated commit.

### Polyrepo Structure in Robotics

**Typical layout**



```
org/
├── msgs-repo          (shared message/interface definitions)
├── perception-repo
├── planning-repo
├── control-repo
├── hal-repo
└── integration-repo   (pins versions of all above via submodules or lockfile)
```

**Key Points**

- Clear ownership boundaries: each repo can have its own access control, release cadence, and versioning scheme (e.g., semantic versioning per package).
- Independent CI pipelines per repo reduce build times for teams working on a single component.
- Third-party or open-source components (e.g., a vendor's sensor driver) integrate naturally as pinned dependencies rather than vendored code.
- Cross-repo API changes (e.g., a new field in a shared message definition) require coordinated multi-repo PRs and version bumps—prone to "dependency hell" if not managed with strict semver discipline.
- An integration/meta-repo (using Git submodules, `vcstool` `.repos` files, or `rosinstall`) is typically needed to pin a known-good combination of repo versions for a given robot release.

**Example: `vcstool` `.repos` file for pinning polyrepo versions**

```yaml
repositories:
  perception:
    type: git
    url: https://github.com/org/perception-repo.git
    version: v2.3.0
  planning:
    type: git
    url: https://github.com/org/planning-repo.git
    version: v1.8.1
  hal:
    type: git
    url: https://github.com/org/hal-repo.git
    version: v0.9.4+hw-revC
```

### Comparative Diagram

```mermaid
graph TD
    subgraph Monorepo
    A[Single Repo] --> A1[perception/]
    A --> A2[planning/]
    A --> A3[control/]
    A --> A4[hal/]
    end
    subgraph Polyrepo
    B1[perception-repo] -.pinned version.-> C[integration-repo]
    B2[planning-repo] -.pinned version.-> C
    B3[control-repo] -.pinned version.-> C
    B4[hal-repo] -.pinned version.-> C
    end
```

### Decision Factors

| Factor | Favors Monorepo | Favors Polyrepo |
| --- | --- | --- |
| Team size/structure | Single or tightly coupled team | Multiple independent teams/vendors |
| Release cadence | Components release together (e.g., robot firmware bundle) | Components release independently |
| IP/access boundaries | Uniform access across org | Need per-component access control |
| Cross-component refactor frequency | High | Low |
| Build tooling maturity | Requires selective-build support | Standard per-language tooling suffices |
| Third-party/open-source integration | Vendored or submoduled | Natural fit via package managers |
| Hardware variant proliferation | Encourages HAL abstraction over branch/repo splitting | Each hardware variant can be its own driver repo |

### Hybrid Approaches in Practice

Many robotics organizations converge on a **hybrid model**: a monorepo for tightly coupled core stack components (perception, planning, control—since these change together and need atomic cross-cutting commits), with **polyrepo boundaries** for:

- Vendor/third-party driver code with independent release cycles.
- Shared interface/message definitions consumed by multiple robots or product lines.
- Simulation environments or ML training pipelines with very different toolchains and CI needs.

[Inference] This hybrid pattern is common in practice because it balances atomic-commit convenience for frequently co-changed code against independent versioning for slow-moving or externally-owned components, though the exact boundary placement is organization-specific.

### CI/CD Implications

- **Monorepo**: needs build graph awareness (e.g., Bazel's dependency graph, Colcon's package graph) to avoid rebuilding/retesting unaffected packages; HIL test suites should be gated to only run when hardware-adjacent paths change.
- **Polyrepo**: needs a dependency-update automation strategy (e.g., Renovate/Dependabot-style bots, or a scheduled integration-repo bump job) so that consuming repos don't silently drift on stale pinned versions.

**Conclusion**

There is no universally correct choice—the decision hinges on team topology, IP boundaries, and how frequently components must change together. Robotics projects with tightly interdependent perception/planning/control stacks and small-to-medium teams tend to favor monorepos for atomic cross-cutting changes, while projects with multiple vendors, independently-released hardware drivers, or strict access-control needs tend toward polyrepo or hybrid structures. Actual tooling and workflow overhead will vary based on the specific build system and CI platform adopted.

**Related Topics**

- Selective/incremental build systems (Bazel, Buck2, Colcon `--packages-select`)
- `vcstool` and `.repos` file workflows in ROS 2
- Git submodules vs. Git subtree for cross-repo integration
- Semantic versioning discipline for shared interface packages
- Path-based CI triggering strategies
- Branching Strategies for Hardware-Coupled Codebases