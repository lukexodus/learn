## On-Delay and Off-Delay Timers


Timers are PLC instructions that measure elapsed time and set a Boolean output when a preset duration has been reached. The two most common timer types are the **on-delay timer** (the output turns ON only after the input has been continuously TRUE for the preset time) and the **off-delay timer** (the output stays ON for the preset time after the input turns FALSE). IEC 61131-3 standardizes these as the function blocks `TON` (on-delay), `TOF` (off-delay), and `TP` (pulse). Vendors also provide proprietary equivalents, such as Rockwell `TON`/`TOF`/`RTO`, Siemens `S_ODT`/`S_OFFDT` (classic S5-style timers) and IEC `TON`/`TOF`, and Mitsubishi and Omron numbered timer devices.

**Important note:** The behavior described follows the IEC 61131-3 model. Time base, resolution, accumulated-value handling, and edge-case behavior (for example, preset changes while running) differ between vendors, so behavior may vary by vendor, runtime, and firmware. Verify against the target platform's documentation.

### Timer Fundamentals

| Term | Meaning |
| --- | --- |
| `IN` | Boolean input that starts and stops timing |
| `PT` | Preset time (type `TIME`, for example `T#5s`) |
| `Q` | Boolean output |
| `ET` | Elapsed time (type `TIME`) |
| Time base | Resolution at which the timer increments (for example 1 ms, 10 ms, 100 ms, 1 s) |
| Instance | Each timer needs its own function block instance holding its state |

**Key Points**

- Each timer instance stores its own elapsed time and edge history; one instance must never be shared between unrelated logic paths.
- `ET` counts from `T#0s` up to `PT` and then holds at `PT` (in the IEC model).
- Timer accuracy is bounded by the scan time and the time base: the output can change up to about one scan later than the ideal moment [Unverified: exact latency depends on how the runtime updates timers relative to the scan].

### On-Delay Timer (TON)

#### Behavior

The on-delay timer delays the **rising edge** of the output.

1. When `IN` goes TRUE, `ET` begins to increase from zero.
2. When `ET` reaches `PT`, `Q` goes TRUE.
3. While `IN` remains TRUE, `Q` remains TRUE and `ET` holds at `PT`.
4. When `IN` goes FALSE, `Q` goes FALSE immediately and `ET` resets to zero.
5. If `IN` goes FALSE **before** `ET` reaches `PT`, the timing is aborted, `ET` resets, and `Q` never turns ON.

Logical definition:

$$Q_{TON}(t) = \begin{cases} 1 & \text{if } IN \text{ has been continuously } 1 \text{ for } t_{on} \ge PT \\ 0 & \text{otherwise} \end{cases}$$

Elapsed time:

$$ET(t) = \begin{cases} \min\bigl(t - t_{rise},\ PT\bigr) & \text{if } IN = 1 \\ 0 & \text{if } IN = 0 \end{cases}$$

where $t_{rise}$ is the time of the most recent rising edge of `IN`.



```
===MERMAID_DIAGRAM===
stateDiagram-v2
    [*] --> Idle
    Idle --> Timing: IN rises
    Timing --> Idle: IN falls before PT
    Timing --> Done: ET reaches PT (Q = 1)
    Done --> Idle: IN falls (Q = 0, ET = 0)
```

#### Timing Diagram (Text Form)



```
IN  : ____/‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾\______/‾‾‾‾‾\______
Q   : ________________/‾‾‾‾‾\_________________
ET  : 0    /  /  /  /PT‾‾‾‾\0    / /  0
|<--PT-->|          |<-short: aborted
```

The second `IN` pulse is shorter than `PT`, so `Q` never turns ON.

#### Structured Text Example



```
VAR
    Start_PB     : BOOL;
    Delay_Timer  : TON;
    Motor_Enable : BOOL;
END_VAR

Delay_Timer(IN := Start_PB, PT := T#5S);
Motor_Enable := Delay_Timer.Q;
```

#### Ladder Representation (Text Form)



```
|--[ Start_PB ]--------------[ TON  Delay_Timer  PT:=T#5s ]--|
|--[ Delay_Timer.Q ]-----------------------( Motor_Enable )--|
```

#### Instruction List Example



```
CAL   Delay_Timer(IN := Start_PB, PT := T#5s)
LD    Delay_Timer.Q
ST    Motor_Enable
```

### Off-Delay Timer (TOF)

#### Behavior

The off-delay timer delays the **falling edge** of the output.

1. When `IN` goes TRUE, `Q` goes TRUE immediately and `ET` is zero.
2. While `IN` remains TRUE, `Q` remains TRUE and `ET` stays at zero.
3. When `IN` goes FALSE, `ET` begins to increase.
4. When `ET` reaches `PT`, `Q` goes FALSE and `ET` holds at `PT`.
5. If `IN` goes TRUE again **before** `ET` reaches `PT`, `ET` resets to zero and `Q` stays TRUE.

Logical definition:

$$Q_{TOF}(t) = \begin{cases} 1 & \text{if } IN = 1 \text{ or } IN \text{ fell less than } PT \text{ ago} \\ 0 & \text{otherwise} \end{cases}$$

Elapsed time:

$$ET(t) = \begin{cases} 0 & \text{if } IN = 1 \\ \min\bigl(t - t_{fall},\ PT\bigr) & \text{if } IN = 0 \text{ and timing} \end{cases}$$

where $t_{fall}$ is the time of the most recent falling edge of `IN`.



```
===MERMAID_DIAGRAM===
stateDiagram-v2
    [*] --> Off
    Off --> On: IN rises (Q = 1)
    On --> Timing: IN falls
    Timing --> On: IN rises before PT
    Timing --> Off: ET reaches PT (Q = 0)
```

#### Timing Diagram (Text Form)



```
IN  : ____/‾‾‾‾‾‾‾\_______________/‾‾‾\__/‾‾‾‾\____
Q   : ____/‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾\___/‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾\
ET  :              0/ / / /PT   0  / /   0/ / / /PT
|<--PT-->|
```

`Q` follows `IN` upward instantly but remains ON for `PT` after `IN` falls. A quick re-trigger inside the delay keeps `Q` ON.

#### Structured Text Example



```
VAR
    Motor_Run   : BOOL;
    Fan_Timer   : TOF;
    Cooling_Fan : BOOL;
END_VAR

Fan_Timer(IN := Motor_Run, PT := T#30S);
Cooling_Fan := Fan_Timer.Q;
```

The cooling fan starts with the motor and continues to run for 30 seconds after the motor stops.

### Comparison of TON and TOF

| Feature | TON (on-delay) | TOF (off-delay) |
| --- | --- | --- |
| Delays | Turn-on | Turn-off |
| `Q` on rising `IN` | After `PT` | Immediately |
| `Q` on falling `IN` | Immediately | After `PT` |
| `ET` runs while | `IN` = 1 | `IN` = 0 (after a falling edge) |
| Short input pulse | Ignored if shorter than `PT` | Extended to at least `PT` beyond the pulse end |
| Typical uses | Start-up delays, debounce, confirmation | Run-on fans, lamp hold, pump overrun |

Relationships between the two:

$$Q_{TON}: \text{rising edge delayed by } PT$$



$$Q_{TOF}: \text{falling edge delayed by } PT$$

### Classic Siemens Timer Types (S5 Style)

The classic S7 timers include `S_ODT` (on-delay), `S_ODTS` (retentive on-delay), `S_PEXT` (extended pulse), `S_PULSE` (pulse), and `S_OFFDT` (off-delay). They use a time value with a time base encoded in an `S5TIME` format (for example `S5T#5S`), with a limited range (about 0 to 9990 seconds) [Unverified: exact range depends on time base selection]. In STL:



```
      A    I0.0
      L    S5T#5S
      SD   T1            // Start on-delay timer
      A    T1
      =    Q4.0
```



```
      A    I0.1
      L    S5T#30S
      SF   T2            // Start off-delay timer
      A    T2
      =    Q4.1
```

Modern S7-1200/1500 programs typically use the IEC `TON` and `TOF` blocks instead [Unverified: availability of classic timers varies by CPU family].

### Rockwell (Allen-Bradley) Timer Notes

Rockwell timers use a `TIMER` data structure with members `.PRE` (preset, milliseconds), `.ACC` (accumulated), `.EN` (enable), `.TT` (timer timing), and `.DN` (done).

| Instruction | Behavior |
| --- | --- |
| `TON` | Times while rung is true; `.DN` set when `.ACC >= .PRE`; `.ACC` resets when rung goes false |
| `TOF` | Rung true sets `.DN`; times while rung is false; `.DN` cleared when `.ACC >= .PRE` |
| `RTO` | Retentive on-delay: retains `.ACC` when the rung goes false, and needs a `RES` instruction to reset |

In Rockwell logic, the `TOF` counts when the rung goes false, which matches the IEC model; the difference lies in the naming and the structure members [Unverified: exact member semantics vary by controller family and software version].

### Worked Example 1: Motor Start-Up Warning Horn

Requirement: sound a horn for 5 seconds before the conveyor starts.



```
VAR
    Start_Cmd    : BOOL;
    Warn_Timer   : TON;
    Conveyor_Run : BOOL;
    Horn         : BOOL;
END_VAR

Warn_Timer(IN := Start_Cmd, PT := T#5S);

Horn         := Start_Cmd AND NOT Warn_Timer.Q;
Conveyor_Run := Warn_Timer.Q;
```

**Output**

| Time after `Start_Cmd` rises | Horn | Conveyor_Run |
| --- | --- | --- |
| 0 to 5 s | 1 | 0 |
| 5 s onward | 0 | 1 |
| `Start_Cmd` falls | 0 | 0 |

### Worked Example 2: Cooling Fan Run-On

Requirement: the fan runs while the motor runs and for 60 seconds afterward.



```
Fan_TOF(IN := Motor_Run, PT := T#60S);
Cooling_Fan := Fan_TOF.Q;
```

**Output**

| Event | Motor_Run | Cooling_Fan |
| --- | --- | --- |
| Motor starts | 1 | 1 |
| Motor stops | 0 | 1 (for 60 s) |
| 60 s after stop | 0 | 0 |
| Motor restarts within 60 s | 1 | 1 (continuous) |

### Worked Example 3: Sensor Debounce with TON

Requirement: accept a level switch signal only if it stays TRUE for 500 ms.



```
Debounce_TON(IN := Level_Switch_Raw, PT := T#500MS);
Level_Switch_Valid := Debounce_TON.Q;
```

To debounce both edges, combine a `TON` for the rising edge and a `TOF` for the falling edge:



```
Debounce_On(IN := Raw, PT := T#200MS);
Debounce_Off(IN := Debounce_On.Q, PT := T#200MS);
Clean := Debounce_Off.Q;
```

`Clean` rises after `Raw` has been TRUE for 200 ms and falls after `Debounce_On.Q` has been FALSE for 200 ms.

### Worked Example 4: Flasher (Oscillator) with Two TON Timers

Requirement: a lamp that blinks 1 second on, 1 second off while `Enable` is TRUE.



```
VAR
    Enable    : BOOL;
    T_Off     : TON;
    T_On      : TON;
    Lamp      : BOOL;
END_VAR

T_Off(IN := Enable AND NOT T_On.Q, PT := T#1S);
T_On(IN := T_Off.Q, PT := T#1S);
Lamp := T_Off.Q;
```

Sequence:

1. `T_Off` times 1 s (lamp off), then `T_Off.Q` becomes TRUE and the lamp turns on.
2. `T_On` starts timing while `T_Off.Q` is TRUE.
3. After 1 s, `T_On.Q` becomes TRUE, which forces `T_Off.IN` FALSE and resets it, so the lamp turns off.
4. `T_Off.Q` FALSE resets `T_On`, and the cycle repeats.

This pattern relies on both timers resetting when their inputs go FALSE. Behavior at the reset instants depends on the scan order and the runtime's timer update timing [Unverified: verify oscillator timing on the target platform].

### Worked Example 5: Combined On-Delay and Off-Delay (Delayed Turn-On and Turn-Off)

Requirement: a pump starts 3 seconds after a demand signal and stops 10 seconds after it disappears.



```
On_Delay(IN := Demand, PT := T#3S);
Off_Delay(IN := On_Delay.Q, PT := T#10S);
Pump := Off_Delay.Q;
```

**Output**

| Event | On_Delay.Q | Pump |
| --- | --- | --- |
| `Demand` rises | 0 for 3 s, then 1 | 0 for 3 s, then 1 |
| `Demand` falls | 0 | 1 for 10 s, then 0 |
| `Demand` pulse shorter than 3 s | 0 | 0 |

### Timing Accuracy and Scan Effects

Timer resolution is constrained by:

- **Time base** of the timer instruction or runtime.
- **Scan time**: the timer state is updated when the instruction executes, so the `Q` change is observed within about one scan of the ideal instant.
- **Execution location**: a timer inside a conditionally executed block or a skipped routine does not update, and may freeze or lose time [Unverified: behavior of skipped timers is vendor-dependent].

Approximate worst-case error:

$$\Delta t_{max} \approx T_{scan} + T_{base}$$

Consequences:

- Do not use PLC timers for sub-scan precision; use hardware timers, high-speed counters, or motion/technology functions.
- A timer instance called from a task with a long cycle time will have coarse effective resolution.

### Behavior Under Special Conditions

| Condition | Typical behavior (varies by vendor) |
| --- | --- |
| Preset changed while timing | IEC model uses the new `PT` in the next comparison; some vendors latch `PT` at start [Unverified] |
| `PT` = `T#0s` | TON `Q` follows `IN` (subject to one scan); TOF `Q` follows `IN` |
| Power loss or restart | Non-retentive timers reset; retentive variants and retentive instance declarations can preserve state |
| Mode change (RUN to STOP to RUN) | Instance state typically re-initializes unless declared retentive |
| Timer called only when a condition is true | `ET` is not updated when not called; restart behavior depends on runtime |

### Design Guidelines

- Use a unique timer instance for each timing function.
- Call each timer instance **unconditionally, every scan**, and drive it through `IN`; avoid wrapping the call in `IF` blocks.
- Use `TON` for confirmation, start-up delay, and debounce; use `TOF` for run-on and hold-off behavior.
- Choose presets as named constants or configuration variables rather than magic numbers.
- Read `Q` (and, if needed, `ET`) in the same scan cycle logic; do not copy the timer state elsewhere without a clear reason.
- For timers that must survive power loss, declare them retentive or store elapsed values explicitly, and define the intended restart behavior.
- Add comments giving the process reason for each delay.
- Keep timing-critical safety functions in certified safety logic, not in standard timers.

### Common Pitfalls

- **Shared instances**: using one timer instance in several places makes the behavior unpredictable.
- **Conditional calls**: calling a timer only inside an `IF` leaves `ET` and `Q` stale when the branch is skipped.
- **Confusing TOF input logic**: `TOF` times when `IN` is FALSE; developers accustomed to `TON` often invert the logic.
- **Assuming instantaneous `Q`**: `Q` updates when the timer executes, not at the moment the input changes.
- **Timer chained in the same scan**: a timer whose `IN` depends on another timer's `Q` later in the program sees the value one scan late.
- **Preset in wrong units**: mixing seconds and milliseconds, particularly with vendor structures such as `.PRE` in milliseconds.
- **Ignoring restarts**: no definition of what happens to running delays after power loss or a STOP/RUN change.
- **Timer for safety timing**: standard timers do not carry a safety rating.
- **Using `TON` when an edge pulse is needed**: use `TP` (pulse) or edge-detection blocks instead.

### Related Function Blocks

| Block | Behavior |
| --- | --- |
| `TP` (pulse) | `Q` goes TRUE on rising `IN` for exactly `PT`, regardless of `IN` afterward |
| `TONR` / `RTO` | Retentive on-delay: accumulated time is kept when `IN` goes FALSE; needs an explicit reset |
| `R_TRIG` / `F_TRIG` | Edge detectors, often paired with timers for one-shot behavior |

**Conclusion**

On-delay (`TON`) timers delay the turn-on of an output and reject inputs shorter than the preset, which makes them suited to start-up sequencing, confirmation, and debounce. Off-delay (`TOF`) timers delay the turn-off and extend short pulses, which makes them suited to run-on and hold behaviors. Reliable use depends on the following: a dedicated instance per timing function, unconditional calls every scan, correct interpretation of `IN`, `PT`, `Q`, and `ET`, awareness of scan-time and time-base effects, and a defined restart behavior. Vendor implementations differ in structure members, presets, and retentive options, so timing logic should always be verified on the target platform.

### Related Topics

- Pulse timers (`TP`) and retentive timers (`TONR`, `RTO`)
- Timer accuracy, scan time, and task cycle effects
- Edge detection with `R_TRIG` and `F_TRIG`
- Counters and combining timers with counters
- Sequencing with timers in SFC (`Step.T` and time qualifiers)
- Oscillators, flashers, and watchdog timing patterns
- Retentive memory and restart behavior