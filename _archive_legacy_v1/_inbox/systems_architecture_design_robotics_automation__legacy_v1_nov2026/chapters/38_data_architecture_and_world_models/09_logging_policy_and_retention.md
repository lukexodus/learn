## Logging Policy and Retention


A **logging policy** is the formal, versioned specification of what a robotic system records, when it records it, at what fidelity, where the data is stored, who may access it, and in what form it is kept. A **retention policy** is the companion specification of how long each class of recorded data is kept, how it is downgraded over time, and how it is deleted. Together they decide which parts of a robot's experience become diagnostics, safety evidence, audit trails, and training data for learned models.

A **world model** is a learned predictive model of environment dynamics, for example $\hat{o}_{t+1} = f_\theta(o_{\le t}, a_{\le t})$. It can only learn from what was logged and kept. The logging policy therefore acts as a data-selection mechanism that shapes the training distribution. The retention policy decides how much of that distribution survives long enough to be used, reproduced, or audited.

**Key Points**

- Log by purpose: diagnostics, safety forensics, audit, and machine-learning data have different rates, fidelity needs, and lifetimes.
- Logging must never endanger the real-time control loop. Isolate it with bounded, non-blocking queues and explicit drop behavior.
- Budget data volume, edge storage, uplink bandwidth, and cloud cost before choosing triggers.
- Prefer event-triggered capture with a pre-trigger ring buffer, plus a small uniform baseline sample so nominal behavior is not lost.
- Record the capture rule and inclusion probability with each segment, because trigger-based selection biases datasets.
- Retention is tiered: full fidelity briefly, reduced fidelity longer, summaries longest. Safety, audit, and legal requirements set minimums, while privacy and cost set maximums.
- Express the policy as versioned code, and make logging health observable and testable.
- Legal hold, tamper evidence, and deletion propagation are part of the design from the start.

---

### Purposes and Stakeholders

| Purpose | Primary consumers | What it needs from logs |
| --- | --- | --- |
| **Debugging and diagnostics** | Developers, field engineers | Text logs, node state, parameter values, software versions |
| **Operations monitoring** | Fleet operators, SRE | Low-rate telemetry, health metrics, task outcomes |
| **Safety forensics** | Safety engineers, investigators | Tamper-evident events, safety-controller state, the minutes before and after a fault |
| **Audit and compliance** | Security, legal, regulators | Who did what, when, with which data and configuration |
| **Machine-learning data** | ML engineers | Multimodal episodes, actions, outcomes, calibration, selection metadata |
| **Product analytics** | Product owners | Aggregated task statistics and utilization |

A single log stream rarely serves all of these. A policy that treats "logging" as one undifferentiated activity ends up either too expensive (everything at full fidelity) or too poor (nothing useful when an incident occurs).

---

### Log Classes and Their Characteristics

| Class | Typical content | Typical volume (illustrative) | Retention driver |
| --- | --- | --- | --- |
| **Diagnostic text logs** | Node logs, warnings, errors | Bytes to KB/s | Debugging window |
| **Metrics and telemetry** | Battery, temperatures, CPU, localization health, task counters | 0.1 to 10 KB/s | Trend analysis |
| **Black-box / safety log** | E-stop events, safety-controller states, fault codes, last few minutes of state | KB/s to MB/s | Safety case, regulation |
| **Audit and configuration log** | Parameter changes, software updates, remote operator actions, data access | Sparse | Security and compliance |
| **Sensor event clips** | Multi-sensor windows around events | 1 to 50 MB/s while captured | ML value, triage, cost |
| **Continuous raw recording** | Full-rate recording of all sensors | Up to hundreds of MB/s uncompressed | Cost; usually short, edge-only |
| **Curated ML episodes** | Labeled, validated training episodes | Not applicable (derived) | Model lifetime and audit needs |
| **Derived data** | Embeddings, maps, statistics | Varies | Regenerability |

Each class gets its own capture rules, quotas, retention, and access rules. Separating classes also allows different durability guarantees. A safety log may need protected, crash-survivable storage, while debug traces can be lost without harm.

---

### Anatomy of a Logging Policy

| Dimension | Question the policy must answer | Example decision |
| --- | --- | --- |
| **Scope** | Which topics, nodes, and sensors are eligible? | Allowlist only; unknown topics are not recorded by default |
| **Triggers** | What causes capture, and with what window? | E-stop: 60 s before, 30 s after |
| **Fidelity profile** | Which streams, rates, resolutions, codecs? | `full`, `reduced`, `minimal` |
| **Budget** | Per-robot and fleet volume ceilings? | 50 GB/day/robot soft cap |
| **Format and schema** | Container, message schemas, units, frames, time base? | MCAP with embedded schemas; synchronized clock plus monotonic time |
| **Placement** | Where does data live at each stage? | RAM ring, local NVMe, cloud hot tier |
| **Retention** | TTL per class and tier, and what happens at expiry? | Event clips: 30 d full, 365 d reduced |
| **Privacy** | What is redacted, where, and when? | Faces blurred before leaving the robot |
| **Access** | Who may read or export each class? | Raw video restricted; metrics broadly readable |
| **Integrity** | How is tampering detected? | Segment checksums plus signed audit chain |
| **Failure behavior** | What happens on disk full, no uplink, clock jump? | Drop lowest priority, count drops, emit meta-event |
| **Ownership** | Who approves changes, and how are they rolled out? | Policy-as-code, reviewed, staged rollout, rollback |

**Principles that shape the answers**

- **Data minimization:** record what has a defined purpose. An allowlist is easier to justify and cheaper than a denylist.
- **Record inputs for replay:** to reproduce an incident offline, capture the nondeterministic inputs (sensor data, clock, network messages, random seeds, parameters, software build identifiers). Perfect determinism is often unattainable because of threading and GPU nondeterminism, so treat replay fidelity as hardware- and version-dependent.
- **Time discipline:** log a synchronized wall-clock timestamp and a monotonic timestamp, and record the clock source. Wall clocks can jump, and monotonic clocks reset on reboot.
- **Stamp provenance:** every segment carries robot ID, software versions, policy version, calibration ID, and the trigger that caused it.

---

### Budgeting: Volume, Storage, and Uplink

#### Aggregate Data Rate

For streams $k = 1, \dots, K$ with message frequency $f_k$, message size $s_k$, and compression factor $c_k \le 1$, the recorded rate is

$$R = \sum_{k=1}^{K} f_k\, s_k\, c_k$$

#### Event-Triggered Daily Volume

With event rate $\lambda$ (events per hour), operating time $T_{\text{op}}$ (hours), pre- and post-trigger windows $T_{\text{pre}}$ and $T_{\text{post}}$ (seconds), clip rate $R_{\text{clip}}$ (MB/s), and baseline telemetry rate $R_{\text{base}}$ (MB/s):

$$V_{\text{day}} = \lambda\, T_{\text{op}}\,(T_{\text{pre}} + T_{\text{post}})\,R_{\text{clip}} + 3600\, T_{\text{op}}\, R_{\text{base}}$$

**Example**

Assume 8 h of operation, $\lambda = 6$ events/hour, a 60 s window, $R_{\text{clip}} = 15$ MB/s, and $R_{\text{base}} = 0.05$ MB/s:

- Clips: $6 \times 8 \times 60 \times 15 = 43{,}200$ MB $= 43.2$ GB
- Baseline: $3600 \times 8 \times 0.05 = 1{,}440$ MB $= 1.44$ GB
- Total: $V_{\text{day}} = 44.64$ GB per robot per day

Continuous recording at 15 MB/s for 8 h is $15 \times 28{,}800 = 432$ GB per day, about ten times more. These are illustrative assumptions, so measure real rates on real hardware.

#### Uplink Requirement

If a robot uploads during an off-shift window $T_{\text{up}}$ with protocol and retry margin $\epsilon$:

$$R_{\text{up}} = \frac{V_{\text{day}}}{T_{\text{up}}}\,(1+\epsilon)$$

With $V_{\text{day}} = 44{,}640$ MB and $T_{\text{up}} = 16$ h $= 57{,}600$ s, the base rate is $0.775$ MB/s $\approx 6.2$ Mbit/s. With $\epsilon = 0.3$, about $8.06$ Mbit/s per robot. Fifty robots sharing one site uplink would need roughly $310$ Mbit/s before margin, which is a strong reason to introduce fidelity profiles and upload prioritization.

#### Edge Time-to-Full

If local storage has capacity $C$, ingest rate $R_{\text{in}}$, and drain rate $R_{\text{out}}$ (uploads plus evictions):

$$T_{\text{full}} = \frac{C}{R_{\text{in}} - R_{\text{out}}}, \qquad R_{\text{in}} > R_{\text{out}}$$

For $C = 1$ TB $= 10^6$ MB, $R_{\text{in}} = 15$ MB/s, and no drain, $T_{\text{full}} \approx 66{,}667$ s $\approx 18.5$ h. Without quotas and eviction, a disk would fill within a single shift.

#### Edge Flash Endurance

With drive endurance rating TBW (terabytes written), daily writes $W_{\text{day}}$ (GB/day), and write-amplification factor $A_w$:

$$L_{\text{days}} = \frac{1000\cdot \text{TBW}}{W_{\text{day}}\, A_w}$$

For TBW $= 600$, $W_{\text{day}} = 432$, $A_w = 2$: $L \approx 694$ days (about 1.9 years). With $W_{\text{day}} = 44.64$: $L \approx 6{,}720$ days (about 18 years). [Inference] Endurance ratings and write amplification vary by drive and workload, so use vendor data and measure.

---

### Capture Strategies

| Strategy | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Continuous** | Record everything | Complete, simple | Expensive, privacy-heavy, wears storage |
| **Event-triggered** | Capture around defined events | Efficient, high value per byte | Misses unknown unknowns, biases data |
| **Periodic / baseline sampling** | Capture random windows | Unbiased view of nominal behavior | Rarely catches rare events |
| **Adaptive / uncertainty-driven** | Trigger on model confidence, novelty, disagreement | Targets informative data | Depends on the trigger model's quality |
| **Remote-commanded** | Operator or backend requests capture | Targeted investigation | Latency, needs connectivity and authorization |
| **Edge snapshot ("black box")** | Keep recent history in a protected buffer, commit on fault | Captures the lead-up to failures | Bounded history |

#### Pre-Trigger Ring Buffer

A **ring buffer** (circular buffer) is a fixed-capacity store that continuously overwrites its oldest content. It lets the system keep the seconds before an event without recording everything. Its required capacity is

$$B = R_{\text{buf}}\, T_{\text{pre}}$$

For $R_{\text{buf}} = 25$ MB/s and $T_{\text{pre}} = 30$ s, $B = 750$ MB. When a trigger fires, the buffer contents are frozen into a segment, and recording continues for $T_{\text{post}}$.

#### Selection Bias and the Baseline Stream

Trigger-based capture over-represents anomalies. A world model trained only on failures and near-misses sees a distorted picture of normal dynamics, and any statistics computed from such data are biased. Two mitigations:

1. **Baseline sampling:** capture a small random fraction of ordinary operation. If each window of length $w$ is captured with probability $p_0$, record $p_0$ with the segment.
2. **Inclusion probabilities:** if an observation $x_i$ was captured with probability $\pi(x_i)$, an unbiased estimate of a population mean of $f$ uses inverse-probability weighting (Horvitz–Thompson style):

$$\hat{\mu} = \frac{1}{N}\sum_{i=1}^{N} \frac{f(x_i)}{\pi(x_i)}$$

where $N$ is the size of the full population, estimable from logged operating time. This requires $\pi(x_i) > 0$ for everything you wish to estimate, and weights can have high variance when $\pi$ is small. Recording the rule and probability at capture time is far easier than reconstructing it later.

#### Capture Decision Flow

```mermaid
flowchart TD
    A["Event or baseline timer fires"] --> B{"Matches a trigger rule?"}
    B -->|no| C["Data expires from ring buffer"]
    B -->|yes| D["Freeze pre-trigger window and record post-trigger window"]
    D --> E{"Within edge quota and rate budget?"}
    E -->|no| F["Downgrade profile or drop"]
    F --> H["Increment drop counter and emit meta-event"]
    E -->|yes| G["Assign class, TTL, priority, inclusion probability"]
    G --> I{"People present or restricted site?"}
    I -->|yes| J["Redact or restrict before upload"]
    I -->|no| K["Seal segment: checksum, sign, tag with policy version"]
    J --> K
    K --> L["Queue by priority and upload with retries"]
    L --> M["Cloud verifies, tiers, and expires by TTL unless on legal hold"]
```

---

### Edge Architecture and Real-Time Safety

(svg_diagram) The following diagram shows the path from capture on the robot through tiered cloud retention.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 410" width="100%" role="img" aria-label="Tiered logging and retention architecture">
<title>Tiered Logging and Retention Architecture (svg_diagram)</title>
<rect x="0" y="0" width="860" height="410" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Tiered Logging and Retention Architecture (svg_diagram)</text>
<text x="20" y="52" font-family="Helvetica, Arial, sans-serif" font-size="12" font-weight="bold" fill="#1565c0">EDGE (ROBOT)</text>
<rect x="20" y="60" width="140" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="90" y="91" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Sensors + Nodes</text>
<text x="90" y="111" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">non-RT tap</text>
<rect x="190" y="60" width="140" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="260" y="91" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Ring Buffer</text>
<text x="260" y="111" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">pre-trigger window</text>
<rect x="360" y="60" width="140" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="430" y="91" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Trigger Engine</text>
<text x="430" y="111" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">rules + baseline</text>
<rect x="530" y="60" width="140" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="600" y="91" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Local Store</text>
<text x="600" y="111" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">quota + eviction</text>
<rect x="700" y="60" width="140" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="770" y="91" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Uplink Queue</text>
<text x="770" y="111" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">priority + retry</text>
<line x1="160" y1="95" x2="188" y2="95" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="330" y1="95" x2="358" y2="95" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="500" y1="95" x2="528" y2="95" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="670" y1="95" x2="698" y2="95" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="770" y1="130" x2="770" y2="218" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<text x="20" y="202" font-family="Helvetica, Arial, sans-serif" font-size="12" font-weight="bold" fill="#2e7d32">CLOUD (FLEET BACKEND)</text>
<rect x="700" y="220" width="140" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="770" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Ingest Gateway</text>
<text x="770" y="271" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">checksum verify</text>
<rect x="530" y="220" width="140" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="600" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Hot Tier</text>
<text x="600" y="271" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">0-30 d full fidelity</text>
<rect x="360" y="220" width="140" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="430" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Warm Tier</text>
<text x="430" y="271" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">30-90 d reduced</text>
<rect x="190" y="220" width="140" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="260" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Cold Tier</text>
<text x="260" y="271" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">90-365 d curated</text>
<rect x="20" y="220" width="140" height="70" rx="8" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<text x="90" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Expiry</text>
<text x="90" y="271" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">TTL + tombstone</text>
<line x1="700" y1="255" x2="672" y2="255" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="530" y1="255" x2="502" y2="255" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="360" y1="255" x2="332" y2="255" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="190" y1="255" x2="162" y2="255" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="325" width="820" height="60" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="430" y="351" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" fill="#111111">Cross-cutting: Policy-as-Code · Legal Hold · Encryption and Signing</text>
<text x="430" y="371" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" fill="#111111">Access Audit · Privacy Redaction · Logging Health Metrics</text>
</svg>

#### Real-Time Isolation

The control loop must not wait on logging. Common design rules:

- Run logging in separate threads or processes at lower priority than control. Hand data over through a **single-producer single-consumer lock-free queue** with preallocated memory.
- Define the overflow behavior explicitly. **Drop-newest** preserves history, **drop-oldest** preserves recency. Count every drop and emit a meta-event so analysts know the data has a hole.
- Avoid dynamic allocation, blocking I/O, and unbounded string formatting on real-time threads.
- Throttle repetitive warnings so one fault cannot flood storage.
- Bound the logger's CPU and memory, for example with cgroup limits, so a logging bug cannot starve perception or planning.
- Keep safety-critical event recording on the most reliable path available, ideally independent of the general-purpose logging stack.

#### Local Storage Management

| Mechanism | Purpose |
| --- | --- |
| **Per-class quotas** | Prevent debug logs from evicting safety logs |
| **Segmented files** | Bound loss on corruption or power failure (for example 30 to 120 s per segment) |
| **Atomic finalize** | Write to a temporary name, flush, then rename on completion so uploaders never see partial files |
| **Watermarks** | At a high watermark (for example 80 percent), throttle low-priority capture and evict. At a critical watermark (for example 95 percent), stop non-safety capture |
| **Eviction order** | Oldest, lowest priority, already-uploaded segments first. Never evict below a safety class's guaranteed minimum |
| **Upload-before-evict** | Do not evict un-uploaded high-priority segments except in a declared, counted emergency |

These watermark percentages are illustrative starting points, so tune them with measurements.

---

### Hands-On: ROS 2 and MCAP Recording

**MCAP** is a chunked, indexed container for timestamped multi-topic messages with embedded schemas. It supports compression and is usable independent of ROS. `rosbag2` is the ROS 2 recording tool, and it can use MCAP as a storage plugin.

```bash
# Rolling segments: new file every 60 s or 512 MiB, zstd-compressed per file
ros2 bag record -s mcap \
  --max-bag-duration 60 \
  --max-bag-size 536870912 \
  --compression-mode file --compression-format zstd \
  -o /data/ring/seg \
  /joint_states /tf /diagnostics /camera/image_compressed

# Inspect and verify a segment
ros2 bag info /data/ring/seg
mcap info /data/ring/seg/seg_0.mcap
mcap doctor /data/ring/seg/seg_0.mcap
```

[Version-dependent] Option names, defaults, storage plugins, and available features such as snapshot mode (which buffers data in memory and writes only when a snapshot service is called) differ across ROS 2 distributions. Verify with `ros2 bag record --help` on the installed distribution.

Per-node log levels and rate-limited logging:

```bash
# Raise one node to DEBUG while keeping the rest at INFO
ros2 run my_pkg my_node --ros-args --log-level info --log-level my_node:=debug
```

```cpp
// Throttle: at most once every 2000 ms
RCLCPP_WARN_THROTTLE(this->get_logger(), *this->get_clock(), 2000,
                     "Localization covariance high: %.3f", cov);
```

#### Structured Logging

Free-text logs are hard to query. Emit one JSON object per event with a stable schema:

```json
{"ts":"2026-10-24T03:41:07.512Z","mono_ns":918273645123,"level":"WARN","robot_id":"amr-12","sw":"nav@4.2.1","policy":"3.2.0","event":"localization_degraded","cov_xy":0.42,"map_id":"site3-r17","trace_id":"b7e1c0"}
```

Rules: use stable field names and units, include correlation identifiers, never log secrets, and sanitize externally supplied strings to prevent log injection.

---

### Policy as Code

Keep the policy in a version-controlled file, validate it in CI, and roll it out to robots with staged deployment and rollback. Every segment records the policy version that produced it.

```yaml
policy:
  id: robot-logging
  version: 3.2.0
  owner: platform-data
  effective: 2026-10-24

profiles:
  full:     {streams: [rgb, depth, lidar, joint_state, tf, diagnostics], codec: h264}
  reduced:  {streams: [rgb_lowres, joint_state, tf, diagnostics], codec: h264}
  minimal:  {streams: [joint_state, tf, diagnostics]}

classes:
  diagnostic:
    min_level: INFO
    edge:  {retention_days: 7,  quota_gb: 5}
    cloud: {retention_days: 90}
  safety:
    edge:  {protected: true, quota_gb: 20}
    cloud: {retention_days: 1825, legal_review: required}   # placeholder; set by safety case
  event_clip:
    edge:  {retention_days: 3,  quota_gb: 200}
    cloud:
      tiers:
        - {name: hot,  days: 30,  fidelity: as_captured}
        - {name: warm, days: 365, fidelity: reduced}
  baseline:
    edge:  {retention_days: 3}
    cloud: {retention_days: 180}

triggers:
  - {name: estop,          when: "event == 'estop'",             pre_s: 60, post_s: 30, profile: full,    class: safety,     priority: 0}
  - {name: near_miss,      when: "min_obstacle_dist_m < 0.3",    pre_s: 30, post_s: 30, profile: full,    class: event_clip, priority: 1}
  - {name: operator_flag,  when: "event == 'operator_flag'",     pre_s: 30, post_s: 30, profile: reduced, class: event_clip, priority: 2}
  - {name: low_confidence, when: "policy_confidence < 0.35 for 2s", pre_s: 10, post_s: 10, profile: reduced, class: event_clip, priority: 3}

baseline:
  window_s: 60
  probability: 0.02          # illustrative; recorded as inclusion probability
  profile: reduced
  class: baseline

budgets:
  per_robot_gb_per_day: 30
  on_exceed: downgrade_profile_then_drop_lowest_priority

privacy:
  anonymize_before_upload: [rgb, rgb_lowres]
  restricted_sites: {raw_video_upload: false}

integrity:
  segment_checksum: sha256
  sign_segments: true
```

Values such as 1825 days and 0.02 are placeholders. Real values come from the safety case, legal and privacy review, and cost analysis.

---

### Reference Implementation: Policy Engine, Pre-Trigger Buffer, Audit Chain

#### Trigger-to-Retention Decision

```python
from dataclasses import dataclass
from enum import Enum


class Retention(Enum):
    EPHEMERAL = "ephemeral"
    STANDARD = "standard"
    EXTENDED = "extended"


@dataclass(frozen=True)
class Rule:
    pre_s: float
    post_s: float
    retention: Retention
    ttl_days: int
    priority: int  # 0 = upload first


@dataclass(frozen=True)
class Event:
    kind: str
    severity: int            # 0 (info) .. 5 (critical)
    people_present: bool = False


RULES = {
    "estop":          Rule(60, 30, Retention.EXTENDED, 365, 0),
    "near_miss":      Rule(30, 30, Retention.EXTENDED, 365, 1),
    "low_confidence": Rule(10, 10, Retention.STANDARD, 90, 3),
    "operator_flag":  Rule(30, 30, Retention.STANDARD, 90, 2),
}


def decide(ev: Event) -> dict:
    rule = RULES.get(ev.kind)
    if rule is None:
        return {"capture": False, "retention": Retention.EPHEMERAL.value}
    retention, ttl, prio = rule.retention, rule.ttl_days, rule.priority
    if ev.severity >= 4 and retention is Retention.STANDARD:
        retention, ttl, prio = Retention.EXTENDED, 365, min(prio, 1)
    return {
        "capture": True,
        "window_s": rule.pre_s + rule.post_s,
        "retention": retention.value,
        "ttl_days": ttl,
        "upload_priority": prio,
        "anonymize_before_upload": ev.people_present,
    }


for e in [Event("estop", 5),
          Event("low_confidence", 4, people_present=True),
          Event("low_confidence", 1),
          Event("heartbeat", 0)]:
    print(e.kind, e.severity, decide(e))
```

**Output**

```text
estop 5 {'capture': True, 'window_s': 90, 'retention': 'extended', 'ttl_days': 365, 'upload_priority': 0, 'anonymize_before_upload': False}
low_confidence 4 {'capture': True, 'window_s': 20, 'retention': 'extended', 'ttl_days': 365, 'upload_priority': 1, 'anonymize_before_upload': True}
low_confidence 1 {'capture': True, 'window_s': 20, 'retention': 'standard', 'ttl_days': 90, 'upload_priority': 3, 'anonymize_before_upload': False}
heartbeat 0 {'capture': False, 'retention': 'ephemeral'}
```

#### Time-Bounded Pre-Trigger Buffer

This Python version illustrates the logic. A production implementation would use preallocated memory and a lock-free structure in C++ or Rust.

```python
from collections import deque


class PreTriggerBuffer:
    def __init__(self, horizon_s: float):
        self.horizon_ns = int(horizon_s * 1e9)
        self._q: deque[tuple[int, bytes]] = deque()
        self._bytes = 0

    def push(self, t_ns: int, payload: bytes) -> None:
        self._q.append((t_ns, payload))
        self._bytes += len(payload)
        cutoff = t_ns - self.horizon_ns
        while self._q and self._q[0][0] < cutoff:
            _, old = self._q.popleft()
            self._bytes -= len(old)

    def snapshot(self) -> list[tuple[int, bytes]]:
        return list(self._q)

    @property
    def size_bytes(self) -> int:
        return self._bytes


buf = PreTriggerBuffer(horizon_s=2.0)
for i in range(500):                       # 5 s of 1 kB messages at 100 Hz
    buf.push(i * 10_000_000, b"x" * 1000)
print(len(buf.snapshot()), buf.size_bytes)
```

**Output**

```text
201 201000
```

The buffer holds 2 s of history, which is 201 messages (both endpoints inclusive at 10 ms spacing).

#### Tamper-Evident Audit Chain

A hash chain links each entry to its predecessor:

$$h_i = H\left(h_{i-1}\,\Vert\,e_i\right), \qquad h_0 = \text{genesis}$$

Altering any past entry changes every later hash. A chain provides tamper **evidence**, not prevention. To make it meaningful, sign or externally anchor the latest hash so an attacker cannot rewrite the whole chain.

```python
import hashlib
import json

GENESIS = "0" * 64


def chain_append(prev_hash: str, entry: dict) -> tuple[str, str]:
    body = json.dumps(entry, sort_keys=True, separators=(",", ":"))
    return hashlib.sha256((prev_hash + body).encode()).hexdigest(), body


def build_chain(entries):
    prev, out = GENESIS, []
    for e in entries:
        h, body = chain_append(prev, e)
        out.append((body, h))
        prev = h
    return out


def verify_chain(chain) -> bool:
    prev = GENESIS
    for body, h in chain:
        if hashlib.sha256((prev + body).encode()).hexdigest() != h:
            return False
        prev = h
    return True


entries = [
    {"seq": 1, "actor": "svc-uploader", "action": "export", "obj": "ep_001"},
    {"seq": 2, "actor": "analyst-17",   "action": "read",   "obj": "ep_001"},
    {"seq": 3, "actor": "svc-expiry",   "action": "delete", "obj": "ep_000"},
]
chain = build_chain(entries)
print("valid:", verify_chain(chain))

tampered = list(chain)
tampered[1] = (tampered[1][0].replace('"read"', '"none"'), tampered[1][1])
print("valid after edit:", verify_chain(tampered))
```

**Output**

```text
valid: True
valid after edit: False
```

---

### Retention Design

#### Tiered Retention

Retention is usually graduated. Data starts at full fidelity in fast storage, moves to cheaper storage and lower fidelity, and eventually expires or survives only as summaries.

| Class | Edge retention | Cloud retention (illustrative placeholders) | Rationale |
| --- | --- | --- | --- |
| Debug / trace logs | Hours to days (ring) | Not uploaded unless triggered | Short debugging value, high volume |
| Operational logs (INFO and above) | About 7 days | 30 to 90 days | Troubleshooting window |
| Raw telemetry | Days | 15 to 30 days raw, then downsampled for 13 months or more | Seasonal and long-term trend comparison |
| Safety / black-box events | Protected until uploaded | Years, per safety case and regulation | Incident investigation and certification evidence |
| Audit and access logs | Until uploaded | At least 1 year, often longer per compliance regime | Security and accountability |
| Sensor event clips | Days | 30 d full fidelity, then reduced fidelity up to 365 d | ML value versus cost |
| Baseline samples | Days | 6 to 12+ months | Nominal-behavior coverage |
| Curated training episodes | Not applicable | Life of dependent models plus an audit period | Reproducibility and re-training |
| Data containing personal information | Minimum necessary | Shortest justified, with anonymized derivatives retained longer | Privacy |

Every number is a placeholder. Minimum retention comes from safety, contractual, and legal duties. Maximum retention comes from privacy obligations and cost. Applicable requirements vary by jurisdiction, industry, and product category, so confirm them with safety, legal, and compliance owners.

#### Steady-State Storage and Cost

If tier $i$ receives $\Lambda_i$ units of data per day and keeps it for $T_i$ days, the steady-state footprint (once the oldest data has aged out) is

$$S_i = \Lambda_i\, T_i, \qquad S = \sum_i S_i$$

With price $p_i$ per GB-month for that tier, monthly storage cost is

$$C_{\text{month}} = \sum_i S_i\, p_i$$

Reducing fidelity by a factor $\rho \in (0,1]$ when data moves to a later tier gives $\Lambda_{i+1} = \rho\,\Lambda_i$ (assuming all data moves on). This is why a short full-fidelity window plus a long reduced-fidelity window is much cheaper than keeping everything at full fidelity for a year. Storage cost excludes request, retrieval, replication, and network egress charges, which can matter for large fleets.

#### Fidelity Reduction

| Transition | Technique | Irreversibility note |
| --- | --- | --- |
| Full to reduced | Lower resolution or frame rate, higher compression, drop depth and raw point clouds, keep poses | Permanent loss of detail |
| Reduced to summary | Keep detections, embeddings, trajectories, statistics | Cannot reconstruct raw data |
| Summary to aggregate | Fleet-level metrics and histograms | Loses per-episode context |

Before downgrading or deleting, check that no frozen evaluation set, active model lineage, open incident, or legal hold references the data.

#### Lifecycle Rules in Object Storage

Cloud object stores can transition and expire objects automatically. This example uses the S3 lifecycle configuration format. Equivalent features exist on other providers, but syntax, minimum storage durations, and storage-class names differ.

```json
{
  "Rules": [
    {
      "ID": "standard-class-90d",
      "Status": "Enabled",
      "Filter": {"And": {"Prefix": "raw/", "Tags": [{"Key": "retention_class", "Value": "standard"}]}},
      "Transitions": [{"Days": 30, "StorageClass": "STANDARD_IA"}],
      "Expiration": {"Days": 90}
    },
    {
      "ID": "extended-class-365d",
      "Status": "Enabled",
      "Filter": {"And": {"Prefix": "raw/", "Tags": [{"Key": "retention_class", "Value": "extended"}]}},
      "Transitions": [
        {"Days": 30, "StorageClass": "STANDARD_IA"},
        {"Days": 90, "StorageClass": "GLACIER_IR"}
      ],
      "Expiration": {"Days": 365}
    },
    {
      "ID": "abort-incomplete-uploads",
      "Status": "Enabled",
      "Filter": {"Prefix": "raw/"},
      "AbortIncompleteMultipartUpload": {"DaysAfterInitiation": 7}
    }
  ]
}
```

```bash
aws s3api put-bucket-lifecycle-configuration \
  --bucket robot-logs --lifecycle-configuration file://lifecycle.json
```

The upload step tags each object with `retention_class` from the capture decision. Use the provider's immutable-hold feature (for example object-level legal hold) for held data, and verify how that feature interacts with lifecycle expiration on your platform.

#### Which Clock Starts the TTL

Decide and document whether the TTL counts from **capture time** or **ingestion time**. Robots can upload days after capture, so capture-time TTLs may expire data soon after arrival. Ingestion-time TTLs are easier to operate but may retain data longer than intended. Whichever is chosen, store both timestamps.

---

### Privacy, Security, and Compliance

- **Personal data:** cameras, microphones, location traces, and operator identifiers can be personal data. Apply data minimization and storage limitation, two principles found in data-protection regimes such as the GDPR. Obligations differ by jurisdiction and are not legal advice here.
- **Redact early:** blur faces and license plates, mask audio, and drop restricted-area streams on the robot before upload where feasible, as a versioned processing step recorded with the segment.
- **Access control:** least privilege per class. Raw video and audio are restricted far more tightly than metrics. Log all reads and exports to the audit log.
- **Encryption and authentication:** encrypt at rest and in transit, authenticate robots with per-device credentials, and rotate keys.
- **Secrets hygiene:** scrub tokens, passwords, and credentials from logs and parameter dumps.
- **Integrity:** per-segment checksums, signed manifests, and tamper-evident audit chains.
- **Site restrictions:** some locations or customers forbid raw video leaving the premises. The policy must support per-site overrides with an enforcement point on the robot.
- **Purpose binding:** retained data should only be used for the purposes declared at collection. Record the purpose and consent basis alongside the data.

---

### Legal Hold, Incident Forensics, and Chain of Custody

When an incident occurs, normal expiry must be suspended for the relevant data.

1. **Freeze:** place a legal hold on the affected segments, related telemetry, configuration history, software build artifacts, and audit logs. Holds override TTLs.
2. **Preserve context:** capture the policy version, calibration, map versions, and software versions in effect.
3. **Maintain custody:** record every access and export in a tamper-evident log, and work on copies, not originals.
4. **Release:** a hold ends only by an authorized, logged decision, after which normal TTLs resume.
5. **Replayability:** retain enough inputs to replay the incident offline. If raw data would normally expire before an investigation closes, the hold must outlast it.

---

### Deletion and Lineage

Deleting data is easy for one file and hard for a system of derived artifacts.

| Concern | Practice |
| --- | --- |
| **Derived data** | Track lineage from raw segments to clips, caches, labels, and datasets so deletion can propagate |
| **Backups and replicas** | Include them in the deletion process, and define a bounded time for removal |
| **Dataset manifests** | A manifest is a machine-readable list of episodes and hashes defining a dataset version. Mark deleted episodes with a tombstone rather than silently dropping them, so version history stays explainable |
| **Trained models** | Record which data trained which model. If erasure obligations extend to models, decide whether to retrain, document, or apply other remedies. This is a legal and technical question to settle in advance |
| **Evidence of deletion** | Log deletions, and periodically verify that expired data is actually gone |
| **Garbage collection** | Remove objects only when no tagged dataset version, model card, hold, or open investigation references them |

For machine learning, there is an additional tension. Deleting raw data that a deployed model was trained on can prevent retraining or auditing. Tie the retention of training data and manifests to the model's lifecycle, and keep small artifacts (manifests, statistics, split definitions, dataset cards) much longer than bulk bytes.

---

### Operating the Logging System

The logging pipeline needs its own monitoring, because failures there are silent until someone needs the data.

| Metric | Why it matters |
| --- | --- |
| Drop count and drop rate by class | Detects overloaded queues and data holes |
| Ring-buffer high-water mark | Shows whether pre-trigger windows are truly achievable |
| Segment write latency (p99) | Detects storage stalls that may affect the system |
| Local disk usage per class | Predicts quota exhaustion |
| Upload backlog age and size | Detects connectivity or bandwidth problems |
| Checksum or signature failures | Detects corruption or tampering |
| Trigger rates per rule per robot | Detects noisy triggers or silent ones |
| Policy version distribution | Shows rollout progress and stragglers |
| Expiry job success and lag | Confirms retention is actually enforced |

**Service-level objectives (examples):** "99 percent of priority-0 segments are uploaded within 4 hours", "no safety-class drops", "expiry jobs complete within 24 hours of TTL".

**Testing**

- **Fault injection:** fill the disk, cut the uplink, jump the clock, kill the logger process, and cut power mid-write. Verify bounded loss, correct drop counting, and that segments recover. Tools such as `mcap doctor` and the `mcap` recovery commands can help [version-dependent].
- **Real-time impact tests:** confirm control-loop deadlines hold under maximum logging load.
- **Policy tests in CI:** validate the policy file, check budgets against recorded rate profiles, and simulate trigger scenarios.
- **Retention audits:** sample stored data and confirm it matches the declared TTL, tier, and tags.
- **Restore drills:** periodically retrieve archived data and verify it can be read and replayed.

---

### Worked Example: Warehouse Robot Fleet

**Scenario:** 50 autonomous mobile robots at one site, 8 h operating shifts, uploading over a 16 h off-shift window. Event rate is 6 events per hour per robot with a 60 s window. Baseline telemetry is 0.05 MB/s.

**Step 1: Naive profile.** Every clip at 15 MB/s gives 44.64 GB/day/robot (computed above), which needs about 6.2 Mbit/s per robot or about 310 Mbit/s for the fleet. This is likely too much for a typical site uplink.

**Step 2: Priority-dependent clip profiles.** Suppose 30 percent of events are high priority at 15 MB/s (`full`) and 70 percent use the `reduced` profile at 5 MB/s:

$$\bar{R}_{\text{clip}} = 0.3 \times 15 + 0.7 \times 5 = 8 \text{ MB/s}$$



$$V_{\text{clips}} = 6 \times 8 \times 60 \times 8 = 23{,}040 \text{ MB}$$

Adding the 1,440 MB baseline gives $V_{\text{day}} = 24{,}480$ MB $= 24.48$ GB per robot per day.

**Step 3: Uplink.** $24{,}480 / 57{,}600 = 0.425$ MB/s $= 3.4$ Mbit/s per robot, or $170$ Mbit/s for 50 robots before margin.

**Step 4: Cloud ingest and retention.** Fleet ingest is $24.48 \times 50 = 1{,}224$ GB/day $= 1.224$ TB/day. Keep full fidelity for 30 days and retain 10 percent for 365 days at reduced fidelity ($\rho = 0.1$):

| Tier | Daily ingest | Retention | Steady-state size |
| --- | --- | --- | --- |
| Hot / warm (as captured) | 1.224 TB/day | 30 d | $1.224 \times 30 = 36.72$ TB |
| Reduced / cold | 0.1224 TB/day | 365 d | $0.1224 \times 365 = 44.68$ TB |
| **Total** |  |  | **about 81.4 TB** |

**Step 5: Illustrative cost.** Assume $0.023 per GB-month for the standard tier and $0.004 per GB-month for the archive tier. These are placeholder prices, not quotes, and they exclude request, retrieval, and egress charges:

- Standard: $36{,}720 \times 0.023 \approx 844.56$
- Archive: $44{,}676 \times 0.004 \approx 178.70$
- Total: about $1,023 per month

**Step 6: Policy decisions that follow.**

- E-stops and near-misses use the `full` profile and upload first.
- Low-confidence and operator-flag clips use `reduced`.
- A 2 percent baseline sampling probability is logged as an inclusion probability, so downstream training can reweight or at least stratify.
- Safety-class logs sit in protected local storage and a separate retention path.
- Faces are blurred on the robot before upload.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Logging on the control thread | Missed deadlines, unsafe behavior | Lock-free queues, separate low-priority logger |
| Blocking on disk full | Cascading failure | Quotas, watermarks, explicit drop policy |
| Only recording failures | Biased datasets, no nominal baseline | Baseline sampling with recorded inclusion probability |
| No policy version in segments | Cannot interpret selection effects | Stamp policy version on every segment |
| Unbounded debug logging | Disk exhaustion, noise | Rate limiting, per-class quotas, level control |
| One retention period for everything | Wasted cost or lost evidence | Per-class TTLs and tiering |
| TTL clock ambiguity | Data expires before use or lingers too long | Define capture-time versus ingestion-time TTL and store both |
| Retention applied only in the cloud | Edge disks retain sensitive data indefinitely | Define and enforce edge retention too |
| Ignoring derived data | Deleted raw data still lives in caches and datasets | Lineage-driven deletion |
| Deleting training data of deployed models | Cannot retrain or audit | Retain manifests, statistics, and lineage; align with model lifecycle |
| Unprotected raw video | Privacy breach | Edge redaction, encryption, access control |
| No tamper evidence | Audit logs not trusted | Hash chains, signing, external anchoring |
| Wall-clock-only timestamps | Misordered events after clock jumps | Log monotonic and wall-clock time |
| Never testing restore | Archives unreadable when needed | Scheduled restore and replay drills |
| Silent logger failure | Missing data discovered too late | Logging health metrics and alerts |

---

### Implementation Checklist

1. Classify logs by purpose and assign owners, consumers, and requirements to each class.
2. Measure real data rates per stream and compute daily volume, edge capacity, uplink needs, and flash wear.
3. Define allowlisted scope, triggers, pre- and post-trigger windows, fidelity profiles, and budgets.
4. Add a baseline sampling stream and record inclusion probabilities.
5. Isolate logging from real-time control with bounded, non-blocking queues and counted drops.
6. Implement edge quotas, watermarks, segmenting, atomic finalize, and upload-before-evict rules.
7. Choose container formats and a schema, and standardize time bases, units, and frames.
8. Stamp each segment with robot, software, calibration, trigger, and policy-version metadata.
9. Define per-class retention tiers, fidelity reduction, TTL clock semantics, and lifecycle automation.
10. Implement privacy redaction, encryption, access control, and tamper-evident audit logging.
11. Define legal hold, incident preservation, and deletion propagation procedures.
12. Express the policy as versioned code with CI validation and staged rollout with rollback.
13. Monitor logging health, set SLOs, and run fault-injection and restore tests.
14. Review the policy on a schedule and after every significant incident or product change.

---

**Conclusion**

A logging policy decides what a robot remembers, and a retention policy decides how much of that memory survives. Both are architectural decisions, because they set safety evidence, privacy exposure, storage cost, and the data distribution that learned world models train on. Good designs use purpose-specific log classes, real-time-safe capture, event triggers combined with a baseline sample, tiered fidelity and lifetimes, strong privacy and integrity controls, and a policy that is versioned, tested, and observable like any other critical software.

**Related Topics**

- Dataset management, versioning, and manifest-based reproducibility
- Event-triggered and active data selection (uncertainty, novelty, disagreement)
- Fleet telemetry pipelines and observability for robotics
- Time synchronization and clock management (PTP, monotonic versus wall-clock time)
- MCAP, rosbag2, and recording-format internals
- Real-time-safe logging libraries and lock-free queues
- Privacy-preserving collection: anonymization, consent, and data-protection compliance
- Incident investigation, black-box recorders, and safety-case evidence
- Storage tiering, lifecycle automation, and cost modeling
- Selection bias, inverse-probability weighting, and off-policy data correction