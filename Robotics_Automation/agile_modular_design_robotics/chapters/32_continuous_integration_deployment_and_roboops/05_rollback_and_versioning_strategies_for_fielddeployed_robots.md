## Rollback and Versioning Strategies for Field-Deployed Robots


### Overview

Rollback and versioning strategy is the discipline of ensuring that any software or firmware state ever running on a field-deployed robot can be precisely identified, reproduced, and reverted to — treating "what version is running where, and what can it be reverted to" as a first-class engineering concern rather than an incidental byproduct of deployment. Where fleet-wide deployment strategy addresses *how updates roll out forward*, and RoboOps addresses *ongoing operational response*, this topic addresses the specific mechanics of version identity, compatibility tracking, and safe reversion that underpin both.

### Why Versioning Is Harder for Robots Than Pure Software

A robot's "version" is not a single scalar but a composite of independently-evolving layers: bootloader, real-time firmware, OS/kernel, middleware (e.g., a ROS 2 distribution), application software, and calibration/configuration data. A rollback that reverts application software but leaves an incompatible configuration schema in place can leave the robot in a state worse than either the old or new version alone — a failure mode with no direct analog in typical stateless web service rollback.

```mermaid
flowchart TD
    A[Robot Version Identity] --> B[Bootloader Version]
    A --> C[Real-Time Firmware Version]
    A --> D[OS/Kernel Version]
    A --> E[Middleware Version - e.g. ROS 2 Distro]
    A --> F[Application Software Version]
    A --> G[Calibration/Config Schema Version]
```

### Composite Version Identity

A robust versioning scheme tracks each layer's version independently but validates their combination as a whole, rather than assuming any single version number captures system state:

```yaml
# Example: composite version manifest recorded per deployment
robot_id: batac-fleet-0042
deployed_at: "2026-09-28T04:12:00Z"
versions:
  bootloader: "2.3.1"
  firmware: "firmware-rt-1.8.0"
  os_image: "os-base-2026.08"
  middleware: "ros2-humble-patched-14"
  application: "app-v3.12.4"
  calibration_schema: "calib-schema-v5"
compatibility_hash: "a1b2c3d4"
```

The `compatibility_hash` is typically computed from the full combination of layer versions and checked against a known-valid compatibility matrix before allowing deployment or rollback to that combination — preventing, for example, an application rollback that silently pairs with an incompatible calibration schema.

### Rollback Granularity Models

**Full-System Snapshot Rollback**

The entire software/firmware image (all layers as a single bundle) is versioned and deployed atomically via the A/B partition mechanism described under fleet-wide deployment strategy. Rollback reverts to the previous full snapshot in one operation, guaranteeing internal consistency across all layers at the cost of coarser granularity (a fix to one layer requires redeploying the full bundle).

**Layered/Independent Rollback**

Each layer (application, middleware, firmware) can in principle be rolled back independently, offering finer-grained control (e.g., reverting only application software without touching firmware) at the cost of needing an explicit compatibility matrix to prevent invalid layer combinations.

```mermaid
flowchart LR
    A[Rollback Request] --> B{Granularity Model}
    B -- Full Snapshot --> C[Revert Entire Bundle to Prior Version]
    B -- Layered --> D[Identify Target Layer]
    D --> E[Check Compatibility Matrix]
    E --> F{Valid Combination?}
    F -- Yes --> G[Revert Target Layer Only]
    F -- No --> H[Reject: Escalate to Full Snapshot Rollback]
```

Most mature robotics fleets adopt full-snapshot rollback as the default safety-guaranteed path, with layered rollback reserved for cases where the compatibility matrix has been explicitly validated for the specific layer combination in question. [Inference: this default reflects a general risk-aversion pattern in safety-relevant deployment rather than a universal standard — some organizations may favor layered rollback for faster iteration where compatibility is well-understood.]

### Configuration and Calibration Versioning

Configuration data (sensor calibration parameters, control gains, site-specific map data) evolves on a different cadence from software and must be versioned and rolled back in lockstep with compatible software versions:

- **Schema versioning**: configuration/calibration data carries an explicit schema version, and software validates that schema version against its own expected range at startup, refusing to boot (or falling back to a safe default) rather than silently misinterpreting incompatible configuration data.
- **Calibration data is rarely safely "rolled back"**: unlike software, calibration data (e.g., a freshly computed sensor extrinsic calibration) often reflects the robot's *current physical state* rather than a version-controlled artifact that can be reverted; rollback strategy must distinguish between configuration that is safe to revert (feature flags, tunable parameters) and state that must be preserved or re-derived regardless of software version changes.

$$V_{valid} = \{ (s, m, c) \mid \text{compat}(s, m, c) = \text{true} \}$$

Here $V_{valid}$ is the set of valid (software, middleware, calibration-schema) triples per the compatibility matrix; a rollback operation is only permitted to transition to a triple within $V_{valid}$, which is the formal statement of the constraint the compatibility check above enforces.

### Rollback Triggering Mechanisms

- **Boot health check failure**: if a robot fails to reach a defined healthy state within a bounded time window after applying an update, the bootloader automatically reverts to the previous known-good partition without requiring network connectivity or human intervention — critical for robots that may be offline at the moment of failure.
- **Runtime anomaly-triggered rollback**: sustained post-update anomalies detected by the fleet health monitoring described under fleet-wide deployment strategy can trigger a remote-commanded rollback even after a robot successfully booted, for defects that manifest only during extended operation rather than at boot time.
- **Manual operator-initiated rollback**: a RoboOps engineer can explicitly command rollback for a specific robot or fleet segment during incident response, typically to a specific prior version identified by its composite version identity rather than merely "the previous version," since a fleet may have multiple valid prior baselines in flight across different rollout tiers.

### Version History and Retention

- **Bounded rollback depth**: fleets typically retain a limited number of prior known-good versions per robot (often just the immediately prior version, sometimes one or two versions back) given onboard storage constraints, rather than unbounded history — this is a deliberate storage/safety tradeoff rather than an oversight.
- **Fleet-wide version inventory**: a central deployment service maintains an authoritative record of which composite version is running on every robot at all times, enabling both targeted rollback (e.g., "roll back only robots on version X") and rapid impact assessment when a defect is discovered ("how many robots are currently on the affected version?").
- **Version deprecation policy**: versions are formally marked as deprecated once no longer a valid rollback target (e.g., because a subsequent security fix makes reverting unsafe), preventing rollback logic from reverting to a version that is technically present in history but should not be re-activated.

```mermaid
flowchart TD
    A[Fleet Version Inventory Service] --> B[Per-Robot Current Version]
    A --> C[Per-Robot Rollback-Eligible Prior Versions]
    A --> D[Fleet-Wide Deprecated Version List]
    E[Rollback Request for Robot X] --> F{Target Version in Eligible Set?}
    F -- Yes --> G[Execute Rollback]
    F -- No, Deprecated --> H[Reject, Escalate to Next Valid Version]
```

### Common Pitfalls

- **Single scalar version number masking multi-layer state**: treating "app version" as the sole version identifier hides incompatibilities introduced by firmware, middleware, or calibration schema drift, producing rollback failures that appear inexplicable without full composite version tracking.
- **Rolling back software without considering calibration/config compatibility**: reverting application code while leaving newer-schema configuration in place can produce silent misbehavior rather than a clean failure, which is often more dangerous than an outright crash.
- **Unbounded rollback depth without deprecation enforcement**: allowing rollback to arbitrarily old versions, including ones later found to have safety-relevant defects, reintroduces previously-fixed issues if deprecation is not actively enforced at rollback time.
- **No boot-time health check gating the rollback trigger**: relying solely on network-connected remote monitoring to detect the need for rollback fails precisely for robots that lose connectivity as a symptom of the same underlying fault — the automatic local boot health check exists specifically to cover this case.

**Related Topics:**

- A/B partition update mechanisms and boot health check design
- Compatibility matrix modeling across software/firmware/middleware/calibration layers
- Configuration schema versioning and safe-default fallback behavior
- Fleet-wide version inventory services and targeted rollback tooling
- Version deprecation policy and security-driven rollback restrictions
- Calibration data lifecycle management distinct from software version control