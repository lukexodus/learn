## Cycle Time and Throughput Analysis

### Overview

Cycle time is the elapsed time a machine needs to complete one full sequence of operations and return to its start condition. Throughput is the number of good units produced per unit time. In a PLC-controlled sequential machine, both quantities are determined by the structure of the Finite State Machine (FSM), a control model in which the program occupies exactly one state at a time and moves between states when transition conditions become true. They are also determined by the physical actuators and by the timing behavior of the PLC itself (scan time, I/O update delays).

This topic covers how to define, calculate, measure, analyze, and improve cycle time and throughput for state-machine-based PLC programs.

**Key Points**

- Machine cycle time $T_c$ (part-to-part) is different from PLC scan time $T_{scan}$ (one pass of the controller's read-inputs, execute-logic, write-outputs loop). One machine cycle spans tens to thousands of scans.
- Single-machine throughput is $\theta = 1/T_c$ (or $n/T_c$ for batches). Line throughput is limited by the bottleneck and then reduced further by stoppages, starving, and blocking.
- Only the critical path (the longest chain of dependent states) determines cycle time. Shortening non-critical states yields no throughput gain.
- Every state transition costs controller latency, roughly 1.5 scans on average for a standard synchronous scan, plus I/O delays. Poorly structured state machines add one more scan per transition.
- Measure with timestamps taken inside the PLC (per-state durations and part-to-part intervals) instead of relying on nominal timer presets.
- Report distributions (mean, standard deviation, min, max, high percentiles), not only averages.
- OEE (Overall Equipment Effectiveness) $= A \cdot P \cdot Q$ connects cycle-time performance to availability and quality losses.

---

### Core Definitions

| Term | Symbol | Definition | Typical Unit |
| --- | --- | --- | --- |
| Cycle time | $T_c$ | Time from the start of one machine cycle to the start of the next, producing one unit (or one batch) | s |
| Ideal (design) cycle time | $T_{ideal}$ | Fastest sustained cycle time the machine is designed to achieve | s |
| Takt time | $T_{takt}$ | Required pace to meet demand: available time divided by demanded units | s |
| Throughput | $\theta$ | Units produced per unit time | parts/min, parts/h |
| Flow time (lead time) | $W$ | Average time a unit spends inside the system | s |
| Work in process | $L$ | Average number of units inside the system | parts |
| Dwell time | $t_{dwell}$ | Time a state intentionally holds (settling, curing, process time) | s |
| Scan time | $T_{scan}$ | Duration of one PLC program scan | ms |
| Utilization | $\rho$ | Fraction of time a resource is busy: $\rho = t_{busy}/t_{available}$ | % |
| Bottleneck | n/a | Resource with the lowest effective capacity; it limits system throughput | n/a |
| Availability | $A$ | Run time divided by planned production time | % |
| Performance | $P$ | Ideal time to produce the actual count divided by run time | % |
| Quality | $Q$ | Good units divided by total units | % |

Basic relationships:

$$\theta = \frac{1}{T_c} \qquad \theta_{batch} = \frac{n}{T_c} \qquad \theta_{hour} = \frac{3600}{T_c}\ \text{(with } T_c \text{ in seconds)}$$



$$T_{takt} = \frac{T_{available}}{D} \qquad \text{Requirement: } T_c \le T_{takt}$$



---

### Machine Cycle vs PLC Scan Cycle

Two different "cycles" are involved:

- **PLC scan cycle:** the repeating loop of reading inputs, executing the user program, writing outputs, and housekeeping. Its duration $T_{scan}$ is typically in the 1 to 20 ms range for discrete machine control, though this varies widely by platform and program size.
- **Machine cycle:** one complete pass through the FSM's sequence, producing a part. Its duration $T_c$ is usually hundreds of milliseconds to minutes.

The scan cycle sets the time resolution of the state machine and adds latency at every transition. The machine cycle is the sum of physical process time and these controller overheads.

#### Transition Latency

When a sensor changes, the controller does not react instantly. For a standard synchronous scan with an input image table and outputs written at the end of the scan:

$$t_{lat,max} \approx t_{filter} + 2\,T_{scan} + t_{out} + t_{bus} \qquad E[t_{lat}] \approx 1.5\,T_{scan}\ \text{(excluding filter and bus terms)}$$

Here $t_{filter}$ is the input filter delay, $t_{out}$ is the output module or valve response delay, and $t_{bus}$ is any fieldbus update delay. These are approximations; actual behavior varies by platform, I/O update mode (synchronous image, immediate I/O, interrupt-driven, bus-synchronized), and configuration. Verify against the platform's timing documentation and by measurement.

#### Pass-Through State Penalty

If a state machine is written as a single `CASE` statement and a transition only changes the state variable, the new state's branch does not execute until the next scan. A chain of $N$ consecutive states with no physical wait costs:

$$t_{penalty} = N \cdot T_{scan}$$

Two common remedies:

- Decode outputs from the state variable in a separate section executed after the `CASE`, so the new state's outputs are driven in the same scan as the transition.
- Merge pass-through states that wait for nothing into their neighbors.

---

### Cycle Time Decomposition

Break the machine cycle into categories to find where time is spent:

| Category | Examples | Reduction Approach |
| --- | --- | --- |
| Process (value-added) time | Dispensing, cutting, welding, curing | Process engineering; often fixed |
| Motion time | Cylinder strokes, servo moves, conveyor indexing | Motion profile tuning, blending, parallelization |
| Fixed dwell/settle time | Gripper close timers, vibration settle | Replace with sensor feedback where safe |
| Handshake/communication time | Part-ready signals, robot or MES handshakes | Look-ahead signals, pre-staging |
| Controller latency | Scan time, I/O update, pass-through states | Task tuning, output decode, state merging |
| Wait time | Starved (no input), blocked (no outlet) | Buffers, line balancing |
| Fault/recovery time | Jams, auto-recovery | Fault prevention, faster recovery states |

#### Serial Sequence

For a purely sequential chain of $N$ states:

$$T_c = \sum_{i=1}^{N}\left(t_{act,i} + t_{dwell,i} + t_{lat,i}\right) + t_{wait}$$

#### Fork/Join (Parallel Branches)

When a state machine forks into $M$ concurrent branches that synchronize at a join (as in an Sequential Function Chart (SFC) simultaneous divergence/convergence, an IEC 61131-3 graphical language), the segment time is set by the slowest branch:

$$T_{segment} = \max_{j=1..M}\left(T_{branch,j}\right) + t_{join}$$

The slack of branch $j$ is:

$$\text{slack}_j = T_{segment} - t_{join} - T_{branch,j}$$

Branches with positive slack are not on the critical path, so speeding them up does not change $T_c$.

**Example**

After a pick operation, a conveyor index (0.50 s) and a vision inspection (0.80 s plus 0.05 s communication) run in parallel. The segment time is $\max(0.50,\ 0.85) = 0.85$ s. The conveyor branch has 0.35 s of slack. Making the conveyor 0.1 s faster changes nothing, while making inspection 0.1 s faster reduces the segment to 0.75 s (the conveyor, at 0.50 s, is still not limiting).

#### Pick-and-Place State Diagram

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> WAIT_PART : Start command
    WAIT_PART --> LOWER_PICK : Part present
    LOWER_PICK --> GRIP : Z axis down
    GRIP --> RAISE : Gripper closed
    RAISE --> TRANSFER : Z at safe height
    TRANSFER --> LOWER_PLACE : At place position and Z up
    LOWER_PLACE --> RELEASE : Z axis down
    RELEASE --> RETURN : Gripper open
    RETURN --> LOWER_PICK : At pick position and part present
    RETURN --> WAIT_PART : At pick position and no part
```

---

### Throughput Models

#### Single Machine

For a machine producing $k$ units per cycle (multi-up tooling, multi-lane):

$$\theta = \frac{k}{T_c}$$

Effective throughput must account for losses. With availability $A$:

$$\theta_{eff} = A \cdot \frac{k}{T_c}$$

#### Indexing (Rotary) Machines and Line Balance

On an indexing machine with $N$ stations, all stations work simultaneously during the dwell and the table indexes all parts together:

$$T_c = t_{index} + t_{dwell} \qquad t_{dwell} = \max_k\left(t_{proc,k}\right)$$

Station utilization and balance efficiency:

$$\rho_k = \frac{t_{proc,k}}{t_{dwell}} \qquad \eta_{bal} = \frac{\sum_{k=1}^{N} t_{proc,k}}{N \cdot t_{dwell}}$$

The slowest station sets the cycle time for every station. Balancing means redistributing work so the station times are as equal as possible.

**Example**

Four stations with process times 2.4, 3.0, 2.7, and 2.2 s:

| Station | $t_{proc}$ (s) | Utilization $\rho$ |
| --- | --- | --- |
| 1 | 2.4 | 80.0% |
| 2 (bottleneck) | 3.0 | 100.0% |
| 3 | 2.7 | 90.0% |
| 4 | 2.2 | 73.3% |

Ignoring the index time, $t_{dwell} = 3.0$ s, so the rate is 1200 parts/h. Balance efficiency is $\eta_{bal} = 10.3/(4 \times 3.0) = 85.8\%$.

#### Takt Time and Capacity Check

$$\text{Capacity utilization} = \frac{T_c}{T_{takt}}$$

If $T_c > T_{takt}$ the machine cannot meet demand even with perfect uptime. In practice, availability and quality losses mean $T_c$ should leave margin below $T_{takt}$.

#### Serial Lines, Bottlenecks, and Little's Law

For a line of stations connected by sufficiently large buffers, long-run throughput is bounded by the slowest effective rate:

$$\theta_{line} \le \min_i\left(\frac{A_i}{T_{c,i}}\right)$$

Little's Law relates average work in process, throughput, and flow time for a stable system:

$$L = \theta \cdot W$$

**Example**

A conveyor accumulator holds an average of 18 parts and the line runs at 0.3 parts/s. The average flow time through it is $W = L/\theta = 18/0.3 = 60$ s.

Identifying the bottleneck from PLC data:

| Observation | Interpretation |
| --- | --- |
| Station never starved, upstream often blocked | Likely bottleneck |
| Station frequently starved | Upstream of it is slower or stopping |
| Station frequently blocked | Downstream of it is slower or stopping |
| Highest utilization (busy fraction) | Bottleneck candidate; confirm with blocked/starved data |

The bottleneck can shift over time as stoppages occur, so use effective (measured) capacity, not nominal cycle times.

#### Rigidly Coupled (Synchronous) Lines with Stoppages

In a synchronous transfer line with no buffers, a stoppage at any station stops the whole line. A standard model uses the line stop frequency $F$ (the sum of per-cycle stop probabilities of all stations) and the mean downtime per stop $T_d$:

$$T_p = T_c + F\,T_d \qquad E = \frac{T_c}{T_p} \qquad R_p = \frac{1}{T_p}$$

**Example**

A four-station synchronous line has $T_c = 3.0$ s. Each station stops with probability 0.01 per cycle, so $F = 0.04$. Mean downtime is $T_d = 30$ s.

$$T_p = 3.0 + 0.04 \times 30 = 4.2\ \text{s} \qquad E = \frac{3.0}{4.2} = 71.4\% \qquad R_p = \frac{1}{4.2} \approx 0.238\ \text{parts/s} \approx 857\ \text{parts/h}$$

Small, frequent stops significantly erode throughput even when the nominal cycle time looks healthy. Reducing mean downtime (faster fault recovery) or stop probability each improves $T_p$.

#### Effect of Variability and Buffers

Variability in cycle times, even with identical mean values, reduces the throughput of coupled lines because stations occasionally block or starve each other. Buffers between stations decouple them. [Inference] Even a small buffer (one to two parts) often recovers a meaningful portion of the lost throughput, but the benefit depends on the actual variability distribution and stoppage pattern; use measured data or simulation to size buffers.

#### Overall Equipment Effectiveness (OEE)

$$A = \frac{T_{run}}{T_{planned}} \qquad P = \frac{T_{ideal} \cdot N_{total}}{T_{run}} \qquad Q = \frac{N_{good}}{N_{total}}$$



$$OEE = A \cdot P \cdot Q = \frac{T_{ideal} \cdot N_{good}}{T_{planned}} \qquad \theta_{good} = \frac{N_{good}}{T_{planned}} = \frac{OEE}{T_{ideal}}$$

Definitions of which time counts as availability loss versus performance loss (for example, starved/blocked time or minor stops) vary by organization. Define them explicitly before comparing numbers across machines.

---

### Design-Time Estimation of Motion Times

Before commissioning, estimate state durations from actuator data.

For a servo axis with a trapezoidal velocity profile, distance $d$, maximum velocity $v_{max}$, and acceleration $a$:

$$t_{move} = \frac{d}{v_{max}} + \frac{v_{max}}{a} \qquad \text{valid when } d \ge \frac{v_{max}^2}{a}$$

If $d < v_{max}^2/a$, the profile is triangular (the axis never reaches $v_{max}$):

$$t_{move} = 2\sqrt{\frac{d}{a}}$$

**Example**

$d = 0.3$ m, $v_{max} = 1.0$ m/s, $a = 5$ m/s². Since $v_{max}^2/a = 0.2$ m $\le 0.3$ m, the profile is trapezoidal: $t_{move} = 0.3/1.0 + 1.0/5 = 0.5$ s. Jerk-limited (S-curve) profiles add some time; the added time depends on the jerk setting.

For pneumatic cylinders, a first-order estimate is valve response time plus stroke divided by average piston speed, plus cushioning time. Treat this only as a starting estimate and validate by measurement.

---

### Instrumenting the State Machine

#### Time Sources

A timestamp source is needed to measure durations. Options (availability and resolution are platform-specific; verify in the platform documentation):

- A free-running system millisecond tick or runtime clock (in some CODESYS-based runtimes the `TIME()` function returns elapsed runtime).
- A real-time clock with sub-second resolution.
- A motion controller or fieldbus distributed clock for high-resolution, synchronized timestamps.
- A scan counter in a fixed-period cyclic task, where elapsed time is $n_{scans} \cdot T_{task}$.
- SFC step elapsed time (`StepName.T`) and step active flags (`StepName.X`) defined by IEC 61131-3, where the vendor supports them.

Measured durations are quantized to the scan or task period, so the resolution of any timestamp-based measurement is at best one scan.

#### Cycle Timer Function Block

This function block measures part-to-part cycle time, tracks statistics, and can exclude cycles disturbed by faults or stops.

```pascal
FUNCTION_BLOCK FB_CycleTimer
VAR_INPUT
    xCycleStart : BOOL;   // TRUE for exactly one scan at each machine-cycle boundary
    tNow        : TIME;   // free-running time base (platform-specific source)
    xReset      : BOOL;   // clears all statistics
    xInvalidate : BOOL;   // discard the cycle in progress (fault, stop, restart)
END_VAR
VAR_OUTPUT
    tLast     : TIME;     // most recent cycle time
    tMin      : TIME;
    tMax      : TIME;
    rAvgMs    : REAL;     // exponential moving average, milliseconds
    udiCycles : UDINT;    // number of valid cycles measured
END_VAR
VAR
    tPrevStart : TIME;
    xHavePrev  : BOOL := FALSE;
    rAlpha     : REAL := 0.05;   // EMA smoothing factor
END_VAR

IF xReset THEN
    tLast := T#0S; tMin := T#0S; tMax := T#0S;
    rAvgMs := 0.0; udiCycles := 0; xHavePrev := FALSE;
    RETURN;
END_IF

IF xInvalidate THEN
    xHavePrev := FALSE;   // next cycle boundary only re-arms the timer
END_IF

IF xCycleStart THEN
    IF xHavePrev THEN
        tLast := tNow - tPrevStart;   // see wrap-around note in Pitfalls
        udiCycles := udiCycles + 1;
        IF udiCycles = 1 THEN
            tMin := tLast; tMax := tLast;
            rAvgMs := TIME_TO_REAL(tLast);   // many platforms return milliseconds
        ELSE
            IF tLast < tMin THEN tMin := tLast; END_IF
            IF tLast > tMax THEN tMax := tLast; END_IF
            rAvgMs := rAvgMs + rAlpha * (TIME_TO_REAL(tLast) - rAvgMs);
        END_IF
    END_IF
    tPrevStart := tNow;
    xHavePrev := TRUE;
END_IF
```

#### Pick-and-Place State Machine with Timing

This program uses sensor-confirmed transitions, a blended raise/transfer, a look-ahead part check, same-scan output decoding, a per-state watchdog, and per-state duration capture.

```pascal
PROGRAM PRG_PickPlace
VAR CONSTANT
    ST_IDLE        : INT := 0;
    ST_WAIT_PART   : INT := 1;
    ST_LOWER_PICK  : INT := 2;
    ST_GRIP        : INT := 3;
    ST_RAISE       : INT := 4;
    ST_TRANSFER    : INT := 5;
    ST_LOWER_PLACE : INT := 6;
    ST_RELEASE     : INT := 7;
    ST_RETURN      : INT := 8;
END_VAR
VAR
    // Physical I/O (mapped elsewhere)
    xStart, xPartPresent, xZDown, xZSafe, xZUp : BOOL;
    xGripClosed, xGripOpen, xAtPick, xAtPlace  : BOOL;
    yZDown, yGripClose, yMoveToPlace           : BOOL;

    nState, nStatePrev : INT := ST_IDLE;
    xStateChanged      : BOOL;
    xFault, xResetStats: BOOL;

    tNow, tStateEntry, tDur : TIME;
    aDurLast : ARRAY[0..8] OF TIME;
    aDurMax  : ARRAY[0..8] OF TIME;

    fbCycle    : FB_CycleTimer;
    fbWatchdog : TON;
END_VAR

// 0. Time base
tNow := TIME();   // platform-specific; verify availability and resolution

// 1. Transition logic (sensor-confirmed, no fixed dwell timers)
CASE nState OF
    ST_IDLE:
        IF xStart AND NOT xFault THEN nState := ST_WAIT_PART; END_IF
    ST_WAIT_PART:
        IF xPartPresent THEN nState := ST_LOWER_PICK; END_IF
    ST_LOWER_PICK:
        IF xZDown THEN nState := ST_GRIP; END_IF
    ST_GRIP:
        IF xGripClosed THEN nState := ST_RAISE; END_IF
    ST_RAISE:
        IF xZSafe THEN nState := ST_TRANSFER; END_IF   // blended: start transfer at safe height
    ST_TRANSFER:
        IF xAtPlace AND xZUp THEN nState := ST_LOWER_PLACE; END_IF   // interlock: fully up before lowering
    ST_LOWER_PLACE:
        IF xZDown THEN nState := ST_RELEASE; END_IF
    ST_RELEASE:
        IF xGripOpen THEN nState := ST_RETURN; END_IF
    ST_RETURN:
        IF xAtPick THEN
            IF xPartPresent THEN
                nState := ST_LOWER_PICK;   // look-ahead: no WAIT_PART dwell
            ELSE
                nState := ST_WAIT_PART;    // starved
            END_IF
        END_IF
END_CASE
xStateChanged := (nState <> nStatePrev);

// 2. Output decode from the updated state (same scan as the transition)
yZDown       := (nState = ST_LOWER_PICK) OR (nState = ST_GRIP)
             OR (nState = ST_LOWER_PLACE) OR (nState = ST_RELEASE);
yGripClose   := (nState >= ST_GRIP) AND (nState <= ST_LOWER_PLACE);
yMoveToPlace := (nState >= ST_TRANSFER) AND (nState <= ST_RELEASE);

// 3. Per-state watchdog (timeout is a fault detector, not a motion timer)
fbWatchdog(IN := (nState > ST_WAIT_PART) AND NOT xStateChanged, PT := T#3S);
IF fbWatchdog.Q THEN
    xFault := TRUE;
    nState := ST_IDLE;
END_IF

// 4. Instrumentation
IF xStateChanged THEN
    tDur := tNow - tStateEntry;
    aDurLast[nStatePrev] := tDur;
    IF tDur > aDurMax[nStatePrev] THEN aDurMax[nStatePrev] := tDur; END_IF
    tStateEntry := tNow;
END_IF

fbCycle(xCycleStart := xStateChanged AND (nState = ST_LOWER_PICK),   // cycle boundary
        tNow        := tNow,
        xReset      := xResetStats,
        xInvalidate := xFault);

nStatePrev := nState;
```

The watchdog preset is derived from measured state durations (a margin above the observed maximum). [Inference] A margin of two to three times the worst observed duration is a common heuristic, but the right value depends on process variability and the cost of false trips.

**Output**

Illustrative results after 500 cycles on a machine with a 10 ms task (values rounded; real data is quantized to the scan period):



```
Cycles=500  Last=2.676 s  Min=2.651 s  Max=2.902 s  Avg(EMA)=2.675 s
```

| State | Avg Duration (s) | Notes |
| --- | --- | --- |
| LOWER_PICK | 0.415 | 0.40 s motion plus transition latency |
| GRIP | 0.135 | Sensor-confirmed |
| RAISE | 0.215 | Ends at safe-height sensor |
| TRANSFER | 0.615 | Remaining raise completes concurrently |
| LOWER_PLACE | 0.415 |  |
| RELEASE | 0.165 |  |
| RETURN | 0.715 | Part-present check overlapped |
| **Total** | **2.675** | Equals measured $T_c$ |

---

### Machine Status Accounting

To compute availability, bottlenecks, and OEE, classify every moment of planned time into exactly one machine status.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Running : Start
    Running --> Starved : No infeed part
    Starved --> Running : Part available
    Running --> Blocked : Outfeed full
    Blocked --> Running : Outfeed cleared
    Running --> Faulted : Fault detected
    Faulted --> Stopped : Reset
    Running --> Stopped : Stop
```

Accumulate time in integer milliseconds to avoid floating-point drift:

```pascal
VAR CONSTANT
    STS_STOPPED : INT := 0;  STS_RUNNING : INT := 1;
    STS_STARVED : INT := 2;  STS_BLOCKED : INT := 3;  STS_FAULTED : INT := 4;
END_VAR
VAR
    nStatus : INT;
    udiTaskMs : UDINT := 10;   // cyclic task period in ms
    udiStoppedMs, udiRunMs, udiStarvedMs, udiBlockedMs, udiFaultedMs : UDINT;
END_VAR

// Classify (priority order matters)
IF xFault THEN            nStatus := STS_FAULTED;
ELSIF NOT xRunEnable THEN nStatus := STS_STOPPED;
ELSIF xStarved THEN       nStatus := STS_STARVED;
ELSIF xBlocked THEN       nStatus := STS_BLOCKED;
ELSE                      nStatus := STS_RUNNING;
END_IF

// Accumulate once per task execution
CASE nStatus OF
    STS_STOPPED: udiStoppedMs := udiStoppedMs + udiTaskMs;
    STS_RUNNING: udiRunMs     := udiRunMs     + udiTaskMs;
    STS_STARVED: udiStarvedMs := udiStarvedMs + udiTaskMs;
    STS_BLOCKED: udiBlockedMs := udiBlockedMs + udiTaskMs;
    STS_FAULTED: udiFaultedMs := udiFaultedMs + udiTaskMs;
END_CASE
```

OEE calculation, treating starved, blocked, faulted, and stopped time as availability loss (one common convention; define it explicitly for your site):

```pascal
VAR
    udiPlannedMs, udiTotal, udiGood : UDINT;
    rIdealCycleS : REAL := 2.5;
    rAvail, rPerf, rQual, rOEE : REAL;
END_VAR

udiPlannedMs := udiRunMs + udiStarvedMs + udiBlockedMs + udiFaultedMs + udiStoppedMs;

IF (udiPlannedMs > 0) AND (udiRunMs > 0) AND (udiTotal > 0) THEN
    rAvail := UDINT_TO_REAL(udiRunMs) / UDINT_TO_REAL(udiPlannedMs);
    rPerf  := (rIdealCycleS * UDINT_TO_REAL(udiTotal)) / (UDINT_TO_REAL(udiRunMs) / 1000.0);
    IF rPerf > 1.0 THEN rPerf := 1.0; END_IF   // >1 usually means the ideal cycle time is mis-specified
    rQual  := UDINT_TO_REAL(udiGood) / UDINT_TO_REAL(udiTotal);
    rOEE   := rAvail * rPerf * rQual;
END_IF
```

A 32-bit millisecond accumulator wraps after about 49.7 days, so reset the accumulators per shift or use a 64-bit type where the platform supports it.

---

### Statistical Analysis of Cycle Data

Averages hide jitter. A machine with a 2.7 s mean and occasional 4 s cycles behaves very differently from one that is steady at 2.7 s. Track:

- Mean $\bar{x}$ and sample standard deviation $s$
- Coefficient of variation $CV = s/\bar{x}$
- Minimum, maximum, and high percentiles (for example P95, P99)
- A histogram of cycle times to reveal multimodal behavior (for example, a distinct slow mode caused by retries)

Online (single-pass) mean and variance using Welford's algorithm avoids storing every sample:

$$\bar{x}_n = \bar{x}_{n-1} + \frac{x_n - \bar{x}_{n-1}}{n}$$



$$M_{2,n} = M_{2,n-1} + \left(x_n - \bar{x}_{n-1}\right)\left(x_n - \bar{x}_n\right) \qquad s^2 = \frac{M_{2,n}}{n-1}$$

```pascal
FUNCTION_BLOCK FB_RunningStats
VAR_INPUT
    xSample : BOOL;    // rising edge adds one sample
    lrX     : LREAL;   // sample value (e.g. cycle time in ms)
    xReset  : BOOL;
END_VAR
VAR_OUTPUT
    lrMean, lrStdDev : LREAL;
    udiN : UDINT;
END_VAR
VAR
    lrM2, lrDelta : LREAL;
    rtSample : R_TRIG;
END_VAR

rtSample(CLK := xSample);
IF xReset THEN
    lrMean := 0.0; lrStdDev := 0.0; lrM2 := 0.0; udiN := 0;
ELSIF rtSample.Q THEN
    udiN    := udiN + 1;
    lrDelta := lrX - lrMean;
    lrMean  := lrMean + lrDelta / UDINT_TO_LREAL(udiN);
    lrM2    := lrM2 + lrDelta * (lrX - lrMean);
    IF udiN > 1 THEN
        lrStdDev := SQRT(lrM2 / UDINT_TO_LREAL(udiN - 1));
    END_IF
END_IF
```

For percentiles, keep a fixed-bin histogram counter array. The bin index is $\lfloor (x - x_{min})/w \rfloor$ for bin width $w$. Accumulate counts from the lowest bin upward until the cumulative count reaches the desired fraction of the total. This yields approximate percentiles with bounded memory.

Sample-size guidance: [Inference] Statistics from a few dozen cycles are often unreliable for tails; collect at least several hundred cycles, covering multiple shifts and product variants, before trusting P95/P99 values.

---

### Worked Example

A pick-and-place machine has a 10 ms scan time. Input filter and output delays are folded into the step times. The baseline design uses fixed 0.20 s gripper dwell, waits for the full raise before transferring, waits for a part-present handshake after returning, and decodes outputs on the scan after each transition. The optimized design applies four changes: sensor-confirmed gripping, a blended raise/transfer, a look-ahead part check during the return, and same-scan output decoding.

Baseline per-transition latency is $1.5\,T_{scan} + 1\,T_{scan} = 25$ ms. Optimized latency is $1.5\,T_{scan} = 15$ ms.

| Step | State | Baseline (s) | Optimized (s) | Technique |
| --- | --- | --- | --- | --- |
| 1 | WAIT_PART handshake | 0.05 | 0.00 | Look-ahead part check during RETURN |
| 2 | LOWER_PICK | 0.40 | 0.40 | n/a |
| 3 | GRIP | 0.20 | 0.12 | Sensor-confirmed instead of fixed timer |
| 4 | RAISE | 0.35 | 0.20 | Transfer starts at safe-height sensor |
| 5 | TRANSFER | 0.60 | 0.60 | n/a |
| 6 | LOWER_PLACE | 0.40 | 0.40 | n/a |
| 7 | RELEASE | 0.15 | 0.15 | n/a |
| 8 | RETURN | 0.70 | 0.70 | n/a |
|  | Process subtotal | 2.85 | 2.57 |  |
|  | Transitions | 8 | 7 |  |
|  | Latency per transition | 0.025 | 0.015 | Output decode in the same scan |
|  | Latency total | 0.200 | 0.105 |  |
|  | **$T_c$** | **3.050** | **2.675** | −12.3% |
|  | **Throughput (parts/h)** | **1180.3** | **1345.8** | +14.0% |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 270" width="780" height="270" role="img">
<title>Baseline vs Optimized Cycle Timeline (svg_diagram)</title>
<text x="20" y="24" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Baseline vs Optimized Cycle Timeline (svg_diagram)</text>
<text x="20" y="79" font-family="sans-serif" font-size="12" fill="currentColor">Baseline</text>
<text x="20" y="159" font-family="sans-serif" font-size="12" fill="currentColor">Optimized</text>
<rect x="110" y="55" width="10" height="40" fill="#b7e08a" stroke="#555" />
<rect x="125" y="55" width="80" height="40" fill="#9ecbff" stroke="#555" />
<rect x="210" y="55" width="40" height="40" fill="#ffd58a" stroke="#555" />
<rect x="255" y="55" width="70" height="40" fill="#9ecbff" stroke="#555" />
<rect x="330" y="55" width="120" height="40" fill="#9ecbff" stroke="#555" />
<rect x="455" y="55" width="80" height="40" fill="#9ecbff" stroke="#555" />
<rect x="540" y="55" width="30" height="40" fill="#ffd58a" stroke="#555" />
<rect x="575" y="55" width="140" height="40" fill="#9ecbff" stroke="#555" />
<text x="115" y="79" font-family="sans-serif" font-size="9" text-anchor="middle" fill="#111">1</text>
<text x="165" y="79" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">2</text>
<text x="230" y="79" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">3</text>
<text x="290" y="79" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">4</text>
<text x="390" y="79" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">5</text>
<text x="495" y="79" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">6</text>
<text x="555" y="79" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">7</text>
<text x="645" y="79" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">8</text>
<text x="724" y="79" font-family="sans-serif" font-size="11" fill="currentColor">3.05 s</text>
<rect x="110" y="135" width="80" height="40" fill="#9ecbff" stroke="#555" />
<rect x="193" y="135" width="24" height="40" fill="#ffd58a" stroke="#555" />
<rect x="220" y="135" width="40" height="40" fill="#9ecbff" stroke="#555" />
<rect x="263" y="135" width="120" height="40" fill="#9ecbff" stroke="#555" />
<rect x="386" y="135" width="80" height="40" fill="#9ecbff" stroke="#555" />
<rect x="469" y="135" width="30" height="40" fill="#ffd58a" stroke="#555" />
<rect x="502" y="135" width="140" height="40" fill="#9ecbff" stroke="#555" />
<text x="150" y="159" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">2</text>
<text x="205" y="159" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#111">3</text>
<text x="240" y="159" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">4</text>
<text x="323" y="159" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">5</text>
<text x="426" y="159" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">6</text>
<text x="484" y="159" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">7</text>
<text x="572" y="159" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">8</text>
<text x="650" y="159" font-family="sans-serif" font-size="11" fill="currentColor">2.675 s</text>
<line x1="686" y1="42" x2="686" y2="200" stroke="#d9534f" stroke-width="2" stroke-dasharray="5,4" />
<text x="686" y="38" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#d9534f">Takt 2.88 s</text>
<line x1="110" y1="205" x2="720" y2="205" stroke="currentColor" />
<line x1="110" y1="205" x2="110" y2="210" stroke="currentColor" />
<line x1="210" y1="205" x2="210" y2="210" stroke="currentColor" />
<line x1="310" y1="205" x2="310" y2="210" stroke="currentColor" />
<line x1="410" y1="205" x2="410" y2="210" stroke="currentColor" />
<line x1="510" y1="205" x2="510" y2="210" stroke="currentColor" />
<line x1="610" y1="205" x2="610" y2="210" stroke="currentColor" />
<line x1="710" y1="205" x2="710" y2="210" stroke="currentColor" />
<text x="110" y="224" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">0.0</text>
<text x="210" y="224" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">0.5</text>
<text x="310" y="224" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">1.0</text>
<text x="410" y="224" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">1.5</text>
<text x="510" y="224" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">2.0</text>
<text x="610" y="224" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">2.5</text>
<text x="710" y="224" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">3.0</text>
<text x="415" y="242" font-family="sans-serif" font-size="11" text-anchor="middle" fill="currentColor">Time (s)</text>
<rect x="110" y="252" width="12" height="12" fill="#b7e08a" stroke="#555" />
<text x="126" y="262" font-family="sans-serif" font-size="11" fill="currentColor">Handshake / wait</text>
<rect x="250" y="252" width="12" height="12" fill="#ffd58a" stroke="#555" />
<text x="266" y="262" font-family="sans-serif" font-size="11" fill="currentColor">Gripper action</text>
<rect x="390" y="252" width="12" height="12" fill="#9ecbff" stroke="#555" />
<text x="406" y="262" font-family="sans-serif" font-size="11" fill="currentColor">Axis motion</text>
<text x="520" y="262" font-family="sans-serif" font-size="11" fill="currentColor">Gaps = transition latency</text>
</svg>

Step numbers in the timeline match the table rows. In the optimized row, step 1 no longer sits on the critical path (it overlaps step 8), and step 4 is shortened because the transfer begins at the safe-height sensor while the raise completes.

#### Takt Check

Demand is 1250 parts per hour of available time, so $T_{takt} = 3600/1250 = 2.88$ s.

- Baseline: $T_c = 3.05$ s $> 2.88$ s, so demand cannot be met.
- Optimized: $T_c = 2.675$ s $\le 2.88$ s, capacity utilization $= 2.675/2.88 = 92.9\%$ (7.1% margin).

The margin is thin. With realistic availability losses the line may still miss demand, so the OEE calculation is the next check.

#### OEE Check

Planned production time is 8 h (28,800 s) and downtime totals 2,880 s, so run time is 25,920 s. The ideal cycle time is 2.5 s, total count is 9,200 parts, and good count is 9,016.

$$A = \frac{25920}{28800} = 0.900 \qquad P = \frac{2.5 \times 9200}{25920} = 0.887 \qquad Q = \frac{9016}{9200} = 0.980$$



$$OEE = 0.900 \times 0.887 \times 0.980 \approx 78.3\% \qquad \theta_{good} = \frac{OEE}{T_{ideal}} = \frac{0.783}{2.5} \approx 0.313\ \text{parts/s} \approx 1127\ \text{parts/h}$$

Even with $T_c = 2.675$ s, good output is 1127 parts/h, below the 1250 parts/h demand. Closing the gap requires recovering availability (downtime), performance (slow cycles and minor stops), or both.

---

### Optimization Techniques

1. **Replace fixed timers with sensor feedback.** Fixed dwell timers are usually padded for the worst case. Use confirmation sensors or drive feedback to advance as soon as the condition is physically met, and keep timers only as fault watchdogs.
2. **Parallelize independent actions.** Run non-conflicting motions concurrently using fork/join structures. Only the critical branch matters.
3. **Blend and overlap motions.** Start the next motion at an intermediate position threshold (a safe-height sensor or a motion-controller position trigger) instead of waiting for full completion, with appropriate collision interlocks.
4. **Look ahead.** Request the next part, check availability, or pre-stage tooling during the current cycle, so the start of the next cycle never waits on a handshake.
5. **Eliminate pass-through states and decode outputs in the same scan.** This removes one scan of delay per transition.
6. **Reduce controller latency where it matters.** Use a faster or dedicated task for the sequence, shorten input filters for critical sensors (balanced against noise immunity), and use immediate I/O, high-speed inputs, or interrupts for latency-critical events. Check the platform documentation for what is supported.
7. **Tune motion profiles.** Increase acceleration and velocity within mechanical, thermal, and drive limits; reduce unnecessary jerk limiting; shorten strokes to the minimum necessary.
8. **Add decoupling buffers** between coupled stations, or between a fast and a slow machine, to absorb stoppages and variability.
9. **Attack stoppages directly.** Faster auto-recovery states, clear fault diagnostics, and jam prevention reduce $F \cdot T_d$ in the coupled-line model.
10. **Balance the line.** Move work between stations so utilization is even, particularly on indexing machines.
11. **Always work the critical path.** Improvements to non-critical branches or non-bottleneck stations do not raise throughput.

---

### Pitfalls

- **Confusing scan time with cycle time.** A fast scan does not make a slow machine faster. Scan time matters at transitions, not during physical motion.
- **Using timer presets as measured times.** A `TON` preset is a configured value, not an observed duration. Measure actual elapsed times.
- **Ignoring wait states.** If starved and blocked time are lumped into "cycle time", the wrong station gets blamed as the bottleneck.
- **Reporting only averages.** Tail behavior (retries, occasional slow cycles) often drives real throughput loss.
- **Including disturbed cycles in statistics.** Cycles spanning faults, stops, or restarts distort the mean and maximum. Invalidate them and account for them in availability instead.
- **Wrap-around errors.** A 32-bit millisecond time base wraps after about 24.9 days (signed) or 49.7 days (unsigned). Time-difference arithmetic must handle this, and the platform's `TIME` representation should be verified.
- **Defining the cycle boundary inconsistently.** Pick one event (for example, entry to a specific state) as the cycle marker and use it everywhere.
- **Overlapping motions without interlocks.** Blending increases speed but can cause collisions if the permissive conditions are incomplete.
- **Shortening input filters blindly.** Reducing filter times lowers latency but can admit electrical noise and cause false transitions.
- **Comparing OEE across machines with different definitions.** Fix definitions for ideal cycle time and the classification of minor stops first.
- **Assuming behavior is identical across platforms.** Scan behavior, I/O update modes, and timer resolution vary by vendor and configuration; validate on the target hardware.

---

### Analysis Procedure

1. Define the cycle boundary event and what counts as one unit.
2. Instrument per-state durations and part-to-part cycle time, and classify machine status (running, starved, blocked, faulted, stopped).
3. Collect a baseline over multiple shifts and product variants; exclude disturbed cycles from cycle-time statistics.
4. Compute mean, standard deviation, min, max, and percentiles; build per-state duration tables.
5. Identify the critical path and the bottleneck station using utilization and blocked/starved data.
6. Compare $T_c$ and effective throughput to $T_{takt}$, and compute OEE.
7. Rank improvements by critical-path impact, then apply one change at a time.
8. Re-measure and confirm that the gain appears in the measured part-to-part time, not only in a single state.

**Conclusion**

Cycle time and throughput analysis connects the logical structure of a PLC state machine to measurable production output. Cycle time is built from process time, motion time, dwell, handshakes, controller latency, and waiting. Throughput follows from the cycle time but is reduced by bottlenecks, variability, stoppages, and quality losses. Reliable improvement depends on in-controller measurement, critical-path thinking, and verification against takt time and OEE.

**Related Topics**

- Sequential Function Chart (SFC) timing, step time variables, and simultaneous branches
- PLC scan time analysis, task configuration, and I/O update modes
- Motion profile design: trapezoidal, S-curve, and cam-based coordinated motion
- Bottleneck analysis and line balancing for multi-station machines
- Buffer sizing and accumulation conveyor control
- Stoppage analysis: minor stops, MTBF, MTTR, and automatic fault recovery
- Machine status models and OEE reporting (for example, ISA-95-style data exchange)
- Data logging, ring buffers, and publishing KPIs via OPC UA or MQTT
- Discrete-event simulation of sequential machines and lines
- Statistical process monitoring of cycle-time drift for predictive maintenance