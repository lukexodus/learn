## Pulse Timers

### Overview

A **Pulse Timer** (also called **TP**, "Timer Pulse", a "one-shot" timer, or a "fixed-width pulse generator") is a PLC timer instruction that **generates an output pulse of a fixed, preset duration when its input has a rising edge**, regardless of how long the input stays TRUE. The output turns on immediately at the rising edge and turns off after the preset time has elapsed. Changes of the input during the pulse (including additional rising edges) do not affect the pulse width.

Four related terms are used throughout this reference:

- **Scan cycle**: the repeating PLC loop of reading inputs, executing the program, and writing outputs.
- **Rising edge (R_TRIG)**: the transition of a Boolean signal from FALSE to TRUE, detected by comparing the current value to the value from the previous scan.
- **Preset Time (PT)**: the programmed duration of the output pulse.
- **Elapsed Time (ET)**: the time that has passed since the pulse started.

**Key Points**

- The output (**Q**) goes TRUE **immediately** on the rising edge of the input.
- The output stays TRUE for exactly the preset time (**PT**), then goes FALSE.
- The standard IEC 61131-3 TP is **non-retriggerable**: further rising edges during the pulse are ignored.
- The pulse width is independent of the input pulse width, as long as the input provides a rising edge.
- The elapsed time resets only after the pulse has ended **and** the input has returned to FALSE.
- A TP converts an arbitrary-length input into a **fixed-length output**, which is the main reason to use it.

### Operating Principle

A TP has three conceptual phases:

| Phase | Condition | Q (output) | ET (elapsed time) |
| --- | --- | --- | --- |
| **Idle** | IN = FALSE, no pulse running | FALSE | 0 |
| **Pulsing** | Rising edge of IN occurred, $ET < PT$ | TRUE | Increasing from 0 toward PT |
| **Expired (input still TRUE)** | $ET \ge PT$, IN = TRUE | FALSE | Held at PT |

After the pulse expires, the timer returns to Idle when the input goes FALSE, which re-arms the timer for the next rising edge.

Formally, after a rising edge at time $t_{rise}$ while the timer is idle, the output is:

$$Q(t) =
\begin{cases}
\text{TRUE} & t_{rise} \le t < t_{rise} + PT \\
\text{FALSE} & \text{otherwise}
\end{cases}$$

The elapsed time during the pulse is:

$$ET(t) = \min(t - t_{rise},\ PT)$$

The output pulse width is therefore independent of the input pulse width $T_{IN}$:

$$T_Q = PT \quad \text{for any } T_{IN} > 0$$

### Timing Diagram

The following diagram shows four scenarios: an input longer than the preset, an input shorter than the preset, a second rising edge during a running pulse (ignored), and a normal pulse after the timer re-arms.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" font-family="monospace" font-size="12">
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Pulse Timer (TP) Timing Diagram (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.35">
<line x1="120" y1="55" x2="120" y2="350" />
<line x1="200" y1="55" x2="200" y2="350" />
<line x1="280" y1="55" x2="280" y2="350" />
<line x1="340" y1="55" x2="340" y2="350" />
<line x1="420" y1="55" x2="420" y2="350" />
<line x1="480" y1="55" x2="480" y2="350" />
<line x1="520" y1="55" x2="520" y2="350" />
<line x1="560" y1="55" x2="560" y2="350" />
<line x1="620" y1="55" x2="620" y2="350" />
<line x1="700" y1="55" x2="700" y2="350" />
<line x1="80" y1="270" x2="820" y2="270" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="120" y="48">t1</text>
<text x="200" y="48">t2</text>
<text x="280" y="48">t3</text>
<text x="340" y="48">t4</text>
<text x="420" y="48">t5</text>
<text x="480" y="48">t6</text>
<text x="520" y="48">t7</text>
<text x="560" y="48">t8</text>
<text x="620" y="48">t9</text>
<text x="700" y="48">t10</text>
</g>
<g fill="currentColor" font-weight="bold">
<text x="20" y="85">IN</text>
<text x="20" y="195">Q</text>
<text x="20" y="310">ET</text>
<text x="828" y="274">PT</text>
</g>
<g fill="none" stroke="currentColor" stroke-width="2.5">
<path d="M80,100 L120,100 L120,60 L340,60 L340,100 L420,100 L420,60 L480,60 L480,100 L520,100 L520,60 L560,60 L560,100 L620,100 L620,60 L700,60 L700,100 L820,100" />
<path d="M80,210 L120,210 L120,170 L200,170 L200,210 L420,210 L420,170 L520,170 L520,210 L620,210 L620,170 L700,170 L700,210 L820,210" />
<path d="M80,330 L120,330 L200,270 L340,270 L340,330 L420,330 L480,300 L520,270 L560,270 L560,330 L620,330 L700,270 L700,330 L820,330" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="120" y1="365" x2="200" y2="365" />
<line x1="120" y1="359" x2="120" y2="371" />
<line x1="200" y1="359" x2="200" y2="371" />
<line x1="420" y1="365" x2="520" y2="365" />
<line x1="420" y1="359" x2="420" y2="371" />
<line x1="520" y1="359" x2="520" y2="371" />
<line x1="620" y1="365" x2="700" y2="365" />
<line x1="620" y1="359" x2="620" y2="371" />
<line x1="700" y1="359" x2="700" y2="371" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="160" y="386">PT</text>
<text x="470" y="386">PT</text>
<text x="660" y="386">PT</text>
<text x="450" y="420">The rising edge at t6 is ignored while the pulse is running. Q falls at t7 even though IN was re-triggered.</text>
</g>
</svg>

**Event Reference**

| Time | Event | Result |
| --- | --- | --- |
| t1 | IN rises (long input) | Q goes TRUE; ET starts at 0 |
| t2 | ET reaches PT | Q goes FALSE even though IN is still TRUE |
| t3 | (No change) | ET stays at PT while IN remains TRUE |
| t4 | IN falls | ET resets to 0; timer re-armed |
| t5 | IN rises | New pulse begins; Q goes TRUE |
| t6 | IN falls then rises again during the pulse | Second rising edge ignored; pulse continues |
| t7 | ET reaches PT | Q goes FALSE (IN may still be TRUE) |
| t8 | IN falls | ET resets; timer re-armed |
| t9 | IN rises | New pulse begins |
| t10 | ET reaches PT | Q goes FALSE |

**Note:** In the diagram, the short input pulse between t5 and t6 is shorter than PT, yet Q continues for the full preset. This demonstrates that the output width does not depend on the input width.

### State Behavior

The TP can be modeled as a three-state machine.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle: Idle (Q=FALSE, ET=0)
    Pulsing: Pulsing (Q=TRUE, ET counting)
    Expired: Expired (Q=FALSE, ET=PT, IN=TRUE)
    Idle --> Pulsing: IN rising edge
    Pulsing --> Idle: ET >= PT and IN = FALSE
    Pulsing --> Expired: ET >= PT and IN = TRUE
    Expired --> Idle: IN falling edge
    Pulsing --> Pulsing: IN changes (ignored)
```

The per-scan evaluation logic can be summarized as follows.

```mermaid
flowchart TD
    A[Start of TP evaluation] --> B{Pulse running?}
    B -- Yes --> C[Update ET]
    C --> D{ET >= PT?}
    D -- No --> E[Q = TRUE]
    E --> J[End of evaluation]
    D -- Yes --> F[Q = FALSE, stop pulse]
    F --> J
    B -- No --> G{Rising edge on IN?}
    G -- Yes --> H[Start pulse: Q = TRUE, ET = 0]
    H --> J
    G -- No --> I{IN = FALSE?}
    I -- Yes --> K[ET = 0, timer armed]
    K --> J
    I -- No --> J
```

### Parameters and Terminology

**IEC 61131-3 Standard TP Function Block**

| Parameter | Direction | Data Type | Description |
| --- | --- | --- | --- |
| `IN` | Input | `BOOL` | Trigger input; a rising edge starts the pulse |
| `PT` | Input | `TIME` | Preset time; the width of the output pulse, such as `T#2s` |
| `Q` | Output | `BOOL` | Pulse output; TRUE during the pulse |
| `ET` | Output | `TIME` | Elapsed time since the start of the pulse |

**Siemens TIA Portal (S7-1200/1500)**

The `TP` instruction is a standard IEC function block that requires an **instance data block** (or multi-instance in a function block) to store timer state. Parameters are `IN`, `PT`, `Q`, and `ET`. The classic STEP 7 environment provides the `S_PULSE` ("pulse S5 timer") instruction, which behaves as a pulse that ends early if the start input goes FALSE. [Inference] This `S_PULSE` behavior differs from the IEC `TP`, so the two are not interchangeable.

**Allen-Bradley Logix**

Logix controllers do **not** provide a dedicated pulse timer instruction in ladder logic. Pulse behavior is built from an `ONS` (One Shot) instruction and a `TON`, or from a `TON` with a seal-in circuit, as shown in the emulation section below. [Unverified] Newer firmware revisions or add-on instructions may provide a native pulse function, so check the instruction set for the specific controller and software version.

**CODESYS, Beckhoff TwinCAT, and Other IEC Platforms**

These platforms provide the standard `TP` function block with the four parameters above.

**Omron, Mitsubishi, and Others**

[Unverified] Many ladder-based platforms offer a differentiation (one-shot) instruction and a basic on-delay timer. A pulse timer is then built from these, as shown below. Some families provide a dedicated pulse or one-shot timer instruction. Consult the instruction manual for the specific model.

**Disclaimer:** Timer behavior, such as retriggering, reset conditions, and output behavior when the preset is changed during the pulse, may vary by vendor, firmware, and software version. Always verify against the manufacturer's instruction reference.

### Ladder Logic Examples

**Example: Fixed-Duration Alarm Horn (IEC-Style Ladder)**

An alarm condition must sound a horn for exactly 5 seconds, even if the alarm clears sooner, and even if the alarm condition stays active for longer.

```plaintext
Rung 1: Pulse timer

        Alarm_Active                    +-----------+
 -------] [-----------------------------| TP        |
| IN     Q  |---> Horn_Pulse.Q
| PT  T#5s  |
|        ET |
                                         +-----------+

Rung 2: Drive the horn

       Horn_Pulse.Q                          Alarm_Horn
 -------] [--------------------------------------( )-----
```

**Output** (behavior trace, assuming the alarm is active for 20 seconds):

| Time Since Alarm | Alarm_Active | Horn_Pulse.Q | Alarm_Horn |
| --- | --- | --- | --- |
| 0 s | TRUE | TRUE | ON |
| 3 s | TRUE | TRUE | ON (ET = 3 s) |
| 5 s | TRUE | FALSE | OFF (ET = PT) |
| 20 s | FALSE | FALSE | OFF (timer re-armed) |

**Example: Allen-Bradley Logix Pulse Using ONS and TON**

Because Logix ladder has no native `TP`, a pulse is built from a one-shot to capture the rising edge, a latch to hold the pulse, and a `TON` to end it.

```plaintext
Rung 0: Capture rising edge and latch the pulse

        Start_PB       Start_ONS_Bit     Pulse_Running
 -------] [-----------[ONS]---------------+------( )-----
|
        Pulse_Running                     |
 -------] [-------------------------------+
        (seal-in)

Rung 1: Timer runs while the pulse is active

        Pulse_Running                    +------------------------+
 -------] [-----------------------------| TON                    |
| Timer    Pulse_Timer   |
| Preset   5000          |
| Accum    0             |
                                         +------------------------+

Rung 2: End the pulse when the timer is done

        Pulse_Timer.DN                       Pulse_Running
 -------] [--------------------------------------(U)------
```

[Inference] The execution order of Rung 0 and Rung 2 determines whether the pulse ends in the same scan the timer completes, or one scan later. Placing the unlatch rung before the latch rung, or using a different latch arrangement, changes this by up to one scan.

### Structured Text Examples

**Example: Basic TP Call (IEC 61131-3 Structured Text)**



```
VAR
    tpHorn      : TP;
    bAlarm      : BOOL;
    bHorn       : BOOL;
    tElapsed    : TIME;
END_VAR

tpHorn(IN := bAlarm, PT := T#5S);
bHorn    := tpHorn.Q;
tElapsed := tpHorn.ET;
```

**Example: Siemens SCL with Instance Data Block**



```
"Horn_TP_DB"(IN := "Alarm_Active",
             PT := T#5s);

"Alarm_Horn" := "Horn_TP_DB".Q;
```

**Example: Fixed-Length Reject Pulse for a Conveyor Pusher**

A vision system signals a defective part for an unpredictable length of time. A pneumatic pusher must extend for exactly 400 ms per reject, to avoid over-extension and wear.



```
VAR
    tpPusher    : TP;
    bReject     : BOOL;
    bPusherCmd  : BOOL;
END_VAR

tpPusher(IN := bReject, PT := T#400MS);
bPusherCmd := tpPusher.Q;
```

**Output** (behavior):

- A 50 ms reject signal produces a 400 ms pusher pulse.
- A 2 s reject signal still produces only one 400 ms pusher pulse, because the TP ignores the input after the rising edge.
- A second reject signal arriving 100 ms after the first is ignored if it arrives during the 400 ms pulse. [Inference] If every reject must be handled, use a queue or a retriggerable pulse, since the TP drops such events.

**Example: Free-Running Clock (Blinker) from Two Timers**

A pulse timer can also build a periodic signal when combined with a TON. A `TON` re-triggered by its own output creates a periodic one-scan pulse that can drive a `TP`.



```
VAR
    tonPeriod   : TON;
    tpBlink     : TP;
    bBlinkLamp  : BOOL;
END_VAR

// 1 s period tick
tonPeriod(IN := NOT tonPeriod.Q, PT := T#1S);

// Each tick produces a 300 ms flash
tpBlink(IN := tonPeriod.Q, PT := T#300MS);
bBlinkLamp := tpBlink.Q;
```

### Emulating a Pulse Timer with an On-Delay Timer

When a platform lacks a native TP, the same behavior can be built from a rising-edge detector, a latch, and a TON.



```
VAR
    rtTrig      : R_TRIG;
    tonPulse    : TON;
    bPulseOn    : BOOL;
    bIn         : BOOL;
END_VAR

rtTrig(CLK := bIn);

// Start on a rising edge when the pulse is not already running
IF rtTrig.Q AND NOT bPulseOn THEN
    bPulseOn := TRUE;
END_IF;

tonPulse(IN := bPulseOn, PT := T#2S);

// End the pulse when the timer expires
IF tonPulse.Q THEN
    bPulseOn := FALSE;
END_IF;
```

**How it works:**

1. The `R_TRIG` instance produces a one-scan TRUE on each rising edge of `bIn`.
2. If no pulse is running, the rising edge sets `bPulseOn`, which is the pulse output.
3. The `TON` times the preset while `bPulseOn` is TRUE.
4. When the `TON` expires, `bPulseOn` is cleared, which also resets the `TON` on the next evaluation.
5. Rising edges that occur while `bPulseOn` is TRUE are ignored, reproducing non-retriggerable behavior.

**Note:** This emulation adds up to one scan of extra pulse width, because `bPulseOn` is cleared on the scan after the `TON` expires. It also differs from a native TP in one detail: the native TP holds its elapsed time at PT until the input returns FALSE, whereas this version resets immediately.

### Retriggerable Pulse Variant

A **retriggerable pulse timer** (a "monostable" with retrigger, or "extendable pulse") restarts its timing on every rising edge, so a pulse train with edges closer together than PT produces a continuous output. The standard IEC TP is **not** retriggerable. A retriggerable version can be built as follows.



```
VAR
    rtTrig      : R_TRIG;
    tofHold     : TOF;
    bIn         : BOOL;
    bOut        : BOOL;
END_VAR

rtTrig(CLK := bIn);

// A one-scan pulse feeds a TOF, whose delay is restarted by each edge
tofHold(IN := rtTrig.Q, PT := T#2S);
bOut := tofHold.Q;
```

**Note:** In this arrangement, the TOF holds `bOut` TRUE for the preset after the last edge. Each new edge during the delay resets the elapsed time, so the output stays TRUE. This is the same technique used for watchdog and presence-detection functions, and it is subject to the one-scan resolution of the one-shot pulse.

```mermaid
flowchart LR
    A[IN] --> B[R_TRIG: one-scan edge pulse]
    B --> C[TOF: off-delay timer]
    C --> D[Q: extended output]
    B -. "each edge resets ET" .-> C
```

### Rising-Edge One-Shot vs. Pulse Timer

A **one-shot (rising-edge) instruction** (such as `ONS`, `R_TRIG`, or a differentiation instruction) and a **pulse timer** are often confused.

| Property | One-Shot (R_TRIG / ONS) | Pulse Timer (TP) |
| --- | --- | --- |
| **Output width** | One scan | Programmable (PT) |
| **Triggered by** | Rising edge | Rising edge |
| **Uses time base** | No (scan-based) | Yes (clock-based) |
| **Typical use** | Trigger a counter, set a latch, start a sequence | Drive an output for a defined time |
| **Output visible to slow devices** | Often too short | Yes, with suitable PT |
| **Affected by scan time** | Width equals scan time (varies) | Width is PT, with up to one scan of error |

[Inference] A one-shot output lasting a single scan can be too short for a physical output module or for a device with a slower response time. A pulse timer lets the programmer guarantee a minimum on-time.

### Applications

| Application | How the TP Is Used | Typical PT |
| --- | --- | --- |
| **Reject or diverter actuation** | Fires a pusher or air blast for a fixed time per detected part | 50 to 500 ms |
| **Alarm horn or beacon** | Sounds an alert for a fixed time per alarm event | 3 to 30 s |
| **Dosing and metering** | Opens a valve for a fixed time to dispense a fixed quantity | 0.1 to 10 s |
| **Stamping, labeling, coding** | Triggers a marking device for a set duration | 20 to 500 ms |
| **Momentary command to a drive or device** | Sends a start or reset command of defined length | 100 ms to 2 s |
| **Door or gate opener** | Energizes an actuator for a fixed time per open command | 2 to 10 s |
| **Pulse stretching** | Extends a short sensor pulse so slower logic can see it | 10 to 500 ms |
| **Lubrication shot** | Sends a fixed-duration pulse to a lubrication pump | 1 to 20 s |
| **Cycle start pulse** | Converts a held button into a clean fixed-width start signal | 100 ms to 1 s |

**Warning:** A standard PLC TP is not a safety function. Safety-related pulse outputs, such as safety door unlock pulses, must use certified safety relays or safety-rated function blocks.

### Comparison with Other Timers

| Property | TON (On Delay) | TOF (Off Delay) | **TP (Pulse)** | RTO (Retentive) |
| --- | --- | --- | --- | --- |
| **Primary function** | Delay output turn-on | Delay output turn-off | **Generate fixed-width pulse** | Accumulate time |
| **Q at rising edge of IN** | Delayed by PT | Immediate | **Immediate** | Delayed by accumulated time |
| **Q at falling edge of IN** | Immediate off | Delayed off by PT | **Not affected** | Output unchanged |
| **Retriggerable** | Not applicable | Yes | **No (standard TP)** | Not applicable |
| **Output width depends on input width** | Yes | Yes (adds PT) | **No** | Yes |
| **Reset behavior** | Resets when IN = FALSE | Resets when IN = TRUE | **Resets when pulse ended and IN = FALSE** | Explicit reset required |

### Timing Accuracy and Scan Effects

The timer is evaluated once per scan, so the actual pulse width is limited by the scan time $T_{scan}$:

$$PT \ \le\ T_{Q} \ \le\ PT + T_{scan}$$

[Inference] This bound is typical when timers compare a system clock against a stored start time. Implementations that accumulate elapsed time scan by scan may show slightly different error characteristics, so consult the vendor's documentation for exact behavior.

The output is also affected by the output module update delay and the physical response of the connected device. The pulse at the terminal is shifted by the time between the rising edge at the input and the next output update, so a pulse can begin up to $T_{scan}$ plus the input filter time after the physical event.

**Worked Example**

- Preset: $PT = 400\ \text{ms}$
- Scan time: $T_{scan} = 8\ \text{ms}$
- Input filter time: 2 ms
- Rising edge occurs at physical time $t = 0$

The input is detected between 2 ms and 10 ms after the event. The output pulse then lasts between 400 ms and 408 ms. For a pneumatic pusher, this error is negligible. For sub-10 ms pulses on a slow scan, the error can be a significant fraction of the pulse width, so consider high-speed output modules, hardware pulse-width output instructions, or interrupt-driven tasks.

**Key Points**

- The timer must be **executed every scan** to update. If it is in code that is skipped, the pulse can stall or end late.
- A very short PT (less than the scan time) produces a pulse that lasts at least one scan.
- Pulses below a few milliseconds usually require hardware timer or PTO (pulse train output) functions rather than software timers.

### Design Considerations

**Non-Retriggerable Behavior Can Drop Events**

If a second trigger arrives during a running pulse, the standard TP ignores it. When every event must produce a pulse, add queuing logic (a counter incremented on each event and decremented after each pulse), or use a retriggerable arrangement if an extended single pulse is acceptable.

**Input Must Return FALSE to Re-Arm**

After a pulse expires with the input still TRUE, the TP does not start another pulse until the input falls and rises again. A held pushbutton or a latched condition therefore produces only one pulse. This is often desirable, since it protects against continuous re-firing.

**Preset of Zero**

With $PT = 0$, most implementations produce either no output or a single-scan pulse. [Unverified] Behavior with zero or negative presets is vendor-dependent. Validate externally supplied presets (such as HMI-adjustable values) with range limits.

**Changing the Preset During a Pulse**

Changing `PT` while the pulse is running may or may not affect the current pulse, depending on the platform. A safe practice is to change presets only while the timer is idle. [Unverified] Confirm the platform's behavior if the preset must change at runtime.

**Behavior Across Mode Changes and Power Cycles**

Standard timers are generally non-retentive. After a power cycle or a STOP-to-RUN transition, the pulse is typically cancelled and Q starts FALSE. If the input is TRUE at startup, [Unverified] some platforms treat the first scan as a rising edge and produce a pulse, whereas others do not. Test this behavior, since an unwanted pulse at startup can actuate equipment.

**Unique Instance per Function**

Each TP should be a unique instance with a single call site. Reusing an instance in multiple places causes unpredictable behavior.

**Output Dependency on Input in Some Implementations**

Some platform-specific pulse timers (for example, the classic Siemens `S_PULSE`) end the pulse early if the input falls. The IEC TP does not. Choose the instruction that matches the required behavior.

**Hardware Limits of the Output**

Relay outputs have limited switching speed and life. Do not use short repeated pulses on relay outputs where transistor or solid-state outputs are required.

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Output never pulses | Input never makes a rising edge, or timer is not scanned | Check input signal and confirm the timer executes each scan |
| Pulse is shorter than expected | Wrong preset units, or an instruction that ends the pulse when the input falls (such as `S_PULSE`) | Verify `PT` and the instruction type |
| Pulse is longer than expected | Timer evaluated after a long scan, or an emulation that clears on the next scan | Check scan time and emulation logic |
| Second trigger produces no pulse | TP is non-retriggerable and the trigger arrived during the pulse | Use a queue or a retriggerable design |
| Only one pulse with a held input | Expected behavior: a rising edge is required | Release and reapply the input, or use an edge detector to generate repeated triggers |
| Unexpected pulse at power-up | Input is TRUE at startup and the first scan is treated as a rising edge | Gate the trigger with a first-scan bit or an initialization flag |
| Pulse stops mid-way | Timer is in code that is skipped, or the same instance is used elsewhere | Move the timer to always-executing code and use one instance per function |
| Output flickers | Input noise generates multiple rising edges, each retriggering after re-arm | Add a TON input filter or fix sensor wiring |
| Pulse too short for the device | One-shot used instead of a timed pulse | Use a TP with a preset matched to the device response time |

### Practice Exercises

**Exercise 1:** A labeler must receive a 150 ms pulse each time a package passes a sensor, even if the package is long and the sensor stays TRUE. Design the logic.

**Solution:** Feed the sensor to a TP with a 150 ms preset.



```
tpLabel(IN := bPackageSensor, PT := T#150MS);
bLabeler := tpLabel.Q;
```

**Exercise 2:** An operator holds a start button for 3 seconds, but the machine must receive a start command lasting exactly 1 second. Design the logic.

**Solution:** The TP converts the held button into a fixed 1-second command.



```
tpStart(IN := bStartButton, PT := T#1S);
bStartCmd := tpStart.Q;
```

**Exercise 3:** With $PT = 5\ \text{s}$, `IN` rises at $t = 0$, falls at $t = 2$ s, rises again at $t = 3$ s, falls at $t = 4$ s, and rises at $t = 6$ s. When is Q TRUE?

**Solution:** The first rising edge at 0 s starts the pulse, which runs from 0 s to 5 s. The rising edges at 3 s occur during the pulse and are ignored. Q falls at 5 s. The rising edge at 6 s occurs after the pulse ended and the input had already returned to FALSE at 4 s, so a new pulse runs from 6 s to 11 s (plus up to one scan time each).

**Exercise 4:** Explain why a TP does not generate repeated pulses when its input is held TRUE.

**Solution:** The TP responds only to a rising edge. After the first pulse, the timer stays in the Expired state, with Q FALSE, until the input returns FALSE, which re-arms it. A held input never produces another rising edge.

**Exercise 5:** A diverter should fire for 300 ms for each reject, but rejects can arrive 200 ms apart. Describe a design that does not drop rejects.

**Solution:** Increment a counter on each rising edge of the reject signal. When the counter is above zero and no pulse is active, start a TP and decrement the counter. Pulses then run one after another until the queue is empty.

### Best Practices

- Name timers descriptively, such as `Tmr_Reject_Pulse` or `tpDiverter`.
- Store presets in named constants or configuration data instead of hard-coding them in several places.
- Use one timer instance per function with a single call site.
- Add an input filter (TON) when the trigger signal is noisy.
- Decide whether dropped retriggers are acceptable, and document the choice.
- Gate startup behavior with a first-scan or initialization flag when an unwanted pulse is hazardous.
- Match the pulse width to the response time of the connected device, with margin.
- Use hardware pulse outputs for sub-scan or high-precision pulse widths.
- Test the normal path, the ignored-retrigger path, the held-input path, and power-up behavior during commissioning.
- Never use a standard TP for functional-safety timing.

**Conclusion**

The Pulse Timer produces a fixed-width output pulse on the rising edge of its input, regardless of how long the input stays TRUE. It is the standard tool for reject actuators, alarm horns, dosing valves, and any application that needs a precise and repeatable on-time. Correct use depends on understanding its non-retriggerable behavior, the rising-edge requirement for re-arming, scan-time effects on pulse width, vendor-specific differences (such as IEC `TP` versus Siemens `S_PULSE` and the Logix `ONS` plus `TON` construction), and startup behavior.

**Related Topics**

- On Delay Timers (TON)
- Off Delay Timers (TOF)
- Retentive Timers (RTO / TONR)
- Edge detection (R_TRIG, F_TRIG, ONS)
- Retriggerable monostable circuits
- Pulse-train output (PTO) and pulse-width modulation (PWM)
- Debounce and signal conditioning
- Scan cycle and task configuration
- Event queuing with counters
- Safety-rated timed outputs