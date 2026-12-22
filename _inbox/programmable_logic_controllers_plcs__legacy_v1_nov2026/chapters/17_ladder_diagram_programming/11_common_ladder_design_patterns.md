## Common Ladder Design Patterns


### Overview

A **ladder design pattern** is a proven, reusable arrangement of contacts, coils, timers, counters, and data instructions that solves a recurring control problem. Patterns give programmers a shared vocabulary ("seal-in", "one-shot", "permissive chain", "first-out"), and they make programs predictable to read, test, and maintain.

This reference covers the patterns used in most industrial ladder programs:

- Latching and unlatching: seal-in and set/reset.
- Edge detection and toggling.
- Interlocking and permissive chains.
- Timer patterns: delays, run-on, pulses, flashers, watchdogs.
- Counter patterns.
- Hysteresis (deadband) control.
- Sequencing and state machines.
- Alarm handling and fault latching.
- Hand/Off/Auto mode selection.
- Initialization, scaling, and reusable device modules.
- Anti-patterns to avoid.

**Key Points**

- A PLC executes the program cyclically (the **scan cycle**): read inputs, solve rungs in order, write outputs. Most pattern bugs come from misunderstanding what a bit holds *at the moment a rung is evaluated*.
- Rungs evaluate top to bottom and left to right, so **rung order is part of the logic**.
- A **seal-in** circuit remembers a command using the output's own contact. A **set/reset** pair remembers it using retentive latch instructions.
- Buttons and sensors stay true for many scans. Anything that must happen once per event needs a **one-shot** (rising-edge pulse).
- Structure programs in layers: input conditioning, permissives, control patterns, fault/alarm logic, then output mapping. Write each coil from exactly one place.
- Keep **commands** (what the logic wants), **permissives** (what allows it), and **physical outputs** (what the hardware does) in separate bits.
- Safety functions (E-stop, light curtains, guard locking) should be implemented with safety-rated hardware or a safety controller per applicable standards. The patterns here describe *standard process control logic*, not a substitute for safety design.
- Instruction names, edge semantics, first-scan bits, and timer-bit behavior vary by vendor, model, and firmware. Verify against your controller's documentation.

### Prerequisite Refreshers

- **Scan cycle:** The PLC repeatedly reads inputs into an image table, executes the program, and writes the output image to the hardware. A coil written mid-scan is visible to rungs evaluated *after* it in the same scan, and to rungs evaluated *before* it only on the next scan.
- **One-shot (rising-edge) instruction:** A contact-like instruction (`ONS`, `OSR`, `P_TRIG`, `R_TRIG`, `PLS`, `DIFU`) that passes power for exactly one scan when its input goes from false to true. It uses a storage bit to remember the previous input state.
- **TON (on-delay timer):** Accumulates time while its rung is true and sets its done bit when the accumulated value reaches the preset. It resets when the rung goes false.
- **Latch (`OTL`) and unlatch (`OTU`):** Retentive set and reset instructions. The bit holds its state until the opposite instruction acts on it.

### Notation Used

```text
--[ X ]--          Normally open contact (XIC, examine if closed)
--[/X ]--          Normally closed contact (XIO, examine if open)
--( Y )--          Output coil (OTE)
--(L Y)--          Latch coil (OTL, set)
--(U Y)--          Unlatch coil (OTU, reset)
--[ONS M]--        One-shot rising edge with storage bit M
--( TON T PRE=t )--  On-delay timer
--( CTU C PRE=n )-- Up counter
--( RES X )--      Reset instruction
--( MOV v D )--    Move value v to destination D
--[ EQU A B ]--    Compare A = B (also NEQ, GEQ, LEQ)
```

### Program Architecture: The Layered Pattern

Most maintainable ladder programs process data in one direction through five layers. Each layer only reads from layers before it and writes bits the next layer consumes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 210" width="760" height="210" role="img" aria-label="Layered ladder program structure (svg_diagram)">
<title>Layered Ladder Program Structure (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="monospace" font-size="15" fill="currentColor">Layered Ladder Program Structure (svg_diagram)</text>
<g fill="none" stroke="currentColor" stroke-width="2">
<rect x="10" y="55" width="130" height="100" rx="6" />
<rect x="162" y="55" width="130" height="100" rx="6" />
<rect x="314" y="55" width="130" height="100" rx="6" />
<rect x="466" y="55" width="130" height="100" rx="6" />
<rect x="618" y="55" width="130" height="100" rx="6" />
</g>
<g stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)">
<line x1="140" y1="105" x2="160" y2="105" />
<line x1="292" y1="105" x2="312" y2="105" />
<line x1="444" y1="105" x2="464" y2="105" />
<line x1="596" y1="105" x2="616" y2="105" />
</g>
<g font-family="monospace" font-size="11" fill="currentColor" text-anchor="middle">
<text x="75" y="82" font-weight="bold">1. Inputs</text>
<text x="75" y="102">debounce, edge,</text>
<text x="75" y="118">scaling, quality</text>
<text x="227" y="82" font-weight="bold">2. Permissives</text>
<text x="227" y="102">interlocks, modes,</text>
<text x="227" y="118">guards, E-stop OK</text>
<text x="379" y="82" font-weight="bold">3. Patterns</text>
<text x="379" y="102">seal-in, timers,</text>
<text x="379" y="118">counters, steps</text>
<text x="531" y="82" font-weight="bold">4. Faults/Alarms</text>
<text x="531" y="102">latch, acknowledge,</text>
<text x="531" y="118">reset, first-out</text>
<text x="683" y="82" font-weight="bold">5. Outputs</text>
<text x="683" y="102">one coil per</text>
<text x="683" y="118">physical output</text>
<text x="380" y="190">Rule: every bit is written by exactly one rung</text>
</g>
</svg>

Following this layering gives three benefits:

1. Troubleshooters can find a bit's logic quickly.
2. Interlocks live in one place, so they cannot be bypassed by a second coil elsewhere.
3. Hardware changes (swapping an input channel, for example) touch only the first or last layer.

### Pattern 1: Seal-In (Start/Stop Latch)

**Intent:** Hold an output ON after a momentary start signal is released, and drop it on a stop, fault, or loss of a permissive.

**Example**

```text
 Rung 1 - Motor run command (stop-dominant seal-in)

     +--[ Start_PB ]--+
 ----+                +--[ Stop_OK ]--[ OL_OK ]--( Run_Cmd )--
     +--[ Run_Cmd  ]--+
```

The Boolean equation is:

$$Run_{n+1} = (Start \lor Run_n) \land Stop\_OK \land OL\_OK$$

**How it works:**

- Pressing `Start_PB` energizes `Run_Cmd`.
- `Run_Cmd`'s own contact in parallel with the start contact keeps the rung true after the button is released.
- The series stop and overload contacts sit *after* the parallel branch, so any of them breaking drops the rung and the seal-in releases. This is **stop-dominant** behavior.

**Output**

| Scan | Start_PB | Stop_OK | OL_OK | Run_Cmd |
| --- | --- | --- | --- | --- |
| 1 | 0 | 1 | 1 | 0 |
| 2 | 1 | 1 | 1 | 1 |
| 3 | 0 | 1 | 1 | 1 (sealed) |
| 4 | 0 | 0 | 1 | 0 (stop pressed) |
| 5 | 0 | 1 | 1 | 0 (does not restart) |

**Design notes:**

- Wire the physical stop button **normally closed**. A healthy circuit reads `1` (`Stop_OK`), and a broken wire reads `0` and stops the motor (fail-safe wiring).
- Do not put the stop contact inside the start branch. That makes the stop only effective while the start is pressed.
- If a start must win over stop for a specific reason (rare, such as jog functions), document it explicitly.

### Pattern 2: Set/Reset (Latch/Unlatch) Pair

**Intent:** Remember an event (alarm, sequence step, mode request) independently of continuing input conditions.

**Example**

```text
 Rung 1 - Set
 --[ Set_Cond ]------------------------------------( L Flag )--

 Rung 2 - Reset
 --[ Reset_Cond ]----------------------------------( U Flag )--
```

**Dominance depends on rung order:** if both conditions are true in the same scan, the instruction executed *last* decides the final state. Place the dominant rung last. For safety-related or fault-related flags, make the reset rung conditional on the fault being cleared so a reset can never mask an active fault.

| Property | Seal-in | Set/Reset |
| --- | --- | --- |
| Coils used | One `OTE` | `OTL` and `OTU` |
| Dominance | Defined by series contacts | Defined by rung order |
| Retentive across power loss | No (typically) | Often yes (platform-dependent) |
| Best for | Motors, simple run commands | Alarms, faults, sequence flags |
| Risk | Double-coil confusion | Unintended retention after power cycle |

Retentive latches can restart equipment unexpectedly after a power cycle. Decide retentivity deliberately and force known startup states (see the First-Scan Initialization pattern).

### Pattern 3: One-Shot (Rising-Edge Pulse)

**Intent:** Convert a level that lasts many scans into a pulse that lasts exactly one scan.

**Example**

```text
 Rung 1 - Edge pulse
 --[ Button ]--[ONS ONS_Mem_1]---------------------( Pulse )--
```

The pulse is defined by comparing the present and previous scan values:

$$P_n = B_n \land \lnot B_{n-1}$$

**Rules:**

- Use a unique storage bit for every one-shot.
- Do not place an `ONS` in a branch, routine, or subroutine that is not executed every scan, because its storage bit stops updating and edges are missed or doubled.
- Where available, a falling-edge instruction (`OSF`, `F_TRIG`, `PLF`, `DIFD`) should be preferred over emulating one with a normally closed contact and a rising-edge instruction.
- Some platforms produce a pulse on the first scan or after a mode change. Mask it with a first-scan bit if it matters.

One-shots are the foundation of toggles, counters of discrete events, "do once" actions, and acknowledge buttons.

### Pattern 4: Toggle and Alternation

**Intent:** Change a bit's state on every event (push-on/push-off, divide-by-two, alternating equipment).

**Example**

```text
 Rung 1 - Pulse
 --[ Button ]--[ONS ONS_Mem_2]---------------------( Pulse )--

 Rung 2 - Single-rung XOR toggle with fault reset

     +--[ Pulse ]--[/Q ]--+
|                    |
 ----+                    +--[ Fault_Free ]--------( Q )--
|                    |
     +--[/Pulse ]--[ Q ]--+
```

The behavior is a T flip-flop:

$$Q_{n+1} = Q_n \oplus P_n$$

This works because a coil's *old* value is read by contacts earlier in the rung before the coil updates. A naive two-rung `OTL`/`OTU` toggle fails because both rungs see the same pulse in the same scan. If you use latch/unlatch, snapshot the prior state in a separate bit that is updated after both decision rungs.

**Alternation** uses the same idea with a cycle-complete event instead of a button. For three or more devices, rotate an index:

$$L_{k+1} = (L_k + 1) \bmod N$$

### Pattern 5: Interlocking (Mutual Exclusion)

**Intent:** Prevent two incompatible outputs from being ON at once (forward/reverse, fill/drain, extend/retract).

**Example**

```text
 Rung 1 - Forward command

     +--[ Fwd_PB ]--+
 ----+              +--[/Rev_Cmd ]--[ Stop_OK ]--( Fwd_Cmd )--
     +--[ Fwd_Cmd ]-+

 Rung 2 - Reverse command

     +--[ Rev_PB ]--+
 ----+              +--[/Fwd_Cmd ]--[ Stop_OK ]--( Rev_Cmd )--
     +--[ Rev_Cmd ]-+
```

Each rung contains the *other* command's normally closed contact. If both buttons are pressed in the same scan, the first rung to execute (`Fwd_Cmd`) energizes, and the second sees `Fwd_Cmd` true and is blocked. This makes rung order the tiebreaker, so document it.

**Important:** For reversing starters and similar hazards, software interlocking should be backed up by **hardware interlocking** (mechanically or electrically interlocked contactors). The program cannot detect a welded contact or a hardware fault by itself.

### Pattern 6: Command, Permissive, and Output Separation

**Intent:** Keep what the control logic *wants* separate from what conditions *allow* and what the hardware *does*.

**Example**

```text
 Rung 1 - Permissives (all must be true to allow running)

 --[ EStop_OK ]--[ Guard_Closed ]--[ OL_OK ]--[/Fault_Latched ]--( Run_Permit )--

 Rung 2 - Command (seal-in)

     +--[ Start_Req ]--+
 ----+                 +--[ Stop_OK ]--[ Run_Permit ]--( Run_Cmd )--
     +--[ Run_Cmd   ]--+

 Rung 3 - Output mapping (the only rung that writes the coil)

 --[ Run_Cmd ]--------------------------------------( Motor_Contactor )--
```

**Benefits:**

- Interlock logic lives in one rung, easy to audit.
- The physical output can be forced or simulated without disturbing control logic.
- Using `Run_Cmd` (not the physical coil or its feedback) as a condition elsewhere keeps behavior consistent when the output is forced, disabled, or disconnected.
- The "one coil per bit" rule is easy to enforce with cross-reference tools.

**Terminology:**

| Term | Meaning | Example |
| --- | --- | --- |
| Permissive | Condition that must be true to *allow* an action | Guard closed, lube pressure OK |
| Interlock | Condition that *prevents* conflicting or unsafe actions | Reverse blocks forward |
| Command | Request to act | Start request, auto call |
| Fault | Condition that forces a stop and may latch | Overload trip |

### Pattern 7: Timer Patterns

#### 7a. On-Delay Start (Staggered Start or Qualified Condition)

```text
 Rung 1 - Delay the downstream conveyor 5 seconds after upstream runs

 --[ Conv1_Run ]-----------------------------------( TON Conv2_Dly  PRE=5s )--

 Rung 2

 --[ Conv2_Dly.DN ]--------------------------------( Conv2_Cmd )--
```

On-delays are used for staggered starts, qualifying noisy conditions before alarming, and debouncing.

#### 7b. Off-Delay Run-On (Fan or Pump Overrun)

An off-delay timer keeps an output ON for a time after its enabling condition drops.

```text
 Rung 1 - Fan runs 60 seconds after heater turns off

 --[ Heater_On ]-----------------------------------( TOF Fan_Tmr  PRE=60s )--

 Rung 2

 --[ Fan_Tmr.Q ]-----------------------------------( Fan_Cmd )--
```

`Q` is the IEC 61131-3 output name. In Allen-Bradley `TOF`, the `.DN` bit follows the same on/off behavior. Platforms without a native off-delay can build one from a seal-in plus a `TON` that unseals after the delay.

#### 7c. Fixed-Length Pulse

```text
 Rung 1 - Start pulse on rising edge of trigger

 --[ Trig ]--[ONS ONS_Mem_3]-----------------------(L Pulse_Active )--

 Rung 2 - Time the pulse

 --[ Pulse_Active ]--------------------------------( TON Pulse_Tmr  PRE=2s )--

 Rung 3 - End the pulse

 --[ Pulse_Tmr.DN ]---------------------------------(U Pulse_Active )--

 Rung 4

 --[ Pulse_Active ]--------------------------------( Horn )--
```

IEC platforms provide a `TP` pulse timer that performs this directly.

#### 7d. Flasher (Oscillator)

```text
 Rung 1 - Off-phase timer

 --[ Enable ]--[/Clk_T2.DN ]-----------------------( TON Clk_T1  PRE=500ms )--

 Rung 2 - On-phase timer

 --[ Clk_T1.DN ]-----------------------------------( TON Clk_T2  PRE=500ms )--

 Rung 3 - Clock bit

 --[ Clk_T1.DN ]-----------------------------------( Flash_Clk )--
```

The period is approximately the sum of the two presets plus a small error of one to two scan times, and accuracy depends on how the platform updates timers. Many controllers provide built-in clock-pulse memory bits that are simpler where precision is not critical.

#### 7e. Feedback Watchdog (Command/Feedback Mismatch)

```text
 Rung 1 - Commanded but no run feedback

 --[ Run_Cmd ]--[/Run_FB ]-------------------------( TON NoFB_Tmr  PRE=3s )--

 Rung 2 - Latch fault

 --[ NoFB_Tmr.DN ]---------------------------------(L Fault_NoFB )--

 Rung 3 - Feedback present with no command (welded contactor or stuck starter)

 --[/Run_Cmd ]--[ Run_FB ]--------------------------( TON StuckFB_Tmr  PRE=3s )--

 Rung 4

 --[ StuckFB_Tmr.DN ]------------------------------(L Fault_StuckFB )--
```

The preset must exceed the device's normal start-up time. Watching both directions detects failure to start and failure to stop.

#### 7f. Run-Time Accumulation

A retentive timer (`RTO`) or a counter driven by a one-second clock bit accumulates hours of operation for maintenance scheduling and runtime-balanced alternation:

$$Hours = \frac{Seconds_{accum}}{3600}$$

### Pattern 8: Counter Patterns

#### 8a. Batch Counting

```text
 Rung 1 - Debounce and edge-detect the sensor

 --[ Prox_Deb.DN ]--[ONS ONS_Cnt]-----------------( Prox_Pulse )--

 Rung 2 - Count items

 --[ Prox_Pulse ]----------------------------------( CTU Box_Cnt  PRE=12 )--

 Rung 3 - Batch complete

 --[ Box_Cnt.DN ]----------------------------------( Batch_Done )--

 Rung 4 - Reset when the batch is consumed

 --[ Batch_Ack ]-----------------------------------( RES Box_Cnt )--
```

**Notes:**

- Counters count transitions, not levels. Many platforms edge-detect the counter input internally, so a separate one-shot may be redundant. Verify for your instruction set.
- A product sensor that chatters or sees multiple edges per item (reflective labels, gaps in a carton) causes miscounts. Filter the input or use a minimum-gap timer.
- Make sure the sensor's pulse is longer than the scan time plus input filter time, or use a high-speed counter input.

#### 8b. Up/Down Inventory

Use `CTU` for items entering and `CTD` (or a combined up/down counter) for items leaving, with a reset path and range limits so the value cannot go negative or beyond capacity.

#### 8c. Modulo Counter

A counter with preset $N$ that resets itself produces $ACC \bmod N$ and is useful for "every Nth item" actions or rotating positions. When using a self-reset, evaluate any compare on the accumulator *before* the reset rung executes.

### Pattern 9: Hysteresis (Deadband) Control

**Intent:** Prevent rapid on/off cycling when a process variable hovers around a setpoint.

**Example (analog level with latch/unlatch)**

```text
 Rung 1 - Start filling at or below the low setpoint

 --[ LEQ Level  Low_SP ]--------------------------(L Fill_Req )--

 Rung 2 - Stop at or above the high setpoint

 --[ GEQ Level  High_SP ]-------------------------(U Fill_Req )--
```

The control rule is:

$$Fill\_Req =
\begin{cases}
1 & Level \le Low\_SP \\
0 & Level \ge High\_SP \\
\text{unchanged} & Low\_SP < Level < High\_SP
\end{cases}$$

and the deadband is $\Delta = High\_SP - Low\_SP$, which must be positive. If the two setpoints can be edited and cross, both rungs may be true together, so validate setpoints and let the dominant rung come last.

**Example (two discrete float switches with seal-in)**

```text
     +--[ Level_Low_Sw ]--+
 ----+                    +--[/Level_High_Sw ]--( Fill_Req )--
     +--[ Fill_Req ]------+
```

**Design guidance:**

- Choose a deadband larger than the sensor noise and the process ripple.
- Add a **minimum on-time** and **minimum off-time** (anti-short-cycle) timer for motors and compressors.
- Filter noisy analog inputs before comparing.
- Add a sensor-fault check (out-of-range or stale value) that forces a safe state.

### Pattern 10: Sequencer (State Machine)

**Intent:** Execute ordered steps where each step has actions and a transition condition.

#### State machine view

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Fill : Start and Permit
    Fill --> Mix : Level_High
    Mix --> Drain : Mix_Timer_Done
    Drain --> Idle : Level_Low
    Fill --> Fault : Fill_Timeout
    Mix --> Fault : Motor_Fault
    Drain --> Fault : Drain_Timeout
    Fault --> Idle : Reset and Fault_Cleared
```

#### Integer-state implementation

```text
 --- Section A: Transitions ---

 Rung T1 - Idle to Fill
 --[ EQU State 0 ]--[ Start_Req ]--[ Run_Permit ]--( MOV 10 State )--

 Rung T2 - Fill to Mix
 --[ EQU State 10 ]--[ Level_High ]-----------------( MOV 20 State )--

 Rung T3 - Mix to Drain
 --[ EQU State 20 ]--[ Mix_Tmr.DN ]-----------------( MOV 30 State )--

 Rung T4 - Drain to Idle
 --[ EQU State 30 ]--[ Level_Low ]------------------( MOV 0 State )--

 Rung T5 - Any active state to Fault
 --[ Fault_Active ]--[ NEQ State 99 ]---------------( MOV 99 State )--

 Rung T6 - Fault reset
 --[ EQU State 99 ]--[ Reset_Pulse ]--[/Fault_Active ]--( MOV 0 State )--

 --- Section B: Actions (outputs depend only on State) ---

 Rung A1 --[ EQU State 10 ]-------------------------( Fill_Valve_Cmd )--
 Rung A2 --[ EQU State 20 ]-------------------------( Mixer_Cmd )--
 Rung A3 --[ EQU State 20 ]-------------------------( TON Mix_Tmr  PRE=30s )--
 Rung A4 --[ EQU State 30 ]-------------------------( Drain_Valve_Cmd )--
```

**Design guidance:**

- **Number steps in increments of 10** so steps can be inserted later.
- Place all **transitions before actions** so actions see the new state in the same scan, or place transitions last for a one-scan delay. Pick one convention and keep it.
- A transition that changes `State` mid-scan can cause the *next* transition rung to evaluate against the new value in the same scan (a cascade). Guard against it with one-shot transition conditions or step-complete flags where it matters.
- Timers used inside a step reset automatically when the step's rung goes false.
- Add a **step timeout** to every step that waits on a field device, so a stuck sensor produces a fault instead of a hang.
- Use a distinct fault or abort state, and define what each output does there.

#### Bit-per-step alternative

Each step is a seal-in bit: it sets from the previous step's bit plus a transition condition, and it is reset by the next step's bit.

```text
 Rung S2 - Step 2 active

     +--[ Step1 ]--[ Trans_1_2 ]--+
 ----+                            +--[/Step3 ]--( Step2 )--
     +--[ Step2 ]-----------------+
```

This is easy to read for short sequences but harder to guarantee single-step activity and to debug than the integer approach, because nothing structurally prevents two step bits from being on at once.

### Pattern 11: Alarm Handling

**Intent:** Qualify abnormal conditions, annunciate them, require acknowledgment, and show when they clear.

A common four-state model:

| State | Condition | Annunciation |
| --- | --- | --- |
| Normal | Condition false | Off |
| Active, unacknowledged | Condition true, not acknowledged | Flashing lamp, horn |
| Active, acknowledged | Condition true, acknowledged | Steady lamp |
| Cleared, unacknowledged | Condition false, not acknowledged | Slow flash (optional) |

**Example**

```text
 Rung 1 - Qualify the condition (reject nuisance trips)

 --[ Tank_HH_Sw ]----------------------------------( TON HH_Dly  PRE=3s )--

 Rung 2 - Alarm active follows qualified condition

 --[ HH_Dly.DN ]-----------------------------------( Alm_HH_Active )--

 Rung 3 - New alarm sets "unacknowledged"

 --[ Alm_HH_Active ]--[ONS ONS_Alm1]---------------(L Alm_HH_Unack )--

 Rung 4 - Acknowledge clears "unacknowledged"

 --[ Ack_Pulse ]-----------------------------------(U Alm_HH_Unack )--

 Rung 5 - Horn and flashing lamp when unacknowledged

 --[ Alm_HH_Unack ]--------------------------------( Horn )--
 --[ Alm_HH_Unack ]--[ Flash_Clk ]-----------------( Alm_Lamp )--

 Rung 6 - Steady lamp when active and acknowledged

 --[ Alm_HH_Active ]--[/Alm_HH_Unack ]-------------( Alm_Lamp_Steady )--
```

**Variants:**

- **Latched alarm with manual reset:** The alarm bit seals in and clears only when the condition is gone and a reset pulse arrives.
- **First-out annunciation:** The first alarm in a trip chain latches and blocks later ones from latching as first-out, which identifies the root cause.

```text
 Rung F1 - First-out latch for alarm A (only if no first-out is already locked)

 --[ Alm_A ]--[/FirstOut_Locked ]-----------------(L First_A )--

 Rung F2 - First-out lock (set when any first-out bit is on)

     +--[ First_A ]--+
 ----+               +----------------------------( FirstOut_Locked )--
     +--[ First_B ]--+
```

If two alarms occur in the same scan, rung order decides which is recorded. Many systems add timestamps for finer resolution.

**Design guidance:**

- Separate *alarm detection*, *annunciation*, and *trip action* so silencing a horn never disables a protective trip.
- Apply deadband and on-delay to avoid chattering alarms.
- Provide a lamp test input that tests lamps without changing alarm states.
- Prioritize alarms so operators are not flooded.

### Pattern 12: Fault Latch and Reset

**Intent:** Hold a fault until the cause is cleared *and* an operator resets, and prevent automatic restart.

```text
 Rung 1 - Latch fault

 --[ Fault_Cond ]----------------------------------(L Fault_Latched )--

 Rung 2 - Reset on a pulse, only when the cause has cleared

 --[ Reset_Pulse ]--[/Fault_Cond ]-----------------(U Fault_Latched )--
```

Putting `/Fault_Latched` in the run permissive chain stops the motor on a fault. Because the run seal-in drops, the operator must issue a **new** start command after reset. This "no automatic restart" behavior is called **restart inhibit**.

Use a one-shot on the reset input so a stuck or held reset button cannot mask a recurring fault by continuously resetting it.

### Pattern 13: Hand/Off/Auto Mode Selection

**Intent:** Allow a device to be controlled locally by an operator, automatically by the process, or disabled.

```text
 Rung 1 - Mode bits from the selector switch

 --[ Sel_Hand ]------------------------------------( Mode_Hand )--
 --[ Sel_Auto ]------------------------------------( Mode_Auto )--

 Rung 2 - Hand command

 --[ Mode_Hand ]--[ Hand_Run_PB ]------------------( Hand_Cmd )--

 Rung 3 - Auto command

 --[ Mode_Auto ]--[ Auto_Request ]-----------------( Auto_Cmd )--

 Rung 4 - Combined command through permissives

     +--[ Hand_Cmd ]--+
 ----+                +--[ Run_Permit ]--[ Sel_Not_Off ]--( Run_Cmd )--
     +--[ Auto_Cmd ]--+
```

**Design guidance:**

- A three-position selector gives Hand, Off, and Auto as mutually exclusive inputs. If both Hand and Auto inputs can read true due to a fault, treat that as invalid and default to Off.
- Hand mode may bypass *process* interlocks but must **never** bypass *safety* interlocks.
- Decide what happens on a mode change while running: bumpless handover, forced stop, or hold.
- Provide remote/local and HMI-versus-hardware authority rules so two sources cannot command the same device simultaneously.

### Pattern 14: First-Scan Initialization

**Intent:** Force known states at power-up or when entering run mode.

```text
 Rung 1 - Run once on the first scan

 --[ First_Scan ]----------------------------------( MOV 0 State )--
 --[ First_Scan ]----------------------------------(U Run_Latched )--
 --[ First_Scan ]----------------------------------( RES Cycle_Cnt )--
```

Platforms expose a first-scan indicator differently (for example a status-file bit in Allen-Bradley controllers, or a dedicated startup organization block in Siemens controllers). Where none exists, create one: a bit that is false on the first scan, set at the end of the program, and inverted to produce a one-scan `First_Scan`.

**Considerations:**

- Retentive memory preserves values across power loss, so decide for each bit whether to preserve or force it.
- Edge storage bits may hold stale values after a download or mode change, which can cause spurious edges on the first scan.
- Never let initialization re-energize a motor that was running at power loss unless the process was specifically designed for automatic restart.

### Pattern 15: Analog Scaling and Comparison

**Intent:** Convert raw counts to engineering units before using them in logic.

$$EU = EU_{min} + (Raw - Raw_{min}) \cdot \frac{EU_{max} - EU_{min}}{Raw_{max} - Raw_{min}}$$

For a 4 to 20 mA input mapped to raw counts $0$ to $32767$ and a $0$ to $100\ \mathrm{psi}$ range, the equation becomes:

$$EU = 100 \cdot \frac{Raw}{32767}$$

Raw ranges differ across modules, so confirm the actual range from the module documentation.

**Design guidance:**

- Scale once in the input layer and use the scaled tag everywhere.
- Detect **out-of-range or wire-break** values (for example below 4 mA on a live-zero signal) and flag a bad-quality bit that blocks dependent logic.
- Apply filtering for noisy signals and deadband for compares (see the hysteresis pattern).
- Keep scaling constants in named tags, not hard-coded numbers scattered through rungs.

### Pattern 16: Reusable Device Modules

**Intent:** Implement a device once and instantiate it many times (motors, valves, pumps).

Use a subroutine, add-on instruction, or function block with a well-defined interface. A typical motor module:

| Direction | Signal | Purpose |
| --- | --- | --- |
| Input | `Auto_Req` | Automatic run request |
| Input | `Hand_Req` | Local/manual run request |
| Input | `Permit` | Process and safety permissives |
| Input | `Run_FB` | Contactor or drive running feedback |
| Input | `Reset` | Fault reset |
| Output | `Cmd` | Command to the physical output |
| Output | `Fault` | Latched fault status |
| Output | `Running` | Status to HMI |
| Parameter | `FB_Timeout` | Feedback watchdog time |

The module internally combines the seal-in, permissive, feedback watchdog, fault latch, and mode patterns. Benefits are consistency, a single place to fix bugs, and easier HMI integration through a standard data structure.

### Equivalent Structured Text for Common Patterns

```text
(* Seal-in with stop dominance *)
Run_Cmd := (Start_PB OR Run_Cmd) AND Stop_OK AND OL_OK;

(* Rising-edge pulse *)
Pulse := Button AND NOT Button_Prev;
Button_Prev := Button;

(* Toggle *)
IF Pulse THEN
    Q := NOT Q;
END_IF;

(* Hysteresis *)
IF Level <= Low_SP THEN
    Fill_Req := TRUE;
ELSIF Level >= High_SP THEN
    Fill_Req := FALSE;
END_IF;

(* Fault latch with reset *)
IF Fault_Cond THEN
    Fault_Latched := TRUE;
ELSIF Reset_Pulse AND NOT Fault_Cond THEN
    Fault_Latched := FALSE;
END_IF;
```

### Pattern Selection Guide

| Problem | Pattern | Key instruction(s) |
| --- | --- | --- |
| Hold output after momentary start | Seal-in | Parallel contact, `OTE` |
| Remember an event across scans | Set/reset | `OTL`, `OTU` |
| Act once per button press | One-shot | `ONS`, `R_TRIG` |
| Push-on/push-off | Toggle | One-shot, XOR feedback |
| Prevent conflicting outputs | Interlock | Cross-wired `XIO` contacts |
| Delay start or qualify a signal | On-delay | `TON` |
| Run-on after stop | Off-delay | `TOF` |
| Fixed-length output | Pulse | `TP`, or latch plus `TON` |
| Blinking lamp | Flasher | Two `TON`, clock bit |
| Detect failure to start | Feedback watchdog | `TON` on command AND NOT feedback |
| Count parts | Counter | `CTU`, `RES` |
| Avoid short-cycling | Hysteresis | `LEQ`, `GEQ`, latch |
| Ordered process steps | Sequencer | State integer, `EQU`, `MOV` |
| Annunciate abnormal states | Alarm | Timer, latch, one-shot |
| Block restart after fault | Fault latch | `OTL`, `OTU`, permissive |
| Local or automatic control | HOA mode | Mode bits, combined command |
| Known startup state | First-scan init | First-scan bit, `MOV`, `RES` |
| Many identical devices | Reusable module | AOI, function block, subroutine |

### Anti-Patterns and Pitfalls

| Anti-pattern | Why it fails | Remedy |
| --- | --- | --- |
| **Double coil** (same bit written in two rungs) | The last rung executed wins, producing unpredictable behavior | One coil per bit, use a single combining rung |
| Level-driven toggle (no one-shot) | Output flips every scan while button is held | Insert a rising-edge pulse |
| Shared `ONS` storage bit | Edges are corrupted | Unique storage bit per one-shot |
| `ONS` or timer inside a conditionally skipped routine | State freezes while skipped, causing missed or spurious events | Run edge and timer logic every scan |
| Using physical output coil as a logic condition | Forcing, disabling, or hardware faults change logic behavior | Use the command bit |
| Stop contact inside the start branch | Stop only works while start is held | Put stop in series after the parallel branch |
| Software-only reversing interlock | A welded contactor still shorts phases | Add hardware interlock |
| Software E-stop as the only protection | Not a safety function | Use safety-rated hardware or controller |
| Latch with no reset path | Stuck bit after a transient | Provide explicit, conditioned reset |
| Reset that works while the fault is still active | Masks recurring faults | Require the cause to be cleared |
| Retentive bit that restarts equipment on power-up | Unexpected motion | Initialize on first scan |
| Waiting step with no timeout | Sequence hangs silently | Add step timeouts and fault state |
| Magic numbers in compares and presets | Hard to tune or audit | Use named tags or parameters |
| One huge rung | Hard to read and test | Break into permissive, command, and output rungs |
| Unlabeled rungs and cryptic tags | Slows troubleshooting | Use descriptive names and rung comments |
| Relying on rung order without documenting it | Fragile under edits | Comment ordering dependencies |

### Timing and Response Considerations

A rough worst-case response time from a field input change to an output change depends on filtering, scan time, and output update:

$$t_{response} \approx t_{input\_filter} + 2\,t_{scan} + t_{output}$$

The factor of two accounts for a change arriving just after the input image is read. Exact values vary by platform, task configuration, and I/O update method. For signals shorter than a scan, use fast input modules, high-speed counters, interrupt tasks, or hardware timing.

A signal must last longer than the scan time plus input filter time to be reliably detected:

$$t_{signal} > t_{scan} + t_{filter}$$

### Testing and Commissioning Checklist

1. Confirm each one-shot produces a pulse of exactly one scan, using forces or the online view.
2. Hold buttons and observe that start, toggle, and count patterns respond once.
3. Press start and stop together and confirm stop dominance.
4. Trip each permissive, fault, and overload and verify the output drops and does not restart automatically.
5. Reset a fault while its cause is still present and confirm it does not clear.
6. Cycle power and switch between program and run modes, verifying initial states and absence of spurious edges.
7. Run each sequence to completion and force each timeout path.
8. Disconnect or force a feedback signal and confirm the watchdog faults.
9. Check cross-references to verify that each coil is written from one place.
10. Sweep analog values across setpoints and confirm hysteresis behavior and out-of-range handling.
11. Exercise every alarm through unacknowledged, acknowledged, and cleared states.
12. Test both hand and auto modes, including mode changes while running.

### Practice Exercises

1. Write a seal-in start/stop circuit with an overload permissive and a run-feedback watchdog. Create a scan table for a normal start, a stop, and a feedback failure.
2. Convert the fill/mix/drain integer state machine to a bit-per-step design, and identify two ways the bit-per-step version can fail that the integer version cannot.
3. Design a two-pump level controller with hysteresis, minimum off-time, lead/lag alternation, and a failover if one pump faults.
4. Implement a four-state alarm (normal, active unacknowledged, active acknowledged, cleared unacknowledged) with a horn and a flashing lamp.
5. Add a Hand/Off/Auto selector to a conveyor so Hand mode bypasses the process interlocks but not the guard and E-stop permissives.
6. Review a program with a double coil and propose a refactor into the layered permissive, command, and output structure.

**Conclusion**

Common ladder design patterns share a small set of principles: use **edges** for events and **levels** for conditions, **remember state** deliberately and in a defined order within the scan, separate **commands**, **permissives**, and **outputs**, and always provide a **fault path** and a defined **startup state**. Combining a few well-understood patterns (seal-in, set/reset, one-shot, timers, counters, hysteresis, sequencers, alarms, and mode selection) covers the great majority of machine and process control. Disciplined structure, one coil per bit, clear naming, and thorough testing keep those patterns reliable and maintainable.

**Related Topics**

- Seal-in and set/reset dominance in depth
- Rising-edge and falling-edge detection instructions
- Toggle and alternating logic
- Timer and counter instruction behavior across vendors
- Sequential Function Chart (SFC) and state-machine programming
- Alarm management standards and alarm rationalization
- Add-on instructions, function blocks, and user-defined data types
- Analog input scaling, filtering, and PID control
- Functional safety and safety PLC programming
- Program documentation, naming conventions, and version control
- Online editing, forcing, and safe commissioning practices