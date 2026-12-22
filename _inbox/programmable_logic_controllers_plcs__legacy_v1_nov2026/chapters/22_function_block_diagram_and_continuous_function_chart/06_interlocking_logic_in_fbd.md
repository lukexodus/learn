## Interlocking Logic


### Definition and Purpose

An **interlock** is a logic condition that restricts, enables, or forces the state of a device or sequence so that equipment is not operated in a damaging, unsafe, or physically impossible way. An interlock may prevent an action (a start is blocked), force an action (a pump is tripped), or enforce an order (a downstream conveyor must run before an upstream conveyor).

**Function Block Diagram (FBD)** is an IEC 61131-3 graphical language in which blocks are placed in networks and connected by wires. Data flows from block outputs to block inputs, and a block executes only after the blocks that feed it. **Continuous Function Chart (CFC)** is a vendor extension of FBD-style programming, for example in CODESYS. It allows free block placement, user-editable execution order numbers, and feedback wires. FBD suits interlocking because Boolean blocks (AND, OR, NOT, latches, edge detectors, timers) map directly onto how interlocks are specified on cause-and-effect matrices and binary logic diagrams.

**Key Points**

- Interlocks protect equipment, product, and process. They are implemented in the PLC as logic that gates commands before they reach outputs.
- A PLC interlock is **not** automatically a safety function. Functions that protect people, or that reduce risk to a specified integrity level, require safety-rated hardware and logic designed to standards such as IEC 61508, IEC 61511, ISO 13849-1, or IEC 62061.
- Good interlock logic is deterministic, fail-safe in its signal polarity, latched where an operator must investigate, and documented in a form that can be tested.

---

### Terminology

| Term | Meaning | Effect when condition is lost |
| --- | --- | --- |
| **Start permissive** | Condition that must be true before a start is accepted | Start is rejected. A running device is not affected |
| **Run interlock** | Condition that must stay true while the device runs | Device is stopped, usually with a latched trip |
| **Trip** | Forced stop or forced safe state caused by an interlock | Output de-energized, trip latched, alarm raised |
| **Inhibit** | Prevents a command from being issued or a mode from being entered | Command is ignored |
| **Latch (seal-in)** | Logic that remembers a state after its cause disappears | State persists until an explicit reset |
| **Reset** | Operator or system action that clears a latched trip | Allowed only when the cause has cleared |
| **Bypass (override)** | Authorized, temporary disabling of an interlock | Interlock ignored until the bypass is removed or expires |
| **First-out** | Record of which interlock tripped first | Helps diagnose cascading trips |
| **Lockout** | Condition that prevents operation until maintenance or authorization is complete | Device cannot start in any mode |

---

### Classification of Interlocks

| Class | Purpose | Example |
| --- | --- | --- |
| Equipment protection | Prevent mechanical or electrical damage | Pump trips on low lube pressure |
| Process protection | Keep the process within limits | Close the inlet valve at tank high-high level |
| Sequence (ordering) | Enforce start/stop order | Start discharge conveyor before feed conveyor |
| Mutual exclusion | Prevent incompatible actions at the same time | Forward and reverse contactors never on together |
| Mode interlock | Restrict which command source is active | Remote start ignored while in local or maintenance mode |
| Material or product | Prevent cross-contamination | Valve to line B cannot open while line A is being cleaned |
| Personnel safety | Protect people | Guard door open stops the machine (safety-rated hardware) |

> Personnel-safety interlocks belong in a safety-rated controller or hardwired safety relay circuit. Standard-PLC FBD logic should not be the sole means of implementing them.

---

### FBD Building Blocks for Interlocks

| Block | Behavior | Typical interlock use |
| --- | --- | --- |
| AND | Output TRUE when all inputs TRUE | Collect permissives and run conditions |
| OR | Output TRUE when any input TRUE | Collect trip causes, combine stop sources |
| NOT (negation circle) | Inverts a signal | Convert healthy to fault |
| XOR | TRUE when inputs differ | Discrepancy detection, limit switch plausibility |
| RS (reset dominant) | Latch where reset overrides set | Run latch, trip latch |
| SR (set dominant) | Latch where set overrides reset | Alarm latch that must not be lost |
| R_TRIG / F_TRIG | One-scan pulse on rising or falling edge | Start command edge, alarm event capture |
| TON | On-delay timer | Debounce, feedback timeout, startup masking |
| TOF | Off-delay timer | Hold a state for a fixed time after the cause clears |
| Comparators (GT, GE, LT, LE) | Analog limit checks | Level or pressure trips |
| SEL / MUX | Select between signals | Mode-dependent command source |

**RS and SR latch equations** (the standard IEC 61131-3 block definitions):

$$Q1_k = \overline{R1}\cdot\left(S + Q1_{k-1}\right)\quad\text{(RS, reset dominant)}$$



$$Q1_k = S1 + \overline{R}\cdot Q1_{k-1}\quad\text{(SR, set dominant)}$$

Use **reset dominant** for run and trip latches so that a stop or an unhealthy interlock always wins over a simultaneous start.

---

### Design Principles

1. **Use healthy = TRUE polarity.** Wire protective devices (e-stop, overload, low-pressure switches) as normally-closed contacts. A healthy circuit then reads TRUE, and a broken wire, lost supply, or opened contact reads FALSE and trips the logic. This fails safe.
2. **Separate permissives from run interlocks.** Permissives gate the start only. Run interlocks gate the start and also stop the device while it runs.
3. **Make stop dominant.** Stop commands and lost interlocks must always override start commands in the same scan.
4. **Use an edge for start.** A rising-edge pulse prevents a stuck or held start input from restarting the device after a trip is reset.
5. **Latch trips.** A trip stays latched until the cause has cleared and an explicit reset is issued. Automatic restart after a trip should be avoided unless a risk assessment allows it.
6. **Evaluate bad signal quality as unhealthy.** For analog interlocks, an out-of-range or faulted transmitter must produce the same effect as the limit being exceeded.
7. **Debounce intentionally.** An on-delay timer filters noise, but it adds response time. The total delay must remain within the process safety time of the hazard it protects against.
8. **Control bypasses.** Bypass only interlocks that are allowed to be bypassed, require authorization, annunciate while active, and expire automatically.
9. **Keep interlock logic in the PLC, not the HMI.** The HMI requests actions. It never writes outputs directly or clears interlocks.
10. **Write each output from one place.** Multiple writers to a single output create order-dependent behavior.
11. **Define power-up state.** After a restart, outputs should be de-energized, trips cleared or restored according to a documented policy, and edge detectors initialized.
12. **Keep a cause-and-effect document.** Every interlock in the logic should trace to a documented cause, effect, reset rule, and bypass rule.

```mermaid
flowchart LR
    F["Field signals (NC contacts, transmitters)"] --> C["Signal conditioning (quality, filtering, debounce)"]
    C --> E["Interlock evaluation (permissives, run interlocks, trips)"]
    E --> L["Latching and first-out (trip, reset)"]
    M["Mode and command arbitration (auto, manual, local)"] --> A["Command gating (AND with interlock status)"]
    L --> A
    A --> O["Output image (contactor, valve solenoid)"]
    O --> D["Device feedback monitor (fail-to-start, fail-to-stop)"]
    D -->|"mismatch timeout"| L
    L --> H["HMI status and alarms"]
```

---

### Core FBD Patterns

#### Pattern 1: Start Permissive and Run Interlock (Motor)

The network below combines three run interlocks, a start permissive, a trip flag, a start edge, and a reset-dominant run latch.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" font-family="sans-serif" font-size="12">
<title>Motor Start and Run Interlock Network (svg_diagram)</title>
<text x="450" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Motor Start and Run Interlock Network (svg_diagram)</text>
<text x="185" y="74" text-anchor="end" fill="currentColor">ESTOP_OK</text>
<text x="185" y="99" text-anchor="end" fill="currentColor">OVLD_OK</text>
<text x="185" y="124" text-anchor="end" fill="currentColor">LEVEL_OK</text>
<line x1="188" y1="70" x2="200" y2="70" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowI)" />
<line x1="188" y1="95" x2="200" y2="95" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowI)" />
<line x1="188" y1="120" x2="200" y2="120" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowI)" />
<rect x="200" y="50" width="70" height="100" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="235" y="106" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">&amp;</text>
<text x="235" y="166" text-anchor="middle" font-size="11" fill="currentColor">RUN_OK</text>
<line x1="270" y1="95" x2="300" y2="95" stroke="currentColor" stroke-width="1.5" />
<circle cx="300" cy="95" r="3" fill="currentColor" />
<polyline points="300,95 300,70 420,70" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowI)" />
<text x="408" y="99" text-anchor="end" fill="currentColor">SUCT_OPEN</text>
<line x1="410" y1="95" x2="420" y2="95" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowI)" />
<text x="396" y="124" text-anchor="end" fill="currentColor">TRIPPED</text>
<line x1="400" y1="120" x2="412" y2="120" stroke="currentColor" stroke-width="1.5" />
<circle cx="416" cy="120" r="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="420" y="50" width="70" height="100" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="455" y="106" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">&amp;</text>
<text x="455" y="166" text-anchor="middle" font-size="11" fill="currentColor">START_OK</text>
<polyline points="490,95 510,95 510,180 400,180 400,215 420,215" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowI)" />
<text x="185" y="234" text-anchor="end" fill="currentColor">START_CMD</text>
<line x1="188" y1="230" x2="200" y2="230" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowI)" />
<rect x="200" y="205" width="70" height="50" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="235" y="234" text-anchor="middle" font-size="11" font-weight="bold" fill="currentColor">R_TRIG</text>
<text x="235" y="272" text-anchor="middle" font-size="11" fill="currentColor">START_PULSE</text>
<polyline points="270,230 340,230 340,245 420,245" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowI)" />
<rect x="420" y="200" width="70" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="455" y="236" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">&amp;</text>
<text x="455" y="276" text-anchor="middle" font-size="11" fill="currentColor">SET_REQ</text>
<polyline points="490,230 545,230 545,220 600,220" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowI)" />
<text x="408" y="329" text-anchor="end" fill="currentColor">STOP_CMD</text>
<line x1="410" y1="325" x2="420" y2="325" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowI)" />
<polyline points="300,95 300,355 412,355" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="416" cy="355" r="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="420" y="310" width="70" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="455" y="346" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">≥1</text>
<text x="455" y="386" text-anchor="middle" font-size="11" fill="currentColor">RESET_REQ</text>
<polyline points="490,340 545,340 545,260 600,260" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowI)" />
<rect x="600" y="200" width="90" height="80" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="645" y="245" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">RS</text>
<text x="606" y="224" font-size="11" fill="currentColor">S</text>
<text x="606" y="264" font-size="11" fill="currentColor">R1</text>
<text x="684" y="224" text-anchor="end" font-size="11" fill="currentColor">Q1</text>
<text x="645" y="298" text-anchor="middle" font-size="11" fill="currentColor">reset dominant</text>
<line x1="690" y1="220" x2="750" y2="220" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowI)" />
<text x="756" y="224" fill="currentColor">RUN_CMD</text>
<text x="20" y="408" font-size="11" fill="currentColor">All permissive and interlock inputs use healthy = TRUE polarity (normally-closed field wiring). TRIPPED comes from a separate trip-latch network.</text>
<text x="20" y="424" font-size="11" fill="currentColor">A dot marks a connection. Wires that cross without a dot are not connected. Circles on inputs are negations.</text>
</svg>

**Logic equations**

```plaintext
RUN_OK      = ESTOP_OK AND OVLD_OK AND LEVEL_OK
START_OK    = RUN_OK AND SUCT_OPEN AND NOT TRIPPED
START_PULSE = R_TRIG(START_CMD)
SET_REQ     = START_PULSE AND START_OK
RESET_REQ   = STOP_CMD OR NOT RUN_OK
RUN_CMD     = RS(S := SET_REQ, R1 := RESET_REQ)
```

**Key Points**

- Losing `SUCT_OPEN` blocks a start but does not stop a running motor, because it is a permissive only.
- Losing any of `ESTOP_OK`, `OVLD_OK`, or `LEVEL_OK` clears `RUN_CMD` in the same scan.
- Because the latch is reset dominant and the start is an edge, a held start button cannot restart the motor after a trip.

#### Pattern 2: Trip Latch with Reset

The trip latch records that a run interlock was lost while the device was running.

```plaintext
TRIP_SET   = (NOT RUN_OK) AND RUN_CMD_PREVIOUS_SCAN
TRIP_RESET = RESET_CMD AND RUN_OK
TRIPPED    = RS(S := TRIP_SET, R1 := TRIP_RESET)
```

The trip clears only when the operator presses reset **and** all run interlocks are healthy again. If the device is already stopped, a lost interlock blocks the next start through `START_OK` but is not counted as a trip.

#### Pattern 3: Mutual Exclusion (Forward/Reverse)

```plaintext
FWD_OUT = FWD_REQ AND NOT REV_REQ AND NOT REV_RUN_FB AND CHANGEOVER_OK AND RUN_OK
REV_OUT = REV_REQ AND NOT FWD_REQ AND NOT FWD_RUN_FB AND CHANGEOVER_OK AND RUN_OK
CHANGEOVER_OK = TON(IN := NOT FWD_RUN_FB AND NOT REV_RUN_FB, PT := T#2s).Q
```

| FWD_REQ | REV_REQ | FWD_OUT | REV_OUT |
| --- | --- | --- | --- |
| 0 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 |
| 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 |

When both directions are requested at once, neither output energizes. The changeover timer lets the drive coast down before the opposite direction is allowed. Software logic alone is not sufficient for reversing contactors. A hardwired electrical interlock, such as a normally-closed auxiliary contact of each contactor in series with the other contactor's coil, is the standard second layer.

#### Pattern 4: Valve Command with Travel Monitoring

For a valve with open and closed limit switches (`ZSO`, `ZSC`):

```plaintext
OPEN_OUT  = OPEN_REQ AND NOT CLOSE_REQ AND NOT CLOSE_ILK AND NOT TRIPPED
CLOSE_OUT = CLOSE_REQ OR CLOSE_ILK OR TRIPPED          (close dominant)
TRAVEL_FAIL_OPEN  = TON(IN := OPEN_OUT AND NOT ZSO, PT := travel_time + margin).Q
TRAVEL_FAIL_CLOSE = TON(IN := CLOSE_OUT AND NOT ZSC, PT := travel_time + margin).Q
LIMIT_FAULT = ZSO AND ZSC                              (both limits TRUE is implausible)
```

Here the **safe action is closing**, so close takes priority. For a valve whose safe position is open (for example a relief or cooling line), the priority is reversed. The safe state follows from the process hazard analysis, not from convention.

#### Pattern 5: Sequence Interlock (Conveyor Line)

Conveyor C1 feeds C2. The rules are: start C2 first, then C1, stop C1 first, and trip C1 if C2 stops.

```plaintext
C2_START_OK = C2_LOCAL_OK AND NOT C2_TRIPPED
C1_START_OK = C1_LOCAL_OK AND NOT C1_TRIPPED AND C2_RUN_FB
C1_RUN_OK   = C1_LOCAL_OK AND C2_RUN_FB
```

Including `C2_RUN_FB` in `C1_RUN_OK` makes a downstream stop a run interlock for the upstream conveyor, so material cannot pile up on a stopped belt.

#### Pattern 6: Two-Out-of-Three Voting

Three redundant transmitters or switches reduce both spurious trips and missed trips. With trip signals $T_1, T_2, T_3$ (TRUE when a channel demands a trip):

$$\text{TRIP} = T_1 T_2 + T_2 T_3 + T_1 T_3$$

| T1 | T2 | T3 | TRIP |
| --- | --- | --- | --- |
| 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 0 |
| 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 |

Add a **discrepancy alarm** when channels disagree for longer than a set time, for example the OR of XOR comparisons of the pairs followed by a TON. A single faulty channel then raises a maintenance alarm without tripping the process. Voting in standard PLC logic improves availability but does not by itself make a function safety-rated.

#### Pattern 7: Analog Limit Interlock with Hysteresis and Delay

A level high-high trip should latch, require recovery below a hysteresis band, and treat a bad signal as a trip.

```plaintext
COND   = (PV >= HH_LIMIT) OR PV_BAD
TRIP   = RS(S := TON(IN := COND, PT := DELAY).Q,
            R1 := RESET_CMD AND NOT PV_BAD AND (PV < HH_LIMIT - HYST))
```

**Example: Reference function block**

```iecst
FUNCTION_BLOCK FB_HighTrip
VAR_INPUT
    PV        : REAL;
    PV_BAD    : BOOL;
    LIMIT     : REAL;
    HYST      : REAL := 1.0;
    DELAY     : TIME := T#2s;
    RESET_CMD : BOOL;
END_VAR
VAR_OUTPUT
    TRIP : BOOL;
    OK   : BOOL;
END_VAR
VAR
    tonHi : TON;
    rsT   : RS;
    cond  : BOOL;
END_VAR

cond := (PV >= LIMIT) OR PV_BAD;
tonHi(IN := cond, PT := DELAY);

rsT(SET    := tonHi.Q,
    RESET1 := RESET_CMD AND NOT PV_BAD AND (PV < (LIMIT - HYST)));

TRIP := rsT.Q1;
OK   := NOT rsT.Q1;
END_FUNCTION_BLOCK
```

The delay trades noise immunity for response time. It must be chosen against the rate at which the process variable can reach a damaging value.

#### Pattern 8: Bypass with Authorization and Expiry

```plaintext
BYP_ACTIVE = RS(S := BYP_REQ AND BYP_AUTHORIZED AND BYP_ALLOWED,
                R1 := BYP_CANCEL OR TON(IN := BYP_ACTIVE, PT := BYP_MAX_TIME).Q)
ILK_EFFECTIVE = ILK_RAW OR BYP_ACTIVE
```

| Bypass rule | Reason |
| --- | --- |
| Only interlocks flagged "bypass allowed" in the design can be bypassed | Prevents bypassing protections that must never be defeated |
| Require an authorization (key switch, access level) | Prevents casual defeat |
| Alarm while active and show on the HMI | Makes the reduced protection visible |
| Auto-expire after a maximum time | Prevents bypasses that are forgotten |
| Log activation, user, and duration | Supports audit and review |

#### Pattern 9: Mode Interlock and Command Arbitration

Allow only one command source at a time. With one-hot mode bits `AUTO`, `MAN`, `LOCAL`, `MAINT`:

```plaintext
MODE_VALID = exactly one of (AUTO, MAN, LOCAL, MAINT) is TRUE
CMD        = MODE_VALID AND ( (AUTO AND AUTO_CMD) OR (MAN AND MAN_CMD) OR (LOCAL AND LOCAL_CMD) )
MAINT      = lockout: CMD forced FALSE, start inhibited
```

If the mode bits are inconsistent, no command source is accepted. This is safer than a priority order that silently picks one.

#### Pattern 10: Feedback Monitoring (Fail-to-Start, Fail-to-Stop)

```plaintext
FAIL_TO_RUN  = TON(IN := RUN_CMD AND NOT RUN_FB, PT := T#3s).Q
FAIL_TO_STOP = TON(IN := NOT RUN_CMD AND RUN_FB, PT := T#3s).Q
```

Fail-to-run catches a tripped breaker, failed contactor, or a lost feedback wire. Fail-to-stop catches a welded contactor. Fail-to-run normally contributes to the trip latch. Fail-to-stop is annunciated, since de-energizing the output has already been tried.

---

### Equipment State Behavior

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Starting : Start edge and all permissives healthy
    Starting --> Running : Run feedback within timeout
    Starting --> Tripped : Feedback timeout
    Running --> Stopped : Stop command
    Running --> Tripped : Run interlock lost
    Tripped --> Stopped : Reset and run interlocks healthy
    Stopped --> Stopped : Start edge rejected (permissive missing)
```

---

### Execution Order and Scan Behavior

| Topic | Behavior and guidance |
| --- | --- |
| Data-flow order | An FBD block executes after the blocks feeding its inputs, so interlock results are current when they gate commands. In CFC the engineer can set the execution order explicitly, and it should follow the order interlock evaluation, latches, command gating, outputs |
| Feedback wires | A value wired from a later block back to an earlier one is read from the previous scan. This one-scan delay is acceptable for trip latches that read the previous `RUN_CMD`, but it should be deliberate and documented |
| Single scan resolution | Events within one scan cannot be ordered. "First-out" logic can only identify which interlock was lost first at scan resolution, and ties are broken by a fixed priority |
| Edge detectors | `R_TRIG` and `F_TRIG` must execute every scan. If the block is skipped by a conditional jump, the edge is missed or fires late |
| Timers | `TON` accuracy depends on the task cycle and on the timer being called every scan. Keep interlock logic in a task with a defined period |
| Output writing | Write each physical output once, at the end of the program, from the gated command signal |
| Power-up | Latches start FALSE unless retentive. Decide deliberately whether trips and run states are retentive, and avoid automatic restart of motors after power restoration unless the risk assessment allows it |
| Forcing | Forced inputs bypass the logic's assumptions about signal polarity. Treat any active force on an interlock input as an interlock bypass |

Behavior of latches, edge blocks, and timers is defined by IEC 61131-3, but initialization, retention, and scan details vary by platform, so confirm them in the controller documentation.

---

### Reference Implementation in Structured Text

The block below implements the same logic as the Pattern 1, 2, and 10 FBD networks. It is a teaching implementation. Production libraries add alarm handling, quality propagation, parameter validation, and diagnostics, and behavior may vary by platform.

**Example: Motor interlock function block**

```iecst
FUNCTION_BLOCK FB_MotorInterlock
VAR_INPUT
    START_CMD      : BOOL;            // start request (level from HMI or sequence)
    STOP_CMD       : BOOL;            // TRUE = stop requested
    RESET_CMD      : BOOL;            // trip reset request
    PERM_SUCT_OPEN : BOOL;            // start permissive, healthy = TRUE
    PERM_LUBE_OK   : BOOL;            // start permissive, healthy = TRUE
    ILK_ESTOP_OK   : BOOL;            // run interlock, healthy = TRUE
    ILK_OVLD_OK    : BOOL;            // run interlock, healthy = TRUE
    ILK_LEVEL_OK   : BOOL;            // run interlock, healthy = TRUE
    BYPASS_LEVEL   : BOOL;            // authorized, time-limited bypass of level interlock only
    RUN_FB         : BOOL;            // contactor auxiliary feedback
    FB_TIMEOUT     : TIME := T#3s;
END_VAR
VAR_OUTPUT
    RUN_CMD      : BOOL;
    START_OK     : BOOL;
    RUN_OK       : BOOL;
    TRIPPED      : BOOL;
    FB_FAIL_RUN  : BOOL;
    FB_FAIL_STOP : BOOL;
    FIRST_OUT    : INT;               // 0 none, 1 e-stop, 2 overload, 3 level, 4 feedback
END_VAR
VAR
    rtStart     : R_TRIG;
    rsRun       : RS;
    rsTrip      : RS;
    tonRun      : TON;
    tonStop     : TON;
    levelEff    : BOOL;
    trippedPrev : BOOL;
END_VAR

// 1. Evaluate run interlocks (healthy = TRUE)
levelEff := ILK_LEVEL_OK OR BYPASS_LEVEL;
RUN_OK   := ILK_ESTOP_OK AND ILK_OVLD_OK AND levelEff;

// 2. Feedback monitors (rsRun.Q1 still holds the previous-scan value here)
tonRun(IN := rsRun.Q1 AND NOT RUN_FB, PT := FB_TIMEOUT);
FB_FAIL_RUN := tonRun.Q;

// 3. Trip latch: reset dominant, reset only when interlocks are healthy
rsTrip(SET    := (NOT RUN_OK AND rsRun.Q1) OR FB_FAIL_RUN,
       RESET1 := RESET_CMD AND RUN_OK);
TRIPPED := rsTrip.Q1;

// 4. First-out capture on the scan where the trip is set, cleared on reset
IF TRIPPED AND NOT trippedPrev THEN
    IF NOT ILK_ESTOP_OK THEN
        FIRST_OUT := 1;
    ELSIF NOT ILK_OVLD_OK THEN
        FIRST_OUT := 2;
    ELSIF NOT levelEff THEN
        FIRST_OUT := 3;
    ELSIF FB_FAIL_RUN THEN
        FIRST_OUT := 4;
    END_IF
ELSIF NOT TRIPPED AND trippedPrev THEN
    FIRST_OUT := 0;
END_IF
trippedPrev := TRIPPED;

// 5. Start permissive
START_OK := PERM_SUCT_OPEN AND PERM_LUBE_OK AND RUN_OK AND NOT TRIPPED;

// 6. Run latch: start on edge only, stop dominant
rtStart(CLK := START_CMD);
rsRun(SET    := rtStart.Q AND START_OK AND NOT STOP_CMD,
      RESET1 := STOP_CMD OR NOT RUN_OK OR TRIPPED);
RUN_CMD := rsRun.Q1;

// 7. Fail-to-stop monitor (annunciation only)
tonStop(IN := NOT RUN_CMD AND RUN_FB, PT := FB_TIMEOUT);
FB_FAIL_STOP := tonStop.Q;
END_FUNCTION_BLOCK
```

**Example: Using the block in a program**

```iecst
PROGRAM PRG_Pump01
VAR
    xEstopNC    : BOOL;   // normally-closed e-stop contact, TRUE = healthy
    xOverloadNC : BOOL;   // normally-closed overload contact, TRUE = healthy
    xLevelOK    : BOOL;   // level switch, TRUE = level adequate
    xSuctOpen   : BOOL;
    xLubeOK     : BOOL;
    xAux        : BOOL;   // contactor auxiliary feedback
    xContactor  : BOOL;   // physical output
    xStartHmi   : BOOL;
    xStopHmi    : BOOL;
    xResetHmi   : BOOL;
    xBypassLvl  : BOOL;
    fbPump      : FB_MotorInterlock;
END_VAR

// Called from a fixed-period cyclic task
fbPump(START_CMD      := xStartHmi,
       STOP_CMD       := xStopHmi,
       RESET_CMD      := xResetHmi,
       PERM_SUCT_OPEN := xSuctOpen,
       PERM_LUBE_OK   := xLubeOK,
       ILK_ESTOP_OK   := xEstopNC,
       ILK_OVLD_OK    := xOverloadNC,
       ILK_LEVEL_OK   := xLevelOK,
       BYPASS_LEVEL   := xBypassLvl,
       RUN_FB         := xAux);

xContactor := fbPump.RUN_CMD;
END_PROGRAM
```

**Example: Scan-by-scan behavior (hand-calculated)**

Assumptions: all permissives healthy, no bypass, the contactor feedback follows `RUN_CMD` within the timeout, and `START_CMD` is a button level.

| Scan | START_CMD | OVLD_OK | RESET_CMD | RUN_OK | TRIPPED | RUN_CMD | Note |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 1 (rising) | 1 | 0 | 1 | 0 | 1 | Start pulse accepted |
| 2 | 1 (held) | 1 | 0 | 1 | 0 | 1 | No new pulse, run latch holds |
| 3 | 0 | 0 | 0 | 0 | 1 | 0 | Overload lost, stop and trip latched in the same scan |
| 4 | 1 (rising) | 1 | 0 | 1 | 1 | 0 | Start rejected because the trip is still latched |
| 5 | 0 | 1 | 1 | 1 | 0 | 0 | Reset accepted, interlocks healthy |
| 6 | 1 (rising) | 1 | 0 | 1 | 0 | 1 | New start accepted |

**Output**

At scan 3 the trip latch uses the previous-scan value of `rsRun.Q1` (TRUE), so the trip is set in the same scan that the interlock is lost. `FIRST_OUT` is set to 2 (overload) and cleared at scan 5.

---

### Interlock Documentation

Every implemented interlock should trace to a documented list and a cause-and-effect matrix.

**Example: Interlock list entry format**

| ID | Cause | Effect | Type | Delay | Reset | Bypass allowed |
| --- | --- | --- | --- | --- | --- | --- |
| ILK-101 | Pump P-101 overload trip | Stop P-101 | Run interlock, latched | None | Manual, after cause cleared | No |
| ILK-102 | Tank T-101 level low-low | Stop P-101 | Run interlock, latched | 2 s | Manual, level above low limit | Yes, authorized and time-limited |
| ILK-103 | Suction valve XV-100 not open | Block P-101 start | Start permissive | None | Automatic | No |
| ILK-104 | Tank T-101 level high-high | Close inlet XV-101 | Process trip, latched | 2 s | Manual, level below high-high minus hysteresis | No |

**Example: Cause-and-effect matrix**

| Cause | Stop P-101 | Close XV-101 | Block P-101 start | Alarm |
| --- | --- | --- | --- | --- |
| E-stop circuit open | X | X | X | Critical |
| P-101 overload | X |  | X | High |
| T-101 level low-low | X |  | X | High |
| T-101 level high-high |  | X |  | High |
| XV-100 not open |  |  | X | Advisory |

---

### Diagnostics and HMI

- Expose **why a start is blocked**. Present each permissive and run interlock as an individual status bit or tag so the HMI can list the unmet conditions rather than showing only "start inhibited."
- Pack interlock status into a word or structure that includes `RUN_OK`, `START_OK`, `TRIPPED`, bypass active, feedback fault, and the first-out code.
- Show **bypass active** prominently, with the elapsed time and the authorizing user.
- Distinguish **tripped** (latched, needs reset) from **inhibited** (blocked, clears by itself) in the display and in the alarm text.
- Alarm priorities and rationalization follow alarm management practice, for example ISA-18.2 and IEC 62682.

---

### Testing and Commissioning

1. **Review polarity.** Confirm each field input reads TRUE when healthy, and that a lifted wire produces a trip or a blocked start.
2. **Test each interlock individually.** Remove one condition at a time and verify the effect (blocked start, stop, trip) against the cause-and-effect matrix.
3. **Test combinations.** Remove two or more conditions in the same scan and verify stop dominance and first-out behavior.
4. **Test latching.** Verify that a trip persists after the cause clears, that reset is rejected while the cause persists, and that a held start does not restart the device after reset.
5. **Test wire breaks and signal faults.** Disconnect analog and digital inputs and confirm fail-safe behavior.
6. **Test feedback monitors.** Simulate a missing feedback and a stuck-on feedback and confirm the timeouts and alarms.
7. **Test power cycling.** Remove and restore controller power with the device running, tripped, and stopped, and compare the results to the documented restart policy.
8. **Test bypass.** Verify authorization, annunciation, expiry, and removal.
9. **Audit forces.** Confirm no forces remain on interlock inputs or outputs after testing.
10. **Record results.** Keep a signed test record tied to the interlock list and the logic version.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Normally-open field wiring for protective devices | A broken wire reads as healthy | Use normally-closed wiring with healthy = TRUE |
| Level-triggered start with no edge detection | Held start restarts the device after reset | Use `R_TRIG` on the start command |
| Set-dominant latch for a run or trip function | Start overrides a stop or interlock loss | Use a reset-dominant latch |
| Trip not latched | Device restarts when the cause clears | Latch the trip and require reset |
| Reset allowed while the cause is present | Immediate re-trip or unsafe restart | Gate reset with the interlocks being healthy |
| Interlock logic in the HMI | HMI failure or write defeats protection | Keep logic in the PLC and let the HMI only request |
| Multiple writers to one output | Order-dependent behavior | Write each output once from the gated command |
| Bad analog quality ignored | Trip never occurs on transmitter failure | Treat bad quality as unhealthy |
| Excessive debounce delay | Trip arrives after the hazard has developed | Check delays against process safety time |
| Permanent or unmanaged bypass | Protection silently lost | Authorization, annunciation, and automatic expiry |
| Software-only reversing interlock | Both contactors can close on a logic fault | Add hardwired contactor interlocks |
| Feedback wire to an earlier block unintentionally | One-scan delay causes a race | Make the delay explicit or reorder the network |

---

### Vendor Considerations

Block names and details vary by platform and version, so verify them against the manufacturer's documentation.

| Aspect | Siemens (TIA Portal) | Rockwell (Logix) | CODESYS |
| --- | --- | --- | --- |
| Boolean blocks | `&` and `>=1` boxes with negation | `BAND`, `BOR`, `BXOR`, `BNOT` | `AND`, `OR`, `XOR`, `NOT` |
| Latches | `SR` and `RS` flip-flops | `SETD` (set dominant), `RESD` (reset dominant) | `SR`, `RS` |
| Edge detection | `R_TRIG`, `F_TRIG` or edge contacts | One-shot blocks such as `OSRI` and `OSFI` | `R_TRIG`, `F_TRIG` |
| Timers | `TON`, `TOF` | Reset-style timer blocks such as `TONR` | `TON`, `TOF` |
| Execution order | Left to right, top to bottom by network | Determined by wiring, with a one-scan delay on backward wires | CFC allows explicit order numbers |

---

### Standards and Related Frameworks

- **IEC 61131-3** defines the FBD language and the standard blocks (`RS`, `SR`, `R_TRIG`, `F_TRIG`, `TON`, `TOF`) used in interlock logic.
- **IEC 61508 and IEC 61511 / ISA-84** govern functional safety and safety instrumented systems for the process industry. Interlocks that carry a risk-reduction claim fall under these.
- **ISO 13849-1 and IEC 62061** govern safety-related control systems for machinery.
- **IEC 60204-1 and NFPA 79** cover the electrical equipment of machines, including emergency stop and stop categories.
- **ISA-5.2** defines binary logic diagrams for process operations, which are commonly used to specify interlocks before they are programmed.
- **ISA-18.2 and IEC 62682** cover alarm management, which applies to interlock and trip annunciation.

**Conclusion**

Interlocking logic in FBD is built from a small set of blocks: AND/OR gates for conditions, RS latches for run and trip memory, edge detectors for start commands, and timers for debounce and feedback supervision. Reliable interlocks depend on fail-safe signal polarity, a clear separation between permissives and run interlocks, stop-dominant latching, controlled bypasses, and deterministic scan behavior. They also depend on documentation and testing that trace every interlock from its cause to its effect. Software interlocks protect equipment and process, but any function that protects people or claims a safety integrity level must be implemented in safety-rated hardware and logic per the applicable standards.

**Related Topics**

- Safety PLC programming and safety function blocks (PLCopen Safety)
- Cause-and-effect matrices and binary logic diagram (ISA-5.2) development
- Sequential interlocks in Sequential Function Chart (SFC) step transitions
- Alarm management and rationalization (ISA-18.2 / IEC 62682)
- Emergency stop circuits and stop categories (IEC 60204-1)
- Equipment module and control module design with built-in interlocks
- Bypass management and management-of-change procedures
- Redundant sensing and voting architectures (1oo2, 2oo3)
- Motor control center integration and contactor feedback wiring
- Interlock simulation and automated logic testing
- Cybersecurity and access control for bypass and force operations