## Versioning Firmware, Software, and Configuration Together

### Overview

Robotics and embedded systems rarely fail or succeed based on software alone—behavior emerges from the combination of firmware binary, host-side software stack, and configuration/calibration data (sensor calibration matrices, control gains, URDF/kinematic parameters). Versioning these independently, using disconnected schemes, creates a reproducibility gap: a bug report referencing "software v2.3" is meaningless without knowing which firmware and configuration were active at the time. This topic addresses strategies for versioning these three artifact classes as a coherent, traceable unit.

### The Three Artifact Classes

- **Firmware**: compiled binary running on microcontrollers/real-time cores (motor controllers, sensor boards, safety PLCs).
- **Software**: host-side stack (ROS/ROS 2 nodes, perception pipelines, planners, orchestration services) typically running on Linux-class compute.
- **Configuration**: calibration data, control-loop gains (PID/LQR parameters), URDF/SDF kinematic descriptions, sensor extrinsics/intrinsics, network topology configs.

Each evolves at a different cadence—firmware changes are infrequent and high-risk; software changes frequently; configuration/calibration may change per-unit (per physical robot) rather than per-release.

### Why Independent Versioning Fails

**Key Points**

- A software version bump alone doesn't indicate whether a corresponding firmware protocol change is required—leads to silent incompatibility (host sends a command firmware doesn't recognize, or interprets differently).
- Calibration data is often per-device, so a global config version number doesn't capture "which specific robot's calibration was this."
- Rollback of a single component (e.g., reverting software after a regression) can leave firmware/config in an incompatible state if not versioned as a set.

### Strategy 1: Composite Version Identifier (Bundle Versioning)

Define a **bundle** or **release manifest** version that pins exact versions of all three components together, rather than relying on independent semver strings to imply compatibility.

**Example manifest (`release-manifest.yaml`)**

```yaml
bundle_version: "3.4.0"
components:
  firmware:
    motor_controller: "fw-2.4.1"
    safety_plc: "fw-1.9.0"
  software:
    ros_stack: "sw-3.4.0"
    perception: "sw-3.4.0"
  configuration:
    calibration_schema: "cal-schema-v5"
    default_gains_profile: "gains-2024-03-A"
  hardware_compatibility:
    - "RevB"
    - "RevC"
```

This manifest becomes the unit of release, testing, and rollback—not the individual component versions. CI/CD pipelines validate the manifest as a whole against the HIL test matrix before it is tagged as a known-good bundle.

### Strategy 2: Semantic Versioning with Explicit Compatibility Contracts

Where components must be releasable somewhat independently (e.g., a software hotfix that doesn't require a firmware change), use semantic versioning per component *plus* an explicit compatibility declaration, often expressed as a protocol/API version distinct from the release version.

- **Protocol version**: an integer or semver string embedded in the firmware and checked at connection time by the host software (e.g., a handshake message exchanging `protocol_version=7`).
- **Release version**: the human-facing semver (e.g., `2.4.1`) which may bump on internal refactors without changing the protocol.

```mermaid
sequenceDiagram
    participant Host as Host Software
    participant FW as Firmware
    Host->>FW: Connect + query protocol_version
    FW-->>Host: protocol_version=7, fw_release=2.4.1
    Host->>Host: Compare against supported_protocol_range
    alt Compatible
        Host->>FW: Proceed with normal operation
    else Incompatible
        Host->>Host: Refuse to arm actuators, log error
    end
```

This decouples "did anything change" (release version) from "is this safe to talk to" (protocol version), avoiding unnecessary hard-failures on cosmetic firmware updates while still catching genuine incompatibilities.

### Strategy 3: Configuration as Versioned, Schema-Checked Data

Configuration/calibration data should be treated as a first-class versioned artifact, not an afterthought:

- Store calibration files in version control (or a dedicated data-versioning tool like DVC) alongside a **schema version** field, so a config loader can detect and reject/migrate stale formats rather than silently misinterpreting fields.
- Tag per-device calibration data with the device serial number and the calibration procedure version used to produce it (calibration procedures themselves evolve).

**Example config header**

```yaml
config_schema_version: 5
device_serial: "RBT-0042"
calibrated_with_procedure: "calib-proc-v3"
calibration_timestamp: "2024-06-01T14:32:00Z"
imu_extrinsics:
  translation: [0.021, -0.004, 0.087]
  rotation_quat: [0.0, 0.0, 0.0, 1.0]
```

**Key Points**

- A schema version mismatch should fail loudly at load time, not degrade silently into using wrong-length arrays or defaulted fields.
- Per-device calibration should never be committed to the same version-control history as shared software/firmware source without clear separation (typically a separate repo or LFS-tracked data directory), since calibration data changes per-unit and per-recalibration event, not per-release.

### Traceability Across the Triad

A robust versioning approach makes it possible to answer, for any deployed robot at any point in time: *exactly which firmware, software, and configuration combination was active*. This is commonly achieved via:

- **Runtime version reporting**: the robot's diagnostic/telemetry system reports the full bundle manifest (or equivalent) on startup and logs it with every fault/incident report.
- **Immutable build provenance**: each software/firmware build embeds its exact source commit SHA (e.g., via `git describe` baked into the binary at build time), so a deployed binary can always be traced back to the exact commit, even if the semver tag was reused or ambiguous.

**Example: embedding build provenance**

```c
// Auto-generated at build time
#define FW_GIT_SHA "a3f9c21"
#define FW_BUILD_TIMESTAMP "2024-06-01T09:15:00Z"
#define FW_BUNDLE_VERSION "3.4.0"
```

### CI/CD Implications

- The CI pipeline should build and test the **bundle as a unit**: a software change triggers HIL tests against the currently-pinned firmware and configuration schema, not software-only unit tests.
- Release tagging should be atomic across the repositories/artifacts involved—typically automated via a release orchestration script that tags software repo, firmware repo, and config schema simultaneously, then generates the bundle manifest.
- Rollback procedures should restore the *entire bundle* to a previously known-good manifest, not just the software component, to avoid partial-rollback incompatibility.

### Common Anti-Patterns

- **Independent semver drift**: software and firmware repos each incrementing their own version numbers with no shared reference point, forcing engineers to maintain a manual "compatibility spreadsheet" that quickly goes stale.
- **Configuration treated as mutable runtime state rather than versioned data**: calibration values edited directly on the robot without being checked back into any version-controlled record, making field issues impossible to reproduce later.
- **No protocol version check at connection time**: assuming firmware and software will always be updated in lockstep, which breaks down the moment a partial deployment or field-replaceable unit swap occurs.

**Conclusion**

Versioning firmware, software, and configuration as an interconnected bundle—rather than as three independently-evolving artifacts—is what makes a hardware-coupled system's behavior reproducible and auditable. The core techniques are: a composite bundle/manifest version pinning exact component versions together, a separate protocol-compatibility contract for cases requiring independent component releases, schema-versioned and per-device-tagged configuration data, and build provenance embedding to trace any deployed binary back to its exact source state. [Inference] The specific tooling choice (custom manifest vs. a dedicated release-orchestration platform) is generally driven by fleet size and deployment frequency rather than by a single universally-preferred approach.

**Related Topics**

- Branching Strategies for Hardware-Coupled Codebases
- Protocol versioning and backward-compatible message design (e.g., in ROS 2 IDL/DDS)
- Data versioning tools (DVC) for calibration and sensor datasets
- Build provenance and reproducible builds (`git describe`, SBOM generation)
- Over-the-air (OTA) update strategies for fleets with heterogeneous firmware/config states
- Fleet-wide configuration drift detection and telemetry-based version auditing