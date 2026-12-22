## Long Duration Autonomy


### Overview

**Long duration autonomy (LDA)** is the capability of a robotic or automated system to operate without human intervention for extended periods: days, weeks, months, or years. It is distinct from short-horizon autonomy, where a single mission completes within minutes or hours and a human can reset the system between runs.

At long time scales, the dominant failure modes change. A navigation algorithm that fails once in 10,000 attempts is effectively reliable for a one-hour mission, but a robot that makes thousands of navigation attempts per day will meet that failure within days. Slow effects that are negligible in a short run become decisive: sensor drift, battery degradation, map staleness, memory leaks, accumulated odometry error, wear, dirt, software state corruption, and changes in the environment itself.

**Key Points**

- LDA is a systems problem that spans behavior architecture, perception, localization, power management, health monitoring, software reliability, and operations.
- The goal is not zero failures. It is **bounded, recoverable failures**, where the system detects its own degradation, recovers autonomously when it can, and requests help in a safe state when it cannot.
- The key metrics are time-based (mean time between interventions, availability, autonomy ratio), not single-mission success rates.
- Long-run evidence is statistical. Behavior over weeks cannot be inferred from a few hours of testing.

### Terminology Refresher

- **Behavior tree (BT):** a tree of nodes ticked periodically; each returns `SUCCESS`, `FAILURE`, or `RUNNING`. Composite nodes (Sequence, Fallback, Parallel) route ticks to children.
- **Finite state machine (FSM):** a model with discrete states and guarded transitions between them.
- **Watchdog:** a monitor that triggers a corrective action if a process fails to signal liveness within a deadline.
- **Fail-safe / safe state:** a configuration the system can enter, such as stopped with brakes engaged, that avoids harm when it cannot continue.
- **Lifecycle node:** a managed software component with explicit states (unconfigured, inactive, active, finalized), as in ROS 2.
- **Intervention:** any event where a human must physically or remotely assist, reset, or correct the system.

### Why Long Duration Changes the Problem

| Factor | Short mission | Long duration |
| --- | --- | --- |
| Failure tolerance | Rare failures acceptable | Rare failures become routine |
| Environment | Effectively static | Changes (furniture, lighting, seasons, people) |
| State | Fresh at start | Accumulates errors and stale data |
| Hardware | Treated as constant | Wears, drifts, degrades, and fails |
| Software | Short-lived processes | Leaks, fragmentation, clock issues, log growth |
| Energy | Single charge | Repeated charge cycles and battery aging |
| Human role | Operator present | Operator remote or absent |

The compounding effect of repeated attempts can be quantified. If each task has independent failure probability $p$, the probability of at least one failure in $n$ tasks is:

$$P(\text{failure in } n) = 1 - (1-p)^n$$

For $p = 10^{-3}$ and $n = 2000$ tasks, this is $1 - 0.999^{2000} \approx 0.865$. Per-task reliability that looks excellent therefore still yields frequent failures over a deployment, and the architecture must handle them.

### Architecture for Long Duration Autonomy

LDA architectures typically add layers around the core task-execution logic: a supervisor that manages system health, a persistence layer that survives restarts, and a recovery hierarchy that escalates through increasingly drastic remedies.

```mermaid
flowchart TD
    subgraph Ops["Operations layer"]
        FM["Fleet / remote operations"]
        TEL["Telemetry and alerting"]
    end
    subgraph Sup["Supervisory layer"]
        HM["Health monitor"]
        WD["Watchdogs"]
        RM["Resource manager<br/>(energy, storage, compute)"]
        REC["Recovery manager"]
    end
    subgraph Exec["Task execution layer"]
        SCH["Task scheduler"]
        BT["Behavior tree / FSM"]
        SK["Skills<br/>(navigate, dock, manipulate)"]
    end
    subgraph Base["Platform layer"]
        PER["Perception and localization"]
        ACT["Actuation and drivers"]
        PST["Persistent state store"]
    end
    FM <--> TEL
    TEL <--> HM
    HM --> REC
    WD --> REC
    RM --> SCH
    REC --> BT
    SCH --> BT
    BT --> SK
    SK --> PER
    SK --> ACT
    BT <--> PST
    HM <--> PER
    HM <--> ACT
```

Principal responsibilities:

1. **Task scheduler:** selects the next task using priorities, deadlines, and resource state (for example, deferring a long task when the battery is low).
2. **Behavior layer:** executes tasks with embedded recovery logic and preemption handling.
3. **Health monitor:** continuously evaluates sensor, actuator, software, and resource health.
4. **Recovery manager:** chooses and applies remedies in escalating order.
5. **Persistent state store:** keeps the information needed to resume after a restart.
6. **Operations layer:** provides remote visibility, alerting, and a human escalation path.

### Fault Tolerance and the Recovery Hierarchy

Recovery is most robust when organized as an escalation ladder, where each rung is tried only after the cheaper one fails. This avoids both under-reacting (repeating a failing action indefinitely) and over-reacting (rebooting for a transient glitch).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-label="Recovery escalation ladder (svg_diagram)">
<title>Recovery Escalation Ladder (svg_diagram)</title>
<rect width="760" height="400" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#222">Recovery Escalation Ladder (svg_diagram)</text>
<rect x="40" y="300" width="680" height="48" fill="#5cb85c" stroke="#333" />
<text x="380" y="330" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">1. Retry the action (bounded count, with backoff)</text>
<rect x="80" y="244" width="600" height="48" fill="#8fd16a" stroke="#333" />
<text x="380" y="274" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">2. Alternative method (replan, different grasp, different route)</text>
<rect x="120" y="188" width="520" height="48" fill="#f0e05a" stroke="#333" />
<text x="380" y="218" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">3. Reset a subsystem (restart node, re-localize, recalibrate)</text>
<rect x="160" y="132" width="440" height="48" fill="#f0ad4e" stroke="#333" />
<text x="380" y="162" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">4. Restart the stack or reboot the platform</text>
<rect x="200" y="76" width="360" height="48" fill="#e8776f" stroke="#333" />
<text x="380" y="106" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">5. Enter safe state and request human help</text>
<text x="380" y="378" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444">Cost, downtime, and loss of state increase toward the top (svg_diagram)</text>
</svg>

**Example**

A behavior tree fragment that embeds the ladder around a navigation step:

```python
import py_trees as pt


def navigation_with_recovery(nav_goal):
    navigate = pt.composites.Sequence(
        name="NavigateSequence",
        memory=True,
        children=[
            CheckLocalizationQuality("LocOK"),
            NavigateToPose("Nav", goal=nav_goal),
        ],
    )

    # Rung 1: bounded retry of the same action
    retry = pt.decorators.Retry(name="Retry3", child=navigate, num_failures=3)

    # Rung 2: alternative method
    replan_alt = pt.composites.Sequence(
        name="AlternativeRoute",
        memory=True,
        children=[
            ClearCostmaps("ClearMaps"),
            NavigateToPose("NavAlt", goal=nav_goal, planner="alternate"),
        ],
    )

    # Rung 3: subsystem reset
    reset_loc = pt.composites.Sequence(
        name="RelocalizeAndRetry",
        memory=True,
        children=[
            RestartLocalization("RestartLoc"),
            NavigateToPose("NavAfterReset", goal=nav_goal),
        ],
    )

    # Rung 5: terminal behavior
    safe_stop = pt.composites.Sequence(
        name="SafeStopAndAlert",
        memory=True,
        children=[StopRobot("Stop"), RaiseAlert("Alert", level="needs_help")],
    )

    return pt.composites.Selector(
        name="NavWithEscalation",
        memory=False,
        children=[retry, replan_alt, reset_loc, safe_stop],
    )
```

Decorator names, constructor parameters, and node classes such as `Retry` vary across `py_trees` versions, and `CheckLocalizationQuality`, `NavigateToPose`, `ClearCostmaps`, `RestartLocalization`, `StopRobot`, and `RaiseAlert` are placeholders for application-specific nodes. Verify against the installed library.

**Key Points**

- Retries must be **bounded** and ideally use backoff. Unbounded retry converts a transient fault into a livelock.
- The final rung must always exist and must always be reachable. A system with no safe terminal behavior will eventually reach a state it cannot handle.
- Record every escalation event. The frequency of rungs 3 and above is a leading indicator of degradation.

### Persistent State and Restart Resilience

Any process can crash, and any platform can lose power. LDA systems therefore treat the running state as reconstructible from durable storage.

State that is usually persisted:

- Task queue and mission progress (idempotent checkpoints).
- Map and localization anchors.
- Calibration parameters and their versions.
- Fault history and counters.
- Configuration and software version.

Design principles:

1. **Idempotent tasks:** re-running a step after a restart must not cause harm or duplicate effects.
2. **Atomic writes:** write to a temporary file and rename, or use a transactional store, so a crash mid-write cannot corrupt state.
3. **Checkpoint at safe boundaries:** persist at points where the world and the internal model are consistent.
4. **Versioned schemas:** a software update must be able to read state written by the previous version.
5. **Startup reconciliation:** on boot, compare persisted intent against sensed reality (for example, the robot may be somewhere unexpected) before resuming.

```python
import json, os, tempfile


def atomic_write_json(path, obj):
    d = os.path.dirname(path) or "."
    fd, tmp = tempfile.mkstemp(dir=d, suffix=".tmp")
    try:
        with os.fdopen(fd, "w") as f:
            json.dump(obj, f)
            f.flush()
            os.fsync(f.fileno())
        os.replace(tmp, path)   # atomic on POSIX filesystems
    except BaseException:
        if os.path.exists(tmp):
            os.remove(tmp)
        raise
```

`os.replace` is atomic for same-filesystem renames on POSIX; guarantees on other platforms and network filesystems may differ.

### Health Monitoring and Self-Diagnosis

A health monitor converts raw signals into a structured assessment that the behavior and supervisory layers can act on.

| Domain | Example signals | Typical action on degradation |
| --- | --- | --- |
| Sensors | Message rate, timestamp gaps, value variance, cross-sensor consistency | Switch to backup sensor, reduce speed |
| Localization | Covariance size, scan-match score, innovation statistics | Re-localize, request map relocation |
| Actuators | Motor current, temperature, tracking error | Derate, schedule maintenance |
| Compute | CPU load, memory growth, thread count, disk usage | Restart node, purge logs |
| Software | Node liveness, lifecycle state, dropped messages | Restart component |
| Power | State of charge, voltage sag, charge-cycle count | Return to charger, defer tasks |
| Environment | Obstruction frequency, blocked-route rate | Request map update |

A common pattern is to publish a **health vector** and a derived **operating mode**:

```mermaid
stateDiagram-v2
    [*] --> Nominal
    Nominal --> Degraded: sensor or actuator fault
    Degraded --> Nominal: fault cleared
    Degraded --> Recovering: recovery started
    Recovering --> Nominal: recovery succeeded
    Recovering --> SafeHold: recovery exhausted
    Nominal --> LowEnergy: state of charge below threshold
    LowEnergy --> Charging: dock reached
    Charging --> Nominal: charge complete
    SafeHold --> Recovering: human or remote reset
    SafeHold --> [*]: shutdown
```

#### Statistical Fault Detection

Slow degradation is easier to detect by tracking trends than by thresholding single samples. For a monitored signal $x_t$, an exponentially weighted moving average (EWMA) is:

$$z_t = \lambda x_t + (1-\lambda) z_{t-1}, \qquad 0 < \lambda \le 1$$

An alert can be raised when $z_t$ moves outside a band derived from the signal's baseline mean $\mu_0$ and standard deviation $\sigma_0$, such as $\mu_0 \pm L\sigma_z$, where $\sigma_z$ is the EWMA standard deviation. The choice of $\lambda$ and $L$ trades detection speed against false-alarm rate, and should be tuned on data from the target platform.

```python
class EwmaMonitor:
    def __init__(self, mu0, sigma0, lam=0.1, L=3.0):
        self.z = mu0
        self.mu0 = mu0
        self.lam = lam
        # steady-state EWMA standard deviation
        self.sigma_z = sigma0 * (lam / (2 - lam)) ** 0.5
        self.L = L

    def update(self, x):
        self.z = self.lam * x + (1 - self.lam) * self.z
        return abs(self.z - self.mu0) > self.L * self.sigma_z
```

### Software Reliability over Long Runs

Software defects that never appear in short tests surface over weeks:

- **Memory leaks and fragmentation** that grow slowly.
- **Unbounded growth** of logs, bags, caches, maps, or message queues.
- **Handle and file-descriptor leaks.**
- **Clock issues:** time jumps from NTP corrections, timestamp overflow, mixing wall time and monotonic time.
- **Numerical drift** in accumulated quantities (odometry, integrators) that are never re-anchored.
- **Certificate and token expiry** for network and cloud connections.
- **Disk exhaustion**, which can disable logging and then the system itself.

Mitigations:

| Problem | Mitigation |
| --- | --- |
| Leaks | Soak tests with memory tracking, per-node memory limits, supervised restart |
| Unbounded data | Retention policies, ring buffers, log rotation, quotas |
| Clock hazards | Use monotonic clocks for durations, handle time jumps explicitly |
| Drift | Periodic re-anchoring to absolute references (landmarks, docks, fiducials) |
| Expiry | Automated renewal, expiry alerts well before deadline |
| Cascading restart | Backoff and restart limits to prevent crash loops |

**Software rejuvenation** is the deliberate, scheduled restart of components during idle periods to clear accumulated state before it causes a failure. It is a pragmatic complement to fixing the underlying defect, not a replacement for it.

```ini
# systemd unit sketch: supervised restart with a rate limit (illustrative)
[Unit]
Description=Robot mission executive
StartLimitIntervalSec=300
StartLimitBurst=5

[Service]
ExecStart=/opt/robot/bin/mission_executive
Restart=on-failure
RestartSec=3
WatchdogSec=20
MemoryMax=2G
```

`WatchdogSec` requires the service to send periodic keep-alive notifications (via `sd_notify`) to systemd; directive availability and behavior depend on the systemd version.

### Energy and Resource Management

Energy autonomy is a scheduling problem: the system must complete useful work while guaranteeing it can always reach a charger.

A basic safe-return rule requires that the remaining energy $E$ exceed the cost of returning to the nearest charger plus a reserve:

$$E(t) \ge E_{\text{return}}(x_t) + E_{\text{reserve}}$$

where $E_{\text{return}}(x_t)$ is the estimated energy to travel from the current position $x_t$ to the nearest reachable charger. Any task should be admitted only if, after its worst-case energy cost $E_{\text{task}}$, the inequality still holds at the task's end position:

$$E(t) - E_{\text{task}} \ge E_{\text{return}}(x_{\text{end}}) + E_{\text{reserve}}$$

Considerations:

- **Battery aging:** usable capacity declines with charge cycles and temperature, so capacity estimates must be updated from observed discharge, not taken from the datasheet alone.
- **Opportunistic charging:** topping up when idle reduces deep-discharge cycles. [Inference: whether this extends battery life depends on the chemistry and the battery management system.]
- **Charger as a single point of failure:** a dock that is blocked or faulty can strand the whole fleet. Systems should detect docking failures and have alternatives.
- **Other resources:** consumables (filters, fluids), storage, bandwidth, and compute should be managed with the same admission-control logic.

```python
def admit_task(energy_now, task_cost_worst, return_cost_from_end, reserve):
    """Return True if the task leaves enough energy to reach a charger."""
    return (energy_now - task_cost_worst) >= (return_cost_from_end + reserve)
```

### Handling Environmental Change

Real environments change slowly and continuously. A map built on day one can become wrong on day thirty. Approaches:

1. **Dynamic and semi-static modeling:** distinguish permanent structure from objects that appear and move. Persistence filters and per-cell change probabilities are common ways to do this.
2. **Lifelong or continual mapping:** update, merge, and prune map data over time rather than treating the map as fixed.
3. **Multi-session and multi-condition localization:** store appearance or geometry under several conditions (lighting, season, layout) and match against the best.
4. **Change detection:** compare current observations to the expected model and flag persistent discrepancies for a map update or human review.
5. **Safe update policy:** apply map changes with validation so a corrupted observation cannot silently poison the shared map.

A simple per-cell persistence update treats each cell's occupancy as a two-state process that can be re-estimated online. One basic form keeps a log-odds occupancy value $\ell$ with bounded clamping so old evidence can be overturned:

$$\ell_t = \text{clamp}\big(\ell_{t-1} + \ell_{\text{meas}},\ \ell_{\min},\ \ell_{\max}\big)$$

Clamping prevents a cell from becoming so certain that new evidence takes very long to reverse it, which matters when the world changes.

### Learning and Adaptation over Time

Systems can use accumulated experience to improve, but adaptation introduces its own risks.

- **Parameter adaptation** (for example, speed limits per zone, learned traversal costs) must be bounded and logged.
- **Online learning** can drift into bad behavior from biased or adversarial data, so deployed models usually change only through validated update processes rather than free-running adaptation. [Inference: the right balance between online adaptation and controlled release depends on the application risk.]
- **Experience databases** (success and failure statistics per task, location, and time of day) let the scheduler avoid known trouble spots.
- **Anomaly reporting:** novel situations should be recorded for later human analysis and for adding to test suites.

### Human-Robot Interaction and Remote Operations

LDA does not eliminate humans. It changes their role from operator to supervisor.

- **Escalation protocol:** define what the robot reports, in what format, and how fast a response is expected.
- **Remote assistance:** operators resolve ambiguous situations (for example, approving a path or classifying an obstacle) through bounded interventions, while the robot keeps responsibility for safety.
- **Minimal-intervention design:** each intervention is logged with a cause code, so the most frequent causes can be engineered away.
- **Staff-friendly behavior:** in shared spaces, the robot should explain its state, yield predictably, and be easy to stop and restart.
- **Alert fatigue:** too many alerts cause real ones to be ignored; prioritize and aggregate.

### Metrics and Evaluation

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Autonomy ratio | $\dfrac{T_{\text{autonomous}}}{T_{\text{total}}}$ | Fraction of time without human help |
| MTBI | $\dfrac{T_{\text{operating}}}{N_{\text{interventions}}}$ | Mean time between interventions |
| MTBF | $\dfrac{T_{\text{operating}}}{N_{\text{failures}}}$ | Mean time between failures |
| MTTR | $\dfrac{\sum t_{\text{repair}}}{N_{\text{failures}}}$ | Mean time to recover |
| Availability | $\dfrac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$ | Fraction of time the system is usable |
| Task throughput | Tasks completed per day | Productive output |
| Recovery success rate | Fraction of faults resolved without help | Effectiveness of the recovery hierarchy |
| Distance or tasks between failures | Count-based analogue of MTBF | Normalizes for workload |

**Example**

A robot operates for $T = 720$ hours, experiences $N = 6$ failures, and each takes on average $\text{MTTR} = 2$ hours to restore. Then $\text{MTBF} = 720/6 = 120$ h, and:

$$A = \frac{120}{120 + 2} \approx 0.984$$

Availability is about 98.4%. Reducing MTTR to 1 hour raises it to $120/121 \approx 0.992$, which is often cheaper to achieve than doubling MTBF.

#### Estimating Reliability from Long-Run Data

If failures are modeled as a Poisson process with constant rate $\lambda$, then the maximum-likelihood estimate from $N$ failures over operating time $T$ is $\hat\lambda = N/T$. Under the same model, an exact confidence interval for the rate can be built from the chi-square distribution:

$$\frac{\chi^2_{\alpha/2,\ 2N}}{2T} \le \lambda \le \frac{\chi^2_{1-\alpha/2,\ 2N+2}}{2T}$$

(using the convention where $\chi^2_{p,\nu}$ is the $p$-quantile with $\nu$ degrees of freedom). Real systems often violate the constant-rate assumption through wear-out, infant mortality, and workload variation, so the model should be checked against the data.

```python
from scipy.stats import chi2


def failure_rate_ci(n_failures, total_hours, alpha=0.05):
    lo = 0.0 if n_failures == 0 else chi2.ppf(alpha / 2, 2 * n_failures) / (2 * total_hours)
    hi = chi2.ppf(1 - alpha / 2, 2 * n_failures + 2) / (2 * total_hours)
    return lo, hi
```

For a failure-free run of $T$ hours, a one-sided 95% upper bound on the failure rate is approximately $3/T$ (the "rule of three"). A claim of one failure per 1,000 hours therefore needs on the order of 3,000 failure-free hours, which is why long-run evidence is expensive and why accelerated and simulated testing matter.

### Testing and Validation for Long Duration

| Method | Purpose | Notes |
| --- | --- | --- |
| Soak tests | Expose leaks, drift, and slow degradation | Run for days or weeks on representative hardware |
| Fault injection | Verify the recovery hierarchy | Inject sensor, network, process, and power faults |
| Simulation campaigns | Cover many scenarios and seeds cheaply | Limited by the sim-to-real gap |
| Accelerated life testing | Stress hardware beyond nominal | Maps to field life only under validated acceleration models |
| Chaos testing | Randomly kill components in a controlled setting | Reveals hidden coupling |
| Staged rollout | Release software to a few units first | Compare against a control group |
| Field data review | Feed real incidents back into test suites | Closes the loop |

Fault-injection experiments should have clear success criteria: the system either recovers within a deadline or reaches the safe state, and never enters an unsafe state.

### Deployment Case Patterns

Several long-term deployments in the literature illustrate typical LDA themes. Specific numbers and outcomes vary by study and should be checked against the original publications.

- **Security and patrol robots in buildings:** repeated route traversal over months, with emphasis on autonomous charging, localization robustness to layout change, and low intervention rates.
- **Warehouse and logistics fleets:** high task counts, fleet-level charger and traffic management, strong supervisory layers.
- **Cleaning and lawn robots:** consumer-scale deployment with limited remote support, which stresses cheap sensing, simple recovery, and robust docking.
- **Field and outdoor robots (agriculture, inspection):** weather, terrain change, and GNSS variability dominate.
- **Space and underwater systems:** communication delay or loss forces onboard fault management and conservative safe states.

### Design Checklist

1. Every behavior has bounded retries, timeouts expressed in a monotonic clock, and a defined terminal state.
2. A safe state exists, is reachable from every operating mode, and is tested.
3. State is persisted atomically and the system can resume after a power loss at any point.
4. Health is monitored across sensors, actuators, compute, software, and power, with trend detection and not only thresholds.
5. Energy admission control guarantees a return-to-charger margin.
6. Data growth (logs, maps, caches) is capped.
7. Maps and models have an update-and-validation policy.
8. Interventions are logged with cause codes and reviewed.
9. Metrics are time-based and reported with confidence intervals.
10. Software updates are staged, reversible, and compatible with persisted state.

### Common Pitfalls

- **Optimizing the average case:** the long tail of rare events dominates at scale.
- **Unbounded retry loops:** these hide the fault and can drain energy or damage hardware.
- **Treating restarts as free:** a restart can lose state, repeat actions, or create a crash loop.
- **Ignoring the charger:** docking failure is a common root cause of fleet downtime.
- **Static maps:** localization quality decays as the environment changes.
- **Alert flooding:** operators learn to ignore the system.
- **Assuming independence:** correlated failures (a shared power rail, a network outage, a bad software update) can take down many components at once.
- **Evaluating on short runs:** metrics from a few hours say little about month-scale reliability.

### Conclusion

Long duration autonomy is achieved by designing for the failures that long operation guarantees will occur. The architecture adds a supervisory layer with health monitoring and a recovery hierarchy, persists state so that restarts are safe, manages energy and other resources with explicit admission rules, adapts to a changing environment, and keeps humans in a supervisory loop with well-defined escalation. Success is measured with time-based reliability metrics and supported by soak tests, fault injection, and field data, with statistical claims always accompanied by their uncertainty.

**Related Topics**

- Behavior tree recovery patterns and error-handling nodes
- Health monitoring and diagnostics frameworks (for example, ROS 2 diagnostics)
- Lifecycle management and supervised restart in ROS 2
- Lifelong SLAM and multi-session mapping
- Energy-aware task scheduling and autonomous charging
- Fault detection, isolation, and recovery (FDIR)
- Reliability engineering: MTBF, MTTR, availability modeling, and Weibull analysis
- Fleet management and remote operations
- Over-the-air updates and staged rollout strategies
- Safety cases and runtime assurance for autonomous systems