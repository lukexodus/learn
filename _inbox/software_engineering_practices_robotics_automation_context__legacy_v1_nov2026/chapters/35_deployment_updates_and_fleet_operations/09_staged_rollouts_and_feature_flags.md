## Staged Rollouts and Feature Flags


A **staged rollout** (also called a progressive delivery or phased deployment) releases a software or configuration change to a fleet in controlled increments, measuring health after each increment and halting or reversing the release if the measurements degrade. A **feature flag** (also called a feature toggle) is a runtime switch that enables or disables a code path without redeploying the software that contains it. The two techniques are complementary: a staged rollout controls *which robots receive a new artifact*, while a feature flag controls *which robots (or missions, sites, or users) actually exercise the new behavior*.

For robots and automation devices, both techniques carry extra weight. A bad server release can be rolled back in seconds, whereas a bad robot release may leave machines stranded in aisles, interrupt customer operations, require a technician visit, or touch safety-relevant behavior. Staged delivery limits the **blast radius** (the number of devices and the amount of operation affected by a defect), and flags decouple *deploying* code from *releasing* behavior so that a risky change can be turned off without another update cycle over unreliable site networks.

This reference covers the concepts, rollout strategies, flag taxonomy and architecture, edge-specific evaluation design, statistics for gating decisions, safety constraints, tooling, working examples, and operational practices. Product features change often, so verify specifics against current vendor documentation before making design or procurement decisions.

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| Artifact | An immutable, versioned, signed deliverable (OS image, container, package bundle, map, ML model) |
| Deployment | Delivering and installing an artifact on a robot |
| Release | Making new behavior active for operation. With flags, release can happen long after deployment |
| Ring (cohort) | A named subset of the fleet used as one rollout stage (for example canary, early, general) |
| Canary | A small, early cohort that receives the change first to detect problems |
| Soak time | The observation period after a stage before the next stage begins |
| Health gate | An automated or manual check that must pass before progression |
| Blast radius | The scope of impact if a change is defective |
| Rollback | Returning devices to a previously known-good version |
| Roll-forward | Fixing a defect by shipping a newer version instead of reverting |
| Kill switch | A flag (or equivalent control) that disables a feature immediately in an emergency |
| Targeting rule | A condition deciding which devices receive a given flag value |
| Bucketing | Deterministically assigning an entity to a numbered bucket so percentage rollouts are stable |
| Sticky assignment | A device keeps the same flag value across evaluations and restarts |
| Flag debt | Accumulated stale flags and the branching complexity they leave in code |
| Edge agent | The daemon on the robot that receives desired state, applies it, and reports observed state |

**Deploy versus release.** Separating these two actions is the central idea of progressive delivery. The fleet can carry version 1.5.0 everywhere (deployment complete) while the new behavior inside it remains off for most robots (release incomplete). Releasing then becomes a configuration change that is fast, reversible, and independent of the artifact pipeline.

### Why Robotics Needs Staged Delivery

| Characteristic of robot fleets | Consequence for rollouts |
| --- | --- |
| Physical actuation | A defect can cause collisions, dropped payloads, or blocked aisles, not just errors |
| Intermittent connectivity | Rollbacks and flag changes may take minutes to days to reach offline robots |
| Heterogeneous hardware | A change safe on hardware revision 2 may fail on revision 3 |
| Site-specific conditions | Wi-Fi quality, floor surfaces, lighting, and layout cause failures that lab testing misses |
| Long-running missions | Robots cannot be updated or reconfigured at arbitrary moments |
| Constrained bandwidth | Large artifacts downloaded simultaneously can saturate shared site links |
| Safety obligations | Some functions require validation before any change reaches production |
| Costly field recovery | A bricked robot may need a technician visit |

### Rollout Strategies

| Strategy | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| All-at-once (big bang) | Every device updated in one operation | Fast, simple | Maximum blast radius, appropriate only for trivial reversible changes |
| Ring-based | Canary, then early adopters, then general, with a soak and gate between rings | Predictable, easy to reason about | Slower, rings must be representative |
| Percentage-based | Increase the targeted share (1%, 5%, 25%, 100%) | Fine-grained, matches flag semantics | Random selection may miss rare hardware or site combinations |
| Rate-limited | Cap the number of devices starting per minute | Protects networks, artifact stores, and the control plane | Does not by itself limit blast radius |
| Site-by-site | Complete one site before the next | Isolates site-specific failures, simplifies customer communication | Needs several sites, so early sites carry more risk |
| Time-window | Restrict activation to maintenance windows or shift boundaries | Avoids interrupting operations | Delays release, interacts with timezones |
| Blue-green (A/B slots) | Install to an inactive slot, switch on reboot, fall back on failure | Fast, safe rollback of the *software image* | Does not by itself roll back external state (maps, databases) |
| Canary with automated analysis | Compare canary metrics against a control group and decide automatically | Objective and fast | Requires good metrics and statistical care |
| Shadow or dark launch | New code runs alongside the old and its output is logged but not acted upon | Real-world validation with no operational effect | Doubles compute, and some behaviors (actuation) cannot be shadowed |
| Experiment (A/B test) | Randomly split robots between variants and compare outcomes | Quantifies benefit | Needs enough robots and time, and must respect safety limits |

**Shadow mode for robotics.** A new perception or planning module can run in parallel on live sensor data while the existing module remains in control. The new module's outputs are recorded and compared offline or online. This is among the safest ways to test a behavior that would otherwise require actuating the robot, though it cannot capture closed-loop effects (the new planner's commands would have changed what the sensors later see).

### Designing Rings

Rings should be **representative**, not just small. A canary cohort composed of ten identical robots at one site validates little.

**Selection guidelines**

- Include every **hardware revision**, **sensor configuration**, and **OS or bootloader version** present in the fleet, even if only one robot each.
- Include a spread of **sites** and **environments** (cold storage, outdoors, high-traffic aisles, poor Wi-Fi).
- Prefer **lower-risk** robots first: those in non-critical roles, with spare capacity, or at sites with attentive on-site staff.
- Keep an **internal ring** of company-owned robots (dogfooding) ahead of any customer robots.
- Treat **customer-critical** or **safety-sensitive** deployments as the last ring, and honor customer-specific change freezes.
- Keep ring membership **explicit and auditable** (labels or group records), not computed ad hoc each time.

| Ring | Typical members | Typical purpose | Illustrative soak |
| --- | --- | --- | --- |
| 0: Lab and HIL | Simulated and hardware-in-the-loop benches | Catch gross failures | Hours |
| 1: Internal | Company-owned robots in real conditions | Early real-world signal | Days |
| 2: Canary | A diverse handful of customer robots that opted in | Detect site and hardware issues | One to several days |
| 3: Early | Roughly 10 percent of the fleet, rate-limited | Confirm at larger scale | Days |
| 4: General | Remaining fleet in waves | Complete the rollout | Days to weeks |
| 5: Restricted | Safety-critical, change-frozen, or contractual holdouts | Release last, with approval | Per agreement |

Soak durations above are examples. Set them from the rate at which your failure modes appear (see the section on statistics below), not from convention.

### Rollout Lifecycle

```mermaid
flowchart TD
    A[Build, test, sign artifact] --> B[Register artifact and release notes]
    B --> C[Create rollout targeting ring selectors]
    C --> D[Ring 0 and 1: lab, HIL, internal robots]
    D --> E{Health gate passed?}
    E -- No --> X[Halt rollout]
    E -- Yes --> F[Ring 2: diverse canary cohort]
    F --> G{Health gate and soak passed?}
    G -- No --> X
    G -- Yes --> H[Ring 3: early cohort, rate-limited]
    H --> I{Failure rate below threshold?}
    I -- No --> X
    I -- Yes --> J[Ring 4: general fleet in waves]
    J --> K[Final verification and mark stable]
    X --> L{Rollback or roll-forward?}
    L -- Rollback --> M[Revert affected cohort to last good version]
    L -- Roll-forward --> N[Fix, rebuild, restart from Ring 0]
    M --> O[Open incident and attach telemetry]
    N --> O
```

### Health Gates and Success Criteria

A health gate turns "looks fine" into a decision rule. Define criteria **before** the rollout starts, and keep them versioned with the release.

**Categories of signals**

| Category | Examples |
| --- | --- |
| Deployment health | Download success, install success, boot success, time-to-healthy, rollback count |
| Agent and system health | Heartbeat freshness, crash loops, restart counts, CPU, memory, temperature, disk usage |
| Robot behavior | Mission success rate, localization loss events, e-stop events, collision-avoidance triggers, stuck events |
| Operational impact | Mean time between interventions (MTBI), throughput per robot, idle time, battery drain per hour |
| Data quality | Sensor dropout, message rates, latency, dropped frames |
| Customer-facing | Support tickets, operator-reported issues |

**Gate design rules**

- **Compare to a control.** Judge canary robots against concurrent robots on the old version in comparable conditions, not against last week's numbers, so that weather, shift patterns, and site differences do not masquerade as regressions.
- **Use guardrail metrics.** Alongside the metric a change intends to improve, track metrics that must not worsen (safety events, intervention rate, battery life).
- **Require minimum exposure.** A gate should not pass because too few missions have run. Require a minimum number of robot-hours or missions.
- **Include a manual gate where needed.** Safety-relevant or customer-visible changes may need explicit human approval between rings.
- **Fail closed.** If telemetry is missing (agents offline, metrics pipeline down), the gate should hold the rollout, not pass it.

**Illustrative gate specification** (a generic schema, not tied to any vendor):

```yaml
rollout: nav-stack-1.5.0
gates:
  - after_ring: canary
    min_soak_minutes: 1440
    min_exposure:
      robot_hours: 200
      missions: 300
    require:
      - metric: install_success_rate
        op: ">="
        value: 0.99
      - metric: mission_success_rate
        compare_to: control
        max_relative_drop: 0.02
      - metric: estop_events_per_robot_hour
        compare_to: control
        max_relative_increase: 0.10
      - metric: localization_loss_per_robot_hour
        compare_to: control
        max_relative_increase: 0.15
    on_missing_data: hold
    approval: required_for_ring_after
abort:
  failure_threshold_pct: 5
  min_executed: 10
  action: rollback
```

### Statistics for Rollout Decisions

#### Detecting a Failure with a Canary

If each robot independently fails with probability $p$, then $n$ canary robots reveal at least one failure with probability:

$$P_{detect} = 1 - (1 - p)^n$$

Solving for the canary size needed to detect failures of rate $p$ with confidence $P_{detect}$:

$$n \ge \frac{\ln(1 - P_{detect})}{\ln(1 - p)}$$

**Worked example.** To detect a 2 percent failure rate with 95 percent confidence, $n \ge \ln(0.05)/\ln(0.98) \approx 148.3$, so about **149** robots. For a 10 percent failure rate, $n \ge \ln(0.05)/\ln(0.90) \approx 28.4$, so about **29** robots.

Rare failures need large cohorts, which is why representative diversity and long soak times matter more than a small head-count.

#### What "Zero Failures" Proves

If $n$ canaries show no failures, the "rule of three" gives an approximate 95 percent upper bound on the true failure rate:

$$p_{upper} \approx \frac{3}{n}$$

Fifty clean canaries still permit a true failure rate near 6 percent. The exact one-sided bound solves $(1 - p)^n = 0.05$, giving $p = 1 - 0.05^{1/n}$, which is about 5.8 percent for $n = 50$.

#### Exposure Time Matters

Many robot failures depend on *operating time* (battery cycles, thermal build-up, rare terrain), not on the number of robots. If failures arrive as a Poisson process with rate $\lambda$ per robot-hour, the probability of at least one failure across $n$ robots over $t$ hours is:

$$P_{detect} = 1 - e^{-\lambda n t}$$

The required robot-hours of exposure is therefore:

$$n t \ge \frac{-\ln(1 - P_{detect})}{\lambda}$$

**Worked example.** For a defect occurring once per 500 robot-hours ($\lambda = 0.002$) and 95 percent detection confidence: $nt \ge 2.996/0.002 \approx 1498$ robot-hours. Ten robots running 16 hours a day accumulate $160$ robot-hours per day, so the soak needs roughly **9.4 days**. This is why a 24-hour soak can be meaningless for rare, time-dependent defects.

#### Comparing Canary and Control Rates

For a binary outcome (mission success), a two-proportion z-test compares the canary proportion $\hat{p}_c$ (from $n_c$ missions) with the control proportion $\hat{p}_0$ (from $n_0$ missions):

$$z = \frac{\hat{p}_c - \hat{p}_0}{\sqrt{\hat{p}(1 - \hat{p})\left(\frac{1}{n_c} + \frac{1}{n_0}\right)}}, \qquad \hat{p} = \frac{x_c + x_0}{n_c + n_0}$$

where $x_c$ and $x_0$ are success counts. The approximation is reasonable when expected counts in each cell are roughly 10 or more. For small counts use an exact test.

**Cautions for gating**

- **Missions are not independent.** Missions from one robot, one site, or one shift are correlated. Treating them as independent overstates confidence. Prefer analysis aggregated per robot or per site, or use methods that account for clustering.
- **Peeking inflates false positives.** Checking a metric repeatedly and stopping at the first "significant" result raises the error rate. Use sequential testing methods designed for continuous monitoring, or pre-commit to analysis points.
- **Multiple metrics.** Testing many metrics will produce spurious alerts. Separate a small set of **guardrail** metrics (gate on these) from **diagnostic** metrics (investigate, but do not auto-halt).
- **Practical significance.** A statistically detectable 0.1 percent change may not matter, while a statistically undetectable change in a rare safety event might. Set thresholds from operational impact.

[Inference] Many fleets are small enough (tens to hundreds of robots) that statistical power for subtle regressions is low. In that case, rely on conservative guardrails, long soaks, and direct engineering review of canary telemetry rather than on hypothesis tests alone.

### Percentage Rollouts and Deterministic Bucketing

Percentage-based flags and rollouts need an assignment that is **stable** (the same robot gets the same answer each time), **uniform** (the stated percentage matches the actual share), and **independent across flags** (being in the first 10 percent of one rollout does not imply being in the first 10 percent of another).

**Hash-based bucketing**

$$b = H(\text{salt} \,\|\, \text{flag\_key} \,\|\, \text{device\_id}) \bmod 10000$$

A device is in the rollout when $b < 100 \cdot \text{percent}$ (for percent in the range 0 to 100). The `salt` and `flag_key` make assignments independent between flags, and using the immutable device ID makes assignment sticky.

**Properties**

- Raising the percentage from 10 to 25 only *adds* devices: everyone already in the 10 percent stays in, because their bucket value does not change.
- Changing the salt reshuffles assignments, which is sometimes desirable (to start a fresh experiment) and sometimes harmful (it can switch a feature off for existing users). Treat salt changes as deliberate events.
- The achieved share for $N$ devices has sampling variation. If each device is included independently with probability $q$, the standard deviation of the included count is $\sqrt{Nq(1 - q)}$.

**Worked example.** For $N = 200$ robots and a 10 percent target ($q = 0.1$), the expected count is 20 with standard deviation $\sqrt{200 \times 0.1 \times 0.9} \approx 4.2$. Actual membership will often be anywhere from about 12 to 28 robots. For small fleets, prefer **explicit cohorts** (named groups) over percentage hashing when exact membership matters.

**Example: deterministic bucketing in Python**

```python
import hashlib


def bucket(device_id: str, flag_key: str, salt: str = "v1", buckets: int = 10_000) -> int:
    """Return a stable bucket in [0, buckets) for this device and flag."""
    digest = hashlib.sha256(f"{salt}:{flag_key}:{device_id}".encode()).digest()
    value = int.from_bytes(digest[:8], "big")  # 64 bits, ample uniformity for 10,000 buckets
    return value % buckets


def in_rollout(device_id: str, flag_key: str, percent: float, salt: str = "v1") -> bool:
    if not 0 <= percent <= 100:
        raise ValueError("percent must be between 0 and 100")
    return bucket(device_id, flag_key, salt) < int(percent * 100)


if __name__ == "__main__":
    fleet = [f"amr-{i:04d}" for i in range(1000)]
    for pct in (1, 10, 25, 50):
        selected = {d for d in fleet if in_rollout(d, "new-planner", pct)}
        print(f"{pct:>3}% target -> {len(selected):>4} robots selected")

    ten = {d for d in fleet if in_rollout(d, "new-planner", 10)}
    twenty_five = {d for d in fleet if in_rollout(d, "new-planner", 25)}
    print("10% subset of 25% set:", ten.issubset(twenty_five))
```

**Output** (counts are illustrative and will vary slightly):

```text
  1% target ->   11 robots selected
 10% target ->  103 robots selected
 25% target ->  247 robots selected
 50% target ->  506 robots selected
10% subset of 25% set: True
```

### Feature Flag Fundamentals

#### Flag Types

| Type | Purpose | Typical lifetime | Typical owner | Example |
| --- | --- | --- | --- | --- |
| Release flag | Hide incomplete or newly deployed behavior until ready | Days to weeks, then remove | Feature team | `new-docking-routine` |
| Experiment flag | Split robots between variants to measure impact | Weeks, removed after analysis | Product or data team | `planner-cost-weights-b` |
| Ops flag (operational) | Adjust load or behavior during incidents | Can be long-lived | Operations or SRE | `reduce-telemetry-rate` |
| Kill switch | Emergency disable of a risky feature | Long-lived | Operations, safety | `disable-auto-door-opening` |
| Permission or entitlement flag | Enable features per customer plan or contract | Long-lived | Product | `fleet-analytics-premium` |
| Configuration flag | Tunable parameter with a value (number, string, JSON) | Long-lived | Varies | `max_speed_mps` |

Treat these categories differently. Release and experiment flags are *temporary* and should carry an expiry. Kill switches and entitlements are *permanent* and need reliability and ownership guarantees.

#### Flag Anatomy

A flag definition typically contains:

- A unique **key** and human-readable description
- A **type** (boolean, string, number, JSON)
- **Variations** (the possible values) and a **default** (used if evaluation fails)
- **Targeting rules** (conditions on device attributes, ordered, first match wins)
- A **percentage rollout** distribution with a bucketing attribute
- **Prerequisites** (other flags that must be on)
- Metadata: **owner**, **creation date**, **expiry date**, **linked ticket**, **safety classification**
- An **audit trail** of every change (who, when, what, why)

**Illustrative flag definition** (generic schema, not tied to any vendor):

```yaml
key: new-docking-routine
description: Vision-assisted docking replacing the fiducial-only routine
type: boolean
owner: navigation-team
created: 2026-09-20
expires: 2026-12-15
safety_class: operational        # operational | safety-relevant (requires approval)
default: false                   # served if evaluation fails or no rule matches
prerequisites:
  - key: camera-calibration-v2
    value: true
rules:
  - id: internal-first
    when: { group: internal-ring }
    serve: true
  - id: not-on-rev2
    when: { hw_rev: { lt: 3 } }
    serve: false
  - id: staged-percent
    when: { site: { in: [warehouse-a, warehouse-b] } }
    rollout:
      percent: 10
      bucket_by: device_id
      salt: dock-2026-09
      serve: true
fallthrough: false
```

#### Evaluation Context

Evaluation depends on **attributes** of the device and its environment:

| Attribute class | Examples | Notes |
| --- | --- | --- |
| Static identity | Device ID, hardware revision, serial range | Stable, ideal for bucketing |
| Deployment attributes | Site, zone, tenant, ring, customer tier | Mutable, change through registry |
| Software state | Application version, OS version, installed plugin set | Lets rules require a minimum version |
| Runtime state | Battery level, mode (idle or mission), temperature | Volatile, avoid using for sticky decisions |
| Environment | Time of day, timezone, shift schedule | Useful for maintenance windows |

Flags that depend on **software version** prevent a robot that lacks the new code from being told to enable it. A rule such as "serve true only if `app_version >= 1.5.0`" is a basic safeguard against mismatched flag and code.

### Flag Architecture for Robot Fleets

Server-oriented flag systems assume a reliable connection to a flag service on every evaluation. Robots cannot assume that. A robust design follows these principles:

1. **Evaluate locally.** Download the flag *ruleset* (not per-evaluation answers) and evaluate it on the robot, so decisions are fast, work offline, and do not leak device attributes to a remote service.
2. **Cache with a persisted snapshot.** Store the last known good ruleset on disk, and load it at boot before any network access.
3. **Fail to a safe default.** Every flag has a default that is safe when the ruleset is missing, corrupt, or expired.
4. **Sign the ruleset.** The agent verifies a signature before applying a ruleset, exactly as it would for a software artifact.
5. **Version and apply atomically.** Rulesets carry a monotonic version, and the agent swaps old for new in one step, so evaluations never see a half-applied set.
6. **Report applied state.** The agent publishes the ruleset version and flag evaluation summaries, so the platform knows what each robot is actually running.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Edge Flag Evaluation Architecture (svg_diagram)</title>
<rect width="760" height="440" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Edge Flag Evaluation Architecture (svg_diagram)</text>
<rect x="20" y="42" width="720" height="150" rx="8" fill="#eef4ff" stroke="#3b6fd4" />
<text x="34" y="62" font-weight="bold" fill="#1f3f8f">Control Plane</text>
<rect x="35" y="75" width="150" height="50" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="110" y="97" text-anchor="middle" fill="#111111">Flag Authoring</text>
<text x="110" y="113" text-anchor="middle" fill="#555555" font-size="11">UI, API, Git</text>
<rect x="205" y="75" width="150" height="50" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="280" y="97" text-anchor="middle" fill="#111111">Validation and</text>
<text x="280" y="113" text-anchor="middle" fill="#111111">Approval Workflow</text>
<rect x="375" y="75" width="150" height="50" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="450" y="97" text-anchor="middle" fill="#111111">Ruleset Compiler</text>
<text x="450" y="113" text-anchor="middle" fill="#555555" font-size="11">per-fleet snapshot</text>
<rect x="545" y="75" width="180" height="50" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="635" y="97" text-anchor="middle" fill="#111111">Signing Service</text>
<text x="635" y="113" text-anchor="middle" fill="#555555" font-size="11">versioned, signed ruleset</text>
<rect x="35" y="138" width="330" height="40" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="200" y="163" text-anchor="middle" fill="#111111">Audit Log and Flag Change History</text>
<rect x="395" y="138" width="330" height="40" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="560" y="163" text-anchor="middle" fill="#111111">Rollout Engine and Health Gates</text>
<line x1="380" y1="192" x2="380" y2="228" stroke="#444444" stroke-width="2" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<rect x="20" y="228" width="720" height="40" rx="8" fill="#fff6e5" stroke="#d48b1f" />
<text x="380" y="253" text-anchor="middle" fill="#111111">Distribution: MQTT retained message, HTTPS poll, or desired-state document over mutual TLS</text>
<line x1="380" y1="268" x2="380" y2="298" stroke="#444444" stroke-width="2" marker-end="url(#arr3)" />
<rect x="20" y="298" width="720" height="125" rx="8" fill="#eefaf0" stroke="#2f9e44" />
<text x="34" y="318" font-weight="bold" fill="#1d6b2e">Robot</text>
<rect x="35" y="330" width="150" height="80" rx="5" fill="#ffffff" stroke="#2f9e44" />
<text x="110" y="353" text-anchor="middle" fill="#111111">Edge Agent</text>
<text x="110" y="371" text-anchor="middle" fill="#555555" font-size="11">verify signature,</text>
<text x="110" y="386" text-anchor="middle" fill="#555555" font-size="11">swap atomically</text>
<rect x="205" y="330" width="150" height="80" rx="5" fill="#ffffff" stroke="#2f9e44" />
<text x="280" y="353" text-anchor="middle" fill="#111111">Persisted Snapshot</text>
<text x="280" y="371" text-anchor="middle" fill="#555555" font-size="11">last known good,</text>
<text x="280" y="386" text-anchor="middle" fill="#555555" font-size="11">loaded at boot</text>
<rect x="375" y="330" width="150" height="80" rx="5" fill="#ffffff" stroke="#2f9e44" />
<text x="450" y="353" text-anchor="middle" fill="#111111">Local Evaluator</text>
<text x="450" y="371" text-anchor="middle" fill="#555555" font-size="11">rules + context,</text>
<text x="450" y="386" text-anchor="middle" fill="#555555" font-size="11">safe defaults</text>
<rect x="545" y="330" width="180" height="80" rx="5" fill="#ffffff" stroke="#2f9e44" />
<text x="635" y="353" text-anchor="middle" fill="#111111">Robot Software</text>
<text x="635" y="371" text-anchor="middle" fill="#555555" font-size="11">flag-guarded code paths,</text>
<text x="635" y="386" text-anchor="middle" fill="#555555" font-size="11">reports applied version</text>
<line x1="185" y1="370" x2="205" y2="370" stroke="#444444" stroke-width="2" marker-end="url(#arr3)" />
<line x1="355" y1="370" x2="375" y2="370" stroke="#444444" stroke-width="2" marker-end="url(#arr3)" />
<line x1="525" y1="370" x2="545" y2="370" stroke="#444444" stroke-width="2" marker-end="url(#arr3)" />
</svg>

#### Propagation Latency

The time between flipping a flag and every robot honoring it is not zero. For a kill switch, estimate the worst case:

$$T_{prop} = T_{publish} + T_{deliver} + T_{apply}$$

where $T_{deliver}$ is bounded by the polling interval $T_{poll}$ for pull-based delivery (average $T_{poll}/2$, worst case $T_{poll}$ for connected robots), or by broker latency for push-based delivery. Robots that are offline receive the change only after reconnecting, so a kill switch **cannot be assumed to reach disconnected robots**. For safety-relevant disables, design the robot to apply a *time-limited* grant: a risky feature stays enabled only while the robot has recently confirmed a valid enabling ruleset (a lease), and reverts to the safe default when the lease expires.

**Lease-based enablement.** If a feature is enabled with lease duration $T_{lease}$ renewed every $T_{renew}$, an offline robot keeps the feature on for at most $T_{lease}$ after its last renewal. Choose $T_{renew} \ll T_{lease}$ (for example, renew at $T_{lease}/3$) so transient network loss does not disable the feature, and accept that $T_{lease}$ is your worst-case exposure after a missed kill command.

#### Resilience Rules

| Failure | Expected behavior |
| --- | --- |
| No ruleset on first boot | Use compiled-in safe defaults |
| Ruleset signature invalid | Reject, keep last known good, raise an alert |
| Ruleset older than the applied version | Ignore (monotonic version check) |
| Flag key missing from ruleset | Return the code-defined default |
| Evaluation error | Return the default and log, never crash the control loop |
| Control plane unreachable | Continue with the cached ruleset |
| Cached ruleset very old | Optionally fall back to defaults for flags marked "must be fresh" |

**Control-loop safety.** Real-time control loops must not block on flag lookups, parse rulesets, or allocate memory unpredictably. Evaluate flags at well-defined points (mode transitions, mission start) and cache results in plain variables read by the loop. Avoid changing flag-controlled behavior in the middle of a motion segment.

### Implementing Flags in Robot Software

#### A Minimal Local Flag Evaluator

The following evaluator loads a signed ruleset snapshot, verifies it, evaluates targeting rules locally, and falls back to defaults. It uses HMAC for brevity, and a production system should use asymmetric signatures (so robots hold only a verification key). The code requires Python 3.9 or newer.

**Example**

```python
import hashlib
import hmac
import json
import os
import tempfile
from dataclasses import dataclass, field

SIGNING_KEY = b"demo-only-shared-secret"  # production: verify an asymmetric signature (e.g. Ed25519)
SNAPSHOT_PATH = "flags_snapshot.json"


def sign(payload: bytes, key: bytes = SIGNING_KEY) -> str:
    return hmac.new(key, payload, hashlib.sha256).hexdigest()


def bucket(device_id: str, flag_key: str, salt: str) -> int:
    digest = hashlib.sha256(f"{salt}:{flag_key}:{device_id}".encode()).digest()
    return int.from_bytes(digest[:8], "big") % 10_000


@dataclass
class FlagClient:
    device_id: str
    attributes: dict                      # e.g. {"site": "warehouse-a", "hw_rev": 3, "app_version": (1, 5, 0)}
    defaults: dict                        # code-defined safe defaults, always available
    ruleset: dict = field(default_factory=dict)
    version: int = 0

    # --- loading and verification -------------------------------------------------
    def load_snapshot(self, path: str = SNAPSHOT_PATH) -> None:
        try:
            with open(path, "rb") as fh:
                envelope = json.load(fh)
            self._apply(envelope, persist=False)
        except (FileNotFoundError, json.JSONDecodeError, ValueError):
            pass  # keep defaults: robot must start without any ruleset

    def apply_update(self, envelope: dict, path: str = SNAPSHOT_PATH) -> bool:
        try:
            self._apply(envelope, persist=True, path=path)
            return True
        except ValueError as exc:
            print(f"[{self.device_id}] ruleset rejected: {exc}")
            return False

    def _apply(self, envelope: dict, persist: bool, path: str = SNAPSHOT_PATH) -> None:
        payload = envelope["payload"].encode()
        if not hmac.compare_digest(sign(payload), envelope["signature"]):
            raise ValueError("bad signature")
        doc = json.loads(payload)
        if doc["version"] <= self.version:
            raise ValueError(f"stale version {doc['version']} <= {self.version}")
        self.ruleset, self.version = doc["flags"], doc["version"]  # atomic swap of references
        if persist:
            fd, tmp = tempfile.mkstemp(dir=os.path.dirname(os.path.abspath(path)))
            with os.fdopen(fd, "w") as fh:
                json.dump(envelope, fh)
                fh.flush()
                os.fsync(fh.fileno())
            os.replace(tmp, path)  # atomic on POSIX filesystems

    # --- evaluation ---------------------------------------------------------------
    def _matches(self, cond: dict) -> bool:
        for attr, test in cond.items():
            actual = self.attributes.get(attr)
            if isinstance(test, dict):
                if "in" in test and actual not in test["in"]:
                    return False
                if "gte" in test and not (actual is not None and tuple(actual) >= tuple(test["gte"])
                                          if isinstance(actual, (list, tuple))
                                          else actual is not None and actual >= test["gte"]):
                    return False
                if "lt" in test and not (actual is not None and actual < test["lt"]):
                    return False
            elif actual != test:
                return False
        return True

    def evaluate(self, key: str):
        default = self.defaults[key]
        flag = self.ruleset.get(key)
        if flag is None or not flag.get("enabled", True):
            return default
        try:
            for rule in flag.get("rules", []):
                if not self._matches(rule.get("when", {})):
                    continue
                roll = rule.get("rollout")
                if roll is None:
                    return rule["serve"]
                if bucket(self.device_id, key, roll["salt"]) < int(roll["percent"] * 100):
                    return rule["serve"]
            return flag.get("fallthrough", default)
        except Exception as exc:  # never let flag evaluation crash the control stack
            print(f"[{self.device_id}] flag '{key}' evaluation error: {exc}")
            return default


def build_envelope(version: int, flags: dict) -> dict:
    payload = json.dumps({"version": version, "flags": flags}, sort_keys=True)
    return {"payload": payload, "signature": sign(payload.encode())}


def main() -> None:
    flags_v1 = {
        "new-docking-routine": {
            "rules": [
                {"when": {"hw_rev": {"lt": 3}}, "serve": False},
                {"when": {"site": {"in": ["warehouse-a"]}},
                 "rollout": {"percent": 100, "salt": "dock-2026-09"}, "serve": True},
            ],
            "fallthrough": False,
        }
    }
    robot = FlagClient(
        device_id="amr-0042",
        attributes={"site": "warehouse-a", "hw_rev": 3},
        defaults={"new-docking-routine": False},
    )
    print("before ruleset :", robot.evaluate("new-docking-routine"))
    robot.apply_update(build_envelope(1, flags_v1))
    print("after v1       :", robot.evaluate("new-docking-routine"))

    flags_v2 = {"new-docking-routine": {"enabled": False}}  # kill switch
    robot.apply_update(build_envelope(2, flags_v2))
    print("after kill (v2):", robot.evaluate("new-docking-routine"))

    robot.apply_update(build_envelope(1, flags_v1))  # replayed old ruleset
    print("after replay   :", robot.evaluate("new-docking-routine"))


if __name__ == "__main__":
    main()
```

**Output**

```text
before ruleset : False
after v1       : True
after kill (v2): False
[amr-0042] ruleset rejected: stale version 1 <= 2
after replay   : False
```

**Production gaps this sketch omits:** asymmetric signatures, a trust-anchor and key rotation story, schema validation of the ruleset, a lease mechanism for safety-relevant flags, evaluation telemetry, and integration with the agent's desired-state channel. Behavior may vary with the Python version and filesystem semantics.

#### Using the Flag Inside a ROS 2 Node

Flags should gate behavior at clean seams (selecting a planner plugin, a docking strategy, or a parameter set), and the node should log which variant is active. Parameter-based flags integrate naturally with ROS 2 and with launch files.

```python
import rclpy
from rclpy.node import Node
from rcl_interfaces.msg import SetParametersResult


class DockingManager(Node):
    def __init__(self):
        super().__init__("docking_manager")
        # The flag value arrives as a ROS 2 parameter written by the edge agent.
        self.declare_parameter("flag.new_docking_routine", False)
        self._use_new = bool(self.get_parameter("flag.new_docking_routine").value)
        self.add_on_set_parameters_callback(self._on_params)
        self.get_logger().info(f"docking variant: {'vision' if self._use_new else 'fiducial'}")

    def _on_params(self, params):
        for p in params:
            if p.name == "flag.new_docking_routine":
                # Do not switch mid-dock: latch and apply at the next dock request.
                self._pending = bool(p.value)
                self.get_logger().info(f"flag change queued: {self._pending}")
        return SetParametersResult(successful=True)

    def start_dock(self):
        if hasattr(self, "_pending"):
            self._use_new = self._pending      # apply only at a safe transition
            del self._pending
        return self._dock_vision() if self._use_new else self._dock_fiducial()

    def _dock_vision(self): ...
    def _dock_fiducial(self): ...


def main():
    rclpy.init()
    rclpy.spin(DockingManager())


if __name__ == "__main__":
    main()
```

**Pattern notes.** Latch flag changes and apply them at a **safe transition** (between missions, at a dock, at a stop), keep the old code path available while the flag exists, and log the active variant so telemetry can be segmented by variant.

### Safety, Compliance, and Change Control

Flags and staged rollouts make change *easier*, which is exactly why they need guardrails around safety-relevant functions.

- **Classify flags.** Mark flags that influence safety-relevant behavior (speed limits, protective field sizes, obstacle response, e-stop handling) as **safety-relevant**, and route them through a separate approval workflow with stricter review.
- **Keep certified functions out of casual flags.** Changes to certified safety functions generally require re-verification under the applicable standards, so avoid exposing them as runtime-toggleable values. Keep them in a controlled release path, and verify requirements for your product and market.
- **Bound the value space.** Numeric configuration flags need validated minimum and maximum values enforced on the robot, not just in the authoring UI.
- **Combination testing.** N independent boolean flags produce $2^N$ possible configurations. Ten flags give 1024 combinations, which cannot all be tested. Reduce risk by limiting simultaneously active flags, declaring **prerequisites** and **mutual exclusions**, testing the most likely combinations (current production, plus each flag alone), and removing flags quickly.
- **Approval and four-eyes review.** Require a second approver for production changes to high-risk flags, and record the reason.
- **Change freezes.** Support fleet-wide or per-customer freezes (peak season, audits) that block rollouts and flag changes except for emergency kill switches.
- **Auditability.** Every rollout and flag change needs an immutable record of who, what, when, why, and which devices were affected, to support incident review and regulatory inquiries.
- **Local override and manual control.** A technician at the robot may need to disable a feature locally. Define whether local overrides exist, how they are authenticated, and how they are reported to the control plane so they are not forgotten.

### Rollback, Roll-Forward, and Kill Switches

| Remedy | Use when | Notes |
| --- | --- | --- |
| Flag off (kill switch) | The defect is inside flag-guarded code | Fastest, no artifact change, needs the flag to still guard the code |
| Rollback to previous artifact | The artifact itself is faulty, or a flag cannot isolate the defect | Requires A/B slots or a retained previous version |
| Roll-forward with a hotfix | Rollback is risky or impossible (data migrations, incompatible state) | Requires a fast, trusted pipeline |
| Quarantine affected robots | Cause unknown, containing spread matters | Stop missions on affected robots and keep them reachable for diagnosis |
| Pause the rollout | Early warning without confirmed defect | Cheap, buys investigation time |

**Rollback is only as good as its state compatibility.** If version 1.5.0 migrated a map format, database schema, or calibration file, rolling the *software* back to 1.4.2 may leave it unable to read its own data. Prefer **backward-compatible, expand-then-contract migrations**: first ship code that reads both old and new formats, then switch writing to the new format, and only later remove the old reader. Keep the old data (or a way to regenerate it) until the rollout is stable.

**A/B image update safety.** In a dual-partition design, the bootloader boots the new slot a limited number of times and falls back to the old slot if the new software does not mark itself healthy. The health confirmation should test something meaningful (middleware up, sensors enumerated, agent connected), not just "the OS booted".

**Automatic versus manual rollback.** Automatic rollback is appropriate for **objective, local** failures (failed boot, crash loop, agent unreachable after update). Behavioral regressions (increased interventions) are usually better handled by a **halt and human review**, since an automatic fleet-wide revert based on a noisy metric can cause more harm than it prevents.

**Kill switch design checklist**

- The switch has a **single, well-known name** and an on-call runbook.
- It is **tested regularly** (a switch that has never been flipped is a guess).
- The guarded code path falls back to a **known-good** behavior, not to "nothing".
- Its propagation time $T_{prop}$ is measured and known.
- It works **offline** through a lease or local safe default where safety demands it.

### Rollout and Flag Tooling Landscape

Capabilities, names, and support status change over time, so verify against current vendor documentation.

| Category | Examples | Typical focus | Notes for robotics |
| --- | --- | --- | --- |
| OTA and device management | Mender, Eclipse hawkBit, balena, Golioth, AWS IoT Jobs, Azure Device Update | Deployment groups, staged rollouts, abort thresholds, rollback | Strong on artifact delivery, flags usually need a separate mechanism |
| Client-side updaters | RAUC, SWUpdate | A/B image installation and fallback on the device | Need a server layer to orchestrate rollouts |
| GitOps for clusters | Argo CD, Flux, Rancher Fleet, Argo Rollouts, Flagger | Declarative rollouts, canary analysis | Fits Kubernetes-based edge (such as K3s), heavier on constrained robots |
| Feature flag platforms | LaunchDarkly, Unleash, Flagsmith, Split, GrowthBook, PostHog, Statsig, ConfigCat | Targeting, percentage rollouts, experimentation | Mostly designed for web and mobile, check offline and edge SDK behavior |
| Open standard for flags | OpenFeature (CNCF) | Vendor-neutral flag evaluation API and provider interface | Reduces lock-in, supports swapping providers behind one API |
| Cloud-native config services | AWS AppConfig, Azure App Configuration (feature management), Google Firebase Remote Config | Managed configuration with staged deployment and validation | Useful for gradual config rollout, requires connectivity strategy |
| Robotics fleet platforms | Formant, InOrbit, Viam, Freedom Robotics, Transitive Robotics | Fleet configuration, telemetry, remote operations | Rollout and config features vary by vendor |
| Custom in-house | Registry labels + desired-state documents + local evaluator | Full control, tailored safety rules | Ongoing maintenance cost |

[Unverified] Some products evolve or sunset (for example, vendor robotics cloud services and IoT services have been retired in the past), so keep flag semantics, artifact formats, and telemetry schemas portable, and isolate vendor-specific code behind an adapter layer. Using **OpenFeature** or a similar abstraction at the call site is one way to do that.

**Example: OpenFeature call site (Python SDK)** (API shown at a high level, and verify against the installed SDK version):

```python
from openfeature import api
from openfeature.evaluation_context import EvaluationContext

client = api.get_client("robot-nav")

ctx = EvaluationContext(
    targeting_key="amr-0042",
    attributes={"site": "warehouse-a", "hw_rev": 3, "app_version": "1.5.0"},
)

use_new_docking = client.get_boolean_value("new-docking-routine", False, ctx)
max_speed = client.get_number_value("max-speed-mps", 1.2, ctx)
```

The provider (a vendor SDK, an in-house evaluator, or a file-based provider) is registered once at startup. The application code depends only on the OpenFeature API and a code-defined default.

### Combining OTA Rollouts and Flags

A coordinated release usually proceeds in two separable tracks:

| Phase | Action | Controlled by | Reversible by |
| --- | --- | --- | --- |
| 1. Deploy dark | Roll the artifact containing the new code out to the fleet with the flag off | OTA rollout (rings, gates) | Artifact rollback |
| 2. Verify no regression | Confirm the *old behavior* is unchanged on the new artifact | Health gates | Artifact rollback |
| 3. Release gradually | Enable the flag by cohort, then by percentage | Flag rollout | Flag off |
| 4. Observe and compare | Compare flag-on against flag-off robots | Telemetry segmented by variant | Flag off |
| 5. Reach 100 percent | Serve the flag to everyone | Flag rollout | Flag off |
| 6. Clean up | Remove the flag and the old code path in a later release | OTA rollout | Artifact rollback |

**Benefit.** Phase 1 and 2 verify that the *deployment* is safe (installation, boot, no accidental behavior change), independent of whether the *feature* is good. Phase 3 then isolates the feature's effect. Without this separation, a regression could be due to the new artifact, the new feature, or their interaction, and diagnosis is harder.

**Version compatibility.** A flag must never be enabled for a robot that lacks the code. Enforce this with a version prerequisite in the flag rule (`app_version >= 1.5.0`) and a platform check that compares reported software version to flag requirements before a rollout stage proceeds.

```mermaid
sequenceDiagram
    autonumber
    participant Dev as Engineer
    participant CI as CI and Artifact Store
    participant RO as Rollout Engine
    participant FP as Flag Service
    participant Bot as Robot Edge Agent
    participant Tel as Telemetry
    Dev->>CI: Merge code behind flag (default off), build and sign
    CI->>RO: Release 1.5.0 available
    RO->>Bot: Deploy 1.5.0 in rings, flag still off
    Bot->>Tel: Report version, health, behavior metrics
    Tel-->>RO: Gate evaluation passes
    Dev->>FP: Enable flag for internal ring
    FP->>Bot: Signed ruleset v12 (internal ring on)
    Bot->>Tel: Metrics segmented by flag variant
    Dev->>FP: Increase flag to 10 percent, then 50 percent, then 100 percent
    FP->>Bot: Signed rulesets v13, v14, v15
    Tel-->>Dev: Guardrail metrics stay within limits
    Dev->>CI: Next release removes flag and old code path
```

### Flag Lifecycle and Technical Debt

Each flag adds a branch to the code and a state to the system. Unmanaged flags accumulate into a testing and comprehension burden.

**Lifecycle stages**

1. **Propose**: Define purpose, owner, type, safety class, expected expiry.
2. **Implement**: Add the flag with a safe default and tests for both states.
3. **Roll out**: Enable gradually according to the rollout plan.
4. **Stabilize**: Reach 100 percent and observe.
5. **Retire**: Remove the flag, delete the dead code path, and archive the definition.

**Debt controls**

- Require an **expiry date** and an **owner** at creation.
- Run a **scheduled report** of flags past expiry, flags at 100 percent or 0 percent for longer than a threshold, and flags with no evaluations.
- Track the **count of active flags** per component as a health metric.
- Add a **CI check** that fails or warns when code references a flag that is past expiry or absent from the registry.
- **Test both paths** while a flag exists, since the "off" path often rots once everyone is on.
- **Remove the code, not only the flag.** A permanently-on flag whose branch remains is still debt.

Keep long-lived flags (kill switches, entitlements, ops flags) in a **separate namespace** with explicit ownership so they do not get swept up in cleanup of temporary flags.

### Rollout Planning and Communication

A rollout plan documents the intended sequence before execution. A useful template:

```yaml
release: nav-stack-1.5.0
owner: navigation-team
change_summary: "Vision-assisted docking behind flag new-docking-routine"
risk: medium
safety_relevant: false
compatibility:
  hw_rev: ">= 2"
  requires_flag_prerequisites: [camera-calibration-v2]
rings:
  - { name: internal, soak: "2d", gate: automated }
  - { name: canary,   soak: "5d", gate: automated_plus_review }
  - { name: early,    soak: "3d", gate: automated }
  - { name: general,  soak: "7d", gate: automated, rate_limit: "20 robots/min" }
  - { name: restricted, gate: manual_approval }
flag_plan:
  - { stage: internal, percent: 100 }
  - { stage: canary-sites, percent: 25 }
  - { stage: early, percent: 50 }
  - { stage: general, percent: 100 }
abort_criteria:
  - "install_success_rate < 0.99"
  - "estop_events_per_robot_hour > control * 1.10"
rollback_plan:
  immediate: "disable flag new-docking-routine (kill switch)"
  fallback: "revert to 1.4.2 via A/B slot"
stakeholders: [operations, support, customer-success]
freeze_windows_respected: true
```

**Communication practices**

- Notify **operations and support** before each ring, with what changed and what to watch for.
- Give **customers** advance notice where behavior will change, and respect their maintenance windows and freezes.
- Provide a **runbook** and an on-call contact for the duration of the rollout.
- Record the outcome (what was released, what went wrong, what was learned) for later review.

### Observability for Rollouts

Segment every dashboard by **software version**, **ring**, **flag variant**, **site**, and **hardware revision**, otherwise a regression confined to one segment disappears into fleet averages.

| Dashboard element | Purpose |
| --- | --- |
| Version adoption chart | Share of fleet on each version over time |
| Rollout progress by ring | Targeted, in-progress, succeeded, failed, rolled back counts |
| Flag exposure | Number of robots served each variant, plus ruleset version adoption |
| Control versus treatment health | Guardrail metrics side by side |
| Install and boot funnel | Where devices drop out (download, verify, install, reboot, healthy) |
| Time-to-converge | How long cohorts take to reach desired state |
| Stragglers | Robots offline, behind on rulesets, or stuck mid-update |

**Tagging telemetry.** Include the active software version, ruleset version, and relevant flag variants as attributes on logs, metrics, and recordings. Without this, comparing variants after the fact is guesswork. Control **metric cardinality** by tagging with a bounded set of variants, not free-form strings.

**Convergence time.** If $f$ is the fraction of the fleet connected at any moment and robots check in every $T_{poll}$, the time for most connected robots to receive a change is on the order of $T_{poll}$, but the **tail** is dominated by robots that are offline or asleep. Report both the median and the 95th-percentile convergence time, and track "robots behind on ruleset" explicitly.

### Common Failure Modes and Anti-Patterns

| Anti-pattern | Consequence | Mitigation |
| --- | --- | --- |
| Canary cohort not representative | Hardware or site-specific defect reaches the general fleet | Include every hardware revision and varied sites in canary rings |
| Soak time too short for the failure mode | Time-dependent defects pass the gate | Size soak from robot-hours using $nt \ge -\ln(1-P)/\lambda$ |
| Gate passes on missing telemetry | Silent failure treated as success | Fail closed, hold on missing data |
| Updating or flipping flags mid-mission | Dropped payloads, unsafe transitions | Apply at safe states with preconditions |
| Flag evaluated on every control-loop cycle with remote calls | Latency spikes, loss of control | Evaluate locally, cache results, apply at transitions |
| No safe default for a flag | Undefined behavior when the ruleset is missing | Code-defined default for every flag |
| Flags that outlive their purpose | Combinatorial testing burden, hidden branches | Expiry dates, cleanup reports, CI checks |
| Enabling a flag for robots lacking the code | Missing-feature errors or crashes | Version prerequisites and platform compatibility checks |
| Safety parameters as ordinary flags | Unreviewed change to safety behavior | Safety classification, approval, bounded values, controlled release path |
| Unsigned rulesets | Spoofed or tampered configuration | Sign and verify, monotonic versions |
| Untested kill switch | Fails when needed | Rehearse regularly, measure propagation time |
| Rollback blocked by incompatible data | Software reverts but cannot read its state | Expand-then-contract migrations, retained old data |
| Percent rollout on tiny fleets | Actual exposure differs sharply from target | Use explicit cohorts for small groups |
| Changing the bucketing salt carelessly | Robots flip between variants unexpectedly | Treat salt changes as deliberate, documented events |
| Analyzing correlated missions as independent | Overconfident gating decisions | Aggregate by robot or site, use appropriate statistics |
| Simultaneous rollouts and flag changes | Cannot attribute regressions | One significant change at a time per cohort, or clear sequencing |
| Network saturation from synchronized downloads | Site links congested, mission failures | Rate limits, site-local artifact caches, off-peak windows |

### Testing and Validation

- **Test both flag states** in unit, integration, and simulation tests, since the off path must keep working until the flag is removed.
- **Simulation and HIL**: Gazebo, Isaac Sim, and hardware-in-the-loop benches can validate flag-guarded behavior, though simulation does not replace on-site validation.
- **Failure injection**: power loss mid-update, corrupted artifact, expired or invalid ruleset signature, network partition during rollout, full disk, clock skew.
- **Rollback drills**: practice A/B rollback and kill-switch activation on production-like cohorts regularly.
- **Ruleset fuzzing**: feed malformed, oversized, and adversarial rulesets to the evaluator and confirm it falls back to defaults without crashing.
- **Replay tests**: replay recorded telemetry through gate logic to confirm that known-bad releases would have been halted.
- **Chaos at scale**: simulate thousands of virtual agents against a staging control plane to test rollout rate limits, convergence, and reconnect storms.
- **Contract tests**: validate that agent and platform agree on ruleset schemas across versions, since mixed-version fleets exist during every rollout.

### Best Practices Summary

**Key Points**

- Separate **deployment** (artifact installed) from **release** (behavior active) so that risk can be managed in two independent, reversible steps.
- Roll out in **representative rings** with explicit soak times and gates, and include every hardware revision and varied site in early cohorts.
- Define **health gates and abort criteria before** starting, compare canary robots to a concurrent control, and **fail closed** when telemetry is missing.
- Size canaries and soak times from the failure model: $n \ge \ln(1 - P_{detect})/\ln(1 - p)$ for per-robot failures and $nt \ge -\ln(1 - P_{detect})/\lambda$ for time-dependent failures.
- Use **deterministic, salted hash bucketing** for sticky, nested percentage rollouts, and prefer **explicit cohorts** for small fleets.
- **Evaluate flags locally** on the robot from a signed, versioned, persisted ruleset, with a safe code-defined default for every flag.
- Latch flag and update changes and apply them at **safe transitions**, never mid-motion or mid-mission.
- Classify **safety-relevant flags**, bound their values, and require approval, and keep certified safety functions on a controlled release path.
- Design **kill switches** with measured propagation time and lease-based expiry for features that must not stay enabled offline.
- Make rollbacks real: A/B images for software, **expand-then-contract** migrations for data, and regular drills.
- Tag telemetry with software version, ruleset version, and flag variant, and segment dashboards accordingly.
- Give every temporary flag an **owner and expiry**, and delete both the flag and the dead code path.

**Conclusion**

Staged rollouts and feature flags give robotics teams two complementary controls over change: rings and gates limit how many machines receive a new artifact and how quickly, while flags limit which machines exercise new behavior and allow instant, artifact-free reversal. Their effectiveness depends on details specific to physical fleets: representative cohorts, soak times grounded in failure statistics, offline-capable local evaluation, safe defaults, application only at safe transitions, and clear treatment of safety-relevant functions. Teams that combine dark deployment, gradual release, segmented telemetry, and disciplined flag cleanup can ship frequently while keeping the blast radius of any single mistake small and recoverable.

**Related Topics**

- Over-the-air update mechanisms and A/B partition schemes (RAUC, SWUpdate, Mender)
- Canary analysis and sequential statistical testing for fleet metrics
- OpenFeature specification, providers, and hooks
- Expand-then-contract data migration patterns for maps, models, and calibration files
- Progressive delivery on Kubernetes at the edge (Argo Rollouts, Flagger, Rancher Fleet)
- Shadow mode and dark launching for perception and planning modules
- Safety certification and software change management for robotic systems
- Experimentation platforms and A/B testing design for robot fleets
- Fleet telemetry design: metric cardinality, event-triggered recording, and tiered retention
- Incident response, runbooks, and post-incident review for fleet operations
- Configuration management: layered configuration, schema validation, and signed parameter sets
- Software supply chain security for artifacts and rulesets: signing, SBOMs, and update frameworks