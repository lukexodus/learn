## Nonfunctional Requirements (Latency, Throughput, Accuracy, Reliability)


### Overview

A **nonfunctional requirement (NFR)** specifies *how well* a system performs its functions rather than *what* functions it performs. In robotic and automation systems, NFRs are frequently the dominant design drivers: a pick-and-place cell that identifies the correct part but does so 400 ms too late still fails its mission, and a mobile robot that localizes correctly 99% of the time still collides once in every hundred cycles.

Four NFR families are central to robotics and automation:

| Family | Question it answers | Typical unit |
| --- | --- | --- |
| Latency | How long from stimulus to response? | ms, µs |
| Throughput | How much work per unit time? | units/min, Hz, MB/s |
| Accuracy | How close is the output to the true value? | mm, degrees, % error |
| Reliability | How consistently does it work without failure? | MTBF, failure rate, availability % |

**Key Points**

- NFRs must be **measurable**, **testable**, and **bound to an operating condition**; a requirement such as "the robot shall be fast" is not verifiable.
- NFRs interact and conflict: raising throughput often raises latency; raising accuracy often costs computation time; raising reliability often adds redundancy cost and latency.
- NFRs are elicited from the **physical process** (conveyor speed, cycle time, safety stopping distance), not only from stakeholder opinion.
- Each NFR needs a **verification method** (test, analysis, inspection, simulation) defined at requirements time.

---

### Writing Measurable NFRs

#### The Anatomy of a Verifiable NFR

A well-formed NFR contains six elements:

1. **Subject**: the component or system the requirement applies to.
2. **Metric**: the quantity being measured.
3. **Target value**: the threshold.
4. **Statistic**: how the metric is aggregated (mean, worst case, 99th percentile).
5. **Operating condition**: load, environment, mode.
6. **Verification method**: how compliance is demonstrated.

**Example: Weak versus Strong**

| Weak | Strong |
| --- | --- |
| The vision system shall respond quickly. | The vision pipeline shall produce a grasp pose within 80 ms (99th percentile) of image capture, at 30 frames/s input, measured on the target embedded compute module, verified by hardware-in-the-loop test. |

#### Quantification Templates

Use a consistent template so requirements are machine-parseable and reviewable:

```text
[SYSTEM] shall [METRIC] [OPERATOR] [VALUE] [UNIT]
  at [STATISTIC]
  under [CONDITIONS]
  verified by [METHOD]
```

**Example**

```text
REQ-LAT-014: The safety controller shall assert the protective stop output
  <= 20 ms after detecting a light-curtain interruption
  at worst case (maximum observed across 10,000 trials)
  under all operating modes with CPU load up to 90%
  verified by hardware-in-the-loop timing test.
```

---

### Latency

#### Definition

**Latency** is the elapsed time between a stimulus (an event or input) and the corresponding response (an output or action). In robotics it appears at many layers.

#### Latency Layers in a Robotic Control Loop

| Layer | Example source | Typical magnitude |
| --- | --- | --- |
| Sensing | Camera exposure and readout, encoder sampling | 1–50 ms |
| Transport | Bus, network, serialization (CAN, EtherCAT, DDS) | 0.05–10 ms |
| Computation | Perception, planning, control law | 0.1–200 ms |
| Actuation | Driver electronics, motor current rise, mechanical response | 1–100 ms |

*Magnitudes are illustrative order-of-magnitude values and vary widely by hardware [Inference].*

#### End-to-End Latency Budget

The end-to-end latency is the sum of stage latencies along the critical path:

$$L_{e2e} = L_{sense} + L_{transport} + L_{compute} + L_{actuate}$$

A **latency budget** allocates portions of $L_{e2e}$ to each stage so that each team or component has a concrete target.

**Example: Budget for a Visual Servoing Loop (target 50 ms end-to-end)**

| Stage | Budget (ms) |
| --- | --- |
| Camera exposure + readout | 12 |
| Transfer to compute (USB3/GigE) | 6 |
| Image preprocessing | 4 |
| Pose estimation inference | 18 |
| Control law + command serialization | 4 |
| Fieldbus to drive | 2 |
| Actuator response margin | 4 |
| **Total** | **50** |

#### Latency Statistics: Why Mean Is Not Enough

Real-time systems are judged by the tail, not the average. Specify latency with an appropriate statistic:

- **Mean/Median**: describes typical behavior; hides spikes.
- **Percentiles (p95, p99, p99.9)**: describe tail behavior for soft real-time systems.
- **Worst-case execution time (WCET)**: required for hard real-time and safety functions.
- **Jitter**: variation in latency, defined as the deviation from the nominal period.

$$J = \max_i |t_i - i \cdot T|$$

where $t_i$ is the actual timestamp of the $i$-th event and $T$ is the nominal period.

#### Hard versus Soft Real-Time

| Class | Consequence of missed deadline | Example |
| --- | --- | --- |
| Hard | System failure or hazard | Emergency stop, motor current loop |
| Firm | Result is useless but no hazard | Stale frame in a tracking pipeline |
| Soft | Degraded quality | Teleoperation video stream |

#### Example: Measuring Latency with Timestamps (Python)

```python
import time
import statistics

def measure_latency(process_fn, samples, n_trials=1000):
    """Measure per-call latency of process_fn and report tail statistics."""
    latencies_ms = []
    for i in range(n_trials):
        payload = samples[i % len(samples)]
        t0 = time.perf_counter_ns()
        process_fn(payload)
        t1 = time.perf_counter_ns()
        latencies_ms.append((t1 - t0) / 1e6)

    latencies_ms.sort()
    def pct(p):
        idx = min(len(latencies_ms) - 1, int(p / 100 * len(latencies_ms)))
        return latencies_ms[idx]

    return {
        "mean_ms": statistics.fmean(latencies_ms),
        "p50_ms": pct(50),
        "p95_ms": pct(95),
        "p99_ms": pct(99),
        "max_ms": latencies_ms[-1],
    }
```

**Output** (illustrative)

```text
{'mean_ms': 7.8, 'p50_ms': 7.1, 'p95_ms': 12.4, 'p99_ms': 19.6, 'max_ms': 43.2}
```

*Measured values depend on hardware, operating system scheduler, and load; the figures above are illustrative only.*

#### Latency Reduction Strategies

- Use a **real-time operating system** or a real-time kernel configuration (for example, PREEMPT_RT on Linux) for deterministic scheduling; achievable bounds depend on hardware and configuration.
- Pin critical threads to dedicated cores and avoid dynamic memory allocation in the control loop.
- Prefer **zero-copy** transport and shared memory between co-located nodes.
- Choose deterministic fieldbuses (EtherCAT, PROFINET IRT, TSN) for tight control loops.
- Reduce serialization overhead by using compact message formats.
- Pipeline stages so that sensing of frame $n+1$ overlaps computation of frame $n$ (this improves throughput but does not reduce single-frame latency).

---

### Throughput

#### Definition

**Throughput** is the rate at which a system completes useful work over time. It is measured in units appropriate to the process.

| Context | Throughput metric |
| --- | --- |
| Pick-and-place cell | Picks per minute (PPM) |
| Vision pipeline | Frames per second (FPS) processed |
| Message middleware | Messages/s or MB/s |
| Production line | Units per hour (UPH) |
| Motion planner | Plans per second |

#### Relationship to Latency: Little's Law

For a stable system in steady state, **Little's Law** relates the average number of items in the system $N$, the arrival (and departure) rate $\lambda$, and the average time each item spends in the system $W$:

$$N = \lambda \cdot W$$

**Example**: A conveyor-fed inspection station receives $\lambda = 20$ parts/s. If each part spends $W = 0.15$ s in the pipeline, the average number of parts in flight is $N = 20 \times 0.15 = 3$. The pipeline must therefore support at least 3 concurrent parts to sustain the rate.

#### Cycle Time and Takt Time

- **Cycle time** $T_c$: the time one machine or cell needs to complete one unit.
- **Takt time** $T_t$: the time available per unit to meet customer demand.

$$T_t = \frac{T_{available}}{D}$$

where $T_{available}$ is the available production time and $D$ is the demand in units. The design constraint is $T_c \le T_t$.

**Example**: With 7.5 productive hours per shift (27,000 s) and a demand of 3,000 units per shift:

$$T_t = \frac{27000}{3000} = 9 \text{ s/unit}$$

The cell must achieve $T_c \le 9$ s, so the required throughput is at least $60/9 \approx 6.67$ units per minute.

#### Bottleneck Analysis

In a serial pipeline, throughput is limited by the slowest stage:

$$X_{system} = \min_i X_i$$

**Example: Vision-Guided Sorting Line**

| Stage | Stage throughput (items/s) |
| --- | --- |
| Camera capture | 60 |
| Detection inference | 35 |
| Grasp planning | 50 |
| Robot arm motion | 24 |

The system throughput is $\min(60, 35, 50, 24) = 24$ items/s. Optimizing inference will not raise system throughput until the arm stage is improved.

#### Throughput Requirement Example

```text
REQ-THR-007: The sorting cell shall sustain >= 45 picks per minute
  averaged over any 10-minute window
  with mixed part types at a 12% part-orientation variation
  verified by a 60-minute endurance run with logged pick counts.
```

#### Sustained versus Peak Throughput

- **Peak throughput**: the maximum rate achievable over a short burst.
- **Sustained throughput**: the rate maintainable indefinitely, accounting for thermal throttling, buffer exhaustion, tool changes, and error recovery.

Requirements should state which is intended. Sustained throughput is usually the meaningful production figure.

#### Throughput-Latency Tradeoff

Batching increases throughput by amortizing fixed overhead but adds waiting time.

```mermaid
flowchart LR
    A[Incoming items] --> B{Batching strategy}
    B -->|Small batch or none| C[Low latency<br/>Lower throughput]
    B -->|Large batch| D[Higher throughput<br/>Higher latency]
    C --> E[Suits control loops<br/>and safety functions]
    D --> F[Suits offline analytics<br/>and bulk processing]
```

#### Example: Measuring Throughput (Python)

```python
import time

def measure_throughput(process_fn, items, duration_s=10.0):
    """Run process_fn repeatedly for duration_s and report items/second."""
    completed = 0
    start = time.perf_counter()
    i = 0
    while (time.perf_counter() - start) < duration_s:
        process_fn(items[i % len(items)])
        completed += 1
        i += 1
    elapsed = time.perf_counter() - start
    return completed / elapsed
```

---

### Accuracy

#### Definition

**Accuracy** describes how close a measured or produced value is to the true (reference) value. Robotics practice distinguishes several related, often confused, concepts.

#### Accuracy versus Precision versus Resolution

| Term | Meaning | Typical robotics example |
| --- | --- | --- |
| Accuracy | Closeness to the true value | Tool center point reaches the commanded pose within 0.5 mm |
| Precision (repeatability) | Closeness of repeated results to each other | Arm returns to the same pose within ±0.02 mm |
| Resolution | Smallest distinguishable change | Encoder reports 0.01° increments |
| Bias (systematic error) | Consistent offset from truth | Camera calibration offset |
| Noise (random error) | Random scatter | Range sensor jitter |

A system can be **precise but inaccurate** (tight cluster, wrong location) or **accurate on average but imprecise** (scattered around the correct value). Industrial arms commonly have much better repeatability than absolute accuracy [Inference: this varies by manufacturer, model, and calibration state].

```mermaid
flowchart TD
    A[Measurement error] --> B[Systematic error / bias]
    A --> C[Random error / noise]
    B --> D[Reduced by calibration]
    C --> E[Reduced by averaging<br/>and filtering]
    B --> F[Limits accuracy]
    C --> G[Limits precision]
```

#### Common Accuracy Metrics

**Mean Absolute Error (MAE)**:

$$MAE = \frac{1}{n}\sum_{i=1}^{n} |\hat{y}_i - y_i|$$

**Root Mean Square Error (RMSE)**:

$$RMSE = \sqrt{\frac{1}{n}\sum_{i=1}^{n} (\hat{y}_i - y_i)^2}$$

RMSE penalizes large errors more heavily than MAE.

**Bias (mean error)**:

$$\text{bias} = \frac{1}{n}\sum_{i=1}^{n} (\hat{y}_i - y_i)$$

**Repeatability (standard deviation of repeated measurements)**:

$$\sigma = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n} (x_i - \bar{x})^2}$$

The use of $n-1$ (Bessel's correction) yields an unbiased estimate of variance for a sample.

#### Accuracy for Classification and Detection

Perception components in automation are often classification or detection systems, where accuracy is expressed with a confusion matrix.

|  | Predicted defect | Predicted good |
| --- | --- | --- |
| Actual defect | True Positive (TP) | False Negative (FN) |
| Actual good | False Positive (FP) | True Negative (TN) |

$$\text{Precision} = \frac{TP}{TP + FP} \qquad \text{Recall} = \frac{TP}{TP + FN}$$



$$F_1 = 2 \cdot \frac{\text{Precision} \cdot \text{Recall}}{\text{Precision} + \text{Recall}}$$

**Key Points**

- Plain "accuracy" (fraction correct) is misleading on imbalanced data: a defect detector that always outputs "good" on a line with 0.5% defects scores 99.5% accuracy and catches nothing.
- Requirements should specify the metric that matches the cost structure: a safety-critical inspector prioritizes **recall** (missing a defect is costly); a costly-rework station may prioritize **precision**.

**Example Requirement**

```text
REQ-ACC-021: The weld-inspection classifier shall achieve recall >= 99.0%
  and precision >= 95.0% for defect class "porosity"
  on the held-out validation set of >= 5,000 labeled weld images
  captured under production lighting
  verified by offline evaluation with a signed-off dataset.
```

#### Accuracy Contributors in Robot Positioning

Total positioning error accumulates from independent sources. For independent error sources, the combined standard uncertainty is often approximated by root-sum-of-squares (RSS):

$$\sigma_{total} = \sqrt{\sigma_1^2 + \sigma_2^2 + \dots + \sigma_k^2}$$

**Example: Error Budget for a Vision-Guided Grasp (target ≤ 1.0 mm total)**

| Error source | 1σ contribution (mm) |
| --- | --- |
| Camera calibration (intrinsics/extrinsics) | 0.40 |
| Pose estimation noise | 0.30 |
| Hand-eye calibration | 0.35 |
| Robot absolute accuracy | 0.30 |
| Gripper compliance/slip | 0.20 |

$$\sigma_{total} = \sqrt{0.40^2 + 0.30^2 + 0.35^2 + 0.30^2 + 0.20^2} = \sqrt{0.16+0.09+0.1225+0.09+0.04} = \sqrt{0.5025} \approx 0.71 \text{ mm}$$

The RSS result of about 0.71 mm (1σ) is within the 1.0 mm target. If the requirement applies at 3σ coverage, the budget must be re-evaluated: $3 \times 0.71 \approx 2.13$ mm exceeds the target. This illustrates why a requirement must state the **confidence level** together with the tolerance.

#### Accuracy under Conditions

Accuracy claims are only meaningful with conditions attached: temperature range, payload, speed, workspace region, lighting, and sensor age. Accuracy typically degrades toward workspace extremes and with payload.

#### Example: Computing Accuracy Metrics (Python with NumPy)

```python
import numpy as np

def accuracy_report(estimates, truth):
    """Compute bias, MAE, RMSE, and repeatability of position estimates.

    estimates, truth: arrays of shape (n,) in the same units (e.g., mm).
    """
    err = estimates - truth
    return {
        "bias": float(np.mean(err)),
        "mae": float(np.mean(np.abs(err))),
        "rmse": float(np.sqrt(np.mean(err ** 2))),
        "std": float(np.std(err, ddof=1)),
    }

rng = np.random.default_rng(seed=0)
truth = np.full(500, 100.0)
estimates = truth + 0.15 + rng.normal(0.0, 0.10, size=500)  # bias 0.15, noise 0.10
print(accuracy_report(estimates, truth))
```

**Output** (approximate)

```text
{'bias': 0.15, 'mae': 0.17, 'rmse': 0.18, 'std': 0.10}
```

The output shows a systematic offset of about 0.15 units (correctable by calibration) and a random component of about 0.10 units (reducible by filtering or averaging).

---

### Reliability

#### Definition

**Reliability** is the probability that a system performs its required function under stated conditions for a specified period of time. Closely related terms are often grouped under the umbrella "dependability."

| Attribute | Meaning |
| --- | --- |
| Reliability | Continuity of correct service |
| Availability | Readiness for correct service at a given time |
| Maintainability | Ease and speed of repair |
| Safety | Absence of catastrophic consequences |
| Integrity | Absence of improper system alteration |

#### Core Reliability Metrics

**Failure rate** $\lambda$: expected failures per unit time.

**Mean Time Between Failures (MTBF)** for repairable systems:

$$MTBF = \frac{\text{total operating time}}{\text{number of failures}}$$

For a constant failure rate, $MTBF = 1/\lambda$.

**Mean Time To Repair (MTTR)**: average time to restore function after a failure.

**Reliability function** under the constant-failure-rate (exponential) model:

$$R(t) = e^{-\lambda t}$$

**Availability** (steady state):

$$A = \frac{MTBF}{MTBF + MTTR}$$

**Example**: A palletizing robot has $MTBF = 2000$ h and $MTTR = 4$ h.

$$A = \frac{2000}{2000 + 4} \approx 0.998 = 99.80\%$$

The probability of surviving a 100 h campaign without failure, under the exponential model, is:

$$R(100) = e^{-100/2000} = e^{-0.05} \approx 0.951$$

*The exponential model assumes a constant failure rate; real mechanical systems often show wear-out behavior where the rate increases with age, so this calculation is an approximation [Inference].*

#### The Bathtub Curve

```mermaid
flowchart LR
    A[Infant mortality<br/>Decreasing failure rate<br/>Manufacturing defects] --> B[Useful life<br/>Roughly constant failure rate<br/>Random failures]
    B --> C[Wear-out<br/>Increasing failure rate<br/>Fatigue and degradation]
```

#### Availability Targets ("Nines")

| Availability | Downtime per year (approx.) |
| --- | --- |
| 99% | 3.65 days |
| 99.9% | 8.76 hours |
| 99.99% | 52.6 minutes |
| 99.999% | 5.26 minutes |

#### Reliability of Composed Systems

**Series** (all components must work):

$$R_{series} = \prod_{i=1}^{n} R_i$$

**Parallel / redundant** (system works if at least one works):

$$R_{parallel} = 1 - \prod_{i=1}^{n} (1 - R_i)$$

**Example**: A sensing chain has a lidar ($R = 0.99$), a compute unit ($R = 0.98$), and a fieldbus ($R = 0.995$) in series:

$$R_{series} = 0.99 \times 0.98 \times 0.995 \approx 0.965$$

Adding a second identical compute unit in parallel raises the compute stage to $1 - (1-0.98)^2 = 0.9996$, so:

$$R_{system} = 0.99 \times 0.9996 \times 0.995 \approx 0.985$$

Redundancy at the weakest link improves system reliability, though voting logic and failover mechanisms introduce their own failure modes and latency.

#### Reliability Requirements Specific to Robotics

- **Mission reliability**: probability of completing a defined task or mission (for example, a full navigation route) without failure.
- **Mean Cycles Between Failures (MCBF)**: more appropriate than time for cyclic machinery such as pick-and-place arms.
- **Mean Time Between Interventions**: counts human interventions (assists), critical for autonomous mobile robots in warehouses.
- **Fault tolerance**: ability to continue, possibly degraded, after a fault.
- **Graceful degradation**: ordered reduction of capability rather than abrupt failure.
- **Recovery time objective**: maximum time to return to operation after a fault.

#### Fault Handling Patterns

| Pattern | Description | Robotics example |
| --- | --- | --- |
| Watchdog | Independent timer resets or safes the system if not serviced | Motor driver disables output if heartbeat is lost |
| Heartbeat | Periodic liveness signal between components | Controller-to-safety-PLC heartbeat at 100 Hz |
| Redundancy | Duplicate components or channels | Dual-channel safety encoders |
| Fail-safe state | Defined safe default on fault | Brakes engage on power loss |
| Retry with backoff | Repeat failed operation with increasing delay | Reconnect to sensor driver |
| Circuit breaker | Stop calling a failing component | Bypass a faulty vision module |
| Checkpoint/restart | Persist state to resume after crash | Resume task plan after node restart |

#### Example: Watchdog Supervisor (Python)

```python
import time
import threading

class Watchdog:
    """Trigger a safe-state callback if not fed within timeout_s."""

    def __init__(self, timeout_s, on_timeout):
        self.timeout_s = timeout_s
        self.on_timeout = on_timeout
        self._last_feed = time.monotonic()
        self._running = True
        self._thread = threading.Thread(target=self._monitor, daemon=True)
        self._thread.start()

    def feed(self):
        self._last_feed = time.monotonic()

    def stop(self):
        self._running = False

    def _monitor(self):
        while self._running:
            if time.monotonic() - self._last_feed > self.timeout_s:
                self.on_timeout()
                self._last_feed = time.monotonic()  # avoid repeated triggering
            time.sleep(self.timeout_s / 10)

def enter_safe_state():
    print("WATCHDOG TIMEOUT: commanding zero velocity and engaging brake")

wd = Watchdog(timeout_s=0.05, on_timeout=enter_safe_state)
```

*A software watchdog running in the same process shares fate with the application; safety-relevant systems generally require an independent hardware watchdog [Inference: architecture guidance varies by applicable safety standard].*

#### Reliability Requirement Example

```text
REQ-REL-033: The autonomous mobile robot shall achieve a mean time between
  interventions (MTBI) >= 200 operating hours
  in the warehouse environment with up to 40 concurrent robots
  verified by a 500-hour pilot deployment with logged intervention events.

REQ-REL-034: The fleet management service shall achieve availability >= 99.9%
  measured monthly, excluding scheduled maintenance windows
  verified by uptime monitoring over 3 consecutive months.
```

---

### Interactions and Tradeoffs Among NFRs

NFRs rarely improve independently. Understanding coupling is a core requirements engineering skill.

| Improving | Commonly affects | Reason |
| --- | --- | --- |
| Accuracy (heavier model or more filtering) | Latency worsens | More computation per cycle |
| Throughput (batching, pipelining) | Latency worsens | Items wait to be grouped |
| Reliability (redundancy, voting) | Latency, cost, complexity worsen | Extra communication and consensus steps |
| Latency (lighter model, fewer checks) | Accuracy, reliability may worsen | Fewer validation and cross-check steps |
| Throughput (higher speed) | Accuracy, reliability may worsen | Higher dynamic errors and wear |

#### Example: Speed versus Accuracy in a Grasping Cell

A cell must place parts to within ±0.5 mm. Running the arm at 100% speed produces overshoot and vibration that raise placement error to about ±0.9 mm [illustrative]. Reducing speed to 70% brings error within tolerance but reduces throughput by roughly 30%. The requirement set must therefore be negotiated as a **system of constraints**, not evaluated one at a time.

```mermaid
flowchart TD
    A[Higher arm speed] --> B[Higher throughput]
    A --> C[More vibration and dynamic error]
    C --> D[Lower accuracy]
    C --> E[Higher wear]
    E --> F[Lower reliability]
    G[Heavier perception model] --> H[Higher accuracy]
    G --> I[Higher latency]
    I --> J[Lower loop rate]
    J --> K[Lower throughput]
```

#### Prioritization Techniques

- **Quality Attribute Workshop (QAW)**: structured stakeholder session to enumerate and rank quality attributes.
- **Utility trees (ATAM)**: decompose a quality attribute into concrete scenarios, then rate each by business importance and technical difficulty.
- **Weighted decision matrix**: score candidate designs against weighted NFRs.
- **Pareto analysis**: identify non-dominated design points across conflicting NFRs.

---

### Eliciting NFRs in Robotic and Automation Projects

#### Sources of NFR Values

| Source | NFRs it constrains |
| --- | --- |
| Process physics (conveyor speed, part mass, geometry) | Latency, throughput, accuracy |
| Safety analysis (hazard analysis, risk assessment) | Latency of safety functions, reliability targets |
| Regulations and standards | Reliability, safety integrity, accuracy of measurements |
| Business case (demand, uptime cost) | Throughput, availability |
| Operating environment (temperature, dust, lighting) | Accuracy, reliability |
| Legacy integration (existing PLC cycle times) | Latency, throughput |
| Human factors (operator response time, teleoperation delay tolerance) | Latency |

#### Deriving a Latency Requirement from Physics

A part travels on a conveyor at $v = 0.5$ m/s. A camera detects the part, and a diverter must actuate before the part moves more than $\Delta x = 10$ mm beyond the intended position.

$$L_{max} = \frac{\Delta x}{v} = \frac{0.010}{0.5} = 0.020 \text{ s} = 20 \text{ ms}$$

The end-to-end latency from detection to diverter actuation must be at most 20 ms (this can be reduced by predictive timing that compensates for known latency, which converts the constraint into a **jitter** requirement).

#### Deriving a Safety Latency Requirement

For a protective stop, the required separation distance depends on the total stopping time. A commonly used form (following the structure of ISO 13855) is:

$$S = K \cdot T + C$$

where $S$ is the minimum distance, $K$ is the approach speed, $T$ is the total system stopping time (including detection, processing, and machine braking), and $C$ is an additional intrusion allowance. Reducing detection and processing latency directly reduces the required $S$. *Constants and applicable formulas must be taken from the current version of the governing standard for the specific application.*

---

### Verification and Validation of NFRs

#### Verification Methods

| Method | Suitable for | Notes |
| --- | --- | --- |
| Test | Latency, throughput, accuracy | Most credible; requires representative conditions |
| Analysis | Reliability prediction, worst-case timing | Uses models, RBDs, WCET tools |
| Simulation | Early accuracy and throughput estimation | Fidelity limits confidence |
| Inspection | Presence of redundancy, design features | Review of design artifacts |
| Demonstration | Operational capability | Qualitative acceptance |
| Field data analysis | Reliability in service | Requires time and logging |

#### Testing Practices per NFR

**Latency**

- Use hardware timestamping or an external logic analyzer or oscilloscope for ground truth on I/O timing.
- Test under **stress**: maximum CPU load, full network utilization, and worst-case input.
- Report percentiles and maximum, and record the test duration.

**Throughput**

- Run sustained load tests long enough to expose thermal throttling and buffer growth.
- Increase load stepwise to find the **saturation point** and observe behavior beyond it.

**Accuracy**

- Compare against a **reference of higher accuracy** (for example, laser tracker or coordinate measuring machine, typically several times more accurate than the system under test).
- Sample across the full workspace and operating conditions, not only favorable regions.
- Use statistically sufficient sample sizes and report confidence intervals.

**Reliability**

- **Accelerated life testing** to expose wear-out modes in shorter time.
- **Fault injection** to confirm failure detection and safe-state behavior.
- **Soak/endurance tests** for long-run defects such as memory leaks.
- Track failures with a **FRACAS** (Failure Reporting, Analysis, and Corrective Action System) process.

#### Statistical Confidence for Reliability Demonstration

To demonstrate a failure rate with zero failures observed in a test of total duration $T_{test}$ at confidence level $C$, under the exponential model:

$$T_{test} = \frac{-\ln(1 - C)}{\lambda_{target}}$$

**Example**: To demonstrate $\lambda_{target} = 1/1000$ failures/h (MTBF of 1000 h) at 90% confidence with zero failures:

$$T_{test} = \frac{-\ln(0.10)}{0.001} = \frac{2.303}{0.001} \approx 2303 \text{ h}$$

This shows why reliability demonstration is expensive and why it must be planned early; total test time can be spread across many units in parallel (for example, 10 units for about 230 h each).

#### Traceability

Each NFR should link forward to design elements and verification tests, and backward to its source:

```text
Source (safety hazard H-12)
   -> REQ-LAT-014 (protective stop <= 20 ms)
      -> Design: hardware safety relay + dedicated interrupt path
      -> Test: TC-LAT-014 (HIL timing, 10,000 trials)
      -> Result: recorded evidence, pass/fail
```

---

### Specifying NFRs with Scenarios

The **quality attribute scenario** format makes NFRs concrete by describing a stimulus and measurable response.

| Element | Description |
| --- | --- |
| Source of stimulus | Who or what generates the event |
| Stimulus | The event |
| Artifact | The part of the system stimulated |
| Environment | Conditions when the stimulus occurs |
| Response | What the system does |
| Response measure | Quantified success criterion |

**Example: Latency Scenario**

| Element | Value |
| --- | --- |
| Source | Light curtain |
| Stimulus | Beam interrupted by operator hand |
| Artifact | Safety controller |
| Environment | Normal operation, robot at 1.0 m/s |
| Response | Robot brakes engage and motion halts |
| Response measure | Output asserted within 20 ms; robot stopped within 150 mm |

**Example: Reliability Scenario**

| Element | Value |
| --- | --- |
| Source | Internal fault |
| Stimulus | Primary lidar stops publishing data |
| Artifact | Navigation stack |
| Environment | Robot navigating at 1.5 m/s in a populated aisle |
| Response | Detect loss, decelerate to stop, alert fleet manager |
| Response measure | Loss detected within 100 ms; robot stopped within 1.5 m; zero collisions |

---

### Documenting NFRs in a Requirements Specification

A practical structure for an NFR section:

```text
5. Nonfunctional Requirements
   5.1 Performance
       5.1.1 Latency (REQ-LAT-xxx)
       5.1.2 Throughput (REQ-THR-xxx)
   5.2 Accuracy (REQ-ACC-xxx)
   5.3 Reliability and Availability (REQ-REL-xxx)
   5.4 Operating Conditions (temperature, vibration, lighting, EMI)
   5.5 Verification Matrix (requirement -> method -> success criterion)
```

**Example: Verification Matrix**

| ID | Requirement summary | Method | Success criterion |
| --- | --- | --- | --- |
| REQ-LAT-014 | Protective stop ≤ 20 ms | Test (HIL) | Max ≤ 20 ms over 10,000 trials |
| REQ-THR-007 | ≥ 45 picks/min sustained | Test (endurance) | Average ≥ 45 over any 10-min window in 60-min run |
| REQ-ACC-021 | Recall ≥ 99.0% on porosity | Test (offline eval) | Recall ≥ 0.99 on validation set |
| REQ-REL-033 | MTBI ≥ 200 h | Field data | ≥ 200 h over 500-h pilot |

---

### Common Pitfalls

- **Unmeasurable adjectives**: "fast," "robust," "highly accurate," "reliable."
- **Average-only latency**: ignoring tail behavior that causes intermittent failures.
- **Missing conditions**: accuracy or throughput quoted without payload, speed, or environment.
- **Confusing accuracy with repeatability**: specifying one when the process depends on the other.
- **Ignoring startup, recovery, and degraded modes**: requirements that apply only in the nominal state.
- **Conflicting NFRs never reconciled**: targets that cannot all be met simultaneously.
- **No verification plan**: requirements that cannot be tested with available equipment or time.
- **Overspecification**: demanding tolerances tighter than the process needs, inflating cost.
- **Benchmarks on development hardware**: latency and throughput validated on a workstation rather than the target embedded platform.
- **Neglecting measurement uncertainty**: the reference instrument must be sufficiently more accurate than the requirement.

---

### Summary Reference Table

| NFR | Core metric(s) | Key statistic | Typical verification | Main tradeoff partner |
| --- | --- | --- | --- | --- |
| Latency | ms, jitter | p99, worst case | HIL timing, hardware timestamps | Throughput, accuracy |
| Throughput | items/s, picks/min | Sustained average | Endurance and load test | Latency, accuracy |
| Accuracy | mm, RMSE, recall | Bias, RMSE, confidence interval | Reference-instrument comparison | Latency, speed |
| Reliability | MTBF, availability, MTBI | Confidence bound | Fault injection, life test, field data | Cost, latency, complexity |

**Conclusion**

Nonfunctional requirements for robotic and automation systems must be derived from the physical process and safety analysis, expressed as measurable quantities with explicit statistics and operating conditions, reconciled against one another as a coupled constraint set, and tied to concrete verification methods at the time they are written. Latency, throughput, accuracy, and reliability each demand distinct metrics and test strategies, and their interactions are where most real design decisions are made.

**Related Topics**

- Real-time scheduling and worst-case execution time analysis
- Functional safety standards and safety integrity levels
- Error budgeting and measurement uncertainty analysis
- Reliability block diagrams and fault tree analysis
- Failure mode and effects analysis (FMEA)
- Quality attribute workshops and architecture tradeoff analysis
- Performance benchmarking and load testing methodology
- Sensor calibration and hand-eye calibration
- Fault tolerance and redundancy architectures
- Queueing theory for pipeline and cell throughput modeling