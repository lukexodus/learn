## Over-the-Air Update Strategies for Deployed Robots


### Overview

Over-the-air (OTA) update strategies address how software and firmware updates are delivered to robots after they have left the factory or development environment and are operating in the field — often physically distributed, intermittently connected, and unattended by an engineer who could otherwise manually intervene if an update fails. Unlike server-side deployment, where a failed update can typically be immediately rolled back by an on-call engineer, a robotic OTA update failure can leave a physically remote, potentially unattended machine in a non-functional or, worse, unsafe state — making failure-safe update mechanisms a first-class design requirement rather than an optional refinement.

### Key Points

- The central design requirement is **fail-safe recovery**: an update that fails partway through, or that succeeds but introduces a critical regression, must not leave the robot permanently bricked or unsafe — this typically requires an **A/B (dual-bank) update scheme** or equivalent rollback mechanism.
- **Staged/canary rollout** — updating a small subset of a fleet before wider deployment — mirrors the staged envelope expansion principle from field testing, containing the blast radius of a defective update to a limited number of units.
- OTA updates must account for **connectivity constraints** distinct from data center deployment: intermittent connectivity, bandwidth limits, and the need to resume or gracefully handle interrupted downloads without corrupting the update process.
- Update integrity and authenticity (**cryptographic signing and verification**) are essential given that OTA is a network-facing attack surface — an unauthenticated update mechanism is a direct path for malicious firmware or software to be installed on physically deployed, potentially safety-relevant hardware.

### A/B (Dual-Bank) Update Architecture

```mermaid
flowchart TB
    subgraph Storage["Robot Persistent Storage"]
        BANKA["Bank A
(currently active: v2.3.0)"]
        BANKB["Bank B
(inactive: previous v2.2.0,
or being written with v2.4.0)"]
    end
    BOOTLOADER["Bootloader /
Update Manager"]
    BOOTLOADER -->|"currently boots from"| BANKA

    UPDATE["OTA Update: v2.4.0
downloaded and
written to inactive bank"] --> BANKB
    BANKB --> VERIFY{"Post-update
health check passes?"}
    VERIFY -- "Yes" --> SWITCH["Switch active bank
to B on next boot"]
    VERIFY -- "No" --> REVERT["Remain on Bank A
(v2.3.0) —
update marked failed"]
```

The A/B scheme writes a new version to the currently-inactive storage bank while the robot continues running from the currently-active bank, meaning a failure or interruption during the download/write phase cannot affect the currently-running system at all. Only after the new version is fully written and verified does the bootloader switch which bank is active — and critically, this switch is typically not considered final until the new version has demonstrated a successful post-update health check, at which point the previously-active bank becomes the new inactive bank, available as an immediate rollback target if problems are discovered after the switch.

### Update State Machine

```mermaid
flowchart LR
    IDLE["Idle
(running current version)"] --> DOWNLOADING["Downloading
update package"]
    DOWNLOADING -->|"download fails/
interrupted"| IDLE
    DOWNLOADING -->|"download complete"| VERIFYING["Verifying signature
& integrity"]
    VERIFYING -->|"verification fails"| IDLE
    VERIFYING -->|"verified"| WRITING["Writing to
inactive bank"]
    WRITING -->|"write fails"| IDLE
    WRITING -->|"write complete"| HEALTHCHECK["Boot into new version,
run health check"]
    HEALTHCHECK -->|"health check fails
within timeout"| ROLLBACK["Automatic rollback
to previous bank"]
    HEALTHCHECK -->|"health check passes"| COMMITTED["Update committed
(new version confirmed good)"]
    ROLLBACK --> IDLE
```

The state machine is designed so that every failure transition returns to a known-good state (either the pre-update idle state, or an automatic rollback) rather than leaving the robot in an ambiguous or partially-updated condition — this is the structural mechanism by which "fail-safe" is actually achieved, rather than merely aspired to.

### Example: Post-Update Health Check

**Example** — a health check script run automatically after booting into a newly-applied update, before the update is considered committed:

```python
# post_update_health_check.py
# Run automatically after boot into a newly-written bank, before committing the update.
# Must complete within a bounded timeout; failure or timeout triggers automatic rollback.

import sys
import time

def check_critical_services_running() -> bool:
    """Verifies core robot services (motor control, safety monitor,
    communication stack) have started successfully."""
    required_services = ["motor_control", "safety_monitor", "comms_stack"]
    return all(is_service_active(svc) for svc in required_services)

def check_hardware_communication() -> bool:
    """Verifies communication with critical hardware (motor controllers,
    sensors) is established, not just that software processes are running."""
    return can_bus_responds() and imu_reports_valid_data()

def check_no_crash_loop() -> bool:
    """Verifies the new version is not caught in a rapid restart loop,
    which would indicate an unstable update even if individual checks pass momentarily."""
    return get_restart_count(window_seconds=60) < 3

def run_health_check(timeout_s: float = 30.0) -> bool:
    start = time.monotonic()
    checks = [check_critical_services_running, check_hardware_communication, check_no_crash_loop]

    for check in checks:
        if time.monotonic() - start > timeout_s:
            return False  # timeout -> treated as failure -> triggers rollback
        if not check():
            return False

    return True

if __name__ == "__main__":
    success = run_health_check()
    sys.exit(0 if success else 1)  # non-zero exit signals update manager to roll back
```

A meaningful health check verifies not just that the new software process started (a low bar that a subtly broken update could still clear), but that it successfully established communication with real hardware and is not caught in a restart loop — checks calibrated to catch the specific failure modes an update is most likely to introduce, rather than a superficial "process is running" check alone.

### Staged Rollout Strategy

```mermaid
flowchart LR
    A["New version
ready for rollout"] --> B["Stage 1:
Canary group
(1-5% of fleet)"]
    B --> C{"Canary group
healthy after
monitoring period?"}
    C -- "No" --> HALT["Halt rollout,
investigate,
no further units updated"]
    C -- "Yes" --> D["Stage 2:
Expanded group
(~25% of fleet)"]
    D --> E{"Expanded group
healthy?"}
    E -- "No" --> HALT
    E -- "Yes" --> F["Stage 3:
Full fleet rollout"]
```

This mirrors the staged envelope expansion principle from field testing: rather than deploying a new version to an entire fleet simultaneously, a small canary group absorbs the risk of an undetected defect first, with the rollout halting automatically (or requiring explicit human approval to proceed) if the canary group shows elevated failure rates, unexpected restarts, or degraded operational metrics relative to the fleet's established baseline.

| Rollout Stage | Typical Fleet Percentage | Monitoring Focus |
| --- | --- | --- |
| Canary | 1-5% | Crash rate, health check pass rate, critical error logs |
| Expanded | ~25% | Same metrics at larger scale, plus performance/resource metrics |
| Full fleet | 100% | Continued monitoring; rollback capability retained |

[Unverified] Specific percentage thresholds and monitoring durations for each stage vary by organization, fleet size, and risk tolerance; there is no single universal standard, and the appropriate values depend on factors such as fleet size, the criticality of the deployed application, and how quickly meaningful health signal can be gathered from a small canary group.

### Cryptographic Integrity and Authenticity

**Example** — an update manifest illustrating the signing and verification metadata an update package should carry:

```yaml
# update_manifest_v2.4.0.yaml
update_package:
  version: "2.4.0"
  target_hardware: "compute_module_rev_c"
  image_hash_sha256: "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
  signature: "MEUCIQDx7z...base64-encoded-signature..."
  signing_key_id: "fleet-ota-signing-key-2026"
  size_bytes: 187342912
  min_bootloader_version: "1.4.0"   # rejects update if bootloader is too old to apply it safely
```

The verifying update manager checks the package hash against the manifest's declared hash to confirm integrity (no corruption or tampering during transfer), and separately verifies the cryptographic signature against a trusted public key to confirm authenticity (the package genuinely originates from an authorized source) — these are distinct checks addressing distinct threats: integrity checking catches transmission errors and tampering, while signature verification specifically prevents an attacker from supplying their own unsigned or improperly-signed package even if they can intercept or spoof the update channel.

### Connectivity-Constrained Delivery

- **Resumable/chunked downloads**: given intermittent robot connectivity, update packages are typically downloaded in verifiable chunks that can resume after a connectivity interruption, rather than requiring the entire package to download in a single uninterrupted session.
- **Delta/differential updates**: transmitting only the binary difference between the currently-running version and the new version, rather than the full package, reduces bandwidth consumption — particularly valuable for fleets on metered, cellular, or otherwise bandwidth-constrained connectivity.
- **Scheduling around connectivity and operational windows**: updates are often scheduled during periods of known good connectivity and robot idle time (e.g., overnight charging docks with reliable network access) rather than opportunistically whenever a connection happens to be available, to avoid interrupting an active task or attempting a large download over a poor connection.
- **Local/offline update fallback**: for robots with unreliable connectivity, a fallback mechanism (e.g., a technician manually applying an update via a physical connection during scheduled maintenance) is often retained as a secondary path when OTA delivery proves impractical for a specific unit or environment.

### Version and Fleet State Tracking

```mermaid
flowchart LR
    FLEET_DB["Fleet Management
Database"]
    FLEET_DB --> U1["Unit 001: v2.3.0,
last update: 2026-08-14,
status: healthy"]
    FLEET_DB --> U2["Unit 002: v2.4.0 (canary),
last update: 2026-09-20,
status: monitoring"]
    FLEET_DB --> U3["Unit 003: v2.3.0,
update FAILED, rolled back
to v2.2.0, status: needs attention"]
```

Maintaining an accurate, queryable record of exactly which version each fleet unit is currently running — including failed and rolled-back updates — is what allows a field incident to be correlated with a specific software version (closing the loop with the field-testing-to-regression-corpus feedback practice) and allows an operator to identify which specific units still require an update versus which have already received it, particularly important once a fleet has units at multiple different version states simultaneously during a staged rollout.

### Common Pitfalls

- **No automatic rollback trigger**: an update mechanism that applies a new version but relies on a human noticing something is wrong and manually intervening loses the core safety benefit of the A/B scheme — the health check and automatic rollback should require no human action to protect the robot from a bad update.
- **Health checks that only verify the update process itself, not actual functional behavior**: a health check confirming "the new binary is running" without confirming it can actually communicate with real hardware or perform its core function provides a false sense of safety.
- **Skipping staged rollout for "small" or "urgent" changes**: [Inference] the temptation to push an urgent fix directly to the full fleet, bypassing canary staging, reintroduces exactly the risk staged rollout exists to mitigate — an urgent fix that itself contains a defect can affect the entire fleet simultaneously rather than being caught in a small canary group first, though genuinely time-critical security patches may warrant an explicit, deliberate risk trade-off rather than an automatic exemption from staging.
- **Unauthenticated or unencrypted update channels**: an OTA mechanism without cryptographic signing is a direct attack vector for installing unauthorized software on deployed hardware, a particularly serious concern for robots operating with any degree of physical autonomy or in shared human spaces.
- **Insufficient bootloader/recovery robustness**: if the bootloader or update manager itself can be corrupted by a failed update (rather than the A/B scheme protecting even this layer), a single bad update can brick the device beyond OTA-based recovery, requiring physical technician intervention that defeats much of the purpose of an OTA capability.

### Conclusion

Over-the-air update strategies for deployed robots must treat update failure as an expected, designed-for condition rather than an edge case, because a robotic OTA failure can leave a physically remote, potentially unattended, and potentially safety-relevant machine in a bad state with no engineer immediately available to intervene. An A/B dual-bank architecture with automatic, functionally-meaningful health checks and rollback, combined with staged/canary rollout and cryptographic signing, together form the core mechanisms by which OTA updates can be delivered to a robotic fleet with a level of safety and reliability appropriate to hardware operating unattended in the physical world.

**Related Topics**

- A/B (dual-bank) bootloader design for embedded and robotic systems
- Delta/differential update encoding for bandwidth-constrained fleets
- Cryptographic signing infrastructure and key management for OTA systems
- Canary rollout monitoring metrics and automated halt criteria
- Fleet management systems and version state tracking
- Bootloader robustness and recovery-from-bricking design patterns