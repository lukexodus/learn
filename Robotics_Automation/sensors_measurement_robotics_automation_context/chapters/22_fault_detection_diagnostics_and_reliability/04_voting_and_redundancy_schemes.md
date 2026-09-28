## Voting and Redundancy Schemes

### Overview

Voting and redundancy schemes are the specific algorithmic mechanisms by which multiple redundant sensor measurements are combined into a single trusted output and by which disagreement among redundant sensors is resolved. Where Redundancy and Fault-Tolerant Sensor Architectures addresses the structural design question of how many and what type of redundant sensors to deploy, and Fault Detection and Isolation Methods addresses the general analytical toolkit for identifying faults, this item focuses specifically on the voting logic that operationalizes physical redundancy into a single, fault-tolerant decision.

### Why Voting Is Needed

A redundant sensor set produces multiple, potentially disagreeing measurements of the same physical quantity. Simply averaging all measurements is not fault-tolerant: a single faulty sensor reporting a large erroneous value can corrupt a simple arithmetic mean disproportionately to its share of the sensor count, since a mean gives every input equal, unconditional weight regardless of plausibility. Voting schemes are designed specifically to reject or down-weight implausible inputs before combining the remaining trusted measurements.

$$\bar{z}_{\text{naive}} = \frac{1}{n}\sum_{i=1}^{n} z_i$$

A single faulty sensor $z_k$ with large error directly biases $\bar{z}_{\text{naive}}$ by $\frac{1}{n}$ of its error magnitude — for $n=3$, one badly faulted sensor still shifts the naive average by roughly a third of its own error, which is generally unacceptable for safety-relevant measurements.

### Voting Scheme Comparison Table

| Scheme | Minimum Sensors | Detects Fault? | Isolates Fault? | Continues Operating After 1 Fault? |
| --- | --- | --- | --- | --- |
| Dual comparator | 2 | Yes | No | No (fail-safe only) |
| Median voting (TMR) | 3 | Yes | Partial | Yes |
| Majority voting | 3 (or more, odd count preferred) | Yes | Yes | Yes |
| Weighted/confidence voting | 2+ | Yes | Partial–Yes | Depends on weighting scheme |
| Byzantine fault-tolerant voting | 3f+1 (f = faults to tolerate) | Yes | Yes | Yes, up to f simultaneous faults |

### Dual-Sensor Comparator (2oo2)

Two identical sensors are compared directly; the system requires both to agree within a defined tolerance to consider the measurement valid — this is often termed a "2-out-of-2" (2oo2) voting architecture.

$$|z_1 - z_2| \leq \epsilon \implies \text{measurement accepted}$$



$$|z_1 - z_2| > \epsilon \implies \text{fault detected, system enters safe state}$$

**Key limitation**: With only two sensors, disagreement cannot be attributed to a specific unit — the system knows *that* a fault exists but not *which* sensor is faulty. This architecture is therefore inherently fail-safe rather than fail-operational: the only safe response to detected disagreement is to distrust both measurements and transition to a safe state (e.g., halt, reduce speed, alert operator).

### Median Voting (Triple Modular Redundancy, 2oo3)

With three sensors, the median value is selected as the output, since the median is inherently robust to a single outlier regardless of that outlier's magnitude.

$$z_{\text{output}} = \text{median}(z_1, z_2, z_3)$$

This scheme is sometimes called "2-out-of-3" (2oo3) voting, referring to the fact that the output remains trustworthy as long as at least two of the three sensors agree.

**Properties**:

- Tolerates exactly one faulty sensor, regardless of that sensor's error magnitude — a key advantage over naive averaging.
- Provides **partial isolation**: the sensor whose value differs most from the median can be flagged as the likely faulty unit, though this identification is probabilistic rather than certain, particularly if two sensors have small, independent errors in different directions.
- Cannot reliably tolerate two simultaneous faults among three sensors — if two of the three fail in a way that produces mutual agreement (a shared/common-cause fault), the median voting scheme will select the faulty consensus value as if it were correct, since voting logic has no way to distinguish a correct majority from an incorrect but agreeing majority.

**Example**: Three redundant altitude sensors on an aerial platform report 100 m, 101 m, and 340 m. The median (101 m) is selected as the trusted output, and the 340 m reading is flagged as an outlier consistent with a single-sensor fault (e.g., a dropout producing an out-of-range value) — the system continues operating using the two agreeing sensors' consensus.

### Majority Voting (m-out-of-n)

Generalizes median voting to $n$ sensors, where the output is accepted if at least $m$ sensors agree within tolerance, and the majority-agreeing value (rather than strictly the median) is used as output.

```mermaid
flowchart TD
    A[Collect n sensor readings] --> B[Cluster readings within tolerance epsilon]
    B --> C{Largest cluster size >= m?}
    C -- Yes --> D[Output = average of largest cluster]
    C -- No --> E[No majority - flag ambiguous fault state]
    D --> F[Sensors outside largest cluster flagged as suspect]
    E --> G[Escalate to safe-state / conservative fallback]
```

Majority voting with $n \geq 5$ sensors can, in principle, tolerate two simultaneous independent faults while still identifying a valid majority — a capability median-of-three voting lacks. [Inference] This benefit assumes the faults are independent (not common-cause) and that a genuine majority of correctly-functioning sensors remains; correlated failures affecting more than a minority of the sensor set defeat majority voting regardless of sensor count.

### Weighted and Confidence-Based Voting

Rather than treating all redundant sensors as equally trustworthy, weighted voting incorporates a per-sensor confidence or reliability weight, which may be static (based on known sensor grade) or dynamic (based on self-reported health status, as discussed in Sensor Health Monitoring and Self-Diagnostics).

$$z_{\text{output}} = \frac{\sum_{i=1}^{n} w_i z_i}{\sum_{i=1}^{n} w_i}$$

where $w_i$ reflects sensor $i$'s current trustworthiness — for example, a lower weight assigned to a sensor whose self-reported SNR has degraded, or a heterogeneous sensor with a lower a priori accuracy specification receiving a permanently lower baseline weight relative to a higher-precision sensor in the same redundant set.

**Kalman-filter-based weighting**: In a Bayesian fusion context, this weighting arises naturally from each sensor's measurement noise covariance — a sensor with higher assumed measurement noise (lower confidence) is automatically weighted less heavily in the filter's update step, without requiring an explicit separate voting algorithm.

$$K = P H^T (H P H^T + R)^{-1}$$

where $R$ is the measurement noise covariance matrix; increasing a specific sensor's corresponding entry in $R$ (reflecting reduced confidence, e.g., from a degraded self-diagnostic health score) automatically reduces that sensor's influence on the Kalman gain $K$ and therefore on the fused state update.

### Byzantine Fault-Tolerant Voting

Byzantine fault tolerance addresses a stronger fault model in which a faulty sensor or node may report *arbitrary and potentially inconsistent* values to different parts of the system (as opposed to a simple "stuck" or "noisy" fault model), a concern more prominent in distributed multi-node robotic systems (e.g., swarm robotics, distributed sensor networks with unreliable communication) than in single-vehicle sensor fusion.

**Key result**: Tolerating $f$ simultaneous Byzantine faults generally requires at least $3f+1$ total nodes/sensors in a fully distributed voting protocol, a substantially higher redundancy requirement than the $2f+1$ typically sufficient for simpler "fail-stop" or "fail-silent" fault models (where a faulty unit is assumed to either produce a clearly out-of-range value or stop responding entirely, rather than actively producing plausible-but-inconsistent data).

[Inference] Byzantine fault tolerance is a substantially higher engineering and hardware cost than simple majority voting and is generally reserved for distributed or safety-critical systems where a sensor node could plausibly be compromised or malfunction in an adversarial or inconsistent manner, rather than applied as a default choice for standard single-platform sensor redundancy.

### Voting Scheme Selection (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 340" font-family="sans-serif">
<text x="370" y="26" font-size="17" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Voting Scheme Selection by Fault Tolerance Need (svg_diagram)</text>
<rect x="40" y="60" width="180" height="70" rx="6" fill="#fdecea" stroke="#c0392b" stroke-width="1.5" />
<text x="130" y="90" font-size="12.5" text-anchor="middle">Dual comparator</text>
<text x="130" y="108" font-size="11" text-anchor="middle">Detect only, fail-safe</text>
<rect x="280" y="60" width="180" height="70" rx="6" fill="#fff3cd" stroke="#c9a227" stroke-width="1.5" />
<text x="370" y="90" font-size="12.5" text-anchor="middle">Median (TMR, 2oo3)</text>
<text x="370" y="108" font-size="11" text-anchor="middle">Tolerate 1 fault</text>
<rect x="520" y="60" width="180" height="70" rx="6" fill="#d4edda" stroke="#2e7d32" stroke-width="1.5" />
<text x="610" y="90" font-size="12.5" text-anchor="middle">Majority (n&gt;=5)</text>
<text x="610" y="108" font-size="11" text-anchor="middle">Tolerate 2+ independent faults</text>
<rect x="280" y="190" width="180" height="70" rx="6" fill="#d6eaf8" stroke="#2980b9" stroke-width="1.5" />
<text x="370" y="220" font-size="12.5" text-anchor="middle">Weighted/confidence</text>
<text x="370" y="238" font-size="11" text-anchor="middle">Heterogeneous sensor grades</text>
<rect x="520" y="190" width="180" height="70" rx="6" fill="#f4e8fb" stroke="#8e44ad" stroke-width="1.5" />
<text x="610" y="220" font-size="12.5" text-anchor="middle">Byzantine (3f+1)</text>
<text x="610" y="238" font-size="11" text-anchor="middle">Arbitrary/adversarial faults</text>

<text x="370" y="300" font-size="12" text-anchor="middle" fill="#555">Complexity and hardware cost increase left-to-right and top-to-bottom</text>

</svg>

### Common-Cause Failure Vulnerability

All voting schemes share a fundamental limitation: they assume sensor faults are statistically independent. A shared root cause — common power rail, shared mounting structure subject to the same mechanical shock, identical firmware bug across identical units, or a common EMI source affecting co-located sensors similarly — can cause multiple redundant sensors to fail in a correlated way that defeats voting logic entirely, since the voting algorithm has no mechanism to distinguish a correct majority from an incorrect but mutually-agreeing majority produced by a shared fault.

This is the central argument, introduced in Redundancy and Fault-Tolerant Sensor Architectures, for preferring heterogeneous (diverse-technology) redundancy over purely homogeneous voting schemes wherever the added integration complexity is justified by the system's criticality.

### Practical Implementation Considerations

- **Tolerance ($\epsilon$) selection**: Too tight a tolerance produces false fault flags from normal sensor noise; too loose a tolerance fails to detect genuine faults. [Inference] Appropriate tolerance is generally derived from the sensors' specified noise/accuracy characteristics with an added margin, and should be validated empirically against real operating data rather than set arbitrarily.
- **Voting update rate vs. sensor sample rate mismatch**: When redundant sensors have different native sampling rates, voting logic must account for time alignment (interpolation or hold-last-value) before comparison, or risk flagging legitimate rate-of-change differences as false faults.
- **Transient vs. persistent disagreement**: A single-cycle disagreement may reflect transient noise rather than a genuine fault; many practical voting implementations require disagreement to persist across multiple consecutive cycles before triggering isolation or safe-state escalation, trading a small amount of detection latency for reduced false-alarm rate.
- **Reintegration of a recovered sensor**: After a sensor is isolated as faulty, a policy is needed for whether and how it may be reintroduced into the voting set (e.g., after a self-diagnostic pass or after a defined cooldown period), since prematurely trusting a recovering-but-still-marginal sensor can reintroduce the original fault condition.

### Key Points

- Naive averaging is not fault-tolerant; voting schemes are specifically designed to reject or down-weight implausible measurements before combination.
- Dual-sensor comparators detect but cannot isolate faults; median/majority voting with three or more sensors enables isolation and fail-operational continuation after a single fault.
- Weighted/confidence voting integrates naturally with Kalman filtering by adjusting measurement noise covariance, and can incorporate self-reported sensor health status as a dynamic weighting input.
- Byzantine fault-tolerant voting addresses arbitrary/inconsistent fault behavior at substantially higher redundancy cost ($3f+1$ nodes) and is generally reserved for distributed or adversarial-risk contexts rather than standard single-platform redundancy.
- All voting schemes remain vulnerable to common-cause failures that violate the independence assumption underlying majority-based fault tolerance.

**Related Topics**

- Extended Kalman Filter Measurement Covariance Tuning
- Common-Cause Failure Analysis and FMEA for Redundant Systems
- Distributed Consensus Protocols in Multi-Robot Systems
- Time Synchronization and Data Alignment for Multi-Rate Sensor Fusion
- Safe-State Design and Fail-Operational System Architecture
- Sensor Reintegration and Recovery Policies After Fault Isolation