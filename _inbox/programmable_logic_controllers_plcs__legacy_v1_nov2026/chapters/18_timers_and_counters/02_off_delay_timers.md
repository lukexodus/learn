## Off Delay Timers

### Overview

An **Off Delay Timer** (also called **TOF**, "Timer Off-Delay", or "Delay-On-Release") is a PLC timer instruction that **keeps its output TRUE for a preset time after its input turns FALSE**. The output turns on immediately when the input turns on, then holds on for the preset duration after the input drops.

Three related terms are used throughout this reference:

- **Scan cycle**: the repeating PLC loop of reading inputs, executing the program, and writing outputs.
- **On Delay Timer (TON)**: a timer whose output turns TRUE only after its input has stayed TRUE for the preset time.
- **Preset Time (PT)**: the programmed duration the timer counts.

**Key Points**

- The output (**Q**) follows the input rising edge **instantly**.
- The timing phase begins on the input **falling edge**.
- The output turns FALSE once the elapsed time (**ET**) reaches the preset (**PT**).
- If the input returns TRUE during the timing phase, the elapsed time resets and the output stays TRUE.
- The off-delay timer delays the *turn-off* event, whereas a TON delays the *turn-on* event.

### Operating Principle

A TOF has three conceptual phases:

| Phase | Condition | Q (output) | ET (elapsed time) |
| --- | --- | --- | --- |
| **Idle (off)** | IN = FALSE, timer expired or never triggered | FALSE | Holds at PT (IEC) or 0 (vendor-dependent) |
| **Active (input on)** | IN = TRUE | TRUE (immediately) | Reset to 0 |
| **Timing (delay running)** | IN fell to FALSE, $ET < PT$ | TRUE | Increases from 0 toward PT |
| **Expired** | $ET \ge PT$ | FALSE | Clamped at PT (IEC) |

The behavior can be written formally. While the input is TRUE, the elapsed time is zero. After a falling edge at time $t_{fall}$, it counts up and clamps at the preset:

$$ET(t) =
\begin{cases}
0 & IN = \text{TRUE} \\
\min(t - t_{fall},\ PT) & IN = \text{FALSE and timing active}
\end{cases}$$

The output is TRUE whenever the input is TRUE or the timer is still timing:

$$Q = IN \ \lor\ \text{TimingActive}$$

where TimingActive is set at the falling edge of IN and cleared when $ET \ge PT$.

For an isolated input pulse of width $T_{IN}$, the output pulse width is the input width plus the preset:

$$T_Q = T_{IN} + PT$$

### Timing Diagram

The following diagram shows two scenarios: a normal off-delay cycle, and a *retrigger* where the input returns before the preset expires.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 420" width="820" height="420" font-family="monospace" font-size="12">
<text x="410" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Off Delay Timer (TOF) Timing Diagram (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.35">
<line x1="120" y1="55" x2="120" y2="330" />
<line x1="240" y1="55" x2="240" y2="330" />
<line x1="340" y1="55" x2="340" y2="330" />
<line x1="400" y1="55" x2="400" y2="330" />
<line x1="460" y1="55" x2="460" y2="330" />
<line x1="500" y1="55" x2="500" y2="330" />
<line x1="600" y1="55" x2="600" y2="330" />
<line x1="700" y1="55" x2="700" y2="330" />
<line x1="80" y1="260" x2="760" y2="260" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="120" y="48">t1</text>
<text x="240" y="48">t2</text>
<text x="340" y="48">t3</text>
<text x="400" y="48">t4</text>
<text x="460" y="48">t5</text>
<text x="500" y="48">t6</text>
<text x="600" y="48">t7</text>
<text x="700" y="48">t8</text>
</g>
<g fill="currentColor" font-weight="bold">
<text x="20" y="85">IN</text>
<text x="20" y="185">Q</text>
<text x="20" y="300">ET</text>
<text x="768" y="264">PT</text>
</g>
<g fill="none" stroke="currentColor" stroke-width="2.5">
<path d="M80,100 L120,100 L120,60 L240,60 L240,100 L400,100 L400,60 L460,60 L460,100 L500,100 L500,60 L600,60 L600,100 L760,100" />
<path d="M80,200 L120,200 L120,160 L340,160 L340,200 L400,200 L400,160 L700,160 L700,200 L760,200" />
<path d="M80,320 L240,320 L340,260 L400,260 L400,320 L460,320 L500,296 L500,320 L600,320 L700,260 L760,260" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="240" y1="345" x2="340" y2="345" />
<line x1="240" y1="339" x2="240" y2="351" />
<line x1="340" y1="339" x2="340" y2="351" />
<line x1="600" y1="345" x2="700" y2="345" />
<line x1="600" y1="339" x2="600" y2="351" />
<line x1="700" y1="339" x2="700" y2="351" />
<line x1="460" y1="345" x2="500" y2="345" />
<line x1="460" y1="339" x2="460" y2="351" />
<line x1="500" y1="339" x2="500" y2="351" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="290" y="366">PT</text>
<text x="650" y="366">PT</text>
<text x="480" y="366">&lt; PT</text>
<text x="410" y="402">At t6 the input returns before PT expires: ET resets to 0 and Q never drops.</text>
</g>
</svg>

**Event Reference**

| Time | Event | Result |
| --- | --- | --- |
| t1 | IN rises | Q goes TRUE immediately; ET = 0 |
| t2 | IN falls | Timing starts; Q remains TRUE |
| t3 | ET reaches PT | Q goes FALSE |
| t4 | IN rises | Q goes TRUE immediately |
| t5 | IN falls | Timing starts; Q remains TRUE |
| t6 | IN rises before PT | ET resets to 0; Q remains TRUE |
| t7 | IN falls | Timing starts again from 0 |
| t8 | ET reaches PT | Q goes FALSE |

### State Behavior

The TOF can be modeled as a three-state machine.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle: Idle (IN=FALSE, Q=FALSE)
    Active: Active (IN=TRUE, Q=TRUE, ET=0)
    Timing: Timing (IN=FALSE, Q=TRUE, ET counting)
    Idle --> Active: IN rising edge
    Active --> Timing: IN falling edge
    Timing --> Active: IN rising edge (ET reset)
    Timing --> Idle: ET >= PT (Q falls)
```

The evaluation logic executed once per scan can be summarized as a flowchart.

```mermaid
flowchart TD
    A[Start of TOF evaluation] --> B{IN = TRUE?}
    B -- Yes --> C[Q = TRUE]
    C --> D[ET = 0]
    D --> H[End of evaluation]
    B -- No --> E{Timing active?}
    E -- No --> F[Q = FALSE]
    F --> H
    E -- Yes --> G{ET >= PT?}
    G -- No --> I[Q = TRUE, update ET]
    I --> H
    G -- Yes --> J[Q = FALSE, stop timing]
    J --> H
```

### Parameters and Terminology

**IEC 61131-3 Standard TOF Function Block**

| Parameter | Direction | Data Type | Description |
| --- | --- | --- | --- |
| `IN` | Input | `BOOL` | Timer trigger. Rising edge starts the "on" phase; falling edge starts the delay |
| `PT` | Input | `TIME` | Preset time, such as `T#10s` or `T#500ms` |
| `Q` | Output | `BOOL` | Timer output; TRUE while IN is TRUE and during the delay |
| `ET` | Output | `TIME` | Elapsed time since the falling edge of IN |

**Allen-Bradley (Logix) TOF Structure**

| Member | Type | Meaning |
| --- | --- | --- |
| `.PRE` | `DINT` | Preset value in milliseconds |
| `.ACC` | `DINT` | Accumulated value in milliseconds |
| `.EN` | `BOOL` | Enable: TRUE while the rung is true |
| `.TT` | `BOOL` | Timer timing: TRUE while the delay is running |
| `.DN` | `BOOL` | Done: **TRUE while the rung is true and during the delay**, FALSE once the delay expires |

**Important:** For a TOF, the `.DN` bit is the *equivalent of Q*. It is TRUE when the timer is "on" and falls when the delay expires. This is the opposite of the TON, where `.DN` goes TRUE only after the delay.

### Vendor Implementations

**IEC 61131-3 Platforms (CODESYS, Beckhoff TwinCAT, Siemens TIA Portal, and others)**

These platforms provide a standard `TOF` function block with the four parameters above. In Siemens TIA Portal, each TOF call uses an **instance data block** (or multi-instance in a function block) that stores the timer state. Siemens also provides the `IEC_TIMER` / `TOF_TIME` data types, and the classic STEP 7 environment offers an `S_OFFDT` ("off-delay S5 timer") instruction.

**Allen-Bradley Logix and SLC/PLC-5**

Logix controllers use the `TOF` instruction with a `TIMER` tag. Older SLC 500/PLC-5 controllers use a timer element with selectable time bases (typically 1.0 s and 0.01 s), where the preset and accumulator are counts of the time base rather than milliseconds.

**Platforms with Only On-Delay Timer Instructions**

Some platforms, such as certain Mitsubishi and Omron ladder timer instructions, offer only an on-delay timer instruction in basic ladder programming. An off-delay is then built using a TON with a seal-in circuit, as shown below. [Unverified] Check the instruction set of the specific model and software version, since newer IEC-style environments from the same vendors may include a native TOF block.

**Disclaimer:** Timer behavior, such as ET clamping, reset conditions, and retention after power cycles, may vary by vendor, firmware, and software version. Always verify against the manufacturer's instruction reference.

### Ladder Logic Examples

**Example: Cooling Fan Run-On After Motor Stops (IEC-Style Ladder)**

A motor produces heat, so its cooling fan must continue running for 30 seconds after the motor stops.

```plaintext
Rung 1: Off-delay timer

        Motor_Run                      +-----------+
 -------] [----------------------------| TOF       |
| IN     Q  |---> Fan_Timer.Q
| PT  T#30s |
|        ET |
                                        +-----------+

Rung 2: Drive the fan output

       Fan_Timer.Q                          Cooling_Fan
 -------] [--------------------------------------( )-----
```

**Output** (behavior trace, assuming the motor runs for 2 minutes and then stops):

| Time Since Motor Start | Motor_Run | Fan_Timer.Q | Cooling_Fan |
| --- | --- | --- | --- |
| 0 s | TRUE | TRUE | ON |
| 120 s (motor stops) | FALSE | TRUE | ON |
| 135 s | FALSE | TRUE | ON (ET = 15 s) |
| 150 s | FALSE | FALSE | OFF (ET = PT) |

**Example: Allen-Bradley Logix Ladder**

```plaintext
Rung 0
        Motor_Run                    +------------------------+
 -------] [--------------------------| TOF                    |
        XIC                          | Timer     Fan_Timer    |
| Preset    30000        |
| Accum     0            |
                                     +------------------------+

Rung 1
       Fan_Timer.DN                          Cooling_Fan
 -------] [--------------------------------------( )-----
        XIC                                      OTE
```

The preset of `30000` is in milliseconds, which equals 30 seconds in Logix controllers. The fan runs while `Motor_Run` is TRUE and continues for 30 seconds after it falls.

### Structured Text Examples

**Example: Basic TOF Call (IEC 61131-3 Structured Text)**



```
VAR
    tofFan      : TOF;
    bMotorRun   : BOOL;
    bCoolingFan : BOOL;
    tElapsed    : TIME;
END_VAR

tofFan(IN := bMotorRun, PT := T#30S);
bCoolingFan := tofFan.Q;
tElapsed    := tofFan.ET;
```

**Example: Siemens SCL with Instance Data Block**



```
"Fan_TOF_DB"(IN := "Motor_Run",
             PT := T#30s);

"Cooling_Fan" := "Fan_TOF_DB".Q;
```

**Example: Signal Debounce and Stretching (TON + TOF)**

A photoelectric sensor flickers when detecting shiny packages. An on-delay timer filters short noise spikes, and an off-delay timer bridges short dropouts.



```
VAR
    tonFilter    : TON;
    tofStretch   : TOF;
    bSensorRaw   : BOOL;
    bSensorClean : BOOL;
END_VAR

// Ignore detections shorter than 50 ms
tonFilter(IN := bSensorRaw, PT := T#50MS);

// Hold the detection for 200 ms after it disappears
tofStretch(IN := tonFilter.Q, PT := T#200MS);

bSensorClean := tofStretch.Q;
```

**Output** (behavior):

- A 20 ms spike on `bSensorRaw` produces no change in `bSensorClean`, because the TON never reaches its 50 ms preset.
- A 10 ms gap during a continuous detection does not drop `bSensorClean`, because the TOF holds for 200 ms.
- A sustained detection turns `bSensorClean` on after 50 ms and off 200 ms after the detection ends.

### Emulating an Off Delay with an On-Delay Timer

When a platform lacks a native TOF, a TON with a seal-in rung reproduces the behavior.

```plaintext
Rung 1: Output with seal-in (holds on until the timer expires)

      +-----] [-----+
|    Input    |        T_Off.Q            Output
 -----+             +----------]/[------------------( )-----
|    Output   |
      +-----] [-----+

Rung 2: Timer runs only while Output is on and Input is off

       Output          Input                   +-----------+
 -------] [-------------]/[-------------------| TON       |
| PT  T#10s |
                                               +-----------+
                                                  (T_Off)
```

**How it works:**

1. When `Input` goes TRUE, `Output` turns on and seals itself in through its own contact.
2. When `Input` goes FALSE, `Output` stays on through the seal-in, and Rung 2 enables the TON.
3. When the TON reaches its preset, its `Q` opens the normally-closed contact and drops `Output`.
4. If `Input` returns during timing, Rung 2 goes false, which resets the TON, and `Output` never drops.

**Note:** This emulation introduces up to one scan of extra delay when the TON expires, because the seal-in rung is evaluated before the timer in the same scan.

### Applications

| Application | How the TOF Is Used | Typical PT |
| --- | --- | --- |
| **Motor cooling fan run-on** | Keeps the fan running after the motor stops | 30 s to 5 min |
| **Conveyor run-out** | Keeps a conveyor moving after the last sensor clears so products exit the zone | 2 to 20 s |
| **Hydraulic pump after-run** | Allows pressure to bleed or oil to cool after the last cycle | 10 to 60 s |
| **Lighting (stairwell, warehouse)** | Keeps lights on after the last occupancy signal | 1 to 15 min |
| **Sensor dropout bridging** | Prevents false "no product" signals from flickering sensors | 50 to 500 ms |
| **Ventilation and exhaust fans** | Clears fumes or heat after a process stops | 1 to 10 min |
| **Compressor unload and cooldown** | Runs the compressor unloaded for a time before stopping | 10 to 60 s |
| **Warning beacon or horn** | Continues an alarm indicator briefly after the alarm condition clears | 5 to 30 s |

**Warning:** A standard PLC TOF is not a safety function. Safety-related delayed shutdowns (such as a Stop Category 1 delay) must use certified safety relays or safety-rated PLC function blocks.

### Timing Accuracy and Scan Effects

Because the PLC evaluates the timer once per scan cycle, the observed delay has a resolution limited by the scan time $T_{scan}$:

$$PT \ \le\ t_{Q\downarrow} - t_{IN\downarrow}\ \le\ PT + T_{scan}$$

[Inference] This bound is a typical result when timers compare a system clock against stored timestamps. Implementations that accumulate elapsed time scan by scan may show slightly different error characteristics, so consult the vendor's documentation for exact behavior.

**Worked Example**

- Preset: $PT = 45\ \text{s}$
- Scan time: $T_{scan} = 10\ \text{ms}$
- Input falls at $t = 0$

The output falls between 45.000 s and 45.010 s after the input falls. For fan run-on or lighting, this error is negligible. For sub-100 ms signal conditioning on a slow scan, it can matter.

**Key Points**

- Timer instructions must be **executed every scan** to update. If a TOF sits in code that is skipped (a jumped routine, an unscanned program, or a conditionally called function block), it does not time correctly.
- Long scan times degrade timing resolution.
- For sub-millisecond requirements, use high-speed hardware timers, interrupt-driven tasks, or dedicated timer modules, and check the controller's documentation.

### Design Considerations

**Retentive Behavior and Power Cycles**

Standard TOF timers are generally non-retentive. After a power cycle or a transition from STOP to RUN, `Q` typically starts FALSE, so a pending delay is lost. A fan that should run after a power failure will not do so from a standard TOF. [Unverified] Some platforms allow retentive instance data, but behavior varies by model and configuration.

**Preset of Zero**

With $PT = 0$, most implementations make `Q` follow `IN` exactly, giving no delay. Behavior with negative or very large presets is vendor-dependent. Validate externally supplied presets (for example, HMI-adjustable values) with range limits.

**Variable Presets**

Changing `PT` while the timer is running may or may not affect the current delay depending on the platform. A safe practice is to change presets only while the timer is idle.

**Retrigger Behavior**

A TOF is inherently *retriggerable*: each new rising edge resets the delay. If a fixed-length, non-retriggerable pulse is needed, use a pulse timer (TP) instead.

**Avoid Duplicate Timers**

Using the same timer instance or tag in multiple places causes unpredictable behavior. Each TOF should be a unique instance with a single call site.

### Comparison with Other Timers

| Property | TON (On Delay) | **TOF (Off Delay)** | TP (Pulse) | RTO (Retentive On Delay) |
| --- | --- | --- | --- | --- |
| **Delays** | Output turn-on | **Output turn-off** | Nothing; fixed-width pulse | Output turn-on with memory |
| **Timing starts on** | Rising edge of IN | **Falling edge of IN** | Rising edge of IN | Input TRUE |
| **Q at rising edge** | Delayed by PT | **Immediate** | Immediate | Delayed by accumulated time |
| **Input drops during timing** | Timer resets | **Not applicable (timing starts)** | Pulse continues unaffected | ET holds, no reset |
| **Input returns during timing** | Starts over | **ET resets, Q stays TRUE** | Ignored while pulse active | ET resumes |
| **Typical use** | Start-up delays, filtering | **Run-on, signal stretching** | One-shot pulses | Cumulative runtime |

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Output never turns off | Input stuck TRUE, or timer not scanned | Check input wiring and logic; confirm the timer's routine executes each scan |
| Output turns off immediately with no delay | Preset is 0, or the timer reads the wrong tag | Verify `PT` value and tag addressing |
| Delay restarts unexpectedly | Input flickers TRUE briefly (noise or bounce) | Add a TON input filter or fix the sensor wiring |
| Delay time is far from the preset | Wrong time base or units (Logix: ms; SLC: time base counts) | Re-check preset units |
| Using `.DN` as if it signals "delay finished" | `.DN` on a TOF is TRUE *during* on and delay phases | Use `NOT .DN` for "delay expired" logic |
| Timer freezes mid-delay | Timer is inside skipped code or a function block not called each scan | Move the timer to code that always executes |
| Output remains off after power cycle | TOF is non-retentive | Add explicit retention logic if the application requires it |
| Two outputs interfere | The same timer tag used in multiple rungs | Use a unique timer per function |

### Practice Exercises

**Exercise 1:** A ventilation fan must run for 5 minutes after the last of three lights goes out. Design the logic.

**Solution:** Combine the lights with an OR, then feed the result to a TOF.



```
bAnyLight := bLight1 OR bLight2 OR bLight3;
tofVent(IN := bAnyLight, PT := T#5M);
bVentFan := tofVent.Q;
```

**Exercise 2:** A button must produce a status lamp that stays on 3 seconds after release, but only if the button was held for at least 0.5 seconds.

**Solution:** Use a TON followed by a TOF.



```
tonHold(IN := bButton, PT := T#500MS);
tofLamp(IN := tonHold.Q, PT := T#3S);
bLamp := tofLamp.Q;
```

**Exercise 3:** Given $PT = 20\ \text{s}$, `IN` is TRUE for 8 s, FALSE for 12 s, TRUE for 5 s, then FALSE. When does `Q` turn off, relative to the start?

**Solution:** The first fall occurs at 8 s. The input returns at 20 s, after only 12 s of the 20 s delay, so ET resets and Q stays TRUE. The second fall occurs at 25 s, and the delay restarts. Q turns off at $25 + 20 = 45\ \text{s}$, plus up to one scan time.

### Best Practices

- Name timers descriptively, such as `Tmr_Fan_RunOn` or `tofConveyorRunOut`.
- Keep presets in named constants or configuration data rather than hard-coding values in multiple places.
- Use one timer instance per function with a single call site.
- Add an input debounce (TON) when the trigger signal is noisy.
- Document the intent of each delay (why 30 seconds, not 20) in comments.
- Test both the normal expiry path and the retrigger path during commissioning.
- Verify behavior after power cycles and STOP-to-RUN transitions.
- Never use a standard TOF for functional safety delays.

**Conclusion**

The Off Delay Timer holds an output TRUE for a preset time after its input turns FALSE, and it resets whenever the input returns during the delay. This makes it the standard tool for run-on, cool-down, and signal-stretching tasks. Correct use depends on understanding its three phases (active, timing, expired), vendor-specific bit semantics such as the Logix `.DN` behavior, scan-time effects, and non-retentive behavior across power cycles.

**Related Topics**

- On Delay Timers (TON)
- Pulse Timers (TP)
- Retentive Timers (RTO)
- Timer accumulator and preset manipulation
- Cascading timers and timer chains
- Edge detection (rising and falling edge instructions)
- Debounce and signal conditioning
- Scan cycle and task configuration
- Sequencer and state-machine timing
- Safety-rated off-delay functions