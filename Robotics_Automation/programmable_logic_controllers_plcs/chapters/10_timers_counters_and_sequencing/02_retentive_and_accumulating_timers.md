## Retentive and Accumulating Timers


A **retentive timer** (also called an **accumulating timer**) is a PLC timer that keeps its elapsed time when its enable input goes FALSE, instead of resetting to zero. Time accumulates across multiple input activations until the total reaches the preset, and only an explicit **reset** command clears it. This differs from the standard on-delay timer (`TON`), which discards its elapsed time the moment the input drops. In IEC 61131-3 the retentive on-delay is not a standard function block, although the standard's Edition 3 and several vendor libraries provide `TONR`. Rockwell provides `RTO`, Siemens provides `S_ODTS` (classic) and `TONR` (IEC style in TIA Portal), and Mitsubishi and Omron provide accumulating timer devices (for example Mitsubishi `ST` retentive timers and Omron `TTIM`).

**Important note:** Names, member structures, time bases, reset methods, and behavior across power loss or STOP/RUN transitions differ between vendors, so behavior may vary by vendor, runtime, and firmware. Verify against the documentation of the target platform.

### Concept and Terminology

| Term | Meaning |
| --- | --- |
| Retentive (accumulating) timer | Timer that holds its accumulated value when `IN` goes FALSE |
| Accumulated time (`ET`, `.ACC`) | Total time counted so far across all activations |
| Preset (`PT`, `.PRE`) | Target time at which the output turns ON |
| Done / output (`Q`, `.DN`) | TRUE when accumulated time has reached the preset |
| Reset (`R`, `RES`) | Explicit input or instruction that clears accumulated time and the done bit |
| Memory retention | Property of surviving PLC power loss or STOP/RUN transitions, which is separate from accumulation |

**Key Points**

- **Accumulating** describes behavior during normal running: time is kept when `IN` drops.
- **Retentive memory** describes storage behavior: a value survives power cycles or mode changes only if the variable is declared retentive.
- The two properties are independent. A `TONR` instance in non-retentive memory still accumulates across `IN` pulses but loses its value at a restart [Unverified: whether a given platform ties these together varies by vendor].

### Standard On-Delay Versus Retentive On-Delay

| Aspect | `TON` | `TONR` / `RTO` |
| --- | --- | --- |
| `IN` goes FALSE before preset | `ET` resets to zero | `ET` is held |
| `IN` goes TRUE again | Timing restarts from zero | Timing resumes from held value |
| How `Q` turns OFF | Automatically when `IN` goes FALSE | Only after reset |
| Reset method | Implicit (drop `IN`) | Explicit (`R` input or `RES` instruction) |
| Typical use | Delays, debounce, confirmation | Runtime totalizing, maintenance intervals, cumulative dwell |

Logical definition of accumulated time for a retentive timer:

$$ET(t) = \min\Bigl(PT,\ \int_{0}^{t} IN(\tau)\, d\tau\Bigr) \quad \text{until reset}$$

where $IN(\tau)$ is 1 when the input is TRUE and 0 otherwise. The output is:

$$Q(t) = \begin{cases} 1 & \text{if } ET(t) \ge PT \\ 0 & \text{otherwise} \end{cases}$$

For discrete scans with scan time $T_{scan}$, the accumulated value is approximately:

$$ET_{k+1} = ET_k + IN_k \cdot T_{scan}$$

with $ET$ clamped at $PT$ in the IEC-style model. Some vendors keep counting past the preset (for example Rockwell `.ACC` continues to increment up to its data-type limit) [Unverified: behavior depends on platform].

### Behavior of the Retentive On-Delay Timer (TONR)

1. While `IN` is TRUE, `ET` increases.
2. When `IN` goes FALSE, `ET` stops and holds its value; `Q` stays at its current state.
3. When `IN` goes TRUE again, `ET` continues from the held value.
4. When `ET` reaches `PT`, `Q` goes TRUE.
5. `Q` remains TRUE, and `ET` remains at the preset (or continues on some vendors), until reset.
6. A reset (`R` = TRUE) sets `ET` to zero and `Q` to FALSE.



```
===MERMAID_DIAGRAM===
stateDiagram-v2
    [*] --> Zero
    Zero --> Accumulating: IN = 1
    Accumulating --> Held: IN = 0 (ET retained)
    Held --> Accumulating: IN = 1 (resume)
    Accumulating --> Done: ET reaches PT (Q = 1)
    Done --> Zero: Reset
    Held --> Zero: Reset
    Accumulating --> Zero: Reset
```

#### Timing Diagram (Text Form)



```
IN  : __/‾‾‾‾\______/‾‾‾‾\______/‾‾‾‾‾‾\______
ET  : 0 /  / 2s‾‾‾‾‾‾‾/  / 4s‾‾‾‾‾/  /PT=6s‾‾‾‾‾‾‾
Q   : _____________________________/‾‾‾‾‾‾‾‾‾‾‾‾
RST : ________________________________________/‾\__
                                         ET->0, Q->0
```

With `PT` = 6 s, three separate activations of 2 s each sum to 6 s, and `Q` turns ON at the end of the third activation.

### Structured Text Examples

#### IEC-Style TONR (Vendor Library Block)



```
VAR
    Pump_Running   : BOOL;
    Reset_Hours    : BOOL;
    Runtime_Timer  : TONR;
    Service_Due    : BOOL;
END_VAR

Runtime_Timer(IN := Pump_Running, R := Reset_Hours, PT := T#100H);
Service_Due := Runtime_Timer.Q;
```

The pump runtime accumulates while `Pump_Running` is TRUE. `Service_Due` turns ON at 100 hours of total running, and stays ON until `Reset_Hours` is pulsed.

The exact parameter names of `TONR` (for example `R` versus `RESET`) vary by library [Unverified: verify block interface in the target environment].

#### Building an Accumulating Timer from a TON

Where no retentive block exists, an accumulator can be built from basic elements:



```
VAR
    Run_Signal : BOOL;
    Reset_Acc  : BOOL;
    Acc_Time   : TIME;
    Prev_Tick  : TIME;
    Now_Tick   : TIME;
    Delta      : TIME;
    Acc_Done   : BOOL;
    Preset     : TIME := T#1H;
END_VAR

Now_Tick := TIME();                  (* vendor-specific free-running time function *)
Delta    := Now_Tick - Prev_Tick;
Prev_Tick := Now_Tick;

IF Reset_Acc THEN
    Acc_Time := T#0S;
ELSIF Run_Signal THEN
    Acc_Time := Acc_Time + Delta;
END_IF;

Acc_Done := Acc_Time >= Preset;
```

`TIME()` is a common vendor extension that returns a system time value; it is not part of IEC 61131-3, and its rollover behavior depends on the platform [Unverified: function name and range vary by vendor]. Alternatively, add the scan time (read from a system variable) each scan while the signal is TRUE, or count the pulses of a clock bit with a counter.



```
===MERMAID_DIAGRAM===
flowchart TD
    A[Each scan] --> B{Reset?}
    B -- Yes --> C[Acc = 0, Done = 0]
    B -- No --> D{IN = 1?}
    D -- Yes --> E[Acc = Acc + scan delta]
    D -- No --> F[Acc unchanged]
    E --> G{Acc >= PT?}
    F --> G
    C --> H[End of scan]
    G -- Yes --> I[Done = 1]
    G -- No --> J[Done = 0]
    I --> H
    J --> H
```

### Rockwell (Allen-Bradley) RTO

The `RTO` instruction uses a `TIMER` structure with members `.PRE`, `.ACC`, `.EN`, `.TT`, and `.DN`.

| Member | Meaning |
| --- | --- |
| `.PRE` | Preset, in milliseconds (`DINT`) |
| `.ACC` | Accumulated time, in milliseconds |
| `.EN` | Enable bit, TRUE while the rung is true |
| `.TT` | Timer timing bit, TRUE while accumulating and below preset |
| `.DN` | Done bit, TRUE when `.ACC >= .PRE` |

Behavior:

- The `RTO` accumulates while the rung is true.
- When the rung goes false, `.ACC` is retained and `.EN` and `.TT` drop, but `.DN` keeps its state.
- A separate `RES` instruction addressed to the same timer clears `.ACC`, `.DN`, `.EN`, and `.TT`.

Ladder form (text rendering):



```
|--[ Machine_Running ]--------------------[ RTO  Runtime_T  PRE:=3600000 ]--|
|--[ Reset_Cmd ]---------------------------------[ RES  Runtime_T ]--------|
|--[ Runtime_T.DN ]-------------------------------( Service_Lamp )---------|
```

`.PRE` of 3,600,000 ms represents one hour. Retention across power loss depends on the controller family, tag configuration, and whether the controller retains tag values at power-up [Unverified: verify per controller and firmware].

### Siemens Retentive Timers

| Timer | Style | Notes |
| --- | --- | --- |
| `S_ODTS` | Classic S5 style | Retentive on-delay: starts on a rising edge of `S`, keeps timing even if `S` falls, and needs `R` to reset |
| `TONR` | IEC style (TIA Portal) | Accumulates while `IN` is TRUE, holds when FALSE, and clears on `R` |

A behavioral distinction that trips up programmers: the classic `S_ODTS` is **edge-started** and runs to completion once triggered, so it is a "stored" on-delay rather than a cumulative one. The IEC-style `TONR` is **level-driven** and cumulative. Both keep the output ON until reset [Unverified: consult the CPU-specific manual for exact behavior].

Classic STL example:



```
      A    I0.0
      L    S5T#10S
      SS   T5            // Start retentive on-delay (extended)
      A    I0.1
      R    T5
      A    T5
      =    Q4.0
```

Instruction names and addressing in classic timers differ between CPU generations, so confirm before reuse [Unverified].

### Worked Example 1: Equipment Runtime Totalizer for Maintenance

Requirement: alert the operator when a compressor has run for a total of 500 hours since the last service.



```
Compressor_Hours(IN := Compressor_Run, R := Service_Done_PB, PT := T#500H);
Maintenance_Lamp := Compressor_Hours.Q;
```

**Output**

| Event | `ET` | `Q` |
| --- | --- | --- |
| Compressor runs 100 h, stops | 100 h | 0 |
| Restarts, runs 250 h more | 350 h | 0 |
| Runs 150 h more | 500 h | 1 |
| `Service_Done_PB` pressed | 0 | 0 |

Because a `TIME` value has a limited range (about 24 days in a 32-bit millisecond representation), long durations such as 500 hours may require a counter of elapsed seconds or minutes, or a `LTIME` type where supported [Unverified: `TIME` range depends on the platform's internal representation]. A robust alternative uses a `TON` with a 1-minute preset as a tick generator and a counter to accumulate minutes:



```
Tick_TON(IN := Compressor_Run AND NOT Tick_TON.Q, PT := T#1M);
IF Tick_TON.Q THEN
    Run_Minutes := Run_Minutes + 1;
END_IF;
IF Service_Done_PB THEN
    Run_Minutes := 0;
END_IF;
Maintenance_Lamp := Run_Minutes >= 30000;   (* 500 h x 60 min *)
```

`Run_Minutes` should be declared retentive so it survives power cycles.

### Worked Example 2: Cumulative Door-Open Time Alarm

Requirement: raise an alarm if a furnace door has been open for more than 90 seconds in total during a heating cycle.



```
Door_Open_Acc(IN := Door_Open, R := Cycle_Start, PT := T#90S);
Door_Alarm := Door_Open_Acc.Q;
```

Each opening adds to the total. The reset is tied to the start of a new cycle.

| Event | `ET` | `Door_Alarm` |
| --- | --- | --- |
| Door open 30 s | 30 s | 0 |
| Door closed, then open 45 s | 75 s | 0 |
| Door open another 20 s | 90 s (preset) | 1 |
| New cycle starts | 0 | 0 |

### Worked Example 3: Cumulative Dwell Time in a Zone

Requirement: a workpiece must spend a total of 20 seconds in a heating zone, but conveyor stops can interrupt it.



```
Dwell(IN := Part_In_Zone AND Heater_On, R := New_Part, PT := T#20S);
Dwell_Complete := Dwell.Q;
```

The accumulator ignores interruptions while `Part_In_Zone AND Heater_On` is FALSE, then resumes.

### Worked Example 4: Reset Strategy with Power-Up Handling



```
VAR
    Acc_Timer   : TONR;
    First_Scan  : BOOL;
    Auto_Reset  : BOOL;
END_VAR

Auto_Reset := Manual_Reset OR (First_Scan AND Clear_On_Restart);
Acc_Timer(IN := Process_Active, R := Auto_Reset, PT := T#8H);
```

`First_Scan` is a system-provided first-cycle flag (named differently by vendor). This pattern makes the restart behavior explicit: the operator or configuration decides whether accumulated time is preserved or cleared after a power cycle.

### Retentive Memory Considerations

| Situation | What happens (typical, varies by vendor) |
| --- | --- |
| `IN` goes FALSE | Accumulated time is held (accumulating timer behavior) |
| PLC power cycle | Accumulated value is kept only if the variable is in retentive memory |
| RUN to STOP to RUN | Kept only if declared retentive or configured so |
| Program download | Values are usually re-initialized unless preserved by an online change or a retain option [Unverified] |
| Battery or storage failure | Retentive data can be lost |

**Key Points**

- Decide explicitly whether accumulated time should survive restarts; document the decision.
- Use retentive declarations only for values that must persist, since retentive memory is limited and adds risk of stale state after a fault.
- Provide a manual reset path and consider an automatic reset at defined process events (batch start, service completion).

### Timer Types Compared

| Timer | Time kept on `IN` FALSE | Reset | Output behavior |
| --- | --- | --- | --- |
| `TON` | No (resets) | Implicit | `Q` follows `IN` after delay |
| `TOF` | Not applicable (times when `IN` FALSE) | Implicit on `IN` TRUE | `Q` extended after `IN` falls |
| `TP` | No | Implicit after pulse | Fixed-length pulse |
| `TONR` / `RTO` | Yes (held) | Explicit | `Q` latches at preset until reset |

### Accuracy and Scan Effects

Accumulated error increases with the number of activations, since each start or stop of timing can contribute up to about one scan of quantization error:

$$\Delta ET_{max} \approx n \cdot T_{scan}$$

where $n$ is the number of `IN` transitions. For runtime totalizing over thousands of short activations, a timer-based accumulation may drift noticeably relative to real elapsed time [Unverified: actual error depends on how the runtime updates timers and its time base]. Where accuracy matters (billing, regulatory records), use a real-time clock difference or a dedicated hardware counter.

### Design Guidelines

- Always provide a reset path for retentive timers; without it, the output cannot be cleared.
- Use one instance per accumulated quantity, never shared across functions.
- Call retentive timers unconditionally every scan and drive them through `IN`.
- Choose the appropriate integer type or a counter for accumulations that exceed the `TIME` range.
- Declare retentive memory intentionally and document restart behavior.
- Define clear reset events, such as maintenance acknowledgment or the start of a new batch.
- Provide operator visibility of `ET` (for example on an HMI) so accumulated values can be checked and corrected.
- Protect resets with appropriate access control when they affect maintenance or compliance records.
- Do not use standard timers for safety-related timing; use certified safety functions.

### Common Pitfalls

- **No reset logic**: the output latches ON permanently.
- **Confusing accumulating with retentive memory**: an accumulating timer still loses its value at power loss unless the variable is retentive.
- **Using `TON` where accumulation is required**: elapsed time is lost on each interruption.
- **Reset conflicts**: `IN` and `R` TRUE at the same time; precedence (reset over input in the IEC model) varies by platform [Unverified].
- **`TIME` overflow**: long accumulations exceed the data type range.
- **Conditional execution**: calling the timer inside a skipped block freezes accumulation and can hide `IN` transitions.
- **Preset changes mid-accumulation**: changing `PT` while `ET` is held can cause an immediate `Q` change or none, depending on the vendor.
- **Assuming portability**: `S_ODTS` (edge-started) and `TONR` or `RTO` (level-driven, cumulative) behave differently despite similar descriptions.
- **Stale accumulated values after program changes**: retained values may not match the new logic after a download.

**Conclusion**

Retentive and accumulating timers total time across multiple activations by holding elapsed time when the input drops and clearing it only through an explicit reset. They suit runtime totalizing, maintenance intervals, cumulative dwell, and cumulative fault-time supervision. Correct design separates accumulation behavior from memory retention across power cycles, provides clear reset events and restart behavior, handles values beyond the `TIME` range with counters or larger data types, and accounts for scan-related drift. Because instruction names, members, and semantics differ among `TONR`, `RTO`, and `S_ODTS`, the behavior should always be confirmed on the target platform.

### Related Topics

- On-delay, off-delay, and pulse timers (`TON`, `TOF`, `TP`)
- Counters and using clock pulses to measure runtime
- Retentive memory declarations and restart behavior
- Real-time clock functions and timestamp arithmetic
- Sequencing with timers and Step time flags in SFC
- Maintenance counters and HMI alarming of accumulated values
- Edge detection with `R_TRIG` and `F_TRIG`