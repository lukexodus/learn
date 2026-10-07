## Cascading Timers and Counters


**Cascading** means connecting the outputs of one timer or counter to the inputs of another so that their combined behavior exceeds the range or function of a single instruction. Typical goals are extending the time or count range beyond a data-type limit, producing sequenced or staggered outputs, generating repetitive timing patterns, and measuring rates or frequencies. This topic covers timer-to-timer cascades, counter-to-counter cascades, and mixed timer/counter cascades, with the scan-order effects that determine whether they behave as intended.

Three IEC 61131-3 function blocks are involved. A timer such as `TON` (on-delay) turns `Q` TRUE once `IN` has been TRUE for `PT`, and resets when `IN` goes FALSE. A counter such as `CTU` increments `CV` on each rising edge of `CU`, and sets `Q` when `CV >= PV`; `R` resets it. Cascades combine these blocks and rely on their outputs (`Q`, `ET`, `CV`) as inputs to later stages.

**Important note:** The behavior described follows the IEC 61131-3 model. Scan order, timer update timing, data types, and reset precedence differ between vendors, so behavior may vary by vendor, runtime, and firmware. Verify cascaded logic on the target platform.

### Why Cascade

| Goal | Cascade type | Typical result |
| --- | --- | --- |
| Delay longer than a single timer's range | Timer to timer | Total delay is the sum of the presets |
| Count beyond a counter's data-type range | Counter to counter | Total count is a product of the presets |
| Sequenced outputs (staggered motor starts) | Timer to timer (parallel or chained) | Outputs turn on at defined offsets |
| Repeating time patterns (flashers, cycle timers) | Timer to timer (feedback) | Oscillating outputs |
| Long time base from a short one | Timer to counter | Counting ticks yields hours or days |
| Event rate or frequency measurement | Timer plus counter | Counts per fixed window |
| Divide-by-N pulse generation | Counter to counter | Output pulse every $N$ events |

**Key Points**

- Each timer or counter needs its own function block instance.
- Chained stages introduce cumulative scan-time error.
- Cascades depend on well-defined reset behavior, or later stages remain latched.

### Timer Cascades

#### Series (Additive) Cascade

The `Q` output of the first timer enables the second. The total delay is the sum of the presets:

$$T_{total} = \sum_{i=1}^{n} PT_i$$



```
VAR
    Start_Cmd : BOOL;
    Stage1    : TON;
    Stage2    : TON;
    Stage3    : TON;
    Long_Done : BOOL;
END_VAR

Stage1(IN := Start_Cmd,  PT := T#10M);
Stage2(IN := Stage1.Q,   PT := T#10M);
Stage3(IN := Stage2.Q,   PT := T#10M);
Long_Done := Stage3.Q;
```

`Long_Done` turns TRUE 30 minutes after `Start_Cmd` rises. If `Start_Cmd` drops at any point, all downstream timers reset, because each `IN` depends on the previous `Q`.



```
===MERMAID_DIAGRAM===
flowchart LR
    A[Start_Cmd] --> B[TON Stage1 PT=10m]
    B -->|Q| C[TON Stage2 PT=10m]
    C -->|Q| D[TON Stage3 PT=10m]
    D -->|Q| E[Long_Done]
```

Timing diagram (text form):



```
Start : __/‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
S1.Q  : ________/‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
S2.Q  : ________________/‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
S3.Q  : ________________________/‾‾‾‾‾‾‾‾‾
|<-10m->|<-10m->|<-10m->|
```

**Scan-error consideration:** when a timer's `IN` depends on another timer's `Q` evaluated earlier in the same scan, the value is seen in that scan; if the dependency is evaluated later in the program, it is seen one scan late. The worst-case accumulated error grows with the number of stages:

$$\Delta t_{max} \approx n \cdot (T_{scan} + T_{base})$$

[Unverified: actual error depends on how the runtime updates timers relative to the scan.]

#### Parallel (Staggered) Cascade

All timers share the same trigger but use different presets, yielding staggered outputs:



```
Seq_Start(IN := System_Run, PT := T#2S);   (* Conveyor 1 *)
Seq_Mid  (IN := System_Run, PT := T#5S);   (* Conveyor 2 *)
Seq_End  (IN := System_Run, PT := T#8S);   (* Conveyor 3 *)

Conv1 := Seq_Start.Q;
Conv2 := Seq_Mid.Q;
Conv3 := Seq_End.Q;
```

This form has no accumulated chain error, since each delay is measured independently from the same trigger. It is preferable to a series chain when independent offsets from one event are needed.

#### Shutdown Sequence with Off-Delay Timers

For reverse-order stopping, use `TOF` timers on the same run signal:



```
Stop_Conv3(IN := System_Run, PT := T#0S);
Stop_Conv2(IN := System_Run, PT := T#5S);
Stop_Conv1(IN := System_Run, PT := T#10S);

Conv3 := Stop_Conv3.Q;
Conv2 := Stop_Conv2.Q;
Conv1 := Stop_Conv1.Q;
```

After `System_Run` falls, conveyor 3 stops immediately, conveyor 2 after 5 s, and conveyor 1 after 10 s.

#### Oscillator (Feedback Cascade)

Two `TON` timers feeding each other produce a repeating pattern:



```
T_Off(IN := Enable AND NOT T_On.Q, PT := T#1S);
T_On (IN := T_Off.Q,               PT := T#1S);
Lamp := T_Off.Q;
```

`Lamp` is OFF for 1 s, then ON for 1 s, and repeats while `Enable` is TRUE. Behavior at the reset instants depends on scan order and the runtime's timer update timing [Unverified: verify oscillator timing on the target platform]. Where a free-running clock is needed, a system clock memory bit is often more reliable.



```
===MERMAID_DIAGRAM===
stateDiagram-v2
    [*] --> Off
    Off --> On: T_Off.Q = 1 after 1 s
    On --> Off: T_On.Q = 1 after 1 s (T_Off resets)
```

### Counter Cascades

#### Extending Count Range

A single `INT` counter saturates at 32767. Chaining a second counter that counts the overflow (carry) pulses extends the range. The total count is:

$$N_{total} = CV_2 \cdot PV_1 + CV_1$$



```
VAR
    Item_Pulse : BOOL;
    Low_Ctr    : CTU;
    High_Ctr   : CTU;
    Carry_Trig : R_TRIG;
    Total      : DINT;
END_VAR

Low_Ctr(CU := Item_Pulse, R := Low_Ctr.Q, PV := 10000);
Carry_Trig(CLK := Low_Ctr.Q);
High_Ctr(CU := Carry_Trig.Q, R := Reset_All, PV := 30000);

Total := INT_TO_DINT(High_Ctr.CV) * 10000 + INT_TO_DINT(Low_Ctr.CV);
```

The low counter counts to 10000 and then resets itself through its own `Q`. Each rollover produces a single carry pulse counted by the high counter. Self-resetting on `Q` works only if the platform lets `R` respond within the same scan; on some platforms the counter can miss an event that arrives at the reset instant [Unverified: reset timing varies by vendor]. Where `DINT` or `LINT` counters exist, a single wider counter is simpler and safer.

Note that the low counter is reset by `Low_Ctr.Q` rather than by `Reset_All`. To also clear it on `Reset_All`, use `R := Low_Ctr.Q OR Reset_All`.

#### Divide-by-N (Frequency Divider)

A counter that resets on reaching its preset outputs one pulse for every $N$ input events:

$$f_{out} = \frac{f_{in}}{N}$$



```
Divider(CU := Input_Pulse, R := Divider.Q, PV := 10);
Out_Trig(CLK := Divider.Q);
Tenth_Pulse := Out_Trig.Q;
```

Chaining two dividers of $N_1$ and $N_2$ divides by $N_1 \cdot N_2$.



```
===MERMAID_DIAGRAM===
flowchart LR
    A[Input pulses] --> B[CTU N1]
    B -->|carry| C[CTU N2]
    C -->|carry| D[Output pulse every N1 x N2 events]
```

#### Batch and Case Counting (Hierarchical Counters)

Bottles per case and cases per pallet form a natural two-stage cascade:



```
Bottle_Ctr(CU := Bottle_Sensor, R := Case_Trig.Q, PV := 12);
Case_Trig(CLK := Bottle_Ctr.Q);
Case_Ctr  (CU := Case_Trig.Q,   R := Pallet_Done, PV := 40);
Pallet_Full := Case_Ctr.Q;
```

Every 12 bottles produce one case pulse; every 40 cases complete a pallet (480 bottles).

**Output**

| Event | `Bottle_Ctr.CV` | `Case_Ctr.CV` | `Pallet_Full` |
| --- | --- | --- | --- |
| 11 bottles counted | 11 | 0 | 0 |
| 12th bottle | 12 then reset to 0 | 1 | 0 |
| 480th bottle | reset to 0 | 40 | 1 |
| `Pallet_Done` pulse | 0 | 0 | 0 |

If bottles can arrive during the scan in which the low counter resets, a bottle may be lost. Design the reset so the pending event is preserved, for example by resetting a scan later or counting with a modulus calculation.

### Mixed Timer and Counter Cascades

#### Timer as Clock, Counter as Accumulator (Long Time Base)

A `TON` generating ticks, with a counter accumulating them, extends the time range indefinitely:



```
Tick_TON(IN := Running AND NOT Tick_TON.Q, PT := T#1M);
Tick_Trig(CLK := Tick_TON.Q);
Minute_Ctr(CU := Tick_Trig.Q, R := Service_Done, PV := 30000);
Service_Due := Minute_Ctr.Q;
```

`Minute_Ctr` counts minutes of running time, and `Service_Due` turns TRUE after 30000 minutes (500 hours). The self-restart of `Tick_TON` on its own `Q` produces one pulse every minute plus a small scan-dependent drift per cycle [Unverified: drift depends on how the runtime updates timers]. For calendar-accurate durations, use a real-time clock difference.

#### Rate Measurement (Counts per Window)

A timer defines a fixed window and a counter tallies events within it:



```
Window(IN := NOT Window.Q, PT := T#10S);
Win_Trig(CLK := Window.Q);

Event_Ctr(CU := Sensor, R := Win_Trig.Q, PV := 32000);

IF Win_Trig.Q THEN
    Last_Count := Event_Ctr.CV;
END_IF;
```

Because `Event_Ctr` resets on `Win_Trig.Q`, the count read at that instant may already be cleared depending on scan order. Capture the value before the reset takes effect, for example by placing the capture logic before the counter call, or by keeping a previous-value copy [Unverified: ordering behavior varies by platform]. The rate is:

$$rate = \frac{Last\_Count}{T_{window}}$$

Longer windows improve resolution at the cost of update rate. Resolution is one count per window.

#### Timed Count Alarm (Events Within a Time Limit)

Raise an alarm if 5 rejects occur within 60 seconds:



```
Reject_Window(IN := Reject_Ctr.CV > 0, PT := T#60S);
Reject_Ctr(CU := Reject_Sensor, R := Reject_Window.Q OR Alarm_Reset, PV := 5);
Reject_Alarm := Reject_Ctr.Q;
```

The first reject starts the window; if the count reaches 5 before the window expires, `Q` sets the alarm. Otherwise the timer expiring resets the count. A latch on `Reject_Alarm` may be needed if the alarm must persist after a reset.

#### Timer Started by Count

A counter reaching its preset can trigger a timer, for example running a dwell after the 10th part:



```
Part_Ctr(CU := Part_Sensor, R := Dwell.Q, PV := 10);
Dwell(IN := Part_Ctr.Q, PT := T#15S);
Batch_Ready := Dwell.Q;
```

### Scan-Order Effects in Cascades

The output of a block is only visible to later logic after the block executes. The sequence within a scan matters:

| Placement | Effect |
| --- | --- |
| Upstream block executed before downstream | Downstream sees the new value in the same scan |
| Upstream block executed after downstream | Downstream sees the previous scan's value (one-scan delay) |
| Feedback loop (block drives its own reset) | Reset acts on the next execution of the block, or immediately, depending on platform |

Recommendations:

- Order cascaded blocks from upstream to downstream in the program.
- For feedback loops, use an explicit edge detector or a memory bit so the behavior does not depend on evaluation order.
- Avoid splitting a cascade across tasks with different cycle times, since the downstream block may miss short pulses.

### Comparison of Cascade Patterns

| Pattern | Accumulated error | Handles interruption | Complexity |
| --- | --- | --- | --- |
| Series timers | Grows with stages | Resets all on trigger loss | Low |
| Parallel timers | None between stages | Independent | Low |
| Timer feeding counter | Small drift per tick | Counter keeps total | Medium |
| Counter carry chain | None if resets are clean | Counters keep values | Medium |
| Single wide counter/timer (`DINT`, `LTIME`) | None | Simple | Lowest, if supported |

**Key Points**

- Prefer a single wider data type where the platform offers it.
- Prefer parallel timers to series timers when offsets from a common trigger are needed.
- Series chains are appropriate when each stage should only begin after the previous stage completed.

### Retentive Considerations

- Cascaded timer chains normally restart from the beginning after a power cycle or STOP/RUN transition, because instance state is re-initialized unless declared retentive.
- Counter cascades used for production totals or maintenance intervals should have all stages declared retentive together, since retaining only one stage produces inconsistent totals.
- Define restart behavior explicitly and document it [Unverified: retention behavior varies by vendor and configuration].

### Design Guidelines

- Use a unique instance for every timer and counter.
- Call every block unconditionally each scan, in upstream-to-downstream order.
- Use `R_TRIG` on a `Q` output when a single-scan pulse is required for a downstream counter.
- Give every cascade a defined reset path, including power-up and fault recovery.
- Use parallel timers for staggered starts, and series timers when strict order dependence is intended.
- Select data types with adequate range; consider `DINT` or `LTIME` before chaining.
- Add comments recording the total effective delay or count and the cascade's purpose.
- Test with interruptions (trigger drops mid-sequence) and with events arriving during resets.
- Keep safety-related timing out of standard cascades; use certified safety functions.

### Common Pitfalls

- **Lost event at reset**: an input arriving in the scan where a counter self-resets is not counted.
- **Level fed to counter**: a `Q` that stays TRUE is not a pulse; use `R_TRIG` to create one.
- **Scan-order dependence**: a cascade that works in one program order fails when blocks are rearranged.
- **Accumulated timer error**: long series chains drift from nominal total delay.
- **Unreset downstream stage**: a latched later stage stays active after the earlier stage resets.
- **Shared instances**: reusing a timer or counter across cascades corrupts both.
- **Conditional execution**: wrapping cascaded blocks in `IF` statements freezes elapsed values and edge history.
- **Inconsistent retentive declarations**: some stages survive a restart while others do not.
- **Self-restarting timers assumed exact**: `Tick_TON(IN := ... AND NOT Tick_TON.Q)` patterns add scan-dependent drift each cycle.
- **Assuming portability**: reset priority, timer update timing, and counter output semantics differ across vendors.

**Conclusion**

Cascading timers and counters extends the range and capability of basic blocks: series timers add delays, parallel timers create staggered sequences, counter carry chains multiply count range and divide frequencies, and timer/counter combinations provide long time bases, rate measurement, and time-limited event alarms. Reliable cascades depend on upstream-to-downstream execution order, single-scan pulses generated by edge detection, clean reset paths, consistent retentive declarations, and awareness of accumulated scan error. Where the platform provides wider data types or dedicated blocks, these are usually simpler than a cascade. Behavior should always be verified on the target platform.

### Related Topics

- On-delay, off-delay, and retentive timers
- Up, down, and up/down counters
- Edge detection with `R_TRIG` and `F_TRIG`
- Clock memory bits and system time functions
- Sequencing with step programs and SFC time qualifiers
- High-speed counters and frequency measurement
- Retentive memory declarations and restart behavior