## Fault Tolerance and Redundancy Design


### Overview

Fault tolerance is the ability of a system to continue delivering its required function, possibly at reduced performance, in the presence of one or more faults. Redundancy is the principal mechanism for achieving it: additional resources (hardware, software, information, or time) beyond the minimum needed for fault-free operation, arranged so that a fault in one element does not cause system failure.

In Applied AI and Computer Vision for robotics and automation, fault tolerance must address a broader fault space than in classical control systems:

- **Hardware faults**: sensor failure, actuator jamming, power loss, compute module crash, memory corruption (e.g., radiation- or wear-induced bit flips), connector and cable failures.
- **Software faults**: design defects (systematic faults), resource exhaustion, race conditions, deadline overruns, and middleware failures.
- **Perception faults**: sensor degradation (lens contamination, glare, low light), miscalibration, and learned-model errors under distribution shift, which are functional insufficiencies rather than component breakdowns.
- **Communication faults**: message loss, delay, corruption, and network partition.
- **Environmental and human-induced faults**: temperature extremes, vibration, electromagnetic interference, and operator error.

**Core terminology** (following the classical fault, error, failure chain):

- **Fault**: the underlying cause (a defect or disturbance), which may be dormant or active.
- **Error**: the part of the system state that deviates from correct state due to an activated fault.
- **Failure**: the observable deviation of delivered service from the specification.
- **Fault avoidance / prevention**: reducing the occurrence of faults through design quality and component selection.
- **Fault removal**: eliminating faults through verification and testing.
- **Fault tolerance**: preventing errors from becoming failures during operation.
- **Fault forecasting**: estimating fault occurrence and consequences (reliability and risk analysis).

Fault classification matters for design because different fault classes need different countermeasures:

| Dimension | Categories | Design implication |
| --- | --- | --- |
| Persistence | Permanent, transient, intermittent | Transient faults suit retry and re-computation; permanent faults need replacement or reconfiguration |
| Origin | Random hardware, systematic (design) | Random faults are mitigated by hardware redundancy; systematic faults are shared across identical copies and need diversity |
| Scope | Single fault, multiple faults, common-cause | Common-cause faults defeat naive replication |
| Behavior | Fail-silent, fail-stop, Byzantine (arbitrary) | Byzantine faults need more replicas and voting (see below) |

### Fault Tolerance Lifecycle

Fault-tolerant operation is typically described as four cooperating phases.

```mermaid
flowchart LR
    A[Error detection] --> B[Damage confinement and assessment]
    B --> C[Error recovery or masking]
    C --> D[Fault treatment: isolation, reconfiguration, repair]
    D --> E[Continued service or safe state]
    E -. monitoring .-> A
```

1. **Error detection**: sensing that the state or output is wrong (via comparison, plausibility checks, watchdogs, or coding).
2. **Damage confinement**: limiting the propagation of erroneous data or commands (fault containment regions).
3. **Error recovery**: forward recovery (correcting the state), backward recovery (rolling back to a saved state), or **masking** (correct output despite the fault, as in voting).
4. **Fault treatment**: diagnosing and isolating the faulty element, then reconfiguring or scheduling repair.

### Redundancy Types

Redundancy takes several forms, often combined:

- **Hardware (spatial) redundancy**: replicated sensors, processors, actuators, power supplies, and networks.
- **Software redundancy**: multiple software versions, checkers, and recovery routines.
- **Information redundancy**: error-detecting and error-correcting codes (parity, CRC, ECC memory, checksums), and sensor cross-validation using analytical relationships.
- **Time redundancy**: repeated computation or transmission to tolerate transient faults (retry, re-execution, temporal voting).
- **Analytical redundancy**: using a mathematical model or physical relationship to generate a redundant estimate of a variable (for example, estimating velocity from position, or joint torque from motor current), enabling fault detection without a duplicate sensor.
- **Functional (heterogeneous) redundancy**: different means of achieving the same function (for example, camera-based and lidar-based obstacle detection, or a hardware safety relay backing a software stop).

### Redundancy Architectures

#### Static (Masking) Redundancy: N-Modular Redundancy

**Triple Modular Redundancy (TMR)** runs three identical modules on the same input and applies a **majority voter** to the outputs, masking any single module fault without interruption. **N-Modular Redundancy (NMR)** generalizes this to $N = 2f + 1$ modules to mask $f$ faults under a fail-silent/fail-value fault assumption.

Reliability of a TMR system with perfect voter and independent module reliability $R_m$:

$$R_{TMR} = 3R_m^2 - 2R_m^3$$

This exceeds $R_m$ only when $R_m > 0.5$. With a non-perfect voter of reliability $R_v$, $R_{TMR}' = R_v\,(3R_m^2 - 2R_m^3)$, so the voter becomes a single point of failure unless it is itself made redundant or very simple and highly reliable. For long missions, $R_m(t) = e^{-\lambda t}$ makes TMR worse than a single module beyond a break-even time (approximately $t \approx 0.69/\lambda$ for the perfect-voter case). [Inference] This is why TMR is often combined with repair or reconfiguration for long-duration missions.

**Example**: comparing simplex, duplex, and TMR reliability.

```python
import numpy as np

def r_simplex(lmbda, t):  return np.exp(-lmbda * t)
def r_tmr(lmbda, t):
    rm = np.exp(-lmbda * t)
    return 3 * rm**2 - 2 * rm**3
def r_parallel2(lmbda, t):            # 1-out-of-2 (either works)
    rm = np.exp(-lmbda * t)
    return 1 - (1 - rm)**2

lmbda = 1e-4   # failures per hour
for t in (1000, 5000, 10000, 20000):
    print(f"t={t:6d} h  simplex={r_simplex(lmbda,t):.4f}  "
          f"1oo2={r_parallel2(lmbda,t):.4f}  TMR={r_tmr(lmbda,t):.4f}")
```

**Output** (approximate):



```
t=  1000 h  simplex=0.9048  1oo2=0.9909  TMR=0.9738
t=  5000 h  simplex=0.6065  1oo2=0.8452  TMR=0.6799
t= 10000 h  simplex=0.3679  1oo2=0.6004  TMR=0.3138
t= 20000 h  simplex=0.1353  1oo2=0.2524  TMR=0.0475
```

The last two rows show TMR falling below simplex late in the mission, illustrating the break-even effect. Values assume independent, constant-rate failures and a perfect voter.

#### Dynamic Redundancy: Standby and Reconfiguration

- **Hot standby**: the spare runs in parallel and tracks state; switchover is fast (short recovery time) but consumes power and wears.
- **Warm standby**: the spare is partially powered and synchronized periodically; intermediate recovery time.
- **Cold standby**: the spare is unpowered until needed; lowest resource use but longest recovery and state must be reconstructed.

Dynamic redundancy depends on **fault detection and switchover coverage** $C$, the probability that a fault is detected and handled correctly. System reliability of a standby pair with imperfect coverage is degraded by uncovered faults, so coverage estimation (via fault injection) is a key design and verification task.

#### Hybrid Redundancy

Hybrid schemes combine masking with reconfiguration: for example, TMR with spares, where a disagreeing module is identified and replaced from a spare pool so masking capability is restored after the first fault.

#### Voting and Comparison Schemes

Common arrangements, using an "$M$-out-of-$N$" (MooN) notation:

| Architecture | Meaning | Safety behavior | Availability behavior |
| --- | --- | --- | --- |
| 1oo1 | Single channel | Any dangerous fault is a failure | Any fault stops function |
| 1oo2 | Either channel can trigger safe action | High safety (dangerous faults need both channels failed) | Lower availability (spurious trips from either channel) |
| 2oo2 | Both must agree | Lower safety against dangerous failure, high resistance to spurious trips | Higher spurious-trip immunity but function lost if one fails |
| 2oo3 | Majority of three | Both safe and available (masks single faults) | High availability, higher cost |
| 1oo2D | 1oo2 with diagnostics | Diagnostics identify the failed channel, allowing continued operation on the healthy one | Balanced |

Notation used in functional safety standards (e.g., IEC 61508) additionally addresses diagnostic coverage, common-cause factors, and proof-test intervals.

**Voting on continuous values**: for analog or numeric signals (e.g., redundant position sensors), exact-match voting is inappropriate. Use **median selection**, **mid-value select**, or **inexact voting with tolerance windows**, and prefer median over mean because a faulty extreme value can drag the mean.

```python
import numpy as np

def median_vote(readings, tol):
    """
    Triple-redundant sensor selection with fault flagging.
    Returns (selected_value, list_of_suspect_indices).
    """
    r = np.asarray(readings, dtype=float)
    selected = float(np.median(r))
    suspects = [i for i, v in enumerate(r) if abs(v - selected) > tol]
    return selected, suspects

# Sensor 2 is drifting/faulty
val, bad = median_vote([10.02, 10.05, 14.70], tol=0.5)
print(f"Selected: {val:.2f}, suspects: {bad}")
```

**Output**:



```
Selected: 10.05, suspects: [2]
```

The median masks the faulty third sensor, and the tolerance test flags it for diagnosis and isolation.

#### Lockstep and Dual-Core Comparison

Many safety microcontrollers implement **lockstep**: two cores execute the same instructions with a small time offset, and a hardware comparator checks outputs every cycle. A mismatch triggers a fault reaction. This detects (but does not by itself mask) random hardware faults in the cores with high diagnostic coverage and low latency. Lockstep does not detect common systematic faults, such as a defect in the shared instruction set implementation or software bug executed identically on both cores.

### Common-Cause and Common-Mode Failures

Redundancy assumptions usually rely on **independence**. Common-cause failures (CCF) defeat this: a single root cause simultaneously affects multiple redundant elements (shared power, shared clock, shared design flaw, environment such as heat or dust, shared software bug, shared training data).

Standards commonly model CCF with the **beta-factor**: a fraction $\beta$ of a channel's dangerous failure rate is assumed to affect all channels simultaneously, so the redundant pair's failure rate has a floor:

$$\lambda_{CCF} = \beta \lambda$$

For a 1oo2 system, a simplified approximation of the dangerous failure rate is dominated by $\beta\lambda$ when $\beta$ is not extremely small, which is why increasing channel count yields diminishing returns unless CCF is addressed.

**Countermeasures**:

- **Diversity**: different hardware architectures, vendors, sensing modalities, algorithms, or development teams.
- **Physical separation and segregation**: separate wiring routes, separate power domains, separate enclosures and thermal paths.
- **Independence of power and clock**: independent supplies and time sources, or monitored shared ones.
- **Environmental design margins**: derating, sealing, and shielding.
- **Staggered operation and maintenance**: avoiding simultaneous replacement or calibration errors across channels.
- **Common-cause analysis**: checklists and scoring (e.g., beta-factor scoring in IEC 61508), zonal safety analysis, and fault tree modeling with explicit CCF events.

### Fault Detection and Diagnosis

Redundancy is only effective if faults are **detected** (and, for dynamic schemes, located). Techniques include:

- **Comparison and cross-checks** among redundant channels.
- **Watchdogs and heartbeats**: an independent timer expecting periodic "alive" signals; expiry triggers a safe reaction. Windowed and challenge-response watchdogs also detect too-early or wrong-sequence service.
- **Plausibility and range checks**: signal limits, rate-of-change limits, and consistency with physical laws.
- **Model-based (analytical redundancy) residual generation**: compare measured outputs to model predictions; a residual $r(t) = y(t) - \hat{y}(t)$ exceeding a threshold indicates a fault. Observer-based methods (Kalman-filter innovation monitoring) and parity-space methods are common.
- **Built-In Self-Test (BIST)** for memory, logic, and sensors at start-up and periodically at runtime.
- **Coding and integrity checks**: CRC, ECC, end-to-end protection for messages (sequence counters, timestamps, alive counters, and data IDs).
- **Diagnostic coverage (DC)**: the fraction of dangerous failures detected, estimated by fault injection and analysis; feeds safety metrics like PFH or SFF.

**Example**: Kalman-filter innovation (residual) monitoring to detect a sensor fault using a chi-square test on the normalized innovation.

```python
import numpy as np
from scipy.stats import chi2

def innovation_fault_test(y, y_pred, S, alpha=0.001):
    """
    y      : measurement vector
    y_pred : predicted measurement from the filter
    S      : innovation covariance
    Returns (fault_flag, nis) where NIS follows chi-square(dof=len(y)) if healthy.
    """
    nu = y - y_pred
    nis = float(nu.T @ np.linalg.inv(S) @ nu)
    threshold = chi2.ppf(1 - alpha, df=len(y))
    return nis > threshold, nis

S = np.diag([0.04, 0.04])
healthy = innovation_fault_test(np.array([1.02, 0.49]), np.array([1.0, 0.5]), S)
faulty  = innovation_fault_test(np.array([1.90, 0.49]), np.array([1.0, 0.5]), S)
print("healthy:", healthy)
print("faulty :", faulty)
```

The threshold trades **false alarms** (spurious safe-state entry, hurting availability) against **missed detection** (hurting safety). Both rates should be characterized, as detection sensitivity also depends on the fault magnitude and how quickly it grows.

### Fault Containment and Recovery Strategies

**Fault containment regions (FCRs)**: boundaries (physical, electrical, logical, temporal) that limit fault propagation. Design practices include electrical isolation, memory protection units, hypervisor partitioning, separate processes and address spaces, interface guards, and rate-limiting of inter-component messages ("babbling idiot" protection via bus guardians or time-triggered schedules).

**Recovery strategies**:

- **Forward recovery**: correct the state and continue (e.g., ECC correction, use of alternative sensor).
- **Backward recovery**: restore a **checkpoint** and re-execute (suited for transient software or hardware faults, provided operations are idempotent or side effects are controlled).
- **Rollback with recovery blocks**: execute a primary routine, run an **acceptance test**, and on failure restore state and run an alternate routine.
- **Retry**: repeat the operation or retransmission (time redundancy).
- **Restart and re-initialization**: process or subsystem restart under a supervisor, common in robotics middleware (e.g., managed or lifecycle nodes in ROS 2).
- **Reconfiguration**: reallocate functions to surviving resources (e.g., migrate a perception task to a spare compute node).
- **Degradation and safe-state entry** (below).

### Graceful Degradation and Safe States

When redundancy is exhausted or the fault cannot be tolerated, systems should degrade predictably rather than fail abruptly.

- **Fail-operational**: continues full or reduced function after a fault (needed when stopping itself is hazardous, e.g., a moving vehicle on a road).
- **Fail-safe** (fail-silent to a safe state): transitions to a state in which no hazard exists (e.g., removing motor power and applying brakes on a fixed manipulator).
- **Fail-degraded**: continues with reduced capability (lower speed, reduced workspace, smaller payload, limited functionality).
- **Minimal Risk Condition (MRC)** / **minimal risk maneuver**: a stable, low-risk state the system can reach and hold, such as a controlled stop in a safe location.

A **degradation ladder** defines the ordered set of modes and the triggers for each transition.

```mermaid
stateDiagram-v2
    [*] --> Nominal
    Nominal --> Degraded_Perception: Primary camera fault detected
    Nominal --> Degraded_Compute: Compute node A fault
    Degraded_Perception --> Reduced_Speed_Mode: Fallback lidar only, confidence limited
    Degraded_Compute --> Reduced_Speed_Mode: Failover to node B complete
    Reduced_Speed_Mode --> Controlled_Stop: Second independent fault or ODD exit
    Nominal --> Controlled_Stop: Critical fault, no fallback
    Controlled_Stop --> Safe_State_Torque_Off: Stop confirmed or stop failure
    Reduced_Speed_Mode --> Nominal: Fault cleared and verified
    Safe_State_Torque_Off --> [*]
```

Whether a safe state exists and how quickly it can be reached depend on the application. For a stationary industrial robot, "power off with brakes" is normally safe; for a mobile robot on an incline or a drone, cutting power may be hazardous, requiring fail-operational design with redundant power and actuation.

**Example**: a simple mode manager mapping detected faults to a degradation mode.

```python
from enum import IntEnum

class Mode(IntEnum):
    NOMINAL = 0
    REDUCED_SPEED = 1
    CONTROLLED_STOP = 2
    SAFE_STATE = 3

def select_mode(faults):
    """
    faults: set of strings for active, confirmed faults.
    Returns the most restrictive required mode (higher value = more restrictive).
    """
    required = Mode.NOMINAL
    rules = {
        "camera_primary_fail":   Mode.REDUCED_SPEED,   # lidar fallback remains
        "compute_a_fail":        Mode.REDUCED_SPEED,   # failover to B
        "lidar_fail":            Mode.REDUCED_SPEED,
        "camera_and_lidar_fail": Mode.CONTROLLED_STOP, # no perception left
        "estop_channel_diverge": Mode.SAFE_STATE,      # safety-critical disagreement
        "power_dual_fail":       Mode.SAFE_STATE,
    }
    for f in faults:
        required = max(required, rules.get(f, Mode.CONTROLLED_STOP))  # unknown -> conservative
    return required

print(select_mode({"camera_primary_fail"}).name)
print(select_mode({"camera_primary_fail", "camera_and_lidar_fail"}).name)
print(select_mode({"unrecognized_fault"}).name)
```

**Output**:



```
REDUCED_SPEED
CONTROLLED_STOP
CONTROLLED_STOP
```

Two design principles are visible: the most restrictive required mode wins, and unrecognized faults default to a conservative response. Mode changes should also include hysteresis and confirmation logic to avoid chattering, and re-entry to a less restrictive mode should require verified fault clearance.

### Redundancy in Robotic Subsystems

#### Sensing and Perception

- **Homogeneous redundancy** (duplicate identical cameras) mitigates random hardware failure but not shared environmental limitations (glare) or shared model weaknesses.
- **Heterogeneous (diverse) redundancy** combines modalities (camera, lidar, radar, ultrasonic, thermal, time-of-flight) with complementary failure modes, e.g., cameras degrade in darkness and glare while lidar degrades in fog and on reflective surfaces.
- **Sensor fusion as fault tolerance**: fusion filters can weight or reject inconsistent sources using innovation gating and confidence estimates, so a degraded sensor is down-weighted or excluded (**fault detection and exclusion**, related to RAIM in navigation).
- **Redundant estimation channels**: independent state estimators (e.g., a simple, verified odometry-based estimator alongside a complex visual-inertial SLAM pipeline) so the loss of one does not remove state knowledge.
- **Learned-model redundancy**: ensembles, diverse architectures and training sets, and independent classical detectors. [Inference] Ensembles of models trained on the same data can share failure modes (correlated errors), so diversity in data, architecture, and sensing modality generally provides more independence than replicated copies of one model.
- **Uncertainty-aware fallbacks**: out-of-distribution and low-confidence detection triggers a conservative response (speed reduction or stop). The confidence estimator itself needs validation.

#### Computation

- **Redundant compute nodes** with heartbeat monitoring, state replication, and deterministic failover.
- **Safety controller separated from AI compute**: a small, certified microcontroller or safety PLC that monitors the AI stack's outputs and can override or stop, keeping the trusted computing base small. This is the Simplex or safety-monitor pattern.
- **Time-triggered architectures** provide deterministic communication and fault-containment.
- **Software rejuvenation** and watchdog-supervised restarts for long-running processes.
- **Memory protection**: ECC RAM, parity on caches, periodic memory scrubbing, and stack and pointer integrity checks.

#### Actuation and Power

- **Redundant actuators and windings**: dual-winding motors, dual drives, or redundant joint actuation in fail-operational designs.
- **Safe torque off (STO) and safe brake control** via dual-channel hardware paths independent of the main controller.
- **Redundant power supplies** with diode-OR or ideal-diode combiners, independent battery packs, and supervised voltage rails with brownout detection.
- **Redundant position feedback**: dual encoders (motor-side and joint-side) with cross-checking to detect gear and coupling failures.

#### Communication

- **Redundant networks** (dual buses, ring topologies) with seamless redundancy protocols (for example, PRP and HSR in industrial Ethernet, or ring redundancy in EtherCAT-based systems).
- **End-to-end message protection**: CRC, sequence counters, timestamps, and timeout monitoring ("black channel" principle, where the transport is not trusted and integrity is checked at the endpoints).
- **Time-triggered or TSN scheduling** to bound latency and protect against bandwidth-hogging faults.

### Software Fault Tolerance

Replicating identical software does not protect against **systematic (design) faults**, since every copy contains the same defect. Software fault tolerance therefore relies on diversity and defensive structure.

- **N-Version Programming (NVP)**: independently developed versions of a specification run in parallel, with an output voter. [Inference] Empirical studies suggest independently developed versions can still fail on correlated inputs (shared specification errors and difficult inputs), so achieved independence is lower than idealized assumptions.
- **Recovery blocks**: primary and alternate routines with an acceptance test and state rollback.
- **N-Self-Checking Programming**: each version has an embedded checker.
- **Defensive programming**: assertions, input validation, bounded loops, and resource limits.
- **Safety-related coding standards**: MISRA C/C++ and CERT rules, restricted language subsets, and static analysis (aligned with ISO 26262, IEC 61508 recommendations).
- **Partitioning and isolation**: hypervisors, ARINC 653-style time and space partitioning, and containers with resource limits to prevent interference.
- **Timeout and deadline monitoring**: program-flow monitoring (logical and temporal) detects hung or mis-sequenced tasks.
- **Runtime monitors and safety cages** for AI components: independent, simple, verifiable checks on outputs, trajectories, and invariants.

**Example**: a recovery-block sketch with an acceptance test.

```python
import copy

def recovery_block(state, primary, alternates, acceptance):
    """
    Execute primary; if the acceptance test fails or an exception occurs,
    restore checkpointed state and try each alternate in turn.
    """
    checkpoint = copy.deepcopy(state)
    for routine in (primary, *alternates):
        try:
            result = routine(copy.deepcopy(checkpoint))
            if acceptance(result):
                return result, routine.__name__
        except Exception:
            pass                         # treat as a failed attempt; state restored next loop
    raise RuntimeError("All variants failed acceptance test; enter safe state")

def planner_fast(s):      return {"vel": s["vel"] * 1.5}    # aggressive primary
def planner_safe(s):      return {"vel": min(s["vel"], 0.5)}
def accept(r):            return 0.0 <= r["vel"] <= 1.0     # limit check

result, used = recovery_block({"vel": 1.0}, planner_fast, [planner_safe], accept)
print(result, "via", used)
```

**Output**:



```
{'vel': 0.5} via planner_safe
```

The acceptance test is itself critical: it should be simple, independent of the routine it checks, and verified thoroughly, otherwise it becomes a shared weakness.

### Byzantine Fault Tolerance

Some faults cause a component to behave arbitrarily, including sending **inconsistent** values to different receivers (a Byzantine fault). Tolerating $f$ Byzantine faulty nodes in a system requires $N \ge 3f + 1$ nodes (with unauthenticated oral messages) and multiple rounds of information exchange, or $N \ge 2f + 1$ with sufficiently strong authentication assumptions in some protocols. Practical relevance in robotics arises in safety-critical distributed computing, multi-robot consensus, and flight-control-style architectures. Clock synchronization and agreement protocols for such systems form a specialized area. [Unverified] Precise node-count and round requirements depend on the protocol, message authentication assumptions, and synchrony model, so consult the specific protocol's analysis.

### Quantitative Reliability and Availability Modeling

**Basic metrics**:

- Failure rate $\lambda$ (constant-rate case) and reliability $R(t) = e^{-\lambda t}$.
- $MTTF = 1/\lambda$ for non-repairable items; $MTBF = MTTF + MTTR$ for repairable items.
- Steady-state **availability** for a repairable component with failure rate $\lambda$ and repair rate $\mu$:

$$A = \frac{\mu}{\lambda + \mu} = \frac{MTBF}{MTBF + MTTR}$$

- **Diagnostic coverage** $DC = \dfrac{\lambda_{DD}}{\lambda_{D}}$ (fraction of dangerous failures detected).
- **Safe Failure Fraction** $SFF = \dfrac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_D}$, used in IEC 61508 architectural constraints.
- **Probability of dangerous Failure per Hour (PFH)** or **PFD** (on demand) for safety functions.

**Modeling techniques**:

- **Reliability block diagrams (RBD)**: series (all must work: $R = \prod R_i$) and parallel (any can work: $R = 1 - \prod (1 - R_i)$) compositions.
- **Fault tree analysis** with explicit CCF events.
- **Markov models** for systems with repair, imperfect coverage, and dynamic reconfiguration.
- **Monte Carlo simulation** for complex dependencies and non-exponential distributions.
- **FMEA/FMEDA**: FMEDA (Failure Modes, Effects, and Diagnostic Analysis) quantifies failure-mode rates and diagnostic coverage per component, feeding SFF and PFH calculations.

**Example**: availability of a repairable duplex (1oo2 with repair) system using a Markov steady-state computation.

```python
import numpy as np

def duplex_availability(lmbda, mu):
    """
    States: 0 = both up, 1 = one up, 2 = both down (system down).
    Independent components, single repair crew, perfect coverage.
    Rates: 0->1: 2*lmbda ; 1->2: lmbda ; 1->0: mu ; 2->1: mu
    """
    Q = np.array([
        [-2*lmbda,   2*lmbda,   0.0],
        [ mu,       -(lmbda+mu), lmbda],
        [ 0.0,       mu,        -mu],
    ])
    # Solve pi Q = 0 with sum(pi) = 1
    A = np.vstack([Q.T, np.ones(3)])
    b = np.array([0.0, 0.0, 0.0, 1.0])
    pi, *_ = np.linalg.lstsq(A, b, rcond=None)
    return pi[0] + pi[1], pi

lmbda, mu = 1e-3, 1e-1          # per hour: MTBF 1000 h, MTTR 10 h
A_duplex, pi = duplex_availability(lmbda, mu)
A_single = mu / (lmbda + mu)
print(f"Single availability:  {A_single:.6f}")
print(f"Duplex availability:  {A_duplex:.6f}")
```

**Output** (approximate):



```
Single availability:  0.990099
Duplex availability:  0.999902
```

The assumed rates, single repair resource, perfect coverage, and independence strongly influence the result. Real systems have imperfect coverage and common-cause effects that lower achieved availability.

### Standards and Integrity Frameworks

Fault-tolerance targets are usually driven by integrity levels in applicable standards:

- **IEC 61508** (generic functional safety): SIL 1 to 4, architectural constraints via **hardware fault tolerance (HFT)** and SFF, PFH/PFD targets.
- **ISO 13849-1** (machinery): Performance Levels a to e with designated architectures (Categories B, 1, 2, 3, 4). Category 3 and 4 require single-fault tolerance, with Category 4 also requiring high diagnostic coverage and fault accumulation resistance.
- **IEC 62061** (machinery, SIL-based approach) and **ISO 10218 / ISO/TS 15066** (robots and collaborative operation).
- **ISO 26262** (automotive): ASIL A to D, hardware architectural metrics (SPFM, LFM), and freedom from interference among software elements of different ASIL.
- **ISO 21448 (SOTIF)** and **UL 4600**: address functional insufficiencies and safety-case construction for autonomous systems.
- **ARP4754A / ARP4761 / DO-178C / DO-254** in aerospace, including mature practices for fail-operational and dissimilar redundancy.

[Unverified] Numeric thresholds, category definitions, and required evidence differ by standard edition and jurisdiction, so verify current versions for a specific project.

**Hardware Fault Tolerance (HFT)** of $N$ means $N + 1$ faults can cause loss of the safety function: HFT 0 (1oo1) tolerates no faults, HFT 1 (1oo2 or 2oo3) tolerates one fault.

### Design Process for a Fault-Tolerant Architecture

```mermaid
flowchart TD
    A[Hazard analysis: identify hazards and safety goals] --> B[Derive safety requirements: integrity level, fault tolerance time, safe states]
    B --> C[Define fault model: fault classes and assumptions]
    C --> D[Architecture selection: redundancy type, diversity, voting, monitors]
    D --> E[Fault containment and independence analysis: CCF, zonal analysis]
    E --> F[Diagnostics design: detection, coverage, fault reaction]
    F --> G[Quantitative analysis: FMEDA, FTA, Markov, PFH and availability]
    G --> H{Targets met?}
    H -- No --> D
    H -- Yes --> I[Verification: fault injection, HIL, formal checks, testing]
    I --> J[Safety case and operational monitoring]
```

**Key design parameters**:

- **Fault Tolerant Time Interval (FTTI)**: the time between fault occurrence and a hazardous event if no reaction occurs. The sum of detection time and reaction time must be shorter than FTTI:

$$t_{detect} + t_{react} \le FTTI$$

- **Safe state definition** and whether it is reachable and maintainable after each credible fault.
- **Fault model and assumptions**: explicitly document what faults are covered (e.g., single random hardware fault) and what is excluded, since redundancy guarantees are conditional on these assumptions.
- **Latent fault management**: faults in redundant or safety mechanisms that do not immediately cause failure but silently remove protection. Periodic **proof tests** and diagnostic self-tests limit the exposure time of latent faults, since a second fault after an undetected first fault defeats single-fault tolerance.
- **Fault accumulation**: if the repair or diagnostic interval is long, the probability of dual faults rises. Time-to-repair and inspection intervals are therefore part of the design.

### Verification and Validation of Fault Tolerance

Fault-tolerant design must be verified against the fault model:

- **Fault injection** at hardware level (pin-level, power, radiation-like bit-flip emulation), software level (SWIFI: software-implemented fault injection), and simulation level. Coverage and reaction-time results feed diagnostic coverage claims.
- **Hardware-in-the-loop testing** with fault insertion units to apply electrical and communication faults repeatably.
- **Formal methods**: model checking of voting, failover, and mode-manager logic for deadlock, incorrect transitions, and race conditions; probabilistic model checking for reliability targets.
- **FMEA/FMEDA and FTA reviews** with independent assessment, checking that each identified failure mode has a detection and reaction mechanism.
- **Long-duration and accelerated testing** for reliability estimation, including **burn-in** and environmental stress screening.
- **Failover time measurement** and worst-case reaction time analysis.
- **Chaos-style testing** on software infrastructure (process kills, network partitions, resource starvation) to validate recovery behavior of the software stack.
- **Operational data**: field monitoring, prognostics, and incident analysis update failure-rate assumptions.

### Prognostics and Predictive Maintenance

Beyond tolerating faults when they occur, reliability engineering seeks to anticipate them. **Prognostics and Health Management (PHM)** estimates remaining useful life (RUL) from degradation indicators (motor current signature, vibration spectra, temperature trends, encoder error growth, gear backlash, battery capacity fade). Predictive maintenance schedules replacement of degrading elements before failure, reducing latent-fault exposure and unplanned downtime. [Inference] RUL estimates carry substantial uncertainty, so decisions should use confidence intervals and conservative margins rather than point predictions.

### Design Trade-offs and Pitfalls

**Trade-offs**:

- Cost, weight, power, and volume increase with redundancy.
- Added complexity (voters, monitors, switching logic) introduces new potential failure sources and can reduce net reliability if poorly designed. Redundancy management logic should be simple and rigorously verified.
- Safety versus availability: 2oo2-style agreement reduces spurious trips but increases dangerous-failure exposure, whereas 1oo2 does the opposite. The right choice depends on which failure consequence dominates.
- Diagnostic sensitivity versus false alarms.
- Fail-operational capability requires more redundancy than fail-safe.

**Common pitfalls**:

- Assuming independence between redundant channels that share power, clock, software, calibration data, or training data.
- Neglecting the reliability of the voter, comparator, and switchover mechanism (single point of failure).
- Undetected latent faults, so redundancy is already consumed when the second fault arrives.
- Diagnostic coverage claims without fault-injection evidence.
- Replicating software and expecting protection against design defects.
- Untested or slow failover (recovery time exceeds FTTI).
- Fault reactions that are themselves unsafe (e.g., abrupt stop of a mobile manipulator carrying a load).
- Treating AI confidence scores as calibrated fault indicators without validation.
- Not designing for maintainability, so redundancy erodes silently over the product life.
- Ignoring human factors: operators overriding safety functions or bypassing degraded-mode restrictions.

**Key Points**

- Fault tolerance is built on redundancy (spatial, temporal, informational, analytical, functional), fault detection, containment, recovery, and safe degradation, and all four elements are required together.
- Masking schemes (TMR, NMR) give uninterrupted service against single faults but depend on voter integrity and independence; dynamic schemes (standby) depend on detection and switchover coverage.
- Common-cause and systematic faults defeat naive replication, so diversity, segregation, and independence analysis are essential.
- Diagnostic coverage, latent-fault management, and fault-tolerant-time-interval budgeting determine whether redundancy provides real protection.
- Perception and AI components need heterogeneous sensing, independent monitors, and uncertainty-aware fallbacks, with a small verified safety layer as the trusted core.
- Claims must be verified through fault injection, HIL, formal analysis, and quantitative modeling against an explicit fault model.

**Conclusion**

Fault tolerance and redundancy design is a disciplined trade among safety, availability, cost, and complexity. Effective architectures start from hazard-driven requirements and an explicit fault model, apply the right redundancy form to each fault class, defend against common-cause and systematic failures through diversity and segregation, and back every protective claim with detection, containment, and tested reaction behavior. For robotic AI systems, this extends beyond hardware replication to diverse sensing, monitored learned components, and graceful degradation to demonstrably safe states. Achievable reliability and the validity of any claim depend on the stated assumptions, component data, configuration, and operating conditions, and may vary in practice.

**Next Steps**

- Failure Modes, Effects, and Diagnostic Analysis (FMEDA) and diagnostic coverage estimation
- Common-cause failure modeling and beta-factor assessment
- Safety monitor and Simplex architectures for learned controllers
- Sensor fusion fault detection and exclusion (innovation gating, RAIM-style methods)
- Time-triggered and TSN-based fault-tolerant communication
- Markov and Monte Carlo reliability and availability modeling
- Byzantine fault tolerance and consensus in multi-robot systems
- Prognostics and health management for robotic actuators and sensors
- Fail-operational architectures for mobile and aerial robots