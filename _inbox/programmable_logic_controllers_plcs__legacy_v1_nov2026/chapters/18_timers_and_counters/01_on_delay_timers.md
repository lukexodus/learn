## On Delay Timers

### Overview

An **on-delay timer** (TON, "timer on-delay") delays the turning ON of an output after its enabling condition becomes true. While the input (enable) condition is true, the timer accumulates elapsed time. When the accumulated time reaches the **preset**, the timer's **done** (output) bit turns true. When the input condition goes false, the timer resets immediately: the accumulated time returns to zero and the done bit turns false.

On-delay timers are the most commonly used timer in ladder logic. They are used to:

- Delay the start of a motor, conveyor, or valve (staggered starts).
- Qualify a condition so that brief glitches do not trigger an action (alarm delays, nuisance-trip filtering).
- Debounce mechanical contacts.
- Wait for a field device to respond before checking feedback (command/feedback watchdogs).
- Build step timers in sequencers (mix for 30 seconds).
- Build oscillators (flashers) and other derived timers (off-delay, pulse, retentive).

**Key Points**

- A TON is **level-sensitive**: it times only while its input is continuously true. Any interruption of the input resets it (for a non-retentive TON).
- Three values define a TON: the **preset** (target time), the **accumulated** (elapsed) value, and the **done** bit (reached preset). Most platforms also expose an **enable** bit and a **timing** bit.
- The done bit is the standard way to act on the delay. Do not compare the accumulated value for equality with the preset, since the accumulated value can step past the preset.
- The effective delay is the preset **plus** up to one scan of uncertainty, and also depends on the platform's timer update method and the time base. Exact behavior varies by vendor, model, and firmware, so verify against your controller's documentation.
- A TON resets when its rung goes false. If the rung must stay true for the entire delay, anything that briefly breaks it (a bouncing contact, a state change in a sequencer) restarts the timing.
- The on-delay done bit is a **level**, not a pulse. It stays true as long as the input stays true after the preset elapses.
- Timers are not safety functions. Standard timer logic should not be the sole means of protecting people or equipment from hazards.

### Prerequisite Refreshers

- **Scan cycle:** The PLC repeatedly reads inputs into an image, executes rungs top to bottom and left to right, then writes outputs. Timer values and bits are updated when the timer instruction executes in its rung, and rungs that read the done bit see the updated value only if they are evaluated after the timer rung in that scan (otherwise they see it one scan later).
- **Seal-in (latching) circuit:** A rung where an output's own contact is in parallel with a start condition so the output remains ON after the start condition is released.
- **One-shot (rising-edge) instruction:** A contact-like instruction that passes power for exactly one scan when its input goes from false to true.
- **Retentive memory:** Memory whose value is preserved across power loss or a program-to-run transition, depending on platform configuration.

### Notation Used

```text
--[ X ]--             Normally open contact (XIC, examine if closed)
--[/X ]--             Normally closed contact (XIO, examine if open)
--( Y )--             Output coil (OTE)
--(L Y)--             Latch coil (OTL, set)
--(U Y)--             Unlatch coil (OTU, reset)
--( TON T PRE=t )--   On-delay timer named T with preset t
--( RES T )--         Reset instruction applied to T
--[ T.DN ]--          Timer done bit (true when ACC >= PRE)
--[ T.TT ]--          Timer timing bit (true while timing)
--[ T.EN ]--          Timer enable bit (true while the rung is true)
```

### Timer Anatomy

A timer is a data structure with several members. Names differ by platform, but the roles are the same.

| Role | Allen-Bradley name | IEC 61131-3 name | Meaning |
| --- | --- | --- | --- |
| Enable input | rung condition | `IN` | Starts and holds timing while true |
| Preset | `.PRE` | `PT` | Target time |
| Accumulated | `.ACC` | `ET` | Elapsed time so far |
| Done / output | `.DN` | `Q` | True when elapsed time reaches preset |
| Timing | `.TT` | (derived) | True while timing and not yet done |
| Enable | `.EN` | (derived) | True while the rung is true |
| Time base | timer type / base | time literal such as `T#5s` | Resolution of the accumulated value |

**Time base and resolution.** Some platforms count in fixed time-base units (for example 1 s, 0.1 s, or 0.01 s) and store preset and accumulated values as integers. Others use millisecond resolution or IEC `TIME` data types. The preset in raw units is:

$$PRE_{counts} = \frac{t_{delay}}{t_{base}}$$

For example, a 12 s delay on a 0.1 s time base requires a preset of $12 / 0.1 = 120$ counts. A coarse time base limits timing resolution, since the timer cannot resolve a delay shorter than one base unit.

### Operation

**Rules of a standard non-retentive TON:**

1. When the rung (enable) condition is **false**: accumulated value = 0, done bit = false, timing bit = false.
2. When the rung condition becomes **true**: the timer starts accumulating.
3. While timing and $ACC < PRE$: the timing bit is true and the done bit is false.
4. When $ACC \ge PRE$: the done bit is true, the timing bit is false, and the accumulated value stops (or is limited) at the preset on most platforms.
5. While the rung stays true: the done bit remains true.
6. When the rung goes false at any time: the timer resets immediately, regardless of how close to the preset it was.

The relationship between input, accumulated value, and done bit is:

$$Q = IN \land (ET \ge PT)$$

where the elapsed time $ET$ increases only while $IN$ is true and resets to 0 when $IN$ is false.

#### Basic Example

**Example**

```text
 Rung 1 - Start a 5-second delay when the Start request is true

 --[ Start_Req ]--------------------------------------( TON Delay_Tmr  PRE=5s )--

 Rung 2 - Open the valve when the delay is complete

 --[ Delay_Tmr.DN ]-----------------------------------( Valve_Open )--
```

In IEC 61131-3 Structured Text, the same function is:

```text
Delay_Tmr(IN := Start_Req, PT := T#5s);
Valve_Open := Delay_Tmr.Q;
```

**Output**

| Time | Start_Req | ACC | TT | DN | Valve_Open |
| --- | --- | --- | --- | --- | --- |
| 0.0 s | 0 | 0 | 0 | 0 | 0 |
| 1.0 s | 1 | 0 to starts | 1 | 0 | 0 |
| 3.0 s | 1 | 2.0 s | 1 | 0 | 0 |
| 6.0 s | 1 | 5.0 s (preset) | 0 | 1 | 1 |
| 8.0 s | 0 | 0 (reset) | 0 | 0 | 0 |

Start_Req became true at 1.0 s, so the done bit turns true at about 6.0 s and drops immediately when Start_Req goes false.

### Timing Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-label="On-delay timer timing diagram (svg_diagram)">
<title>On-Delay Timer Timing Diagram (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-family="monospace" font-size="15" fill="currentColor">On-Delay Timer Timing Diagram (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.4">
<line x1="150" y1="40" x2="150" y2="320" />
<line x1="330" y1="40" x2="330" y2="320" />
<line x1="430" y1="40" x2="430" y2="320" />
<line x1="500" y1="40" x2="500" y2="320" />
<line x1="620" y1="40" x2="620" y2="320" />
</g>
<g fill="none" stroke="currentColor" stroke-width="2">
<path d="M 100 110 H 150 V 70 H 430 V 110 H 500 V 70 H 560 V 110 H 700" />
<path d="M 100 190 H 150 L 330 130 V 190 H 430 V 190 H 500 L 560 170 V 190 H 700" />
<path d="M 100 270 H 330 V 230 H 430 V 270 H 700" />
<path d="M 100 330 H 150 V 300 H 330 V 330 H 700" opacity="0.0" />
</g>
<g font-family="monospace" font-size="13" fill="currentColor">
<text x="8" y="95">Input (IN)</text>
<text x="8" y="175">ACC</text>
<text x="8" y="255">Done (DN)</text>
<text x="150" y="315" text-anchor="middle">IN on</text>
<text x="330" y="315" text-anchor="middle">ACC = PRE</text>
<text x="430" y="315" text-anchor="middle">IN off</text>
<text x="560" y="315" text-anchor="middle">IN off early</text>
<text x="240" y="150" text-anchor="middle">timing</text>
<text x="380" y="215" text-anchor="middle">DN true</text>
<text x="530" y="150" text-anchor="middle">reset</text>
<text x="700" y="345" text-anchor="end">time</text>
</g>
</svg>

The diagram shows two cycles. In the first, the input stays true long enough for the accumulated value to reach the preset, the done bit turns true, and it drops when the input drops. In the second, the input drops before the preset is reached, so the accumulated value resets to zero and the done bit never turns true.

### State Diagram

```mermaid
stateDiagram-v2
    [*] --> Reset
    Reset --> Timing : IN becomes true
    Timing --> Done : ACC reaches PRE
    Timing --> Reset : IN becomes false
    Done --> Reset : IN becomes false
    Done --> Done : IN stays true
```

### Platform Implementations

The concept is the same across platforms, but the instruction names, units, and bit names differ.

| Platform | Instruction | Preset / accumulated | Output bit | Notes |
| --- | --- | --- | --- | --- |
| Allen-Bradley Logix (ControlLogix, CompactLogix) | `TON` | `.PRE`, `.ACC` in milliseconds | `.DN`, `.TT`, `.EN` | `RES` or `TOF`-style reset available; separate `RTO` for retentive |
| Allen-Bradley SLC 500 / MicroLogix / PLC-5 | `TON` | `.PRE`, `.ACC` in time-base units | `.DN`, `.TT`, `.EN` | Time base selectable (for example 1.0 s or 0.01 s) |
| Siemens S7-1200/1500 | `TON` (IEC) or `S_ODT` (legacy) | `PT`, `ET` as `TIME` | `Q` | Instance data block holds timer data |
| Mitsubishi | `T` device with `OUT T` | Preset constant or register | Timer contact | Timer resolution depends on timer class |
| Omron | `TIM`, `TIMX` | Preset in 0.1 s units (`TIM`) | Timer completion flag | Resolution varies by instruction |
| IEC 61131-3 generic | `TON` function block | `PT`, `ET` | `Q` | Standard in CODESYS and many others |

Verify the time base, maximum preset, timer resolution, and update behavior for your controller. The accumulated value and the done bit may update only when the timer instruction executes, so a timer inside a conditionally executed routine may not time normally.

### Core Application Patterns

#### Pattern 1: Delayed Start (Staggered Start)

Start a downstream device a fixed time after an upstream device runs.

**Example**

```text
 Rung 1 - Upstream conveyor command

     +--[ Conv1_Start_Req ]--+
 ----+                       +--[ Conv1_Permit ]--( Conv1_Run )--
     +--[ Conv1_Run ]--------+

 Rung 2 - Time 5 seconds after Conv1 runs

 --[ Conv1_Run ]---------------------------------------( TON Conv2_Dly  PRE=5s )--

 Rung 3 - Downstream conveyor starts after the delay

 --[ Conv2_Dly.DN ]--[ Conv2_Permit ]------------------( Conv2_Run )--
```

**How it works:** `Conv1_Run` enables the timer. After 5 seconds, `Conv2_Dly.DN` turns true and `Conv2_Run` energizes. If `Conv1_Run` drops, the timer resets and `Conv2_Run` drops immediately. Staggered starts limit inrush current and sequence material flow.

#### Pattern 2: Qualifying a Condition (Alarm Delay)

Require a condition to persist before acting on it, to reject transient spikes.

**Example**

```text
 Rung 1 - Tank high level must persist for 3 seconds

 --[ Tank_HH_Sw ]--------------------------------------( TON HH_Dly  PRE=3s )--

 Rung 2 - Alarm active follows the qualified condition

 --[ HH_Dly.DN ]---------------------------------------( Alm_HH_Active )--
```

The design trade-off is $t_{response} \approx t_{delay} + t_{scan} + t_{filter}$. A longer delay rejects more noise but slows the response to genuine events. Set the delay from the process dynamics, not as an arbitrary round number, and never delay a protective trip beyond what the process can tolerate.

#### Pattern 3: Input Debounce

Remove contact chatter by requiring a stable input for a short time before it is accepted.

**Example**

```text
 Rung 1 - Accept the pushbutton only after 30 ms of stable closure

 --[ PB_Raw ]------------------------------------------( TON PB_Deb  PRE=30ms )--

 Rung 2 - Use the debounced signal everywhere else

 --[ PB_Deb.DN ]---------------------------------------( PB_Clean )--
```

The preset should be longer than the contact bounce time and shorter than the shortest legitimate press. Typical values are 10 to 50 ms, depending on the device. Many digital input modules also provide configurable hardware filters. This pattern also adds a delay to the signal on every press, which matters for fast events.

#### Pattern 4: Command/Feedback Watchdog

Detect failure to start by checking feedback only after the device has had time to respond.

**Example**

```text
 Rung 1 - Commanded but no running feedback

 --[ Motor_Cmd ]--[/Motor_FB ]-------------------------( TON NoFB_Tmr  PRE=3s )--

 Rung 2 - Latch the fault if the mismatch persists

 --[ NoFB_Tmr.DN ]-------------------------------------(L Fault_NoFB )--
```

The preset must exceed the device's normal response time. Without the timer, the fault would latch on every start, since feedback is briefly absent after the command.

#### Pattern 5: Process Step Timer (Mix for 30 Seconds)

```text
 Rung 1 - Run the mixer while the Mix step is active

 --[ EQU State 20 ]------------------------------------( Mixer_Cmd )--

 Rung 2 - Time the mix step

 --[ EQU State 20 ]------------------------------------( TON Mix_Tmr  PRE=30s )--

 Rung 3 - Move to the next step when the timer finishes

 --[ EQU State 20 ]--[ Mix_Tmr.DN ]---------------------( MOV 30 State )--
```

The timer resets automatically when `State` leaves 20, because the timer rung goes false. A timer that must restart between two consecutive steps whose conditions both stay true needs a separate timer per step, or an explicit reset on transition.

#### Pattern 6: Off-Delay from an On-Delay Timer (Run-On)

When a native off-delay timer is not available, a seal-in plus a TON can hold an output ON for a time after its trigger drops.

**Example**

```text
 Rung 1 - Run-on flag: set by the trigger, cleared when the delay finishes

     +--[ Trigger ]-----+
 ----+                  +--[/RunOn_Tmr.DN ]--( RunOn_Flag )--
     +--[ RunOn_Flag ]--+

 Rung 2 - Time only while the trigger is off and the flag is on

 --[/Trigger ]--[ RunOn_Flag ]-------------------------( TON RunOn_Tmr  PRE=60s )--

 Rung 3 - Output

 --[ RunOn_Flag ]--------------------------------------( Fan_Cmd )--
```

While `Trigger` is true, the output is on and the timer is held reset. When `Trigger` drops, the timer starts, and after 60 seconds `RunOn_Tmr.DN` opens the rung and clears the flag. Where a native `TOF` exists, prefer it.

#### Pattern 7: Flasher (Oscillator) with Two On-Delay Timers

```text
 Rung 1 - Off-phase timer

 --[ Enable ]--[/Clk_T2.DN ]---------------------------( TON Clk_T1  PRE=500ms )--

 Rung 2 - On-phase timer

 --[ Clk_T1.DN ]---------------------------------------( TON Clk_T2  PRE=500ms )--

 Rung 3 - Clock output

 --[ Clk_T1.DN ]---------------------------------------( Flash_Clk )--
```

The period is approximately $T \approx PRE_1 + PRE_2 + \epsilon$, with $\epsilon$ a small error of roughly one to two scan times. Many controllers provide built-in clock-pulse bits that are simpler where precision is not critical.

#### Pattern 8: Time-Limited Hold (Minimum On-Time or Anti-Short-Cycle)

A motor or compressor must not restart too soon after stopping.

```text
 Rung 1 - Start the lockout timer while the motor is off after having run

 --[/Comp_Run ]---------------------------------------( TON Restart_Tmr  PRE=180s )--

 Rung 2 - Restart is permitted only after the lockout elapses

 --[ Restart_Tmr.DN ]---------------------------------( Restart_Permit )--
```

On power-up, the timer starts timing from zero, so the first start is delayed by the lockout interval. Whether that is desired, and whether the lockout should survive a power cycle (retentive memory), is a design decision to document.

### Accumulated Value Versus Done Bit

Use the **done bit** to act on a completed delay.

| Approach | Reliability | Notes |
| --- | --- | --- |
| Contact on `T.DN` | Reliable | Standard method |
| `EQU T.ACC T.PRE` | Fragile | ACC may exceed or skip the preset, or be capped on some platforms |
| `GEQ T.ACC value` | Reliable for intermediate thresholds | Useful for "after 2 s, do X" while the timer continues to 5 s |

Intermediate thresholds on one timer make multi-stage actions simple:

```text
 Rung 1 - One timer for the whole sequence

 --[ Seq_Active ]--------------------------------------( TON Seq_Tmr  PRE=10s )--

 Rung 2 - Stage 1 after 2 seconds

 --[ GEQ Seq_Tmr.ACC 2000 ]----------------------------( Stage1_Cmd )--

 Rung 3 - Stage 2 after 6 seconds

 --[ GEQ Seq_Tmr.ACC 6000 ]----------------------------( Stage2_Cmd )--
```

The units of `.ACC` depend on the platform and time base (the example assumes milliseconds). Confirm before comparing against constants.

### Modifying and Reading Timer Values

| Task | Approach | Caution |
| --- | --- | --- |
| Variable preset (recipe, HMI) | Move a value into `.PRE` or the preset input | Validate range and units; changing the preset while timing may behave differently by platform |
| Show remaining time | $t_{remaining} = PRE - ACC$ | Limit to zero minimum |
| Show elapsed time | Read `.ACC` | Convert units for the display |
| Percent complete | $\%= 100 \cdot \frac{ACC}{PRE}$ | Guard against division by zero when PRE = 0 |
| Force a restart | Interrupt the enable condition for at least one scan, or use a reset instruction | Reset instruction applicability depends on timer type |

The remaining time is:

$$t_{remaining} = \max(0,\; PRE - ACC)$$

**Preset of zero.** Behavior with a zero preset varies by platform. Some controllers make the done bit true on the first scan the rung is true, others on the following scan. Avoid zero presets or test the behavior explicitly.

**Changing the preset on the fly.** Writing a new preset smaller than the current accumulated value typically makes the done bit true on the next evaluation, but this is platform-specific. Verify before relying on it.

### Retentive Timers Compared

A standard TON is non-retentive. For cumulative timing (total run hours, accumulated heater time), use a **retentive on-delay timer** (RTO, TONR) that holds its accumulated value when its enable goes false and requires an explicit reset.

| Property | Non-retentive TON | Retentive timer (RTO, TONR) |
| --- | --- | --- |
| Enable goes false | ACC resets to 0 | ACC holds its value |
| Enable returns true | Timing restarts from 0 | Timing resumes from held value |
| Reset method | Automatic | Explicit reset instruction required |
| Typical use | Delays, qualifiers, watchdogs | Run-time totals, cumulative limits |

Retentive timers can also remain at their accumulated value across power cycles on some platforms, depending on memory retention configuration.

### Behavior in the Scan Cycle

#### Update Timing and Accuracy

The measured delay from the moment the input condition becomes true to the moment the done bit is seen by other logic is:

$$t_{actual} \approx PRE + \Delta_{scan}$$

where $\Delta_{scan}$ is a timing uncertainty of up to roughly one to two scan times (input sampling, the timer's update method, and the rung order of the consumer). On controllers that timestamp or use a free-running clock, the timer is accurate to its time base. On controllers that add the elapsed scan time on each execution, the accuracy depends on the scan-time jitter. [Inference] For delays much longer than the scan time, this error is negligible. For delays comparable to the scan time, it is significant, and a hardware timer, high-speed timer, or periodic task may be needed.

#### Rung Order Effects

If the rung reading `T.DN` sits above the timer rung, it sees the done bit from the previous scan. This adds one scan of delay and can make two consumers of the same done bit disagree.

```text
 Rung 1 - CONSUMER above timer (sees DN one scan late)

 --[ Dly.DN ]------------------------------------------( Action_A )--

 Rung 2 - Timer

 --[ Start ]-------------------------------------------( TON Dly  PRE=5s )--

 Rung 3 - CONSUMER below timer (sees DN in the same scan)

 --[ Dly.DN ]------------------------------------------( Action_B )--
```

Place the timer before the rungs that use its bits.

#### Timers in Conditionally Executed Code

A timer instruction inside a routine or section that is skipped, or inside a branch that is not evaluated every scan, may not update. Depending on the platform, the accumulated value may freeze, continue measuring real time, or reset. [Inference] Many platforms freeze the instruction state while the code is skipped. Keep timers in code that executes every scan, and pass the resulting bits to conditional code.

#### Power Loss and Mode Changes

A non-retentive TON typically resets to zero on power-up and on a program-to-run transition. If the delay protects equipment (for example a restart lockout), decide whether the delay should be honored after a power cycle, and use retentive memory or a real-time clock comparison if so.

### Combining a TON with Other Instructions

#### TON With a Seal-In (Start Delay With Memory)

Start a process after a delay and keep it running even if the start signal is only momentary.

```text
 Rung 1 - Remember the start request

     +--[ Start_PB ]--+
 ----+                +--[ Stop_OK ]--( Start_Pending )--
     +--[ Start_Pending ]+

 Rung 2 - Delay

 --[ Start_Pending ]-----------------------------------( TON Start_Dly  PRE=10s )--

 Rung 3 - Run after the delay (horn or warning during delay is a common addition)

 --[ Start_Dly.DN ]--[ Run_Permit ]--------------------( Equip_Run )--

 Rung 4 - Pre-start warning during the delay

 --[ Start_Pending ]--[/Start_Dly.DN ]------------------( Warning_Horn )--
```

A pre-start warning delay is common where equipment can start unexpectedly. The warning and delay are an operational measure, not a safety function in themselves. Where people could be endangered, follow the applicable machine-safety standards and the site's risk assessment.

#### TON With a One-Shot

A timer's done bit is a level. To trigger an action **once** when the delay completes, pair the done bit with a one-shot.

```text
 Rung 1 - Time the dwell

 --[ Dwell_Active ]------------------------------------( TON Dwell_Tmr  PRE=4s )--

 Rung 2 - One-scan pulse when the dwell completes

 --[ Dwell_Tmr.DN ]--[ONS ONS_Dwell]-------------------( Dwell_Done_Pulse )--

 Rung 3 - Count the completed dwell

 --[ Dwell_Done_Pulse ]---------------------------------( CTU Cycle_Cnt  PRE=100 )--
```

Without the one-shot, a counter fed directly by `Dwell_Tmr.DN` would count once per true transition on platforms that edge-detect the count input, but a data instruction such as an add would repeat each scan.

#### TON in a Series Chain

Chains of timers (each started by the previous done bit) produce sequences, but the total time is the sum of the presets plus accumulated scan error.

$$t_{total} = \sum_{i=1}^{n} PRE_i + \sum_{i=1}^{n} \epsilon_i$$

For more than a few stages, a state machine with one timer is easier to document and debug than a long timer chain.

### Common Mistakes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Timer never reaches preset | Enable condition drops intermittently (contact bounce, momentary start button) | Seal in the enable condition or use a stable signal, add debounce |
| Done bit true immediately | Preset is zero or too small, or units mismatch with the time base | Check preset value and time base |
| Delay far longer or shorter than expected | Preset entered in wrong units (seconds vs. milliseconds vs. time-base counts) | Verify time base and units |
| Done bit stays true after the condition ends | Wrong timer type (retentive), or timer rung still true | Verify the rung condition and timer type |
| Timer restarts on its own | Enable rung toggles with a sequence state or a flickering input | Use a dedicated timer per step or a stable enable |
| Action one scan late | Consumer rung above the timer | Place timer before consumers |
| Action repeats every scan after done | Using the done level to drive a data instruction | Use a one-shot on the done bit |
| Timer value freezes | Timer in a skipped routine or branch | Move the timer to code that always executes |
| Two timers with the same name | Shared timer data written from two rungs (double instance) | One timer instruction per timer tag |
| Delay shifts between runs | Scan-time jitter, platform update method | Use a platform with a precise timer, or a periodic task |
| Timer resets at program changes | Online edit or mode change resets non-retentive timers | Plan for it, or use retentive timers where appropriate |
| Done bit used with `EQU` on `.ACC` | Fragile equality check | Use the done bit or `GEQ` |

**Two timer instructions on one tag.** Each timer tag must be driven by exactly one timer instruction. Two `TON` instructions addressing the same tag overwrite each other's accumulated value and corrupt the timing, which is a form of the double-coil defect.

### Testing and Commissioning Checklist

1. Set the enable condition true and confirm the accumulated value starts counting from zero.
2. Observe the done bit turning true when the accumulated value reaches the preset, and measure the actual delay with a stopwatch or trend.
3. Drop the enable condition before the preset and confirm the accumulated value resets and the done bit never turns true.
4. Hold the enable condition true after done and confirm the done bit stays true.
5. Drop the enable condition after done and confirm everything resets immediately.
6. Confirm the preset units and time base by comparing the programmed value to the measured delay.
7. Cycle power and switch between program and run modes and confirm the timer behaves as designed.
8. Check the effect of rung order by watching the delay between the done bit and its consumers.
9. For safety-relevant or equipment-protecting delays, measure the real process response and record the basis of the preset.
10. Verify each timer tag appears in exactly one timer instruction (use cross-reference).

### Practice Exercises

1. Write a ladder program that starts three conveyors in sequence, each 4 seconds after the previous one, and stops all three immediately when a Stop input drops. Draw the timing diagram.
2. A pressure switch occasionally spikes for 100 ms. Design an alarm that triggers only if the pressure remains high for 2 seconds, then holds until acknowledged.
3. Convert a 45-second delay to timer presets for a 1 s, 0.1 s, and 0.01 s time base and for a millisecond-based timer.
4. Build a 10-second pre-start warning horn that sounds during the delay and then starts a conveyor, and explain why this does not replace a safety function.
5. Replace a chain of four timers with one timer and four `GEQ` comparisons, and compare the two designs for readability and failure behavior.
6. Using a scan table, show how a consumer placed above a TON rung sees the done bit one scan late, and quantify the delay for a 20 ms scan.
7. Design a compressor restart lockout of 3 minutes that survives a power cycle, and list the platform features you would use.

**Conclusion**

The on-delay timer converts a **sustained condition** into a **delayed event**: the output turns on only after the input has stayed true for the full preset, and any interruption resets the timing. Using the done bit rather than comparing the accumulated value, understanding the preset's time base, placing the timer before its consumers, and pairing the done level with a one-shot when a single action is needed prevent most timer defects. Applied carefully, the same instruction supports staggered starts, signal qualification, debouncing, feedback watchdogs, step timing, and oscillators, and it provides the building block for more complex timing functions.

**Related Topics**

- Off-delay timers (TOF)
- Retentive and cumulative timers (RTO, TONR)
- Pulse timers (TP) and one-shot timing
- Timer accuracy, time bases, and scan-time effects
- Cascading timers and timer chains
- Flasher, oscillator, and clock-pulse circuits
- Debouncing and input filtering
- Command and feedback watchdog patterns
- Sequencers and state machines with step timers
- Counters and combining timers with counters
- Rising-edge detection and one-shot instructions
- Fault latching and alarm delay patterns