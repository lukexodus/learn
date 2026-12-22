## State Machine and Sequencer Design Patterns


### Introduction and Scope

A **state machine** describes a system as a finite set of discrete states, plus the events and conditions that move it from one state to another. A **sequencer** is a closely related construct that drives a process through an ordered list of steps toward a goal, such as fill, mix, then drain. In Cyber-Physical Systems (CPS) and Industry 4.0 plants, these constructs form the discrete-event layer of control. They sit above continuous regulation (PID loops, motion profiles) and below supervisory systems (MES, SCADA, digital twins).

Two concepts are used throughout:

- **Scan cycle:** A PLC repeatedly latches inputs into an input image, executes the user program, and writes an output image to field I/O. Program logic sees a consistent snapshot of inputs during one scan.
- **IEC 61131-3 languages:** Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Sequential Function Chart (SFC), and the deprecated Instruction List (IL). ST provides `CASE` and enumerations, and SFC provides native step and transition semantics.

This reference covers the following design patterns:

| Pattern | Core idea | Typical use |
| --- | --- | --- |
| Enumerated CASE state machine | One state variable plus transition and output blocks | Station and equipment control |
| Transition table | State behavior held as data | Configurable or generated logic |
| Step sequencer | Integer step counter | Linear batch or assembly sequences |
| SFC and Grafcet | Token-based steps and transitions | Concurrency, commissioning visibility |
| Hierarchical state machine and PackML | Superstates, modes, standard state model | Packaging and machine-level control |
| Parallel regions and handshakes | Concurrent machines synchronized by flags | Multi-module cells |
| Object-oriented State pattern | One function block per state, behind an interface | Large, reusable, testable machines |

**Key Points**

- A state machine fixes *what the system can do now*. A sequencer fixes *what happens next*. Real machines usually need both: a state machine for modes and faults, and sequencers inside the active states.
- The PLC scan cycle shapes every pattern here. Transition timing, event capture, and output assignment all depend on it.
- Behavioral details (SFC evaluation order, enumeration support, initializer syntax, interface semantics) vary by vendor, version, and runtime. Verify them for the exact platform in use.

---

### Formal Foundations

#### Finite State Machine Definition

A deterministic finite state machine is a tuple:

$$M = (S, I, O, \delta, \lambda, s_0)$$

where $S$ is the finite set of states, $I$ the set of inputs (events and conditions), $O$ the set of outputs, $\delta$ the transition function, $\lambda$ the output function, and $s_0 \in S$ the initial state. The transition function is:

$$\delta : S \times I \rightarrow S$$

The two classical output models are:

$$\text{Moore: } \lambda : S \rightarrow O \qquad\qquad \text{Mealy: } \lambda : S \times I \rightarrow O$$

| Aspect | Moore outputs | Mealy outputs |
| --- | --- | --- |
| Output depends on | Current state only | Current state and current inputs |
| Glitch exposure | Low, since outputs change only when state changes | Higher, since outputs can follow input noise within a scan |
| State count | Usually more states | Usually fewer states |
| PLC recommendation | Default choice | Use only where a transition must trigger a one-shot action |

#### Required Properties

- **Determinism:** For any state and input combination, at most one transition fires. If guards can overlap, assign explicit priorities.
- **Completeness:** Every state defines behavior for every input combination. In practice, "no transition means stay" is acceptable if intentional.
- **Reachability:** Every state can be reached from $s_0$. Unreachable states are dead code or design errors.
- **Absence of deadlock:** Every state either has an exit path or is an intentional terminal or wait state. Timeouts typically provide exits from states waiting on physical events.
- **Safe-state reachability:** From every state, a path exists to a defined safe state (Faulted, Stopped, or Aborted).

#### State Encoding Options

| Encoding | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Enumeration | Named values of an `ENUM` type | Readable, compiler-checked | Not available on every platform, and online-change behavior is vendor-specific |
| Integer with named constants | `INT` or `DINT` with constants | Universal, easy to expose over OPC UA | No compiler protection against illegal values |
| One-hot booleans | One flag per state, as in SFC | Natural for concurrency | Illegal multi-flag combinations are possible |
| Bit-field | Packed bits | Compact | Poor readability |

#### State Explosion and Hierarchy

If a machine contains independent subsystems with $m_1, m_2, \ldots, m_n$ states each, a flat model needs the product of states, while concurrent regions need only the sum:

$$|S_{flat}| = \prod_{i=1}^{n} m_i \qquad\qquad |S_{regions}| = \sum_{i=1}^{n} m_i$$

**Example**: Three subsystems with 5, 4, and 6 states give $5 \cdot 4 \cdot 6 = 120$ flat states, versus $5 + 4 + 6 = 15$ states across independent regions. Hierarchy and concurrency are the main defenses against state explosion.

#### Discrete States and Continuous Control

In CPS, the discrete state $q$ typically selects the continuous control law. For a heating process with states Heatup, Regulate, and Cooldown:

$$u(t) =
\begin{cases}
u_{max} & q = \text{Heatup} \\
K_p\,e(t) + K_i \displaystyle\int_{t_k}^{t} e(\tau)\,d\tau & q = \text{Regulate} \\
0 & q = \text{Cooldown}
\end{cases}$$

Switching laws can cause output jumps. A common remedy is **bumpless transfer**: on entry to Regulate at time $t_k$, preload the integral term so the output is continuous:

$$I(t_k^{+}) = u(t_k^{-}) - K_p\,e(t_k)$$

**Example**

```pascal
// Executed only on the first scan after entering Regulate
IF xEntry AND eState = E_HeatState.Regulate THEN
    rIntegral := rLastOutput - rKp * rError;   // bumpless transfer
END_IF
```

---

### Scan-Cycle Execution Semantics

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 270" role="img" font-family="Arial, Helvetica, sans-serif">
<title>State Machine Scan Cycle Execution Model (svg_diagram)</title>
<rect x="0" y="0" width="900" height="270" fill="#ffffff" stroke="#cccccc" />
<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">State Machine Scan Cycle Execution Model (svg_diagram)</text>
<rect x="10" y="55" width="130" height="95" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="75" y="78" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">1. Read Inputs</text>
<text x="75" y="100" text-anchor="middle" font-size="11" fill="#111111">Latch input image</text>
<text x="75" y="116" text-anchor="middle" font-size="11" fill="#111111">Sensors, commands</text>
<text x="75" y="132" text-anchor="middle" font-size="11" fill="#111111">Network data</text>
<rect x="160" y="55" width="130" height="95" rx="6" fill="#e6f4f2" stroke="#0f766e" />
<text x="225" y="78" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">2. Pre-process</text>
<text x="225" y="100" text-anchor="middle" font-size="11" fill="#111111">Edge detection</text>
<text x="225" y="116" text-anchor="middle" font-size="11" fill="#111111">Entry flag</text>
<text x="225" y="132" text-anchor="middle" font-size="11" fill="#111111">State timers</text>
<rect x="310" y="55" width="130" height="95" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="375" y="78" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">3. Evaluate</text>
<text x="375" y="100" text-anchor="middle" font-size="11" fill="#111111">Global guards first</text>
<text x="375" y="116" text-anchor="middle" font-size="11" fill="#111111">Then state guards</text>
<text x="375" y="132" text-anchor="middle" font-size="11" fill="#111111">Writes Next only</text>
<rect x="460" y="55" width="130" height="95" rx="6" fill="#e6f4f2" stroke="#0f766e" />
<text x="525" y="78" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">4. Commit</text>
<text x="525" y="100" text-anchor="middle" font-size="11" fill="#111111">State := Next</text>
<text x="525" y="116" text-anchor="middle" font-size="11" fill="#111111">Single writer</text>
<text x="525" y="132" text-anchor="middle" font-size="11" fill="#111111">Log transition</text>
<rect x="610" y="55" width="130" height="95" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="675" y="78" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">5. State Actions</text>
<text x="675" y="100" text-anchor="middle" font-size="11" fill="#111111">Outputs from state</text>
<text x="675" y="116" text-anchor="middle" font-size="11" fill="#111111">Entry actions</text>
<text x="675" y="132" text-anchor="middle" font-size="11" fill="#111111">Do actions</text>
<rect x="760" y="55" width="130" height="95" rx="6" fill="#e6f4f2" stroke="#0f766e" />
<text x="825" y="78" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">6. Write Outputs</text>
<text x="825" y="100" text-anchor="middle" font-size="11" fill="#111111">Latch output image</text>
<text x="825" y="116" text-anchor="middle" font-size="11" fill="#111111">Field I/O update</text>
<text x="825" y="132" text-anchor="middle" font-size="11" fill="#111111">Fieldbus exchange</text>
<line x1="142" y1="102" x2="158" y2="102" stroke="#374151" stroke-width="1.5" marker-end="url(#arrowScan)" />
<line x1="292" y1="102" x2="308" y2="102" stroke="#374151" stroke-width="1.5" marker-end="url(#arrowScan)" />
<line x1="442" y1="102" x2="458" y2="102" stroke="#374151" stroke-width="1.5" marker-end="url(#arrowScan)" />
<line x1="592" y1="102" x2="608" y2="102" stroke="#374151" stroke-width="1.5" marker-end="url(#arrowScan)" />
<line x1="742" y1="102" x2="758" y2="102" stroke="#374151" stroke-width="1.5" marker-end="url(#arrowScan)" />
<path d="M 825 152 L 825 195 L 75 195 L 75 153" fill="none" stroke="#374151" stroke-width="1.5" marker-end="url(#arrowScan)" />
<text x="450" y="216" text-anchor="middle" font-size="11" fill="#333333">Next scan: the state variable persists in static memory (retentive only if power-cycle resume is intended)</text>
<text x="450" y="238" text-anchor="middle" font-size="11" fill="#333333">Typical rule: at most one state change per scan, unless a bounded run-to-completion loop is used</text>
</svg>

#### Execution Rules

1. **Single writer.** Exactly one code location assigns the state variable. All other logic writes a *proposed* next state or raises a request flag.
2. **Snapshot semantics.** Evaluate all transitions against the state and inputs as they were at the start of the scan. This prevents a state from being "skipped" because a later statement sees the already-updated state.
3. **Mutually exclusive evaluation.** Use `CASE` or `IF ... ELSIF` chains per state so only one transition per state fires per scan. Independent sequential `IF` statements that each assign the state are a classic source of skipped states.
4. **Outputs from state.** Decode outputs in one block from the committed state (Moore). Assigning outputs inside transition logic leaves outputs latched when the state exits, unless every exit path clears them.
5. **Event latching.** An input pulse shorter than one scan can be lost. Latch short events in hardware or an interrupt task, or in an event flag cleared only when consumed.
6. **Entry detection.** Compare the state to the previous scan's state to produce a one-scan `xEntry` flag. Use it for entry actions and timer restarts.

#### Timing Analysis

If each transition fires one scan after its condition becomes true, a linear chain of $N$ states whose conditions are already satisfied needs at least:

$$T_{seq,min} = N \cdot T_{scan}$$

A bounded run-to-completion loop that evaluates up to $K$ transitions per scan reduces this to $\lceil N/K \rceil \cdot T_{scan}$, at the cost of a longer worst-case scan.

For scan-based I/O, an input change reaches an output through $n$ sequential transitions in at most:

$$T_{resp,max} \approx (n+1)\,T_{scan} + T_{filter} + T_{out}$$

where $T_{filter}$ is the input filter delay and $T_{out}$ is the output module and actuator delay. This is a simplified model. Immediate-I/O instructions, isochronous modes, and interrupt tasks change the result.

**Example**: With $T_{scan} = 8\ \text{ms}$, $n = 3$, $T_{filter} = 2\ \text{ms}$, and $T_{out} = 1\ \text{ms}$:

$$T_{resp,max} \approx (3+1)(8) + 2 + 1 = 35\ \text{ms}$$

A state timeout should cover the worst-case nominal duration of the physical action plus margin:

$$T_{to} = T_{nom,max}\,(1 + m) + 2\,T_{scan}$$

where $m$ is a margin fraction.

**Example**: For a clamp with $T_{nom,max} = 1.2\ \text{s}$, $m = 0.5$, and $T_{scan} = 10\ \text{ms}$:

$$T_{to} = 1.2(1.5) + 0.02 = 1.82\ \text{s}$$

A practical choice would be 2.0 s.

**Key Points**

- The state timer should restart on every state entry, and it should be tied to a single clearly named signal.
- Timeouts give the liveness guarantee that a physical wait state eventually exits, even if a sensor fails.
- Any worst-case latency claim should be validated against measured scan time under peak load.

---

### Design Workflow

1. **Identify equipment and modes.** List actuators, sensors, operating modes (Production, Manual, Maintenance), and the physical safe state of each actuator on power, air, or communication loss.
2. **Enumerate states.** Distinguish *wait states* (stable, waiting for an event) from *acting states* (transitional, performing work until complete).
3. **List events and guards.** Classify each as an edge event (button press), a level condition (sensor true), a timeout, or a command from a supervisor.
4. **Write the transition table.** Include global transitions (E-stop, fault), priority order, and the action on each transition.
5. **Define outputs per state.** Use a table with one row per state and one column per actuator.
6. **Add fault handling.** Define timeouts, fault codes, latching behavior, and recovery paths.
7. **Implement.** Choose a pattern using the selection guide at the end of this document.
8. **Test.** Cover every state, every transition, illegal-state injection, and fault paths.
9. **Instrument.** Expose state, time-in-state, and fault code for operators and for Industry 4.0 data consumers.

---

### Pattern 1: Enumerated CASE State Machine

This is the workhorse pattern. A single enumerated state variable is processed in three clearly separated blocks: pre-processing, transition evaluation, and output decode.

#### Example Machine: Clamp and Machining Station

| From | Condition | To | Fault code |
| --- | --- | --- | --- |
| Idle | Start rising edge AND part present AND clamp open | Clamping | none |
| Clamping | Clamped sensor TRUE | Machining | none |
| Clamping | Timeout 2 s | Faulted | 10 |
| Machining | Cycle done | Releasing | none |
| Machining | Timeout 30 s | Faulted | 20 |
| Releasing | Released sensor TRUE | Idle | none |
| Releasing | Timeout 2 s | Faulted | 30 |
| Faulted | Reset AND E-stop healthy AND clamp open | Idle | cleared |
| Any state except Faulted | E-stop not healthy | Faulted | 1 |
| Any state | Illegal state value | Faulted | 99 |

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Clamping: Start edge AND PartPresent AND Released
    Clamping --> Machining: Clamped
    Clamping --> Faulted: Timeout 2 s, code 10
    Machining --> Releasing: CycleDone
    Machining --> Faulted: Timeout 30 s, code 20
    Releasing --> Idle: Released
    Releasing --> Faulted: Timeout 2 s, code 30
    Faulted --> Idle: Reset AND EStopOk AND Released
    note right of Faulted
        Global transition: any other state moves to Faulted when EStopOk is FALSE
    end note
```

**Example**

```pascal
TYPE E_StationState :
(
    Idle      := 0,
    Clamping  := 10,
    Machining := 20,
    Releasing := 30,
    Faulted   := 90
) INT;
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_ClampStation
VAR_INPUT
    xStart       : BOOL;   // start pushbutton
    xPartPresent : BOOL;
    xClamped     : BOOL;   // clamp-closed sensor
    xReleased    : BOOL;   // clamp-open sensor
    xCycleDone   : BOOL;   // machining finished
    xReset       : BOOL;   // fault reset pushbutton
    xEStopOk     : BOOL;   // status from the safety circuit, TRUE = healthy
END_VAR
VAR_OUTPUT
    eState       : E_StationState := E_StationState.Idle;
    xClampCmd    : BOOL;
    xMachineCmd  : BOOL;
    xFault       : BOOL;
    iFaultCode   : INT;
END_VAR
VAR
    eNext        : E_StationState;
    ePrevScan    : E_StationState := E_StationState.Idle;
    xEntry       : BOOL;
    fbStartEdge  : R_TRIG;
    fbStateTmr   : TON;
    tTimeout     : TIME;
END_VAR

// ---- 1. Pre-processing ---------------------------------------------------
fbStartEdge(CLK := xStart);
xEntry := (eState <> ePrevScan);        // TRUE on the first scan after a state change
ePrevScan := eState;

CASE eState OF
    E_StationState.Clamping,
    E_StationState.Releasing : tTimeout := T#2S;
    E_StationState.Machining : tTimeout := T#30S;
ELSE
    tTimeout := T#0S;
END_CASE

// Timer restarts on entry; counting begins one scan after entry
fbStateTmr(IN := (NOT xEntry) AND (tTimeout > T#0S), PT := tTimeout);

// ---- 2. Transition evaluation (writes eNext only) -----------------------
eNext := eState;

IF (NOT xEStopOk) AND (eState <> E_StationState.Faulted) THEN
    iFaultCode := 1;                                     // global, highest priority
    eNext := E_StationState.Faulted;
ELSE
    CASE eState OF
        E_StationState.Idle:
            IF fbStartEdge.Q AND xPartPresent AND xReleased THEN
                eNext := E_StationState.Clamping;
            END_IF

        E_StationState.Clamping:
            IF xClamped THEN
                eNext := E_StationState.Machining;
            ELSIF fbStateTmr.Q THEN
                iFaultCode := 10;
                eNext := E_StationState.Faulted;
            END_IF

        E_StationState.Machining:
            IF xCycleDone THEN
                eNext := E_StationState.Releasing;
            ELSIF fbStateTmr.Q THEN
                iFaultCode := 20;
                eNext := E_StationState.Faulted;
            END_IF

        E_StationState.Releasing:
            IF xReleased THEN
                eNext := E_StationState.Idle;
            ELSIF fbStateTmr.Q THEN
                iFaultCode := 30;
                eNext := E_StationState.Faulted;
            END_IF

        E_StationState.Faulted:
            IF xReset AND xEStopOk AND xReleased THEN
                iFaultCode := 0;
                eNext := E_StationState.Idle;
            END_IF
    ELSE
        iFaultCode := 99;                                // illegal state value
        eNext := E_StationState.Faulted;
    END_CASE
END_IF

// ---- 3. Commit (the only assignment to eState) --------------------------
eState := eNext;

// ---- 4. Output decode (Moore: function of state only) -------------------
CASE eState OF
    E_StationState.Clamping  : xClampCmd := TRUE;  xMachineCmd := FALSE;
    E_StationState.Machining : xClampCmd := TRUE;  xMachineCmd := TRUE;
ELSE
    xClampCmd := FALSE;  xMachineCmd := FALSE;
END_CASE

xFault := (eState = E_StationState.Faulted);
```

Enum member qualification and the `INT` base-type syntax follow the Third Edition style supported by CODESYS and TwinCAT. Other platforms may require constants instead.

**Output**

An illustrative trace, assuming a 10 ms scan and hypothetical sensor timing. This is not a measurement.

| Scan | xStart | xClamped | xCycleDone | xReleased | eState after scan | xClampCmd | xMachineCmd |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 0 | 1 | Idle | 0 | 0 |
| 2 | 1 | 0 | 0 | 1 | Clamping | 1 | 0 |
| 3 | 0 | 0 | 0 | 0 | Clamping | 1 | 0 |
| 42 | 0 | 1 | 0 | 0 | Machining | 1 | 1 |
| 2542 | 0 | 1 | 1 | 0 | Releasing | 0 | 0 |
| 2580 | 0 | 0 | 0 | 1 | Idle | 0 | 0 |

The Start rising edge on scan 2 yields exactly one transition. The held button on later scans is ignored because only the edge is used.

#### Variant: Entry, Exit, and Do Actions

UML-style state machines distinguish three kinds of action. In a PLC they are typically implemented as follows:

- **Entry action:** executed once when `xEntry` is TRUE for that state.
- **Do action:** executed every scan while in the state (the output decode block above).
- **Exit action:** executed in the transition block at the moment `eNext <> eState`, before the commit.

**Example**

```pascal
// Entry action: count one machined part on entry to Machining
IF xEntry AND eState = E_StationState.Machining THEN
    diPartCount := diPartCount + 1;
END_IF
```

#### Notes on Platform Support

- **Siemens SCL:** `CASE` works with integer selectors and named constants. Native enumeration support is version-dependent [Unverified], so many projects use constants.
- **Rockwell ST:** `CASE` works on `DINT` or `INT` states. Logix has no native enumerations, so states are typically named constants or alias tags.
- **CODESYS and TwinCAT:** `ENUM` types are supported, and `{attribute 'qualified_only'}` forces qualified member access.

**Key Points**

- Separate transition logic from output logic. This makes illegal output combinations impossible by construction.
- Always include a `CASE ELSE` branch that routes illegal state values to a safe state. Memory corruption, online changes, and retained-value mismatches can produce them.
- Assign explicit numeric values to enumeration members so that online changes and external references remain stable.

---

### Pattern 2: Transition Table

A table-driven state machine stores behavior as data. The program contains one generic engine that looks up the next state from the current state and the current event.

#### Data Structures

**Example**

```pascal
TYPE E_Event :
(
    Ev_None     := 0,
    Ev_Start    := 1,
    Ev_Clamped  := 2,
    Ev_CycleDone:= 3,
    Ev_Released := 4,
    Ev_Timeout  := 5,
    Ev_Reset    := 6,
    Ev_EStop    := 7
) INT;
END_TYPE

TYPE ST_Transition :
STRUCT
    eFrom   : E_StationState;
    eEvent  : E_Event;
    eTo     : E_StationState;
    iAction : INT;            // action code executed on the transition (0 = none)
END_STRUCT
END_TYPE
```

#### Engine

```pascal
VAR CONSTANT
    C_NUM_TRANS : INT := 8;
END_VAR
VAR
    aTrans : ARRAY[0..7] OF ST_Transition := [
        (eFrom := E_StationState.Idle,      eEvent := E_Event.Ev_Start,      eTo := E_StationState.Clamping,  iAction := 0),
        (eFrom := E_StationState.Clamping,  eEvent := E_Event.Ev_Clamped,    eTo := E_StationState.Machining, iAction := 0),
        (eFrom := E_StationState.Clamping,  eEvent := E_Event.Ev_Timeout,    eTo := E_StationState.Faulted,   iAction := 10),
        (eFrom := E_StationState.Machining, eEvent := E_Event.Ev_CycleDone,  eTo := E_StationState.Releasing, iAction := 0),
        (eFrom := E_StationState.Machining, eEvent := E_Event.Ev_Timeout,    eTo := E_StationState.Faulted,   iAction := 20),
        (eFrom := E_StationState.Releasing, eEvent := E_Event.Ev_Released,   eTo := E_StationState.Idle,      iAction := 0),
        (eFrom := E_StationState.Releasing, eEvent := E_Event.Ev_Timeout,    eTo := E_StationState.Faulted,   iAction := 30),
        (eFrom := E_StationState.Faulted,   eEvent := E_Event.Ev_Reset,      eTo := E_StationState.Idle,      iAction := 0)
    ];
    eEvent : E_Event;
    i      : INT;
END_VAR

// ---- Event arbitration: highest priority first, one event per scan ------
IF NOT xEStopOk THEN
    eEvent := E_Event.Ev_EStop;
ELSIF fbStateTmr.Q THEN
    eEvent := E_Event.Ev_Timeout;
ELSIF fbStartEdge.Q THEN
    eEvent := E_Event.Ev_Start;
ELSIF xCycleDone THEN
    eEvent := E_Event.Ev_CycleDone;
ELSIF xClamped THEN
    eEvent := E_Event.Ev_Clamped;
ELSIF xReleased THEN
    eEvent := E_Event.Ev_Released;
ELSE
    eEvent := E_Event.Ev_None;
END_IF

// ---- Global event handled before the table ------------------------------
IF eEvent = E_Event.Ev_EStop THEN
    eNext := E_StationState.Faulted;
ELSE
    eNext := eState;
    FOR i := 0 TO C_NUM_TRANS - 1 DO
        IF aTrans[i].eFrom = eState AND aTrans[i].eEvent = eEvent THEN
            eNext := aTrans[i].eTo;
            iActionCode := aTrans[i].iAction;
            EXIT;
        END_IF
    END_FOR
END_IF
```

Array-of-structure initializer syntax shown here follows CODESYS and TwinCAT conventions. Other platforms use different initialization mechanisms.

#### Event Arbitration Pitfall

Collapsing several simultaneous conditions into one event per scan can drop information. For example, if a Start edge and a Clamped condition arrive in the same scan, only the higher-priority one is processed. Level conditions such as sensors are re-asserted on the next scan, but edge events are lost. Latch edge events in flags and clear them only when the table consumes them, or use a small ring-buffer event queue.

| Advantages | Disadvantages |
| --- | --- |
| Behavior is visible and reviewable as a table | Conditions that depend on several inputs need an event-generation layer |
| Table can be generated from a specification, a spreadsheet, or a script | Slightly higher scan cost, $O(N_{trans})$ without indexing |
| Easy to add or change transitions with no new control flow | Debugging requires viewing both table and event logic |
| Natural fit for recipe- or configuration-driven machines | Less readable for complex guards |

---

### Pattern 3: Step Sequencer

A step sequencer is the simplest form of sequence control. An integer step counter selects a block of logic, and each block defines its actions and the condition for moving to the next step. It suits linear processes with limited branching.

#### Step Numbering Conventions

- Use gaps (0, 10, 20, 30) so steps can be inserted without renumbering.
- Reserve ranges, for example: 0 for Idle, 1 to 99 for initialization and homing, 100 to 899 for production, 900 to 999 for faults.
- Keep the step number as the single writer-controlled variable and expose it for diagnostics.

#### Example: Tank Fill and Mix Sequence with Single-Step Mode

**Example**

```pascal
FUNCTION_BLOCK FB_FillSequence
VAR_INPUT
    xStart      : BOOL;
    xAutoStep   : BOOL;    // TRUE = advance automatically, FALSE = single-step mode
    xStepNext   : BOOL;    // rising edge releases one advance in single-step mode
    xLevelLow   : BOOL;
    xLevelHigh  : BOOL;
    xReset      : BOOL;
END_VAR
VAR_OUTPUT
    iStep       : INT := 0;
    iFaultCode  : INT;
    xFillValve  : BOOL;
    xDrainValve : BOOL;
    xAgitator   : BOOL;
END_VAR
VAR
    iStepPrev    : INT;
    iStepStart   : INT;
    xStepEntry   : BOOL;
    xStepRelease : BOOL;
    xAdvance     : BOOL;
    fbStepTmr    : TON;      // used as a stopwatch for the active step
    fbStepEdge   : R_TRIG;
    tStep        : TIME;
END_VAR

// ---- Pre-processing -----------------------------------------------------
xStepEntry := (iStep <> iStepPrev);
iStepPrev := iStep;
fbStepTmr(IN := NOT xStepEntry, PT := T#1H);
tStep := fbStepTmr.ET;

fbStepEdge(CLK := xStepNext);
IF fbStepEdge.Q THEN
    xStepRelease := TRUE;
END_IF
xAdvance := xAutoStep OR xStepRelease;
iStepStart := iStep;

// ---- Step logic: transitions only --------------------------------------
CASE iStep OF
    0:   // Idle
        IF xStart AND xAdvance THEN
            iStep := 10;
        END_IF

    10:  // Drain residual liquid
        IF xLevelLow AND xAdvance THEN
            iStep := 20;
        ELSIF tStep > T#60S THEN
            iFaultCode := 10;
            iStep := 900;
        END_IF

    20:  // Fill until high level
        IF xLevelHigh AND xAdvance THEN
            iStep := 30;
        ELSIF tStep > T#120S THEN
            iFaultCode := 20;
            iStep := 900;
        END_IF

    30:  // Mix for 20 s
        IF tStep >= T#20S AND xAdvance THEN
            iStep := 40;
        END_IF

    40:  // Drain to low level
        IF xLevelLow AND xAdvance THEN
            iStep := 0;
        ELSIF tStep > T#60S THEN
            iFaultCode := 40;
            iStep := 900;
        END_IF

    900: // Fault
        IF xReset THEN
            iFaultCode := 0;
            iStep := 0;
        END_IF
ELSE
    iFaultCode := 99;
    iStep := 900;
END_CASE

// A single-step release is consumed by any step change
IF iStep <> iStepStart THEN
    xStepRelease := FALSE;
END_IF

// ---- Output decode: derived from the step number -----------------------
xDrainValve := (iStep = 10) OR (iStep = 40);
xFillValve  := (iStep = 20);
xAgitator   := (iStep = 20) OR (iStep = 30);
```

#### Table-Driven Sequencers

Some platforms provide dedicated sequencer instructions that step through a table of output patterns. Rockwell Logix provides the Sequencer Input (SQI), Sequencer Output (SQO), and Sequencer Load (SQL) instructions. These descend from the mechanical drum timer and suit fixed, repetitive output patterns. They are less suited to branching, error handling, and event-driven logic, where `CASE`-based or SFC-based designs are clearer.

**Key Points**

- Do not assign outputs inside step branches unless every exit path clears them. Derive outputs from the step number in a separate block.
- A step sequencer without per-step timeouts can hang indefinitely when a sensor fails.
- Single-step mode (releasing one transition at a time) is valuable for commissioning and fault diagnosis.
- Sequencers become hard to maintain when many steps jump to many other steps. If branching grows, move to SFC or a hierarchical design.

---

### Pattern 4: Sequential Function Chart and Grafcet

SFC is the IEC 61131-3 graphical language for sequence control. It is derived from Grafcet (IEC 60848). Execution is token-based: an active step holds a token, and a transition fires when all its predecessor steps are active and its transition condition (receptivity) is true.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 570" role="img" font-family="Arial, Helvetica, sans-serif">
<title>SFC Structure: Selection and Simultaneous Branches (svg_diagram)</title>
<rect x="0" y="0" width="640" height="570" fill="#ffffff" stroke="#cccccc" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">SFC Structure: Selection and Simultaneous Branches (svg_diagram)</text>
<rect x="266" y="50" width="108" height="42" fill="none" stroke="#1d4ed8" stroke-width="1.5" />
<rect x="270" y="54" width="100" height="34" fill="#e8eefc" stroke="#1d4ed8" stroke-width="1.5" />
<text x="320" y="76" text-anchor="middle" font-size="11" fill="#111111">S0 Idle</text>
<line x1="320" y1="92" x2="320" y2="110" stroke="#374151" stroke-width="1.5" />
<line x1="305" y1="110" x2="335" y2="110" stroke="#b91c1c" stroke-width="3" />
<text x="345" y="114" font-size="11" fill="#111111">T1: Start AND PartOk</text>
<line x1="320" y1="110" x2="320" y2="128" stroke="#374151" stroke-width="1.5" />
<rect x="270" y="128" width="100" height="34" fill="#e8eefc" stroke="#1d4ed8" stroke-width="1.5" />
<text x="320" y="150" text-anchor="middle" font-size="11" fill="#111111">S1 Clamp</text>
<line x1="320" y1="162" x2="320" y2="182" stroke="#374151" stroke-width="1.5" />
<line x1="170" y1="182" x2="470" y2="182" stroke="#374151" stroke-width="1.5" />
<text x="160" y="178" text-anchor="end" font-size="10" fill="#333333">Selection divergence (OR)</text>
<line x1="170" y1="182" x2="170" y2="200" stroke="#374151" stroke-width="1.5" />
<line x1="470" y1="182" x2="470" y2="200" stroke="#374151" stroke-width="1.5" />
<line x1="155" y1="200" x2="185" y2="200" stroke="#b91c1c" stroke-width="3" />
<line x1="455" y1="200" x2="485" y2="200" stroke="#b91c1c" stroke-width="3" />
<text x="148" y="204" text-anchor="end" font-size="11" fill="#111111">T2a: AutoMode</text>
<text x="492" y="204" font-size="11" fill="#111111">T2b: ManualMode</text>
<line x1="170" y1="200" x2="170" y2="218" stroke="#374151" stroke-width="1.5" />
<line x1="470" y1="200" x2="470" y2="218" stroke="#374151" stroke-width="1.5" />
<rect x="120" y="218" width="100" height="34" fill="#e8eefc" stroke="#1d4ed8" stroke-width="1.5" />
<text x="170" y="240" text-anchor="middle" font-size="11" fill="#111111">S2a Auto Cycle</text>
<rect x="420" y="218" width="100" height="34" fill="#e8eefc" stroke="#1d4ed8" stroke-width="1.5" />
<text x="470" y="240" text-anchor="middle" font-size="11" fill="#111111">S2b Manual Jog</text>
<line x1="170" y1="252" x2="170" y2="268" stroke="#374151" stroke-width="1.5" />
<line x1="470" y1="252" x2="470" y2="268" stroke="#374151" stroke-width="1.5" />
<line x1="155" y1="268" x2="185" y2="268" stroke="#b91c1c" stroke-width="3" />
<line x1="455" y1="268" x2="485" y2="268" stroke="#b91c1c" stroke-width="3" />
<text x="148" y="272" text-anchor="end" font-size="11" fill="#111111">T3a: CycleDone</text>
<text x="492" y="272" font-size="11" fill="#111111">T3b: JogDone</text>
<line x1="170" y1="268" x2="170" y2="286" stroke="#374151" stroke-width="1.5" />
<line x1="470" y1="268" x2="470" y2="286" stroke="#374151" stroke-width="1.5" />
<line x1="170" y1="286" x2="470" y2="286" stroke="#374151" stroke-width="1.5" />
<text x="160" y="290" text-anchor="end" font-size="10" fill="#333333">Selection convergence</text>
<line x1="320" y1="286" x2="320" y2="304" stroke="#374151" stroke-width="1.5" />
<rect x="270" y="304" width="100" height="34" fill="#e8eefc" stroke="#1d4ed8" stroke-width="1.5" />
<text x="320" y="326" text-anchor="middle" font-size="11" fill="#111111">S3 Ready</text>
<line x1="320" y1="338" x2="320" y2="356" stroke="#374151" stroke-width="1.5" />
<line x1="305" y1="356" x2="335" y2="356" stroke="#b91c1c" stroke-width="3" />
<text x="345" y="360" font-size="11" fill="#111111">T4: ProcessReady</text>
<line x1="320" y1="356" x2="320" y2="374" stroke="#374151" stroke-width="1.5" />
<line x1="170" y1="374" x2="470" y2="374" stroke="#6d28d9" stroke-width="1.5" />
<line x1="170" y1="378" x2="470" y2="378" stroke="#6d28d9" stroke-width="1.5" />
<text x="480" y="372" font-size="10" fill="#333333">Simultaneous divergence (AND)</text>
<line x1="170" y1="378" x2="170" y2="396" stroke="#374151" stroke-width="1.5" />
<line x1="470" y1="378" x2="470" y2="396" stroke="#374151" stroke-width="1.5" />
<rect x="120" y="396" width="100" height="34" fill="#e6f4f2" stroke="#0f766e" stroke-width="1.5" />
<text x="170" y="418" text-anchor="middle" font-size="11" fill="#111111">S4 Drill</text>
<rect x="420" y="396" width="100" height="34" fill="#e6f4f2" stroke="#0f766e" stroke-width="1.5" />
<text x="470" y="418" text-anchor="middle" font-size="11" fill="#111111">S5 Cool</text>
<line x1="170" y1="430" x2="170" y2="448" stroke="#374151" stroke-width="1.5" />
<line x1="470" y1="430" x2="470" y2="448" stroke="#374151" stroke-width="1.5" />
<line x1="170" y1="448" x2="470" y2="448" stroke="#6d28d9" stroke-width="1.5" />
<line x1="170" y1="452" x2="470" y2="452" stroke="#6d28d9" stroke-width="1.5" />
<text x="480" y="451" font-size="10" fill="#333333">Simultaneous convergence</text>
<line x1="320" y1="452" x2="320" y2="470" stroke="#374151" stroke-width="1.5" />
<line x1="305" y1="470" x2="335" y2="470" stroke="#b91c1c" stroke-width="3" />
<text x="345" y="474" font-size="11" fill="#111111">T5: DrillDone AND CoolDone</text>
<line x1="320" y1="470" x2="320" y2="494" stroke="#374151" stroke-width="1.5" marker-end="url(#arrowSfc)" />
<text x="320" y="510" text-anchor="middle" font-size="11" fill="#111111">Jump to S0</text>

<text x="320" y="542" text-anchor="middle" font-size="10" fill="`#333333`">Double border = initial step | Thick bar = transition | Single line = OR branch | Double line = AND branch</text>

</svg>

#### SFC Elements

| Element | Description |
| --- | --- |
| Initial step | Active at start-up or after initialization. Exactly one is typical per chart (or more for parallel start). |
| Step | A state in which actions run. Each step exposes `StepName.X` (active flag) and `StepName.T` (time since activation). |
| Transition | Condition that must be TRUE, with all preceding steps active, to deactivate them and activate the following steps. |
| Action | Logic associated with a step through an action block and a qualifier. It can be written in any IEC 61131-3 language. |
| Selection divergence | One of several branches is chosen. Each branch begins with a transition. |
| Simultaneous divergence | All branches activate together after one transition. |
| Convergence | Selection convergence merges alternative branches. Simultaneous convergence synchronizes: all incoming steps must be active before the transition fires. |
| Jump | Continues the sequence at a named step, avoiding crossing lines. |

Transition conditions in a selection divergence should be mutually exclusive. If they are not, the evaluation order is implementation-dependent, and many tools evaluate left to right [Unverified for any specific tool].

#### Action Qualifiers

| Qualifier | Meaning | Behavior |
| --- | --- | --- |
| N | Non-stored | Action runs while the step is active. |
| S | Set (stored) | Action stays active after the step deactivates, until a Reset. |
| R | Overriding reset | Stops a stored action. |
| L | Time limited | Runs from activation for a fixed time, or until the step deactivates, whichever is first. |
| D | Time delayed | Starts after a delay, only if the step is still active. |
| P | Pulse | Executes once at step activation. |
| SD | Stored and time delayed | Starts after a delay and then stays active until reset. |
| DS | Delayed and stored | Starts after the delay if the step is still active, then stays active. |
| SL | Stored and time limited | Becomes active at step activation and ends after the time limit or on Reset. |
| P1 and P0 | Pulse on rising and falling edge | Edge-qualified pulse on activation or deactivation. |

Stored actions (S) that are never reset are a frequent cause of "stuck" outputs. Pair every S with an R in a defined step.

#### SFC as Boolean Equations

An SFC can be executed without a graphical editor. This is useful on platforms without SFC, for code generation, and for understanding exact semantics. For a transition $t$ with predecessor steps $\mathrm{pre}(t)$ and receptivity $R_t$:

$$T_t = \left(\prod_{s \in \mathrm{pre}(t)} X_s\right) \cdot R_t$$

and for a step $i$ with incoming transitions $\mathrm{pre}(i)$ and outgoing transitions $\mathrm{post}(i)$ (sum is Boolean OR, product is Boolean AND, bar is NOT):

$$X_i^{k+1} = \sum_{t \in \mathrm{pre}(i)} T_t \;+\; X_i^{k} \cdot \prod_{t \in \mathrm{post}(i)} \overline{T_t}$$

All $T_t$ are computed from the step flags $X^{k}$ of the previous scan before any flag is updated. This snapshot rule is what prevents a token from advancing two steps in one scan.

**Example**: The drilling sequence below uses Idle, Clamp, then simultaneous Drill and Coolant steps that join before returning to Idle. It also demonstrates the S and R qualifiers on the clamp output.

```pascal
FUNCTION_BLOCK FB_DrillSfc
VAR_INPUT
    xStart, xPartOk, xClamped, xDrillDone, xCoolDone : BOOL;
END_VAR
VAR_OUTPUT
    xClampCmd, xDrillCmd, xCoolantCmd : BOOL;
END_VAR
VAR
    xS0, xS1, xS2, xS3 : BOOL;     // step flags: Idle, Clamp, Drill, Coolant
    xT1, xT2, xT3      : BOOL;     // transition flags
    xFirstScan         : BOOL := TRUE;
END_VAR

// ---- Transition evaluation from the previous-scan snapshot -------------
xT1 := xS0 AND xStart AND xPartOk;
xT2 := xS1 AND xClamped;
xT3 := xS2 AND xS3 AND xDrillDone AND xCoolDone;   // simultaneous convergence

// ---- Step update: deactivate predecessors, activate successors ---------
xS0 := (xS0 AND NOT xT1) OR xT3 OR xFirstScan;
xS1 := (xS1 AND NOT xT2) OR xT1;
xS2 := (xS2 AND NOT xT3) OR xT2;                   // simultaneous divergence
xS3 := (xS3 AND NOT xT3) OR xT2;

// ---- Actions ------------------------------------------------------------
xClampCmd   := (xClampCmd OR xS1) AND NOT xS0;     // S in S1, R in S0
xDrillCmd   := xS2;                                // N qualifier
xCoolantCmd := xS3;                                // N qualifier

xFirstScan := FALSE;
```

#### SFC in Practice

- **Commissioning visibility:** Graphical SFC editors typically highlight the active steps online, which allows operators and technicians to see where a sequence is stuck.
- **Step supervision:** Many tools provide per-step minimum and maximum times that raise an error flag when exceeded. CODESYS-based tools also provide implicit control flags such as `SFCInit`, `SFCReset`, `SFCPause`, `SFCTip`, and `SFCTipMode` for single-step operation [Unverified for specific versions].
- **Action-per-step code:** Keep actions short and set outputs through qualifiers. Place complex logic in function blocks called from actions.
- **Unsafe nets:** A net can accumulate more than one token in the same step if a parallel branch is not synchronized. Always close simultaneous divergence with a simultaneous convergence.

**Key Points**

- SFC separates *sequence structure* (steps and transitions) from *what happens in each step* (actions), which improves readability for operators.
- SFC is well suited to concurrent branches and synchronization points, and less suited to deeply event-driven behavior with many global interrupts.
- Siemens offers S7-GRAPH for S7-1500 CPUs, which adds per-step interlock and supervision conditions and operating modes [Unverified exact mode names by version]. Rockwell Logix Designer, CODESYS, and TwinCAT provide SFC editors. Qualifier and flag details differ between vendors.

---

### Pattern 5: Hierarchical State Machine and PackML

A **hierarchical state machine (HSM)** groups states into superstates that share transitions. A transition defined on the superstate applies to every substate, which removes duplicated Stop and Abort logic. HSMs also keep modes (such as Production or Maintenance) separate from states (such as Idle or Execute).

#### PackML State Model

PackML (OMAC Packaging Machine Language, standardized as ISA-TR88.00.02) defines a common state model and mode set for machine control, built on ISA-88 batch concepts. The model contains 17 states, split into two kinds:

- **Acting states** perform work and end when the unit logic signals **State Complete (SC)**. Their names end in -ing, such as Starting, Holding, and Stopping.
- **Wait states** are stable and leave only on a command or a state change, such as Idle, Held, and Stopped.

| State | Type | Typical behavior |
| --- | --- | --- |
| Aborted | Wait | Machine stopped by abort. Awaiting Clear. |
| Clearing | Acting | Clears faults and verifies safe conditions. |
| Stopped | Wait | Stopped under control. Awaiting Reset. |
| Resetting | Acting | Prepares the machine, for example homing axes. |
| Idle | Wait | Ready and awaiting Start. |
| Starting | Acting | Pre-start warning, ramp-up, and priming. |
| Execute | Acting | Normal production. |
| Completing | Acting | Finishes the current product or order. |
| Complete | Wait | Order complete. Awaiting Reset. |
| Holding | Acting | Controlled internal pause that keeps the process conditioned. |
| Held | Wait | Paused. Awaiting Unhold. |
| Unholding | Acting | Restores conditions to resume. |
| Suspending | Acting | Controlled pause due to an external cause such as starved or blocked flow. |
| Suspended | Wait | Waiting for external conditions to recover. |
| Unsuspending | Acting | Resumes after the external condition clears. |
| Stopping | Acting | Controlled stop. |
| Aborting | Acting | Fast stop to a safe condition. |

Standard commands are Reset, Start, Stop, Hold, Unhold, Suspend, Unsuspend, Abort, and Clear. SC is generated internally. The standard modes are Production, Maintenance, and Manual, and user-defined modes are possible. Verify exact transition rules against the specific PackML revision in use [Unverified for a particular revision].

```mermaid
stateDiagram-v2
    [*] --> Aborted
    Aborted --> Clearing: Clear
    Clearing --> Stopped: SC
    Stopped --> Resetting: Reset
    Resetting --> Idle: SC
    Idle --> Starting: Start
    Starting --> Execute: SC
    Execute --> Completing: SC
    Completing --> Complete: SC
    Complete --> Resetting: Reset
    Execute --> Holding: Hold
    Holding --> Held: SC
    Held --> Unholding: Unhold
    Unholding --> Execute: SC
    Execute --> Suspending: Suspend
    Suspending --> Suspended: SC
    Suspended --> Unsuspending: Unsuspend
    Unsuspending --> Execute: SC
    Execute --> Stopping: Stop
    Stopping --> Stopped: SC
    Execute --> Aborting: Abort
    Aborting --> Aborted: SC
    note right of Execute
        Stop and Abort are accepted from many states. Only Execute is drawn for readability.
    end note
```

#### State Manager Skeleton

**Example**

```pascal
TYPE E_PackMLState :
(
    Clearing := 1, Stopped := 2, Starting := 3, Idle := 4, Suspended := 5,
    Execute := 6, Stopping := 7, Aborting := 8, Aborted := 9, Holding := 10,
    Held := 11, Unholding := 12, Suspending := 13, Unsuspending := 14,
    Resetting := 15, Completing := 16, Complete := 17
) INT;
END_TYPE
```

The numeric values above follow commonly published PackML state numbering [Unverified for each revision]. Members are shown unqualified below for brevity.

```pascal
FUNCTION_BLOCK FB_StateManager
VAR_INPUT
    xCmdReset, xCmdStart, xCmdStop, xCmdHold, xCmdUnhold : BOOL;
    xCmdSuspend, xCmdUnsuspend, xCmdAbort, xCmdClear     : BOOL;
    xStateComplete : BOOL;      // raised by unit logic when the acting state has finished its work
END_VAR
VAR_OUTPUT
    eState : E_PackMLState := Aborted;
END_VAR
VAR
    eNext     : E_PackMLState;
    ePrevScan : E_PackMLState := Aborted;
    xEntry    : BOOL;
    xSC       : BOOL;
END_VAR

xEntry := (eState <> ePrevScan);
ePrevScan := eState;
xSC := xStateComplete AND NOT xEntry;     // ignore a stale SC on the entry scan

eNext := eState;

IF xCmdAbort AND eState <> Aborting AND eState <> Aborted THEN
    eNext := Aborting;                                         // highest priority
ELSIF xCmdStop AND eState <> Stopping AND eState <> Stopped
              AND eState <> Aborting AND eState <> Aborted AND eState <> Clearing THEN
    eNext := Stopping;
ELSE
    CASE eState OF
        Aborted:      IF xCmdClear   THEN eNext := Clearing;     END_IF
        Clearing:     IF xSC         THEN eNext := Stopped;      END_IF
        Stopped:      IF xCmdReset   THEN eNext := Resetting;    END_IF
        Resetting:    IF xSC         THEN eNext := Idle;         END_IF
        Idle:         IF xCmdStart   THEN eNext := Starting;     END_IF
        Starting:     IF xSC         THEN eNext := Execute;      END_IF
        Execute:
            IF xCmdHold THEN eNext := Holding;
            ELSIF xCmdSuspend THEN eNext := Suspending;
            ELSIF xSC THEN eNext := Completing;
            END_IF
        Completing:   IF xSC         THEN eNext := Complete;     END_IF
        Complete:     IF xCmdReset   THEN eNext := Resetting;    END_IF
        Holding:      IF xSC         THEN eNext := Held;         END_IF
        Held:         IF xCmdUnhold  THEN eNext := Unholding;    END_IF
        Unholding:    IF xSC         THEN eNext := Execute;      END_IF
        Suspending:   IF xSC         THEN eNext := Suspended;    END_IF
        Suspended:    IF xCmdUnsuspend THEN eNext := Unsuspending; END_IF
        Unsuspending: IF xSC         THEN eNext := Execute;      END_IF
        Stopping:     IF xSC         THEN eNext := Stopped;      END_IF
        Aborting:     IF xSC         THEN eNext := Aborted;      END_IF
    ELSE
        eNext := Aborting;                                     // illegal state value
    END_CASE
END_IF

eState := eNext;
```

#### Layered Architecture

An HSM-based machine typically uses three layers:

1. **Mode manager:** selects the active mode and gates which commands and command sources (HMI, MES, local buttons) are accepted.
2. **State manager:** the state model above. It owns the state variable and is the only component that changes it.
3. **Unit and equipment logic:** each acting state starts a small sequencer or function block in each equipment module. When all modules finish, the unit logic raises SC.

#### Permissives and Interlocks

- A **permissive** is a condition required before an action may start (for example, guard door closed before starting).
- An **interlock** is a condition that stops or prevents an action while it runs (for example, overpressure trips the pump).
- Keep them separate from sequence conditions and from safety functions. Place them at the equipment-module level, with fault codes that identify which permissive blocked an action.

#### Platform Support

- **Rockwell:** The Phase Manager provides an ISA-88-style phase state model. PackML sample code and add-on content are available from Rockwell and third parties [Unverified for current offerings].
- **CODESYS and TwinCAT:** PackML libraries and templates are available from vendors and communities [Unverified for specific packages].
- **Siemens:** Typically implemented as custom function blocks with a state manager, or using vendor example libraries.

**Key Points**

- Separating modes from states reduces the number of state-machine definitions needed to support Production, Maintenance, and Manual operation.
- The "acting state finishes through SC" convention is the structural link between a state manager and the sequencers beneath it.
- A uniform state model across machines lets MES and SCADA treat different machines consistently.

---

### Pattern 6: Parallel Regions and Handshaking

Large machines contain concurrent subsystems, for example a conveyor, a robot, and a gripper. Each subsystem runs its own state machine in an orthogonal region. Regions interact through explicit synchronization.

#### Synchronization Mechanisms

| Mechanism | Description | Use |
| --- | --- | --- |
| Shared status flags | One region publishes a status that another reads | Simple one-directional dependencies |
| Request/acknowledge handshake | Four-phase signaling | Commands between modules |
| Barrier (join) | A step or transition waits until all regions reach a state | Simultaneous convergence |
| Event queue | Ring buffer of event codes | Many-to-one signaling |

Direct writes from one region into another region's state variable break the single-writer rule. Communicate through requests and status instead.

#### Four-Phase Handshake

```mermaid
sequenceDiagram
    participant Req as Requester
    participant Exe as Executor
    Req->>Exe: Request = TRUE (parameters already stable)
    Exe->>Req: Ack = TRUE (accepted, Busy = TRUE)
    Req->>Exe: Request = FALSE
    Exe->>Req: Ack = FALSE
    Exe->>Req: Done = TRUE (work finished)
    Req->>Exe: Release (next request may start)
```

**Example**

```pascal
// ---- Requester ------------------------------------------------------------
fbAckTmr(IN := (eReq = 10), PT := T#2S);

CASE eReq OF
    0:   // Idle
        IF xNeedProduct THEN
            iRecipeId := 7;              // parameters stable BEFORE the request
            xRequest  := TRUE;
            eReq      := 10;
        END_IF
    10:  // Wait for acknowledge
        IF xAck THEN
            xRequest := FALSE;
            eReq := 20;
        ELSIF fbAckTmr.Q THEN
            xRequest := FALSE;
            iErr := 1;
            eReq := 90;
        END_IF
    20:  // Wait for acknowledge to clear
        IF NOT xAck THEN
            eReq := 30;
        END_IF
    30:  // Wait for completion
        IF xDone THEN
            eReq := 0;
        END_IF
    90:  // Error
        IF xErrReset THEN
            iErr := 0;
            eReq := 0;
        END_IF
END_CASE

// ---- Executor -------------------------------------------------------------
IF xRequest AND NOT xBusy THEN
    iRecipeLocal := iRecipeId;           // latch parameters at acceptance
    xBusy := TRUE;
    xAck  := TRUE;
END_IF
IF NOT xRequest THEN
    xAck := FALSE;                       // acknowledge follows request removal
END_IF
```

The handshake is safe across scan-time differences between the two sides, because every signal change is confirmed by the other side before the next phase begins.

**Key Points**

- Latch parameters at acceptance. Parameters that change after the request may otherwise be read inconsistently.
- Every wait state in a handshake needs a timeout, since either side can fail.
- When regions run in different tasks or on different controllers, transfer the whole handshake structure atomically per task cycle, or use the platform's consistent-data mechanisms.

---

### Pattern 7: Object-Oriented State Pattern

Platforms that implement the IEC 61131-3 Third Edition object-oriented extensions (interfaces, methods, and `THIS^`) can implement the classical State pattern. Each state is a function block that implements a common interface. The machine holds a reference to the current state and delegates to it. Static allocation of all state function blocks keeps memory use and timing deterministic.

**Example**

```pascal
// ---- Interface (methods declared without bodies) ----
INTERFACE I_State
// METHOD Run : I_State           // returns the state for the next scan (itself to stay)
// METHOD OnEntry
// METHOD OnExit

// ---- Context shared by all states ----
TYPE ST_MachineCtx :
STRUCT
    xStart, xStop, xPartPresent, xFaultActive : BOOL;
    xMotorCmd : BOOL;
END_STRUCT
END_TYPE

// ---- A concrete state ----
FUNCTION_BLOCK FB_StateIdle IMPLEMENTS I_State
VAR
    ipRunning : I_State;                   // successor injected during setup
END_VAR

METHOD Link
VAR_INPUT
    ipNext : I_State;
END_VAR
    ipRunning := ipNext;

METHOD Run : I_State
VAR_IN_OUT
    stCtx : ST_MachineCtx;
END_VAR
    stCtx.xMotorCmd := FALSE;
    Run := THIS^;                           // default: remain in this state
    IF stCtx.xStart AND stCtx.xPartPresent AND NOT stCtx.xFaultActive THEN
        Run := ipRunning;
    END_IF
```

```pascal
// ---- Context function block ----
FUNCTION_BLOCK FB_Machine
VAR
    stCtx      : ST_MachineCtx;
    fbIdle     : FB_StateIdle;
    fbRunning  : FB_StateRunning;
    fbFaulted  : FB_StateFaulted;
    ipCurrent  : I_State;
    ipNext     : I_State;
    xInitDone  : BOOL;
END_VAR

IF NOT xInitDone THEN
    fbIdle.Link(ipNext := fbRunning);
    // ... link the remaining states ...
    ipCurrent := fbIdle;
    xInitDone := TRUE;
END_IF

ipNext := ipCurrent.Run(stCtx := stCtx);

IF ipNext <> ipCurrent THEN
    ipCurrent.OnExit();
    ipNext.OnEntry();
    ipCurrent := ipNext;
END_IF
```

Interface comparison, `THIS^` conversion, and initialization order behave according to the runtime. Confirm them on the target platform and version.

| Advantages | Disadvantages |
| --- | --- |
| Each state is a separate, independently testable unit | Heavier structure for small machines |
| Adding a state does not alter existing state code | Fewer engineers are familiar with it on the plant floor |
| State-local data stays encapsulated | Not available on controllers without Third Edition OOP support |
| Inheritance can share common state behavior | Debugging requires understanding references and call chains |

---

### Fault Handling, Timeouts, and Recovery

#### Fault Classes

| Class | Typical response | Typical resulting state |
| --- | --- | --- |
| Warning | Annunciate, continue | Unchanged |
| Hold-class fault | Controlled pause, keep process conditions | Holding, then Held |
| Stop-class fault | Controlled stop | Stopping, then Stopped |
| Abort-class fault | Fast, immediate safe condition | Aborting, then Aborted |

#### Design Rules

1. **Global fault transitions first.** Evaluate E-stop and abort-class faults before any state-specific transition.
2. **Latch faults.** A fault must remain visible until acknowledged, even if the cause disappears. Keep the first-out fault code, because secondary faults often cascade from it.
3. **Per-state timeouts.** Every acting state and every wait on a physical sensor gets a timeout.
4. **Defined safe state per actuator.** For each output, decide the safe value for Faulted, Stopped, and loss of power, air, or communication.
5. **Guarded recovery.** Faulted should exit only when the cause is cleared and the machine is in a verified condition (for example, clamp confirmed open).
6. **Power-up behavior.** Decide whether the state variable is retentive. Resuming a sequence mid-motion after power loss is rarely safe. A common policy is to treat cold or warm start as Aborted or Stopped, then require an explicit Clear and Reset.
7. **Illegal state handling.** Route unexpected state values to a fault state.

**Key Points**

- The state machine in a standard PLC is not a safety function. Safety-related stopping and restart-prevention functions belong in a safety-rated controller or safety relay certified for the required performance level or SIL (for example under ISO 13849 or IEC 61508). The standard program reads a status signal such as `xEStopOk` from the safety layer.
- Fault recovery paths are the least-exercised code and the most common source of unsafe or unrecoverable states. Test them explicitly.

---

### Diagnostics, Observability, and Industry 4.0 Integration

#### Transition Logging

Recording each transition with timestamp, source and destination state, dwell time, and fault code provides the raw data for diagnostics, OEE, and process analytics. A fixed-size ring buffer keeps memory deterministic and lets data survive short network outages (store and forward).

**Example**

```pascal
TYPE ST_TransitionLog :
STRUCT
    dwSeq   : DWORD;              // monotonically increasing sequence number
    dtStamp : DT;                 // from a synchronized clock
    eFrom   : E_StationState;
    eTo     : E_StationState;
    tDwell  : TIME;               // time spent in the state being left
    iFault  : INT;
END_STRUCT
END_TYPE

// In the commit block, before assigning eState := eNext:
IF eNext <> eState THEN
    aLog[iHead].dwSeq   := dwSeq;
    aLog[iHead].dtStamp := dtNow;
    aLog[iHead].eFrom   := eState;
    aLog[iHead].eTo     := eNext;
    aLog[iHead].tDwell  := fbDwell.ET;        // dedicated stopwatch restarted on every entry
    aLog[iHead].iFault  := iFaultCode;
    iHead := (iHead + 1) MOD C_LOG_SIZE;
    dwSeq := dwSeq + 1;
END_IF
```

The sequence number lets a consumer detect gaps if buffer entries are overwritten before they are read.

#### Exposing State to Higher Layers

- **OPC UA:** Publish the state as an enumeration with human-readable strings, together with mode, fault code, and a transition timestamp. Where a recognized information model applies, use it. An OPC UA companion specification for PackML exists (OPC 30050) [Unverified, check the current release].
- **MQTT or similar:** Publish on state change rather than polling, with a retained "current state" message so new subscribers get the latest value.
- **Time synchronization:** Use a synchronized clock (NTP or PTP) so timestamps from different machines can be correlated.

**Example**

```json
{
  "timestamp": "2026-10-04T08:15:32.120Z",
  "equipment": "Line1/Station3",
  "mode": "Production",
  "stateCurrent": "Execute",
  "statePrevious": "Starting",
  "faultCode": 0,
  "previousStateDwellMs": 5230,
  "sequence": 48211
}
```

#### OEE from State Data

Time-in-state data supports Overall Equipment Effectiveness (OEE):

$$A = \frac{T_{run}}{T_{planned}} \qquad P = \frac{N_{total}\cdot T_{ideal}}{T_{run}} \qquad Q = \frac{N_{good}}{N_{total}} \qquad OEE = A \cdot P \cdot Q$$

where $T_{run}$ is the time in a producing state such as Execute, $T_{planned}$ is the planned production time, $T_{ideal}$ is the ideal cycle time, and $N_{good}$ and $N_{total}$ are good and total product counts.

**Example**: For $T_{planned} = 480\ \text{min}$ and 48 min of downtime, $T_{run} = 432\ \text{min} = 25{,}920\ \text{s}$, so $A = 0.9$. With $N_{total} = 22{,}000$, $T_{ideal} = 1\ \text{s}$, and $N_{good} = 21{,}560$:

$$P = \frac{22000 \cdot 1}{25920} \approx 0.849 \qquad Q = \frac{21560}{22000} = 0.98 \qquad OEE \approx 0.9 \cdot 0.849 \cdot 0.98 \approx 0.749$$

A consistent state model matters here: if different machines map their states to "running" differently, OEE values are not comparable.

#### Command Security

A state machine that accepts remote commands is also an attack surface. Recommended practices include:

- Accept remote commands through authenticated, authorized interfaces only.
- Validate each command against the current mode and state, so that illegal commands are rejected rather than queued.
- Rate-limit commands and log every accepted and rejected command with source identity.
- Keep safety-relevant commands (such as abort) available locally regardless of network status.

These practices align with IEC 62443 principles. Concrete mechanisms depend on the platform.

#### Digital Twin and Virtual Commissioning

- The state machine specification can be executed against a plant model before hardware exists, so that transitions, timeouts, and fault paths are exercised in simulation.
- Fault injection (stuck sensors, slow actuators, lost communication) in the simulated plant checks recovery logic.
- State and transition data from the real machine can drive the twin, keeping the virtual representation synchronized with the physical state.

---

### Verification and Testing

#### Coverage Targets

| Coverage level | Definition |
| --- | --- |
| State coverage | Every state is reached at least once |
| Transition coverage | Every transition fires at least once |
| Guard coverage | Each guard condition is tested true and false |
| Fault-path coverage | Every timeout, E-stop, and illegal-value path is exercised |
| Sequence coverage | Representative multi-step scenarios (normal, aborted, restarted) are run |

#### Example Test Cases

| Test | Given | When | Then |
| --- | --- | --- | --- |
| Normal cycle | Idle, part present, clamp open | Start edge, clamp closes, cycle completes, clamp opens | Idle to Clamping to Machining to Releasing to Idle |
| Clamp timeout | Clamping, clamp sensor never true | Time exceeds 2 s | Faulted with fault code 10 |
| Held start button | Idle with Start held TRUE | Several scans | Exactly one transition occurs |
| E-stop in Machining | Machining | `xEStopOk` goes FALSE | Faulted with fault code 1, machining output FALSE |
| Illegal state | State forced to an undefined value | One scan | Faulted with fault code 99 |
| Guarded reset | Faulted, clamp not open | Reset pressed | Remains Faulted |
| Power cycle | Machining, then controller restart | Warm or cold start | Defined start state per policy, with no automatic motion |

#### Testability Practices

- **Injectable time:** Where unit tests cannot wait real time, pass a time base into the state machine, or drive timers from a scan counter that the test harness controls.
- **State forcing:** Allow tests to set the state variable directly, to reach rarely visited states and to test illegal values.
- **Unit-test frameworks:** Platform tools such as the CODESYS Test Manager, TcUnit for TwinCAT, and the TIA Test Suite (edition-dependent) can automate these cases.
- **Model checking:** Safety and liveness properties can be checked on a model or on translated PLC code with tools such as nuXmv, UPPAAL, or PLCverif [Unverified language and platform coverage]. Example properties in temporal logic:

$$\mathbf{G}\,\bigl(\mathrm{eState}=\mathrm{Faulted} \rightarrow \lnot\,\mathrm{xMachineCmd}\bigr)$$



$$\mathbf{G}\,\bigl(\mathrm{eState}=\mathrm{Clamping} \rightarrow \mathbf{F}\,(\mathrm{eState}\neq\mathrm{Clamping})\bigr)$$

The first is a safety property (the machining output is never on in Faulted). The second is a liveness property (the machine never remains in Clamping forever), which holds only because of the Clamping timeout.

---

### Pattern Comparison and Selection

| Criterion | CASE state machine | Transition table | Step sequencer | SFC and Grafcet | HSM and PackML | OOP State pattern |
| --- | --- | --- | --- | --- | --- | --- |
| Best for | Equipment control | Configurable logic | Linear sequences | Concurrency and visibility | Machine-level control | Large reusable machines |
| Concurrency | Manual | Manual | Poor | Native | Via regions | Via multiple contexts |
| Readability for operators | Medium | Medium | Medium | High (graphical) | High if standardized | Low to medium |
| Scalability | Medium | High | Low | Medium | High | High |
| Unit testability | Medium | High | Medium | Medium | Medium | High |
| Platform availability | Universal | Universal | Universal | Most platforms | Universal (custom or library) | Third Edition OOP runtimes only |

```mermaid
flowchart TD
    S["Define sequence behavior"] --> Q1{"Strictly linear steps with few branches?"}
    Q1 -->|"Yes"| P1["Step sequencer: integer step counter"]
    Q1 -->|"No"| Q2{"True concurrency or AND-joins?"}
    Q2 -->|"Yes"| P2["SFC or Grafcet-style token model"]
    Q2 -->|"No"| Q3{"Many events, several modes, nested states?"}
    Q3 -->|"Yes"| P3["Hierarchical state machine, PackML style"]
    Q3 -->|"No"| Q4{"Behavior configured by data or generated?"}
    Q4 -->|"Yes"| P4["Transition table"]
    Q4 -->|"No"| P5["Enumerated CASE state machine"]
```

#### Vendor Implementation Notes

| Pattern | TIA Portal | Studio 5000 | CODESYS | TwinCAT |
| --- | --- | --- | --- | --- |
| CASE state machine | SCL `CASE` with named constants. Native enumerations are version-dependent [Unverified] | ST `CASE` on `DINT` with constants or alias tags | `ENUM` and `CASE` | `ENUM` and `CASE` |
| Transition table | Array of PLC data types | Array of user-defined types | Array of `STRUCT` | Array of `STRUCT` |
| Step sequencer | Integer step in an instance DB | `DINT` step, SQO for fixed output tables | Integer step | Integer step |
| SFC | S7-GRAPH (S7-1500) | SFC language in Logix Designer | SFC editor with control flags | SFC editor |
| HSM and PackML | Custom function blocks | Phase Manager, sample code | Libraries and templates [Unverified] | Libraries and templates [Unverified] |
| OOP State pattern | Not available as interfaces and inheritance | Not available | Available | Available |

---

### Anti-Patterns and Best Practices

**Key Points**

- **Boolean soup:** Using many independent flags in place of an explicit state creates hidden, unreachable, and contradictory states. Use one state variable or one-hot flags with a defined structure.
- **Multiple writers:** Assigning the state variable from several places makes behavior depend on statement order. Use a single commit point.
- **Skipped states:** Sequential `IF` statements that each assign the state can move through several states in one scan. Use `CASE` or `ELSIF`.
- **Lost edge events:** Responding to a button level instead of an edge, or missing a pulse shorter than the scan, produces repeated or missed transitions.
- **Latched outputs:** Setting outputs inside state branches without clearing them on exit leaves actuators on after the state ends.
- **Missing timeouts:** A state waiting on a sensor with no timeout can hang forever.
- **Open-loop assumptions:** Advancing because an output was commanded, without waiting for confirming feedback, hides failed actuators.
- **Retained state after power loss:** Resuming the previous state blindly can restart motion unexpectedly.
- **Unstable numbering:** Changing enumeration values between online changes can corrupt a running machine. Assign explicit values.
- **Deep nesting:** Deeply nested `IF` structures inside `CASE` branches become unreviewable. Move transition logic to named conditions or methods.

**Best practices**

- Prefer Moore outputs, decoded in one block from the committed state.
- Name transition conditions explicitly (for example `xClampConfirmed`) rather than embedding raw I/O in guards.
- Document every state with entry conditions, actions, exit conditions, and fault behavior.
- Expose state, step, time-in-state, and fault code for every sequence.
- Build reusable, versioned libraries for common state machines and test them once.
- Keep the state model identical across similar machines, so operators, maintenance staff, and data consumers see consistent behavior.

---

### Practice Exercises

1. **Station FSM.** Implement the clamp station using the enumerated CASE pattern and the transition-table pattern. Compare scan cost, code length, and ease of adding a "retry once" behavior to Clamping.
2. **Sequencer to SFC.** Convert the tank fill sequence from a step counter to an SFC with a parallel branch that runs the agitator and a temperature hold at the same time. Identify where the simultaneous convergence is required.
3. **Timeout design.** For a pneumatic cylinder with a measured maximum travel time of 0.8 s, a scan time of 12 ms, and a margin of 40 percent, compute $T_{to}$ and explain what can go wrong if the margin is too small or too large.
4. **PackML subset.** Implement the Idle, Starting, Execute, Holding, Held, Unholding, Stopping, Stopped, Aborting, and Aborted states, with commands and SC. Write test cases that confirm Abort is accepted from every state except Aborting and Aborted.
5. **Handshake fault injection.** Implement the four-phase handshake and write tests where the executor never acknowledges, acknowledges late, and drops the acknowledge early. Determine whether each case ends in a defined state.
6. **Process data.** Define a transition log for a station. Using a day of simulated state data, compute availability and OEE as in the example, and discuss what mapping of states to "running" you chose and why.
7. **Verification.** Write a safety property and a liveness property for the PackML subset in temporal logic, and explain which design features (timeouts, global transitions) make each property hold.

---

**Conclusion**

State machines and sequencers are the structural backbone of PLC logic in CPS and Industry 4.0 systems. The enumerated CASE machine is the default for equipment-level behavior. Transition tables suit data-driven logic, step sequencers suit short linear processes, SFC suits concurrency and visual diagnostics, and hierarchical models such as PackML organize machine-level modes and states. The OOP State pattern scales to large reusable machines where the platform supports it. Across all patterns, reliable behavior comes from the same fundamentals: a single writer for the state variable, snapshot evaluation within the scan cycle, outputs decoded from state, timeouts on every wait, explicit fault and recovery paths, and instrumentation that exposes state to operators and to higher-level systems. Platform-specific details differ and should be verified against the documentation for the exact software and firmware version in use.

**Related Topics**

- IEC 61131-3 Sequential Function Chart execution rules and conformance
- IEC 60848 Grafcet specification language
- IEC 61499 Execution Control Charts for distributed function blocks
- ISA-88 (IEC 61512) batch control and equipment phases
- ISA-TR88.00.02 PackML, PackTags, and OPC UA PackML information model
- ISA-95 integration of control state with MES and ERP
- Supervisory control theory (Ramadge–Wonham) and discrete-event systems
- Hybrid automata and mode-switching control in CPS
- Safety sequencing with safety PLCs (ISO 13849, IEC 61508, IEC 62061)
- Model checking and formal verification of PLC programs
- Virtual commissioning and fault injection with plant simulation
- Event-driven telemetry with OPC UA and MQTT for state and OEE reporting