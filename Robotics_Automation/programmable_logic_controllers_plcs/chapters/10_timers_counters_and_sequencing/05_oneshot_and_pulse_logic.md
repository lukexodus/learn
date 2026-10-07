## One-Shot and Pulse Logic


**One-shot logic** produces an output that is TRUE for exactly one scan (or one defined duration) in response to an event, regardless of how long the triggering condition lasts. **Pulse logic** is the broader family of techniques for generating, shaping, and detecting pulses: edge detection (rising and falling), fixed-width pulses, extended pulses, and pulse trains. These techniques are fundamental because many PLC instructions (counters, set/reset actions, data moves, message triggers) must execute once per event rather than once per scan while a condition is held.

IEC 61131-3 provides standard function blocks for this purpose: `R_TRIG` (rising-edge detection), `F_TRIG` (falling-edge detection), and `TP` (pulse timer). Vendors add proprietary equivalents: Rockwell `ONS`, `OSR`, and `OSF`; Siemens `P_TRIG`/`N_TRIG` (IEC-style, TIA Portal), the `FP`/`FN` edge instructions in STL, and the `P`/`N` edge contacts in LAD; Mitsubishi `PLS`/`PLF` and `↑`/`↓` contacts; and Omron `DIFU`/`DIFD`.

**Important note:** The behavior described follows the IEC 61131-3 model. Edge memory handling, first-scan behavior, and instruction semantics differ between vendors, so behavior may vary by vendor, runtime, and firmware. Verify against the documentation of the target platform.

### Core Concepts

| Term | Meaning |
| --- | --- |
| Rising edge (positive edge) | Transition of a signal from FALSE to TRUE |
| Falling edge (negative edge) | Transition of a signal from TRUE to FALSE |
| One-shot | Output TRUE for one scan per triggering event |
| Pulse | Output TRUE for a defined duration |
| Edge memory (edge bit) | Stored copy of the previous scan's input state, required to detect a change |
| `CLK` | Input signal of `R_TRIG` and `F_TRIG` |
| `Q` | Output of the edge blocks and `TP` |

**Key Points**

- A PLC only "sees" signals at scan boundaries, so an edge is the difference between the current and previous scan values.
- Every edge detector requires its own memory bit or instance. Sharing one memory bit between two detectors breaks both.
- A one-scan pulse is only visible to logic executed **after** the detector in the same scan, or to logic in the next scan if the detector runs later in the program.

### Edge Detection Theory

Let $x_k$ be the input value in scan $k$. The rising-edge and falling-edge outputs are:

$$RE_k = x_k \wedge \overline{x_{k-1}}$$



$$FE_k = \overline{x_k} \wedge x_{k-1}$$

The stored memory value is updated at the end of each evaluation:

$$M_k = x_k$$

so that $x_{k-1}$ is available in the next scan.



```
===MERMAID_DIAGRAM===
flowchart TD
    A[Each scan] --> B[Read current input x]
    B --> C[Compute RE = x AND NOT M]
    C --> D[Compute FE = NOT x AND M]
    D --> E[Update M = x]
    E --> F[Downstream logic uses RE or FE]
```

Timing diagram (text form):



```
Scan :  1  2  3  4  5  6  7  8  9
x    :  0  0  1  1  1  0  0  1  0
M    :  0  0  0  1  1  1  0  0  1     (previous x)
RE   :  0  0  1  0  0  0  0  1  0
FE   :  0  0  0  0  0  1  0  0  1
```

### Rising-Edge Detection (`R_TRIG`)

`R_TRIG` sets `Q` TRUE for one call when `CLK` changes from FALSE to TRUE.



```
VAR
    Start_PB    : BOOL;
    Start_Edge  : R_TRIG;
    Cycle_Count : INT;
END_VAR

Start_Edge(CLK := Start_PB);

IF Start_Edge.Q THEN
    Cycle_Count := Cycle_Count + 1;
END_IF;
```

Holding `Start_PB` TRUE increments `Cycle_Count` only once per press.

Equivalent implementation with an explicit memory bit:



```
Start_Pulse := Start_PB AND NOT Start_Mem;
Start_Mem   := Start_PB;
```

The order matters: compute the pulse **before** updating the memory bit.

### Falling-Edge Detection (`F_TRIG`)



```
Part_Edge(CLK := Part_Present);
IF Part_Edge.Q THEN
    Parts_Completed := Parts_Completed + 1;   (* counts when part leaves *)
END_IF;
```

Equivalent explicit form:



```
Part_Left := NOT Part_Present AND Part_Mem;
Part_Mem  := Part_Present;
```

### Pulse Timer (`TP`)

`TP` generates a pulse of fixed width `PT` when `IN` rises, independent of how long `IN` stays TRUE.

Behavior:

1. On a rising edge of `IN`, `Q` goes TRUE and `ET` starts increasing.
2. `Q` stays TRUE until `ET` reaches `PT`, then goes FALSE.
3. Changes of `IN` while the pulse is running are ignored (non-retriggerable).
4. `ET` returns to zero only after `IN` goes FALSE and the pulse has ended.

$$Q_{TP}(t) = \begin{cases} 1 & t_{rise} \le t < t_{rise} + PT \\ 0 & \text{otherwise} \end{cases}$$



```
IN  : __/‾‾‾‾‾‾‾‾‾‾‾\______/‾\_______/‾‾‾‾‾‾‾‾‾‾‾‾
Q   : __/‾‾‾‾‾\_____________/‾‾‾‾‾\___/‾‾‾‾‾‾‾‾‾‾‾\_
|<-PT->|             |<-PT->|   |<-PT->|
```

Note the second `IN` pulse is shorter than `PT`, yet `Q` still lasts the full `PT`. This is the difference between `TP` and `TON`.



```
VAR
    Horn_Cmd    : BOOL;
    Horn_Pulse  : TP;
    Horn        : BOOL;
END_VAR

Horn_Pulse(IN := Horn_Cmd, PT := T#2S);
Horn := Horn_Pulse.Q;
```

### One-Shot Instruction Variants by Vendor

| Vendor | Instruction | Notes |
| --- | --- | --- |
| IEC 61131-3 | `R_TRIG`, `F_TRIG` | Function blocks with `CLK` and `Q`; instance holds edge memory |
| Rockwell | `ONS` | Output TRUE for one scan when rung condition goes false to true; uses a storage bit |
| Rockwell | `OSR` / `OSF` | Output one-shot rising and falling, with a storage bit and output bit |
| Siemens (TIA) | `P_TRIG`, `N_TRIG` | IEC-style edge blocks with a `CLK` and instance memory |
| Siemens (LAD/FBD) | P and N edge contacts | Need an edge memory bit, supplied by the programmer |
| Siemens (STL) | `FP`, `FN` | Operate on the RLO with a memory bit |
| Mitsubishi | `PLS`, `PLF` | Output for one scan on rising or falling edge of the input |
| Omron | `DIFU`, `DIFD` | Differentiate up and down; one scan output |

Rockwell ladder example (text rendering):



```
|--[ Start_PB ]--[ ONS  Start_ONS_Bit ]------( Start_Pulse )--|
```

Siemens STL example:



```
      A    I0.0
      FP   M10.0         // M10.0 is the edge memory bit
      =    M10.1         // one-scan pulse
```

Details such as storage-bit requirements and whether the instruction is retentive vary by controller family and software version [Unverified].

### Worked Example 1: Counting Button Presses

Problem: a counter incrementing directly from a held pushbutton counts every scan on platforms that count on level, or once per press on edge-triggered counters. A one-shot makes intent explicit and portable.



```
Press_Edge(CLK := Count_PB);
Press_Ctr(CU := Press_Edge.Q, R := Reset_PB, PV := 10);
Ten_Presses := Press_Ctr.Q;
```

IEC `CTU` is already edge-triggered internally, so the explicit edge is redundant there. It is essential on platforms where the counter or add instruction is level-driven, and when incrementing a plain variable with `+1`.

### Worked Example 2: Toggle (Push-On, Push-Off)

A single pushbutton alternates a motor between ON and OFF using a one-shot:



```
Toggle_Edge(CLK := Toggle_PB);

IF Toggle_Edge.Q THEN
    Motor_Run := NOT Motor_Run;
END_IF;
```

Without the one-shot, `Motor_Run` would flip every scan while the button is pressed.

Ladder-style alternative using a one-shot and set/reset conditions:



```
Set_Motor   := Toggle_Edge.Q AND NOT Motor_Run;
Reset_Motor := Toggle_Edge.Q AND Motor_Run;
Motor_Run   := (Set_Motor OR Motor_Run) AND NOT Reset_Motor;
```

**Output**

| Press | `Toggle_Edge.Q` | `Motor_Run` after |
| --- | --- | --- |
| 1 | one scan | 1 |
| 2 | one scan | 0 |
| 3 | one scan | 1 |

### Worked Example 3: One-Shot Data Logging and Message Trigger

Trigger a data-log write only once when a batch finishes:



```
Batch_Done_Edge(CLK := Batch_Complete);

IF Batch_Done_Edge.Q THEN
    Log_Index := Log_Index + 1;
    Log_Data[Log_Index] := Batch_Weight;
    Send_Msg := TRUE;
END_IF;
```

Message instructions typically require a rising-edge trigger and clearing the request when done. Holding the trigger TRUE would resend the message repeatedly.

### Worked Example 4: Detecting Both Edges (Change Detection)



```
Level_Rise(CLK := Level_Switch);
Level_Fall(CLK := Level_Switch);   (* declare as F_TRIG in practice *)

Level_Changed := Level_Rise.Q OR Level_Fall.Q;
```

In a real program, declare one instance as `R_TRIG` and the other as `F_TRIG`. Alternatively use a stored previous value:



```
Level_Changed := Level_Switch XOR Level_Prev;
Level_Prev    := Level_Switch;
```

### Worked Example 5: Fixed-Width Pulse from a Momentary Signal

A momentary sensor signal needs to activate a solenoid for exactly 500 ms:



```
Sol_Pulse(IN := Sensor, PT := T#500MS);
Solenoid := Sol_Pulse.Q;
```

To extend a short pulse instead, latch on the edge and clear using a timer:



```
Trig(CLK := Sensor);
Hold_TON(IN := Solenoid, PT := T#500MS);

Solenoid := (Trig.Q OR Solenoid) AND NOT Hold_TON.Q;
```

`Solenoid` is set on the edge and cleared after 500 ms, even if `Sensor` was much shorter.

### Worked Example 6: Retriggerable Pulse (Monostable)

`TP` ignores new triggers while running. A retriggerable pulse that restarts on each trigger can be built with `TOF`:



```
Watchdog(IN := Heartbeat_Signal, PT := T#2S);
Link_OK := Watchdog.Q;
```

A `TOF` stays TRUE for `PT` after its input falls, and re-triggering during the delay keeps `Q` TRUE. Used with a toggling heartbeat signal, `Link_OK` remains TRUE as long as heartbeats arrive within 2 s of each other and drops when they stop [Unverified: exact behavior of `TOF` re-triggering depends on the runtime; verify on the target platform].

### Worked Example 7: Pulse Train (Clock Generator)

A symmetric clock from two `TON` timers:



```
Low_Phase (IN := Enable AND NOT High_Phase.Q, PT := T#500MS);
High_Phase(IN := Low_Phase.Q,                 PT := T#500MS);
Clock_Out := Low_Phase.Q;
```

The output has a 1 s period with 50% duty cycle. Period and duty cycle are set by the two presets:

$$T_{period} = PT_{low} + PT_{high}$$



$$duty = \frac{PT_{high}}{T_{period}}$$

Where available, a system clock memory byte or a dedicated pulse-train output is more accurate than a software oscillator, since scan-dependent error accumulates in the timer feedback loop [Unverified: scan error depends on the runtime].

### Worked Example 8: Debounced One-Shot

Mechanical contacts bounce, so a raw edge can trigger multiple times. Filter first, then detect the edge:



```
Debounce(IN := Raw_Button, PT := T#30MS);
Clean_Edge(CLK := Debounce.Q);

IF Clean_Edge.Q THEN
    Press_Total := Press_Total + 1;
END_IF;
```

The `TON` acts as the filter, and the edge detector operates on the cleaned signal.

### First-Scan and Startup Behavior

| Situation | Typical behavior (varies by vendor) |
| --- | --- |
| Input already TRUE at power-up | The first call may see an edge if the memory is initialized FALSE |
| Edge memory retentive | Retained memory can suppress or cause a spurious edge after restart |
| STOP to RUN transition | Instance state usually re-initializes unless declared retentive |
| Online download or change | Edge memory may be reset, and a held input can produce one false edge [Unverified] |

Mitigation: pre-load the edge memory with the current input on the first scan, or gate critical one-shots with a startup-complete flag:



```
IF First_Scan THEN
    Start_Mem := Start_PB;   (* prevents a false edge at startup *)
END_IF;
```

`First_Scan` is a system-provided flag with vendor-specific naming.

### Scan-Order Effects

| Placement | Effect |
| --- | --- |
| Edge detector before the logic using its `Q` | Logic sees the pulse in the same scan |
| Edge detector after the logic using its `Q` | Logic sees the pulse one scan late, from the previous call [Unverified: this holds when `Q` is stored in a persistent variable] |
| Pulse consumed in several places | All consumers must execute after the detector and within the same scan |
| Detector inside a skipped routine or `IF` block | Pulse can be missed, and edge memory becomes stale, causing a false or missed edge on re-entry |

Design rule: call every edge detector **unconditionally**, once per scan, and early in the program or in a dedicated section, then let the rest of the program consume the pulses.

### Multi-Task and Multi-Rate Considerations

A one-scan pulse generated in a fast task may be too short for a slower task to see:

$$T_{pulse} = T_{scan,fast} < T_{scan,slow}$$

The slow task can miss the pulse entirely. Solutions:

- Latch the event in the fast task and let the slow task acknowledge and clear it.
- Use a queue or a counter incremented in the fast task and read by the slow task.
- Use a `TP` pulse wider than the slow task's cycle time.

### Comparison of Pulse Techniques

| Technique | Output width | Retriggerable | Typical use |
| --- | --- | --- | --- |
| `R_TRIG` / `F_TRIG` / `ONS` | One scan | Yes (each edge) | Count, toggle, trigger message |
| `TP` | Fixed `PT` | No | Solenoid pulse, horn, indicator |
| `TON` pulse extension (latch plus timer) | Fixed, latched | Design-dependent | Stretch short signals |
| `TOF` monostable | `PT` after last edge | Yes | Watchdog, link supervision |
| Oscillator (two timers) | Periodic | Not applicable | Flasher, clock |
| Clock memory bit | Periodic | Not applicable | Flasher, tick source |

### Design Guidelines

- Use a **dedicated instance or memory bit** for every edge detector.
- Call edge detectors unconditionally each scan, and before the logic that consumes them.
- Prefer built-in one-shot instructions or IEC edge blocks over hand-built memory bits where available.
- Debounce mechanical inputs before detecting edges.
- Use one-shots for anything that must happen once per event: increments, message triggers, log writes, state toggles.
- Use `TP` when a specific pulse width is required, and a latch-plus-timer when the trigger is shorter than the required width.
- Decide startup behavior deliberately so a held input does not create a false event after power-up.
- Latch events that cross task boundaries instead of passing raw one-scan pulses.
- Do not use one-shot logic in safety functions; use certified safety blocks with defined edge and reset behavior.
- Comment the meaning of each pulse signal and which edge it represents.

### Common Pitfalls

- **Shared edge memory**: two detectors using one memory bit, so one consumes the change before the other sees it.
- **Wrong update order**: updating the memory bit before computing the pulse, which yields a pulse that is never TRUE.
- **Conditional execution**: placing the detector in a skipped block, so edge memory goes stale and pulses are missed or duplicated.
- **Level used as pulse**: feeding a held `Q` or contact to a counter or an increment instruction.
- **Pulse too short for the consumer**: a one-scan pulse read by a slower task or an HMI or communication layer.
- **Bounce**: raw contact edges counted repeatedly.
- **False startup edge**: an input held TRUE at power-up seen as a new event.
- **Confusing `TP` with `TON`**: expecting `TP` to follow `IN`, or expecting a retrigger while the pulse runs.
- **Oscillator drift**: assuming a two-timer flasher is exact.
- **Assuming portability**: storage-bit requirements, output timing, and retentive behavior differ across `ONS`, `PLS`, `DIFU`, `P_TRIG`, and IEC `R_TRIG`.

**Conclusion**

One-shot and pulse logic converts levels into events and events into shaped signals. Edge detectors (`R_TRIG`, `F_TRIG`, `ONS`, `PLS`, `DIFU`) produce a single-scan output for each transition, `TP` generates fixed-width pulses, and combinations of latches, `TON`, and `TOF` provide stretched, retriggerable, and periodic pulses. Reliable use depends on dedicated edge memory, unconditional once-per-scan execution ahead of consuming logic, debounced inputs, deliberate startup behavior, and care when pulses cross task boundaries. Because instruction names, storage requirements, and first-scan behavior differ across vendors, pulse logic should be verified on the target platform.

### Related Topics

- On-delay, off-delay, and pulse timers (`TON`, `TOF`, `TP`)
- Retentive and accumulating timers
- Up, down, and up/down counters
- Cascading timers and counters
- Debouncing and input filtering
- Clock memory bits and system flags
- Latching, set/reset logic, and toggle circuits
- Sequencing with step programs and SFC time qualifiers