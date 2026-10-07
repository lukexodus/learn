## Fleet-Wide Software Deployment Strategies


### Overview

Fleet-wide deployment addresses how software/firmware updates are rolled out safely across many physical robots operating in production, as distinct from CI/CD pipeline design (which governs how a release candidate is built and gated) and build/test infrastructure (which governs the tooling that produces it). At fleet scale, deployment introduces problems absent from single-robot or lab contexts: robots may be geographically distributed, intermittently connected, running heterogeneous hardware/firmware revisions, and mid-task at the moment an update becomes available — so a deployment strategy must manage *when*, *how fast*, and *to which subset* an update propagates, with safe rollback always available.

### Core Deployment Objectives

- **Safety-first gating**: no update reaches a meaningful fraction of the fleet without prior validation on a small, representative subset.
- **Graceful update timing**: robots should not be interrupted mid-task by an update; deployment must respect operational windows.
- **Bounded blast radius**: a defective release should be able to affect only a small, quickly-detected subset of the fleet before rollout halts.
- **Fast, reliable rollback**: reverting to the last-known-good version must be at least as reliable as forward deployment.
- **Heterogeneity tolerance**: the deployment system must track and reason about per-robot hardware revision, firmware version, and installed software version independently, since fleets are rarely uniform.

### Staged Rollout Architecture

```mermaid
flowchart TD
    A[Release Candidate - Passed CI/CD Gates] --> B[Canary Tier: 1-5% of Fleet]
    B --> C[Bake-In Monitoring Window]
    C --> D{Health Signals Nominal?}
    D -- No --> E[Automatic Halt + Rollback]
    D -- Yes --> F[Early Adopter Tier: 10-20%]
    F --> G[Bake-In Monitoring Window]
    G --> H{Health Signals Nominal?}
    H -- No --> E
    H -- Yes --> I[Broad Tier: Remaining Fleet]
    I --> J[Continuous Health Monitoring]
    E --> K[Incident Review]
```

Each tier boundary is a deliberate checkpoint: the canary tier exists purely to catch severe, fleet-impacting defects at minimum cost, while progressively larger tiers catch subtler defects (e.g., ones tied to specific environmental conditions or usage patterns) that only manifest at scale or after longer runtime.

### Deployment Update Mechanisms

**A/B (Dual-Partition) Updates**

The robot maintains two complete, bootable software partitions. An update writes the new image to the inactive partition while the robot continues running on the active one; only after the write completes and passes an integrity check does the bootloader switch the active partition on next boot.

```mermaid
flowchart LR
    A[Partition A - Currently Active] -->|Robot Running Normally| B[Robot Operation Continues]
    C[Update Package] --> D[Write to Partition B - Inactive]
    D --> E{Integrity Check Pass?}
    E -- Yes --> F[Mark Partition B Bootable]
    E -- No --> G[Discard, Remain on Partition A]
    F --> H[Reboot Triggered at Safe Window]
    H --> I[Boot from Partition B]
    I --> J{Boot Health Check Pass?}
    J -- No --> K[Automatic Rollback to Partition A]
    J -- Yes --> L[Partition B Becomes Active]
```

This pattern (commonly implemented via tools such as A/B-partitioned OTA systems, e.g., patterns popularized by Android's A/B seamless updates and analogous embedded update frameworks like Mender or SWUpdate for Linux-based robot compute) provides a near-instantaneous, low-risk rollback: reverting is simply re-selecting the previous partition, rather than re-flashing.

**Delta/Differential Updates**

Rather than transmitting a full software image, only the binary diff between the currently installed version and the target version is transmitted and applied. This substantially reduces bandwidth and update time for fleets with constrained or costly connectivity (e.g., cellular-connected field robots), at the cost of additional complexity in delta generation and application tooling.

**Containerized Application Updates**

For the application layer running atop a more stable OS/firmware base (common in ROS 2-based stacks), updates may be delivered as container image updates rather than full-system reflashing — allowing faster iteration on application logic while treating the underlying OS/real-time layer as a more slowly-changing base.

### Health Monitoring During Rollout

The bake-in window at each tier depends on automated health signal evaluation rather than manual observation at fleet scale:

- **Boot/crash-loop detection**: a robot that fails to reach a healthy running state within a bounded time after update, or that crash-loops, is automatically flagged and rolled back without waiting for the full bake-in window.
- **Behavioral anomaly detection**: statistical comparison of post-update telemetry (task completion rate, unexpected stop/estop events, sensor fault rates, battery/power draw patterns) against a pre-update baseline for the same robot or fleet segment.
- **Watchdog and safety-system integrity**: verifying that safety-critical subsystems (emergency stop response, collision avoidance) report nominal self-test status post-update before advancing rollout tiers, given that a regression here has direct physical safety implications.

$$\Delta_{metric} = \frac{m_{post} - m_{baseline}}{\sigma_{baseline}}$$

A common automated gating approach computes a z-score-like deviation $\Delta_{metric}$ for each monitored metric $m$ against its pre-update baseline distribution, halting rollout automatically if $\Delta_{metric}$ exceeds a defined threshold for a statistically meaningful sample of updated robots — replacing manual dashboard-watching with an automatic circuit breaker.

### Handling Intermittent Connectivity

Field-deployed robots (outdoor, remote, or mobile fleets) cannot be assumed to be continuously reachable, which shapes deployment mechanics:

- **Pull-based update checking**: robots periodically poll a deployment service for available updates rather than relying on a push mechanism that assumes constant connectivity, so an offline robot simply catches up whenever it next reconnects.
- **Resumable transfer**: update payload transfer supports resumption after connectivity interruption rather than restarting from scratch, important for bandwidth-constrained or intermittent links.
- **Deferred safe-window application**: even after a robot receives an update payload, application/reboot is deferred until the robot reports itself in a safe state (not mid-task, sufficient battery margin, stationary if required) rather than applied immediately on receipt.

```mermaid
flowchart TD
    A[Robot Polls Deployment Service] --> B{Update Available?}
    B -- No --> A
    B -- Yes --> C[Download Payload - Resumable]
    C --> D{Robot in Safe State?}
    D -- No --> E[Defer, Re-check Later]
    E --> D
    D -- Yes --> F[Apply Update]
    F --> G[Reboot + Health Check]
```

### Fleet Heterogeneity Management

Production robot fleets frequently accumulate hardware revisions and firmware baselines over time (e.g., sensor suite changes across manufacturing batches). Deployment infrastructure typically maintains a **compatibility matrix** mapping software versions to eligible hardware/firmware revisions, so a rollout automatically excludes robots for which a given release is not applicable, rather than relying on manual exclusion lists. [Inference: the specific mechanism for representing this compatibility matrix — a rules engine, tagged metadata store, or similar — varies by organization; the underlying need to track per-robot eligibility is the general pattern.]

### Rollback Strategy

Rollback must be treated as a first-class, tested deployment path rather than an emergency-only manual procedure:

- **Automated rollback triggers**: health-check failures during or after the boot health check window trigger automatic partition/version reversion without requiring human intervention, minimizing time-to-recovery for the affected robot.
- **Fleet-level rollout halt**: a rollback on a statistically significant number of canary/early-adopter-tier robots automatically halts further tier expansion, preventing a defective release from continuing to propagate while the initial regression is investigated.
- **Rollback testing as part of release validation**: the rollback path itself should be exercised during release testing (not only the forward-update path), since an untested rollback mechanism may itself fail precisely when needed most.

### Common Pitfalls

- **Manual, all-at-once deployment ("big bang" rollout)**: pushing an update to the entire fleet simultaneously removes the bounded-blast-radius property entirely, so a subtle defect can affect the whole fleet before detection.
- **No automated health gating between tiers**: relying on a human to manually review dashboards before advancing rollout tiers introduces delay and inconsistency at fleet scale, and does not scale as fleet size grows.
- **Treating rollback as an afterthought**: an update mechanism designed only for the forward path (e.g., single-partition overwrite with no fallback image) can leave a robot unbootable if an update fails partway, which is a substantially worse outcome than a delayed rollout.
- **Ignoring connectivity constraints in mechanism design**: assuming constant connectivity for push-based updates or non-resumable transfers causes update failures and partial-state robots in field deployments with intermittent network access.

**Related Topics:**

- A/B partition and OTA update frameworks (Mender, SWUpdate, RAUC)
- Statistical anomaly detection for fleet health monitoring
- Delta/differential update generation and bandwidth-constrained deployment
- Compatibility matrix design for heterogeneous hardware fleets
- Safe-state detection and deferred update application logic
- Incident response and post-rollback root cause analysis workflows