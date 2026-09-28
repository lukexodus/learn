## Up, Down, and Up/Down Counters


### Overview

Counters are function block instructions used in ladder logic to track the number of discrete events — typically transitions of a Boolean input from `FALSE` to `TRUE` — rather than the passage of time as timers do. IEC 61131-3 defines three standard counter function blocks: **CTU** (Count Up), **CTD** (Count Down), and **CTUD** (Count Up/Down). All standard counters are inherently retentive with respect to their accumulated value: the count persists across scans and is only changed by counting events or an explicit reset, never by the mere absence of an enabling condition.

### Common Counter Structure

**Key Points**

- Counters respond to the **rising edge** (the `FALSE`-to-`TRUE` transition) of their count input, not to the input's level. A count input held continuously `TRUE` across multiple scans increments (or decrements) the count only once, on the scan where the transition occurred.
- Standard IEC 61131-3 counter pins include a count-up input (`CU`) and/or count-down input (`CD` for CTD/CTUD), a preset value (`PV`, an integer), a current value output (`CV`), a done/threshold output (`Q`), and a reset input (`R` for CTU/CTUD, or `LD`/`Load` for CTD-family variants).
- As with timers, vendor-specific implementations expose different pin naming conventions (e.g., Rockwell's CTU instruction uses `.ACC`, `.PRE`, `.DN`, `.CU` bits) but the underlying counting behavior described here is functionally consistent.
- Because counters respond to edges rather than levels, a debounced, clean digital signal is generally required at the count input; a noisy or bouncing physical signal (e.g., an unfiltered mechanical limit switch) can register spurious multiple counts per intended event. [Inference — general hardware signal-integrity consideration]

### Count Up (CTU)

**Behavior**

- Each rising edge on the `CU` input increments the current value (`CV`) by one.
- When `CV` reaches or exceeds the preset value (`PV`), the output `Q` becomes `TRUE` and remains `TRUE` (the count continues to increment beyond `PV` on further edges in most implementations, with `Q` remaining latched `TRUE`).
- The `R` (Reset) input, when `TRUE`, forces `CV` back to zero and `Q` back to `FALSE`, overriding the count input.

**Timing Diagram**

```mermaid
sequenceDiagram
    participant CU
    participant CV
    participant Q
    Note over CU,Q: CTU Behavior, PV=3
    CU->>CV: Rising edge 1 -> CV=1
    CU->>CV: Rising edge 2 -> CV=2
    CU->>CV: Rising edge 3 -> CV=3
    Note over Q: Q becomes TRUE (CV reached PV)
    CU->>CV: Rising edge 4 -> CV=4 (Q remains TRUE)
    Note over CV,Q: Reset (R=TRUE) forces CV=0, Q=FALSE
```

**Typical Application**

Counting parts passing a sensor on a production line to signal when a batch quantity has been reached — for example, counting boxes on a conveyor and triggering a "batch complete" signal after 50 boxes.

**Example Ladder Usage**



```
—| |———[CTU: CU=PartSensor, R=BatchReset, PV=50]———

—|CTU.Q|———————————————————————(  )—
              BatchComplete
```

`BatchComplete` becomes `TRUE` once `PartSensor` has registered 50 rising-edge transitions since the last reset.

### Count Down (CTD)

**Behavior**

- Each rising edge on the `CD` input decrements the current value (`CV`) by one.
- The `LD` (Load) input, when `TRUE`, loads `CV` with the preset value (`PV`), typically used to initialize the counter to its starting count.
- When `CV` reaches zero (or below, depending on implementation), the output `Q` becomes `TRUE`.

**Timing Diagram**

```mermaid
sequenceDiagram
    participant LD
    participant CD
    participant CV
    participant Q
    Note over LD,Q: CTD Behavior, PV=3
    LD->>CV: Load TRUE -> CV=3
    CD->>CV: Rising edge 1 -> CV=2
    CD->>CV: Rising edge 2 -> CV=1
    CD->>CV: Rising edge 3 -> CV=0
    Note over Q: Q becomes TRUE (CV reached 0)
```

**Typical Application**

Tracking remaining inventory or remaining cycles before a required action — for example, loading a counter with the number of items in a supply bin and decrementing on each dispense, signaling when the bin is empty and needs restocking.

**Example Ladder Usage**



```
—| |———[CTD: CD=DispenseEvent, LD=BinRefilled, PV=100]———

—|CTD.Q|———————————————————————(  )—
              BinEmpty
```

`BinEmpty` becomes `TRUE` once 100 dispense events have occurred since the bin was last loaded/refilled.

### Count Up/Down (CTUD)

**Behavior**

- Combines both count-up (`CU`) and count-down (`CD`) inputs acting on a single shared current value (`CV`), allowing bidirectional counting.
- A rising edge on `CU` increments `CV`; a rising edge on `CD` decrements `CV`.
- Separate `R` (Reset, forces `CV` to zero) and `LD` (Load, forces `CV` to `PV`) inputs are typically both provided.
- Two threshold outputs are commonly exposed: `QU` (`TRUE` when `CV` >= `PV`) and `QD` (`TRUE` when `CV` <= 0), corresponding to the CTU-style and CTD-style done conditions respectively.

**Timing Diagram**

```mermaid
sequenceDiagram
    participant CU
    participant CD
    participant CV
    Note over CU,CD: CTUD Behavior, PV=5
    CU->>CV: Edge -> CV=1
    CU->>CV: Edge -> CV=2
    CD->>CV: Edge -> CV=1
    CU->>CV: Edge -> CV=2
    CU->>CV: Edge -> CV=3
    Note over CV: CV reflects net of up/down events
```

**Typical Application**

Tracking a fluctuating quantity where items both enter and leave a process — for example, counting the net number of parts currently within a buffer zone between two stations, where an upstream sensor increments the count and a downstream sensor decrements it, used to detect if the buffer is full or empty.

**Example Ladder Usage**



```
—| |———[CTUD: CU=EntrySensor, CD=ExitSensor, R=SystemReset, PV=20]———

—|CTUD.QU|——————————————————————(  )—
              BufferFull

—|CTUD.QD|——————————————————————(  )—
              BufferEmpty
```

`BufferFull` becomes `TRUE` when the net count of parts in the buffer reaches 20; `BufferEmpty` becomes `TRUE` when the net count returns to zero.

### Comparative Summary

| Counter Type | Inputs | Direction | Typical Done Condition |
| --- | --- | --- | --- |
| CTU | CU, R | Up only | `CV >= PV` |
| CTD | CD, LD | Down only | `CV <= 0` |
| CTUD | CU, CD, R, LD | Bidirectional | `QU`: `CV >= PV`; `QD`: `CV <= 0` |

### Key Distinctions and Design Considerations

**Key Points**

- Unlike timers, all standard counters are retentive by nature at the function-block level — the accumulated count is not affected by the count input being false or absent; it only changes on qualifying edges or an explicit reset/load. Whether the count survives a PLC power cycle is, as with retentive timers, governed separately by the underlying variable's memory/retention configuration. [Inference — verify platform-specific retention defaults]
- Edge-sensitivity means that counters require a distinct transition on each scan cycle to register an event; if a physical event (e.g., a part passing a sensor) occurs faster than the sensor and PLC scan combination can detect a clean transition, undercounting can result — sensor selection and scan time must be matched to the expected event rate.
- CTUD's dual-direction accounting makes it well suited for "position" or "level" tracking applications (buffer counts, tank level in discrete units, net inventory), whereas CTU and CTD alone are typically sufficient for simple batch-completion or countdown applications respectively.
- As with timers, each counter instance maintains its own independent state; reusing a single counter instance across logically distinct counting requirements without understanding IEC 61131-3 function block instantiation will produce incorrect, interleaved counts.

### Diagram: CTUD Internal Logic Flow

```mermaid
flowchart TD
    CU[CU Rising Edge] --> INC[CV := CV + 1]
    CD[CD Rising Edge] --> DEC[CV := CV - 1]
    LD[LD = TRUE] --> LOAD[CV := PV]
    R[R = TRUE] --> RESET[CV := 0]
    INC --> CVstate[(Current Value CV)]
    DEC --> CVstate
    LOAD --> CVstate
    RESET --> CVstate
    CVstate --> CompareUp{CV >= PV?}
    CVstate --> CompareDown{CV <= 0?}
    CompareUp -->|Yes| QU((QU = TRUE))
    CompareDown -->|Yes| QD((QD = TRUE))
```

### Common Errors and Pitfalls

**Key Points**

- **Assuming level-sensitivity instead of edge-sensitivity**: Expecting a counter to increment repeatedly while its count input remains continuously `TRUE` is a common beginner misunderstanding; only the transition is counted.
- **Missing or unreachable reset path**: A CTU or CTUD counter without a reachable Reset condition will continue accumulating (up to its data type's maximum, e.g., `INT` or `DINT` overflow) rather than cycling as intended for batch-based applications.
- **Debounce and signal quality oversight**: Feeding a counter directly from an unconditioned, mechanically noisy switch can produce multiple spurious counts per single physical event; appropriate input filtering, debounce timers, or sensor selection (e.g., solid-state proximity sensors over mechanical limit switches for high-speed counting) mitigates this. [Inference — hardware/application-dependent]
- **Overlapping Reset and Load conditions on CTUD**: Failing to consider the precedence between simultaneous Reset and Load conditions (analogous to Set/Reset scan-order precedence) can produce ambiguous behavior; consult platform-specific documentation for the defined priority order between these inputs.

**Next Steps**

- On-Delay, Off-Delay, and Retentive Timers
- Edge-Triggered (One-Shot) Contacts and Coils
- Function Block Instantiation in IEC 61131-3
- Retentive Memory and RETAIN Variable Configuration
- Analog Signal Scaling and Comparison Instructions
- Sequential Function Chart (SFC) Event-Based Transitions