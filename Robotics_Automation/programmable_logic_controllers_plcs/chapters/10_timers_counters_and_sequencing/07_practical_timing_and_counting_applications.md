## Practical Timing and Counting Applications


Timers and counters are the two basic instruments for handling **time** and **events** in a PLC program. On their own they are simple blocks; their value emerges when they are combined into complete, dependable machine functions such as start-up sequences, run-on delays, debouncing, batch counting, rate monitoring, maintenance tracking, and fault supervision. This topic assembles the standard blocks into proven application patterns, with worked Structured Text examples, timing analysis, and the design rules that keep them reliable in production.

The blocks used throughout are the IEC 61131-3 function blocks: `TON` (on-delay), `TOF` (off-delay), `TP` (pulse), `TONR` (retentive on-delay, provided by many vendors), `CTU`, `CTD`, and `CTUD` (counters), and `R_TRIG`/`F_TRIG` (edge detectors). Vendor equivalents include Rockwell `TON`/`TOF`/`RTO`/`CTU`/`CTD`/`ONS`, Siemens `S_ODT`/`S_OFFDT` and IEC-style blocks in TIA Portal, and numbered timer and counter devices on Mitsubishi and Omron controllers.

**Important note:** The behavior described follows the IEC 61131-3 model. Timer update timing, counter reset priority, data types, retentive behavior, and first-scan handling differ between vendors, so behavior may vary by vendor, runtime, and firmware. Verify every pattern on the target platform.

### Building Blocks Recap

| Block | Behavior in one line |
| --- | --- |
| `TON` | `Q` goes TRUE after `IN` has been TRUE for `PT`; resets when `IN` drops |
| `TOF` | `Q` goes TRUE with `IN` and stays TRUE for `PT` after `IN` drops |
| `TP` | `Q` is TRUE for exactly `PT` after a rising edge of `IN`; not retriggerable |
| `TONR` / `RTO` | Accumulates time while `IN` is TRUE, holds it when `IN` drops, needs explicit reset |
| `CTU` | Increments `CV` on each rising edge of `CU`; `Q` TRUE when `CV >= PV` |
| `CTD` | Loads `PV` on `LD`, decrements on rising edge of `CD`; `Q` TRUE when `CV <= 0` |
| `CTUD` | Both directions, with `QU` and `QD` outputs |
| `R_TRIG` / `F_TRIG` | One-scan pulse on a rising or falling edge |

**Key Points**

- Every timer and counter needs its own instance.
- Call every instance unconditionally each scan, so elapsed values and edge history stay valid.
- Counters respond to edges, so a held level counts once.
- Timing accuracy is limited by scan time and time base:

$$\Delta t_{max} \approx T_{scan} + T_{base}$$

### Application 1: Staged Motor Start-Up with Warning Horn

**Requirement:** when the operator requests start, sound a horn for 5 s, then start conveyors 1, 2, and 3 at 2 s intervals. On stop, halt conveyors in reverse order.



```
VAR
    Start_Cmd   : BOOL;
    Horn_Timer  : TON;
    C1_Start    : TON;
    C2_Start    : TON;
    C3_Stop     : TOF;
    C2_Stop     : TOF;
    C1_Stop     : TOF;
    Horn, Conv1, Conv2, Conv3 : BOOL;
    Seq_Run     : BOOL;
END_VAR

(* Warning phase, then release the sequence *)
Horn_Timer(IN := Start_Cmd, PT := T#5S);
Seq_Run := Horn_Timer.Q;
Horn    := Start_Cmd AND NOT Horn_Timer.Q;

(* Staggered start: parallel timers from a common trigger *)
C1_Start(IN := Seq_Run, PT := T#0S);
C2_Start(IN := Seq_Run, PT := T#2S);
C3_Stop (IN := Seq_Run, PT := T#0S);   (* placeholder to keep symmetry *)

(* Reverse-order shutdown using off-delay timers *)
C3_Stop(IN := Seq_Run,               PT := T#0S);
C2_Stop(IN := Seq_Run AND Conv3_On,  PT := T#3S);
C1_Stop(IN := Seq_Run AND Conv3_On,  PT := T#6S);
```

The pattern above is clearer in its simplified, commonly used form:



```
VAR
    Warn      : TON;
    Start_C2  : TON;
    Start_C3  : TON;
    Run_C1    : TOF;
    Run_C2    : TOF;
    Run_C3    : TOF;
END_VAR

Warn    (IN := Start_Cmd, PT := T#5S);
Start_C2(IN := Warn.Q,    PT := T#2S);
Start_C3(IN := Warn.Q,    PT := T#4S);

(* Off-delay hold gives reverse shutdown: last started stops first *)
Run_C3(IN := Start_C3.Q, PT := T#0S);
Run_C2(IN := Start_C2.Q, PT := T#3S);
Run_C1(IN := Warn.Q,     PT := T#6S);

Horn  := Start_Cmd AND NOT Warn.Q;
Conv1 := Run_C1.Q;
Conv2 := Run_C2.Q;
Conv3 := Run_C3.Q;
```

**Output**

| Time after `Start_Cmd` rises | Horn | Conv1 | Conv2 | Conv3 |
| --- | --- | --- | --- | --- |
| 0 to 5 s | 1 | 0 | 0 | 0 |
| 5 s | 0 | 1 | 0 | 0 |
| 7 s | 0 | 1 | 1 | 0 |
| 9 s | 0 | 1 | 1 | 1 |

After the stop command, conveyor 3 stops first, then conveyor 2 after 3 s, then conveyor 1 after 6 s. A production version should replace fixed timed stops with sensor feedback (conveyor empty) and add a fault path.



```
===MERMAID_DIAGRAM===
flowchart LR
    A[Start_Cmd] --> B[TON Warn 5 s]
    B -->|Q| C[TON 2 s]
    B -->|Q| D[TON 4 s]
    B -->|Q| E[Conveyor 1]
    C -->|Q| F[Conveyor 2]
    D -->|Q| G[Conveyor 3]
    A --> H[Horn while Warn not done]
```

### Application 2: Run-On Delay (Cooling Fan, Pump Overrun)

**Requirement:** a cooling fan runs with the motor and continues for 60 s after the motor stops.



```
Fan_TOF(IN := Motor_Run, PT := T#60S);
Cooling_Fan := Fan_TOF.Q;
```

`TOF` restarts its delay whenever `Motor_Run` returns TRUE, so a restart within the 60 s keeps the fan on continuously.

### Application 3: Signal Debouncing and Confirmation

Mechanical switches bounce and analog-derived limits chatter around thresholds. A `TON` filters short events, and a `TOF` filters short dropouts.



```
(* Accept only signals present for at least 200 ms; hold through 200 ms dropouts *)
On_Filter (IN := Raw_Input,   PT := T#200MS);
Off_Filter(IN := On_Filter.Q, PT := T#200MS);
Clean_Input := Off_Filter.Q;
```

For threshold signals, combine the filter with hysteresis to avoid chatter:



```
IF Level > High_Limit THEN
    High_Flag := TRUE;
ELSIF Level < Low_Limit THEN
    High_Flag := FALSE;
END_IF;

Alarm_Delay(IN := High_Flag, PT := T#5S);
High_Alarm := Alarm_Delay.Q;
```

The alarm only asserts after the level has stayed high for 5 s, and the separate low limit prevents rapid toggling near the threshold.

### Application 4: Batch and Case Counting

**Requirement:** count 12 bottles per case and 40 cases per pallet.



```
VAR
    Bottle_Ctr : CTU;
    Case_Ctr   : CTU;
    Case_Trig  : R_TRIG;
END_VAR

Bottle_Ctr(CU := Bottle_Sensor_Clean, R := Case_Trig.Q, PV := 12);
Case_Trig(CLK := Bottle_Ctr.Q);
Case_Ctr(CU := Case_Trig.Q, R := Pallet_Done, PV := 40);

Case_Full   := Bottle_Ctr.Q;
Pallet_Full := Case_Ctr.Q;
Total_Bottles := (Case_Ctr.CV * 12) + Bottle_Ctr.CV;
```

Every rollover of the bottle counter produces one single-scan pulse to the case counter. A bottle arriving in the scan where the low counter resets can be lost on some platforms, so gate the flow with the case-packer handshake, or reset a scan later [Unverified: reset timing varies by vendor].

**Output**

| Event | `Bottle_Ctr.CV` | `Case_Ctr.CV` | `Pallet_Full` |
| --- | --- | --- | --- |
| 11 bottles | 11 | 0 | 0 |
| 12th bottle | reset to 0 | 1 | 0 |
| 480th bottle | reset to 0 | 40 | 1 |

### Application 5: Rate and Throughput Measurement

A fixed timing window plus a counter yields a rate:

$$rate = \frac{N_{counted}}{T_{window}}$$



```
Window(IN := NOT Window.Q, PT := T#10S);
Win_Trig(CLK := Window.Q);

(* Capture the count BEFORE the counter is reset *)
IF Win_Trig.Q THEN
    Last_Count := Event_Ctr.CV;
END_IF;

Event_Ctr(CU := Sensor_Clean, R := Win_Trig.Q, PV := 32000);
Parts_Per_Min := INT_TO_REAL(Last_Count) * 6.0;    (* 10 s window to per-minute *)
```

Resolution is one count per window, so longer windows give better resolution but slower updates. Placing the capture logic ahead of the counter call ensures the value is read before the reset takes effect.

### Application 6: Timed Fault Supervision (Watchdogs and Timeouts)

Every action that should complete within a known time deserves a supervision timer.



```
(* Valve commanded open; expect limit switch within 8 s *)
Valve_Watchdog(IN := Valve_Open_Cmd AND NOT Valve_Open_LS, PT := T#8S);
Valve_Fault := Valve_Watchdog.Q;
```

A heartbeat watchdog for a communications link uses a `TOF` that is kept alive by a toggling signal:



```
HB_Edge(CLK := Partner_Heartbeat);
Link_Watchdog(IN := HB_Edge.Q OR Link_Watchdog.Q AND NOT HB_Missing, PT := T#3S);
```

A simpler and more portable form restarts a `TON` on each heartbeat:



```
HB_Edge(CLK := Partner_Heartbeat);
IF HB_Edge.Q THEN
    Missing_Time := T#0S;
ELSE
    Missing_Time := Missing_Time + Scan_Time;    (* Scan_Time from a system variable *)
END_IF;
Link_Lost := Missing_Time >= T#3S;
```

`Scan_Time` is a vendor-specific system value or a value measured by the program [Unverified: availability and units vary by vendor].

### Application 7: Cycle Counting for Maintenance

**Requirement:** raise a service alert after 1,000,000 machine cycles, retaining the count across power loss.



```
VAR RETAIN
    Cycle_Low  : CTU;
    Cycle_High : CTU;
END_VAR

Cycle_Edge(CLK := Cycle_Complete);
Cycle_Low(CU := Cycle_Edge.Q, R := Cycle_Low.Q, PV := 10000);
Carry(CLK := Cycle_Low.Q);
Cycle_High(CU := Carry.Q, R := Service_Reset, PV := 100);

Service_Due := Cycle_High.Q;
```

Ten thousand cycles per low-counter rollover and 100 rollovers give 1,000,000 cycles. Declare both stages retentive together so the totals remain consistent. Where `DINT` or `LINT` counters exist, one wide counter is simpler.

### Application 8: Runtime Totalizing

**Requirement:** accumulate motor running hours and flag service at 500 hours.



```
Tick_TON(IN := Motor_Run AND NOT Tick_TON.Q, PT := T#1M);
Tick_Trig(CLK := Tick_TON.Q);

IF Tick_Trig.Q THEN
    Run_Minutes := Run_Minutes + 1;      (* declare RETAIN *)
END_IF;
IF Service_Done THEN
    Run_Minutes := 0;
END_IF;

Service_Due := Run_Minutes >= 30000;     (* 500 h x 60 min *)
```

Each restart of the one-minute timer adds scan-dependent drift, so the total can lag real time slightly. For billing or compliance, derive runtime from a real-time clock difference [Unverified: actual drift depends on the runtime's timer implementation].

### Application 9: Pulse Shaping for Actuators

A momentary sensor must drive a solenoid for exactly 500 ms:



```
Sol_Pulse(IN := Sensor_Clean, PT := T#500MS);
Solenoid := Sol_Pulse.Q;
```

A `TP` ignores retriggers while running. For a retriggerable pulse, use the edge plus a latch and timer:



```
Trig(CLK := Sensor_Clean);
Hold(IN := Solenoid, PT := T#500MS);
Solenoid := (Trig.Q OR Solenoid) AND NOT Hold.Q;
```

### Application 10: Flasher and Alarm Annunciation



```
Off_Phase(IN := Alarm_Active AND NOT On_Phase.Q, PT := T#500MS);
On_Phase (IN := Off_Phase.Q,                    PT := T#500MS);
Alarm_Lamp := Alarm_Active AND Off_Phase.Q;
```

The lamp flashes at 1 Hz while the alarm is active. If a system clock bit is available, it is typically more accurate than a two-timer oscillator, which accumulates scan error [Unverified: depends on runtime].

### Application 11: Timed Count Alarm (Events Within a Window)

**Requirement:** alarm if 5 rejects occur within 60 s.



```
Reject_Window(IN := Reject_Ctr.CV > 0, PT := T#60S);
Reject_Ctr(CU := Reject_Edge_Q, R := Reject_Window.Q OR Alarm_Reset, PV := 5);

IF Reject_Ctr.Q THEN
    Reject_Alarm := TRUE;         (* latch the alarm *)
END_IF;
IF Alarm_Reset THEN
    Reject_Alarm := FALSE;
END_IF;
```

The first reject starts the window. If the count reaches 5 before 60 s pass, the alarm latches. Otherwise the window expiring clears the count.

### Application 12: Combined Sequencing with a State Machine

Timers and counters commonly serve as transition conditions inside a state machine:



```
CASE State OF
    IDLE:
        IF Start_Cmd THEN State := FILL; END_IF;
    FILL:
        IF Level_High THEN
            State := MIX;
        ELSIF State_Time >= T#120S THEN
            State := FAULT;                 (* supervision timeout *)
        END_IF;
    MIX:
        IF State_Time >= Mix_Time THEN
            Batch_Count := Batch_Count + 1;
            State := DRAIN;
        END_IF;
    DRAIN:
        IF Level_Low THEN
            IF Batch_Count >= Batch_Target THEN
                State := DONE;
            ELSE
                State := FILL;
            END_IF;
        END_IF;
    DONE, FAULT:
        IF Reset_Cmd THEN Batch_Count := 0; State := IDLE; END_IF;
END_CASE;
```

The state timer (`State_Time`) restarts on every state change, and `Batch_Count` is incremented only once per cycle because the increment is inside the single scan in which `MIX` is left.



```
===MERMAID_DIAGRAM===
stateDiagram-v2
    [*] --> IDLE
    IDLE --> FILL: Start
    FILL --> MIX: Level_High
    FILL --> FAULT: Timeout
    MIX --> DRAIN: Mix time elapsed
    DRAIN --> FILL: Level_Low, count below target
    DRAIN --> DONE: Level_Low, count reached
    DONE --> IDLE: Reset
    FAULT --> IDLE: Reset
```

### Timing Analysis and Sizing

| Consideration | Rule of thumb |
| --- | --- |
| Minimum detectable pulse | Input must stay in each state longer than one scan plus input filter delay |
| Software counting rate limit | Well below $1/(2 \cdot T_{scan})$ |
| Series timer error | $\Delta t \approx n \cdot (T_{scan} + T_{base})$ for $n$ chained stages |
| Timeout selection | Measured worst-case normal duration plus a margin |
| Counter data type | Must exceed the largest possible count, with margin |

For a 10 ms scan, reliable software counting is limited to a few tens of hertz. Faster signals should use hardware high-speed counter inputs [Unverified: actual limits depend on scan variability and input filter configuration].

### Retentive and Restart Considerations

| Quantity | Typical decision |
| --- | --- |
| Production totals, maintenance hours, cycle counts | Retentive, with a controlled reset |
| Loop counters, staging timers, debounce timers | Non-retentive |
| State variables | Usually reset to a safe initial state, verified against the process at start-up |
| Recipe or preset values | Retentive, with a validity check |

Define and document restart behavior for each timer and counter, and declare retentive variables together when they form one total (for example both stages of a cascaded counter) [Unverified: retention behavior varies by vendor and configuration].

### Commissioning and Testing

- Force inputs to walk through each timed and counted step, and compare against the expected timing table.
- Test interruptions: drop triggers mid-delay, and generate events during counter resets.
- Test power cycles for retentive and non-retentive values.
- Verify timeouts by holding awaited conditions FALSE.
- Record real step durations on the machine, then set supervision timeouts from measured values.
- Confirm behavior with the scan time at its worst case (all communications and tasks active).
- Display elapsed times, counts, and active states on the HMI for operators and maintenance staff.

### Design Guidelines

- Use one instance per function, called unconditionally every scan and ordered from upstream to downstream.
- Debounce mechanical and noisy inputs before edge detection and counting.
- Generate single-scan pulses with edge detectors when feeding counters or increments.
- Prefer parallel timers over long series chains when offsets from one trigger are needed.
- Give every wait for field equipment a supervision timeout and a defined fault response.
- Provide clear reset paths for counters and retentive timers, with access control where records matter.
- Choose data types with enough range, and prefer a single wide counter over cascaded stages where supported.
- Use configurable presets (HMI or recipe) rather than hard-coded constants where values may change.
- Do not use standard timers or counters for safety-related timing; use certified safety functions.
- Comment the process reason for each time and count.

### Common Pitfalls

- **Level fed to a counter**: a held signal is counted repeatedly on level-driven platforms.
- **Missed pulses**: fast inputs or long scans skip events.
- **Bounce**: contact chatter produces extra counts and false edges.
- **Conditional timer calls**: timers inside skipped blocks freeze and restart unpredictably.
- **Shared instances**: one timer or counter used for two purposes corrupts both.
- **Lost counts at reset**: events arriving during self-reset are discarded.
- **No timeout**: sequences stall silently when a sensor fails.
- **Scan-order sensitivity**: results change when blocks are rearranged.
- **Assuming exact oscillators**: two-timer flashers and self-restarting tick timers drift.
- **`TIME` overflow**: long accumulations exceeding the data type range.
- **Inconsistent retention**: some stages of a cascade retained and others not.
- **Unverified portability**: instruction semantics differ between platforms.

**Conclusion**

Practical timing and counting applications are built from a small set of dependable patterns: on-delay for start-up and confirmation, off-delay for run-on and dropout tolerance, pulse timers for fixed-width actuation, counters for batching, cycle and event totals, and timer-plus-counter combinations for rate measurement and time-limited alarms. Reliable implementations depend on clean edge-triggered inputs, one instance per function executed unconditionally each scan, supervision timeouts, explicit reset and retention decisions, adequate data ranges, and verification against real scan times and hardware. Vendor differences in timer update timing, counter reset priority, and retention behavior mean that each pattern should be validated on the target platform.

### Related Topics

- On-delay, off-delay, and retentive timers
- Up, down, and up/down counters
- Cascading timers and counters
- One-shot and pulse logic
- Sequencer instructions and state machine design
- High-speed counters and frequency measurement
- Debouncing and analog signal filtering
- HMI presentation of timers, counts, and alarms