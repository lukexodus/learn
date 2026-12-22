## Retentive Timers

### Overview

A **Retentive Timer** (also called **RTO** in Allen-Bradley Logix, **TONR** in Siemens and CODESYS-style platforms, or an "accumulating timer" in some vendor documentation) is a PLC timer instruction that **retains its accumulated elapsed time when its input goes FALSE**. Unlike a standard on-delay timer, it does not reset when the enable condition is lost. It resumes counting from the stored value when the input returns TRUE, and it is cleared only by an explicit **reset** command.

Four related terms are used throughout this reference:

- **Scan cycle**: the repeating PLC loop of reading inputs, executing the program, and writing outputs.
- **On Delay Timer (TON)**: a timer whose output turns TRUE after its input has stayed TRUE continuously for the preset time, and which resets its elapsed time whenever the input goes FALSE.
- **Preset Time (PT)**: the programmed duration the timer counts toward.
- **Accumulated Time (ACC / ET)**: the running total of time the timer has counted so far.

**Key Points**

- Elapsed time is **held** (not cleared) when the input goes FALSE.
- Counting **resumes** from the held value when the input returns TRUE.
- The output turns TRUE when accumulated time reaches the preset.
- A separate **reset instruction or input** is the only normal way to clear the accumulator.
- Retentive timers measure **cumulative** time, whereas a TON measures **continuous** time.
- Whether the accumulated value survives a power cycle depends on the platform and configuration, and this must be verified separately.

### Operating Principle

A retentive timer has four conceptual phases:

| Phase | Condition | Output (Q / DN) | Accumulated Time (ET / ACC) |
| --- | --- | --- | --- |
| **Idle** | Never enabled, or just reset | FALSE | 0 |
| **Timing** | IN = TRUE, $ET < PT$ | FALSE | Increasing |
| **Held** | IN = FALSE, not reset | Unchanged (FALSE if not yet done) | Frozen at last value |
| **Done** | $ET \ge PT$ | TRUE | At or above PT (platform-dependent clamping) |

While the input is TRUE, the accumulator adds the elapsed scan-to-scan time. While the input is FALSE, the accumulator holds. A reset sets it to zero:

$$ET_{n+1} =
\begin{cases}
0 & \text{Reset = TRUE} \\
ET_n + \Delta t & IN = \text{TRUE} \\
ET_n & IN = \text{FALSE}
\end{cases}$$

where $\Delta t$ is the time elapsed since the previous evaluation. The output is:

$$Q = (ET \ge PT)$$

Over $k$ separate enabled intervals with durations $T_1, T_2, \dots, T_k$, the output turns TRUE once the sum reaches the preset:

$$\sum_{i=1}^{k} T_i \ \ge\ PT$$

### Timing Diagram

The following diagram shows a retentive timer enabled in three separate intervals. The accumulator holds between intervals, reaches the preset on the third interval, and is cleared by a reset.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 520" width="860" height="520" font-family="monospace" font-size="12">
<text x="430" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Retentive Timer (RTO / TONR) Timing Diagram (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.35">
<line x1="120" y1="55" x2="120" y2="440" />
<line x1="220" y1="55" x2="220" y2="440" />
<line x1="300" y1="55" x2="300" y2="440" />
<line x1="400" y1="55" x2="400" y2="440" />
<line x1="480" y1="55" x2="480" y2="440" />
<line x1="600" y1="55" x2="600" y2="440" />
<line x1="680" y1="55" x2="680" y2="440" />
<line x1="80" y1="340" x2="800" y2="340" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="120" y="48">t1</text>
<text x="220" y="48">t2</text>
<text x="300" y="48">t3</text>
<text x="400" y="48">t4</text>
<text x="480" y="48">t5</text>
<text x="600" y="48">t6</text>
<text x="680" y="48">t7</text>
</g>
<g fill="currentColor" font-weight="bold">
<text x="20" y="85">IN</text>
<text x="20" y="185">RST</text>
<text x="20" y="285">Q</text>
<text x="20" y="400">ET</text>
<text x="808" y="344">PT</text>
</g>
<g fill="none" stroke="currentColor" stroke-width="2.5">
<path d="M80,100 L120,100 L120,60 L220,60 L220,100 L300,100 L300,60 L400,60 L400,100 L480,100 L480,60 L600,60 L600,100 L800,100" />
<path d="M80,200 L640,200 L640,160 L680,160 L680,200 L800,200" />
<path d="M80,300 L600,300 L600,260 L680,260 L680,300 L800,300" />
<path d="M80,420 L120,420 L220,380 L300,380 L400,340 L480,340 L560,340 L600,340 L680,340 L680,420 L800,420" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<line x1="120" y1="455" x2="220" y2="455" />
<line x1="120" y1="449" x2="120" y2="461" />
<line x1="220" y1="449" x2="220" y2="461" />
<line x1="300" y1="455" x2="400" y2="455" />
<line x1="300" y1="449" x2="300" y2="461" />
<line x1="400" y1="449" x2="400" y2="461" />
<line x1="480" y1="455" x2="600" y2="455" />
<line x1="480" y1="449" x2="480" y2="461" />
<line x1="600" y1="449" x2="600" y2="461" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="170" y="476">T1</text>
<text x="350" y="476">T2</text>
<text x="540" y="476">T3</text>
<text x="430" y="505">ET holds between intervals. Q turns on when T1 + T2 + part of T3 reaches PT. RST clears ET and Q.</text>
</g>
</svg>

**Event Reference**

| Time | Event | Result |
| --- | --- | --- |
| t1 | IN rises | Timer begins accumulating from 0 |
| t2 | IN falls | ET holds at the value reached (T1) |
| t3 | IN rises | Accumulation resumes from the held value |
| t4 | IN falls | ET holds again (T1 + T2) |
| t5 | IN rises | Accumulation resumes |
| t6 | ET reaches PT | Q turns TRUE (total accumulated time equals PT) |
| t7 | RST rises | ET cleared to 0, Q cleared to FALSE |

**Note:** In the diagram, the input falls at t6, shortly after the preset is reached. The output stays TRUE after the input drops because Q reflects the accumulated value, not the input state, until the reset at t7.

### State Behavior

The retentive timer can be modeled as a four-state machine.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle: Idle (ET=0, Q=FALSE)
    Timing: Timing (IN=TRUE, ET increasing)
    Held: Held (IN=FALSE, ET frozen)
    Done: Done (ET >= PT, Q=TRUE)
    Idle --> Timing: IN rising edge
    Timing --> Held: IN falls, ET < PT
    Held --> Timing: IN rises
    Timing --> Done: ET reaches PT
    Held --> Idle: Reset
    Timing --> Idle: Reset
    Done --> Idle: Reset
```

The per-scan evaluation logic can be summarized as follows.

```mermaid
flowchart TD
    A[Start of RTO evaluation] --> B{Reset = TRUE?}
    B -- Yes --> C[ET = 0, Q = FALSE]
    C --> H[End of evaluation]
    B -- No --> D{IN = TRUE?}
    D -- No --> E[Hold ET unchanged]
    E --> H
    D -- Yes --> F[ET = ET + elapsed time]
    F --> G{ET >= PT?}
    G -- Yes --> I[Q = TRUE]
    G -- No --> J[Q = FALSE]
    I --> H
    J --> H
```

### Parameters and Terminology

**Allen-Bradley (Logix) RTO Structure**

| Member | Type | Meaning |
| --- | --- | --- |
| `.PRE` | `DINT` | Preset value in milliseconds |
| `.ACC` | `DINT` | Accumulated value in milliseconds; retained when the rung goes false |
| `.EN` | `BOOL` | Enable: TRUE while the rung is true |
| `.TT` | `BOOL` | Timer timing: TRUE while the timer is actively accumulating |
| `.DN` | `BOOL` | Done: TRUE when `.ACC >= .PRE` |

The Logix `RTO` has **no reset input**. A separate **RES** (Reset) instruction, addressed to the same timer tag, clears `.ACC`, `.DN`, `.EN`, and `.TT`.

**Siemens TONR (S7-1200/1500)**

| Parameter | Direction | Data Type | Description |
| --- | --- | --- | --- |
| `IN` | Input | `BOOL` | Enables accumulation while TRUE |
| `R` | Input | `BOOL` | Reset input: clears elapsed time and output |
| `PT` | Input | `TIME` | Preset time |
| `Q` | Output | `BOOL` | TRUE when accumulated time reaches PT |
| `ET` | Output | `TIME` | Accumulated elapsed time |

**IEC 61131-3 Note**

The IEC 61131-3 standard defines `TP`, `TON`, and `TOF`. The retentive timer (`TONR` in some implementations) is a vendor extension in many environments and is not part of the core standard function block set. [Unverified] Naming and parameter details differ between platforms, so verify the exact instruction against the manufacturer's reference.

**Important:** In Allen-Bradley Logix, an `RTO` that has reached its preset keeps `.DN` TRUE and keeps accumulating until the controller clamps or the value reaches the data-type limit. A `RES` instruction is required to make the timer usable again.

### Vendor Implementations

**Allen-Bradley Logix (ControlLogix, CompactLogix)**

Uses the `RTO` instruction with a `TIMER` tag and a separate `RES` instruction. The preset and accumulator are in milliseconds.

**Allen-Bradley SLC 500 / PLC-5 / MicroLogix**

Uses an `RTO` timer element with a selectable time base (commonly 1.0 s or 0.01 s). Preset and accumulator are counts of the time base, not milliseconds. The `RES` instruction clears the timer.

**Siemens S7-1200 / S7-1500 (TIA Portal)**

Uses the `TONR` instruction with an instance data block and a dedicated `R` reset input. [Unverified] Behavior of retained instance data across power cycles depends on whether the data block is configured as retentive.

**Siemens S7-300/400 (STEP 7 Classic)**

Provides the `S_ODTS` ("stored on-delay") timer, which is retentive for a start pulse and behaves as a latched on-delay timer. [Inference] Its behavior differs from the retentive-accumulator model above, because it restarts on each new rising edge of the start input rather than resuming an accumulated value.

**CODESYS and Compatible Environments**

[Unverified] A native `TONR` may or may not be present depending on the target and library version. When no native retentive timer exists, it can be built from a `TON` and an accumulator variable, as shown in a later section.

**Omron, Mitsubishi, and Others**

Many platforms provide a dedicated **accumulating timer** instruction (for example, Omron `TTIM`, Mitsubishi `STMR`/retentive timer devices). [Unverified] Instruction names and reset methods vary by family, so consult the instruction manual of the specific model.

**Disclaimer:** Timer behavior, such as accumulator clamping, retention across power cycles, and reset semantics, may vary by vendor, firmware, and software version. Always verify against the manufacturer's instruction reference.

### Ladder Logic Examples

**Example: Machine Maintenance Hour Meter (Allen-Bradley Logix)**

A machine requires lubrication every 500 hours of running time. The running time is accumulated across many starts and stops. A technician resets the timer after servicing.

```plaintext
Rung 0: Accumulate run time

        Machine_Running                  +------------------------+
 -------] [-----------------------------| RTO                    |
        XIC                              | Timer    Lube_Timer    |
| Preset   1800000000    |
| Accum    0             |
                                         +------------------------+

Rung 1: Lube-due indicator

       Lube_Timer.DN                          Lube_Due_Lamp
 -------] [--------------------------------------( )-----
        XIC                                      OTE

Rung 2: Reset after service

       Lube_Done_PB                           Lube_Timer
 -------] [--------------------------------------(RES)---
        XIC                                      RES
```

**Note on the preset:** 500 hours equals $500 \times 3600 \times 1000 = 1{,}800{,}000{,}000$ milliseconds, which is within the range of a signed 32-bit `DINT` (maximum 2,147,483,647 ms, or roughly 596.5 hours).

**Output** (behavior trace):

| Cumulative Run Time | Machine_Running | Lube_Timer.ACC | Lube_Due_Lamp |
| --- | --- | --- | --- |
| 0 h | TRUE | 0 | OFF |
| 200 h (machine stops) | FALSE | 720,000,000 (held) | OFF |
| 200 h to 400 h (idle) | FALSE | 720,000,000 (held) | OFF |
| 500 h (total running) | TRUE | 1,800,000,000 | ON |
| Reset pressed | any | 0 | OFF |

**Example: IEC-Style Ladder with Reset Input (Siemens TONR)**

```plaintext
Rung 1: Retentive timer

        Pump_Running                    +-----------+
 -------] [-----------------------------| TONR      |
| IN     Q  |---> Pump_Service.Q
        Service_Reset                    | R         |
 -------] [-----------------------------|           |
| PT T#100h |
|        ET |
                                         +-----------+

Rung 2: Service lamp

      Pump_Service.Q                         Service_Lamp
 -------] [--------------------------------------( )-----
```

### Structured Text Examples

**Example: Siemens SCL with TONR**



```
"Pump_Service_DB"(IN := "Pump_Running",
                  R  := "Service_Reset",
                  PT := T#100H);

"Service_Lamp" := "Pump_Service_DB".Q;
```

**Example: Logix Structured Text with RTO and RES**



```
RTO(Lube_Timer);
IF Machine_Running THEN
    Lube_Timer.TimerEnable := 1;
ELSE
    Lube_Timer.TimerEnable := 0;
END_IF;

IF Lube_Done_PB THEN
    RES(Lube_Timer);
END_IF;

Lube_Due_Lamp := Lube_Timer.DN;
```

[Unverified] The exact Structured Text syntax for timer instructions in Logix differs between controller firmware revisions and between instruction-style and member-style access. Confirm against the Logix 5000 Structured Text reference for the specific version in use.

**Example: Building a Retentive Timer from a TON (Platform-Independent Logic)**

When a platform has no native retentive timer, the same behavior can be built from a `TON`, a stored accumulator, and edge detection. The example below uses a free-running 100 ms tick and a `TIME` accumulator.



```
VAR
    tonTick      : TON;
    tAccum       : TIME;
    tPreset      : TIME := T#8H;
    bEnable      : BOOL;
    bReset       : BOOL;
    bDone        : BOOL;
END_VAR

// 100 ms tick generator
tonTick(IN := NOT tonTick.Q, PT := T#100MS);

IF bReset THEN
    tAccum := T#0S;
ELSIF bEnable AND tonTick.Q THEN
    tAccum := tAccum + T#100MS;
END_IF;

bDone := (tAccum >= tPreset);
```

**How it works:**

1. The `tonTick` instance restarts itself each time it expires, producing a one-scan pulse approximately every 100 ms.
2. Each pulse, when `bEnable` is TRUE, adds 100 ms to the accumulator.
3. When `bEnable` is FALSE, the accumulator holds its value.
4. `bReset` clears the accumulator, and `bDone` reports whether the preset has been reached.

**Note:** This construction quantizes accumulation to 100 ms steps, so the effective time error is up to one tick per enabled interval. [Inference] With many short enabled intervals, quantization error can accumulate, whereas a platform's native retentive timer typically accumulates actual elapsed time. A tick shorter than the scan time cannot be resolved, so the tick period must be at least one scan time.

### Retention Across Power Cycles and Mode Changes

Two separate concepts are often confused:

| Concept | Meaning |
| --- | --- |
| **Retentive timer (instruction)** | Keeps its accumulator when the *input* goes FALSE |
| **Retentive memory (data)** | Keeps its stored value when the *controller* loses power or changes mode |

A retentive timer instruction does not by itself guarantee that the accumulator survives a power loss or a STOP-to-RUN transition. Survival depends on the memory area where the timer's data resides.

| Platform | Typical Approach | Verification Needed |
| --- | --- | --- |
| Allen-Bradley Logix | Timer tag values are generally retained through power cycles on controllers with non-volatile memory support | [Unverified] Confirm by model and firmware; some conditions (for example, a program download or first-scan reinitialization) can reset values |
| Siemens S7-1200/1500 | Instance data block elements must be marked **Retain** to survive power cycles | Check the retain flag on the instance DB and the CPU retentive memory size |
| CODESYS-based | Variables declared `VAR RETAIN` or `VAR PERSISTENT` | Confirm which retention type the target supports |

**Key Points**

- A hold-through-input-loss timer is not automatically a hold-through-power-loss timer.
- For maintenance counters and run-hour meters, explicitly configure retentive memory.
- Test by cycling power or switching modes during commissioning, and confirm the accumulator value afterward.
- A program download, a memory reset, or a battery failure can clear retained values on some controllers.

### Applications

| Application | How the Retentive Timer Is Used | Typical PT |
| --- | --- | --- |
| **Maintenance hour meter** | Accumulates machine run time across many starts and stops | 100 to 5000 h |
| **Motor winding or bearing service interval** | Tracks total energized time for preventive maintenance | 500 to 8000 h |
| **Filter or consumable life** | Accumulates pump or fan run time to schedule replacement | 100 to 2000 h |
| **Cumulative process time** | Sums active time of a step that is repeatedly interrupted | Seconds to hours |
| **Total fault or alarm duration** | Sums the time an alarm condition has been active during a shift | Minutes to hours |
| **Production-time budgeting** | Accumulates the time a machine spends in a particular mode | Hours |
| **Warm-up credit** | Sums short operating bursts until the equipment is considered warmed up | Minutes |
| **Duty-cycle monitoring** | Detects excessive total on-time within an observation period | Seconds to minutes |

### Comparison with Other Timers

| Property | TON (On Delay) | TOF (Off Delay) | **RTO (Retentive)** | TP (Pulse) |
| --- | --- | --- | --- | --- |
| **Measures** | Continuous on-time | Time since input fell | **Cumulative on-time** | Fixed pulse width |
| **Input falls during timing** | Resets ET to 0 | Starts delay | **Holds ET** | Pulse continues |
| **Reset method** | Automatic (input FALSE) | Automatic (input TRUE) | **Explicit reset instruction or input** | Automatic |
| **Output turns on** | After PT of continuous input | Immediately with input | **After cumulative PT** | Immediately |
| **Typical use** | Start-up delays, filtering | Run-on, signal stretching | **Run-hour meters, cumulative limits** | One-shot pulses |

### Design Considerations

**Always Provide a Reset Path**

A retentive timer that has reached its preset does not clear itself. Provide an explicit reset, such as a maintenance acknowledgment pushbutton, an HMI command, or a sequence step. Without one, the timer stays done indefinitely.

**Reset Authority and Access Control**

Reset commands for maintenance counters should be restricted, for example by a keyed switch, an HMI user level, or an audited command. [Inference] Unrestricted reset can invalidate the maintenance record the timer is meant to support.

**Accumulator Range Limits**

Logix timers use a 32-bit signed `DINT` in milliseconds, so the accumulator range is about 596.5 hours:

$$\frac{2{,}147{,}483{,}647\ \text{ms}}{3{,}600{,}000\ \text{ms/h}} \approx 596.5\ \text{h}$$

For longer intervals, chain timers, accumulate in minutes or hours using a separate counter, or use a platform data type with a larger range. Siemens `TIME` values are also 32-bit signed milliseconds, giving a similar limit of roughly 24.8 days.

**Accumulator Behavior After Reaching Preset**

Some platforms keep accumulating past the preset, and others clamp at the preset. Logic that depends on the final accumulator value must account for this behavior.

**Timer Must Execute Every Scan**

A retentive timer must be evaluated every scan or at the intended task rate. If the timer instruction is skipped (for example, inside a jumped routine or a conditionally called function block), the accumulation can stop or accumulate incorrectly. Platforms differ on whether time elapsed during a skipped period is counted. [Unverified] Verify this behavior for the specific controller.

**Unique Instance per Function**

Use one timer instance per measured quantity, with a single call site. Reusing the same timer tag in multiple places produces unpredictable accumulation.

**Preset Changes at Runtime**

Changing the preset while the timer is accumulating shifts the done point immediately in most implementations. Lowering the preset below the current accumulator can turn the output on instantly. [Unverified] Confirm the platform's exact comparison behavior.

### Timing Accuracy and Scan Effects

Accumulation is based on elapsed time between evaluations, so the done point is detected on the first scan after the accumulator reaches the preset. The observed detection delay is bounded by the scan time $T_{scan}$:

$$PT \ \le\ t_{detect} - t_{start,effective}\ \le\ PT + T_{scan}$$

where $t_{start,effective}$ is the point in time at which the cumulative enabled time began to count.

[Inference] On platforms that add the actual elapsed time since the last scan, timing error per enabled interval is small. On implementations that add a fixed increment per scan, accumulation error grows if the real scan time varies.

**Worked Example**

- Preset: $PT = 10\ \text{min}$
- Enabled intervals: 3 min, 4 min, and 5 min separated by idle periods
- Scan time: $T_{scan} = 20\ \text{ms}$

After the first interval the accumulator is 3 min, after the second it is 7 min, and during the third interval the preset is reached after 3 more minutes of the 5-minute interval. The output turns TRUE within 20 ms of the 10-minute cumulative mark, and the remaining 2 minutes of the third interval are accumulated beyond the preset if the platform does not clamp.

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Timer never turns on | Input never stays enabled long enough in total, or reset is active | Verify total enabled time and check the reset signal |
| Timer turns on too early | Preset set too small, or accumulator not cleared after the previous cycle | Check `.PRE` units and ensure the reset ran |
| Timer will not clear | No reset instruction, or reset condition never occurs | Add a `RES` instruction or reset input and test it |
| Timer appears to restart after power cycle | Accumulator stored in non-retentive memory | Mark the data as retentive and verify the memory size |
| Accumulator wraps or goes negative | Value exceeded the 32-bit signed range | Use a larger data type or accumulate in larger units |
| Reset does nothing | `RES` addressed to a different tag, or reset held and released in the same scan as the enable | Confirm the tag and the order of the rungs |
| Output stays on after the input falls | Expected behavior: Q reflects accumulated time, not the input | Add logic that qualifies the output with the input if needed |
| Accumulation stops unexpectedly | Timer is in code that is not executing | Move the timer to code that always executes |
| Accumulated time is shorter than the actual run time | Machine-running signal drops briefly, or scan is skipped | Debounce the input and verify the signal source |

### Practice Exercises

**Exercise 1:** A compressor must be serviced after 2000 hours of running time. Design the logic with a reset by a maintenance technician.

**Solution:** Use a retentive timer enabled by the compressor run signal and a reset input.



```
tonrService(IN := bCompressorRun,
            R  := bServiceReset,
            PT := T#2000H);
bServiceDue := tonrService.Q;
```

Because 2000 hours exceeds the range of a 32-bit millisecond `TIME`, use a minute-based or hour-based accumulator instead.

**Exercise 2:** A heater must be switched off after it has been on for a total of 15 minutes within a cycle, regardless of how many times it was turned on and off. Design the logic.

**Solution:** Use a retentive timer enabled while the heater is on, with the reset tied to the start of a new cycle.



```
tonrHeater(IN := bHeaterOn,
           R  := bCycleStart,
           PT := T#15M);
bHeaterLockout := tonrHeater.Q;
```

**Exercise 3:** With $PT = 60\ \text{s}$, the input is TRUE for 25 s, FALSE for 40 s, TRUE for 20 s, FALSE for 10 s, then TRUE again. When does the output turn on, relative to the first rising edge?

**Solution:** The accumulator reaches 25 s after the first interval and holds. After the second interval it is 45 s and holds. The remaining 15 s must accumulate during the third interval. The third interval begins at $25 + 40 + 20 + 10 = 95\ \text{s}$, so the output turns on at $95 + 15 = 110\ \text{s}$ after the first rising edge, plus up to one scan time.

**Exercise 4:** Explain why the output of an `RTO` can remain TRUE while its input is FALSE.

**Solution:** The output reflects the comparison of the accumulator against the preset, not the input state. Once the accumulator reaches the preset, it stays there until a reset clears it, so the output remains TRUE even if the input drops.

### Best Practices

- Name retentive timers descriptively, such as `Tmr_Pump1_ServiceHours` or `tonrConveyorRunTime`.
- Always provide and document a reset mechanism, and restrict access to it.
- Configure retentive memory explicitly for data that must survive power cycles.
- Confirm accumulator range limits and choose time units that do not overflow.
- Use one timer instance per measured quantity with a single call site.
- Debounce the run-status input so brief signal dropouts do not distort the accumulated total.
- Log or display the accumulated value on an HMI so operators and technicians can see remaining time.
- Test the full lifecycle during commissioning: accumulate, hold, resume, reach preset, reset, and power cycle.
- Document the meaning of the preset, such as "500 h between lubrication services per manufacturer specification".
- Do not use a standard PLC retentive timer for functional-safety timing.

**Conclusion**

The Retentive Timer accumulates enabled time across separate intervals, holds its accumulated value when the input is lost, and clears only on an explicit reset. It is the standard tool for run-hour meters, maintenance intervals, and cumulative process-time limits. Correct use depends on distinguishing retention through input loss from retention through power loss, providing and protecting a reset path, understanding accumulator range limits, and verifying vendor-specific behavior such as the Logix `RTO`/`RES` pairing and the Siemens `TONR` retain settings.

**Related Topics**

- On Delay Timers (TON)
- Off Delay Timers (TOF)
- Pulse Timers (TP)
- Timer reset instructions (RES) and reset strategies
- Up Counters and Down Counters
- Run-hour meters and preventive maintenance scheduling
- Retentive memory configuration and power-cycle behavior
- Scan cycle and task configuration
- Extending timer range with cascaded timers and counters
- HMI display of timer values and maintenance alarms