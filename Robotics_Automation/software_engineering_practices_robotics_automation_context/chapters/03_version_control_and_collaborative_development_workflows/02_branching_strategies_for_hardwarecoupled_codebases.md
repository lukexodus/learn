## Branching Strategies for Hardware-Coupled Codebases

### Overview

Hardware-coupled codebases—firmware, robotics middleware, embedded control systems—introduce constraints that standard branching models (GitHub Flow, GitFlow) do not fully address. Software changes are entangled with physical hardware revisions, sensor calibration data, real-time constraints, and long validation cycles (bench testing, HIL testing, field trials). A branching strategy for this domain must account for hardware variants, firmware/software version compatibility, and the fact that rollback is not always as simple as a `git revert`—a bricked device or an out-of-sync actuator can have physical consequences.

### Core Challenges Specific to Hardware Coupling

- **Multiple hardware revisions in parallel**: Rev A, Rev B, Rev C boards may all be in the field simultaneously, each requiring different code paths (GPIO mappings, driver quirks, calibration constants).
- **Long-lived validation branches**: Safety certification (e.g., DO-178C, ISO 26262) or regulatory approval can freeze a branch for months while mainline development continues.
- **Binary and large-file coupling**: Firmware images, FPGA bitstreams, and calibration blobs often accompany source changes and must be versioned in lockstep.
- **Cross-repo dependencies**: Firmware, ROS/ROS 2 packages, and hardware description files (KiCad, Altium exports) often live in separate repositories but must be tagged compatibly.
- **Asymmetric rollback cost**: Reverting a software bug is cheap; reverting a hardware-triggering firmware change may require physical device access.

### Common Strategy: Hardware-Variant Branching

Rather than one long-lived branch per hardware revision (which causes divergence and merge pain), the preferred pattern is a **mainline-first with hardware abstraction** approach:

1. Maintain a single `main` branch as the source of truth.
2. Isolate hardware-specific code behind a **Hardware Abstraction Layer (HAL)** so variant differences live in configuration or driver modules, not divergent branches.
3. Use **short-lived feature branches** for HAL additions, merged back after passing hardware-in-the-loop (HIL) tests on all supported variants.

This avoids the classic anti-pattern of `main-rev-a`, `main-rev-b`, `main-rev-c` branches that silently drift apart.

**Key Points**

- Branch divergence should map to *release/certification boundaries*, not hardware SKUs.
- Hardware variance belongs in the HAL/config layer, enforced via compile-time flags or runtime device detection, not in separate long-lived branches.
- Each merge to `main` should be gated by HIL test matrix results across all active hardware variants. [Inference: the specific CI matrix composition is project-dependent]

### Recommended Branch Topology

```mermaid
gitGraph
   commit id: "main: v1.0 baseline"
   branch feature/imu-driver-v2
   checkout feature/imu-driver-v2
   commit id: "add IMU driver abstraction"
   commit id: "HIL test pass: RevB, RevC"
   checkout main
   merge feature/imu-driver-v2
   branch release/v1.1-hw-revC
   checkout release/v1.1-hw-revC
   commit id: "cert freeze: RevC only"
   checkout main
   commit id: "continue mainline dev"
   branch hotfix/actuator-timeout
   checkout hotfix/actuator-timeout
   commit id: "fix watchdog timing"
   checkout release/v1.1-hw-revC
   merge hotfix/actuator-timeout tag: "v1.1.1"
   checkout main
   merge hotfix/actuator-timeout
```

### Release Branches for Certification Freezes

When a hardware/firmware combination enters formal validation or regulatory review, cut a `release/*` branch and treat it as **near-immutable**:

- Only critical fixes (safety, security) are cherry-picked in, never new features.
- Every cherry-pick must be re-validated against the frozen hardware configuration—do not assume mainline test results transfer.
- Tag each accepted patch with both a software version and the exact hardware revision(s) it was validated against, e.g., `v1.1.1+hw-revC`.

**Example**



```
git checkout release/v1.1-hw-revC
git cherry-pick <commit-sha-from-hotfix-branch>
git tag -a v1.1.1+hw-revC -m "Watchdog timeout fix, validated on RevC bench rig #4"
git push origin release/v1.1-hw-revC --tags
```

### Firmware/Software Compatibility Matrix as Metadata

Because a given software commit may only be valid against a subset of firmware or board revisions, teams typically maintain a compatibility matrix alongside the branch structure rather than encoding it in branch names alone.

| Software Tag | Min Firmware | Board Revisions | Notes |
| --- | --- | --- | --- |
| v1.0.0 | fw-2.3.1 | RevA, RevB | Baseline |
| v1.1.0 | fw-2.4.0 | RevB, RevC | New IMU driver |
| v1.1.1+hw-revC | fw-2.4.0 | RevC only | Certified hotfix |

This matrix is usually stored as a machine-readable file (`compat.yaml` or similar) in the repo root and validated in CI—an untagged combination should fail the build rather than silently proceeding.

### Submodules and Monorepo Considerations

Two dominant patterns exist for managing the source/hardware-artifact coupling:

- **Git submodules/subtrees per component**: firmware, ROS packages, and hardware description files as separate repos pinned by commit SHA in a top-level integration repo. Pro: independent version histories. Con: submodule pointer drift is a frequent source of "works on my bench" bugs.
- **Monorepo with path-based CI triggers**: all components in one repo; CI only runs the relevant hardware test suite when paths under `firmware/` or `hal/` change. Pro: atomic cross-component commits. Con: repo size and build tooling complexity grow.

[Inference] Monorepos tend to reduce integration-branch drift risk but require more upfront investment in CI path-filtering and large-file handling (Git LFS) for binary firmware artifacts.

### Handling Large Binary Artifacts

Firmware images, bitstreams, and calibration data should not be committed as plain blobs in history-heavy branches:

- Use **Git LFS** (or an artifact repository like Artifactory/Nexus) for compiled binaries; commit only pointers/hashes.
- Tag binary artifact versions to match the exact source commit and hardware revision used to build them, enabling reproducible rollback.
- Never regenerate a "hotfix" binary from a different mainline state than what was certified—rebuild from the exact release-branch commit.

### Anti-Patterns to Avoid

- **Branch-per-hardware-revision that never merges back**: leads to permanent divergence and duplicated bug fixes.
- **Force-pushing on release/certification branches**: destroys the audit trail regulators or safety reviewers require.
- **Skipping HIL validation on cherry-picks**: a patch that passes unit tests on a dev machine can still desynchronize timing-sensitive hardware loops.
- **Conflating firmware version bumps with git tags without matrix metadata**: makes it impossible to answer "which hardware is this software known-good on?" after the fact.

**Conclusion**

Branching strategy for hardware-coupled codebases succeeds when it treats hardware variance as a configuration/abstraction concern rather than a branching concern, reserves long-lived branches for certification/release freezes, and pairs every merge with an explicit, queryable compatibility matrix between software, firmware, and board revision. Behavior of specific CI/HIL tooling integrations may vary by organization and hardware platform.

**Related Topics**

- Hardware Abstraction Layer (HAL) design patterns for embedded systems
- Hardware-in-the-Loop (HIL) testing pipelines in CI/CD
- Semantic versioning extensions for firmware/hardware pairs
- Git LFS and binary artifact management strategies
- Safety-critical software change control (DO-178C, ISO 26262, IEC 61508)
- Monorepo vs. polyrepo trade-offs in robotics stacks