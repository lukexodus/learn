## Fail-Safe and Fail-Operational Response Mechanisms


### Overview

A runtime monitor is only as valuable as the response it triggers. **Fail-safe** and **fail-operational** are the two principal design philosophies for what a system does after a fault, violation, or loss of assurance has been detected:

- A **fail-safe** system responds to a detected failure by transitioning to a **safe state**, typically one of reduced or no functionality (stopped, de-energized, inhibited), in which the hazard cannot materialize. Availability is sacrificed to preserve safety.
- A **fail-operational** system responds to a detected failure by **continuing to provide the safety-critical function**, possibly at reduced performance, for a bounded time or indefinitely, because stopping is itself unsafe or unacceptable. Redundancy and reconfiguration provide continuity.

Two refreshers on foundational concepts used throughout this item:

- **Safe state:** a system state (or set of states) in which the identified hazards are controlled and no unreasonable risk of loss exists. What counts as safe is context-dependent: a de-energized industrial robot is in a safe state; a de-energized aircraft in flight is not.
- **Runtime monitor verdict:** the output of a monitor for the current observation, commonly conclusively satisfied ($\top$), conclusively violated ($\bot$), or inconclusive ($?$), possibly with quantitative margins. Response mechanisms consume these verdicts.

The choice between the two philosophies is fundamentally determined by a single question: **is there a safe state that is reachable and stable, and can the system get there in time?** If yes, fail-safe is usually simpler, cheaper, and easier to verify. If no (an aircraft in flight, a vehicle at highway speed, a surgical robot mid-incision, a chemical process that cannot simply be switched off), the system must remain operational long enough to reach a safe state or to complete the critical function, which demands fail-operational architectures.

**Key Points**

- **Fail-safe = degrade to a safe state; fail-operational = keep the function alive.** Between them lies a spectrum: **fail-degraded**, **fail-silent**, **fail-soft**, **fail-passive**, and **fail-active** are commonly used intermediate or variant terms.
- Response design starts from hazard analysis: the **time to hazard** ($T_{\text{hazard}}$), the **availability of a safe state**, and the **severity** of both the hazard and the response itself.
- Every response mechanism must itself be **verified**, including transitions, because switching is a frequent source of new hazards.
- Fail-operational capability requires **redundancy** (structural, functional, or analytical), **fault detection with sufficient coverage and speed**, and **reconfiguration logic** that is at least as trustworthy as the functions it protects.
- Runtime monitoring and response mechanisms are inseparable in the safety argument: a monitor without a valid response provides diagnostic value only.

---

### Terminology and the Response Spectrum

| Term | Meaning | Typical example |
| --- | --- | --- |
| **Fail-safe** | On failure, enter a safe state (often stopped/de-energized) | Railway signal defaulting to "stop"; robot torque-off and brakes engaged |
| **Fail-silent (fail-stop)** | Component produces no output (or stops) rather than erroneous output | Self-checking processor pair that shuts down on mismatch |
| **Fail-passive** | Function is lost, but no hazardous output or transient occurs | Autopilot disconnects cleanly without control surface disturbance |
| **Fail-active** | Function is lost but the system actively holds a benign state | Actively braking to a stop |
| **Fail-degraded / fail-soft** | Continue with reduced capability or performance | Reduced speed and larger margins with a subset of sensors |
| **Fail-operational** | Continue to provide the full (or minimum essential) safety function after a fault | Dual-redundant steering; triplex flight control |
| **Fail-operational, fail-safe** (FO/FS) | Tolerate the first fault operationally; second fault leads to safe state | Aircraft systems and some automated-driving E/E architectures |
| **Graceful degradation** | Progressive stepwise reduction of capability as faults accumulate | Multi-level degraded modes in an autonomy stack |
| **Minimal-risk maneuver / condition** | A defined maneuver (or state) that brings the system to lowest achievable risk when full operation is impossible | Pulling over and stopping on a road shoulder |
| **Limp-home mode** | Reduced operation sufficient to reach a repair location | Reduced-power vehicle mode |
| **Safe torque off (STO) / safe stop categories** | Standardized drive-level safe stopping functions | Industrial robot and drive safety functions (e.g., stop categories in machinery safety standards) |

```mermaid
flowchart LR
    A[Full operation] --> B[Fail-soft / graceful degradation]
    B --> C[Fail-operational at reduced capability]
    C --> D[Fail-passive / fail-silent]
    D --> E[Fail-safe stopped state]
    A -.->|direct on critical fault| E
    B -.->|fault escalation| D
    style A fill:#ffffff,stroke:#000000
    style E fill:#ffffff,stroke:#000000
```

---

### Deciding Between Fail-Safe and Fail-Operational

#### The Governing Analysis

```mermaid
flowchart TD
    A[Detected fault or assumption violation] --> B{Is a safe state defined and stable?}
    B -- no --> FO[Fail-operational architecture required]
    B -- yes --> C{Can the system reach it within T_hazard?}
    C -- no --> D{Can the function be maintained until it can?}
    D -- yes --> FO2[Fail-operational for bounded time, then fail-safe]
    D -- no --> E[Redesign: shorten transition, add redundancy, or restrict operation]
    C -- yes --> F{Is the transition itself hazardous?}
    F -- yes --> G[Fail-degraded or controlled transition; verify transition safety]
    F -- no --> FS[Fail-safe]
```

Key inputs to the decision:

| Factor | Effect on the choice |
| --- | --- |
| **Existence of a safe state** | If none exists while operating (flight, motion at speed, life-support), fail-operational is required |
| **Time to reach the safe state** vs. $T_{\text{hazard}}$ | If the transition is slower than the hazard onset, must be operational meanwhile |
| **Consequences of stopping** | Stopping on a live railway line, a highway lane, or mid-procedure may be worse than continuing |
| **Availability requirement** | Frequent nuisance stops may make a fail-safe-only design unacceptable commercially even if safe |
| **Fault-detection coverage and latency** | Weak detection undermines both approaches; fail-operational needs faster and better-isolated detection |
| **Cost, mass, power, and complexity** | Redundancy and reconfiguration logic increase all of these and add their own failure modes |
| **Regulatory expectations** | Safety standards and domain regulations may prescribe the expected behavior on failure |
| **Human availability as fallback** | A human fallback with adequate reaction time can substitute for some redundancy (relevant only where the operational concept supports it) |

#### Time-Budget Inequality

The end-to-end response must complete inside the hazard time:

$$T_{\text{fault}\to\text{detect}} + T_{\text{diagnose}} + T_{\text{decide}} + T_{\text{switch}} + T_{\text{reach\,safe\,state}} \;\le\; T_{\text{hazard}}$$

For fail-operational designs the relevant condition is that the function remains within its **required performance envelope** continuously through the transition, so the term $T_{\text{switch}}$ must be bounded by the function's tolerance to interruption (its **fault-tolerant time interval, FTTI**-style bound), and the redundant path must be ready (already computing, warm or hot) rather than starting cold.

**Example**

A vehicle at 100 km/h ($\approx 27.8\ \text{m/s}$) with a fault in the primary steering controller. If a lane departure would occur within 1.5 s, the response cannot be "stop and wait for repair"; the steering function itself must survive the fault (fail-operational steering) at least long enough to execute a minimal-risk maneuver. In contrast, a stationary warehouse robot with a faulty joint sensor can transition to torque-off and brakes within tens of milliseconds, making fail-safe appropriate.

---

### Fail-Safe Mechanisms

#### Core Principle

The safe state must be reachable by a mechanism that is simple, independent of the failed function, and preferably **energize-to-run / de-energize-to-trip** (loss of power, signal, or logic results in the safe outcome). Design guidance:

- **Fail-safe by construction:** physical or electrical properties ensure the safe outcome on loss of energy or signal (spring-applied brakes, normally-closed valves, dead-man switches, gravity-dropped rods).
- **Positive (closed-loop) signaling:** a healthy signal must be actively maintained; absence of the signal implies fault (heartbeats, signal-present logic, current loops with live-zero).
- **Monotonic safe transitions:** transitions move toward the safe state and cannot be undone by a single subsequent fault.
- **Latching:** once tripped, the system remains in the safe state until a deliberate, verified reset.

#### Mechanism Catalog

| Mechanism | Function | Notes |
| --- | --- | --- |
| **Safe torque off (STO) / power removal** | Remove energy from actuators | Independent hardware path; does not stop motion by itself (coasting) |
| **Controlled stop then power removal** | Decelerate under control before de-energizing | Avoids uncontrolled motion; requires the controller to remain functional during stopping |
| **Brake engagement** | Mechanically hold or decelerate | Spring-applied brakes are fail-safe; hydraulic or electric brakes require checking |
| **Watchdog timers** | Force reset or safe outputs if periodic "alive" signal ceases | Watchdog must be independent of the monitored software's clock and fault modes |
| **Output inhibit / safe outputs** | Drive outputs to defined safe values | Safe value depends on the process (may be "off" or "hold last") |
| **Hardwired safety interlocks** | Directly break the actuation chain | Independent of software |
| **Emergency stop (E-stop) circuits** | Operator- or system-triggered protective stop | Should meet applicable stop-category and diagnostic requirements |
| **Safety-rated monitored speed / position limits** | Independent supervision of speed, position, and force | Runs on a separate safety-rated channel |
| **Safe-state signaling** | Announce safe state to other systems | Prevents dependent systems from acting on stale commands |
| **Minimal-risk maneuver (MRM)** | Controlled transition to a lowest-risk condition | Used when stopping in place is not itself safe |

#### Stop Categories and Choreography

Stopping is a controlled process, not an instant. Commonly distinguished patterns (generic descriptions; exact definitions are given by the applicable machinery and robot safety standards):

1. **Uncontrolled stop:** remove power immediately; the machine coasts or is stopped by fail-safe brakes.
2. **Controlled stop then remove power:** decelerate under control, then remove power once standstill is achieved.
3. **Controlled stop with power maintained:** hold position under power (used where uncontrolled sag or drift would be hazardous, such as a vertical axis).

The choice depends on hazards of the stopping process itself (payload swing, gravity loads, collisions during coasting).

**Example**

```python
from enum import Enum, auto
import time

class StopKind(Enum):
    UNCONTROLLED = auto()          # cut power immediately
    CONTROLLED_THEN_OFF = auto()   # ramp down, then cut power
    CONTROLLED_HOLD = auto()       # ramp down, keep holding torque

class SafeStopSequencer:
    """
    Sketch of a supervised stop sequence. In a real system the power-removal
    and brake paths are independent hardware (STO, spring-applied brake);
    this class only illustrates sequencing and timeout escalation.
    """
    def __init__(self, decel_time_s=0.5, standstill_speed=0.01, timeout_s=1.0):
        self.decel_time_s = decel_time_s
        self.standstill_speed = standstill_speed
        self.timeout_s = timeout_s

    def run(self, kind: StopKind, read_speed, ramp_command, cut_power, engage_brake, hold_torque):
        if kind is StopKind.UNCONTROLLED:
            cut_power(); engage_brake()
            return "STOPPED_UNCONTROLLED"

        t0 = time.monotonic()
        ramp_command(self.decel_time_s)                  # request controlled deceleration
        while time.monotonic() - t0 < self.timeout_s:
            if abs(read_speed()) <= self.standstill_speed:
                if kind is StopKind.CONTROLLED_THEN_OFF:
                    engage_brake(); cut_power()
                    return "STOPPED_POWER_OFF"
                hold_torque()
                return "STOPPED_HOLDING"
            time.sleep(0.005)

        # Escalation: controlled stop did not complete in time -> fall back to hardware path
        cut_power(); engage_brake()
        return "ESCALATED_TO_UNCONTROLLED"
```

**Output**

The sequencer returns `STOPPED_POWER_OFF` or `STOPPED_HOLDING` when the controlled stop succeeds, and `ESCALATED_TO_UNCONTROLLED` when the controlled deceleration does not reach standstill within the timeout, which is the essential design feature: *a controlled response must have a bounded time and an independent fallback path*.

#### Safe-State Characteristics

A well-defined safe state has the following properties, which should be documented and verified:

- **Attainable** from all reachable operating states within the time budget.
- **Stable:** the system remains there without continued function.
- **Non-hazardous in itself:** consider secondary hazards such as loss of steering assist, loss of hold on loads, thermal runaway on shutdown, rear-end collision from sudden stop, or stranded personnel.
- **Observable:** the system can confirm it has arrived (position/speed sensors, diagnostics).
- **Recoverable through a controlled restart** procedure with checks (not automatic resumption after a critical latch).

---

### Fail-Operational Mechanisms

#### Core Requirements

1. **Fault detection with adequate coverage and speed** (monitors, comparators, built-in self-test).
2. **Fault isolation:** identify *which* channel is faulty.
3. **Redundancy:** a healthy alternate path able to provide the function.
4. **Reconfiguration or masking:** switch or vote so the function continues.
5. **Fault containment:** a failure in one channel must not propagate to the others (independence).
6. **Bounded transient:** the switch must not produce a hazardous glitch.
7. **Fault accumulation management:** the system must define what happens on the second fault (for example, degrade to fail-safe).

#### Redundancy Patterns

```mermaid
flowchart TD
    R[Redundancy strategies] --> H[Hardware / structural]
    R --> F[Functional / diverse]
    R --> A[Analytical]
    R --> T[Temporal / information]
    H --> H1[Duplex: 1oo2, 2oo2, lockstep pairs]
    H --> H2[Triple modular redundancy 2oo3]
    H --> H3[Hot, warm, cold standby]
    F --> F1[N-version programming, diverse algorithms or hardware]
    F --> F2[Simple verified backup controller]
    A --> A1[Analytical redundancy: model-based estimators replacing a failed sensor]
    T --> T1[Retry, recomputation, error-correcting codes]
```

| Pattern | Description | Fault tolerance | Characteristics |
| --- | --- | --- | --- |
| **Duplex with comparison (2 channels, compare)** | Two channels compute; mismatch signals fault | Detects a single fault; cannot tell which channel failed without extra diagnostics | Often fail-safe or fail-silent; with self-diagnosis can become fail-operational |
| **Lockstep pair** | Two cores execute identical code cycle by cycle; hardware comparator | Detects single faults (transient and permanent) | Common in safety microcontrollers |
| **Triple modular redundancy (TMR, 2-out-of-3 voting)** | Three channels; majority vote masks one faulty channel | Masks a single fault; continues operating | Higher cost; voter is a single point of failure unless replicated |
| **Dual-dual (2×2)** | Two duplex pairs; each pair self-checking, one pair active, another as backup | Tolerates a first fault operationally, then further degrades | Used in high-integrity applications |
| **Hot standby** | Backup runs in parallel, ready to take over immediately | Fast switchover, low transient | Higher resource use |
| **Warm standby** | Backup partially initialized | Moderate switchover time | Trade-off between cost and takeover time |
| **Cold standby** | Backup started on failure | Slow switchover | Unsuitable for short $T_{\text{hazard}}$ |
| **Primary + simple verified backup (Simplex-style)** | Complex performance controller supervised by a simple verified safety controller | Backup provides bounded, verified capability | Reduces reliance on verifying the complex controller |
| **Diverse redundancy** | Different algorithms, implementations, or hardware for the same function | Mitigates common-cause and systematic faults | Higher development cost; independence must be argued, not assumed |
| **Analytical redundancy** | Model-based estimate replaces a failed sensor or actuator | Extends life of degraded channels | Accuracy limited by model validity |

**Voting and comparison.** For $N$ channels with outputs $y_1, \ldots, y_N$, a common continuous-valued voter is the **median** (robust to a single arbitrary faulty value), and an **agreement threshold** is used for validity:

$$y_{\text{voted}} = \operatorname{median}(y_1, \ldots, y_N), \qquad \text{channel } i \text{ suspect if } \lvert y_i - y_{\text{voted}} \rvert > \delta$$

The threshold $\delta$ must exceed normal inter-channel differences (noise, calibration, latency skew) but remain small enough to catch hazardous errors, a trade-off between false isolation and missed detection.

**Example**

```python
import statistics

class TriplexVoter:
    """
    Median voter over three redundant channels with per-channel suspicion
    counters (debounced isolation) and graceful degradation to duplex, then
    to fail-safe. Illustrative only; a real voter is safety-qualified.
    """
    def __init__(self, delta, isolate_after=3):
        self.delta = delta
        self.isolate_after = isolate_after
        self.active = {0, 1, 2}
        self.suspect_count = {0: 0, 1: 0, 2: 0}

    def vote(self, values):
        vals = {i: values[i] for i in self.active}
        if len(vals) == 3:
            voted = statistics.median(vals.values())
        elif len(vals) == 2:
            a, b = vals.values()
            if abs(a - b) > self.delta:
                return None, "FAIL_SAFE (duplex disagreement, cannot tell which is right)"
            voted = 0.5 * (a + b)
        else:
            return None, "FAIL_SAFE (insufficient channels)"

        for i, v in vals.items():
            if abs(v - voted) > self.delta:
                self.suspect_count[i] += 1
                if self.suspect_count[i] >= self.isolate_after and len(self.active) > 1:
                    self.active.discard(i)      # isolate persistently faulty channel
            else:
                self.suspect_count[i] = 0
        return voted, f"OK active={sorted(self.active)}"

v = TriplexVoter(delta=0.5, isolate_after=3)
stream = [(1.0, 1.02, 0.98), (1.0, 1.01, 5.0), (1.0, 1.0, 5.1), (1.0, 1.0, 5.2),
          (1.0, 1.0, 5.2), (1.0, 3.0, 5.2)]
for vals in stream:
    print(v.vote(vals))
```

**Output**

Channel 2 produces a persistent large error and is isolated after three consecutive suspect samples, after which the system continues in duplex mode (reduced fault tolerance). A subsequent disagreement between the remaining two channels leads to `FAIL_SAFE`, because a duplex pair cannot identify which channel is correct. This illustrates the **fail-operational → fail-safe cascade** upon a second fault.

#### Reconfiguration and Switchover

Design considerations:

- **Fault detection latency** determines how much erroneous output can occur before switching; outputs may need **hold-last-good** or **blending** during the detection window.
- **Bumpless transfer:** the backup controller's state (integrators, estimates, filters) must be synchronized with the active controller so switchover does not cause a transient.
- **Switchover authority:** who decides? An independent supervisor is preferred to avoid a compromised controller deciding its own fate.
- **Anti-flapping:** hysteresis and dwell times prevent repeated switching on marginal conditions.
- **Fault latching and diagnostics:** a switched-away channel remains out of service until it passes diagnostics.
- **Common-cause failures:** shared power, clock, software, sensors, or environmental conditions can defeat redundancy; independence must be analyzed (for example, with common-cause failure analysis).

#### Graceful Degradation Ladder

Rather than a single binary response, define a **ladder of modes**, each with entry conditions, guaranteed capabilities, restrictions, and exit conditions.

| Mode | Capability | Typical entry trigger | Restrictions |
| --- | --- | --- | --- |
| **M0: Nominal** | Full function | All monitors satisfied | None |
| **M1: Restricted / cautious** | Full function with tighter margins | Suspect assumptions, elevated uncertainty | Lower speed/authority, larger clearances |
| **M2: Degraded** | Reduced function using healthy subset | Non-critical sensor or channel fault | Reduced performance; limited ODD |
| **M3: Fail-operational minimal** | Minimum essential safety function | Critical fault where stopping is unsafe | Bounded duration; targeted at reaching a safe state |
| **M4: Minimal-risk maneuver** | Controlled transition toward safe state | Loss of ability to sustain M3 | Executes predefined maneuver |
| **M5: Safe state (stopped/inhibited)** | No function | Completed MRM or critical violation | Latched until verified restart |

```mermaid
stateDiagram-v2
    [*] --> M0_Nominal
    M0_Nominal --> M1_Restricted: suspect assumption or margin low
    M1_Restricted --> M0_Nominal: recovered after dwell
    M0_Nominal --> M2_Degraded: non-critical fault
    M1_Restricted --> M2_Degraded: persistent fault
    M2_Degraded --> M3_MinimalOperational: critical fault, stopping unsafe
    M3_MinimalOperational --> M4_MRM: capability insufficient or time limit
    M2_Degraded --> M4_MRM: second fault
    M4_MRM --> M5_SafeState: safe state reached
    M0_Nominal --> M5_SafeState: critical violation with safe state available
    M5_SafeState --> M0_Nominal: verified restart
```

Each transition should be justified by the hazard analysis, have a bounded and verified execution time, and preserve the invariants required of the destination mode.

---

### Runtime Monitoring as the Trigger

Response mechanisms consume monitor outputs. Design principles for the interface:

| Principle | Explanation |
| --- | --- |
| **Severity-mapped triggers** | Each monitor has a severity derived from hazard analysis, mapped to a target mode (for example, caution → M1, serious → M2, critical → M4/M5) |
| **Conservative treatment of "unknown"** | A monitor returning inconclusive, stale, or unavailable output for a critical property is handled as a potential violation, not as compliance |
| **Debouncing and persistence** | Require persistence for noisy signals, but never debounce beyond the hazard time budget |
| **Monitor health monitoring** | The monitor's own liveness and self-tests are monitored (a silent monitor failure is a fault) |
| **Independence** | Critical monitors run on independent resources from the functions they supervise |
| **Priority and arbitration** | When monitors disagree, the more conservative response wins unless a specific, analyzed rule says otherwise |
| **Response traceability** | Each response references the monitor and hazard-analysis element that motivated it |

**Example**

```python
from enum import IntEnum

class Mode(IntEnum):
    NOMINAL = 0
    RESTRICTED = 1
    DEGRADED = 2
    MIN_OPERATIONAL = 3
    MRM = 4
    SAFE_STATE = 5

class ResponseManager:
    """
    Maps monitor severities and system context to a target mode.
    Rules encoded here:
      - Modes only escalate automatically (higher number = more conservative);
        de-escalation requires explicit recovery conditions.
      - If a safe state is not available (e.g., moving at speed in traffic), a
        critical fault selects MIN_OPERATIONAL/MRM instead of SAFE_STATE.
      - The response is chosen conservatively when evidence is unknown.
    """
    def __init__(self):
        self.mode = Mode.NOMINAL
        self.recovery_clean_cycles = 0

    def decide(self, worst_severity, critical_unknown, safe_state_available,
               redundancy_available, in_mrm_envelope):
        target = Mode.NOMINAL
        if worst_severity >= 1:                       # caution
            target = Mode.RESTRICTED
        if worst_severity >= 2:                       # serious
            target = Mode.DEGRADED
        if worst_severity >= 3 or critical_unknown:   # critical
            if safe_state_available:
                target = Mode.SAFE_STATE
            elif redundancy_available:
                target = Mode.MIN_OPERATIONAL
            elif in_mrm_envelope:
                target = Mode.MRM
            else:
                target = Mode.MIN_OPERATIONAL         # best effort; also raise an alarm

        # Escalation is immediate and monotone; de-escalation is gated (see below).
        if target > self.mode:
            self.mode = target
            self.recovery_clean_cycles = 0
        elif target < self.mode and self.mode < Mode.MRM:   # MRM/SAFE_STATE are latched
            self.recovery_clean_cycles += 1
            if self.recovery_clean_cycles >= 50:            # dwell before easing restrictions
                self.mode = Mode(self.mode - 1)
                self.recovery_clean_cycles = 0
        return self.mode

rm = ResponseManager()
print(rm.decide(0, False, True, True, True).name)     # NOMINAL
print(rm.decide(2, False, True, True, True).name)     # DEGRADED
print(rm.decide(3, False, False, True, True).name)    # MIN_OPERATIONAL (no safe state available)
print(rm.decide(3, False, True, True, True).name)     # SAFE_STATE
```

**Output**

`NOMINAL`, `DEGRADED`, `MIN_OPERATIONAL`, `SAFE_STATE`: the critical fault leads to fail-operational behavior when no safe state is available, and to fail-safe behavior when one is. [Inference] The dwell count and mode ordering are illustrative design choices that must be derived from the specific hazard analysis.

---

### Runtime Assurance Architectures

A prominent way to combine monitoring with response is the **runtime assurance (RTA)** family of architectures.

#### Simplex Architecture

```mermaid
flowchart LR
    S[State and sensors] --> PC[Performance controller: complex, possibly unverified]
    S --> SC[Safety controller: simple, verified]
    S --> DM[Decision module with recoverable-region check]
    PC --> SW{Switch}
    SC --> SW
    DM -->|select| SW
    SW --> ACT[Actuators]
    ACT --> P[Plant]
    P --> S
```

- The **decision module** monitors the plant state and the performance controller's proposed action; it switches to the **safety controller** when the state approaches the boundary of the region from which the safety controller can still guarantee safety (the **recoverable region**).
- Safety rests on the verified safety controller and the decision logic, not on the complex controller.
- **Design condition:** the switching boundary must be conservative enough that, at switch time, the safety controller can keep the system inside the safe set given delays in detection and switching. Reachability analysis or barrier-function reasoning is commonly used to derive this boundary.
- Variants: **run-time assurance with multiple fallbacks** (a hierarchy of backup controllers), **switching with return conditions** to resume the performance controller after recovery.

#### Safety Filters and Shields

Instead of switching wholesale, an enforcement layer **minimally modifies** an unsafe command:

- **Control barrier function (CBF) filters:** solve a small optimization to find the closest command to the nominal one that satisfies a barrier constraint.
- **Shields for learned policies:** a discrete safety automaton overrides actions that would lead to a violating state, synthesized from the safety specification.
- These operate at the command level and are suited to *fail-operational* behavior, since the function continues with a safe, possibly less aggressive, command.

**Example**

```python
import numpy as np

def cbf_speed_filter(v_cmd, dist_to_obstacle, v_max_hard, gamma=1.0, dist_min=0.5):
    """
    1-D single-integrator-like filter.  Barrier h = dist - dist_min.
    CBF condition (approaching at speed v): dh/dt = -v >= -gamma * h  =>  v <= gamma * h.
    The output is the closest admissible speed to the nominal command.
    """
    h = dist_to_obstacle - dist_min
    v_allowed = max(0.0, gamma * h)               # cannot go below zero (stop is the limit)
    v_out = min(v_cmd, v_allowed, v_max_hard)
    return v_out, (v_out < v_cmd)

for d in (5.0, 1.5, 0.6, 0.45):
    print(d, cbf_speed_filter(v_cmd=2.0, dist_to_obstacle=d, v_max_hard=2.0, gamma=1.0))
```

**Output**

The filter passes the nominal command when far from the obstacle, progressively limits speed as distance shrinks, and reduces the commanded speed to zero at or inside the minimum distance. This is *fail-operational at degraded performance*: motion continues where safe rather than triggering a stop.

#### Independent Safety Channel (Safety Controller Plus Function Controller)

Common in industrial safety systems: a separate safety-rated controller (or dual-channel safety PLC / safety MCU) monitors speed, position, zone occupancy, and interlocks, and directly commands the safe-state actuation paths (STO, brakes), independent of the main controller.

---

### Handling Learning-Enabled Components

Learned components (perception, prediction, policies) complicate both philosophies.

- **Fail-safe with learned components:** the safe-state mechanism should not depend on the learned component; the monitor deciding to trigger the safe state should be independent of the network being supervised.
- **Fail-operational with learned components:** redundancy via **diverse models** (ensembles trained differently, different sensing modalities), **analytical fallbacks** (a classical, verified perception or control pipeline at reduced capability), and **runtime assurance switching** when out-of-distribution or uncertainty monitors trip.
- **Degradation of perception:** modes that reduce speed, increase margins, or restrict the operational design domain when perception confidence drops, rather than binary trust.
- **Verification burden shifts** to the monitor, the switch logic, and the fallback path, all of which should be small enough to verify rigorously.

---

### Transition Safety and Secondary Hazards

Responses can introduce hazards. Apply hazard analysis (for example, STPA) to the response logic itself.

| Response | Potential secondary hazard | Mitigation |
| --- | --- | --- |
| **Emergency stop at speed** | Rear-end collision, load shift, tip-over | Controlled deceleration profiles; hazard lights; only where stopping in place is acceptable |
| **Torque removal** | Vertical axis drops; uncontrolled swinging | Holding brakes; controlled stop with hold |
| **Switch to backup controller** | Transient jerk, loss of state | State synchronization, bumpless transfer, rate limiting |
| **Mode-change announcements** | Operator confusion or mode error | Clear HMI signaling, mode-awareness checks |
| **Repeated switching (chatter)** | Instability, wear | Hysteresis, dwell time, latching |
| **Sudden loss of function** | Human or other systems relying on it | Notification, graceful ramp-down, dependent-system interlocks |
| **Restart after safe stop** | Unexpected motion, unverified state | Restart checks, manual acknowledge, initialization tests |
| **Fallback also faulty** | Common-cause failure | Independence, diversity, periodic fallback testing |

**Invariants to verify for each transition:** preconditions of the target mode hold at switch time; actuator commands remain within limits across the transition; timing of the switch is bounded; the system cannot enter an undefined mode; and mode logic has no unreachable safe state or deadlock.

---

### Verification and Validation of Response Mechanisms

Response logic is safety-critical software and hardware and requires dedicated V&V.

| Technique | Purpose |
| --- | --- |
| **Formal verification of the mode-management state machine** | Prove absence of deadlock, unreachable safe state, illegal transitions; verify that escalation is monotone where required (model checking of the supervisory automaton) |
| **Reachability / barrier analysis of the switching region** | Show the safety controller can maintain safety from the switching boundary given delays |
| **Timing analysis (WCET, end-to-end latency)** | Verify the time-budget inequality with margins |
| **Fault injection (software, hardware, and sensor-level)** | Confirm detection, isolation, and correct response for each identified fault, including multiple and latent faults |
| **Hardware-in-the-loop and simulation with fault campaigns** | Exercise response sequences under realistic dynamics |
| **Failure modes and effects analysis, fault tree, and common-cause analysis** | Argue independence of redundant channels and coverage of failure modes |
| **Diagnostic coverage evaluation** | Quantify the fraction of faults detected within the required time (including latent-fault coverage for the safety mechanisms themselves) |
| **Proof-test and periodic self-test design** | Ensure latent faults in the safety path (for example, a stuck relay) are discovered before a demand |
| **Regression testing of modes and transitions** | Re-verify after any change to monitors, thresholds, or software |
| **Field data review** | Analyze real activations, nuisance trips, and near misses to tune thresholds and update the hazard analysis |

Metrics commonly tracked: **diagnostic coverage**, **detection latency**, **switchover time**, **probability of failure on demand** (for demand-mode safety functions), **spurious-trip rate** (availability impact), **mean time to recover**, and **fraction of hazardous transitions**. Quantitative reliability claims should be supported by analysis and data with stated assumptions. [Unverified] The numerical targets that apply (for example, integrity levels and permissible failure rates) depend on the applicable standard and the risk classification of the specific function; consult the governing standard for the domain.

---

### Domain Context

Different domains formalize failure response differently. The following are general orientations rather than normative statements.

| Domain | Typical response philosophy | Notes |
| --- | --- | --- |
| **Industrial machinery and robots** | Predominantly fail-safe (protective stops, safe torque off, monitored speed/separation) | Standardized stop categories and safety-rated monitoring functions are common |
| **Collaborative robots** | Fail-safe with speed-and-separation or power-and-force limiting | Continuous supervision of human proximity |
| **Rail signaling** | Fail-safe by design (default to restrictive/stop aspects) | Vital logic and fail-safe electronics |
| **Process control and nuclear** | Fail-safe trip systems, with defense-in-depth | Independent protection layers |
| **Aviation** | Fail-operational (redundant flight-critical systems) with fail-passive and defined degraded modes | Fault tolerance requirements scale with failure-condition severity |
| **Road vehicles (automated driving)** | Fail-operational or minimal-risk maneuvers at higher automation levels (no immediate human fallback), fail-safe or driver takeover at lower levels | Redundant power, braking, steering, and compute architectures are being applied where stopping in place is unsafe |
| **Space and unmanned systems** | Safe-mode with fault protection, plus fail-operational for critical phases | Autonomous fault management due to communication delay |
| **Medical devices** | Fail-safe defaults where feasible; fail-operational for life-sustaining functions | Alarm management and safe-state definition per device class |
| **Mobile robots and drones** | Return-to-home, land-now, hold-position, or controlled stop depending on context | Choice depends on environment (for example, land-now over water may be worse) |

[Unverified] Specific requirements, terminology, and required architectures vary by standard, jurisdiction, and application; the applicable current standard editions should be consulted.

---

### Common Pitfalls

1. **Assuming a stop is always safe.** Stopping can itself be the hazard (traffic, loads, process continuity); identify whether the safe state is truly safe and reachable.
2. **Redundancy without independence.** Shared power, clocks, software bugs, sensors, or environmental factors produce common-cause failures that defeat redundant channels.
3. **Undetected latent faults in the safety path.** A stuck watchdog, failed relay, or disabled monitor gives false confidence; include self-tests and proof tests.
4. **Unbounded or unverified transitions.** Mode changes with unbounded execution time, undefined intermediate states, or no fallback if the transition stalls.
5. **Switching logic less trustworthy than the function.** A complex, unverified supervisor undermines the safety argument; keep decision logic simple and verified.
6. **No cascade plan for a second fault.** A fail-operational design that lacks a defined behavior after fault accumulation.
7. **Chatter and nuisance trips.** Inadequate hysteresis, debouncing, or thresholds cause frequent transitions, degrade availability, and lead operators to disable protections.
8. **Automatic resumption after critical latches.** Restarting without verification or acknowledgment can reintroduce the hazard.
9. **Treating "unknown" as "safe".** Stale, missing, or inconclusive monitor outputs must be handled conservatively for critical functions.
10. **Fallback with the same weakness as the primary.** A backup controller verified under the same environmental assumptions fails under the same conditions (for example, both tuned for dry surfaces).
11. **Ignoring the human factors of degradation.** Poorly communicated mode changes, mode confusion, or unrealistic takeover time assumptions.
12. **Over-reliance on analytical redundancy.** Model-based sensor replacement fails when the model assumptions themselves have been violated.
13. **Inadequate testing of the response path.** Faults injected only in nominal conditions; multiple and combined faults untested.
14. **Response actions that themselves violate specifications elsewhere,** for example, a stop routine that conflicts with a separate timing or communication protocol requirement.
15. **Ignoring recovery.** No defined, tested procedure to restore normal operation, leading to prolonged downtime or unsafe improvised recovery.

---

### Design Checklist

1. **Define losses, hazards, and safe states** for each operating context; state whether a stable, reachable safe state exists and its secondary hazards.
2. **Derive time budgets** ($T_{\text{hazard}}$, detection, decision, switch, and stop) and choose fail-safe versus fail-operational per function and context.
3. **Specify the mode ladder** with entry, exit, capabilities, restrictions, and latching rules; ensure each mode's assumptions are checkable.
4. **Select redundancy and diversity** appropriate to the required fault tolerance; analyze common-cause failures and independence.
5. **Design fault detection and isolation** with quantified diagnostic coverage and latency; include monitor self-checks and latent-fault tests.
6. **Design the switchover** for bounded, bumpless, and anti-flapping behavior; use an independent, simple, verifiable supervisor.
7. **Map monitor verdicts to responses** conservatively (unknown → cautious), with severity, priority, and arbitration rules.
8. **Verify transitions and the mode logic** formally where feasible; verify timing and switching-region conditions with reachability or barrier arguments.
9. **Analyze secondary hazards** of every response, applying hazard analysis to the response logic itself.
10. **Define restart and recovery procedures** with checks and acknowledgments; forbid automatic unsafe resumption.
11. **Validate through fault injection and HIL/simulation campaigns**, including multiple, latent, and common-cause fault scenarios.
12. **Plan operations:** logging with context, field feedback on activations and nuisance trips, and change control that triggers re-verification.
13. **Document the safety argument:** why the chosen philosophy is adequate, coverage limits, residual risks, and assumptions.

---

### Summary

Fail-safe and fail-operational mechanisms define what a system does once monitoring has established that normal operation can no longer be trusted. Fail-safe designs move to a defined, stable, low-hazard state and are preferred when such a state exists, is reachable in time, and is itself non-hazardous. Fail-operational designs preserve the safety-critical function through redundancy, isolation, and reconfiguration, and are required when stopping is unsafe or the function cannot be interrupted. Most real systems combine the two through a graded ladder of modes and cascade to a safe state upon further faults. The safety of the whole depends on time budgets satisfied end to end, independence of redundant and monitoring elements, conservative handling of uncertain evidence, verified and bounded transitions, careful analysis of secondary hazards, and rigorous validation of the response path, including latent and combined faults.

---

**Related Topics**

- Runtime assurance and Simplex architectures with recoverable-region derivation
- Control barrier function safety filters and shielding for learned policies
- Minimal-risk maneuver and minimal-risk condition design for automated vehicles
- Redundancy architectures (TMR, lockstep, dual-dual) and voting algorithms
- Fault detection, isolation, and reconfiguration (FDIR) and analytical redundancy
- Diagnostic coverage, latent-fault analysis, and proof testing
- Common-cause failure analysis and diversity (N-version and hardware diversity)
- Safe torque off, stop categories, and safety-rated monitored functions in machinery
- Fault-tolerant time interval and time-budget analysis for safety mechanisms
- Formal verification of mode-management state machines
- Fault injection, hardware-in-the-loop, and scenario-based validation of degraded modes
- Human takeover, mode awareness, and handover design