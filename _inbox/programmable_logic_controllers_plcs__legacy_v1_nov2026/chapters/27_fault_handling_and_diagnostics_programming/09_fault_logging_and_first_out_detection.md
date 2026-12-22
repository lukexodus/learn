## Fault Logging and First Out Detection

Fault logging is the structured, time-ordered recording of fault events in a PLC. First out detection identifies which fault in a group of related faults occurred first, because that fault is the most likely starting point of a cascade. Together they cut troubleshooting time by separating the originating event from the consequential trips that follow it.

### Objectives

- Record every fault transition (raised, cleared, acknowledged, reset) with a sequence number and timestamp.
- Preserve the order of events so a maintenance technician can reconstruct what happened.
- Identify and hold the first fault of a cascade until it is deliberately reset.
- Keep the log bounded in memory and, where required, persistent across power cycles.
- Export fault data to HMI, SCADA, historian, or database systems.

### Core Terminology

| Term | Definition |
| --- | --- |
| **Fault** | An abnormal condition that stops, inhibits, or degrades a machine or process. |
| **Alarm** | A notification to the operator that a condition needs attention. It may or may not be a fault. |
| **Event** | Any logged state transition, including non-fault events such as acknowledge, reset, or power-up. |
| **First out** | The first fault detected in a related group. It is latched and flagged until reset. |
| **Consequential fault** | A fault caused by an earlier fault, for example "conveyor stopped" after "motor overload". |
| **Root cause** | The underlying reason for a fault chain. The first fault in time is not always the root cause. |
| **Sequence of Events (SOE)** | High-resolution timestamping of discrete state changes, often at the input module. |
| **Ring buffer** | A fixed-size circular array in which the newest record overwrites the oldest. |
| **Latching** | Holding a fault state after the triggering condition clears, until an explicit reset. |
| **Debounce** | A short on-delay that rejects transient noise before a condition is declared a fault. |

### The Fault Cascade Problem

When one component fails, downstream equipment often trips within milliseconds to seconds. Without first-out information, the operator sees many simultaneous alarms and must work out the origin by hand. Alarm floods are commonly defined in alarm-management practice (ISA-18.2 / IEC 62682 style guidance) as many alarms in a short interval, often cited as more than 10 alarms in 10 minutes per operator.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-label="Fault cascade timeline with first out identification">
<title>Fault Cascade Timeline with First Out Identification (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#bbbbbb" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Fault Cascade Timeline (svg_diagram)</text>
<line x1="50" y1="270" x2="730" y2="270" stroke="#333333" stroke-width="2" />
<text x="738" y="274" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">time</text>
<line x1="90" y1="70" x2="90" y2="270" stroke="#999999" stroke-dasharray="4 4" />
<line x1="230" y1="120" x2="230" y2="270" stroke="#999999" stroke-dasharray="4 4" />
<line x1="370" y1="170" x2="370" y2="270" stroke="#999999" stroke-dasharray="4 4" />
<line x1="510" y1="220" x2="510" y2="270" stroke="#999999" stroke-dasharray="4 4" />
<circle cx="90" cy="70" r="8" fill="#d62728" />
<text x="106" y="75" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">F101 Motor M1 overload</text>
<rect x="268" y="57" width="82" height="22" rx="4" fill="#d62728" />
<text x="309" y="73" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">FIRST OUT</text>
<circle cx="230" cy="120" r="8" fill="#1f77b4" />
<text x="246" y="125" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">F205 Low airflow</text>
<circle cx="370" cy="170" r="8" fill="#1f77b4" />
<text x="386" y="175" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">F310 Conveyor stopped</text>
<circle cx="510" cy="220" r="8" fill="#1f77b4" />
<text x="526" y="225" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">F411 Downstream starved</text>
<text x="90" y="292" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">t0</text>
<text x="230" y="292" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">t0 + 120 ms</text>
<text x="370" y="292" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">t0 + 400 ms</text>
<text x="510" y="292" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">t0 + 2.1 s</text>
<text x="380" y="316" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#555555">Not to scale. Only F101 is flagged first out; later faults are consequential and logged only.</text>
</svg>

### System Architecture

Fault handling is a pipeline. Raw signals are conditioned, edges are detected, events are written to a log, and a first-out arbiter locks the originating fault.

```mermaid
flowchart TD
    A["Read inputs and system time"] --> B["Condition signals: validity, debounce, raw edge tick"]
    B --> C{"Rising edge on fault i?"}
    C -- Yes --> D["Latch fault, set unacknowledged, write RAISED record"]
    D --> E{"First out already locked?"}
    E -- No --> F["Compare with candidate: earlier raw tick wins, TieRank breaks ties"]
    E -- Yes --> G["Consequential fault: log only"]
    C -- No --> H{"Falling edge on fault i?"}
    H -- Yes --> I["Write CLEARED record, keep latched"]
    H -- No --> J["No change"]
    F --> K{"Arbitration window elapsed?"}
    K -- Yes --> L["Lock first out, flag log record"]
    K -- No --> M["Keep collecting candidates"]
    G --> N["Process Ack and Reset requests"]
    I --> N
    J --> N
    L --> N
    M --> N
    N --> O["Publish outputs: first out ID, counts, log buffer"]
```

### Fault Data Model

#### Fault Definition Table

Each fault is defined by static configuration kept in a table or data block. The numbers below are illustrative.

| ID | Tag | Description | Severity | Debounce | TieRank | Latched |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | `ESTOP_CHAIN_OPEN` | Emergency stop chain open | Critical | 0 ms | 1 | Yes |
| 2 | `M1_OVERLOAD` | Motor M1 thermal overload | Fault | 20 ms | 10 | Yes |
| 3 | `AIR_LOW` | Low air pressure | Fault | 500 ms | 10 | Yes |
| 4 | `CONV_ZERO_SPEED` | Conveyor zero speed while commanded | Fault | 1000 ms | 50 | Yes |
| 5 | `DOWNSTREAM_STARVED` | Downstream station starved | Warning | 2000 ms | 90 | No |
| 6 | `DRIVE_COMM_LOSS` | Drive communication loss | Fault | 100 ms | 5 | Yes |

`TieRank` is a tie-breaker: when two faults are indistinguishable in time, the lower rank wins. Rank physical or upstream causes (E-stop, overload, comm loss) below symptoms (zero speed, starvation).

#### Record Structure

```pascal
VAR_GLOBAL CONSTANT
    C_NUM_FAULTS : INT := 32;   // number of fault points
    C_LOG_SIZE   : INT := 100;  // ring buffer depth
END_VAR

TYPE E_FaultEvent :
(
    FE_RAISED  := 1,
    FE_CLEARED := 2,
    FE_ACK     := 3,
    FE_RESET   := 4,
    FE_POWERUP := 5
) USINT;
END_TYPE

TYPE ST_FaultRecord :
STRUCT
    SeqNo      : UDINT;         // monotonic sequence number
    FaultId    : INT;           // index into the fault table
    Event      : E_FaultEvent;  // what happened
    WallClock  : DT;            // calendar time (back-dated to raw edge for RAISED)
    TickMs     : ULINT;         // monotonic millisecond tick of the event
    IsFirstOut : BOOL;          // TRUE on the record that won first-out arbitration
END_STRUCT
END_TYPE
```

**Key Points**

- Use a monotonic sequence number as the source of truth for ordering. Wall-clock time can jump when the clock is synchronized.
- Store a monotonic tick alongside the wall-clock time. The tick gives reliable interval arithmetic even if the real-time clock is adjusted.
- Enumeration syntax and storage size vary across PLC platforms. Verify against your runtime.

### Signal Conditioning Before Logging

Logging raw inputs directly produces false faults from electrical noise, contact bounce, and wire-break artifacts. Each fault input should pass through a conditioning block that checks channel health, debounces, and captures the tick of the raw edge.

```pascal
FUNCTION_BLOCK FB_FaultInput
VAR_INPUT
    Raw     : BOOL;                 // raw fault condition (TRUE = abnormal)
    Healthy : BOOL := TRUE;         // channel diagnostics OK
    TickMs  : ULINT;                // monotonic ms tick
    OnDelay : TIME := T#50ms;       // debounce time
END_VAR
VAR_OUTPUT
    Out      : BOOL;                // debounced, qualified fault
    EdgeTick : ULINT;               // tick of the raw rising edge that produced Out
END_VAR
VAR
    tOn      : TON;
    cond     : BOOL;
    condPrev : BOOL;
END_VAR

cond := Raw AND Healthy;

// Capture the raw edge BEFORE debouncing
IF cond AND NOT condPrev THEN
    EdgeTick := TickMs;
END_IF
condPrev := cond;

tOn(IN := cond, PT := OnDelay);
Out := tOn.Q;
```

#### Debounce Skew

Different faults use different debounce times. If the first-out decision uses the debounced output, a fault with a short debounce can appear to precede a fault with a long debounce that actually started earlier.

**Example**

- Fault A (low air) goes abnormal at tick 1000 ms and has a 500 ms debounce, so its debounced output rises at 1500 ms.
- Fault B (motor overload) goes abnormal at tick 1300 ms and has a 20 ms debounce, so its debounced output rises at 1320 ms.

Using debounced edges, B looks first. Using raw-edge ticks, A is first (1000 ms < 1300 ms). The solution is to order by raw-edge tick and to open an arbitration window so late-qualifying faults can still compete.

### First Out Detection Techniques

#### Technique 1: Latch-Inhibit Logic (Ladder)

This is the classic approach, in which the first fault latches a "first-out locked" bit that blocks all others. The structure below is shown as instruction mnemonics. Equivalent set/reset coils exist on other platforms.

```text
Rung 0010:  XIC(Fault_01)  XIO(FO_Locked)  OTL(FO_01)  OTL(FO_Locked)
Rung 0020:  XIC(Fault_02)  XIO(FO_Locked)  OTL(FO_02)  OTL(FO_Locked)
Rung 0030:  XIC(Fault_03)  XIO(FO_Locked)  OTL(FO_03)  OTL(FO_Locked)
   ...
Rung 0100:  XIC(Reset_PB)  XIO(Any_Fault_Active)
            OTU(FO_01) OTU(FO_02) OTU(FO_03) ... OTU(FO_Locked)
```

**How it works**

- `FO_Locked` is set in the same rung that sets the individual `FO_nn` bit. A later rung in the same scan therefore already sees `FO_Locked` as TRUE.
- If two faults become TRUE in the same scan, the rung that executes earlier wins. Rung order acts as an implicit tie-break, so place likely root causes in earlier rungs.
- The reset rung requires that no fault is still active, so a persisting fault cannot be silently re-captured as "new".

**Limitations**

- Resolution is one scan. Faults detected in the same scan cannot be ordered by real time.
- There is no handling of debounce skew.
- Reordering rungs during maintenance silently changes tie-break behavior.

#### Technique 2: Timestamp Comparison

Each fault captures a timestamp (or monotonic tick) when its raw condition first goes abnormal. The first-out fault is the one with the minimum timestamp. This is the only approach that preserves true ordering when detection is delayed by debounce.

$$FO = \arg\min_{i \in F_{active}} t_{edge,i}$$

Ties are broken by `TieRank`, then by index.

#### Technique 3: Arbitration Window

Because a slower-qualifying fault may be detected after a faster one, the manager waits a short window after the first detection before locking.

$$T_{arb} \ge (D_{max} - D_{min}) + T_{scan}$$

Here $D_{max}$ and $D_{min}$ are the largest and smallest debounce times among faults that compete for first out, and $T_{scan}$ is the PLC scan time.

**Example**

With $D_{max} = 500$ ms, $D_{min} = 20$ ms, and $T_{scan} = 10$ ms, then $T_{arb} \ge 490$ ms, so a 500 ms window is chosen. The trade-off is that the first-out display is delayed by up to the window length. The log itself is unaffected.

#### Technique 4: Cause-Map Suppression

First in time is not always root cause. A static dependency map declares parent-child relationships, for example "conveyor zero speed" is a consequence of "motor overload". When a child fault rises while its parent is latched, it is tagged consequential and can be hidden from the primary alarm list.

```pascal
// ParentOf[child] = parent fault ID, 0 = no parent (static configuration)
IF ParentOf[i] > 0 THEN
    IF Latched[ParentOf[i]] THEN
        // tag this occurrence as consequential in the log record or HMI list
        Consequential[i] := TRUE;
    END_IF
END_IF
```

Cause maps need engineering effort and review whenever the machine changes. Treat them as a refinement on top of first-out detection, not a replacement.

#### Technique Comparison

| Technique | Time resolution | Handles same-scan ties | Handles debounce skew | Effort | Typical use |
| --- | --- | --- | --- | --- | --- |
| Latch-inhibit ladder | 1 scan | By rung order | No | Low | Simple machines, annunciator-style panels |
| Timestamp comparison | Scan or better | By rank | Yes | Medium | Machines with mixed debounce times |
| Arbitration window | Scan or better | By rank | Yes | Medium | Cascading faults with varied detection delays |
| Hardware SOE timestamps | Input-module (often 1 ms or better) | By true time | Yes | High | Power systems, high-speed lines |
| Cause-map suppression | N/A | N/A | N/A | High | Large systems with long fault chains |

### Complete Structured Text Implementation

This is a full fault manager combining a ring-buffer log, latching, acknowledge and reset handling, and timestamp-based first-out arbitration with a configurable window. It assumes IEC 61131-3 third edition features (methods, `ULINT`), which are available on CODESYS-based and TwinCAT runtimes but not on every platform. Platforms without methods can inline the `WriteLog` body or use an Add-On Instruction or function.

```pascal
FUNCTION_BLOCK FB_FaultManager
VAR_INPUT
    Reset       : BOOL;                 // reset request (level; edge detected internally)
    Ack         : BOOL;                 // acknowledge request
    NowDT       : DT;                   // current wall-clock time
    TickMs      : ULINT;                // monotonic millisecond tick (64-bit)
    ArbWindowMs : ULINT := 0;           // first-out arbitration window
END_VAR
VAR_IN_OUT
    FaultIn  : ARRAY[1..C_NUM_FAULTS] OF BOOL;   // debounced fault conditions
    EdgeTick : ARRAY[1..C_NUM_FAULTS] OF ULINT;  // raw-edge ticks
    TieRank  : ARRAY[1..C_NUM_FAULTS] OF UINT;   // lower = more likely root cause
END_VAR
VAR_OUTPUT
    AnyLatched     : BOOL;
    FirstOutValid  : BOOL;
    FirstOutId     : INT;
    FirstOutTickMs : ULINT;
    FirstOutDT     : DT;
    FirstOutPeers  : INT;      // faults that competed during arbitration
    LatchedCount   : INT;
    UnackedCount   : INT;
    LogCount       : INT;
END_VAR
VAR
    Prev        : ARRAY[1..C_NUM_FAULTS] OF BOOL;
    Latched     : ARRAY[1..C_NUM_FAULTS] OF BOOL;
    Unacked     : ARRAY[1..C_NUM_FAULTS] OF BOOL;
    Log         : ARRAY[1..C_LOG_SIZE] OF ST_FaultRecord;
    Head        : INT := 1;          // next write position
    SeqNo       : UDINT;
    PrevReset   : BOOL;
    PrevAck     : BOOL;
    Arbitrating : BOOL;
    ArbStartMs  : ULINT;
    ArbCount    : INT;
    CandId      : INT;
    CandTick    : ULINT;
    CandRank    : UINT;
    CandSeqNo   : UDINT;
    CandLogIdx  : INT;
    i           : INT;
    idx         : INT;
    better      : BOOL;
END_VAR

// ---------------- 1. Edge detection, latching, logging ----------------
FOR i := 1 TO C_NUM_FAULTS DO
    IF FaultIn[i] AND NOT Prev[i] THEN
        // Fault raised
        Latched[i] := TRUE;
        Unacked[i] := TRUE;
        idx := WriteLog(Id := i, Evt := E_FaultEvent.FE_RAISED);
        Log[idx].TickMs := EdgeTick[i];
        // Back-date wall clock to the raw edge (conversion availability varies by platform)
        Log[idx].WallClock := NowDT - ULINT_TO_TIME(TickMs - EdgeTick[i]);

        IF NOT FirstOutValid THEN
            IF NOT Arbitrating THEN
                Arbitrating := TRUE;
                ArbStartMs  := TickMs;
                ArbCount    := 0;
                CandId      := 0;
            END_IF
            ArbCount := ArbCount + 1;
            better := (CandId = 0)
                   OR (EdgeTick[i] < CandTick)
                   OR ((EdgeTick[i] = CandTick) AND (TieRank[i] < CandRank));
            IF better THEN
                CandId     := i;
                CandTick   := EdgeTick[i];
                CandRank   := TieRank[i];
                CandSeqNo  := Log[idx].SeqNo;
                CandLogIdx := idx;
            END_IF
        END_IF

    ELSIF (NOT FaultIn[i]) AND Prev[i] THEN
        // Condition cleared (fault remains latched until reset)
        idx := WriteLog(Id := i, Evt := E_FaultEvent.FE_CLEARED);
    END_IF
    Prev[i] := FaultIn[i];
END_FOR

// ---------------- 2. First-out arbitration ----------------
IF Arbitrating AND (NOT FirstOutValid) THEN
    IF (TickMs - ArbStartMs) >= ArbWindowMs THEN
        FirstOutValid  := TRUE;
        FirstOutId     := CandId;
        FirstOutTickMs := CandTick;
        FirstOutPeers  := ArbCount;
        Arbitrating    := FALSE;
        // Flag the winning record if it has not been overwritten
        IF Log[CandLogIdx].SeqNo = CandSeqNo THEN
            Log[CandLogIdx].IsFirstOut := TRUE;
            FirstOutDT := Log[CandLogIdx].WallClock;
        ELSE
            FirstOutDT := NowDT;
        END_IF
    END_IF
END_IF

// ---------------- 3. Acknowledge (rising edge) ----------------
IF Ack AND (NOT PrevAck) THEN
    FOR i := 1 TO C_NUM_FAULTS DO
        IF Unacked[i] THEN
            Unacked[i] := FALSE;
            idx := WriteLog(Id := i, Evt := E_FaultEvent.FE_ACK);
        END_IF
    END_FOR
END_IF
PrevAck := Ack;

// ---------------- 4. Reset (rising edge) ----------------
IF Reset AND (NOT PrevReset) THEN
    FOR i := 1 TO C_NUM_FAULTS DO
        // Only faults whose condition has gone away can be reset
        IF Latched[i] AND (NOT FaultIn[i]) THEN
            Latched[i] := FALSE;
            Unacked[i] := FALSE;
            idx := WriteLog(Id := i, Evt := E_FaultEvent.FE_RESET);
        END_IF
    END_FOR
END_IF
PrevReset := Reset;

// ---------------- 5. Summary outputs and first-out release ----------------
LatchedCount := 0;
UnackedCount := 0;
FOR i := 1 TO C_NUM_FAULTS DO
    IF Latched[i] THEN LatchedCount := LatchedCount + 1; END_IF
    IF Unacked[i] THEN UnackedCount := UnackedCount + 1; END_IF
END_FOR
AnyLatched := LatchedCount > 0;

// First out is released only when every latched fault has been reset
IF FirstOutValid AND (LatchedCount = 0) THEN
    FirstOutValid  := FALSE;
    FirstOutId     := 0;
    FirstOutTickMs := 0;
    FirstOutPeers  := 0;
END_IF
```

The private method writes one record into the ring buffer:

```pascal
METHOD PRIVATE WriteLog : INT
VAR_INPUT
    Id  : INT;
    Evt : E_FaultEvent;
END_VAR

SeqNo := SeqNo + 1;
Log[Head].SeqNo      := SeqNo;
Log[Head].FaultId    := Id;
Log[Head].Event      := Evt;
Log[Head].WallClock  := NowDT;
Log[Head].TickMs     := TickMs;
Log[Head].IsFirstOut := FALSE;

WriteLog := Head;                        // index of the record just written
Head := (Head MOD C_LOG_SIZE) + 1;       // advance and wrap
IF LogCount < C_LOG_SIZE THEN
    LogCount := LogCount + 1;
END_IF
```

**Example**

Wiring conditioned inputs into the manager in a cyclic program:

```pascal
PROGRAM PRG_Faults
VAR
    inM1Overload : FB_FaultInput;
    inAirLow     : FB_FaultInput;
    inConvZero   : FB_FaultInput;

    Faults    : ARRAY[1..C_NUM_FAULTS] OF BOOL;
    EdgeTicks : ARRAY[1..C_NUM_FAULTS] OF ULINT;
    Rank      : ARRAY[1..C_NUM_FAULTS] OF UINT := [1, 10, 10, 50, 28(100)];

    mgr : FB_FaultManager;
END_VAR

inM1Overload(Raw := GVL.I_M1_OL, TickMs := GVL.TickMs, OnDelay := T#20ms);
inAirLow    (Raw := GVL.I_AirLow, TickMs := GVL.TickMs, OnDelay := T#500ms);
inConvZero  (Raw := GVL.ConvZeroSpeed, TickMs := GVL.TickMs, OnDelay := T#1000ms);

Faults[2] := inM1Overload.Out;  EdgeTicks[2] := inM1Overload.EdgeTick;
Faults[3] := inAirLow.Out;      EdgeTicks[3] := inAirLow.EdgeTick;
Faults[4] := inConvZero.Out;    EdgeTicks[4] := inConvZero.EdgeTick;

mgr(Reset := GVL.HMI_Reset,
    Ack := GVL.HMI_Ack,
    NowDT := GVL.NowDT,
    TickMs := GVL.TickMs,
    ArbWindowMs := 500,
    FaultIn := Faults,
    EdgeTick := EdgeTicks,
    TieRank := Rank);
```

**Output**

Replaying the debounce-skew scenario (low air raw edge at 1000 ms, overload raw edge at 1300 ms, conveyor zero-speed raw edge at 1700 ms) with `ArbWindowMs := 500`:

| SeqNo | FaultId | Event | TickMs (raw edge) | IsFirstOut |
| --- | --- | --- | --- | --- |
| 1 | 2 (`M1_OVERLOAD`) | RAISED | 1300 | FALSE |
| 2 | 3 (`AIR_LOW`) | RAISED | 1000 | **TRUE** |
| 3 | 4 (`CONV_ZERO_SPEED`) | RAISED | 1700 | FALSE |

The overload qualifies first (at 1320 ms) and opens the window. The low-air fault qualifies at 1500 ms, inside the window, and wins on its earlier raw tick. The conveyor fault qualifies at 2700 ms, after the lock, so it is logged only. Records are ordered by detection, so an HMI should sort by `TickMs` when presenting the true event order. `FirstOutPeers` is 2.

This table is illustrative. Exact values depend on scan time and platform behavior.

### Fault Lifecycle

Each latched fault moves through a small set of states. This model is aligned with common alarm-management state machines, but it is simplified.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> ActiveUnacked : Condition rises, log RAISED
    ActiveUnacked --> ActiveAcked : Ack
    ActiveUnacked --> ClearedUnacked : Condition falls, log CLEARED
    ActiveAcked --> ClearedAcked : Condition falls, log CLEARED
    ClearedUnacked --> ClearedAcked : Ack
    ClearedUnacked --> ActiveUnacked : Condition rises again
    ClearedAcked --> ActiveUnacked : Condition rises again
    ClearedUnacked --> Normal : Reset, log RESET
    ClearedAcked --> Normal : Reset, log RESET
```

A reset request has no effect while the condition is still active. This prevents a persisting fault from being hidden and then re-captured as a new first-out event.

### Timestamping and Resolution

The achievable ordering resolution is bounded by the slowest stage between the physical event and the timestamp:

$$\Delta t_{res} \approx T_{scan} + T_{filter} + T_{update}$$

Here $T_{filter}$ is the input module filter time and $T_{update}$ is the backplane or fieldbus update latency.

**Example**

With $T_{scan} = 10$ ms, $T_{filter} = 3$ ms, and $T_{update} = 2$ ms, $\Delta t_{res} \approx 15$ ms. Two faults occurring 8 ms apart cannot be reliably ordered by program-level timestamps. Treat the result as a tie and resolve it with `TieRank`, or use hardware timestamping.

| Source | Typical resolution | Notes |
| --- | --- | --- |
| Program-level tick at detection | One scan | Simplest. Adds scan-time uncertainty. |
| Task-synchronous system timer | Sub-scan to scan | Depends on the runtime and task configuration. |
| Input-module (SOE) timestamping | Often 1 ms or better, module-dependent | Requires modules that support it and a time-synchronized controller. |
| Network time sync (NTP/PTP/IRIG-B/EtherCAT DC) | Varies widely | Needed to correlate events across multiple controllers. |

**Key Points**

- Use a 64-bit monotonic tick for interval math. If only a 32-bit millisecond counter is available, accumulate its unsigned differences into a 64-bit variable. A 32-bit millisecond counter wraps after about 49.7 days.
- Wall-clock time is for humans and for cross-system correlation. Monotonic ticks are for ordering and durations.
- When multiple controllers participate, a synchronized clock is a prerequisite for meaningful cross-controller first out.

### Log Buffer Design

#### Ring Buffer Sizing

A ring buffer holds the most recent $N_{log}$ records. Retention time at an average event rate $\lambda$ is:

$$T_{ret} = \frac{N_{log}}{\lambda}$$

Memory use is:

$$M = N_{log} \times S_{rec}$$

**Example**

With $N_{log} = 100$ and an average of 30 events per hour, $T_{ret} \approx 3.3$ hours. A single cascade can produce a burst of a dozen or more records, so size the buffer for bursts rather than the average. The record above packs to about 20 bytes, and alignment padding commonly raises this to roughly 24 bytes (platform-dependent), so $M \approx 2.4$ KB.

#### Persistence

- Place the log in retentive or persistent memory if it must survive power cycles. Retentive memory is typically battery-backed RAM, flash, or a persistent-variable mechanism, depending on the controller.
- Avoid writing flash-backed storage every scan. Write only on events, and consult the controller's documentation for write-endurance limits.
- Log an `FE_POWERUP` record at startup so gaps in time are visible.
- For long-term history, forward records to a historian, database, or file. The ring buffer is a short-term cache, not an archive.

#### Overwrite Policy

| Policy | Behavior | Use when |
| --- | --- | --- |
| Overwrite oldest | Newest data always retained | Default for diagnostics |
| Stop when full | Oldest data retained, new data lost | Rare. Forensic capture of the first event. |
| Tiered | Small critical-only log plus a large general log | Critical events must not be pushed out by chatter |

### Chatter and Flood Control

A fault that repeatedly toggles can fill the log and bury the first-out record.

- **Debounce** short-lived noise at the input, as shown above.
- **Chatter detection**: keep a per-fault `LastRaiseTick` and a repeat counter. If a fault raises again within a configured interval, increment the counter and skip writing a new record. Raise a single "chattering" meta-fault once a threshold is exceeded.
- **Occurrence counters**: keep a retentive per-fault total count. It is cheap, survives log wrap, and is useful for reliability analysis.
- **Tiered logging**: log critical faults to a protected buffer so they are never overwritten by low-priority noise.
- **Suppress consequential faults** from the primary alarm list while keeping them in the log (see cause-map suppression).

### Process Snapshot (Freeze-Frame)

A fault code alone often does not explain why something failed. A freeze-frame captures key analog values around the first-out event, similar to freeze-frame data in vehicle diagnostics. A continuous ring buffer records a few seconds of history, and on trigger it records a short post-trigger period and stops.

```pascal
VAR_GLOBAL CONSTANT
    C_SNAP_SIZE    : INT := 50;   // 50 samples at 100 ms = 5 s window
    C_POST_SAMPLES : INT := 20;   // samples kept after the trigger
END_VAR

TYPE ST_Sample :
STRUCT
    TickMs   : ULINT;
    Pressure : REAL;
    Speed    : REAL;
    Current  : REAL;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_FreezeFrame
VAR_INPUT
    Pressure     : REAL;
    Speed        : REAL;
    Current      : REAL;
    TickMs       : ULINT;
    SamplePeriod : TIME := T#100ms;
    Trigger      : BOOL;     // e.g. FirstOutValid from the fault manager
    Rearm        : BOOL;
END_VAR
VAR_OUTPUT
    Frozen    : BOOL;
    OldestIdx : INT;         // valid when Frozen: index of the oldest sample
    Buffer    : ARRAY[1..C_SNAP_SIZE] OF ST_Sample;
END_VAR
VAR
    tSample       : TON;
    Head          : INT := 1;
    Armed         : BOOL;
    PostRemaining : INT;
    PrevTrigger   : BOOL;
END_VAR

// Free-running sample pulse (self-retriggering timer pattern)
tSample(IN := NOT tSample.Q, PT := SamplePeriod);

IF tSample.Q AND (NOT Frozen) THEN
    Buffer[Head].TickMs   := TickMs;
    Buffer[Head].Pressure := Pressure;
    Buffer[Head].Speed    := Speed;
    Buffer[Head].Current  := Current;
    Head := (Head MOD C_SNAP_SIZE) + 1;

    IF Armed THEN
        PostRemaining := PostRemaining - 1;
        IF PostRemaining <= 0 THEN
            Frozen    := TRUE;
            OldestIdx := Head;   // next write position holds the oldest sample
        END_IF
    END_IF
END_IF

IF Trigger AND (NOT PrevTrigger) AND (NOT Armed) AND (NOT Frozen) THEN
    Armed := TRUE;
    PostRemaining := C_POST_SAMPLES;
END_IF
PrevTrigger := Trigger;

IF Rearm THEN
    Frozen := FALSE;
    Armed  := FALSE;
END_IF
```

The self-retriggering timer pattern behaves consistently on most runtimes, but exact pulse behavior can vary. Verify on your target platform.

### Presenting Fault Data

#### HMI Design

- Show the **first-out fault prominently** in a fixed banner, distinct from the general fault list.
- Present the list in true time order (sorted by raw-edge tick), with the first-out entry highlighted.
- Show consequential faults visually subordinate to the first out.
- Provide a separate history view of the log with filters on severity, fault ID, and time range.
- Display occurrence counts and the freeze-frame values next to the first-out entry.
- Separate **Acknowledge** (operator has seen it) from **Reset** (condition cleared and the system may restart).

#### Exporting to Higher-Level Systems

- Expose the log as a fixed-size array of structures. This maps cleanly to OPC UA and most HMI tag browsers.
- Provide a "newest-first" index for display: the newest record is at `(Head - 1)` with wrap, the next at `(Head - 2)`, and so on.
- Use the sequence number to detect gaps or duplicates. A consumer can poll, remember the last sequence number, and read only newer records.
- Prefer an event-driven push (OPC UA events, MQTT, database insert) when the platform supports it. Otherwise poll at a rate faster than the buffer can wrap.

### Platform Notes

The facilities below exist on common platforms, but names, capabilities, and timestamp behavior vary by firmware and version. Verify them against the vendor documentation before relying on them.

| Platform | Time access | Built-in facilities worth evaluating |
| --- | --- | --- |
| Rockwell Logix | `GSV` wall-clock attributes | Built-in digital/analog alarm instructions (ALMD/ALMA), FactoryTalk Alarms and Events. No methods, so use Add-On Instructions. |
| Siemens S7-1200/1500 | `RD_SYS_T`, `RD_LOC_T` | `Program_Alarm`, data logs (`DataLogCreate`/`DataLogWrite`), diagnostic buffer, ProDiag on S7-1500 |
| CODESYS-based | System time libraries | Alarm Manager, persistent variables |
| Beckhoff TwinCAT 3 | System time, EtherCAT distributed clocks | TwinCAT 3 EventLogger, time-stamping input terminals |

### Testing and Commissioning

| Test | Method | Expected result |
| --- | --- | --- |
| Single fault | Force one fault TRUE | One RAISED record, first out flagged after the window |
| Cascade | Raise faults in sequence at known intervals | Earliest raw-edge fault is first out. Later ones are logged only. |
| Same-scan tie | Raise two faults in one scan | Lower `TieRank` wins, `FirstOutPeers` = 2 |
| Debounce skew | Long-debounce fault starts before short-debounce fault | Long-debounce fault wins if the window is large enough |
| Reset with persisting fault | Press reset while fault is still active | Fault stays latched, first out is retained |
| Reset after clear | Clear the condition, then reset | First out is released only when all latched faults are reset |
| Re-raise | Fault clears and rises again before reset | New RAISED record, fault returns to unacknowledged |
| Log wrap | Generate more than `C_LOG_SIZE` events | Oldest records overwritten, sequence numbers continue |
| Power cycle | Cycle power with faults latched | Behavior matches the retention design, with a POWERUP record |
| Chatter | Toggle a fault rapidly | Log is not flooded and a chatter indication appears |

### Common Pitfalls

- **Treating first in time as root cause.** A thermal fault may trip well after the mechanical cause that overheated the motor. Use cause maps and engineering review where it matters.
- **Using debounced edges for ordering.** This reorders faults that have different debounce times.
- **Comparing wall-clock times.** Clock synchronization can step the time backwards. Use monotonic ticks for ordering.
- **Releasing first out while faults persist.** The cascade then appears to start again from the next fault.
- **Logging every scan.** Log transitions only, otherwise the buffer fills with duplicates.
- **Unbounded or flash-heavy logging.** Fixed-size buffers and event-only writes protect memory and non-volatile storage.
- **Mixing diagnostics into safety logic.** Fault logging is a diagnostic function. Keep it separate from safety functions, and do not let diagnostic code interfere with safety-rated logic.
- **Capturing faults already present at startup as new events.** Decide deliberately whether the first scan after power-up should treat active conditions as new raises, or initialize the previous-state array to the current state and log a power-up marker.

### Conclusion

Effective fault logging combines signal conditioning, an ordered and bounded event log, and a first-out arbiter that orders faults by true raw-edge time rather than scan order or debounce completion. A latch-inhibit ladder rung is adequate for simple panels. Timestamp comparison with an arbitration window handles mixed debounce times. Hardware SOE timestamping is the choice when sub-scan ordering matters. Pairing the first-out flag with a freeze-frame of process values and an HMI that shows true event order lets technicians move from "what tripped" to "what caused it" quickly.

### Related Topics

- Alarm management lifecycle (ISA-18.2 / IEC 62682) and alarm rationalization
- Alarm shelving, suppression, and state-based alarming
- Sequence of Events (SOE) modules and time synchronization (NTP, PTP, IRIG-B)
- Retentive memory and persistent data handling
- Diagnostic data export via OPC UA and MQTT
- Fault-tolerant and redundant controller diagnostics
- Machine state models and fault reaction strategies
- Predictive maintenance using fault occurrence statistics