## Failure Propagation and Resilience


**Failure propagation** describes how a fault originating in one element of a system spreads, transforms, and amplifies through dependencies to affect other elements and, ultimately, system-level function. **Resilience** is the capacity of a system to anticipate, absorb, adapt to, and recover from disruptions while maintaining acceptable function. In robotics and automation, these two concepts are inseparable: robots and automated plants combine mechanical, electrical, software, network, and human elements that interact through tight physical and temporal couplings, so a small local fault (a noisy encoder, a dropped network packet, a drifting calibration, a stale map) can escalate into a stopped production line, a damaged workpiece, or a hazard to people.

This reference covers the vocabulary of faults, errors, and failures; the mechanisms through which failures propagate; analytical techniques for predicting propagation; architectural patterns for containment and recovery; resilience engineering concepts; quantitative reliability models; and practical implementation patterns for robotic systems.

---

### Foundational Vocabulary: Fault, Error, Failure

The dependability literature (Avizienis, Laprie, Randell, Landwehr) defines a chain of causation that is widely used in systems engineering:

```mermaid
flowchart LR
    F[Fault: root cause, dormant or active] -->|activation| E[Error: incorrect internal state]
    E -->|propagation| FL[Failure: deviation of delivered service from specification]
    FL -->|becomes a fault for the next level| F2[Fault in a higher-level or adjacent system]
```

| Term | Definition | Robotics Example |
| --- | --- | --- |
| **Fault** | The adjudged or hypothesized cause of an error | Loose encoder connector; a software race condition; a miscalibrated camera extrinsic |
| **Error** | The part of system state that may lead to a subsequent failure | Joint position estimate offset by 3 degrees |
| **Failure** | An event where delivered service deviates from correct service | Arm collides with fixture; AMR stops in an aisle |
| **Hazard** | A potential source of harm (safety terminology) | Uncommanded arm motion near an operator |
| **Latent (dormant) fault** | Fault present but not yet activated | An untested fallback path with a bug |
| **Active fault** | Fault that produces an error | Encoder noise producing wrong readings |

**Key Points**

- A failure at one level of the hierarchy is a **fault** from the perspective of the next level up. A sensor failure is a fault for the estimator, whose resulting error becomes a failure of the estimation service, which is a fault for the planner, and so on.
- **Fault types** are commonly classified by duration: *transient* (occurs once, disappears), *intermittent* (recurs irregularly), and *permanent* (persists until repaired).
- **Failure modes** by behavior include: crash (stops), omission (no output), timing (late or early output), value (wrong output), and arbitrary/Byzantine (inconsistent or malicious output).
- **Fail-silent** components produce either correct output or none; **fail-stop** components halt detectably; **fail-operational** systems continue to perform essential function after a fault; **fail-safe** systems transition to a safe state after a fault.

---

### Mechanisms of Failure Propagation

Failures propagate through **channels** created by coupling. Understanding the channel is the prerequisite to blocking it.

| Channel | Mechanism | Robotics Example |
| --- | --- | --- |
| **Data / information** | Incorrect data flows to consumers | A bad odometry estimate corrupts localization, then path tracking |
| **Control** | Faulty commands drive downstream actuators | A runaway setpoint from a planner drives the arm beyond limits |
| **Timing** | Late, missing, or jittery signals violate downstream assumptions | Missed control deadline causes velocity discontinuities |
| **Resource sharing** | Contention for CPU, memory, bus, network, or power | Vision inference saturates CPU and starves the control thread |
| **Common cause** | A single shared cause affects multiple components at once | Power brownout resets several controllers; a shared clock source drifts |
| **Physical / environmental** | Mechanical, thermal, or electromagnetic interaction | Motor PWM noise corrupts analog force-sensor readings; thermal drift shifts calibration |
| **Human / procedural** | Operator actions, maintenance errors, misconfiguration | Wrong tool-center-point loaded after a tool change |
| **Software dependency** | Shared libraries, middleware, or configuration | A middleware bug affects every node using the same transport |
| **Cyber** | Compromise or malformed input spreads across networked components | Malicious message on an unsegmented industrial network |
| **Organizational** | Deferred maintenance, degraded procedures, cost pressure | Sensor cleaning schedule skipped, leading to gradual perception degradation |

#### Propagation Patterns

| Pattern | Description | Example |
| --- | --- | --- |
| **Chain (serial) propagation** | Failure passes step by step along a dependency path | Encoder fault → state estimate error → trajectory error → collision |
| **Fan-out propagation** | One failed component affects many dependents | Failed time-synchronization service corrupts all sensor fusion |
| **Fan-in aggregation** | Several small degradations combine into a large one | Accumulated calibration, latency, and wear errors exceed tolerance together |
| **Feedback amplification** | A loop amplifies a small error | Delay in a control loop reduces phase margin, producing oscillation growth |
| **Cascading failure** | Failure of one element overloads others, causing them to fail in turn | Failed robot in a fleet shifts load to neighbors, which then saturate and fail |
| **Common-mode failure** | Multiple redundant elements fail from the same cause | Both redundant sensors blinded by the same sunlight |
| **Latent-condition alignment** | Multiple hidden weaknesses align to create an accident ("Swiss cheese" model) | Bypassed interlock + untested recovery routine + operator in the cell |
| **Retry storm / metastable failure** | Recovery attempts create overload that prevents recovery | Reconnection floods from many clients after a network glitch |

#### Illustration: A Propagation Chain in a Mobile Manipulator

```mermaid
flowchart TD
    A[Fault: wheel encoder slips on wet floor] --> B[Error: odometry overestimates travel]
    B --> C[Error: localization drifts from map]
    C --> D[Error: global path passes through actual obstacle region]
    D --> E[Failure: base approaches shelf too fast]
    E --> F[Hazard: collision with rack or person]
    B -. detected by .-> G[Cross-check: LiDAR scan-match residual]
    C -. detected by .-> H[Localization covariance monitor]
    G --> I[Containment: reduce speed, request relocalization]
    H --> I
```

---

### SVG Illustration: Swiss Cheese Model of Layered Defenses

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="13">
<text x="360" y="24" text-anchor="middle" font-weight="bold" font-size="15">Layered Defenses and Aligned Weaknesses (svg_diagram)</text>
<rect x="80" y="50" width="70" height="190" rx="8" fill="#eef4ff" stroke="#3b6fd4" stroke-width="2" />
<rect x="200" y="50" width="70" height="190" rx="8" fill="#e9f7ee" stroke="#2f9e5b" stroke-width="2" />
<rect x="320" y="50" width="70" height="190" rx="8" fill="#fff4e5" stroke="#d98a1e" stroke-width="2" />
<rect x="440" y="50" width="70" height="190" rx="8" fill="#fde8e8" stroke="#a02020" stroke-width="2" />
<ellipse cx="115" cy="150" rx="12" ry="16" fill="#ffffff" stroke="#3b6fd4" />
<ellipse cx="235" cy="150" rx="12" ry="16" fill="#ffffff" stroke="#2f9e5b" />
<ellipse cx="355" cy="150" rx="12" ry="16" fill="#ffffff" stroke="#d98a1e" />
<ellipse cx="475" cy="150" rx="12" ry="16" fill="#ffffff" stroke="#a02020" />
<ellipse cx="115" cy="90" rx="8" ry="10" fill="#ffffff" stroke="#3b6fd4" />
<ellipse cx="235" cy="205" rx="8" ry="10" fill="#ffffff" stroke="#2f9e5b" />
<ellipse cx="355" cy="85" rx="8" ry="10" fill="#ffffff" stroke="#d98a1e" />
<ellipse cx="475" cy="210" rx="8" ry="10" fill="#ffffff" stroke="#a02020" />
<line x1="30" y1="150" x2="600" y2="150" stroke="#333" stroke-width="2" stroke-dasharray="6 4" />
<polygon points="600,150 588,144 588,156" fill="#333" />
<text x="30" y="140" font-size="12">Hazard</text>
<text x="600" y="140" font-size="12" text-anchor="end">Harm</text>
<text x="115" y="262" text-anchor="middle" font-size="12">Design</text>
<text x="235" y="262" text-anchor="middle" font-size="12">Detection</text>
<text x="355" y="262" text-anchor="middle" font-size="12">Containment</text>
<text x="475" y="262" text-anchor="middle" font-size="12">Safe state</text>
<text x="360" y="288" text-anchor="middle" font-size="12" fill="#555">Harm occurs only when holes in every layer align</text>
</svg>

---

### Analytical Techniques for Failure Propagation

| Technique | Direction | Purpose | Typical Output |
| --- | --- | --- | --- |
| **FMEA** (Failure Mode and Effects Analysis) | Bottom-up | Enumerate component failure modes and trace local, next-level, and system effects | Table of modes, effects, severity, detection, mitigations |
| **FMECA** | Bottom-up | FMEA plus criticality ranking | Criticality matrix |
| **FTA** (Fault Tree Analysis) | Top-down | Identify combinations of basic events causing a defined top-level failure | Logic tree with AND/OR gates, minimal cut sets |
| **ETA** (Event Tree Analysis) | Forward, inductive | Follow an initiating event through success/failure of safeguards | Branching outcome probabilities |
| **HAZOP** | Structured brainstorming | Apply guide words (no, more, less, late, reverse) to process/data flows | Deviation and consequence lists |
| **STPA** (System-Theoretic Process Analysis) | Top-down, control-structure-based | Identify unsafe control actions and causal scenarios, including software and human interactions | Unsafe control actions, loss scenarios, safety constraints |
| **Bow-tie analysis** | Bidirectional | Link threats, preventive barriers, top event, mitigating barriers, and consequences | Barrier diagram |
| **Reliability Block Diagram (RBD)** | Structural | Compute system reliability from series/parallel arrangements | Reliability/availability estimate |
| **Markov / Petri-net models** | State-based | Model repairable systems, dependencies, and degraded modes | Steady-state and transient probabilities |
| **Dependency / Design Structure Matrix (DSM)** | Structural | Reveal coupling paths and cycles | Reachability of failures |
| **Fault injection / Chaos experiments** | Empirical | Verify propagation behavior in simulation or hardware | Observed containment or cascade |
| **Common Cause Failure (CCF) analysis** | Structural | Identify shared causes among redundant elements (beta-factor and related models) | Beta factors, separation requirements |

#### FMEA Example: Vision-Guided Pick Cell

**Example**

| Item | Failure Mode | Local Effect | System Effect | Severity (1-10) | Occurrence (1-10) | Detection (1-10) | RPN | Mitigation |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Camera | Lens contaminated | Reduced image contrast | Increased pick misses | 5 | 6 | 4 | 120 | Periodic image-quality metric; cleaning schedule; alert on threshold |
| Camera-robot calibration | Drift after bump | Systematic pose offset | Grasp position error, part damage | 7 | 4 | 6 | 168 | Periodic calibration verification target; fixture checks |
| Gripper | Vacuum leak | Reduced holding force | Part drop in transit | 8 | 5 | 3 | 120 | Vacuum pressure sensor with threshold and monitoring |
| Network | Packet loss burst | Stale detection result | Robot acts on outdated pose | 6 | 5 | 7 | 210 | Timestamp validation; maximum data age check; reject stale data |

The Risk Priority Number is computed as:

$$\text{RPN} = S \times O \times D$$

where $S$, $O$, and $D$ are severity, occurrence, and detection ratings. RPN is a prioritization heuristic with known limitations (for example, different combinations can yield identical RPNs with very different risk meaning), so many organizations supplement or replace it with severity-first or criticality-based ranking (such as the Action Priority tables in the AIAG-VDA FMEA handbook). [Inference: adoption varies by industry and organization.]

#### Fault Tree Example: "Uncommanded Arm Motion While Operator in Cell"

```mermaid
flowchart TD
    TOP[TOP EVENT: Uncommanded arm motion with operator present] --> AND1{AND}
    AND1 --> A[Arm receives motion command or torque]
    AND1 --> B[Safety function fails to inhibit motion]
    A --> OR1{OR}
    OR1 --> A1[Planner sends erroneous setpoint]
    OR1 --> A2[Servo drive fault produces torque]
    OR1 --> A3[Encoder fault causes control runaway]
    B --> OR2{OR}
    OR2 --> B1[Presence sensor fails undetected]
    OR2 --> B2[Safety controller fault]
    OR2 --> B3[Safety function bypassed or muted]
    OR2 --> B4[STO channel fault, single channel]
```

For a fault tree with independent basic events, gate probabilities combine as:

$$P_{\text{AND}} = \prod_{i=1}^{n} p_i, \qquad P_{\text{OR}} = 1 - \prod_{i=1}^{n} (1 - p_i)$$

The independence assumption is frequently violated in practice by common-cause failures, so independent-event calculations may understate risk. [Inference]

#### STPA in Brief

STPA models the system as a hierarchical **control structure** (controllers, control actions, controlled processes, feedback) and asks, for each control action, how it could be *unsafe*:

| Unsafe Control Action Type | Description | Example (Base velocity command) |
| --- | --- | --- |
| Not provided | Required action not issued | No stop command when obstacle detected |
| Provided | Action issued when unsafe | Move command issued while person in path |
| Too early / too late / wrong order | Timing or sequence error | Stop command arrives after collision |
| Stopped too soon / applied too long | Duration error | Deceleration terminated before full stop |

STPA then derives **loss scenarios** (for example, flawed process model, missing feedback, delayed feedback, inadequate algorithm) and converts them into safety constraints and requirements. It is particularly suited to software-intensive robots because it captures interaction failures that occur without any component "failing" in the conventional sense.

---

### Quantitative Reliability and Availability Models

| Metric | Definition | Formula |
| --- | --- | --- |
| **Reliability** $R(t)$ | Probability of operating without failure until time $t$ | $R(t) = e^{-\lambda t}$ (constant failure rate) |
| **Failure rate** $\lambda$ | Failures per unit time | $\lambda = 1/\text{MTTF}$ |
| **MTTF / MTBF** | Mean time to failure / between failures | $\text{MTTF} = 1/\lambda$ |
| **MTTR** | Mean time to repair | Measured |
| **Availability** $A$ | Steady-state probability the system is operational | $A = \dfrac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$ |
| **Series system** | All components required | $R_s = \prod_i R_i$ |
| **Parallel (redundant) system** | At least one component required | $R_p = 1 - \prod_i (1 - R_i)$ |
| **k-out-of-n system** | At least $k$ of $n$ identical components required | $R = \sum_{j=k}^{n} \binom{n}{j} R_c^{\,j}(1-R_c)^{n-j}$ |

**Example**

A robotic cell has four series-connected subsystems: robot ($R=0.98$), gripper ($R=0.97$), vision ($R=0.95$), conveyor ($R=0.99$) over a mission period.

$$R_s = 0.98 \times 0.97 \times 0.95 \times 0.99 \approx 0.894$$

If vision is duplicated in parallel with independent failures:

$$R_{\text{vision,par}} = 1 - (1-0.95)^2 = 0.9975$$



$$R_s' = 0.98 \times 0.97 \times 0.9975 \times 0.99 \approx 0.939$$

```python
import math
from itertools import product

def series(rs):   return math.prod(rs)
def parallel(rs): return 1 - math.prod(1 - r for r in rs)

baseline = series([0.98, 0.97, 0.95, 0.99])
redundant = series([0.98, 0.97, parallel([0.95, 0.95]), 0.99])
print(f"baseline={baseline:.4f}, with redundant vision={redundant:.4f}")
```

**Output**



```
baseline=0.8940, with redundant vision=0.9388
```

#### Common-Cause Failure: The Beta-Factor Model

The beta-factor model splits a component's failure rate into an independent part and a common-cause part shared by redundant channels:

$$\lambda = \lambda_{\text{ind}} + \lambda_{\text{ccf}}, \qquad \lambda_{\text{ccf}} = \beta\,\lambda$$

For a 1-out-of-2 redundant pair, the system failure probability is dominated by the common-cause term when $\beta$ is not small, which caps the benefit of redundancy. Typical mitigation is **diversity** (different technologies, vendors, or algorithms) and **separation** (physical, electrical, and logical), because these reduce $\beta$. Values of $\beta$ depend on the domain and standard used (for example, the scoring approach in IEC 61508-6). [Inference: exact figures are application-specific.]

**Key Points**

- Redundancy improves reliability only against **independent** failures; identical redundant channels sharing software, power, or environment share common-cause vulnerabilities.
- Quantitative models require credible failure-rate data (from handbooks such as IEC/TR 62380, FIDES, or field data) and validated assumptions; results are estimates, and actual behavior may vary.
- **Availability** matters for production systems; **reliability over a mission** matters for missions where repair is impossible.

---

### Resilience Engineering Concepts

Traditional dependability focuses on preventing failure. **Resilience engineering** adds the recognition that complex systems will experience unanticipated disturbances, and that success depends on adaptive capacity.

#### Four Resilience Capabilities

Hollnagel's resilience framework identifies four abilities:

| Ability | Question | Robotics Example |
| --- | --- | --- |
| **Respond** (actual) | What to do when disturbance occurs? | Safe stop, fallback controller, re-routing |
| **Monitor** (critical) | What to watch for? | Health monitors, diagnostics, anomaly detection |
| **Anticipate** (potential) | What to expect? | Predictive maintenance, degradation trend analysis, scenario planning |
| **Learn** (factual) | What has happened and why? | Post-incident analysis, fleet-level learning, updating operational limits |

#### Resilience Phases

```mermaid
flowchart LR
    PREP[Prepare and Prevent] --> DET[Detect]
    DET --> ABS[Absorb and Contain]
    ABS --> DEG[Degrade Gracefully]
    DEG --> REC[Recover and Restore]
    REC --> ADA[Adapt and Learn]
    ADA --> PREP
```

#### Related Concepts

| Concept | Description |
| --- | --- |
| **Robustness** | Ability to tolerate anticipated variations without changing structure |
| **Fault tolerance** | Continued correct operation despite specified faults |
| **Graceful degradation** | Reduced but acceptable function under fault, rather than total loss |
| **Antifragility** (Taleb) | Systems that improve from stressors; used conceptually, rarely as an engineering specification |
| **Brittleness** | Sudden collapse when operating at or beyond a boundary |
| **Adaptive capacity** | Ability to adjust behavior or structure in response to unforeseen situations |
| **Safety-I vs. Safety-II** | Safety-I minimizes things that go wrong; Safety-II emphasizes ensuring things go right under varying conditions |
| **Metastability** | A state where the system remains degraded even after the triggering fault is removed, sustained by its own feedback |

**Key Points**

- Resilience is a property of the **socio-technical system**, including operators, maintainers, and procedures, not only hardware and software.
- **Graceful degradation** requires that degraded modes be designed, verified, and tested in advance; degraded modes that are never exercised often fail when first needed.
- Resilience typically costs efficiency (spare capacity, monitoring overhead, conservative limits), so it should be balanced against performance goals through explicit trade-off analysis.

---

### Architectural Patterns for Containment and Recovery

#### 1. Fault Containment Regions (FCRs) and Isolation Boundaries

Partition the system into regions such that a fault inside one region cannot directly cause errors in another. Boundaries can be physical (separate power, separate hardware), logical (process and memory isolation, hypervisors), temporal (time-triggered scheduling, watchdog partitions), and informational (validated interfaces, sanity checks).

```mermaid
flowchart LR
    subgraph FCR1["Fault Containment Region: Perception"]
        P1[Camera driver]
        P2[Detection model]
    end
    subgraph FCR2["Fault Containment Region: Planning"]
        PL[Planner]
    end
    subgraph FCR3["Fault Containment Region: Real-time Control"]
        C1[Servo controller]
        C2[Command validator]
    end
    subgraph FCR4["Fault Containment Region: Safety"]
        S1[Safety controller]
        S2[STO circuits]
    end
    P2 -->|validated, timestamped messages| PL
    PL -->|bounded setpoints| C2
    C2 --> C1
    S1 -.independent authority.-> S2
    S2 -.torque removal.-> C1
```

#### 2. Redundancy Patterns

| Pattern | Description | Notes |
| --- | --- | --- |
| **Dual modular redundancy (DMR)** | Two channels compare outputs | Detects disagreement; cannot determine which is correct without a third source |
| **Triple modular redundancy (TMR)** | Three channels with majority voting | Masks a single fault; higher cost |
| **1oo2 / 2oo2 / 2oo3 voting** | Safety-industry notation for voting logic (1-out-of-2, etc.) | Trade off safety versus availability |
| **Hot / warm / cold standby** | Standby unit is running, partially ready, or off | Trade-off among switchover time, cost, and power |
| **Analytical redundancy** | Estimate a quantity from other measurements and models to cross-check sensors | Example: compare motor-current-based torque with force sensor reading |
| **Diverse redundancy** | Different technologies or implementations performing the same function | Reduces common-cause failure |
| **Sensor fusion redundancy** | Combine heterogeneous sensors so that loss of one degrades but does not eliminate estimation | Example: LiDAR + wheel odometry + IMU |

**Example**

A mid-value-select (median) voter for three redundant sensor readings:

```python
def median_voter(a: float, b: float, c: float, tol: float = 0.05):
    """Return (value, healthy_mask). Flags channels deviating from median by > tol."""
    vals = [a, b, c]
    med = sorted(vals)[1]
    healthy = [abs(v - med) <= tol for v in vals]
    return med, healthy

value, health = median_voter(1.00, 1.01, 1.90)
print(value, health)
```

**Output**



```
1.01 [True, True, False]
```

#### 3. Detection Mechanisms

| Mechanism | Detects | Notes |
| --- | --- | --- |
| **Watchdog timer** | Hung or crashed process/processor | Hardware watchdog that resets or forces safe state if not periodically serviced |
| **Heartbeat / liveness checks** | Missing peers | Timeouts must be chosen relative to expected jitter |
| **Deadline monitoring** | Timing violations | Detect overruns in periodic tasks |
| **Range and plausibility checks** | Out-of-range or physically implausible values | Includes rate-of-change limits |
| **Cross-checks / consistency checks** | Disagreement among redundant or related sources | Analytical redundancy |
| **CRC, checksums, sequence counters** | Corrupted, repeated, or lost messages | Black-channel approaches (for example, PROFIsafe, CIP Safety, FSoE) use these for safety communication |
| **Residual monitoring** | Model-vs-measurement discrepancy | Kalman filter innovation (Mahalanobis distance) tests |
| **Anomaly detection (statistical or learned)** | Unmodeled deviations | Requires validation; false positives and negatives must be characterized |
| **Built-in self-test (BIST) / power-on self-test** | Latent hardware faults | Also used periodically to reveal dormant faults |
| **Diagnostic coverage (DC)** | Fraction of dangerous failures detected | Used in ISO 13849-1 and IEC 61508 |

The innovation (residual) test commonly applied to state estimators computes the normalized innovation squared:

$$\epsilon_k = \nu_k^{\top} S_k^{-1} \nu_k, \qquad \nu_k = z_k - H \hat{x}_{k|k-1}$$

where $\nu_k$ is the innovation and $S_k$ its covariance. Under a correct linear-Gaussian model, $\epsilon_k$ follows a chi-square distribution with degrees of freedom equal to the measurement dimension, so a threshold can be selected for a target false-alarm rate. Persistent exceedance suggests a sensor fault, model mismatch, or an outlier.

**Example**

```python
import numpy as np
from scipy.stats import chi2

def innovation_gate(z, z_pred, S, alpha=0.001):
    """Return True if measurement is consistent with the prediction."""
    nu = z - z_pred
    eps = float(nu.T @ np.linalg.inv(S) @ nu)
    threshold = chi2.ppf(1 - alpha, df=len(z))
    return eps <= threshold, eps, threshold

z = np.array([2.1, 0.9])
z_pred = np.array([2.0, 1.0])
S = np.diag([0.04, 0.04])
print(innovation_gate(z, z_pred, S))
```

#### 4. Containment and Limiting Mechanisms

| Mechanism | Purpose | Example |
| --- | --- | --- |
| **Command validators / limiters** | Prevent out-of-envelope commands from reaching actuators | Clamp velocity, acceleration, jerk, torque, workspace bounds |
| **Rate limiters and slew limiting** | Prevent step disturbances | Smooth setpoint transitions after mode change |
| **Circuit breaker pattern** | Stop calling a failing dependency to prevent cascading failure | Stop calling a failed cloud planning service; use local fallback |
| **Bulkheads** | Isolate resources so exhaustion in one function does not starve others | Dedicated CPU cores or thread pools for control |
| **Timeouts** | Bound waiting on unresponsive components | All blocking calls have deadlines |
| **Backpressure and load shedding** | Drop or defer non-essential work when overloaded | Reduce camera frame rate or model resolution under load |
| **Retry with exponential backoff and jitter** | Avoid retry storms | Reconnect attempts randomized |
| **Idempotent commands** | Safe to repeat without unintended effects | "Set target = X" rather than "Increment target" |
| **Input validation at trust boundaries** | Reject malformed or stale data | Timestamp age check, schema validation |

**Example**

A command-validation wrapper implementing bounds, rate limiting, and staleness rejection at the boundary between planner and real-time controller:

```python
import time

class CommandGuard:
    def __init__(self, v_max, a_max, max_age_s, dt):
        self.v_max, self.a_max = v_max, a_max
        self.max_age_s, self.dt = max_age_s, dt
        self.prev = 0.0

    def filter(self, cmd_velocity: float, stamp: float, now: float = None) -> float:
        now = time.monotonic() if now is None else now
        if now - stamp > self.max_age_s:           # stale -> decay toward zero
            target = 0.0
        else:
            target = max(-self.v_max, min(self.v_max, cmd_velocity))  # clamp
        step = self.a_max * self.dt                # rate limit
        delta = max(-step, min(step, target - self.prev))
        self.prev += delta
        return self.prev

guard = CommandGuard(v_max=1.0, a_max=2.0, max_age_s=0.2, dt=0.01)
print(guard.filter(5.0, stamp=100.0, now=100.05))   # clamps and rate-limits
print(guard.filter(5.0, stamp=100.0, now=101.00))   # stale -> ramps toward zero
```

#### 5. Recovery Strategies

| Strategy | Description | Considerations |
| --- | --- | --- |
| **Retry** | Repeat the failed operation | Suitable for transient faults; must be bounded and idempotent |
| **Rollback / checkpoint restore** | Return to last known-good state | Requires consistent checkpoints; physical actions cannot be rolled back |
| **Roll-forward / forward recovery** | Move to a new consistent state | Example: relocalize from scratch |
| **Failover** | Switch to redundant unit | Switchover time must meet the process's tolerance |
| **Restart / reboot (micro-reboot)** | Restart a faulty component in isolation | Design for fast, stateless or recoverable restarts (supervisor trees, lifecycle nodes) |
| **Degraded mode / limp-home** | Continue with reduced capability | Example: reduced speed, reduced payload, operator-assisted mode |
| **Safe state transition** | Enter a state in which hazard is removed or minimized | Definition depends on application; for a robot arm, stopping in place with brakes engaged may be safe, while for a mobile robot on a slope it may not be |
| **Human-in-the-loop intervention** | Request operator assistance | Provide clear diagnostics and procedures |
| **Self-healing / reconfiguration** | Automatically reassign tasks or functions | Fleet task reallocation; sensor reconfiguration |

**Important**: The definition of "safe state" is application-specific. A monitored stop is not always the safest condition (for example, a vehicle halting in an intersection, or a robot holding a load over a person). Safe states must be defined per hazard analysis, not assumed.

#### 6. Supervisor and Lifecycle Patterns

Use a supervisor to monitor and manage component lifecycles, restarting components according to policy (Erlang/OTP supervision trees are a canonical model). In ROS 2, **managed (lifecycle) nodes** expose states (unconfigured, inactive, active, finalized, and error handling) so that a supervisor can orchestrate startup, shutdown, and recovery deterministically.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure
    Inactive --> Active: activate
    Active --> Inactive: deactivate
    Inactive --> Unconfigured: cleanup
    Active --> ErrorProcessing: fault detected
    ErrorProcessing --> Unconfigured: recovered
    ErrorProcessing --> Finalized: unrecoverable
    Unconfigured --> Finalized: shutdown
    Inactive --> Finalized: shutdown
    Finalized --> [*]
```

#### 7. Degradation Ladder (Mode Management)

Define an explicit hierarchy of operating modes with entry/exit conditions:

| Mode | Capability | Trigger to Enter | Exit Condition |
| --- | --- | --- | --- |
| **Nominal** | Full speed, full function | All health checks pass | Fault detected |
| **Degraded – reduced speed** | Speed capped, larger safety margins | Non-critical sensor degraded or localization uncertainty elevated | Health restored for a defined period |
| **Degraded – assisted** | Operator confirmation for each action | Perception confidence low | Operator releases; confidence restored |
| **Minimal risk condition** | Controlled stop or hold in a safe location | Critical function lost, but controlled motion possible | Repair or operator recovery |
| **Safe stop / protective stop** | Motion inhibited, brakes applied | Safety function triggered | Reset by authorized action per procedure |
| **Emergency stop** | Immediate removal of hazard energy | E-stop actuated | Deliberate reset after cause is cleared |

```mermaid
stateDiagram-v2
    [*] --> Nominal
    Nominal --> ReducedSpeed: minor degradation
    ReducedSpeed --> Nominal: health restored
    ReducedSpeed --> Assisted: perception confidence low
    Assisted --> ReducedSpeed: confidence restored
    Assisted --> MinimalRisk: critical function lost
    ReducedSpeed --> MinimalRisk: critical function lost
    Nominal --> MinimalRisk: critical function lost
    MinimalRisk --> SafeStop: controlled stop complete
    Nominal --> SafeStop: protective stop input
    SafeStop --> Nominal: authorized reset and checks pass
    Nominal --> EStop: emergency stop pressed
    ReducedSpeed --> EStop: emergency stop pressed
    Assisted --> EStop: emergency stop pressed
    MinimalRisk --> EStop: emergency stop pressed
    SafeStop --> EStop: emergency stop pressed
    EStop --> SafeStop: e-stop released and reset acknowledged
```

**Example**

```python
from enum import Enum, auto

class Mode(Enum):
    NOMINAL = auto()
    REDUCED = auto()
    ASSISTED = auto()
    MIN_RISK = auto()
    SAFE_STOP = auto()

class ModeManager:
    SPEED_LIMITS = {Mode.NOMINAL: 1.5, Mode.REDUCED: 0.5,
                    Mode.ASSISTED: 0.2, Mode.MIN_RISK: 0.1, Mode.SAFE_STOP: 0.0}

    def __init__(self):
        self.mode = Mode.NOMINAL

    def evaluate(self, localization_ok: bool, perception_conf: float,
                 critical_fault: bool, safety_trip: bool) -> Mode:
        if safety_trip:
            self.mode = Mode.SAFE_STOP
        elif critical_fault:
            self.mode = Mode.MIN_RISK
        elif perception_conf < 0.4:
            self.mode = Mode.ASSISTED
        elif not localization_ok or perception_conf < 0.7:
            self.mode = Mode.REDUCED
        else:
            self.mode = Mode.NOMINAL
        return self.mode

    def speed_limit(self) -> float:
        return self.SPEED_LIMITS[self.mode]
```

Production implementations add **hysteresis** and minimum dwell times so that the system does not oscillate between modes, and they require explicit authorized transitions out of safe-stop states.

---

### Cascading Failure in Multi-Robot and Networked Systems

Fleets and plants are networks: load, information, and faults flow along edges. Cascades can occur when a failed node redistributes its load to neighbors whose capacity is limited.

A simple load-redistribution model: node $i$ has load $L_i$ and capacity $C_i = (1+\alpha)L_i^{0}$, where $\alpha \ge 0$ is a tolerance margin. When a node fails, its load is redistributed to surviving neighbors; any node whose load exceeds its capacity fails in turn.

**Example**

```python
import networkx as nx

def cascade(G, capacity, load, initial_failure):
    failed = {initial_failure}
    frontier = [initial_failure]
    while frontier:
        new_failures = []
        for f in frontier:
            neighbors = [n for n in G.neighbors(f) if n not in failed]
            if not neighbors:
                continue
            share = load[f] / len(neighbors)
            for n in neighbors:
                load[n] += share
                if load[n] > capacity[n] and n not in failed:
                    failed.add(n)
                    new_failures.append(n)
        frontier = new_failures
    return failed

G = nx.path_graph(6)                              # linear topology
base_load = {n: 1.0 for n in G}
for alpha in (0.1, 0.6, 1.5):
    capacity = {n: (1 + alpha) * base_load[n] for n in G}
    load = dict(base_load)
    print(alpha, sorted(cascade(G, capacity, load, initial_failure=2)))
```

[Inference: exact output depends on the topology and redistribution rule; the trend illustrated is that larger tolerance margins $\alpha$ arrest cascades earlier.]

**Key Points**

- **Capacity margins**, **heterogeneity**, **modular topology**, and **load shedding** all reduce cascade risk.
- **Tightly coupled, highly optimized** systems (minimal slack, just-in-time) are more prone to cascades. Resilience requires deliberate slack.
- In fleet systems, **deadlock and livelock** in traffic management are cascades of a special kind: a local blockage propagates as vehicles queue behind each other. Countermeasures include reservation schemes, priority rules, deadlock detection, and re-planning with timeouts.
- **Metastable failures** arise when a trigger (for example, a load spike) pushes the system into a state where its own recovery behavior (retries, cache misses, rebalancing) sustains overload even after the trigger disappears. Mitigation includes load shedding, retry budgets, circuit breakers, and exponential backoff with jitter.

---

### Software-Specific Failure Propagation in Robotics

| Failure Source | Propagation Path | Mitigation |
| --- | --- | --- |
| **Unbounded queues / memory growth** | Latency growth, then deadline misses, then out-of-memory kill | Bounded queues, QoS history depth limits, drop-oldest policies |
| **Priority inversion** | Low-priority task holds resource needed by real-time task | Priority inheritance/ceiling mutexes, lock-free structures |
| **Blocking calls in control loops** | Timing violations | Non-blocking I/O; separate threads/executors |
| **Time synchronization errors** | Misaligned sensor fusion, wrong transforms | PTP/NTP monitoring, timestamp validation, hardware time-stamping |
| **Transform (frame) errors** | Incorrect spatial relationships | Frame graph validation; static transform verification at startup |
| **Numerical issues (NaN/Inf propagation)** | NaN passes silently through computations into commands | Validate inputs/outputs; `isfinite` checks at boundaries |
| **Configuration errors** | Wrong parameters (units, limits, calibration) | Schema validation, configuration review, checksums, versioned configs |
| **Dependency / version mismatch** | Interface incompatibility | Version pinning, contract tests, compatibility checks at startup |
| **ML model failure (distribution shift)** | Confident but wrong perception outputs | Out-of-distribution detection, runtime monitors, fallback to conservative behavior, confidence calibration [Inference: effectiveness varies by method and domain] |
| **Resource leaks** | Slow degradation until failure | Soak tests, resource monitors, watchdogs, scheduled restarts |
| **Error-handling defects** | Fault-handling code itself fails | Test fault paths; fault injection |
| **Logging/diagnostics overload** | I/O saturation impairs core functions | Rate-limit logs; isolate diagnostic resources |

**Example**

Guarding against silent NaN propagation at a module boundary:

```python
import math

def validate_command(vec, limit):
    """Reject non-finite or out-of-limit commands; fall back to zero."""
    if any(not math.isfinite(x) for x in vec):
        return [0.0] * len(vec), "non-finite"
    if any(abs(x) > limit for x in vec):
        return [max(-limit, min(limit, x)) for x in vec], "clamped"
    return list(vec), "ok"

print(validate_command([0.2, float("nan"), 0.1], limit=1.0))
print(validate_command([2.0, -3.0], limit=1.0))
```

**Output**



```
([0.0, 0.0, 0.0], 'non-finite')
([1.0, -1.0], 'clamped')
```

---

### Feedback Loops, Delay, and Stability as Propagation Mechanisms

In closed-loop systems, faults may not merely propagate; they can be **amplified** by feedback. Added delay or saturation reduces stability margins. For a loop with plant $G(s)$ and controller $K(s)$, an additional delay $T_d$ multiplies the loop transfer function by $e^{-sT_d}$, adding phase lag:

$$\Delta\phi(\omega) = -\omega T_d$$

If the phase margin $\phi_m$ of the nominal loop is finite, the additional delay that drives the loop to instability at gain-crossover frequency $\omega_c$ is approximately:

$$T_{d,\max} \approx \frac{\phi_m}{\omega_c}$$

with $\phi_m$ in radians. [Inference: this is a first-order estimate; multiple crossovers and nonlinearity alter the result.]

**Example**

A servo loop with $\phi_m = 45^\circ = 0.785$ rad and $\omega_c = 200$ rad/s tolerates approximately $0.785/200 \approx 3.9$ ms of additional delay before instability. A network hiccup or a scheduler jitter spike exceeding that value can therefore convert a timing fault into an oscillation or runaway, which is why control loops are given deterministic timing, and why command staleness and jitter should be monitored explicitly.

Other amplifying nonlinearities include **actuator saturation with integrator windup** (large overshoot after saturation), **backlash and stick-slip** (limit cycles), and **estimator divergence** (a poor estimate feeds a controller that pushes the system further from the estimator's linearization point).

---

### Human and Organizational Factors

Failures in automation frequently involve people and procedures. Design for resilience should address:

| Factor | Issue | Mitigation |
| --- | --- | --- |
| **Automation surprise / mode confusion** | Operator misunderstands current automation mode | Clear mode annunciation; consistent HMI; limited hidden modes |
| **Alarm flooding** | Cascade of alarms hides root cause | Alarm rationalization (for example, ISA-18.2 / IEC 62682), first-out indication, alarm suppression logic |
| **Complacency and skill decay** | Operators lose skills with rare manual intervention | Training, simulation drills, meaningful operator engagement |
| **Bypass and muting practices** | Safety devices defeated for production convenience | Design that makes safe operation convenient; controlled, logged bypass procedures |
| **Maintenance-induced faults** | Errors introduced during repair/upgrade | Checklists, lock-out/tag-out, post-maintenance verification |
| **Normalization of deviance** | Repeated tolerance of anomalies until a failure occurs | Trend review, incident learning, defined action thresholds |
| **Knowledge silos** | Only one person understands a subsystem | Documentation, cross-training |
| **Change management** | Uncontrolled configuration or software changes | Version control, staged rollouts, rollback plans, impact analysis |

---

### Testing and Verification of Resilience

| Approach | Purpose | Notes |
| --- | --- | --- |
| **Fault injection (software-implemented)** | Corrupt messages, delay, drop, or duplicate data; kill processes | Verify detection and containment; tools include network emulators and process killers |
| **Fault injection (hardware)** | Disconnect sensors, drop power, inject noise | Requires safe test procedures |
| **Chaos engineering** | Controlled, hypothesis-driven experiments on production-like systems | Define steady-state metrics and blast-radius limits before injecting |
| **Simulation and digital twins** | Explore failure scenarios safely at scale | Model fidelity limits confidence |
| **Hardware-in-the-loop (HIL) / software-in-the-loop (SIL)** | Test with real controllers and simulated plant | Enables repeatable fault scenarios |
| **Stress and soak testing** | Reveal resource leaks, timing degradation | Long-duration runs |
| **Model checking / formal verification** | Prove properties of protocols, mode logic, and state machines | Tools such as TLA+, UPPAAL, NuSMV; scope limited to modeled behavior |
| **Runtime verification / monitoring** | Check properties online against specifications | Monitors themselves must be verified |
| **Game days / drills** | Rehearse human response to failures | Exercises operators and procedures |
| **Post-incident review (blameless)** | Learn systemic causes | Focus on system conditions rather than individual blame |

**Example**

A fault-injection test plan fragment for a mobile robot:

```yaml
experiment: lidar_dropout_during_docking
hypothesis: >
  If LiDAR data stops for up to 500 ms, the robot decelerates to a stop
  within 0.3 m and does not contact the dock; navigation recovers
  automatically within 5 s of data resumption.
steady_state_metrics:
  - max_speed_mps <= 0.25
  - position_error_m <= 0.02
injection:
  target: /scan
  action: drop_messages
  duration_ms: [100, 250, 500, 1000]
abort_conditions:
  - emergency_stop_asserted
  - distance_to_obstacle_m < 0.15
expected_behavior:
  duration_le_500ms: [speed_reduction, hold_last_valid_estimate_with_covariance_growth]
  duration_gt_500ms: [controlled_stop, raise_diagnostic, await_data]
pass_criteria:
  - no_contact
  - stop_distance_m <= 0.3
  - recovery_time_s <= 5
```

---

### Design Principles Summary

| Principle | Statement |
| --- | --- |
| **Assume failure** | Design for the certainty that components, software, networks, and humans will fail |
| **Defense in depth** | Layer independent barriers (prevent, detect, contain, mitigate, recover) |
| **Fail to a defined safe state** | Define safe states per hazard; do not assume "stop" is always safe |
| **Isolate and contain** | Use fault containment regions and validated interfaces |
| **Avoid common cause** | Use diversity and separation for redundant elements |
| **Detect early** | Monitor plausibility, timing, and consistency continuously |
| **Bound everything** | Bound queues, retries, timeouts, command magnitudes, and rates |
| **Degrade gracefully** | Design and test intermediate modes between full function and shutdown |
| **Keep safety independent** | Maintain freedom from interference between safety and non-safety functions |
| **Preserve slack** | Maintain capacity margins to arrest cascades |
| **Make failures visible** | Provide diagnostics that help operators identify root cause |
| **Test the failure paths** | Fault handling code and degraded modes must be exercised regularly |
| **Learn continuously** | Feed incident and near-miss data back into design and procedures |

---

### Relevant Standards and Frameworks

| Standard / Framework | Relevance |
| --- | --- |
| **IEC 61508** | Functional safety of E/E/PE safety-related systems; SIL concepts, diagnostic coverage, systematic capability |
| **ISO 13849-1 / -2** | Safety-related parts of control systems in machinery; performance levels and categories |
| **IEC 62061** | Functional safety of safety-related control systems for machinery |
| **ISO 10218-1/-2** | Industrial robot safety requirements |
| **ISO 12100** | Risk assessment and risk reduction for machinery |
| **ISO 26262** | Automotive functional safety; concepts (ASIL, freedom from interference) often referenced for mobile autonomy |
| **ISO 21448 (SOTIF)** | Safety of the intended functionality; addresses hazards without component faults (performance limitations, misuse) |
| **UL 4600** | Safety case approach for autonomous products |
| **ISO 3691-4** | Safety of driverless industrial trucks |
| **IEC 62443** | Industrial cybersecurity; relevant to fault propagation via cyber channels |
| **MIL-STD-882 / SAE ARP4761** | System safety and safety assessment methods (FTA, FMEA, CCA) |
| **NASA/ESA fault-management practices** | Fault protection architectures for autonomous space systems |
| **Safety cases (GSN – Goal Structuring Notation)** | Structured argumentation that safety claims are supported by evidence |

Editions and scope change over time; verify current versions and applicability for the target domain and jurisdiction.

---

### Worked Example: Designing Resilience for an AMR Docking Function

**Scenario**: An AMR docks with a charging station using a camera-based fiducial detection and short-range LiDAR for final alignment.

#### Step 1: Identify Failure Modes and Propagation

| Initiating Fault | Propagation | Potential Consequence |
| --- | --- | --- |
| Camera glare | Fiducial pose error → wrong approach angle | Misaligned contacts, dock damage |
| LiDAR dropout | No range feedback in final approach | Overrun into dock |
| Wheel slip | Odometry error | Drift while relying on dead reckoning |
| Controller deadline miss | Velocity discontinuity | Overshoot |
| Dock power fault | Robot believes charging but battery not charging | Battery depletion, task failure (slow cascade) |
| Stale detection message | Old pose used | Wrong correction direction |

#### Step 2: Define Barriers

| Barrier Type | Implementation |
| --- | --- |
| **Prevent** | Camera hood, lens heating, calibrated exposure, redundant fiducials |
| **Detect** | Image quality metric, LiDAR heartbeat, odometry-vs-LiDAR residual, message age check, charge current sensing |
| **Contain** | Speed limiter tied to perception confidence; command validator; bumper switch; independent safety-rated scanner |
| **Recover** | Backoff and retry (bounded to 3 attempts), relocalize, request assistance |
| **Learn** | Log dock attempts with sensor data; fleet-level failure statistics; adjust thresholds |

#### Step 3: Mode Logic (Sketch)

```mermaid
flowchart TD
    START[Approach dock zone] --> CHK{Perception healthy and data fresh?}
    CHK -- yes --> FINE[Fine alignment at low speed]
    CHK -- no --> HOLD[Stop and hold]
    HOLD --> RETRY{Retry count under 3?}
    RETRY -- yes --> BACK[Back off and re-approach]
    BACK --> START
    RETRY -- no --> HELP[Raise alert and request operator assistance]
    FINE --> CONT{Contact confirmed and charge current detected?}
    CONT -- yes --> DONE[Docked and charging]
    CONT -- no --> BACK
    FINE --> BUMP{Bumper or safety scanner trip?}
    BUMP -- yes --> HOLD
```

#### Step 4: Verify

- Inject camera blackouts, LiDAR dropouts of varied durations, stale messages, and wheel-slip disturbances in simulation and on a test rig.
- Verify stopping distance at the maximum permitted docking speed against the required clearance, including the latency budget for detection, decision, and actuation:

$$d_{\text{stop}} = v\,(T_{\text{detect}} + T_{\text{compute}} + T_{\text{actuate}}) + \frac{v^2}{2a_{\text{brake}}}$$

**Example**

With $v = 0.25$ m/s, total latency of $0.15$ s, and $a_{\text{brake}} = 0.5$ m/s$^2$:

$$d_{\text{stop}} = 0.25 \times 0.15 + \frac{0.25^2}{2 \times 0.5} = 0.0375 + 0.0625 = 0.10\ \text{m}$$

The required clearance and speed limits are then set to provide margin over this computed distance. Real values must account for load, floor friction, and measurement uncertainty. Behavior may vary with conditions.

---

### Common Pitfalls

| Pitfall | Explanation | Remedy |
| --- | --- | --- |
| Treating redundancy as sufficient | Identical redundant channels share common-cause failures | Apply diversity, separation, and CCF analysis |
| Untested fallback paths | Degraded modes fail on first use | Regularly exercise and test them, including in production-like drills |
| Unbounded retries | Retry storms and metastable failures | Retry budgets, exponential backoff with jitter, circuit breakers |
| Detection without action | Monitors log anomalies but nothing responds | Tie detection thresholds to defined mode transitions |
| Excessive false alarms | Operators learn to ignore alarms | Tune thresholds; alarm rationalization; prioritize |
| Assuming "stop" is always safe | Stopping may create a different hazard | Define safe states through hazard analysis |
| Fault handling coupled to the fault source | The recovery logic depends on the failed component | Independent monitors and independent recovery paths |
| Over-reliance on independence assumptions | Fault tree math assumes independence | Explicit CCF modeling and dependency analysis |
| Ignoring human factors | Best technical design undermined by procedures | Include operators and maintainers in the analysis and testing |
| Optimizing away slack | Efficiency-only optimization removes buffers | Explicit capacity margins as requirements |
| Safety and non-safety entanglement | Non-safety software failure defeats safety functions | Maintain freedom from interference; independent safety controller |
| Ignoring latent faults | Dormant faults revealed only at the time of demand | Periodic proof tests and diagnostics with adequate coverage |

---

### Conclusion

Failure propagation is the study of how local faults become system-level failures through data, control, timing, resource, physical, human, and organizational channels. Resilience is the complementary discipline of ensuring that such propagation is anticipated, detected, contained, and recovered from, and that the system and its operators learn from disruptions. Effective design in robotics and automation combines analytical methods (FMEA, FTA, STPA, reliability modeling) that expose propagation paths with architectural measures (fault containment regions, validated interfaces, diverse redundancy, watchdogs, supervisors, graceful degradation, independent safety functions) that interrupt them. Verification through fault injection, simulation, hardware-in-the-loop testing, and operational drills confirms that the intended barriers work under realistic conditions, while attention to human and organizational factors addresses the failure sources that purely technical measures cannot. Because all quantitative predictions rest on assumptions and all behavior can vary with conditions, resilient design treats models as aids to judgment, maintains explicit margins, and continuously updates its understanding from operational evidence.

**Related Topics**

- Functional Safety Lifecycle (IEC 61508, ISO 13849) and Safety Integrity Levels
- STPA and System-Theoretic Accident Models
- Fault Tree Analysis and Reliability Block Diagrams in Depth
- Common Cause Failure Modeling and Diversity Strategies
- Watchdogs, Heartbeats, and Health Monitoring Architectures
- Mixed-Criticality Systems and Freedom from Interference
- Graceful Degradation and Mode Management Design
- Chaos Engineering and Fault Injection for Cyber-Physical Systems
- Cascading Failures and Fleet-Level Deadlock Avoidance
- Runtime Monitoring and Assurance for Learning-Enabled Components
- Safety Cases and Goal Structuring Notation
- Predictive Maintenance and Prognostics and Health Management (PHM)
- Resilience Engineering and Safety-II Concepts
- Alarm Management and Human-Machine Interface Design