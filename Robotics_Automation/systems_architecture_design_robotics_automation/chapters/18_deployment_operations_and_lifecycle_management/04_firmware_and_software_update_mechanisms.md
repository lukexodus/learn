## Firmware and Software Update Mechanisms


### Overview

Firmware and software update mechanisms are the technical infrastructure and processes by which a deployed robotic or automation system's software is safely modified after initial deployment — whether to fix defects, patch vulnerabilities, or deliver new capability. For fielded systems, especially those operating autonomously or in safety-relevant roles, update mechanisms must guarantee that a failed or interrupted update never leaves the system in an unsafe or unrecoverable state, a requirement that shapes nearly every design decision in this domain.

### Update Mechanism Architecture

```mermaid
flowchart TD
    A[Update Package Built & Signed] --> B[Update Distribution Server]
    B --> C{Connectivity Available?}
    C -->|Yes| D[Unit Downloads Update]
    C -->|No| E[Update Queued, Retry on Reconnect]
    D --> F[Signature/Integrity Verification]
    F -->|Valid| G[Staged Installation]
    F -->|Invalid| H[Reject + Alert]
    G --> I[Boot into New Version]
    I --> J{Health Check Pass?}
    J -->|Yes| K[Commit as Active Version]
    J -->|No| L[Automatic Rollback]
```

**Key Points:**

- **Signature/integrity verification** ensures the update package originates from a trusted source and has not been corrupted or tampered with in transit, typically via cryptographic signing (e.g., a private key held by the release pipeline, verified against a public key embedded in the device's secure boot chain).
- **Staged installation** writes the new version to an inactive partition or slot rather than overwriting the running system, so that a failure during installation cannot corrupt the currently operational software.
- **Automatic rollback** is the safety-critical capability that reverts to the previous known-good version if the new version fails a post-boot health check — this is the single most important property distinguishing a robust update mechanism from a fragile one.

### A/B (Dual-Bank) Update Pattern

The dominant pattern for update safety in embedded and robotics systems is maintaining two complete, bootable software images (banks A and B):

```mermaid
flowchart LR
    A[Bank A: Active v4.2.0] -->|update applied to inactive bank| B[Bank B: Staged v4.3.0]
    B -->|reboot, boot attempt| C{Health Check}
    C -->|Pass| D[Bank B becomes Active; Bank A becomes fallback]
    C -->|Fail| E[Boot loader reverts to Bank A]
```

**Key Points:**

- The currently running bank is never modified directly; the update is written entirely to the inactive bank, so an interrupted update (power loss, communication failure) leaves the active bank untouched and bootable.
- A **boot counter** or **health-check attestation** mechanism determines whether the newly booted bank is considered successful; a bounded number of failed boot attempts (or an explicit health-check failure signal from the application layer) triggers automatic reversion to the previous bank.
- This pattern trades double the persistent storage requirement for a strong safety guarantee against bricking — considered a standard and justified trade-off in most fielded robotics and embedded systems.

### Update Package Structure

```json
{
  "package_id": "firmware-update-v4.3.0",
  "target_component": "arm_controller",
  "compatible_hardware_revisions": ["CTRL-PCB-v2.2", "CTRL-PCB-v2.3"],
  "min_current_version": "4.0.0",
  "signature": "base64-encoded-signature...",
  "signing_key_id": "release-key-2026-Q3",
  "payload_hash": "sha256:e91a2f...",
  "size_bytes": 18874368,
  "rollback_supported": true,
  "requires_reboot": true,
  "release_notes_ref": "CHANGELOG-4.3.0.md"
}
```

**Key Points:**

- `compatible_hardware_revisions` and `min_current_version` fields guard against applying an update to hardware or a software baseline it was not validated against — a critical check given that fielded fleets often contain multiple hardware revisions simultaneously.
- `payload_hash` provides an independent integrity check distinct from the cryptographic signature, allowing corruption detection even before signature verification completes.

### Safety-Relevant Update Constraints

For updates touching safety-relevant software (e.g., a safety controller, motion limit enforcement), additional constraints typically apply beyond the general update mechanism:

- **Update inhibition during active operation**: safety-relevant updates are often gated to occur only when the unit is in a defined safe state (stopped, in a maintenance mode, human-confirmed clear of hazard zones), not silently applied mid-task.
- **Re-verification requirement**: per the certification and change-control processes (see Configuration Management and Certification Processes), an update to safety-relevant code triggers a change-impact analysis and, where the change is significant, a delta-certification submission before fleet-wide deployment is authorized.
- **Explicit safety-relevant version tracking**: the deployed version of safety-relevant components should be independently queryable and auditable, distinct from general application software versioning, supporting incident investigation and certification audit.

### Staged Fleet Rollout

```mermaid
flowchart TD
    A[Update Validated in Test Environment] --> B[Canary Deployment: 1-5% of fleet]
    B --> C{Telemetry Nominal for Soak Period?}
    C -->|Yes| D[Expand to 25% of fleet]
    C -->|No| E[Halt Rollout + Auto-Rollback Canary Units]
    D --> F{Telemetry Nominal?}
    F -->|Yes| G[Full Fleet Rollout]
    F -->|No| E
```

**Key Points:**

- A **soak period** — a defined observation window at each rollout stage before proceeding — allows latent defects (that a health check alone would not catch) to surface under real operating conditions before wider exposure.
- Rollout stage criteria should be defined against objective telemetry thresholds (fault rate, performance regression metrics) rather than solely on the absence of user-reported issues, ensuring the decision is data-driven and repeatable.
- Coordinating this staged rollout is typically a responsibility of the fleet management system's update orchestration layer, which tracks per-unit version state and rollout stage membership.

### Update Verification Levels

| Level | What is Checked | When |
| --- | --- | --- |
| Package integrity | Hash/signature match | Before installation |
| Boot success | New image boots and reaches operational state | Immediately post-reboot |
| Functional health check | Core subsystems (sensors, actuators, safety controller) report nominal | Within seconds to minutes post-boot |
| Operational soak validation | Task performance, fault rate over an extended window | Hours to days post-deployment |

### Common Pitfalls

- **Single-bank updates without rollback**: overwriting the only bootable image in place, where any interruption (power loss mid-write) can permanently brick the unit — a design that should be avoided in any fielded robotics system.
- **Insufficient health-check scope**: a post-update health check that verifies the system boots but does not exercise safety-relevant functions, allowing a defective update affecting those functions to be silently committed as the active version.
- **Simultaneous fleet-wide push**: bypassing staged rollout, so a defect not caught in pre-release testing affects the entire fleet at once rather than a bounded canary subset.
- **Missing hardware-revision compatibility checks**: applying an update validated only against one hardware revision to units with a different, incompatible revision, common in fleets with multiple hardware generations deployed concurrently.
- **Update bypassing change control**: applying safety-relevant updates without routing through the same Change Control Board and safety re-analysis process required for any other safety-relevant configuration change, undermining the certification basis for the fielded system.

### SVG: A/B Update Safety Mechanism (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
\<style\>
.box { fill: #eef2f7; stroke: #33475b; stroke-width: 1.5; }
.active { fill: #ddf0dd; stroke: #2f7a2f; stroke-width: 1.5; }
.staged { fill: #fdf3d8; stroke: #8a6d1a; stroke-width: 1.5; }
.lbl { font-family: monospace; font-size: 11px; fill: #1a1a1a; }
.arrow { stroke: #33475b; stroke-width: 1.2; marker-end: url(#arrow9); }
.title { font-family: monospace; font-size: 13px; fill: #1a1a1a; font-weight: bold; }
\</style\>
<text x="10" y="20" class="title">A/B Update Safety Mechanism (svg_diagram)</text>
<rect x="60" y="60" width="200" height="60" class="active" />
<text x="75" y="85" class="lbl">Bank A: v4.2.0</text>
<text x="75" y="102" class="lbl">(Active, Running)</text>
<rect x="440" y="60" width="200" height="60" class="staged" />
<text x="455" y="85" class="lbl">Bank B: v4.3.0</text>
<text x="455" y="102" class="lbl">(Staged, Not Yet Booted)</text>
<line x1="260" y1="90" x2="435" y2="90" class="arrow" />
<text x="290" y="80" class="lbl">Write update</text>
<rect x="250" y="170" width="200" height="60" class="box" />
<text x="265" y="195" class="lbl">Health Check on Reboot</text>
<text x="265" y="212" class="lbl">Pass -&gt; commit / Fail -&gt; revert</text>
<line x1="540" y1="120" x2="380" y2="165" class="arrow" />
</svg>

**Next Steps:**

- Secure boot chains and cryptographic signing pipelines for firmware
- A/B partition scheme implementation on embedded Linux (e.g., Mender, RAUC, SWUpdate)
- Update orchestration and staged rollout tooling in fleet management systems
- Delta-certification triggers for safety-relevant software updates
- Health-check design for post-update functional verification