## Trunk-Based Development for Continuously Deployed Robots

### Overview

Trunk-based development (TBD) is a source-control workflow in which all developers commit small, frequent changes to a single shared branch (`trunk`/`main`), avoiding long-lived feature branches. For robotics fleets under continuous deployment—where software is pushed to physical robots on a regular cadence rather than in infrequent, heavily-gated releases—TBD offers faster integration feedback but requires additional safeguards not needed in typical web/backend contexts, since a bad merge can affect physical machines in the field rather than just a server.

### Core Principles of Trunk-Based Development

- **Single shared branch**: all feature work integrates into `main` continuously, typically within a day or less of starting.
- **Short-lived branches**: feature branches, when used at all, live hours to a few days—not weeks.
- **Feature flags over long branches**: incomplete work is merged behind a flag/toggle rather than kept isolated on a branch.
- **Continuous integration**: every commit to `main` triggers automated build/test; `main` is expected to always be in a deployable state.

**Key Points**

- TBD's core benefit is reducing merge conflict surface area and integration risk by integrating early and often, rather than accumulating divergence.
- For robotics, "deployable state" must be redefined more strictly than in typical software: it means "safe to run on physical hardware," not merely "compiles and passes unit tests."

### Why TBD Is Attractive for Continuously Deployed Robots

Fleets that receive frequent over-the-air (OTA) updates benefit from TBD because:

- Small, frequent changes are easier to bisect when a fleet-wide regression appears.
- Feature flags allow a new capability (e.g., a new grasp-planning algorithm) to be merged and tested on a subset of robots before full rollout, without maintaining a separate long-lived branch.
- Avoids the "big bang" merge risk of long-lived feature branches, where hardware-timing-sensitive code can drift significantly from `main` and reintroduce previously-fixed race conditions upon merge.

### Adaptations Required for Hardware Safety

Standard TBD assumes that "green CI" is sufficient confidence to deploy. For robots, this assumption must be extended:

```mermaid
flowchart TD
    A[Commit to main] --> B[Unit tests + static analysis]
    B --> C[Simulation regression suite]
    C --> D{Sim pass?}
    D -- No --> A
    D -- Yes --> E[HIL bench test on representative hardware]
    E --> F{HIL pass?}
    F -- No --> A
    F -- Yes --> G[Canary deploy: single robot / small subset]
    G --> H{Canary healthy over soak period?}
    H -- No --> I[Automatic rollback]
    H -- Yes --> J[Staged fleet rollout]
```

**Key Points**

- A merge to `main` is not equivalent to a fleet deployment—there is an additional staged rollout pipeline (canary → subset → full fleet) gated by real-world telemetry, not just CI.
- Automated rollback criteria must be defined *before* rollout (e.g., "collision-avoidance faults per hour exceeds threshold X") rather than relying on manual monitoring alone.

### Feature Flags for Hardware Behavior

Feature flags in a robotics context often gate more than UI/API behavior—they can gate control-loop logic, planning algorithms, or safety thresholds. This raises the stakes of flag management:

**Example**

```python
if feature_flags.is_enabled("new_grasp_planner", robot_id=self.robot_id):
    grasp_pose = new_grasp_planner.compute(scene)
else:
    grasp_pose = legacy_grasp_planner.compute(scene)
```

- Flags gating safety-relevant behavior should default to the **safe/legacy path** on flag-service failure (fail-safe default), not to the newest code path.
- Flag state changes for safety-relevant behavior should go through the same review rigor as a code change, since a flag flip can alter runtime behavior on deployed hardware without a new binary being shipped.
- Stale flags (fully rolled out, no longer conditional) should be removed promptly—an accumulation of dead flags in safety-relevant paths increases the combinatorial state space that must be reasoned about during review.

### Handling Long-Running Hardware Validation Under TBD

A tension exists between TBD's "integrate immediately" philosophy and the reality that some hardware validation (durability testing, certification runs) takes days to weeks. Common resolution strategies:

- **Merge to trunk, gate deployment—not the merge**: code merges to `main` quickly (satisfying TBD), but the *deployment pipeline* holds it behind the longer-running validation stage before it reaches robots. TBD governs source integration; the staged rollout pipeline governs physical deployment.
- **Release trains with a fixed cadence**: `main` is continuously integrated, but a snapshot is cut on a schedule (e.g., weekly) and that snapshot undergoes the full validation suite before fleet rollout, decoupling commit frequency from deployment frequency.

### Testing Pyramid Adaptation

TBD depends on fast, reliable automated feedback. For robots, the traditional unit/integration/E2E pyramid is typically extended:

| Layer | Typical Duration | Purpose |
| --- | --- | --- |
| Unit tests | Seconds | Pure logic, algorithms, no hardware |
| Simulation regression | Minutes | Physics-sim validation of control/planning changes |
| HIL bench tests | Minutes–hours | Real hardware, controlled bench environment |
| Canary fleet soak | Hours–days | Real-world conditions, limited robot subset |
| Full fleet rollout | Ongoing monitoring | Telemetry-based anomaly detection |

**Key Points**

- Because HIL and fleet-soak stages are slower than typical CI, many teams run them asynchronously and gate *deployment* (not merge) on their results, preserving TBD's fast-merge cadence while still requiring hardware validation before robots receive the change.

### Common Anti-Patterns

- **Applying pure software TBD without a staged hardware rollout pipeline**: merging fast is fine, but deploying every trunk commit directly to the full fleet without canary/soak stages risks fleet-wide incidents from a single bad commit.
- **Feature flags with unsafe defaults**: a flag that defaults to "new/experimental behavior" if the flag-evaluation service is unreachable, rather than defaulting to the conservative/legacy path.
- **Treating flag flips as exempt from code review rigor**: since a flag change can alter safety-relevant robot behavior without a new deployment, it should receive review commensurate with the behavior it gates, not be treated as a trivial config toggle.
- **No fast bisection tooling**: TBD's main debugging advantage (small commits, easy `git bisect`) is lost if fleet telemetry can't be correlated back to specific trunk commits at the granularity needed to isolate a regression.

**Conclusion**

Trunk-based development suits continuously deployed robot fleets well because its small-commit, fast-integration model reduces merge risk and enables precise bisection of regressions. However, applying it safely requires decoupling "merged to trunk" from "deployed to hardware": a staged rollout pipeline (simulation → HIL → canary → fleet) and disciplined, fail-safe feature-flag management for safety-relevant behavior are necessary complements, not optional extras. [Inference] The specific staging thresholds (canary duration, fault-rate rollback triggers) are typically tuned per fleet based on operational risk tolerance rather than following a single industry-standard value.

**Related Topics**

- Feature flag architectures and fail-safe defaults for embedded control logic
- Canary deployment and automated rollback strategies for robot fleets
- Simulation-in-the-loop (SIL) and hardware-in-the-loop (HIL) testing pipelines
- Versioning Firmware, Software, and Configuration Together
- Telemetry-driven fleet health monitoring and anomaly detection
- Release train models versus continuous deployment cadences