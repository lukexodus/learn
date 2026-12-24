## Configuration Management


### Overview

Configuration Management (CM) is the discipline of identifying, controlling, tracking, and auditing the evolving state of a system's artifacts — source code, hardware designs, requirements, build tools, and documentation — throughout its lifecycle. In robotics and automation systems, CM is a prerequisite for reproducibility, safety certification, and coordinated multi-team development, since a certified or fielded system must be traceable to an exact, frozen configuration of every contributing artifact. The governing reference framework is **IEEE 828** (Configuration Management Plans) and, for safety-critical contexts, CM requirements embedded directly within IEC 61508, ISO 26262, and DO-178C.

### The Four Core CM Activities

```mermaid
flowchart TD
    A[Configuration Identification] --> B[Configuration Control]
    B --> C[Configuration Status Accounting]
    C --> D[Configuration Audit]
    D -->|feeds back| A
```

**Key Points:**

- **Configuration Identification**: selecting which artifacts are configuration items (CIs) — source files, compiled binaries, hardware BOMs, calibration data, test suites, third-party dependencies — and assigning each a unique, persistent identifier.
- **Configuration Control**: the formal process (typically a Change Control Board, or CCB) by which proposed changes to a CI are evaluated, approved, and applied.
- **Configuration Status Accounting**: recording and reporting the current and historical state of every CI (what changed, when, why, by whom).
- **Configuration Audit**: verifying that the delivered/deployed system matches its recorded configuration (a **Functional Configuration Audit** verifies behavior against requirements; a **Physical Configuration Audit** verifies the as-built artifact against its documentation).

### Configuration Items in a Robotics System

| CI Category | Examples |
| --- | --- |
| Software | Source repositories, build scripts, container images, firmware binaries |
| Hardware | Mechanical CAD models, PCB schematics, Bill of Materials (BOM) |
| Calibration/Tuning Data | Sensor extrinsics/intrinsics, PID gain sets, kinematic calibration tables |
| Third-party/COTS | Middleware versions (e.g., ROS 2 distribution), OS images, compiler toolchains |
| Requirements & Design | Requirements database baselines, architecture description documents |
| Test Artifacts | Test case suites, test environment configuration, HIL rig setup scripts |

**[Inference]** Calibration and tuning data are frequently underestimated as CIs in robotics practice; because they directly affect safety-relevant behavior (e.g., a force/torque sensor's zero-offset), most certification-aligned CM plans treat them with the same rigor as source code.

### Baselines

A **baseline** is a formally reviewed and agreed-upon configuration that serves as a reference point for further development and as the basis for change control. Common baseline types:

- **Functional baseline** — approved requirements specification
- **Allocated baseline** — approved architecture/design, allocating requirements to subsystems
- **Product baseline** — the as-built/as-coded configuration used for production or certification submission

```mermaid
flowchart LR
    A[Functional Baseline] -->|design| B[Allocated Baseline]
    B -->|implementation| C[Product Baseline]
    C -->|deployed| D[Operational Baseline]
    D -->|change request| E{CCB Review}
    E -->|approved| B
```

### Version Control Strategies for Multi-Repository Robotics Stacks

Robotics monorepos or multi-repo stacks commonly combine software, firmware, and hardware design artifacts with heterogeneous versioning needs:

- **Git submodules / subtrees** — pinning firmware or hardware-description repositories to specific commits within a software monorepo, ensuring a top-level checkout is fully reproducible.
- **Semantic Versioning (SemVer)** for published interfaces (message definitions, service APIs), signaling breaking vs. backward-compatible changes to consuming subsystems.
- **Immutable build artifacts** — compiled firmware images and container images tagged with content-addressable hashes (not just version numbers) to guarantee exact reproducibility.
- **Configuration data versioning** — calibration tables and tuning parameters stored under version control alongside, but distinctly identified from, source code, often with a schema-validated format (e.g., YAML with a defined schema).

### Example: CI Identification Record

```json
{
  "ci_id": "CI-0142",
  "name": "arm_kinematics_calibration.yaml",
  "type": "calibration_data",
  "baseline": "product_baseline_v3.2.0",
  "version": "3.2.0-rc1",
  "content_hash": "sha256:9f2a7c...",
  "owner": "perception_team",
  "approved_by": "CCB-2026-08-22",
  "dependencies": ["CI-0098 (URDF model v2.4)", "CI-0110 (joint encoder driver v1.7)"]
}
```

### Change Control Workflow

```mermaid
flowchart TD
    A[Change Request Submitted] --> B[Impact Analysis]
    B --> C{Safety-Relevant?}
    C -->|Yes| D[Full CCB Review + Safety Case Re-analysis]
    C -->|No| E[Standard CCB Review]
    D --> F{Approved?}
    E --> F
    F -->|Yes| G[Implement + Update Baseline]
    F -->|No| H[Reject / Return for Rework]
    G --> I[Regression Test + Configuration Audit]
```

**Key Points:**

- Impact analysis must trace forward from the changed CI through requirements, architecture, and test artifacts to determine full re-verification scope.
- Safety-relevant changes typically require re-execution of hazard analysis steps and, where certification has already been granted, a formal delta-certification submission.
- CM tooling should enforce that no CI can be modified outside the controlled baseline without triggering the change workflow (e.g., branch protection rules mapped to CCB gates).

### Configuration Status Accounting Metrics

A mature CM process tracks and reports:

- Number of open vs. closed change requests per baseline
- Mean time from change request to CCB disposition
- Percentage of CIs with verified traceability to requirements
- Audit findings (discrepancies between as-built and as-documented configuration) per release cycle

### Common Pitfalls

- **Configuration drift**: field-deployed units patched or recalibrated without corresponding baseline updates, breaking the as-built/as-documented correspondence required for audits.
- **Under-scoped CIs**: treating only source code as a configuration item while leaving calibration data, firmware versions, or build toolchains unversioned, causing "works on my machine" failures during certification testing.
- **Missing dependency pinning**: unpinned third-party or COTS dependencies (OS packages, middleware versions) causing non-reproducible builds across development, staging, and certification environments.
- **CCB bypass under schedule pressure**: informal "hotfix" changes applied outside the change control workflow, which undermines the safety case's assumption that all changes are analyzed for impact.

### SVG: Configuration Item Traceability (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 240">
\<style\>
.box { fill: #eef2f7; stroke: #33475b; stroke-width: 1.5; }
.lbl { font-family: monospace; font-size: 11px; fill: #1a1a1a; }
.arrow { stroke: #33475b; stroke-width: 1.2; marker-end: url(#arrow3); }
.title { font-family: monospace; font-size: 13px; fill: #1a1a1a; font-weight: bold; }
\</style\>
<text x="10" y="20" class="title">Configuration Item Traceability (svg_diagram)</text>
<rect x="10" y="60" width="150" height="40" class="box" />
<text x="20" y="85" class="lbl">Requirement REQ-22</text>
<rect x="290" y="60" width="150" height="40" class="box" />
<text x="300" y="85" class="lbl">Design Element</text>
<rect x="290" y="140" width="150" height="40" class="box" />
<text x="300" y="165" class="lbl">Calibration CI-0142</text>
<rect x="570" y="100" width="150" height="40" class="box" />
<text x="580" y="125" class="lbl">Product Baseline v3.2</text>
<line x1="160" y1="80" x2="285" y2="80" class="arrow" />
<line x1="365" y1="100" x2="365" y2="135" class="arrow" />
<line x1="440" y1="80" x2="565" y2="110" class="arrow" />
<line x1="440" y1="160" x2="565" y2="130" class="arrow" />
</svg>

**Next Steps:**

- Change Control Board (CCB) process design and delegation of authority
- Reproducible build systems (Bazel, Nix) for multi-target robotics stacks
- Delta certification and change-impact analysis workflows
- CM tooling integration with requirements management (DOORS, Polarion, Jama)
- Configuration audit checklists for Functional vs. Physical Configuration Audits