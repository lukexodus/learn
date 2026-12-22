## Event Driven Programming Patterns


### Overview

A PLC executes a **cyclic scan**: read inputs, execute logic, write outputs, repeat. Much of what a control system must react to is not cyclic: a button press, a part arriving at a sensor, a message from a barcode reader, a motor trip, a timer expiring, a recipe download, a communication link dropping. These occurrences are **events**. An event is an instantaneous change or occurrence that the program must notice and respond to exactly once, as opposed to a **state** (a level) that is true for as long as a condition holds.

**Event-driven programming** structures the control logic around these occurrences. Instead of re-evaluating every condition on every scan and inferring what changed, the program:

1. **Detects** events (edges, threshold crossings, timeouts, message arrivals).
2. **Represents** them in a form that survives timing differences (pulses, latches, counters, queued records).
3. **Delivers** them to the logic that reacts (dispatchers, state machines, subscribers).
4. **Reacts** in a bounded, deterministic way and produces outputs.

This approach reduces coupling between program parts, makes behavior easier to test (events can be injected and replayed), and prevents the common failure modes of purely level-driven logic: missed pulses, repeated actions, and tangled interlocks.

**Key Points**

- A PLC is not interrupt-driven by default. Event-driven structure in a PLC is normally built **on top of the scan cycle**, with optional event or interrupt tasks for events that need faster response.
- An event shorter than the scan time (plus input filtering) can be missed. The scan time and input filter set the minimum detectable pulse width.
- A one-scan pulse bit is only reliable when producer and consumer run in the **same task** and in a known order. Across tasks or scan rates, use latches, counters, or queues.
- Detect each event in **one place**, give it an identity (an enumerated ID, a source, a timestamp, a sequence number), and route it through a defined path.
- Bound the work done per scan. A burst of events must not push the scan past the watchdog time.
- Every event path needs an explicit policy for **overflow**, **duplicates**, **unexpected events in a given state**, and **startup** (the first scan must not fabricate events).
- Code samples use IEC 61131-3 Structured Text in CODESYS-style syntax. Object-oriented features (interfaces, methods), task types, and system library names vary by platform and version, so verify against your vendor documentation.

---

### 1. Fundamentals

#### 1.1 Events versus States

| Aspect | State (level) | Event (occurrence) |
| --- | --- | --- |
| Duration | Persists while the condition holds | Instantaneous; acted on once |
| Typical signal | `bTankFull = TRUE` | Rising edge of `bTankFull` |
| Natural handling | Continuous logic, interlocks | Triggered actions, sequence advance |
| Failure mode if misused | Action repeats every scan | Action missed if event not captured |
| Example | "Guard is closed" | "Guard was just opened" |

Many requirements need both: a guard *state* inhibits motion, while a guard-opened *event* writes a log record and stops the sequence. Conflating the two is a frequent source of defects, such as a counter that increments on every scan while a sensor is covered instead of once per part.

#### 1.2 Event Sources in a PLC

| Source | Examples | Typical Detection |
| --- | --- | --- |
| Digital input change | Push button, proximity sensor, limit switch | Edge detection, optionally debounced |
| Analog threshold | Level high, temperature over limit | Comparison with hysteresis |
| Analog change of value | Reporting a value only when it moves by a deadband | Compare with last reported value |
| Timer | Fill timeout, cycle tick, watchdog | Timer output rising edge |
| Communication | Message received, connection lost, command written by SCADA | New-data flag, sequence counter, heartbeat |
| Internal state change | Sequence step completed, mode changed | Compare current and previous state |
| Fault and diagnostics | Drive fault, module failure, bus error | Diagnostic bits, system events |
| Startup and shutdown | First scan, warm restart, program download | System flag or startup routine |
| Hardware interrupt | Fast input, encoder registration, position capture | Event or interrupt task |
| Operator action | Acknowledge, reset, recipe select | HMI command bits, converted to events |

#### 1.3 Scan Timing and Event Latency

Inputs are normally sampled into an **input image** at the start of the scan, the program runs against that image, and outputs are written at the end. A real-world event that occurs just after the input image is taken is not seen until the next scan, and the resulting output is written at the end of that scan.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" role="img" font-family="Arial, sans-serif" font-size="12">
<title>Event Latency Across Scan Cycles (svg_diagram)</title>
<rect x="0" y="0" width="760" height="290" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Event Latency Across Scan Cycles (svg_diagram)</text>
<g stroke="#334155" stroke-width="1">
<rect x="40" y="60" width="40" height="50" fill="#bfdbfe" />
<rect x="80" y="60" width="140" height="50" fill="#bbf7d0" />
<rect x="220" y="60" width="40" height="50" fill="#fed7aa" />
<rect x="260" y="60" width="40" height="50" fill="#bfdbfe" />
<rect x="300" y="60" width="140" height="50" fill="#bbf7d0" />
<rect x="440" y="60" width="40" height="50" fill="#fed7aa" />
<rect x="480" y="60" width="40" height="50" fill="#bfdbfe" />
<rect x="520" y="60" width="140" height="50" fill="#bbf7d0" />
<rect x="660" y="60" width="40" height="50" fill="#fed7aa" />
</g>
<g text-anchor="middle" fill="#222222">
<text x="60" y="90">In</text>
<text x="150" y="90">Program</text>
<text x="240" y="90">Out</text>
<text x="280" y="90">In</text>
<text x="370" y="90">Program</text>
<text x="460" y="90">Out</text>
<text x="500" y="90">In</text>
<text x="590" y="90">Program</text>
<text x="680" y="90">Out</text>
<text x="150" y="130" fill="#475569">Scan N</text>
<text x="370" y="130" fill="#475569">Scan N+1</text>
<text x="590" y="130" fill="#475569">Scan N+2</text>
</g>
<line x1="84" y1="200" x2="84" y2="115" stroke="#b91c1c" stroke-width="2" />
<polygon points="84,112 79,124 89,124" fill="#b91c1c" />
<text x="84" y="218" text-anchor="middle" fill="#b91c1c">Event occurs just after</text>
<text x="84" y="233" text-anchor="middle" fill="#b91c1c">input image is taken</text>
<line x1="280" y1="200" x2="280" y2="115" stroke="#1d4ed8" stroke-width="2" stroke-dasharray="5,3" />
<polygon points="280,112 275,124 285,124" fill="#1d4ed8" />
<text x="280" y="218" text-anchor="middle" fill="#1d4ed8">Event first sampled</text>
<text x="280" y="233" text-anchor="middle" fill="#1d4ed8">(Scan N+1 input read)</text>
<line x1="470" y1="200" x2="470" y2="115" stroke="#15803d" stroke-width="2" />
<polygon points="470,112 465,124 475,124" fill="#15803d" />
<text x="470" y="218" text-anchor="middle" fill="#15803d">Output written at</text>
<text x="470" y="233" text-anchor="middle" fill="#15803d">end of Scan N+1</text>
<line x1="84" y1="256" x2="480" y2="256" stroke="#222222" stroke-width="1.5" />
<line x1="84" y1="250" x2="84" y2="262" stroke="#222222" stroke-width="1.5" />
<line x1="480" y1="250" x2="480" y2="262" stroke="#222222" stroke-width="1.5" />
<text x="282" y="275" text-anchor="middle" fill="#222222">Worst-case latency is approximately 2 x T_cycle, plus input filter and bus delays</text>
</svg>

A first-order estimate of worst-case response latency for an event handled in the main cyclic task is

$$L_{max} \approx T_{filter} + T_{bus} + 2\,T_{cycle}$$

where $T_{filter}$ is the input filter time, $T_{bus}$ is the I/O update delay, and $T_{cycle}$ is the task cycle time. Treat this as an estimate, because input and output update behavior (for example, immediate I/O instructions or synchronized fieldbus cycles) differs by platform.

To be reliably detected by a sampled input, a pulse must satisfy approximately

$$t_{pulse} > T_{cycle} + T_{filter}$$

and a signal that produces one rising edge per period can be tracked only if the period is at least two scans (one scan high, one scan low):

$$f_{max} < \frac{1}{2\,T_{cycle}}$$

For example, with $T_{cycle} = 10\ \text{ms}$ the maximum trackable edge rate is below 50 events per second per signal. Faster events (encoder pulses, high-speed registration marks) require hardware counters, capture inputs, or event or interrupt tasks.

#### 1.4 Choosing an Event Representation

| Representation | Description | Strengths | Weaknesses | Typical Use |
| --- | --- | --- | --- | --- |
| One-scan pulse bit | TRUE for exactly one scan | Simple, no clearing needed | Lost if consumer runs in a different task, rate, or earlier order | Same-task, same-scan reaction |
| Latched flag | Set by producer, cleared by consumer | Survives rate differences | Multiple writers can race; only one occurrence recorded | Operator commands, simple requests |
| Event counter | Producer increments, consumer tracks "seen" count | Counts multiple occurrences, tolerant of rate mismatch | No payload, no order between different event types | Part counting across tasks |
| Event queue | FIFO of event records with ID, timestamp, payload | Preserves order and data, absorbs bursts | Needs sizing and overflow policy | Sequencing, logging, command handling |
| Mailbox with sequence | Single record plus request and acknowledge counters | Safe handshake with an external client | One item at a time | SCADA and MES commands |
| Change-of-state with timestamp | State plus last-change time | Compact, good for diagnostics | Does not guarantee every transition is seen | Status monitoring |

#### 1.5 Event-Driven Pipeline in a Scan

```mermaid
flowchart TD
    A[Read inputs and communication data] --> B[Detect events: edges, thresholds, timers, messages]
    B --> C[Create event records and post to event queue]
    C --> D{Queue empty or budget used?}
    D -- No --> E[Dequeue next event]
    E --> F[Dispatch: state machines, handlers, subscribers]
    F --> D
    D -- Yes --> G[Run state actions and continuous logic]
    G --> H[Write outputs, update diagnostics]
    H --> A
```

The recommended scan order is **detect, then dispatch, then act**. Detection code only produces events. Reaction code only consumes them. Keeping those roles separate makes the program easier to read, test, and extend.

---

### 2. Event Detection Patterns

#### 2.1 Edge Detection

An edge is detected by comparing the current value with the value from the previous scan.

```pascal
bRise := bIn AND NOT bPrev;
bFall := NOT bIn AND bPrev;
bPrev := bIn;                 // update AFTER using bPrev
```

Standard function blocks `R_TRIG` and `F_TRIG` implement this. Each use needs its **own instance**, because the instance stores the previous value.

**Key Points**

- Call edge detectors **every scan**. An `R_TRIG` inside a block that executes only while its input is TRUE never observes the input fall, so it cannot produce a second edge.
- Do not share one edge-detector instance between two different signals.
- On the first scan, the stored previous value is typically FALSE, so an input that is already TRUE at startup produces a false rising edge. Initialize the previous value from the input.

**Example**: an edge detector that suppresses a false event on the first call.

```pascal
FUNCTION_BLOCK FB_EdgeDetect
VAR_INPUT
    bIn : BOOL;
END_VAR
VAR_OUTPUT
    bRise : BOOL;
    bFall : BOOL;
END_VAR
VAR
    bPrev : BOOL;
    bInit : BOOL;
END_VAR

IF NOT bInit THEN
    bPrev := bIn;            // adopt current level: no event on the first call
    bInit := TRUE;
END_IF

bRise := bIn AND NOT bPrev;
bFall := NOT bIn AND bPrev;
bPrev := bIn;
```

Platform equivalents (confirm exact behavior in your documentation):

| Platform | Edge Mechanism |
| --- | --- |
| CODESYS / TwinCAT | `R_TRIG`, `F_TRIG` function blocks |
| Siemens S7-1200/1500 | `R_TRIG`, `F_TRIG` blocks with an instance DB, or `P_TRIG` and `N_TRIG` instructions with a memory bit |
| Rockwell Logix 5000 | `ONS`, `OSR` (rising), `OSF` (falling), each needing its own storage bit |

#### 2.2 Debounced Events

Mechanical contacts bounce for milliseconds. A debounce stage requires the new level to persist for a time before it becomes the accepted state, and edges are produced from the accepted state.

```pascal
FUNCTION_BLOCK FB_DebouncedEvent
VAR_INPUT
    bIn : BOOL;
    tOn : TIME := T#20MS;       // must be longer than the task cycle time
    tOff : TIME := T#20MS;
END_VAR
VAR_OUTPUT
    bState : BOOL;
    bRise  : BOOL;
    bFall  : BOOL;
END_VAR
VAR
    tonOn  : TON;
    tonOff : TON;
    bPrev  : BOOL;
END_VAR

tonOn(IN := bIn AND NOT bState, PT := tOn);
tonOff(IN := NOT bIn AND bState, PT := tOff);

IF tonOn.Q THEN
    bState := TRUE;
ELSIF tonOff.Q THEN
    bState := FALSE;
END_IF

bRise := bState AND NOT bPrev;
bFall := NOT bState AND bPrev;
bPrev := bState;
```

If debounce times are shorter than the scan time, the timers add no filtering. Hardware input filters add to the total latency, so account for them in $T_{filter}$.

#### 2.3 Threshold Events with Hysteresis

A single threshold on a noisy analog signal produces repeated events as the value chatters around the limit. Use separate set and reset thresholds.

```pascal
bEvtHigh    := FALSE;
bEvtHighClr := FALSE;

IF NOT bHigh AND (rLevel >= rHighSet) THEN
    bHigh := TRUE;
    bEvtHigh := TRUE;                  // one-scan pulse: level became high
ELSIF bHigh AND (rLevel <= rHighReset) THEN
    bHigh := FALSE;
    bEvtHighClr := TRUE;               // one-scan pulse: level returned to normal
END_IF
```

The **hysteresis band** is $\Delta_h = x_{set} - x_{reset}$ and should exceed the expected peak-to-peak noise. Combine it with an on-delay for conditions that must persist before they count as events.

#### 2.4 Change-of-Value (Deadband) Events

To generate an event only when a value has moved meaningfully, compare it with the last reported value:

```pascal
bEvtCov := FALSE;
IF ABS(rValue - rLastReported) >= rDeadband THEN
    rLastReported := rValue;
    bEvtCov := TRUE;
END_IF
```

This reduces communication and logging traffic. The deadband is a trade-off: a larger deadband reduces events but increases the maximum unreported error by up to $\Delta_{db}$.

#### 2.5 Condition-Plus-Delay Events

For conditions that must be true for a minimum time to be meaningful (for example, "no flow for 5 s"), use an on-delay timer and take the rising edge of its output as the event:

```pascal
tonNoFlow(IN := bPumpRunning AND NOT bFlowOk, PT := T#5S);
rtNoFlow(CLK := tonNoFlow.Q);
IF rtNoFlow.Q THEN
    // post EVT_NO_FLOW
END_IF
```

#### 2.6 Startup and Restart Events

Programs often need to run initialization exactly once. Generate an explicit **startup event** rather than scattering first-scan tests through the code.

| Platform | First-Scan Indication |
| --- | --- |
| Generic (any platform) | A variable initialized TRUE and cleared at the end of the first scan |
| TwinCAT 3 | Task information structure with a first-cycle flag |
| Siemens S7-1200/1500 | Startup OB (OB100) or the initial-call indication in the cyclic OB |
| Rockwell Logix 5000 | `S:FS` system status bit, or a program-scoped one-shot |

```pascal
IF bFirstScan THEN
    // post EVT_STARTUP, clear queues, apply defaults
    bFirstScan := FALSE;
END_IF
```

Decide explicitly what a **warm restart** after power loss does with retained state, and whether a restart should clear pending events. Stale queued commands executing after a restart can be hazardous.

---

### 3. Event Delivery: Pulses, Latches, and Counters

#### 3.1 One-Scan Pulses and Their Limits

A pulse is valid in the scan in which it is generated. It works when the producer executes before the consumer in the **same task**:

```pascal
// Producer section (runs first)
bEvtPartPresent := rtPart.Q;

// Consumer section (runs later in the same task)
IF bEvtPartPresent THEN
    iPartCount := iPartCount + 1;
END_IF
```

It fails in these situations:

- The consumer is in a **slower task** and runs only every few producer scans, so it sees the pulse only if it happens to be TRUE at that moment.
- The consumer is called conditionally, and the pulse occurs while it is skipped.
- Execution order places the consumer **before** the producer, which delays the reaction by one scan. If the producer also clears the pulse at the top of its section, behavior depends on the exact order and must be documented.

#### 3.2 Latched Events with Acknowledgment

```pascal
// Producer: set only
IF bCondEdge THEN
    bEvtLatched := TRUE;
END_IF

// Consumer: handle and clear
IF bEvtLatched THEN
    // handle the event
    bEvtLatched := FALSE;
END_IF
```

A latch records that the event occurred **at least once**, but not how many times. If the producer sets the flag a second time before the consumer clears it, one occurrence is lost. When both sides write the same variable from different tasks, a set and a clear can overlap. Use the counter pattern instead.

#### 3.3 Event Counters

A counter pattern keeps one writer per variable. The producer increments a free-running counter. The consumer keeps its own "seen" counter and processes the difference.

```pascal
// Producer (any task): only this code writes udPartCount
udPartCount := udPartCount + 1;

// Consumer: only this code writes udPartSeen
udPending := udPartCount - udPartSeen;     // unsigned subtraction handles wrap-around
                                           // (typical runtime behavior; verify on your platform)
iBudget := 0;
WHILE (udPending > 0) AND (iBudget < 4) DO
    // handle one event
    udPartSeen := udPartSeen + 1;
    udPending := udPending - 1;
    iBudget := iBudget + 1;
END_WHILE
```

**Key Points**

- Single-writer-per-variable design avoids lost updates, provided reads and writes of the counter type are atomic on the platform. A 32-bit access is atomic on most 32-bit CPUs, but that is a platform property to confirm [Unverified for any specific controller].
- The counter loses ordering relative to other event types and carries no payload. For those needs, use a queue.
- Monitor `udPending` as a diagnostic: a rising backlog means the consumer is slower than the producer.

#### 3.4 Anti-Patterns

| Anti-Pattern | Consequence | Better Approach |
| --- | --- | --- |
| Using a level as an event (`IF bSensor THEN count := count + 1`) | Count increases every scan | Detect the edge, count once |
| Clearing the same flag in several places | Hard-to-trace missed events | One owner clears it |
| Event pulse consumed in a slower task | Intermittently lost events | Latch, counter, or queue |
| Edge detector in conditionally executed code | Edge missed or false edge on re-entry | Call detectors unconditionally every scan |
| Posting events from inside nested loops without limits | Queue floods, scan-time spikes | Per-scan event budget |
| No handling of events that are invalid in the current state | Hidden logic holes | Count and log ignored events |

---

### 4. Event Queue and Dispatcher

When several events can occur in the same scan, or when order and payload matter, use a queue of **event records**. (A queue is a fixed-capacity first-in, first-out buffer; here it is implemented as a ring buffer with a head index for writing, a tail index for reading, and a count.)

#### 4.1 Event Types and Record

```pascal
TYPE E_EventId :
(
    EVT_NONE          := 0,
    EVT_STARTUP       := 1,
    EVT_START         := 2,
    EVT_STOP          := 3,
    EVT_BOTTLE_IN_POS := 4,
    EVT_LEVEL_REACHED := 5,
    EVT_FILL_TIMEOUT  := 6,
    EVT_BOTTLE_LEFT   := 7,
    EVT_FAULT         := 8,
    EVT_RESET         := 9
) UINT;
END_TYPE
```

```pascal
TYPE ST_Event :
STRUCT
    eId       : E_EventId;
    udSeq     : UDINT;       // assigned when the event is queued
    udTimeMs  : UDINT;       // timestamp from a free-running millisecond counter
    diParam   : DINT;        // optional payload (fault code, count, value)
END_STRUCT
END_TYPE
```

```pascal
TYPE ST_EventQueue :
STRUCT
    aBuf       : ARRAY[0..31] OF ST_Event;   // capacity 32: keep equal to C_EVQ_SIZE
    iHead      : INT;
    iTail      : INT;
    iCount     : INT;
    iHighWater : INT;
    udDropped  : UDINT;
    udNextSeq  : UDINT := 1;
END_STRUCT
END_TYPE
```

#### 4.2 Put and Get Functions

Functions with `VAR_IN_OUT` parameters are portable across many IEC platforms, and they can be called repeatedly in one scan, unlike edge-triggered blocks.

```pascal
VAR_GLOBAL CONSTANT
    C_EVQ_SIZE : INT := 32;
END_VAR
```

```pascal
FUNCTION F_EvtPut : BOOL            // TRUE = stored, FALSE = dropped (queue full)
VAR_INPUT
    stEvt : ST_Event;
END_VAR
VAR_IN_OUT
    stQ : ST_EventQueue;
END_VAR

IF stQ.iCount < C_EVQ_SIZE THEN
    stQ.aBuf[stQ.iHead] := stEvt;
    stQ.aBuf[stQ.iHead].udSeq := stQ.udNextSeq;
    stQ.udNextSeq := stQ.udNextSeq + 1;
    stQ.iHead := (stQ.iHead + 1) MOD C_EVQ_SIZE;
    stQ.iCount := stQ.iCount + 1;
    IF stQ.iCount > stQ.iHighWater THEN
        stQ.iHighWater := stQ.iCount;
    END_IF
    F_EvtPut := TRUE;
ELSE
    stQ.udDropped := stQ.udDropped + 1;
    F_EvtPut := FALSE;
END_IF
```

```pascal
FUNCTION F_EvtGet : BOOL            // TRUE = stEvt holds a valid event
VAR_OUTPUT
    stEvt : ST_Event;
END_VAR
VAR_IN_OUT
    stQ : ST_EventQueue;
END_VAR

IF stQ.iCount > 0 THEN
    stEvt := stQ.aBuf[stQ.iTail];
    stQ.iTail := (stQ.iTail + 1) MOD C_EVQ_SIZE;
    stQ.iCount := stQ.iCount - 1;
    F_EvtGet := TRUE;
ELSE
    F_EvtGet := FALSE;
END_IF
```

```pascal
FUNCTION F_MakeEvent : ST_Event
VAR_INPUT
    eId     : E_EventId;
    diParam : DINT;
    udNow   : UDINT;
END_VAR

F_MakeEvent.eId := eId;
F_MakeEvent.diParam := diParam;
F_MakeEvent.udTimeMs := udNow;
```

#### 4.3 Dispatcher with a Per-Scan Budget

```pascal
FOR iBudget := 1 TO C_MAX_EVENTS_PER_SCAN DO
    bGot := F_EvtGet(stQ := stEventQ, stEvt => stCur);
    IF NOT bGot THEN
        EXIT;                              // queue empty
    END_IF

    CASE stCur.eId OF
        E_EventId.EVT_STARTUP:
            // initialize
        E_EventId.EVT_FAULT:
            // record and forward to the state machine
            ;
    ELSE
        ;
    END_CASE

    // forward to the state machine(s) interested in every event
    fbFsm(stEvt := stCur, bEvt := TRUE);
END_FOR
```

**Key Points**

- The budget bounds scan-time impact. Effective consumption capacity is $\mu \le C\_MAX\_EVENTS\_PER\_SCAN / T_{cycle}$ events per second.
- Stability requires that the long-term arrival rate $\lambda$ stays below the service rate $\mu$. A finite queue absorbs bursts only; it cannot absorb sustained overload.
- A first-order sizing estimate for a burst of $B$ events lasting $T_b$ is

$$N_{min} \approx B - \mu\,T_b$$

then add margin and verify with the queue's **high-water mark** during commissioning and fault tests.

- Stamp the sequence number and timestamp when the event is **posted**, not when it is processed, so the record reflects when the event happened rather than when the consumer got to it.
- A queue that is full drops events. Choose the policy deliberately. For commands and sequence events, count drops and raise an alarm. For monitoring-only data, dropping the oldest may be acceptable.

---

### 5. Event-Driven State Machines

A **state machine** holds one current state and changes state in response to events, with the transition defined by the pair (current state, event). This is the most important event-driven pattern in PLC programming because it replaces loose flags with a single, well-defined sequence.

#### 5.1 Transition Table

Example: a bottle filling station.

| Current State | Event | Next State | Action on Transition |
| --- | --- | --- | --- |
| Idle | `EVT_START` | WaitBottle | Start conveyor |
| WaitBottle | `EVT_BOTTLE_IN_POS` | Filling | Stop conveyor, open valve, start fill timer |
| WaitBottle | `EVT_STOP` | Idle | Stop conveyor |
| Filling | `EVT_LEVEL_REACHED` | Complete | Close valve |
| Filling | `EVT_FILL_TIMEOUT` | Fault | Close valve, raise alarm |
| Filling | `EVT_STOP` | Idle | Close valve |
| Complete | `EVT_BOTTLE_LEFT` | WaitBottle | Start conveyor |
| Any state | `EVT_FAULT` | Fault | Close valve, stop conveyor |
| Fault | `EVT_RESET` | Idle | Clear alarm |

Any (state, event) pair not in the table is **ignored and counted**. This is a conscious design decision, not an omission.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> WaitBottle: START
    WaitBottle --> Filling: BOTTLE_IN_POS
    WaitBottle --> Idle: STOP
    Filling --> Complete: LEVEL_REACHED
    Filling --> Fault: FILL_TIMEOUT
    Filling --> Idle: STOP
    Complete --> WaitBottle: BOTTLE_LEFT
    Idle --> Fault: FAULT
    WaitBottle --> Fault: FAULT
    Filling --> Fault: FAULT
    Complete --> Fault: FAULT
    Fault --> Idle: RESET
```

#### 5.2 Implementation

```pascal
TYPE E_FillState : (Idle := 0, WaitBottle, Filling, Complete, Fault) UINT; END_TYPE
```

```pascal
FUNCTION_BLOCK FB_FillerFsm
VAR_INPUT
    stEvt : ST_Event;
    bEvt  : BOOL;                 // TRUE when stEvt holds a new event for this call
END_VAR
VAR_OUTPUT
    eState        : E_FillState := E_FillState.Idle;
    bConveyorRun  : BOOL;
    bValveOpen    : BOOL;
    bFaultLamp    : BOOL;
    bStateChanged : BOOL;         // valid for this call only
    udIgnored     : UDINT;        // events with no transition in the current state
END_VAR
VAR
    ePrev    : E_FillState;
    bHandled : BOOL;
END_VAR

bStateChanged := FALSE;

IF bEvt THEN
    ePrev := eState;
    bHandled := FALSE;

    IF stEvt.eId = E_EventId.EVT_FAULT THEN            // applies in every state
        eState := E_FillState.Fault;
        bHandled := TRUE;
    ELSE
        CASE eState OF
            E_FillState.Idle:
                IF stEvt.eId = E_EventId.EVT_START THEN
                    eState := E_FillState.WaitBottle;
                    bHandled := TRUE;
                END_IF

            E_FillState.WaitBottle:
                IF stEvt.eId = E_EventId.EVT_BOTTLE_IN_POS THEN
                    eState := E_FillState.Filling;
                    bHandled := TRUE;
                ELSIF stEvt.eId = E_EventId.EVT_STOP THEN
                    eState := E_FillState.Idle;
                    bHandled := TRUE;
                END_IF

            E_FillState.Filling:
                IF stEvt.eId = E_EventId.EVT_LEVEL_REACHED THEN
                    eState := E_FillState.Complete;
                    bHandled := TRUE;
                ELSIF stEvt.eId = E_EventId.EVT_FILL_TIMEOUT THEN
                    eState := E_FillState.Fault;
                    bHandled := TRUE;
                ELSIF stEvt.eId = E_EventId.EVT_STOP THEN
                    eState := E_FillState.Idle;
                    bHandled := TRUE;
                END_IF

            E_FillState.Complete:
                IF stEvt.eId = E_EventId.EVT_BOTTLE_LEFT THEN
                    eState := E_FillState.WaitBottle;
                    bHandled := TRUE;
                END_IF

            E_FillState.Fault:
                IF stEvt.eId = E_EventId.EVT_RESET THEN
                    eState := E_FillState.Idle;
                    bHandled := TRUE;
                END_IF
        END_CASE
    END_IF

    IF NOT bHandled THEN
        udIgnored := udIgnored + 1;
    END_IF
    bStateChanged := (eState <> ePrev);
END_IF

// Outputs are a function of the state only (Moore style): they cannot be left
// inconsistent with the state, and every exit path turns the valve off.
bConveyorRun := (eState = E_FillState.WaitBottle) OR (eState = E_FillState.Complete);
bValveOpen   := (eState = E_FillState.Filling);
bFaultLamp   := (eState = E_FillState.Fault);
```

**Key Points**

- Deriving outputs from the state, rather than setting and resetting them inside transitions, avoids "stuck output" defects when a transition path is missed.
- Events that apply to every state (fault, emergency stop) are handled first, before the per-state logic.
- Transition guards (extra conditions that must also hold) can be added to the `IF` for a transition. Keep guards free of side effects.
- Entry and exit actions (for example, start a timer on entering `Filling`) can be implemented by detecting `bStateChanged` or by deriving timers from the state, as shown in Section 12.
- Count ignored events (`udIgnored`). A growing count during commissioning usually reveals a mis-wired sensor or a missed requirement.

#### 5.3 Hierarchical and Concurrent Machines

Large machines are built from several small state machines (for example, mode manager, conveyor, filler, labeler) that each receive the same event stream and ignore events that do not concern them. A **mode manager** (Manual, Auto, Fault, Maintenance) can gate which events the lower machines receive:

```pascal
IF eMode = E_Mode.Auto THEN
    fbFiller(stEvt := stCur, bEvt := TRUE);
END_IF
```

Define explicitly what happens to a lower-level machine when its mode is left (for example, an `EVT_ABORT` that returns it to a safe state).

---

### 6. Observer and Publish-Subscribe Patterns

The **observer** pattern lets several independent parts of the program react to the same event without the event source knowing who they are. A **bus** (or event hub) stores the subscribers and delivers each event to each interested one.

```mermaid
sequenceDiagram
    participant S as Event source
    participant B as Event bus
    participant F as Filler state machine
    participant L as Event logger
    participant H as HMI alarm handler
    S->>B: Publish event
    B->>F: OnEvent
    B->>L: OnEvent
    B->>H: OnEvent
    F-->>B: handled
    L-->>B: handled
    H-->>B: handled
```

#### 6.1 Interface-Based Implementation (Object-Oriented IEC 61131-3)

Platforms that support interfaces and methods (CODESYS, TwinCAT 3, and others) can implement the pattern directly. The textual form below is illustrative: in the development environments, interfaces and methods are usually separate objects in the project tree.

```pascal
INTERFACE I_EventListener
// Method declaration:
// METHOD OnEvent : BOOL
// VAR_INPUT
//     stEvt : ST_Event;
// END_VAR
```

```pascal
FUNCTION_BLOCK FB_EventLogger IMPLEMENTS I_EventListener
VAR
    udLogged : UDINT;
END_VAR

// METHOD OnEvent : BOOL
// VAR_INPUT stEvt : ST_Event; END_VAR
//     udLogged := udLogged + 1;
//     // write stEvt to a log buffer
//     OnEvent := TRUE;
```

```pascal
FUNCTION_BLOCK FB_EventBus
VAR
    aListener : ARRAY[0..7] OF I_EventListener;
    iNum      : INT;
END_VAR

// METHOD Subscribe : BOOL
// VAR_INPUT ipListener : I_EventListener; END_VAR
//     IF (iNum < 8) AND (ipListener <> 0) THEN
//         aListener[iNum] := ipListener;
//         iNum := iNum + 1;
//         Subscribe := TRUE;
//     END_IF

// METHOD Publish
// VAR_INPUT stEvt : ST_Event; END_VAR
// VAR i : INT; bHandled : BOOL; END_VAR
//     FOR i := 0 TO iNum - 1 DO
//         bHandled := aListener[i].OnEvent(stEvt := stEvt);
//     END_FOR
```

**Key Points**

- Subscribe once during initialization (for example, on the startup event), not every scan.
- Instance addresses may change on a program download or online change, which can invalidate stored interface references. Re-subscribe after such operations unless your platform documentation states otherwise [Unverified].
- Listener methods run inside the publishing scan. They must be short, must not block, and must not publish unbounded follow-up events.
- The order in which subscribers are called is the array order. Do not rely on it unless it is documented and tested.

#### 6.2 Portable Alternative: Subscription Masks

Where interfaces are unavailable (for example, many Siemens and Rockwell projects), use a **bit mask** per handler, with each bit corresponding to an event ID, and call each handler explicitly from the dispatcher:

```pascal
// Each handler declares which events it wants
dwMaskLogger := SHL(DWORD#1, E_EventId.EVT_FAULT) OR SHL(DWORD#1, E_EventId.EVT_RESET);

// Dispatcher
IF (dwMaskLogger AND SHL(DWORD#1, UINT_TO_INT(stCur.eId))) <> 0 THEN
    fbLogger(stEvt := stCur, bEvt := TRUE);
END_IF
```

The conversion between the enumeration and the shift count requires a cast whose exact form depends on the platform. The mask approach limits the design to as many event IDs as the mask has bits (32 for a `DWORD`).

---

### 7. Time-Driven Events

#### 7.1 Timeouts as Events

A timeout is the event "the expected response did not arrive in time." It should be derived from the state rather than from loose timer logic, so that it starts and stops with the state.

```pascal
tonFill(IN := (fbFsm.eState = E_FillState.Filling), PT := T#8S);
rtFillTmo(CLK := tonFill.Q);
IF rtFillTmo.Q THEN
    bOk := F_EvtPut(stEvt := F_MakeEvent(E_EventId.EVT_FILL_TIMEOUT, 0, udNowMs), stQ := stEventQ);
END_IF
```

Leaving the state resets the timer automatically, so a timeout event cannot fire after the operation has completed.

#### 7.2 Periodic Events Without Drift

A periodic event (for example, a 1 s log tick) computed from a free-running millisecond counter keeps its phase, instead of accumulating error as a retriggered timer does.

```pascal
FUNCTION_BLOCK FB_PeriodicEvent
VAR_INPUT
    bEnable    : BOOL;
    udNowMs    : UDINT;            // free-running millisecond counter
    udPeriodMs : UDINT;
END_VAR
VAR_OUTPUT
    bTick     : BOOL;              // one-scan pulse
    udMissed  : UDINT;             // periods skipped because the scan ran late
END_VAR
VAR
    udLast    : UDINT;
    bRunning  : BOOL;
END_VAR

bTick := FALSE;

IF NOT bEnable THEN
    bRunning := FALSE;
    RETURN;
END_IF

IF NOT bRunning THEN
    udLast := udNowMs;
    bRunning := TRUE;
    RETURN;
END_IF

IF (udNowMs - udLast) >= udPeriodMs THEN       // unsigned subtraction tolerates counter wrap
    bTick := TRUE;
    udLast := udLast + udPeriodMs;             // keep phase
    IF (udNowMs - udLast) >= udPeriodMs THEN   // more than one period late: resynchronize
        udMissed := udMissed + 1;
        udLast := udNowMs;
    END_IF
END_IF
```

The time resolution of the event is limited by the task cycle time: a tick can be late by up to $T_{cycle}$. The millisecond counter comes from the platform's system library, and a 32-bit millisecond counter wraps after about 49.7 days, which the unsigned subtraction handles on typical runtimes [Unverified for all platforms].

#### 7.3 Watchdog and Heartbeat Events

To detect a stalled remote device or a dropped link, the remote side increments a counter periodically, and the PLC raises an event if that counter stops changing.

```pascal
bBeatChanged := (udRemoteBeat <> udLastBeat);
udLastBeat := udRemoteBeat;
tonBeat(IN := NOT bBeatChanged, PT := tBeatTimeout);   // each change resets the timer
rtLinkLost(CLK := tonBeat.Q);
fFLinkOk(CLK := tonBeat.Q);                            // F_TRIG: link recovered when Q falls

IF rtLinkLost.Q THEN
    // post EVT_LINK_LOST
END_IF
IF fFLinkOk.Q THEN
    // post EVT_LINK_RESTORED
END_IF
```

Choose `tBeatTimeout` as several heartbeat periods so that a single delayed update does not trigger a false event.

---

### 8. Alarm and Event Lifecycle

Alarms are events with a **lifecycle**: raised, acknowledged, returned to normal. A state machine per alarm avoids lost or repeated annunciations.

```pascal
TYPE E_AlarmState :
(
    Normal := 0,
    ActiveUnack,          // active, not yet acknowledged
    ActiveAck,            // active, acknowledged
    RtnUnack              // returned to normal, not yet acknowledged
) UINT;
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_AlarmEvent
VAR_INPUT
    bCondition : BOOL;
    bAck       : BOOL;
    tOnDelay   : TIME := T#500MS;
END_VAR
VAR_OUTPUT
    eState   : E_AlarmState;
    bRaised  : BOOL;       // one-scan pulse: alarm became active
    bAcked   : BOOL;       // one-scan pulse: operator acknowledged
    bCleared : BOOL;       // one-scan pulse: alarm fully back to normal
END_VAR
VAR
    tonDelay : TON;
    rtAck    : R_TRIG;
END_VAR

tonDelay(IN := bCondition, PT := tOnDelay);
rtAck(CLK := bAck);
bRaised := FALSE;
bAcked := FALSE;
bCleared := FALSE;

CASE eState OF
    E_AlarmState.Normal:
        IF tonDelay.Q THEN
            eState := E_AlarmState.ActiveUnack;
            bRaised := TRUE;
        END_IF

    E_AlarmState.ActiveUnack:
        IF rtAck.Q THEN
            eState := E_AlarmState.ActiveAck;
            bAcked := TRUE;
        ELSIF NOT bCondition THEN
            eState := E_AlarmState.RtnUnack;
        END_IF

    E_AlarmState.ActiveAck:
        IF NOT bCondition THEN
            eState := E_AlarmState.Normal;
            bCleared := TRUE;
        END_IF

    E_AlarmState.RtnUnack:
        IF rtAck.Q THEN
            eState := E_AlarmState.Normal;
            bAcked := TRUE;
            bCleared := TRUE;
        ELSIF tonDelay.Q THEN                 // condition came back before acknowledgment
            eState := E_AlarmState.ActiveUnack;
            bRaised := TRUE;
        END_IF
END_CASE
```

The pulses `bRaised`, `bAcked`, and `bCleared` are converted into queued events (with the alarm number as the payload) for logging and HMI delivery. This follows the commonly used four-state alarm model; adapt it to your site's alarm management standard.

---

### 9. Communication Events

#### 9.1 Message Arrival

Communication function blocks usually provide a "new data" or "done" output that is TRUE for one or more scans. Convert it into an event exactly once, then parse and validate the message in the handler:

```pascal
rtRx(CLK := fbRecv.bNewData);
IF rtRx.Q THEN
    bOk := F_EvtPut(stEvt := F_MakeEvent(E_EventId.EVT_MSG_RX, iRxLen, udNowMs), stQ := stEventQ);
END_IF
```

(`EVT_MSG_RX` would be added to `E_EventId` in applications with a message interface.) Treat received content as untrusted: validate length, framing, checksum, and value ranges before acting.

#### 9.2 Command Mailbox from SCADA, HMI, or MES

External clients write tags asynchronously, possibly across several scans. A **request counter and acknowledge counter** handshake prevents lost or doubled commands:

$$new\_request = (req\_counter \ne ack\_counter)$$

```pascal
IF udReqCounter <> udAckCounter THEN
    stCmdCopy := stCmdMailbox;                     // copy first
    bOk := F_EvtPut(stEvt := F_MakeEvent(EVT_START, stCmdCopy.diParam, udNowMs), stQ := stEventQ);
    IF bOk THEN
        udAckCounter := udReqCounter;              // acknowledge only after accepting
    END_IF
END_IF
```

The client may submit the next command only after `udAckCounter = udReqCounter`. If the queue is full, the acknowledge is withheld and the client sees back-pressure instead of a silent loss.

#### 9.3 Request/Response Correlation and Duplicates

| Situation | Detection | Handling |
| --- | --- | --- |
| Duplicate message | Sequence equals the last accepted | Ignore, optionally re-send the previous reply |
| Lost message | Sequence jumps by more than one | Count, raise a diagnostic, request retransmission if the protocol supports it |
| Out-of-order message | Sequence lower than expected | Discard or reorder within a small window |
| No reply | Per-request timeout expires | Retry up to a limit, then raise a failure event |
| Late reply after timeout | Request ID no longer pending | Discard |

Each request carries an **ID**. The response handler looks up the ID before acting, so late or duplicated replies cannot trigger the wrong action.

---

### 10. Event-Triggered Tasks and Interrupts

Some events must be handled faster than a normal scan allows. Many platforms provide task types that run when an event occurs, instead of on a fixed period.

| Platform | Mechanisms (names and availability vary by CPU family and version) |
| --- | --- |
| CODESYS | Cyclic, freewheeling, event, and external-event task types; an event task can be started by a variable or a system event |
| Beckhoff TwinCAT 3 | Real-time cyclic tasks at different cycle times and priorities, synchronized to the I/O cycle; trigger options depend on hardware and version |
| Siemens S7-1200/1500 | Startup OB, cyclic interrupt OBs, time-delay interrupt OBs, time-of-day OBs, hardware interrupt OBs, diagnostic error interrupt OB, time error OB |
| Rockwell Logix 5000 | Continuous, periodic, and event tasks; event task triggers include consumed tag, `EVENT` instruction, module input data change, axis registration, and motion events |
| Mitsubishi / Omron and others | Interrupt programs or tasks driven by input interrupts, scheduled timers, and power-off events |

**Rules for event and interrupt tasks**

- Keep the task body **short and deterministic**. Capture the data, set a flag or counter, and leave the rest to the main task.
- Do not call blocking or communication operations from a high-priority event task.
- Do not assume a multi-word structure is written atomically relative to a lower-priority task that may read it.
- Measure **jitter** and the worst-case execution time with the target controller, because preemption affects every lower-priority task.
- Guard against **event overrun**: if a trigger occurs again before the task finished, behavior (queued, merged, or flagged as overrun) is platform-specific. Check for overrun indicators in the documentation.

#### 10.1 Consistent Data Exchange Between Tasks

A **sequence counter (seqlock) pattern** lets a reader detect that it copied a record while the writer was updating it:

```pascal
// Writer (event task)
udSeq := udSeq + 1;          // odd value: write in progress
stShared := stNew;
udSeq := udSeq + 1;          // even value: record stable

// Reader (main task)
bOk := FALSE;
FOR iTry := 1 TO 3 DO
    udS1 := udSeq;
    IF (udS1 AND 1) = 0 THEN
        stCopy := stShared;
        udS2 := udSeq;
        IF udS1 = udS2 THEN
            bOk := TRUE;
            EXIT;
        END_IF
    END_IF
END_FOR
```

This technique relies on atomic counter access and on the compiler and CPU not reordering the accesses. Both are platform properties that must be confirmed [Unverified]. Where the platform supplies semaphores, atomic operations, or a mechanism to hand data between tasks at a controlled point, prefer those.

---

### 11. Flow Control: Rate Limiting, Coalescing, and Priority

#### 11.1 Event Storms

A faulty sensor or a chattering condition can generate thousands of events per second and starve the program. Defenses, in order of preference:

1. **Fix the source**: debounce, hysteresis, deadband, on-delay.
2. **Coalesce**: keep one pending flag per event type instead of one queue entry per occurrence, when only "something happened" matters.
3. **Rate-limit** the producer with a token bucket.
4. **Bound consumption** with a per-scan event budget.
5. **Detect and alarm** when the drop counter or queue fill level crosses a threshold.

#### 11.2 Token Bucket Rate Limiter

A bucket holds up to $B$ tokens and refills at one token per $T_{refill}$. Each event costs one token.

$$tokens \leftarrow \min\left(B,\; tokens + \left\lfloor \frac{\Delta t}{T_{refill}} \right\rfloor\right)$$

```pascal
FUNCTION_BLOCK FB_TokenBucket
VAR_INPUT
    bRequest    : BOOL;                // one request per call when TRUE
    udNowMs     : UDINT;
    udRefillMs  : UDINT := 100;       // milliseconds per token
    iBurst      : INT := 5;           // bucket capacity
END_VAR
VAR_OUTPUT
    bGrant    : BOOL;
    udDenied  : UDINT;
END_VAR
VAR
    iTokens   : INT;
    udLast    : UDINT;
    bInit     : BOOL;
    udElapsed : UDINT;
    udAdd     : UDINT;
END_VAR

IF NOT bInit THEN
    iTokens := iBurst;
    udLast := udNowMs;
    bInit := TRUE;
END_IF

IF udRefillMs > 0 THEN
    udElapsed := udNowMs - udLast;
    IF udElapsed >= udRefillMs THEN
        udAdd := udElapsed / udRefillMs;
        udLast := udLast + udAdd * udRefillMs;
        IF udAdd > 1000 THEN
            udAdd := 1000;                         // clamp before converting to INT
        END_IF
        iTokens := iTokens + UDINT_TO_INT(udAdd);
        IF iTokens > iBurst THEN
            iTokens := iBurst;
        END_IF
    END_IF
END_IF

bGrant := FALSE;
IF bRequest THEN
    IF iTokens > 0 THEN
        iTokens := iTokens - 1;
        bGrant := TRUE;
    ELSE
        udDenied := udDenied + 1;
    END_IF
END_IF
```

#### 11.3 Priority Between Events

When urgent events (emergency stop, fault) must not wait behind routine ones, use **separate queues per priority** and serve the highest non-empty queue first, with an aging rule if low-priority starvation would be a problem. Safety-related reactions should never depend on a software queue. Use the hard-wired or safety-rated path, and treat the software event as a notification.

---

### 12. Ordering, Timestamps, and Sequence of Events

- Events detected in the same scan have **no true time order**. Their recorded order is the order of the detection code, so document and keep that order stable.
- Scan-level timestamps have an uncertainty of about $\pm T_{cycle}$ relative to the true occurrence time.
- When sub-scan resolution is required (for example, sequence-of-events recording in power or process plants), use **time-stamped input modules** or hardware capture, and treat the PLC scan only as the transport.
- Always record both a **sequence number** and a **timestamp**. The sequence number gives a strict order for events that share a timestamp.
- Use a monotonic millisecond counter for durations and intervals. Use real-time clock values only for display and logging, because clock adjustments (synchronization, daylight saving) can move them backward or forward.

---

### 13. Complete Worked Example: Bottle Filling Station

**Requirement.** A station fills one bottle at a time. An operator presses Start to begin cycling. A conveyor advances bottles until a sensor reports one in position. The valve opens until a level switch signals full. If the level switch does not respond within 8 s, the station faults. Stop returns the station to idle. A detected fault requires an explicit reset.

**Architecture**

1. Debounced input events produce records for the event queue.
2. A timeout derived from the `Filling` state posts `EVT_FILL_TIMEOUT`.
3. A dispatcher forwards queued events to `FB_FillerFsm` (Section 5.2), within a per-scan budget.
4. State-derived outputs drive the conveyor, valve, and fault lamp.

```pascal
PROGRAM PRG_Filler
VAR_INPUT
    xStartPb     : BOOL;
    xStopPb      : BOOL;
    xResetPb     : BOOL;
    xBottlePos   : BOOL;
    xLevelFull   : BOOL;
    xDriveFault  : BOOL;
END_VAR
VAR_OUTPUT
    yConveyor    : BOOL;
    yValve       : BOOL;
    yFaultLamp   : BOOL;
END_VAR
VAR
    udNowMs      : UDINT;                // from the platform's millisecond counter
    stEventQ     : ST_EventQueue;
    stCur        : ST_Event;
    bGot         : BOOL;
    bOk          : BOOL;
    iBudget      : INT;
    bFirstScan   : BOOL := TRUE;

    fbDbStart    : FB_DebouncedEvent;
    fbDbStop     : FB_DebouncedEvent;
    fbDbReset    : FB_DebouncedEvent;
    fbDbBottle   : FB_DebouncedEvent;
    fbDbLevel    : FB_DebouncedEvent;
    rtFault      : R_TRIG;

    tonFill      : TON;
    rtFillTmo    : R_TRIG;

    fbFsm        : FB_FillerFsm;
END_VAR
VAR CONSTANT
    C_MAX_EVENTS_PER_SCAN : INT := 8;
END_VAR

// ---------- 1. Detect events and post them ----------
IF bFirstScan THEN
    bOk := F_EvtPut(stEvt := F_MakeEvent(E_EventId.EVT_STARTUP, 0, udNowMs), stQ := stEventQ);
    bFirstScan := FALSE;
END_IF

fbDbStart(bIn := xStartPb);
fbDbStop(bIn := xStopPb);
fbDbReset(bIn := xResetPb);
fbDbBottle(bIn := xBottlePos);
fbDbLevel(bIn := xLevelFull);
rtFault(CLK := xDriveFault);

IF fbDbStart.bRise THEN
    bOk := F_EvtPut(stEvt := F_MakeEvent(E_EventId.EVT_START, 0, udNowMs), stQ := stEventQ);
END_IF
IF fbDbStop.bRise THEN
    bOk := F_EvtPut(stEvt := F_MakeEvent(E_EventId.EVT_STOP, 0, udNowMs), stQ := stEventQ);
END_IF
IF fbDbReset.bRise THEN
    bOk := F_EvtPut(stEvt := F_MakeEvent(E_EventId.EVT_RESET, 0, udNowMs), stQ := stEventQ);
END_IF
IF fbDbBottle.bRise THEN
    bOk := F_EvtPut(stEvt := F_MakeEvent(E_EventId.EVT_BOTTLE_IN_POS, 0, udNowMs), stQ := stEventQ);
END_IF
IF fbDbBottle.bFall THEN
    bOk := F_EvtPut(stEvt := F_MakeEvent(E_EventId.EVT_BOTTLE_LEFT, 0, udNowMs), stQ := stEventQ);
END_IF
IF fbDbLevel.bRise THEN
    bOk := F_EvtPut(stEvt := F_MakeEvent(E_EventId.EVT_LEVEL_REACHED, 0, udNowMs), stQ := stEventQ);
END_IF
IF rtFault.Q THEN
    bOk := F_EvtPut(stEvt := F_MakeEvent(E_EventId.EVT_FAULT, 1, udNowMs), stQ := stEventQ);
END_IF

// Timeout event derived from the state
tonFill(IN := (fbFsm.eState = E_FillState.Filling), PT := T#8S);
rtFillTmo(CLK := tonFill.Q);
IF rtFillTmo.Q THEN
    bOk := F_EvtPut(stEvt := F_MakeEvent(E_EventId.EVT_FILL_TIMEOUT, 0, udNowMs), stQ := stEventQ);
END_IF

// ---------- 2. Dispatch (bounded) ----------
FOR iBudget := 1 TO C_MAX_EVENTS_PER_SCAN DO
    bGot := F_EvtGet(stQ := stEventQ, stEvt => stCur);
    IF NOT bGot THEN
        EXIT;
    END_IF
    fbFsm(stEvt := stCur, bEvt := TRUE);
END_FOR

// Call once with no event so the outputs are refreshed even when nothing was dispatched
fbFsm(bEvt := FALSE);

// ---------- 3. Outputs ----------
yConveyor  := fbFsm.bConveyorRun;
yValve     := fbFsm.bValveOpen;
yFaultLamp := fbFsm.bFaultLamp;
```

**Output**: an example event trace for one normal cycle followed by a timeout fault (times are illustrative).

| Time (ms) | Event | State Before | State After | Valve | Conveyor |
| --- | --- | --- | --- | --- | --- |
| 0 | `EVT_STARTUP` | Idle | Idle (ignored, counted) | Off | Off |
| 1500 | `EVT_START` | Idle | WaitBottle | Off | On |
| 2800 | `EVT_BOTTLE_IN_POS` | WaitBottle | Filling | On | Off |
| 5100 | `EVT_LEVEL_REACHED` | Filling | Complete | Off | On |
| 6400 | `EVT_BOTTLE_LEFT` | Complete | WaitBottle | Off | On |
| 8000 | `EVT_BOTTLE_IN_POS` | WaitBottle | Filling | On | Off |
| 16000 | `EVT_FILL_TIMEOUT` | Filling | Fault | Off | Off |
| 21000 | `EVT_RESET` | Fault | Idle | Off | Off |

**Key Points**

- `EVT_STARTUP` is posted but the filler ignores it. The ignored counter increments by one at power-up. Treat that as expected, or add an explicit no-op branch to keep the diagnostic counter meaningful.
- The valve output is a function of the state alone, so every path out of `Filling` (level reached, timeout, stop, fault) closes it.
- The timeout event is posted in the scan after the 8 s timer elapses and is dispatched in the same scan it is posted (producers run before the dispatcher), so no extra latency beyond the timer's own resolution is added.
- If an event is lost because the queue is full, `stEventQ.udDropped` increments. The program should alarm on any non-zero value.
- The fault output of the drive is a **notification** here. Any function that must protect people or equipment (stopping the drive on a fault) must be implemented in hardware or in the safety system, not only through a software event.

---

### 14. Testing and Validation

An event-driven program is testable because its inputs are discrete records. Build a test mode in which events can be injected directly into the queue, bypassing the physical inputs.

| Test | Method | Expected Result |
| --- | --- | --- |
| Each transition in the table | Inject the event in the required state | Correct next state and outputs |
| Every (state, event) pair not in the table | Inject systematically | State unchanged, ignored counter increments |
| Event during a transition's own timeout | Inject at the boundary | No double transition |
| Burst larger than queue capacity | Post $2N$ events | Exactly $N$ queued, drop counter equals the rest, alarm raised |
| Burst larger than the per-scan budget | Post more than the budget | All events processed over successive scans, scan time stays bounded |
| Startup with inputs already active | Power-cycle with sensors covered | No false edge events |
| Input shorter than the scan time | Pulse generator | Documented behavior (missed or captured) matches design |
| Bouncing input | Simulated contact bounce | Exactly one event per actual press |
| Multi-task producer and consumer | Stress with the faster task generating events | No lost or duplicated events (counters agree) |
| Random event sequences (fuzz) | Pseudo-random IDs for many thousands of events | State is always a defined value, outputs never conflict, no scan overrun |
| Warm restart | Restart with events pending | Behavior matches the documented retention policy |

Useful techniques:

- **Event trace ring buffer**: keep the last 64 or 128 events (ID, timestamp, state before, state after) in a circular log that can be viewed after a fault.
- **Record and replay**: store a recorded event sequence and re-inject it in simulation to reproduce a field problem.
- **Invariant checks**: assert that outputs never contradict (for example, valve open and conveyor running) and that queue counts satisfy $N_{enq} - N_{deq} - N_{drop} = count$.

---

### 15. Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Event handled twice | Level used instead of edge, or edge detector instance shared | Use one edge detector per signal, call it every scan |
| Event occasionally missed | Pulse shorter than the scan, or pulse consumed in a slower task | Latch, counter, or queue; use a hardware or event task for fast signals |
| Action happens at startup without any input | First-scan false edge | Initialize edge detector state from the input, or start with an explicit startup event |
| State machine stuck | Event not valid in current state and no recovery event | Add timeouts and a fault or reset path, review ignored counter |
| Outputs left on after a fault | Outputs set in transitions rather than derived from state | Derive outputs from the state |
| Events arrive in the wrong order | Detection code order differs from the physical order, or events posted from multiple tasks | Fix producer order, use sequence numbers, one queue writer |
| Queue drops events | Consumer budget too small, burst larger than capacity, or storm from a chattering input | Check high-water mark, add debounce or hysteresis, adjust sizing |
| Scan time spikes | Many events handled in one scan, or heavy work inside handlers | Per-scan budget, move heavy work to a background state machine |
| Timeout fires after the operation completed | Timer not tied to the state | Derive timer input from the state so it resets on exit |
| Intermittent corruption of shared event data | Unsynchronized access between tasks | Single-writer design, sequence counter, or platform synchronization |
| Listener not called after a download | Stored interface references invalid | Re-subscribe on the startup event |
| Alarm re-annunciates repeatedly | Condition chattering around the limit | Hysteresis and on-delay before raising the event |

---

**Conclusion**

Event-driven programming in a PLC combines the deterministic scan cycle with explicit handling of occurrences. The reliable patterns are consistent: detect events once (with debounce, hysteresis, deadband, and startup handling), represent them in a form that matches the timing relationship between producer and consumer (pulse, latch, counter, or queue), deliver them through a bounded dispatcher to state machines and subscribers, and derive outputs from state so that every exit path is safe. Latency, minimum detectable pulse width, and maximum event rate follow directly from the scan time, so fast events require hardware capture or event tasks, and cross-task exchange requires single-writer discipline or platform synchronization. Backed by diagnostics (queue high-water mark, drop and ignored-event counters, an event trace) and by tests that inject events directly, the approach yields programs that are easier to understand, verify, and maintain. Task types, object-oriented features, and system function names differ across platforms, so confirm each mechanism against the vendor documentation and on the target controller.

**Related Topics**

- Finite state machine design and sequencing methods (SFC, step-based programming)
- Queues, ring buffers, and message buffer management
- Task configuration, priorities, interrupt OBs, and watchdog settings
- Timers, counters, and time-base handling
- Alarm management and alarm lifecycle standards
- Serial and Ethernet communication function blocks and protocol handling
- Checksums, CRC, and message validation
- Sequence-of-events recording and time synchronization
- Data logging and event historians
- Object-oriented programming in IEC 61131-3 (interfaces, methods, inheritance)
- Safety functions and the separation of safety logic from standard logic
- Unit testing, simulation, and fault injection for PLC code