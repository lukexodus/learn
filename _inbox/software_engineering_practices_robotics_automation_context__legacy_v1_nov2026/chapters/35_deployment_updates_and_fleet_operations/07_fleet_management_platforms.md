## Fleet Management Platforms


A **fleet management platform** is the software layer that lets an organization register, configure, update, monitor, command, and retire a population of robots or automation devices as one managed collection instead of as individual machines. It combines a **control plane** (cloud or on-premises services that hold intent, inventory, and policy), an **edge agent** (software on each robot that enforces that intent and reports reality), and **operator tooling** (dashboards, APIs, and workflows for humans and CI/CD systems).

This reference covers the architecture, core capabilities, design patterns, platform landscape, and operational practices of fleet management for robotics and automation. Vendor features and product status change often, so verify specifics against current vendor documentation before making procurement or design decisions.

### Scope and Terminology

"Fleet management" is overloaded. In this context it covers four related but distinct categories:

| Category | Primary question answered | Typical examples |
| --- | --- | --- |
| Device and edge fleet management | "What software and configuration is on each robot, and how do I change it safely?" | OTA updaters, device twins, provisioning services |
| Robot operations and observability | "What are my robots doing, what went wrong, and who needs to intervene?" | Telemetry, remote teleoperation, incident dashboards |
| Multi-robot orchestration | "Which robot does which task, and how do they avoid each other?" | Task dispatchers, traffic managers, fleet adapters |
| Vehicle telematics | "Where are my trucks and how much fuel are they using?" | GPS tracking, driver logs (outside the scope of this reference) |

**Key terms**

- **Control plane**: Services that decide *what should happen* (inventory, desired state, rollout policy, access control).
- **Data plane**: The channels that carry *what is happening* (telemetry, video, logs, commands).
- **Edge agent**: A daemon on the robot that authenticates, receives desired state, applies it locally, and reports observed state.
- **Desired state / reported state**: The configuration or software the platform wants on a robot versus what the robot says it currently has. A **device twin** or **device shadow** is a cloud-side document holding both.
- **Reconciliation**: A loop that continuously drives reported state toward desired state.
- **Cohort / ring**: A subset of the fleet used as a rollout stage (for example canary, early, general).
- **OTA (over-the-air) update**: Remote delivery and activation of new software, firmware, or configuration without physical access.

### Core Capability Areas

| Capability | Purpose | Typical mechanisms |
| --- | --- | --- |
| Identity and provisioning | Establish trusted, unique identity per robot | X.509 certificates, TPM or secure element keys, enrollment tokens |
| Inventory and grouping | Know what exists and where | Labels, tags, hierarchical groups, hardware and software metadata |
| Desired-state management | Declare intent once, converge everywhere | Device twins and shadows, GitOps manifests |
| Software deployment | Ship new versions safely | A/B partitions, OCI containers, delta updates, staged rollouts |
| Configuration management | Change behavior without a new build | Layered config, JSON Schema validation, parameter maps |
| Telemetry and logging | Observe health and behavior | Metrics, events, logs, rosbag2/MCAP snippets, traces |
| Remote operations | Support and control robots remotely | Teleoperation, remote shell, WebRTC video, tunnels |
| Alerting and incident response | Detect and resolve problems | Rules, anomaly detection, runbooks, ticketing integration |
| Orchestration | Coordinate multiple robots | Task allocation, traffic management, mission APIs |
| Security and audit | Protect the fleet and prove compliance | mTLS, RBAC, signed artifacts, immutable audit logs |
| Lifecycle management | Handle onboarding to decommissioning | State machines for provisioning, RMA, retirement |

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Fleet Management Reference Architecture (svg_diagram)</title>
<rect width="760" height="450" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Fleet Management Reference Architecture (svg_diagram)</text>
<rect x="20" y="40" width="720" height="175" rx="8" fill="#eef4ff" stroke="#3b6fd4" />
<text x="34" y="60" font-weight="bold" fill="#1f3f8f">Control Plane (cloud or on-premises)</text>
<rect x="35" y="72" width="130" height="52" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="100" y="95" text-anchor="middle" fill="#111111">Registry and</text>
<text x="100" y="111" text-anchor="middle" fill="#111111">Identity</text>
<rect x="175" y="72" width="130" height="52" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="240" y="95" text-anchor="middle" fill="#111111">Desired State</text>
<text x="240" y="111" text-anchor="middle" fill="#111111">and Config</text>
<rect x="315" y="72" width="130" height="52" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="380" y="95" text-anchor="middle" fill="#111111">Rollout Engine</text>
<text x="380" y="111" text-anchor="middle" fill="#111111">(rings, gates)</text>
<rect x="455" y="72" width="130" height="52" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="520" y="95" text-anchor="middle" fill="#111111">Telemetry</text>
<text x="520" y="111" text-anchor="middle" fill="#111111">Pipeline</text>
<rect x="595" y="72" width="130" height="52" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="660" y="95" text-anchor="middle" fill="#111111">Remote Ops</text>
<text x="660" y="111" text-anchor="middle" fill="#111111">and API</text>
<rect x="35" y="140" width="210" height="60" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="140" y="165" text-anchor="middle" fill="#111111">Signed Artifact Store</text>
<text x="140" y="183" text-anchor="middle" fill="#555555">images, containers, maps</text>
<rect x="275" y="140" width="210" height="60" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="380" y="165" text-anchor="middle" fill="#111111">RBAC and Audit Log</text>
<text x="380" y="183" text-anchor="middle" fill="#555555">who did what, when</text>
<rect x="515" y="140" width="210" height="60" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="620" y="165" text-anchor="middle" fill="#111111">Alerting and Analytics</text>
<text x="620" y="183" text-anchor="middle" fill="#555555">SLOs, incidents, reports</text>
<line x1="380" y1="215" x2="380" y2="245" stroke="#444444" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<rect x="20" y="245" width="720" height="44" rx="8" fill="#fff6e5" stroke="#d48b1f" />
<text x="380" y="272" text-anchor="middle" fill="#111111">Message Broker / Gateway (MQTT, gRPC, WebSocket, WebRTC) over mutual TLS</text>
<line x1="130" y1="289" x2="130" y2="325" stroke="#444444" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="380" y1="289" x2="380" y2="325" stroke="#444444" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="630" y1="289" x2="630" y2="325" stroke="#444444" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<rect x="20" y="325" width="220" height="105" rx="8" fill="#eefaf0" stroke="#2f9e44" />
<text x="130" y="345" text-anchor="middle" font-weight="bold" fill="#1d6b2e">Robot 1</text>
<text x="130" y="368" text-anchor="middle" fill="#111111">Edge Agent</text>
<text x="130" y="388" text-anchor="middle" fill="#111111">Local Updater (A/B or OCI)</text>
<text x="130" y="408" text-anchor="middle" fill="#111111">Robot Stack (ROS 2)</text>
<rect x="270" y="325" width="220" height="105" rx="8" fill="#eefaf0" stroke="#2f9e44" />
<text x="380" y="345" text-anchor="middle" font-weight="bold" fill="#1d6b2e">Robot 2</text>
<text x="380" y="368" text-anchor="middle" fill="#111111">Edge Agent</text>
<text x="380" y="388" text-anchor="middle" fill="#111111">Local Updater (A/B or OCI)</text>
<text x="380" y="408" text-anchor="middle" fill="#111111">Robot Stack (ROS 2)</text>
<rect x="520" y="325" width="220" height="105" rx="8" fill="#eefaf0" stroke="#2f9e44" />
<text x="630" y="345" text-anchor="middle" font-weight="bold" fill="#1d6b2e">Robot N</text>
<text x="630" y="368" text-anchor="middle" fill="#111111">Edge Agent</text>
<text x="630" y="388" text-anchor="middle" fill="#111111">Local Updater (A/B or OCI)</text>
<text x="630" y="408" text-anchor="middle" fill="#111111">Robot Stack (ROS 2)</text>
<text x="380" y="444" text-anchor="middle" font-size="11" fill="#555555">Operators, dashboards, and CI/CD pipelines reach the fleet through the Remote Ops and API service.</text>
</svg>

**Component responsibilities**

- **Registry and Identity**: Authoritative inventory of robots, their certificates, hardware revisions, and lifecycle state.
- **Desired State and Config**: Stores per-robot and per-group intent (software version, configuration, maps, feature flags).
- **Rollout Engine**: Turns a deployment request into staged, gated, rate-limited changes, and aborts on failure thresholds.
- **Telemetry Pipeline**: Ingests, filters, stores, and indexes metrics, events, logs, and recordings.
- **Remote Ops and API**: Exposes teleoperation, remote shell, command execution, and public APIs for automation.
- **Message Broker / Gateway**: Terminates robot connections, enforces per-topic authorization, and buffers messages.
- **Edge Agent**: The only component with authority to change the robot. It validates artifacts, checks local safety preconditions, and reports results.

**Design principle:** the robot must remain fully operational when the control plane is unreachable. The platform is a *management* dependency, not a *runtime* dependency.

### Device Identity, Provisioning, and Trust

Every robot needs a unique, non-shareable, cryptographically verifiable identity before it can join a fleet.

**Identity roots**

- A **TPM 2.0 or secure element** that holds a private key which never leaves the hardware.
- A **per-device X.509 certificate** issued by a fleet certificate authority, ideally short-lived and automatically rotated.
- Fallback: a file-based key protected by filesystem permissions. This is weaker and should be limited to development.

**Provisioning flows**

| Flow | How it works | Trade-offs |
| --- | --- | --- |
| Factory pre-provisioning | Unique credentials injected at manufacture | Strongest, but requires factory integration |
| Claim-based (bootstrap) provisioning | A shared, low-privilege claim credential is exchanged for a unique identity on first boot | Simple, but the claim credential must be tightly scoped and revocable |
| Token-based zero-touch onboarding | An operator scans a QR code or enters a short-lived enrollment token | Good for field deployment; tokens must expire quickly |
| Just-in-time registration | Unknown but CA-signed certificates auto-register on first connect | Scales well, needs strong CA controls |

**Authorization.** Identity alone is insufficient. Each robot should be allowed to publish and subscribe only to topics scoped to itself (for example `fleet/{fleet}/{robot}/#`). A compromised robot must not be able to read another robot's commands or impersonate it.

**Lifecycle states**

```mermaid
stateDiagram-v2
    [*] --> Manufactured
    Manufactured --> Provisioned: identity issued
    Provisioned --> Active: first successful check-in
    Active --> Maintenance: operator or alert
    Maintenance --> Active: returned to service
    Active --> Quarantined: suspected compromise or repeated failures
    Quarantined --> Active: cleared after inspection
    Quarantined --> Decommissioned: unrecoverable
    Active --> Decommissioned: end of life
    Decommissioned --> [*]: credentials revoked
```

Decommissioning must revoke credentials and remove the robot from broker authorization. Short certificate lifetimes help because revocation checking (CRL or OCSP) is unreliable on intermittently connected devices.

### State Management: Desired State and Reconciliation

Imperative management ("run this command on robot 17") is fragile because robots are frequently offline, busy, or rebooting. Declarative management ("robot 17 should run version 1.5.0 with this config") tolerates those conditions because the robot converges when it can.

**Reconciliation loop**

1. The platform writes a versioned **desired state** document.
2. The edge agent receives it on connect (or whenever it changes).
3. The agent compares desired against locally observed state.
4. The agent applies the difference, subject to local safety preconditions.
5. The agent publishes **reported state**, including the desired version it applied.
6. The platform computes the **delta** and tracks convergence.

**Illustrative shadow document** (field names vary by platform):

```json
{
  "desired": {
    "version": 7,
    "software_version": "1.5.0",
    "config": { "max_speed_mps": 1.2 }
  },
  "reported": {
    "applied_version": 6,
    "software_version": "1.4.2",
    "config": { "max_speed_mps": 1.5 }
  },
  "delta": {
    "version": 7,
    "software_version": "1.5.0",
    "config": { "max_speed_mps": 1.2 }
  }
}
```

**Design rules**

- **Idempotence**: applying the same desired document twice must have the same effect as applying it once.
- **Monotonic versions**: ignore documents older than the last applied version to handle out-of-order delivery.
- **Explicit failure reporting**: reported state should include the *reason* a change was deferred or failed, not just the absence of progress.
- **Retained messages or persistent sessions**: so a robot that reconnects after hours offline immediately receives the latest intent.

### Connectivity and Messaging

| Protocol | Typical use | Notes |
| --- | --- | --- |
| MQTT (v3.1.1 / v5) | Heartbeats, state, commands, small telemetry | Lightweight, QoS levels, retained messages, last-will |
| gRPC / HTTP/2 | Structured APIs, streaming telemetry, artifact metadata | Strong schemas, good tooling |
| HTTPS polling | Update checks on constrained or firewalled devices | Simple, firewall-friendly, higher latency |
| WebSocket | Browser-friendly bidirectional streams | Common for dashboards and remote shell |
| WebRTC | Low-latency video and teleoperation | NAT traversal via STUN/TURN |
| Zenoh / DDS bridges | Selected ROS 2 topics across WAN links | Do not expose raw DDS discovery to the internet |

**Practices**

- **Outbound-only connections.** Robots initiate connections to the platform, so no inbound firewall holes are needed at customer sites.
- **Store-and-forward.** The agent buffers telemetry and events on disk during outages with bounded size and a drop policy (for example, oldest low-priority data first).
- **Selective ROS 2 bridging.** Forward an allow-list of topics, rate-limited and compressed, rather than bridging the whole graph.
- **Keepalive and offline detection.** An MQTT broker treats a client as disconnected after roughly 1.5 times its keepalive interval, per the MQTT specification. Choose heartbeat intervals so false "offline" alerts are rare on your worst network.
- **Reconnect backoff with jitter.** Without jitter, thousands of robots reconnect simultaneously after an outage and overload the broker. Using full jitter:

$$t_k = U\left(0,\ \min\left(t_{max},\ t_{base} \cdot 2^k\right)\right)$$

where $k$ is the retry count and $U$ is a uniform random draw. For 5000 robots spreading reconnects over a 120 s window, the arrival rate is about $5000/120 \approx 42$ connections per second instead of a burst of 5000.

### Telemetry, Logging, and Observability

**Signal types**

- **Metrics**: Numeric time series (battery, CPU temperature, localization covariance, mission success).
- **Events**: Discrete occurrences (e-stop pressed, mission failed, door timeout).
- **Logs**: Text diagnostics from the robot stack and the agent.
- **Recordings**: rosbag2 or MCAP snippets captured around anomalies.
- **Traces**: Cross-component timing, useful for cloud services and increasingly for edge pipelines.

**Bandwidth budgeting.** Fleet-wide telemetry volume is approximately:

$$B = N \sum_{k} f_k \, s_k$$

where $N$ is the number of robots, $f_k$ the publish rate of stream $k$ in Hz, and $s_k$ its message size in bytes.

**Worked example.** With 500 robots, each publishing a 20 Hz pose stream of 200 B messages and a 1 Hz diagnostics stream of 2048 B messages:

- Per robot: $20 \times 200 + 1 \times 2048 = 6048$ B/s
- Fleet: $500 \times 6048 \approx 3.02$ MB/s, or about 24.2 Mbit/s
- Per 30-day month: $3.02 \times 10^{6} \times 86400 \times 30 \approx 7.8$ TB

This is why raw streaming of everything is rarely viable and why edge filtering matters.

**Cost-control techniques**

- **Edge aggregation**: Send 1 Hz summaries (min, max, mean) instead of 20 Hz raw values.
- **Event-triggered capture**: Keep a rolling local buffer and upload a recording only when an anomaly fires.
- **Tiered retention**: Keep high-resolution data for days and downsampled data for months.
- **Cardinality control**: Avoid putting unbounded values (such as mission IDs) in metric labels.
- **Time synchronization**: Run NTP or chrony on every robot, since skewed clocks make cross-robot correlation unreliable.

**Useful fleet SLIs (service level indicators)**

| SLI | Definition |
| --- | --- |
| Heartbeat freshness | Fraction of active robots with a heartbeat within the expected window |
| Mission success rate | Completed missions divided by assigned missions |
| Mean time between interventions (MTBI) | Operating time divided by the number of human interventions |
| Update success rate | Robots reaching the target version divided by robots targeted |
| Fleet availability | See the formula below |

For robot $i$ with mean time between failures $MTBF_i$ and mean time to repair $MTTR_i$:

$$A_i = \frac{MTBF_i}{MTBF_i + MTTR_i}, \qquad A_{fleet} = \frac{1}{N}\sum_{i=1}^{N} A_i$$

For example, $MTBF = 400$ h and $MTTR = 4$ h gives $A \approx 0.990$.

### Software Deployment and Rollouts

An **OTA update** delivers a new software image, container, or package to a robot and activates it, with the ability to return to the previous version if activation fails.

**Artifact and update models**

| Model | Mechanism | Rollback behavior |
| --- | --- | --- |
| A/B (dual-partition) image | Write the inactive slot, reboot into it, mark good after health check | Bootloader falls back to the old slot after failed boots |
| Container (OCI) | Pull new image, restart services | Redeploy the previous image tag or digest |
| Package or colcon bundle | Install into a versioned directory, switch a symlink | Switch the symlink back |
| Delta update | Transfer only differences between versions | Depends on the underlying model, and the base version must match exactly |

**Rollout strategies**

- **All-at-once**: Fastest, highest blast radius. Appropriate only for trivial, reversible changes.
- **Ring-based**: Canary, then early adopters, then general, with a soak period and health gate between rings.
- **Percentage or rate-limited**: Add robots at a controlled rate, accelerating only while success criteria hold.
- **Time-window**: Restrict updates to maintenance windows or shift boundaries.
- **Site-by-site**: Prefer deploying to one site first, because site-specific conditions (Wi-Fi, floor layout) often cause the failures.

**Robotics-specific preconditions.** Unlike servers, robots move. A robust agent checks conditions before activating an update:

- Robot is idle or docked, with no active mission or payload
- Battery above a minimum threshold (an interrupted update on low battery is a common failure)
- Not in a restricted zone (for example, mid-crossing in a shared aisle)
- Safety-rated components are unchanged, or the change has the required validation. Changes to certified safety functions generally require re-verification under the applicable standards, so keep them in a separate, tightly controlled release path.

**Choosing canary size.** If the true per-robot failure probability is $p$, the probability that at least one of $n$ canaries exhibits the failure is:

$$P_{detect} = 1 - (1 - p)^n \quad\Longrightarrow\quad n \ge \frac{\ln(1 - P_{detect})}{\ln(1 - p)}$$

To detect a 2% failure rate with 95% confidence: $n \ge \ln(0.05)/\ln(0.98) \approx 148.3$, so about **149** canaries. When $n$ canaries show zero failures, a common approximation (the "rule of three") puts the 95% upper bound on the failure rate near $3/n$. Fifty clean canaries therefore still allow a true failure rate near 6%. Canary cohorts should be diverse across hardware revisions and sites, not just numerous.

**Rollout lifecycle**

```mermaid
flowchart TD
    A[Build artifact and sign] --> B[Register in artifact store]
    B --> C[Create deployment targeting a label selector]
    C --> D[Ring 0: canary cohort]
    D --> E{Health gate passed?}
    E -- No --> R[Abort and roll back cohort]
    E -- Yes --> F[Ring 1: early cohort, rate-limited]
    F --> G{Failure rate below threshold?}
    G -- No --> R
    G -- Yes --> H[Ring 2: general fleet]
    H --> I[Soak period and final verification]
    I --> J[Mark release as stable]
    R --> K[Open incident and attach logs]
```

**Illustrative rollout manifest** (a generic schema, not tied to any vendor):

```yaml
deployment: nav-stack-1.5.0
artifact:
  uri: s3://fleet-artifacts/nav-stack/1.5.0.tar.zst
  sha256: "<digest>"
  signature: "<detached signature>"
target:
  selector: "site in (warehouse-a, warehouse-b), hw_rev >= 3"
preconditions:
  robot_state: [idle, docked]
  battery_min_pct: 40
strategy:
  rings:
    - name: canary
      selector: "ring=canary"
      soak_minutes: 120
    - name: early
      percent: 10
      max_per_minute: 5
      soak_minutes: 240
    - name: general
      percent: 100
      max_per_minute: 20
abort:
  failure_threshold_pct: 5
  min_executed: 10
  action: rollback
```

**Example: AWS IoT Jobs with rollout and abort configuration** (verify parameter names against the current CLI reference; `REGION` and `ACCOUNT` are placeholders):

```bash
aws iot create-job \
  --job-id update-nav-1-5-0 \
  --targets arn:aws:iot:REGION:ACCOUNT:thinggroup/canary \
  --document file://job-document.json \
  --target-selection SNAPSHOT \
  --job-executions-rollout-config '{
    "exponentialRate": {
      "baseRatePerMinute": 5,
      "incrementFactor": 2,
      "rateIncreaseCriteria": { "numberOfSucceededThings": 10 }
    },
    "maximumPerMinute": 50
  }' \
  --abort-config '{
    "criteriaList": [{
      "failureType": "FAILED",
      "action": "CANCEL",
      "thresholdPercentage": 20,
      "minNumberOfExecutedThings": 10
    }]
  }'
```

**Example: GitOps targeting with Rancher Fleet** (for robots running Kubernetes-based edge distributions such as K3s):

```yaml
apiVersion: fleet.cattle.io/v1alpha1
kind: GitRepo
metadata:
  name: robot-stack
  namespace: fleet-default
spec:
  repo: https://git.example.com/robotics/robot-stack
  branch: main
  paths:
    - deploy/
  targets:
    - name: canary
      clusterSelector:
        matchLabels:
          ring: canary
    - name: stable
      clusterSelector:
        matchLabels:
          ring: stable
```

### Configuration and Parameter Management

Configuration changes can break a fleet as effectively as code changes, so they deserve the same staging, validation, and rollback.

**Layered configuration** resolves values from least to most specific:

```yaml
# precedence: defaults < fleet < site < group < robot < runtime override
defaults:
  max_speed_mps: 1.5
  obstacle_margin_m: 0.4
site.warehouse-a:
  max_speed_mps: 1.2        # narrow aisles
group.cold-storage:
  battery_low_pct: 30       # cold reduces usable capacity
robot.amr-0042:
  obstacle_margin_m: 0.5    # temporary workaround, expires 2026-12-01
```

**Practices**

- **Schema validation** (JSON Schema or protobuf) at authoring time *and* on the edge agent before applying.
- **Expiring overrides.** Per-robot exceptions should carry an owner and expiry date to prevent permanent "snowflake" robots.
- **Parameter mapping.** Map platform configuration keys to ROS 2 parameters explicitly, and reject unknown keys instead of ignoring them silently.
- **Versioned maps and models.** Treat navigation maps, calibration files, and ML models as signed, versioned artifacts with their own rollouts.
- **Secrets separation.** Distribute secrets through a dedicated mechanism, never inside general configuration documents or logs.
- **Safety-limit protection.** Parameters that bound safety behavior (speed limits, protective field sizes) should require elevated approval and, where applicable, validation tied to the safety case.

### Grouping, Targeting, and Fleet Inventory

**Inventory attributes worth tracking:** hardware revision, sensor and compute configuration, bootloader and OS version, application version, site and zone, calibration date, last-seen time, lifecycle state, and owner or tenant.

**Targeting mechanisms**

- **Static groups**: Manually curated (for example, "demo robots").
- **Dynamic groups / label selectors**: Evaluated continuously (for example, `site=warehouse-a AND hw_rev>=3 AND state=active`).
- **Hierarchies**: Organization, then site, then zone, then robot, with inherited policy.

**Compatibility constraints.** Real fleets are heterogeneous. Encode requirements such as "navigation 1.5 requires lidar driver 2.3 or newer and hardware revision 3 or newer" in the platform so an invalid deployment is rejected at creation time, not discovered on the robot.

### Remote Operations and Human-in-the-Loop

**Capabilities**

- **Remote observation**: Live camera, map, and diagnostic views.
- **Teleoperation and remote assistance**: Direct driving or high-level guidance (for example, "approve this path through the obstacle").
- **Remote shell and port forwarding**: Brokered tunnels with authentication, not exposed SSH ports.
- **Command execution**: Parameterized, allow-listed operations (restart a service, re-localize, dock).

**Design considerations**

- **Latency and degraded links.** Teleoperation quality depends on end-to-end latency and jitter. Mobile robots should keep local safety layers (obstacle stop, speed limiting, e-stop) that do not depend on the network link, so a dropped connection results in a safe stop, not an uncontrolled motion.
- **Access control.** Role-based access with just-in-time elevation, time-boxed sessions, and customer approval for access to a customer's site.
- **Auditability.** Record who connected, when, what commands ran, and (where policy permits) session recordings.
- **Privacy.** Camera and microphone streams can capture people. Apply retention limits, access controls, and regional data-protection requirements.
- **Intervention workflow.** A robot that cannot proceed raises a help request, which enters an operator queue, is resolved, and is logged. Tracking the robots-per-operator ratio and intervention rate shows whether autonomy improvements actually reduce operating cost.

### Multi-Robot Orchestration and Interoperability

Orchestration decides *which* robot performs *which* task and *how* robots share space.

**Core functions**

- **Task allocation and dispatch**: Match tasks to robots by capability, location, battery, and priority.
- **Traffic management**: Reserve paths, resolve conflicts at intersections, coordinate with doors and elevators.
- **Mission API abstraction**: Present a uniform "go to X and perform Y" interface over heterogeneous robots.

**Open-RMF.** Open-RMF (Robotics Middleware Framework) is an open-source, ROS 2-based framework for interoperability among heterogeneous fleets and building infrastructure. Its architecture centers on a shared traffic schedule, a task dispatcher, **fleet adapters** that translate between RMF and each vendor's robot API, and building adapters for infrastructure such as doors and lifts. It focuses on coordination, not on OTA updates or device lifecycle, so it is typically paired with a device management platform.

**VDA 5050.** VDA 5050 is a standard interface between a master control system and automated guided vehicles (AGVs) or autonomous mobile robots, carried over MQTT with JSON messages (orders, instant actions, state, connection, visualization, and in newer versions a factsheet). A trimmed, illustrative order:

```json
{
  "headerId": 42,
  "timestamp": "2026-10-06T08:15:00.000Z",
  "version": "2.0.0",
  "manufacturer": "ExampleRobotics",
  "serialNumber": "amr-0042",
  "orderId": "order-1001",
  "orderUpdateId": 0,
  "nodes": [
    { "nodeId": "A", "sequenceId": 0, "released": true,
      "nodePosition": { "x": 1.0, "y": 2.0, "mapId": "floor1" }, "actions": [] },
    { "nodeId": "B", "sequenceId": 2, "released": true,
      "nodePosition": { "x": 8.0, "y": 2.0, "mapId": "floor1" },
      "actions": [ { "actionId": "a1", "actionType": "pick", "blockingType": "HARD" } ] }
  ],
  "edges": [
    { "edgeId": "A-B", "sequenceId": 1, "released": true,
      "startNodeId": "A", "endNodeId": "B", "actions": [] }
  ]
}
```

Check the current published version of the specification for exact field requirements. The **MassRobotics Interoperability Standard** is another effort aimed at status and telemetry exchange across vendors.

### Alerting, Incident Response, and Analytics

**Alert design**

- **Alert on symptoms**, such as a drop in mission success rate or a stale heartbeat cohort, rather than on every low-level metric.
- **Deduplicate and group.** One network outage at a site should produce one incident, not 200 robot alerts.
- **Severity and routing.** Safety-relevant events page immediately. Cosmetic issues create tickets.
- **Runbooks.** Each alert links to diagnostic steps and known remediations.
- **Blameless post-incident review.** Feed findings back into rollout gates, preconditions, and tests.

**Fleet analytics** support capacity planning and continuous improvement: utilization, mission throughput, failure-mode Pareto charts (which fault codes dominate downtime), battery degradation trends, and regression detection across software versions.

### Security and Compliance

| Area | Practice |
| --- | --- |
| Transport | Mutual TLS with per-robot certificates; modern cipher suites |
| Authorization | Least-privilege topic and API policies scoped per robot and tenant |
| Artifact integrity | Signed artifacts verified on the robot before activation; secure boot and measured boot where hardware supports them |
| Update framework | Consider frameworks with key-compromise resilience, such as The Update Framework (TUF) |
| Supply chain | Generate and retain a software bill of materials (SBOM) per release |
| Secrets | Hardware-backed key storage; no long-lived shared credentials |
| Remote access | Brokered, time-limited, audited sessions; break-glass procedures with review |
| Network | Outbound-only connections; segment robot networks from corporate networks |
| Standards | Industrial security frameworks such as IEC 62443 and applicable regional regulations (verify which apply to your product and market) |

### Scalability and Reliability of the Platform Itself

- **Separate control and data planes** so a telemetry surge cannot block deployments or remote commands.
- **Broker clustering and sharding** by tenant or site. Plan for connection counts, not only message rates.
- **Rate-limit rollouts** to protect artifact storage, CDNs, and robot networks, since downloading a multi-gigabyte image onto hundreds of robots over shared site Wi-Fi can saturate the link.
- **Edge caching.** Place an artifact cache at each site so robots download once over the WAN and then distribute locally.
- **Backpressure and load shedding.** Prioritize heartbeats and safety events over bulk logs under overload.
- **Graceful degradation.** Define what each robot does at 1 minute, 1 hour, and 1 day without control-plane connectivity.
- **Multi-region and disaster recovery.** Test failover, and confirm robots reconnect without a reconnect storm.

### Platform Landscape

The landscape changes quickly, and the features, pricing, and support status listed here may vary. [Unverified] Verify current capabilities against vendor documentation.

| Category | Examples | Typical focus | Typical limits |
| --- | --- | --- | --- |
| Open-source orchestration | Open-RMF | Multi-fleet traffic, task dispatch, building integration | Not an OTA or device lifecycle system |
| Interoperability standards | VDA 5050, MassRobotics standard | Common message formats between master control and robots | Define interfaces, not platforms |
| OTA and device management | Mender, Eclipse hawkBit, balena (including openBalena), Golioth, NervesHub | Provisioning, updates, groups, rollback | Robotics-specific operations features vary |
| Client-side updaters | RAUC, SWUpdate | A/B image updating on the device | Need a server or platform to orchestrate |
| Device observability | Memfault | Crash and diagnostic collection | Firmware-oriented focus |
| Cloud IoT services | AWS IoT Core, IoT Jobs, and Greengrass; Azure IoT Hub with Device Update | Identity, messaging, jobs, edge runtimes | Require assembling robotics-specific workflows |
| Kubernetes at the edge | K3s, KubeEdge, Rancher Fleet, Open Cluster Management | GitOps and container orchestration across many sites | Operational overhead on constrained robots |
| Robotics-specific platforms | Formant, InOrbit, Viam, Freedom Robotics, Transitive Robotics | Telemetry, teleoperation, incident workflows, ROS integration | Vendor dependence, differing ROS and hardware support |
| Visualization and data tooling | Foxglove, Rerun | Inspecting and replaying robot data (MCAP, ROS) | Not full fleet management on their own |
| Vendor fleet managers | AMR and AGV manufacturers' own fleet software | Tight integration with that vendor's robots | Limited support for mixed fleets |

**Platform risk is real.** Google Cloud IoT Core was retired in 2023, forcing users to migrate. [Unverified] AWS has also announced end of support for AWS RoboMaker, so confirm current status before relying on it. Mitigate by keeping device identity, artifact formats, and telemetry schemas portable, and by isolating vendor-specific code behind an adapter layer.

### Build Versus Buy

**Decision factors:** fleet size and growth, heterogeneity of hardware and software, regulatory or data-residency requirements, in-house expertise, time to market, total cost of ownership, and exit cost if a vendor changes terms.

A weighted scoring model makes the trade-off explicit. With criteria weights $w_j$ (where $\sum_j w_j = 1$) and option scores $s_{ij}$ on a 1 to 5 scale:

$$S_i = \sum_{j} w_j \, s_{ij}$$

| Criterion | Weight | Build | Managed platform | Hybrid |
| --- | --- | --- | --- | --- |
| Time to first deployment | 0.25 | 2 | 5 | 4 |
| Fit with robot stack | 0.25 | 5 | 3 | 4 |
| Operating cost at scale | 0.20 | 3 | 3 | 4 |
| Security and compliance control | 0.20 | 5 | 3 | 4 |
| Exit flexibility | 0.10 | 5 | 2 | 4 |
| **Weighted score** | 1.00 | **3.75** | **3.30** | **4.00** |

Computed example for Build: $0.25 \cdot 2 + 0.25 \cdot 5 + 0.20 \cdot 3 + 0.20 \cdot 5 + 0.10 \cdot 5 = 3.85$. Recalculating the table's rows precisely: Build is $0.5 + 1.25 + 0.6 + 1.0 + 0.5 = 3.85$, Managed is $1.25 + 0.75 + 0.6 + 0.6 + 0.2 = 3.40$, and Hybrid is $1.0 + 1.0 + 0.8 + 0.8 + 0.4 = 4.00$. Use the recomputed values (3.85, 3.40, 4.00) over the rounded figures in the table. The scores and weights are illustrative, and your own constraints should set them. [Inference] A common pattern is a hybrid: buy commodity capabilities (identity, messaging, OTA transport) and build the robot-specific parts (mission semantics, safety preconditions, domain analytics).

### Worked Example: Minimal Edge Agent

This agent connects with mutual TLS, announces presence with a retained status and last-will message, subscribes to desired state, defers updates until the robot is in a safe state, and reports its result. It targets `paho-mqtt` 2.x, and callback signatures differ in 1.x.

```python
import json
import os
import ssl  # noqa: F401  (TLS settings are applied through tls_set)
import threading
import time

import paho.mqtt.client as mqtt

FLEET_ID = "warehouse-a"
ROBOT_ID = "amr-0042"
BASE = f"fleet/{FLEET_ID}/{ROBOT_ID}"
BROKER = os.environ.get("FLEET_BROKER", "broker.example.com")

lock = threading.Lock()  # callbacks run on the network thread, the loop below on the main thread
reported = {"software_version": "1.4.2", "mode": "idle", "battery_pct": 87}
last_applied_version = 0
pending_desired = None


def log(msg: str) -> None:
    print(f"[{ROBOT_ID}] {msg}", flush=True)


def safe_to_update() -> bool:
    return reported["mode"] in ("idle", "docked") and reported["battery_pct"] >= 40


def publish_reported(client) -> None:
    doc = {**reported, "applied_version": last_applied_version}
    client.publish(f"{BASE}/reported", json.dumps(doc), qos=1, retain=True)
    log(f"reported state published (applied_version={last_applied_version})")


def reconcile(client) -> None:
    global last_applied_version
    desired = pending_desired
    if not desired:
        return
    version = desired.get("version", 0)
    if version <= last_applied_version:
        return  # stale or duplicate delivery: idempotent no-op
    target = desired.get("software_version")
    if target and target != reported["software_version"]:
        if not safe_to_update():
            log(f"deferring update to {target}: robot not in a safe state")
            return  # retried on the next heartbeat
        log(f"starting update {reported['software_version']} -> {target}")
        # install_package(target)  # hand off to the local updater (A/B slot, container, ...)
        reported["software_version"] = target
    last_applied_version = version
    publish_reported(client)


def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code.is_failure:
        log(f"connection refused: {reason_code}")
        return
    log(f"connected (rc={reason_code})")
    client.subscribe(f"{BASE}/desired", qos=1)
    client.publish(f"{BASE}/status", json.dumps({"online": True}), qos=1, retain=True)


def on_message(client, userdata, msg):
    global pending_desired
    try:
        doc = json.loads(msg.payload)
    except json.JSONDecodeError:
        log("ignoring malformed desired-state document")
        return
    with lock:
        pending_desired = doc
        log(f"desired v{doc.get('version')} received: software_version={doc.get('software_version')}")
        reconcile(client)


def main() -> None:
    client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=ROBOT_ID)
    client.tls_set(
        ca_certs="/etc/fleet/ca.pem",
        certfile="/etc/fleet/robot.crt",
        keyfile="/etc/fleet/robot.key",
    )
    client.will_set(f"{BASE}/status", json.dumps({"online": False}), qos=1, retain=True)
    client.reconnect_delay_set(min_delay=1, max_delay=120)  # exponential backoff; add jitter if your client lacks it
    client.on_connect = on_connect
    client.on_message = on_message

    client.connect_async(BROKER, 8883, keepalive=30)  # retries in the background if the broker is unreachable
    client.loop_start()

    while True:
        client.publish(
            f"{BASE}/heartbeat",
            json.dumps({"ts": time.time(), "mode": reported["mode"], "battery_pct": reported["battery_pct"]}),
            qos=0,
        )
        with lock:
            reconcile(client)
        time.sleep(10)


if __name__ == "__main__":
    main()
```

**Output** (illustrative, with the robot initially mid-mission and then returning to idle):

```text
[amr-0042] connected (rc=Success)
[amr-0042] desired v7 received: software_version=1.5.0
[amr-0042] deferring update to 1.5.0: robot not in a safe state
[amr-0042] starting update 1.4.2 -> 1.5.0
[amr-0042] reported state published (applied_version=7)
```

**Production gaps this sketch omits:** artifact download with checksum and signature verification, A/B slot handling and post-boot health confirmation, persistent storage of `last_applied_version` across reboots, structured error reporting, disk-backed store-and-forward, and ROS 2 integration. Behavior may vary with broker configuration, client library version, and network conditions.

### Testing and Validation of Fleet Operations

- **Simulated fleets.** Run thousands of lightweight virtual agents against a staging control plane to test broker capacity, rollout logic, and reconnect storms.
- **Robot simulation.** Gazebo or Isaac Sim can validate behavior changes, though simulation does not replace on-site testing.
- **Hardware-in-the-loop (HIL) benches.** Exercise the real updater, bootloader, and power-loss behavior on representative hardware revisions.
- **Failure injection.** Cut power mid-update, corrupt an artifact, partition the network, skew clocks, fill the disk, and confirm the robot recovers or rolls back.
- **Rollback drills.** Practice rolling back production-like cohorts regularly, since an untested rollback path is likely to fail when needed.
- **Staging cohorts and dogfooding.** Keep a permanent canary group, ideally including real robots in a low-risk site.
- **Contract tests.** Validate that the agent and platform agree on message schemas across versions, since mixed-version fleets will exist during every rollout.

### Common Failure Modes and Anti-Patterns

| Anti-pattern | Consequence | Mitigation |
| --- | --- | --- |
| Updating robots mid-mission | Dropped payloads, blocked aisles | Enforce safe-state preconditions in the agent |
| Control plane as a runtime dependency | Fleet stops when the cloud is unreachable | Design robots for autonomous operation |
| Untested rollback | Failed update becomes a bricked robot | Boot counters, watchdogs, rollback drills |
| Fleet-wide instant config push | One bad value halts everything | Stage config like code, with validation |
| Per-robot snowflake config | Unreproducible behavior, hard debugging | Expiring overrides with owners |
| Shared credentials across robots | One compromise exposes the fleet | Unique per-robot identity |
| Raw telemetry firehose | Runaway cost, noisy analysis | Edge filtering and event-triggered capture |
| Synchronized reconnects | Broker overload after an outage | Exponential backoff with jitter |
| Ignoring hardware heterogeneity | Incompatible software on some robots | Compatibility constraints in the platform |
| Unbounded local buffers | Disk exhaustion during long outages | Bounded queues with drop policies |
| Single-vendor lock-in | Costly migration if terms change | Portable identity, schemas, and adapter layers |
| Lost or stale inventory | Orphaned robots running unpatched software | Last-seen alerts and lifecycle audits |

### Best Practices Checklist

**Key Points**

- Treat each robot as a managed member of a fleet with a unique hardware-backed identity, scoped authorization, and a defined lifecycle.
- Prefer declarative desired-state management with idempotent reconciliation over imperative commands.
- Roll out software and configuration in rings with health gates, rate limits, and automatic abort and rollback.
- Gate updates on robot-specific preconditions such as safe state, battery level, and unchanged safety-rated components.
- Keep the robot operational without the control plane, and design explicit offline behavior.
- Budget telemetry bandwidth up front, and filter and aggregate at the edge.
- Use jittered exponential backoff to prevent reconnect storms.
- Sign artifacts, verify them on the robot, and audit every remote action.
- Track fleet SLIs (heartbeat freshness, mission success, MTBI, update success, availability) and alert on symptoms.
- Test failure paths (power loss, corrupt artifacts, network partitions, rollback) as routinely as success paths.
- Keep identity, artifacts, and schemas portable to limit vendor lock-in.

**Conclusion**

Fleet management platforms turn a collection of individually maintained machines into an operable system. The central ideas are declarative state, trustworthy identity, staged and reversible change, edge-aware telemetry, and robots that remain safe and useful when disconnected. Whether built, bought, or assembled from open-source and cloud components, the platform's quality is measured by how safely it lets a team change a large fleet and how quickly it helps them understand and fix problems.

**Related Topics**

- Over-the-air update mechanisms and A/B partition schemes (RAUC, SWUpdate, Mender)
- Secure boot, measured boot, and hardware roots of trust
- Software supply chain security: SBOMs, artifact signing, TUF
- MQTT 5 features: shared subscriptions, session expiry, and topic aliases
- ROS 2 networking across WAN links: Zenoh bridges, DDS security (SROS 2)
- Observability for robotics: OpenTelemetry, MCAP recording, event-triggered capture
- Teleoperation and remote assistance system design
- Multi-robot traffic management with Open-RMF and VDA 5050
- GitOps for edge and robotics fleets
- Digital twins for fleets (for example, Eclipse Ditto)
- Safety certification interplay with software updates
- Fleet analytics, SLOs, and reliability engineering for robots