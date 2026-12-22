## Research Code Versus Production Code


### Overview

Research code and production code are two ends of a spectrum of software maturity. In robotics and automation, the distinction is especially sharp because code that works on a lab robot under supervision must eventually operate unattended on physical machines that interact with people, products, and environments. Research code optimizes for **speed of learning**; production code optimizes for **reliability, maintainability, and safety over time**.

**Key Points**

- The two are defined by their **goals and consequences of failure**, not by code quality alone. Good research code can be clean, and bad production code exists.
- Research code answers "Is this idea true or useful?"; production code answers "Will this keep working, safely, for every unit, every day, for years?"
- Most robotics failures at the research-to-product transition come from **implicit assumptions**: hidden hardware dependencies, undocumented parameters, unhandled edge cases, and untested failure paths.
- The transition is a deliberate engineering process (hardening, refactoring, testing, instrumenting), not a one-time rewrite or a copy-paste deployment.
- Neither mode is inherently superior. Applying production rigor too early slows discovery, and applying research habits too late creates risk and technical debt.

### The Maturity Spectrum

```mermaid
flowchart LR
    A[Exploratory Script / Notebook] --> B[Reproducible Research Code]
    B --> C[Shared Internal Library / Prototype]
    C --> D[Hardened Component]
    D --> E[Production Code]
    E -. field failures and new requirements .-> B
    E -. new experiments .-> A
```

The dotted edges show that production systems generate new research questions (from field failures, new environments, new tasks), so the flow is cyclical.

| Level | Typical Artifact | Primary Consumer | Failure Consequence |
| --- | --- | --- | --- |
| Exploratory | Notebook, one-off script | The author | Wasted time |
| Reproducible research | Versioned repo with pinned environment | Research team, reviewers | Irreproducible results |
| Shared prototype | Internal package, demo stack | Other engineers | Blocked teammates, failed demo |
| Hardened component | Tested module with interfaces | Integrators | Integration defects |
| Production | Released, monitored, supported software | Operators, customers, robots | Downtime, damage, injury, liability |

### Core Contrast

| Dimension | Research Code | Production Code |
| --- | --- | --- |
| **Primary goal** | Validate ideas quickly, produce results or publications | Deliver dependable behavior across many units and years |
| **Lifespan** | Days to months, often discarded | Years to decades, continuously maintained |
| **Users** | The author or a small team | Operators, customers, other systems |
| **Requirements** | Fluid, discovered during work | Specified, traceable, versioned |
| **Correctness bar** | "Works on my data/robot" | Works across hardware variants, environments, and failure modes |
| **Error handling** | Crash and inspect | Detect, contain, degrade gracefully, recover, report |
| **Configuration** | Hard-coded values, edited in place | Externalized, validated, versioned, auditable |
| **Testing** | Manual runs, spot checks | Automated unit, integration, simulation, HIL, regression suites |
| **Performance focus** | Accuracy or novelty of result | Determinism, latency bounds, resource budgets, cost |
| **Dependencies** | Latest versions, unpinned, experimental forks | Pinned, audited, license-checked, supportable |
| **Documentation** | Comments, memory, lab notebook | Interface specs, runbooks, design records, safety case |
| **Observability** | Print statements, plots | Structured logs, metrics, traces, alerting |
| **Security** | Often ignored | Threat-modeled, least privilege, signed artifacts |
| **Safety** | Supervised operation, e-stop in hand | Designed-in safe states, fault handling, standards compliance |
| **Review process** | Informal or none | Code review, CI gates, release approval |
| **Reproducibility** | Desirable | Mandatory (builds, deployments, results) |

### Characteristics of Research Code

#### Strengths

- **Fast iteration:** minimal ceremony allows many experiments per day.
- **Flexibility:** loosely coupled scripts can be rearranged as understanding evolves.
- **Exploration of unknowns:** appropriate when requirements cannot yet be stated.

#### Typical Weaknesses

- Global mutable state and implicit ordering between scripts.
- Magic numbers and paths (`/home/alice/data/run3`).
- Unpinned dependencies and undocumented environment setup.
- Mixed concerns: data loading, algorithm, visualization, and hardware I/O in one file.
- Non-determinism from unseeded random number generators and uncontrolled parallelism.
- Silent failure or reliance on the operator noticing a crash.
- Assumptions about sensor availability, timing, network, or calibration that are never checked.

**Example: research-style grasp script (Python)**

```python
# grasp_test.py -- works on Alice's bench robot
import numpy as np, cv2, robot_sdk

robot = robot_sdk.connect("192.168.1.42")
img = cv2.imread("/home/alice/tmp/latest.png")
pts = np.load("/home/alice/tmp/cloud.npy")

target = pts[pts[:, 2] > 0.31].mean(axis=0)   # 0.31 found by trial and error
robot.move_to(target[0] - 0.02, target[1], target[2] + 0.1)
robot.close_gripper()
```

Issues: hard-coded IP and paths, no timeout, no validation that `pts` is non-empty (mean of an empty array yields `nan`), unexplained threshold, no frame or unit documentation, no failure path when the grasp misses, and no safety consideration for the motion.

### Characteristics of Production Code

Production code is defined by **explicit contracts and managed risk**:

- **Defined interfaces** with typed inputs and outputs, units, and coordinate frames.
- **Defensive design:** validate inputs, bound resource use, apply timeouts, and handle every expected failure explicitly.
- **Deterministic behavior** where required, especially in control loops and safety functions.
- **Operational readiness:** health checks, structured logs, metrics, diagnostics, and safe restart behavior.
- **Lifecycle support:** versioning, migration paths, deprecation policy, and rollback.

**Example: production-oriented refactor of the same behavior**

```python
from dataclasses import dataclass
from enum import Enum
import logging
import numpy as np

log = logging.getLogger("grasp_planner")

class GraspError(Enum):
    NO_POINTS = "no_points_in_roi"
    UNREACHABLE = "target_outside_workspace"
    PLAN_TIMEOUT = "planning_timeout"

@dataclass(frozen=True)
class GraspConfig:
    min_height_m: float          # ROI lower bound in base_link frame, meters
    approach_offset_m: float
    max_planning_time_s: float
    workspace_min: tuple[float, float, float]
    workspace_max: tuple[float, float, float]

@dataclass(frozen=True)
class GraspResult:
    ok: bool
    pose_base_link: tuple[float, float, float] | None = None
    error: GraspError | None = None

def plan_grasp(cloud_base_link: np.ndarray, cfg: GraspConfig) -> GraspResult:
    """cloud_base_link: Nx3 array, meters, expressed in base_link frame."""
    roi = cloud_base_link[cloud_base_link[:, 2] > cfg.min_height_m]
    if roi.shape[0] == 0:
        log.warning("grasp planning failed", extra={"reason": GraspError.NO_POINTS.value})
        return GraspResult(ok=False, error=GraspError.NO_POINTS)

    target = roi.mean(axis=0)
    lo, hi = np.array(cfg.workspace_min), np.array(cfg.workspace_max)
    if np.any(target < lo) or np.any(target > hi):
        return GraspResult(ok=False, error=GraspError.UNREACHABLE)

    return GraspResult(ok=True, pose_base_link=tuple(target))
```

Improvements: explicit frame and unit contract, externalized and typed configuration, enumerated failure modes, structured logging, no hardware coupling (the planner is pure and therefore unit-testable), and a result type that forces callers to handle failure.

### Robotics-Specific Differences

Robotics and automation add constraints that are less prominent in purely data-oriented software:

#### Physical consequences

A software fault can move a manipulator, drive a vehicle, or release a payload. Production code must define **safe states** (stop, hold, retract, brake) and ensure that a fault or communication loss drives the system toward them. Safety-related functions typically require separation from non-safety code and adherence to applicable standards (for example ISO 13849, IEC 61508, ISO 10218; applicability depends on product type and jurisdiction).

#### Real-time and timing behavior

Control loops often have deadlines (e.g., a 1 kHz servo loop). Research code commonly ignores jitter, garbage collection pauses, and scheduling; production code must bound worst-case execution time where deadlines matter.

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le 1$$

Here $C_i$ is the worst-case execution time and $T_i$ is the period of task $i$; total utilization $U$ must satisfy schedulability constraints for the chosen scheduling policy (the bound of 1 applies to idealized earliest-deadline-first scheduling on a single processor; rate-monotonic scheduling has a tighter bound that depends on $n$).

#### Hardware heterogeneity

Research typically targets one robot. Production must handle multiple hardware revisions, sensor vendors, calibration differences, and firmware versions.

#### Data and models

Machine-learning components introduce additional lifecycle artifacts: training data, model weights, preprocessing code, and evaluation suites. Research notebooks that train a model must become **versioned, reproducible pipelines**, and deployed models require input validation, confidence handling, and fallback behavior when inputs fall outside the training distribution.

#### Environment variability

Lighting, surface reflectivity, dust, network quality, temperature, and human behavior vary in the field. [Inference] The long tail of such conditions is usually the dominant source of failures when moving from lab to deployment.

### Technical Debt and Its Management

Research code accumulates technical debt by design; the engineering question is **when and how to repay it**.

```mermaid
flowchart TD
    A[Research Result Promising?] -->|No| B[Archive with notes and data]
    A -->|Yes| C[Define product requirements and ODD]
    C --> D[Extract core algorithm into a library with tests]
    D --> E[Define interfaces, units, frames, error model]
    E --> F[Add config, logging, metrics, safety handling]
    F --> G[Integrate in simulation and HIL]
    G --> H[Pilot in the field with monitoring]
    H --> I[Release through CI/CD with gates]
```

**Debt triage heuristics**

- Repay debt on code paths that are **safety-relevant, frequently changed, or widely depended upon**.
- Leave stable, isolated, low-risk experimental code untouched until it is promoted.
- Record deliberate shortcuts (e.g., `TODO(owner, ticket)`) so they are visible rather than forgotten.

### Hardening Checklist: From Research to Production

**Correctness and robustness**

- Replace magic numbers with named, documented, validated parameters.
- State units and coordinate frames in types or names (`distance_m`, `pose_base_link`).
- Validate all external inputs (sensor data, network messages, files, user commands).
- Add timeouts, retries with backoff, and watchdogs to every blocking or remote operation.
- Define behavior for every failure: sensor dropout, stale data, NaN or inf values, out-of-range readings, lost connectivity, low battery.

**Architecture**

- Separate pure algorithmic logic from I/O and hardware access (ports-and-adapters or HAL boundaries).
- Remove global mutable state; make dependencies explicit and injectable.
- Isolate safety-critical functions from non-critical code with defined interfaces.

**Testing**

- Unit tests for algorithmic logic, including boundary and degenerate cases (empty point cloud, singular Jacobian, zero-length path).
- Property-based or fuzz tests for parsers and message handlers.
- Simulation-based scenario tests, including recorded field data replay.
- Hardware-in-the-loop tests for timing and driver integration.
- Regression tests added for every field defect.

**Reproducibility and build**

- Pin dependencies (lock files, container digests) and record toolchain versions.
- Deterministic builds in CI; artifacts signed and versioned.
- Seed random number generators where reproducibility matters; document intentional non-determinism.

**Operations**

- Structured logging with severity levels, robot ID, software version, and correlation IDs.
- Metrics and health endpoints; diagnostics that support remote troubleshooting.
- Configuration validated at startup with fail-fast behavior on invalid values.
- Documented runbooks, upgrade and rollback procedures.

**Security and compliance**

- Remove hard-coded credentials; use per-device identity and secret management.
- Audit third-party dependencies for licensing and known vulnerabilities; maintain an SBOM.
- Threat-model network-exposed interfaces (e.g., remote teleoperation, fleet APIs).

### Example: Test Contrast

**Research-style check (manual)**

```python
# Run the script, watch the robot, decide by eye whether it worked.
```

**Production-style automated tests (pytest)**

```python
import numpy as np
import pytest
from grasp_planner import plan_grasp, GraspConfig, GraspError

CFG = GraspConfig(
    min_height_m=0.31,
    approach_offset_m=0.10,
    max_planning_time_s=0.5,
    workspace_min=(0.0, -0.5, 0.0),
    workspace_max=(0.8, 0.5, 0.6),
)

def test_empty_cloud_returns_no_points_error():
    result = plan_grasp(np.empty((0, 3)), CFG)
    assert not result.ok
    assert result.error == GraspError.NO_POINTS

def test_target_outside_workspace_is_rejected():
    cloud = np.array([[2.0, 0.0, 0.4], [2.1, 0.0, 0.4]])
    result = plan_grasp(cloud, CFG)
    assert not result.ok
    assert result.error == GraspError.UNREACHABLE

def test_valid_cloud_returns_centroid_pose():
    cloud = np.array([[0.4, 0.0, 0.40], [0.6, 0.0, 0.40]])
    result = plan_grasp(cloud, CFG)
    assert result.ok
    assert result.pose_base_link == pytest.approx((0.5, 0.0, 0.40))
```

### Organizational and Process Differences

| Aspect | Research Practice | Production Practice |
| --- | --- | --- |
| **Success metric** | Novel result, benchmark score, publication | Uptime, defect rate, mean distance between interventions, cost per task |
| **Roles** | Researchers own everything | Distinct roles: developers, QA, safety, DevOps/SRE, product |
| **Change control** | Edit and rerun | Pull requests, review, CI, staged rollout |
| **Documentation** | Papers, slides | Requirements, ADRs, API docs, safety documentation |
| **Ownership** | Individual | Team with on-call and support obligations |

**Bridging strategies**

- **Embedded engineers:** pair researchers with software engineers early so that interfaces and tests co-evolve with algorithms.
- **Promotion criteria:** define explicit gates for when research code may enter the product codebase.
- **Separate repositories or namespaces:** keep experimental code isolated (`research/`, `experimental/`) with clear rules that production code may not depend on it.
- **Shared tooling:** use the same simulation, logging, and data formats across research and production so results transfer.
- **Rewrite versus refactor:** [Inference] a targeted rewrite of the core algorithm behind a stable interface, validated against the research implementation as a reference oracle, often carries lower risk than incremental cleanup of an entangled prototype; the trade-off depends on code size, test coverage, and team familiarity.

**Reference-oracle pattern**

```python
def test_production_matches_research_reference():
    for sample in load_recorded_samples("regression/grasp_samples.npz"):
        expected = research_reference.plan(sample.cloud)     # frozen, trusted
        actual = plan_grasp(sample.cloud, CFG)               # hardened version
        assert actual.pose_base_link == pytest.approx(expected, abs=1e-3)
```

Freezing the research implementation as an oracle lets the production version be validated against known-good behavior while its structure changes.

### Middleware and Framework Considerations

Many robotics teams use frameworks such as ROS/ROS 2 for research and prototyping. Practices that separate research-grade from production-grade usage include:

- Fixing distribution and dependency versions instead of tracking latest.
- Designing message definitions and QoS settings intentionally (reliability, durability, deadline) rather than relying on defaults.
- Avoiding reliance on discovery behavior or ad-hoc launch files with hard-coded parameters; using composed, parameterized, validated launch configurations.
- Considering real-time capable executors, memory allocation behavior, and process isolation for latency-critical nodes.
- Behavior of framework defaults, scheduling, and transport can vary by version, middleware implementation, and platform, so verify against the documentation and measurements for the specific stack in use.

### Common Anti-Patterns

- **"Demo-ware in production":** shipping the demo branch because it worked at the trade show.
- **Notebook-to-deployment:** exporting a notebook as the deployed service with hidden cell-order dependencies.
- **Configuration by editing source:** each site's setup is a divergent fork.
- **Untracked calibration and model files:** the deployed behavior cannot be reproduced from version control.
- **Testing only the happy path:** failure handling is never exercised until the field.
- **Premature hardening:** applying full production process to unvalidated ideas, slowing learning with no benefit.
- **Big-bang rewrite:** stopping all progress for a long rewrite that later diverges from the evolving research.
- **Dependence on the author:** critical behavior known only to one person.

### Decision Guide: How Much Rigor, and When?

| Question | If Yes | If No |
| --- | --- | --- |
| Can a failure cause physical harm or significant loss? | Apply production and safety rigor now | Lower rigor acceptable |
| Will the code run unattended? | Add fault handling, watchdogs, monitoring | Supervised operation may suffice |
| Will more than one person or unit depend on it? | Define interfaces and tests | Keep lightweight |
| Are requirements still unknown? | Stay in research mode, keep the code disposable | Begin hardening |
| Will it live longer than a few months? | Invest in maintainability | Optimize for speed |

### Conclusion

Research code and production code serve different purposes, and both are legitimate. The engineering skill lies in **recognizing where a piece of software sits on the maturity spectrum, and applying the appropriate level of rigor at the right moment**. In robotics, the physical consequences, hardware heterogeneity, timing constraints, and environmental variability make the transition especially demanding, so it should be planned deliberately: extract the core idea behind a clean interface, make assumptions explicit, automate verification, instrument for observability, and preserve the ability to keep experimenting safely alongside the deployed system.

**Related Topics**

- Technical Debt Management and Refactoring Strategies
- Software-in-the-Loop and Hardware-in-the-Loop Testing
- Hardware Abstraction Layers and Ports-and-Adapters Architecture
- Reproducible Research: Environments, Data Versioning, and Experiment Tracking
- MLOps for Robotics: Model Versioning, Validation, and Deployment
- Functional Safety and Safe-State Design
- Real-Time Systems Design and Scheduling Analysis
- Configuration, Calibration, and Parameter Management
- Continuous Integration and Release Engineering for Embedded Systems
- Observability and Diagnostics for Deployed Robots