## Monitoring Deployed Robot Performance


### Overview

**Monitoring deployed robot performance** is the continuous, systematic measurement of how robots and their AI components behave in production, covering task outcomes, safety, perception and control quality, system health, data quality, and business impact, together with the alerting, diagnosis, and feedback processes that turn those measurements into action. It is the operational counterpart to offline evaluation: offline tests estimate how a model *should* behave; monitoring reveals how the whole robotic system *actually* behaves in a changing physical world.

Monitoring is harder for robots than for typical web services or batch ML systems:

- **Ground truth is scarce and delayed**: there is often no immediate label saying whether a grasp, navigation decision, or detection was correct. Outcomes must be inferred from proxies (task completion, human interventions, downstream sensors) or sampled for review.
- **Closed-loop coupling**: the policy's actions change future observations, so failures compound and metrics are entangled with the policy's own behavior.
- **Physical, non-stationary environments**: lighting, wear, layout changes, seasonal effects, new objects, new people, and hardware degradation shift the input distribution continuously.
- **Heterogeneous fleets**: hardware revisions, calibrations, sites, payloads, and software versions all vary, so aggregate numbers hide subpopulation failures.
- **Constrained telemetry**: bandwidth, storage, and connectivity limit what can be sent; on-device aggregation and selective upload are necessary.
- **Safety stakes**: some anomalies demand immediate, automated protective action, not just a dashboard alert.
- **Privacy**: telemetry may include imagery of people and workplaces, which constrains what may be collected and retained.

**Key Points**

- Monitor **four layers together**: (1) *system health* (compute, sensors, actuators, network), (2) *model behavior* (confidence, drift, output statistics), (3) *task performance* (success, quality, efficiency, interventions), and (4) *safety and business outcomes*. Healthy infrastructure can coexist with a degraded policy, and vice versa.
- Because labels are scarce, rely on **proxy metrics, drift detection, sampling for human review, and controlled comparisons (cohorts, shadow mode, A/B)**.
- Tag all telemetry with **versions and context** (model, software, config, calibration, hardware, site, task) so regressions can be attributed.
- Alert design matters as much as metric design: poorly tuned alerts cause fatigue and missed incidents.
- Monitoring closes the loop with **fleet learning and CI**: detected failures become regression scenarios, training data, and rollout guardrails.

---

### Monitoring Architecture

```mermaid
flowchart LR
    subgraph Robot Edge
        SNS[Sensors and actuators] --> RT[Runtime: policy and safety layer]
        RT --> INST[Instrumentation: metrics, events, traces, logs]
        INST --> AGG[On-device aggregation and health monitors]
        AGG --> SAFE[Local protective actions and fallback]
        AGG --> BUF[Buffered telemetry store]
        RT --> TRG[Data-selection triggers]
        TRG --> BUF
    end
    BUF -->|Opportunistic uplink| ING[Telemetry ingestion gateway]
    subgraph Backend
        ING --> TS[(Time-series store)]
        ING --> EV[(Event and log store)]
        ING --> OBJ[(Object store for clips and snapshots)]
        TS --> DASH[Dashboards and fleet views]
        TS --> DET[Anomaly, drift, and regression detectors]
        EV --> DET
        DET --> ALR[Alert manager and on-call routing]
        DET --> TRI[Incident triage and failure clustering]
        OBJ --> TRI
        TRI --> LRN[Fleet-learning pipeline and regression suite]
        INV[Fleet inventory and version registry] --- DASH
        INV --- DET
    end
    ALR --> OPS[Operators and engineers]
    ALR -.rollback or halt commands.-> RT
```

The architecture has three timescales of response:

| Timescale | Mechanism | Example |
| --- | --- | --- |
| Milliseconds to seconds | On-device protective logic | Watchdog trips, safe stop on perception failure |
| Minutes to hours | Fleet alerting and automated rollout actions | Canary guardrail breach triggers rollback |
| Days to weeks | Analysis and retraining loop | Failure clustering leads to new data and model version |

---

### The Signal Taxonomy: What to Monitor

Signals are grouped by layer. Each layer answers a different question.

| Layer | Question | Example signals |
| --- | --- | --- |
| Infrastructure and hardware | Is the platform healthy? | CPU/GPU load, memory, temperature, battery, storage, network quality, sensor status, motor currents |
| Real-time execution | Are timing budgets met? | Control loop period and jitter, inference latency (p95/p99/max), deadline misses, queue depths, dropped frames |
| Perception | Are sensors and perception outputs sane? | Image quality, depth valid ratio, detection counts and confidence, calibration residuals, tracking stability |
| Planning and control | Is motion reasonable? | Path deviations, tracking error, jerk, saturation events, replan rate, oscillation |
| Learned-model behavior | Is the model operating within its competence? | Confidence/entropy, ensemble disagreement, embedding-distance novelty, action statistics |
| Task performance | Is the robot achieving goals? | Success rate, cycle time, throughput, retries, error codes, quality defects |
| Human interaction and safety | Is operation safe and accepted? | Interventions, remote-assist requests, protective stops, near-misses, proximity events |
| Business outcomes | Is it delivering value? | Uptime/availability, units processed, cost per task, downtime, rework |
| Data and pipeline | Is the learning loop healthy? | Segments flagged/uploaded, upload backlog, label coverage |
| Update health | Are releases behaving? | Update success, rollback counts, version distribution |

#### Golden Signals Adapted for Robots

Borrowing from service monitoring (latency, traffic, errors, saturation) and adapting to robotics:

| Golden signal | Robotics interpretation |
| --- | --- |
| Latency | Sensor-to-actuation latency, inference tail latency, task cycle time |
| Traffic | Task rate, throughput, active robot count |
| Errors | Task failures, exceptions, error codes, protective stops, interventions |
| Saturation | Compute/memory/thermal headroom, battery, network and storage pressure |
| Safety (added) | Near-misses, limit violations, violations of safety envelopes |
| Quality (added) | Accuracy of placement, defects, precision relative to spec |

---

### Task Performance Metrics

Task metrics should be defined precisely, measured consistently, and paired with uncertainty.

| Metric | Definition | Notes |
| --- | --- | --- |
| Success rate | Successful task attempts divided by total attempts | Requires a reliable success detector (sensor rule, learned classifier, downstream confirmation) |
| First-attempt success | Success without retry | Separates capability from recovery behavior |
| Intervention rate | Human takeovers per task, per hour, or per distance | A primary field metric for learned autonomy |
| Mean distance/time between interventions (MDBI/MTBI) | Operating exposure per intervention | Common for mobile and driving robots |
| Cycle time / throughput | Time per task; tasks per hour | Watch percentiles, not only the mean |
| Retry and recovery rate | Fraction requiring recovery behaviors | Early indicator of degradation |
| Quality/accuracy | Placement error, defect rate, pick accuracy | Ground truth from downstream sensors or QA sampling |
| Coverage / completion | Area covered, tasks completed per shift | For cleaning, inspection, delivery |
| Availability | Fraction of scheduled time robots are operational | Combine failures, maintenance, and blocked states |
| Mean time between failures (MTBF) and mean time to repair (MTTR) | Reliability metrics | Track hardware and software separately |

Availability can be expressed as:

$$A = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$$

#### Uncertainty in Rate Metrics

Rates measured over limited attempts are noisy. For $n$ attempts with $k$ successes, report an interval such as the **Wilson score interval** for the success probability:

$$\frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}, \quad \hat{p} = \frac{k}{n}$$

For rare events with exposure (interventions per hour, safety events per operating hour), model counts as Poisson with rate $\lambda$ and exposure $T$; exact (Garwood) or Bayesian intervals are preferable to normal approximations at low counts [Inference: appropriate method depends on event frequency].

**Example: Computing Version-Tagged Task Metrics With Intervals**

```python
import math
from collections import defaultdict

def wilson(k, n, z=1.96):
    if n == 0:
        return (0.0, 1.0)
    p = k / n
    d = 1 + z**2 / n
    c = (p + z**2 / (2 * n)) / d
    h = z * math.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / d
    return (c - h, c + h)

def summarize(events):
    """events: list of dicts with model_version, site, success, intervened, hours."""
    groups = defaultdict(lambda: {"n": 0, "k": 0, "iv": 0, "hours": 0.0})
    for e in events:
        g = groups[(e["model_version"], e["site"])]
        g["n"] += 1
        g["k"] += int(e["success"])
        g["iv"] += int(e["intervened"])
        g["hours"] += e["hours"]
    out = {}
    for key, g in groups.items():
        lo, hi = wilson(g["k"], g["n"])
        out[key] = {"success": round(g["k"] / g["n"], 3),
                    "ci95": (round(lo, 3), round(hi, 3)),
                    "interventions_per_hr": round(g["iv"] / g["hours"], 3)}
    return out

events = (
    [{"model_version": "2.3.0", "site": "A", "success": i % 10 != 0, "intervened": i % 25 == 0, "hours": 0.05} for i in range(200)]
    + [{"model_version": "2.4.0", "site": "A", "success": i % 14 != 0, "intervened": i % 40 == 0, "hours": 0.05} for i in range(200)]
)
for k, v in summarize(events).items():
    print(k, v)
```

**Output**

```plaintext
('2.3.0', 'A') {'success': 0.9, 'ci95': (0.85, 0.933), 'interventions_per_hr': 0.8}
('2.4.0', 'A') {'success': 0.93, 'ci95': (0.886, 0.958), 'interventions_per_hr': 0.5}
```

*(In this synthetic example the intervals overlap, so the apparent improvement is not conclusive; that is exactly what intervals are for.)*

---

### Monitoring Model Behavior Without Labels

Because ground truth is scarce, model-level monitoring relies on proxies.

#### Confidence and Uncertainty Signals

- **Predictive confidence / entropy** of classifiers and detectors. Raw softmax confidence is often **miscalibrated** and can be high on out-of-distribution inputs, so treat it as a weak signal unless calibrated (temperature scaling, conformal methods).
- **Ensemble or MC-dropout disagreement** as an epistemic-uncertainty estimate (at added compute cost).
- **Action-distribution statistics** for generative or stochastic policies (variance across samples, multimodality).
- **Calibration monitoring**: on the subset with labels (sampled reviews, downstream confirmation), track expected calibration error (ECE):

$$\text{ECE} = \sum_{m=1}^{M} \frac{|B_m|}{N}\,\left|\operatorname{acc}(B_m) - \operatorname{conf}(B_m)\right|$$

where predictions are split into $M$ confidence bins $B_m$, $\operatorname{acc}$ is the empirical accuracy in a bin, and $\operatorname{conf}$ is the mean confidence.

#### Data and Concept Drift

| Drift type | Definition | Detection approach |
| --- | --- | --- |
| Covariate (input) drift | Distribution of inputs $P(x)$ changes | Compare feature/embedding distributions to a reference |
| Label/prior drift | Distribution of outcomes or classes changes | Track class frequencies, outcome rates |
| Concept drift | Relationship $P(y \mid x)$ changes | Needs labels or proxy outcomes; monitor performance metrics |
| Output/action drift | Distribution of model outputs shifts | Compare output statistics against baseline |
| Sensor drift/degradation | Calibration, noise, or optical properties change | Calibration residuals, image-quality statistics |

Common drift statistics between a reference distribution $P$ and a current distribution $Q$:

- **Population Stability Index (PSI)**: $\text{PSI} = \sum_i (q_i - p_i)\,\ln\frac{q_i}{p_i}$ over bins $i$.
- **Kullback–Leibler / Jensen–Shannon divergence**: $D_{KL}(P\|Q) = \sum_x P(x)\log\frac{P(x)}{Q(x)}$.
- **Kolmogorov–Smirnov test** for one-dimensional continuous features.
- **Wasserstein distance** for shape-aware comparisons.
- **Maximum Mean Discrepancy (MMD)** for high-dimensional embeddings.
- **Embedding-space monitoring**: encode frames with a fixed pretrained vision encoder and monitor distances to the training distribution (for example, Mahalanobis distance or k-nearest-neighbor distance), which is more informative than raw pixel statistics.

Rules of thumb for PSI (commonly quoted, not universal): below about 0.1 indicates little shift, 0.1 to 0.25 moderate shift, above 0.25 significant shift. Thresholds should be validated empirically for each feature and application [Inference].

**Example: Drift Monitoring With PSI and a KS Test**

```python
import numpy as np
from scipy import stats

def psi(reference, current, bins=10, eps=1e-6):
    edges = np.quantile(reference, np.linspace(0, 1, bins + 1))
    edges[0], edges[-1] = -np.inf, np.inf
    p = np.histogram(reference, edges)[0] / len(reference)
    q = np.histogram(current, edges)[0] / len(current)
    p, q = np.clip(p, eps, None), np.clip(q, eps, None)
    return float(np.sum((q - p) * np.log(q / p)))

rng = np.random.default_rng(0)
ref = rng.normal(0.0, 1.0, 5000)                   # e.g., a mean-brightness feature at training time
same = rng.normal(0.0, 1.0, 1500)                  # live data, no shift
shifted = rng.normal(0.6, 1.2, 1500)               # live data after lighting change

for name, cur in [("no_shift", same), ("shifted", shifted)]:
    ks = stats.ks_2samp(ref, cur)
    print(name, "PSI=%.3f" % psi(ref, cur), "KS p=%.2e" % ks.pvalue)
```

**Output** *(values vary with the random draws)*

```plaintext
no_shift PSI=0.0.. KS p=0.xx
shifted PSI=0.3.. KS p=1.xxe-xx
```

**Key Points**

- Drift detection says the *inputs changed*, not that *performance degraded*. Some drift is harmless and some performance loss occurs without input drift (concept drift). Pair drift alerts with outcome metrics.
- With large samples, statistical tests flag negligible shifts as "significant"; use **effect-size thresholds** (PSI, distance magnitudes) rather than p-values alone.
- Monitor drift *per cohort* (site, hardware, camera) since fleet-wide averages can hide a single drifting site.

#### Out-of-Distribution and Novelty Detection

- Compare live embeddings against a stored reference set or fitted density model.
- Use **novelty score** as both a monitoring signal and a data-selection trigger (novel segments are candidates for upload and labeling).
- For safety-relevant uses, **OOD detection should not be the sole safeguard**, because detectors have their own failure modes [Inference: reliability varies by method and domain]. Combine with independent sensing and conservative fallback behavior.

---

### Perception and Sensor Health Monitoring

Perception failures often originate in sensor problems, so instrument the sensors themselves.

| Sensor | Health checks |
| --- | --- |
| RGB camera | Frame rate and drops; mean/variance of intensity; saturation and underexposure fraction; blur (variance of Laplacian); lens occlusion/dirt detection; timestamp continuity |
| Depth / stereo | Valid-pixel ratio; depth noise; flying-pixel rate; consistency between stereo and monocular cues |
| LiDAR | Return count per scan; range histogram; intensity statistics; rotation rate; contamination/blockage indicators |
| IMU | Bias drift; noise level; saturation events; temperature effects |
| Encoders / joint sensors | Discontinuities, saturation, mismatch between commanded and measured motion |
| Force/torque and tactile | Offset drift; noise; saturation; contact-consistency checks |
| Localization | Covariance growth, innovation residuals, loop-closure statistics, relocalization events |
| Calibration | Reprojection error over time; hand-eye consistency checks; fiducial-based self-checks |

**Example: Lightweight On-Device Image Health Metrics**

```python
import numpy as np

def image_health(gray: np.ndarray) -> dict:
    """Cheap health indicators from a grayscale frame (uint8)."""
    g = gray.astype(np.float32)
    lap = (g[1:-1, :-2] + g[1:-1, 2:] + g[:-2, 1:-1] + g[2:, 1:-1] - 4 * g[1:-1, 1:-1])
    return {
        "mean": float(g.mean()),
        "dark_frac": float((gray < 10).mean()),
        "sat_frac": float((gray > 245).mean()),
        "sharpness": float(lap.var()),            # low value suggests blur or obstruction
    }

def image_alarm(m: dict) -> list:
    alarms = []
    if m["dark_frac"] > 0.6:
        alarms.append("underexposed_or_blocked")
    if m["sat_frac"] > 0.4:
        alarms.append("overexposed")
    if m["sharpness"] < 5.0:
        alarms.append("blurred_or_occluded")
    return alarms

rng = np.random.default_rng(0)
good = rng.integers(60, 200, (120, 160), dtype=np.uint8)
blocked = np.zeros((120, 160), dtype=np.uint8)
print(image_alarm(image_health(good)), image_alarm(image_health(blocked)))
```

**Output**

```plaintext
[] ['underexposed_or_blocked', 'blurred_or_occluded']
```

---

### Real-Time Execution and System Health

For control-critical systems, timing is a correctness property.

- **Control loop timing**: measure period, jitter, and overruns against the configured rate. Track maximum and high percentiles, not just averages.
- **Inference latency budget**: record model-only and end-to-end (sensor timestamp to actuation command) latency; alert on p95/p99/max regressions and on **deadline miss counts**.
- **Queue and buffer health**: message-queue depths, dropped messages, and staleness of inputs used for control (age of last camera frame at decision time).
- **Resource saturation**: CPU/GPU utilization, memory growth (leak detection), thermal throttling, power draw, storage headroom.
- **Middleware health**: ROS 2 node liveliness, topic rates against expected rates, QoS incompatibilities, executor delays.
- **Network quality**: latency, loss, throughput, reconnect frequency (matters for teleoperation, cloud-assisted inference, and telemetry).
- **Battery and power**: state of charge, discharge rate versus expected, degradation trends.

**Example: Rolling Tail-Latency Monitor With Deadline Misses**

```python
from collections import deque
import numpy as np

class LatencyMonitor:
    def __init__(self, window=500, budget_ms=40.0, hard_deadline_ms=80.0):
        self.buf = deque(maxlen=window)
        self.budget = budget_ms
        self.hard = hard_deadline_ms
        self.misses = 0
        self.total = 0

    def record(self, latency_ms: float):
        self.buf.append(latency_ms)
        self.total += 1
        if latency_ms > self.hard:
            self.misses += 1

    def snapshot(self):
        arr = np.array(self.buf)
        return {
            "p50": float(np.percentile(arr, 50)),
            "p95": float(np.percentile(arr, 95)),
            "p99": float(np.percentile(arr, 99)),
            "max": float(arr.max()),
            "miss_rate": self.misses / self.total,
            "p95_over_budget": bool(np.percentile(arr, 95) > self.budget),
        }

mon = LatencyMonitor()
rng = np.random.default_rng(1)
for _ in range(1000):
    mon.record(float(rng.gamma(shape=9.0, scale=3.0)))   # mean ~27 ms with a heavy-ish tail
print({k: (round(v, 2) if isinstance(v, float) else v) for k, v in mon.snapshot().items()})
```

**Output** *(values vary with the random draws)*

```plaintext
{'p50': 26.x, 'p95': 4x.x, 'p99': 5x.x, 'max': 7x.x, 'miss_rate': 0.0, 'p95_over_budget': True}
```

---

### Safety Monitoring

Safety monitoring has a different character from performance monitoring: some conditions require **immediate, automatic protective action**, and safety-rated functions must not depend on the learned component.

#### Layered Safety Observability

| Layer | Examples | Response |
| --- | --- | --- |
| Independent hardware safety | Safety laser scanners, light curtains, e-stop circuits, safety-rated torque/speed monitors | Stop/limit motion regardless of software state |
| Runtime assurance (monitors on the learned controller) | Envelope checks on commanded velocity/force/workspace; control barrier or shielding logic | Clamp or override unsafe actions; switch to fallback controller |
| Health-based degradation | Sensor failure, latency violation, localization loss | Reduce speed, stop, or hand off |
| Fleet-level safety analytics | Trends in near-misses, protective stops, force-limit hits by version and site | Halt rollout, open incident, add regression scenarios |

#### Runtime Assurance Pattern (Simplex-Style)

A common architecture pairs a high-performance learned controller with a simple, verifiable **safety controller** and a **decision module** that switches when a monitor detects the learned controller leaving a verified safe envelope.

```mermaid
flowchart TD
    OBS[Observations] --> LC[Learned controller: high performance]
    OBS --> SC[Safety controller: simple, verified]
    OBS --> MON[Runtime monitor: envelope and health checks]
    LC --> DM{Decision module}
    SC --> DM
    MON --> DM
    DM -->|Within envelope| ACT[Actuation from learned controller]
    DM -->|Violation or degraded health| FALL[Actuation from safety controller or safe stop]
    ACT --> ROB[Robot]
    FALL --> ROB
    MON -.events and counters.-> TEL[Telemetry: safety event logs]
```

Every activation of the fallback should be **logged as a safety-relevant event** with context (inputs, model version, monitor reason), since fallback-trigger rates are a leading indicator of policy problems even when no incident occurs.

**Example: Action Envelope Monitor With Fallback Counters**

```python
import numpy as np
from dataclasses import dataclass, field

@dataclass
class EnvelopeMonitor:
    v_max: float = 0.5          # m/s
    f_max: float = 30.0         # N
    workspace_min: np.ndarray = field(default_factory=lambda: np.array([-0.6, -0.6, 0.0]))
    workspace_max: np.ndarray = field(default_factory=lambda: np.array([0.6, 0.6, 0.8]))
    fallback_count: int = 0
    reasons: dict = field(default_factory=dict)

    def check(self, cmd_vel: np.ndarray, measured_force: float, target_pos: np.ndarray):
        problems = []
        if not (np.all(np.isfinite(cmd_vel)) and np.all(np.isfinite(target_pos))):
            problems.append("non_finite_command")
        else:
            if np.linalg.norm(cmd_vel) > self.v_max:
                problems.append("velocity_limit")
            if np.any(target_pos < self.workspace_min) or np.any(target_pos > self.workspace_max):
                problems.append("workspace_violation")
        if measured_force > self.f_max:
            problems.append("force_limit")
        for p in problems:
            self.reasons[p] = self.reasons.get(p, 0) + 1
        if problems:
            self.fallback_count += 1
        return problems

mon = EnvelopeMonitor()
print(mon.check(np.array([0.1, 0.0, 0.0]), 5.0, np.array([0.2, 0.1, 0.4])))
print(mon.check(np.array([0.9, 0.0, 0.0]), 35.0, np.array([0.2, 0.1, 0.9])))
print(mon.fallback_count, mon.reasons)
```

**Output**

```plaintext
[]
['velocity_limit', 'workspace_violation', 'force_limit']
1 {'velocity_limit': 1, 'workspace_violation': 1, 'force_limit': 1}
```

**Key Points**

- Safety-rated protective functions must be **independent** of the learning component, and their qualification follows applicable functional-safety standards. Software monitors described here add defense in depth but are not a substitute for certified safety functions.
- Track **leading indicators** (fallback activations, limit approaches, near-misses) and not only lagging incidents.
- Preserve **forensic data**: on any safety event, retain a rolling pre-event buffer (for example, the previous 30 to 60 seconds of sensor, state, action, and model-internal data) so incidents are reconstructable.

---

### Instrumentation and Telemetry Design

#### Telemetry Types

| Type | Description | Typical use |
| --- | --- | --- |
| Metrics | Numeric time series (counters, gauges, histograms) | Dashboards, alerting, trends |
| Events | Discrete occurrences with structured fields (intervention, fallback, task end) | Incident analysis, funnels |
| Logs | Text or structured log lines | Debugging |
| Traces | Causally linked timing across components | Latency diagnosis |
| Snapshots / clips | Sensor data around an event | Root-cause analysis, training data |
| Health reports | Periodic summary of device state | Inventory and fleet health |

#### Context Tagging (Dimensions)

Attach the following dimensions to metrics and events, taking care to control cardinality:

- Robot ID, hardware revision, embodiment
- Site, region, customer (subject to privacy/contract)
- Model bundle version, runtime/engine version, robot-software version, configuration hash, calibration version
- Task type, scenario/environment condition tags
- Ring/cohort (canary vs. control), experiment arm

High-cardinality tags (for example, per-episode IDs) belong in event/log stores, not in time-series labels, since they can overwhelm metric backends.

#### On-Device Aggregation and Sampling

- **Aggregate at the edge**: compute histograms, percentiles, and counters locally, and upload summaries at a fixed interval, which greatly reduces bandwidth versus raw streams.
- **Adaptive sampling**: increase detail when anomalies occur; keep low-rate baseline sampling always.
- **Rolling event buffers** ("flight recorder"): retain recent high-rate data in memory or ring storage, and persist/upload only when a trigger fires.
- **Store-and-forward**: durable local queues with backpressure, retention limits, and priority classes so safety events transmit ahead of routine telemetry.
- **Clock discipline**: synchronized timestamps (NTP/PTP) so cross-robot and cross-component analysis is meaningful.

#### Standards and Tooling

Commonly used building blocks include OpenTelemetry (metrics, logs, traces), Prometheus and compatible time-series databases (with remote-write for fleets), Grafana for dashboards, Loki/Elasticsearch/OpenSearch for logs, Fluent Bit/Vector for log shipping, MQTT or gRPC for constrained-device telemetry transport, ROS 2 diagnostics (`diagnostic_updater`, `diagnostic_aggregator`) and tools such as Foxglove and rosbag2/MCAP for robot-native data, plus cloud IoT platforms (AWS IoT, Azure IoT, Google Cloud IoT-style services) and robot-fleet platforms. Verify current capabilities and limits in each tool's documentation.

**Example: Structured Event Emission and Metric Registration (Python)**

```python
import json
import time
import uuid
from dataclasses import dataclass, asdict

@dataclass
class Context:
    robot_id: str
    hw_rev: str
    site: str
    model_version: str
    sw_version: str
    config_hash: str
    calib_version: str

class Telemetry:
    def __init__(self, ctx: Context, sink):
        self.ctx = ctx
        self.sink = sink
        self.counters = {}

    def inc(self, name: str, n: int = 1):
        self.counters[name] = self.counters.get(name, 0) + n

    def event(self, kind: str, **fields):
        rec = {"ts": time.time(), "event_id": str(uuid.uuid4()), "kind": kind,
               **asdict(self.ctx), **fields}
        self.sink(json.dumps(rec))

    def flush_metrics(self):
        rec = {"ts": time.time(), "kind": "metrics", **asdict(self.ctx), "counters": dict(self.counters)}
        self.sink(json.dumps(rec))
        self.counters.clear()

ctx = Context("R-0417", "hw3", "site-A", "2.4.0", "4.3.1", "c118", "c7")
tel = Telemetry(ctx, sink=print)
tel.inc("tasks_attempted", 3)
tel.inc("tasks_succeeded", 2)
tel.event("intervention", task="pick", cause="grasp_timeout", duration_s=14.2)
tel.flush_metrics()
```

**Output** *(timestamps and IDs vary)*

```plaintext
{"ts": ..., "event_id": "...", "kind": "intervention", "robot_id": "R-0417", ..., "task": "pick", "cause": "grasp_timeout", "duration_s": 14.2}
{"ts": ..., "kind": "metrics", "robot_id": "R-0417", ..., "counters": {"tasks_attempted": 3, "tasks_succeeded": 2}}
```

---

### Detecting Regressions and Anomalies

#### Cohort and Controlled Comparisons

Absolute thresholds are often too crude for physical systems whose baseline varies by site and task. Prefer **comparative** detection:

- **Version cohorts**: compare the new version's performance to the previous version on *matched* conditions (same site/task mix, same time period).
- **Canary vs. control**: with randomized or stratified assignment, differences are attributable to the version.
- **Difference-in-differences** to control for site or time effects when assignment is not randomized.
- **Before/after with seasonality controls**: baseline windows should match day-of-week and shift patterns.

#### Time-Series Anomaly Detection

| Method | Use |
| --- | --- |
| Static thresholds | Hard limits (temperature, deadline misses, safety counters) |
| Rolling z-score / robust (median and MAD) | Sudden deviations in stable metrics |
| EWMA and control charts (Shewhart, CUSUM) | Small persistent shifts |
| Seasonal decomposition / forecasting residuals | Metrics with daily/weekly cycles |
| Change-point detection (for example, PELT, Bayesian online change-point) | Regime changes |
| Multivariate anomaly detection (isolation forest, autoencoder reconstruction error) | Correlated signal anomalies |
| Sequential tests (SPRT, always-valid confidence sequences) | Repeated monitoring without inflating false alarms |

**CUSUM** detects persistent shifts in a mean. For observations $x_t$ with target mean $\mu_0$, allowance $k$, and threshold $h$:

$$S_t^{+} = \max\bigl(0,\; S_{t-1}^{+} + x_t - \mu_0 - k\bigr), \qquad \text{alarm if } S_t^{+} > h$$

**Multiple looks warning**: checking a metric repeatedly and alerting at the first "significant" reading inflates false-positive rates. Use sequential methods (SPRT, alpha-spending, always-valid intervals) or conservative thresholds and minimum sample sizes for statistical alerts [Inference: appropriate procedure depends on the alerting design].

**Example: CUSUM on Daily Intervention Rate**

```python
import numpy as np

def cusum_upper(x, target, k, h):
    s, alarms = 0.0, []
    for t, v in enumerate(x):
        s = max(0.0, s + (v - target - k))
        if s > h:
            alarms.append(t)
            s = 0.0                                  # reset after alarm
    return alarms

rng = np.random.default_rng(3)
baseline = rng.normal(0.050, 0.008, 40)               # interventions per task, stable
degraded = rng.normal(0.075, 0.008, 20)               # persistent rise after a change
series = np.concatenate([baseline, degraded])
print(cusum_upper(series, target=0.050, k=0.008, h=0.06))
```

**Output** *(exact indices vary with the random draws; the first alarm should fall shortly after index 40)*

```plaintext
[4x, 5x]
```

**Example: Cohort Regression Check With a Bootstrap**

```python
import numpy as np

def regression_flag(control_events, canary_events, max_extra=0.02, n_boot=4000, alpha=0.05, seed=0):
    """Flags if the upper bound on (canary - control) intervention probability exceeds max_extra."""
    rng = np.random.default_rng(seed)
    c0, c1 = np.asarray(control_events), np.asarray(canary_events)
    diffs = np.empty(n_boot)
    for i in range(n_boot):
        diffs[i] = rng.choice(c1, len(c1)).mean() - rng.choice(c0, len(c0)).mean()
    upper = float(np.quantile(diffs, 1 - alpha))
    return upper > max_extra, upper

control = (np.random.default_rng(1).random(3000) < 0.030).astype(int)
canary_ok = (np.random.default_rng(2).random(500) < 0.031).astype(int)
canary_bad = (np.random.default_rng(3).random(500) < 0.075).astype(int)
print(regression_flag(control, canary_ok))
print(regression_flag(control, canary_bad))
```

**Output** *(values depend on the random draws)*

```plaintext
(False, 0.0..)
(True, 0.05..)
```

#### Slice-Based Analysis

Aggregates hide localized failures. Automatically evaluate metrics over **slices** (site, hardware revision, camera model, lighting condition, object category, time of day, software version) and rank slices by the size of the deviation and the amount of evidence. A slice with a poor rate on little data should be flagged as "uncertain," not "failing."

---

### Failure Analysis and Root-Cause Triage

Detected anomalies must be diagnosed. A useful triage flow classifies the cause before choosing an action.

```mermaid
flowchart TD
    A[Alert or anomaly] --> B{Correlated with a release or config change?}
    B -- Yes --> C[Compare version cohorts; consider halt or rollback]
    B -- No --> D{Localized to a site, hardware revision, or sensor?}
    D -- Yes --> E[Check sensor health, calibration, environment change, maintenance]
    D -- No --> F{Input drift detected?}
    F -- Yes --> G[Characterize drift; collect targeted data; evaluate retraining]
    F -- No --> H{Timing or resource regression?}
    H -- Yes --> I[Profile latency, resource saturation, middleware]
    H -- No --> J[Sample failures for human review; cluster and label modes]
    C --> K[Add scenario to regression suite]
    E --> L[Maintenance or recalibration ticket]
    G --> K
    I --> M[Engineering fix]
    J --> K
```

Practices:

- **Failure taxonomy**: maintain a controlled vocabulary (perception miss, wrong grasp, planning failure, localization loss, actuator fault, environment change, human factors, software defect) and label sampled failures consistently. Track taxonomy shares over time.
- **Failure clustering**: embed failure clips and cluster to find dominant modes, so engineering effort targets the largest or most severe clusters.
- **Replay and reproduction**: replay logged sensor streams through the current stack (log-based replay), and reconstruct scenes in simulation to reproduce the failure and test fixes.
- **Blameless postmortems** for significant incidents, with actions tracked to completion.
- **Link to regression suite**: every confirmed failure mode becomes a versioned regression scenario that future releases must pass.

---

### Alerting Design

Good alerting is a product design problem: too many alerts cause fatigue; too few miss incidents.

| Principle | Practice |
| --- | --- |
| Alert on symptoms and impact | Prefer user- or mission-visible symptoms (intervention rate, task failure, safety events) over every internal metric |
| Severity tiers | Page for safety and fleet-wide outages; ticket for slow degradations; dashboard-only for informational trends |
| Actionable | Every alert links to a runbook and relevant dashboards; states what to check first |
| Deduplicate and group | Group by root cause (release, site, hardware revision); suppress cascades |
| Minimum evidence | Require minimum sample sizes and durations before alerting on statistical signals |
| Cohort-aware | Alert on differences from a matched baseline, not raw absolutes, where baselines vary |
| Hysteresis and cool-downs | Avoid flapping alerts |
| Ownership and escalation | Clear on-call routing and escalation policies |
| SLOs and error budgets | Define service-level objectives (for example, availability, intervention rate, latency) and alert on budget burn rate |
| Review and tune | Regularly review alert precision (fraction actionable) and prune noisy rules |

Example severity policy:

| Severity | Trigger examples | Response |
| --- | --- | --- |
| Critical | Any severe safety event; fleet-wide task failure spike after release; update causing boot failures | Automatic halt/rollback; immediate page |
| High | Canary guardrail breach; sustained p99 latency violation; site-wide sensor degradation | Page during business hours or on-call; investigate |
| Medium | Drift above threshold on a cohort; rising retry rate | Ticket; review within days |
| Low | Slow trend in battery health; storage nearing quota | Scheduled maintenance |

**Example: Alert Rule Definitions (Prometheus-Style Illustration)**

```yaml
groups:
- name: robot-fleet
  rules:
  - alert: CanaryInterventionRegression
    expr: |
      (sum(rate(interventions_total{cohort="canary"}[1h])) / sum(rate(tasks_total{cohort="canary"}[1h])))
      - (sum(rate(interventions_total{cohort="control"}[1h])) / sum(rate(tasks_total{cohort="control"}[1h])))
      > 0.02
      and sum(increase(tasks_total{cohort="canary"}[1h])) > 300
    for: 30m
    labels: {severity: high, action: halt_rollout}
    annotations:
      summary: "Canary intervention rate exceeds control by >2 points (min 300 tasks)"
      runbook: "runbooks/canary-regression.md"

  - alert: InferenceTailLatencyHigh
    expr: histogram_quantile(0.99, sum by (le, model_version) (rate(inference_latency_ms_bucket[10m]))) > 80
    for: 15m
    labels: {severity: high}
    annotations:
      summary: "p99 inference latency above 80 ms for model {{ $labels.model_version }}"

  - alert: SafetyFallbackSpike
    expr: sum by (site) (increase(safety_fallback_total[30m])) > 5
    labels: {severity: critical}
    annotations:
      summary: "Elevated safety fallback activations at {{ $labels.site }}"
      runbook: "runbooks/safety-fallback-spike.md"
```

*(Illustrative syntax and thresholds. Metric names, windows, and limits must be adapted to the deployment and validated against historical data to estimate false-alarm rates.)*

---

### Dashboards and Reporting

Dashboards should serve different audiences with different granularity.

| Dashboard | Audience | Content |
| --- | --- | --- |
| Fleet overview | Operations | Robots online/offline, availability, task throughput, active alerts, version distribution |
| Release health | ML/robotics engineers | Cohort comparison by version, rollout ring status, guardrail metrics, update funnel |
| Safety | Safety and quality teams | Protective stops, near-misses, fallback activations, limit hits by site/version, incident timeline |
| Model behavior | ML engineers | Confidence and uncertainty, drift scores, embedding-space coverage, action-distribution shifts |
| Perception and sensors | Perception engineers | Image quality, depth validity, calibration residuals, sensor fault rates |
| Real-time and resources | Software/platform engineers | Latency percentiles, jitter, deadline misses, CPU/GPU/thermal/memory |
| Site view | Customer/site managers | Local throughput, uptime, interventions, top failure causes |
| Business | Leadership | Cost per task, utilization, downtime, ROI metrics |
| Data pipeline | Data engineers | Segments flagged/uploaded, backlog, label coverage, dataset composition |

Design guidance: show **uncertainty** (confidence intervals, sample counts), avoid raw averages for latency, annotate charts with **release and configuration events**, and provide drill-down from fleet to site to robot to episode to sensor clip.

---

### Monitoring Data Governance, Privacy, and Cost

- **Privacy by design**: apply on-device redaction (faces, plates, screens, documents), avoid recording audio unless required, honor exclusion zones and consent states, and minimize retention of raw imagery. Aggregated metrics are preferable to raw data when sufficient. Biometric or personal data may fall under regulations such as GDPR; consult legal counsel.
- **Access control and audit**: role-based access to telemetry, clips, and dashboards; audit logs for viewing sensitive data.
- **Retention tiers**: short retention for high-rate raw data; longer for aggregated metrics and incident evidence; extended retention where regulation or contracts require (safety incident records, release ledgers).
- **Cost control**: metric cardinality budgets, sampling, downsampling of older data, tiered storage, and per-fleet bandwidth caps. Track telemetry cost per robot.
- **Security**: authenticated, encrypted telemetry channels; protection against telemetry spoofing (a compromised robot falsely reporting healthy status); anomaly detection on the telemetry itself.
- **Customer data boundaries**: some customers restrict off-premises data; support on-premises aggregation or reduced-telemetry modes.

---

### Service-Level Objectives for Robot Fleets

SLOs make monitoring goals explicit and align alerts with what matters.

| SLO example | Indicator (SLI) | Target (illustrative) |
| --- | --- | --- |
| Availability | Fraction of scheduled time robots are operational | 99% per site per month |
| Task success | Successful tasks / attempted tasks | at or above an agreed rate, with confidence bound |
| Intervention rate | Interventions per 100 tasks | at or below an agreed ceiling |
| Latency | p99 sensor-to-actuation latency | under the control deadline |
| Safety | Severe safety events | zero, with leading-indicator budgets for fallbacks |
| Update reliability | Update success without rollback | at or above an agreed rate |
| Time to detect / recover | Time from regression onset to detection; to rollback | within an agreed window |

An **error budget** is the allowed amount of SLO violation over a window; the **burn rate** is how fast it is being consumed. Alerting on rapid burn (short window, high threshold) and slow burn (long window, low threshold) catches both sudden and gradual degradation.

**Example: Burn-Rate Calculation**

```python
def burn_rate(bad_events: int, total_events: int, slo_target: float) -> float:
    """Burn rate = observed error rate / allowed error rate. >1 means budget is being consumed faster than allowed."""
    allowed = 1.0 - slo_target
    observed = bad_events / total_events if total_events else 0.0
    return observed / allowed

# SLO: 97% task success -> allowed failure rate 3%
print(round(burn_rate(bad_events=18, total_events=400, slo_target=0.97), 2))    # 1.5x budget burn
print(round(burn_rate(bad_events=6, total_events=400, slo_target=0.97), 2))     # 0.5x
```

**Output**

```plaintext
1.5
0.5
```

---

### Closing the Loop: Monitoring to Improvement

Monitoring is valuable only if it drives action.

1. **Detect**: alerts, drift monitors, and cohort comparisons flag an issue.
2. **Triage**: classify by root cause (release, sensor/hardware, environment, model gap, timing, human factors).
3. **Mitigate**: rollback, feature-flag disable, restrict to safe modes, or recalibrate.
4. **Learn**: convert failures into regression scenarios, targeted data collection, and retraining candidates.
5. **Verify**: new versions pass gates and demonstrate improvement in canary cohorts.
6. **Refine monitoring**: add signals that would have detected the issue earlier, and prune those that did not help.

Track the **gate-escape rate** (issues found in the field that offline tests should have caught) and **mean time to detect / recover** as measures of the whole system's maturity.

```mermaid
flowchart LR
    M[Monitoring and detection] --> T[Triage and root cause]
    T --> X[Mitigation: rollback, flags, recalibration]
    T --> L[Learning: regression scenarios, data collection, retraining]
    L --> G[CI gates and staged rollout]
    G --> D[Deployment]
    D --> M
    X --> M
    M -.improve signals and thresholds.-> M
```

---

### Worked Example: Detecting and Diagnosing a Post-Release Degradation

**Scenario**: A fleet of mobile manipulators runs `policy 2.4.0` after a staged rollout. Two weeks later, an SLO burn-rate alert fires for task success at several sites.

**Step 1: Alert.** The slow-burn alert on task success (long window) fires for sites C and D, while the fleet-wide average looks acceptable, so only slice-level analysis reveals it.

**Step 2: Release correlation.** Cohort comparison shows no difference between `2.3.0` and `2.4.0` robots at other sites, and both versions degrade at sites C and D. This points away from the release and toward a site-specific cause.

**Step 3: Slice analysis.** Failures at C and D concentrate on one camera hardware revision (`hw3`) and correlate with a rise in the dark-frame fraction and a drop in image sharpness. Embedding-based drift scores for those cameras exceed the drift threshold, while other cameras are stable.

**Step 4: Sensor diagnosis.** Calibration reprojection residuals on `hw3` units have risen, and image-health alarms show intermittent lens haze. A maintenance check confirms a shared cleaning-fluid residue issue introduced by a recent site-wide procedure.

**Step 5: Mitigation.** Sites schedule lens cleaning and recalibration; interim guidance reduces reliance on the affected cameras for the wrist-view input, with temporary lower speed limits enforced via configuration flags (a gated, versioned config change).

**Step 6: Learning and monitoring improvements.**

- Image-health metrics (sharpness, dark fraction) become paged alerts per camera, not just dashboard items.
- Degraded-lens imagery is added to the augmentation and regression suite, and a robustness check is added to CI.
- The dashboard gains a per-camera-revision slice by default.

**Outcome**: The incident is attributed correctly (hardware/sensor, not model regression), avoiding a needless rollback, and the monitoring system now catches this class of failure earlier.

---

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Monitoring infrastructure but not task outcomes | Healthy servers, failing robots | Track task success, interventions, and quality alongside system health |
| Relying on raw model confidence | Overconfident errors go unnoticed | Calibrate; add uncertainty, OOD, and outcome-based monitors |
| Alerting on fleet averages only | Localized failures hidden | Slice by site, hardware, version, condition |
| Absolute thresholds across heterogeneous sites | False alarms and missed regressions | Comparative cohort baselines; per-slice baselines |
| Drift alerts without outcome linkage | Alert fatigue over harmless shifts | Pair with performance metrics; use effect-size thresholds |
| Repeated significance tests | Inflated false alarms | Sequential methods, minimum sample sizes, conservative thresholds |
| Missing version/config tags | Regressions cannot be attributed | Mandatory context tagging on all telemetry |
| High-cardinality metric labels | Metric backend overload and cost blowup | Keep IDs in event stores; cap label cardinality |
| Uploading everything | Bandwidth and privacy exposure | Edge aggregation, triggers, rolling buffers |
| No baseline sampling | Selection bias in analysis and training | Always include an unbiased sampled stream |
| Ignoring tail latency | Intermittent control failures | Track p95/p99/max and deadline misses |
| Safety events treated like ordinary alerts | Slow response to hazards | Distinct critical path with automated protective actions |
| No pre-event data retention | Incidents not reconstructable | Rolling flight-recorder buffers with trigger-based persistence |
| Alerts without runbooks or owners | Slow, inconsistent response | Runbooks, on-call routing, escalation policies |
| Never reviewing alert quality | Fatigue and ignored pages | Periodic precision/recall review; prune and tune rules |
| Telemetry trusted blindly | Compromised or faulty robots report healthy | Authenticate telemetry; cross-check with independent signals |
| Monitoring not connected to learning | Same failures recur | Route confirmed failures into regression suite and datasets |
| Static thresholds never revisited | Rules go stale as the fleet evolves | Periodic recalibration with recent data |

---

### Reference Checklist

```markdown
**Signals and Instrumentation**
- [ ] Metrics defined for infrastructure, real-time execution, perception, control, model behavior, task outcomes, safety, and business impact
- [ ] All telemetry tagged with robot, site, hardware, model, software, config, and calibration versions
- [ ] On-device aggregation, adaptive sampling, and store-and-forward with priority classes
- [ ] Rolling flight-recorder buffer persisted on triggers and safety events
- [ ] Clock synchronization across components and robots

**Model and Perception Monitoring**
- [ ] Confidence/uncertainty and calibration monitoring (with sampled labels)
- [ ] Input, output, and embedding drift monitors per cohort
- [ ] Sensor health metrics and calibration residual tracking
- [ ] Novelty scores feeding data-selection triggers

**Performance and Safety**
- [ ] Success, intervention, cycle-time, and quality metrics with uncertainty intervals
- [ ] Tail-latency (p95/p99/max) and deadline-miss tracking against control budgets
- [ ] Independent safety functions; runtime envelope monitors with fallback logging
- [ ] Leading safety indicators tracked (fallbacks, near-misses, limit approaches)

**Detection and Alerting**
- [ ] Cohort/canary comparisons and slice-based analysis
- [ ] Sequential or minimum-sample statistical alerting; hysteresis and cool-downs
- [ ] Severity tiers, runbooks, ownership, and escalation
- [ ] SLOs with burn-rate alerts; automated halt/rollback for critical guardrail breaches
- [ ] Regular alert-quality review

**Response and Learning**
- [ ] Triage workflow with failure taxonomy and clustering
- [ ] Log replay and simulation reproduction for failures
- [ ] Confirmed failures added to regression suite and data-collection queues
- [ ] Blameless postmortems with tracked actions

**Governance**
- [ ] Privacy redaction, consent handling, retention tiers, and access control
- [ ] Encrypted, authenticated telemetry; protection against spoofed health reports
- [ ] Cost and cardinality budgets
- [ ] Regulatory and contractual data-boundary requirements reviewed
```

---

### Conclusion

Monitoring deployed robot performance combines classic operations engineering with ML-specific and physical-world considerations. Effective programs measure across layers (hardware and real-time health, perception and model behavior, task and safety outcomes, business impact), compensate for scarce ground truth with proxies, drift and novelty detection, controlled cohort comparisons, and sampled human review, and tag every signal with version and context so regressions are attributable. Safety monitoring is treated as a distinct, layered discipline with independent protective functions, runtime assurance, and forensic data retention. Alerting is tuned around symptoms, statistical sufficiency, cohort baselines, and SLO burn rates, with clear runbooks and automated halt or rollback for critical breaches. Finally, monitoring is wired into the learning loop, so every diagnosed failure becomes a regression scenario, a data-collection target, or an engineering fix, and each release cycle makes the fleet more observable, more reliable, and safer.

---

**Related Topics**

- Drift detection methods for vision models (PSI, MMD, embedding-based monitoring) and out-of-distribution detection
- Uncertainty estimation and calibration for deployed perception and policy models
- Runtime assurance, safety monitors, and Simplex-style architectures for learned controllers
- Functional safety standards and safety-rated monitoring for collaborative and mobile robots
- Fleet learning, failure mining, and data flywheels for continuous improvement
- Progressive delivery, canary analysis, and automated rollback for robot software and models
- OpenTelemetry, Prometheus, Grafana, and ROS 2 diagnostics for robot observability
- Real-time performance analysis: latency tracing, jitter measurement, and executor profiling in ROS 2
- Statistical methods for sequential testing, change-point detection, and A/B analysis on fleets
- Predictive maintenance and hardware degradation modeling for robotic fleets
- Privacy-preserving telemetry and on-device redaction for vision systems
- SLO design, error budgets, and incident management for physical-AI operations