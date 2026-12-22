## Toggle and Alternating Logic

### Overview

**Toggle logic** changes the state of a bit (ON to OFF, or OFF to ON) each time a triggering event occurs, usually one pushbutton press. **Alternating logic** distributes work between two or more outputs or states in turn, such as rotating the lead pump in a duty/standby pair or flashing two lamps in opposition. Both rely on the same idea: the program must remember its previous state and react only to a change (an edge), not to a level that persists across many scans.

These techniques are used for:

- Push-on/push-off control from a single pushbutton.
- HMI toggle buttons.
- Frequency division (divide-by-two).
- Lead/lag and duty/standby equipment rotation for wear equalization.
- Beacon and wig-wag flashers.
- Alternating cylinder or valve strokes.

**Key Points**

- A PLC evaluates logic cyclically (the scan cycle). A pressed button stays true for many scans, so a toggle must be driven by a **one-shot** (rising-edge pulse), not by the raw input level.
- Rising-edge detection, also called a one-shot, produces a signal that is true for exactly one scan when an input goes from false to true.
- A toggle is a **T flip-flop**: $Q_{n+1} = Q_n \oplus P_n$, where $P_n$ is the edge pulse.
- The most robust ladder toggles are the single-rung XOR (feedback) toggle, the latch/unlatch toggle with previous-state memory, the counter modulo-2 toggle, and the RS flip-flop block toggle.
- A naive two-rung latch/unlatch toggle fails because both rungs see the same pulse in the same scan.
- Real toggles need input debouncing, fault/E-stop reset paths, retentive/initial-state decisions, and a separation between the **state bit** and the **physical output**.
- Alternation can be driven by events (cycle completion), time (timers), counts (modulo arithmetic), or runtime balancing.
- Platform behavior (scan order, edge instruction semantics, first-scan behavior) varies by vendor and firmware. Verify against your controller's documentation.

### Prerequisite Refreshers

- **Scan cycle:** The PLC repeatedly reads inputs, executes the program rungs top to bottom and left to right, then writes outputs. A coil's new value takes effect when its rung executes, and contacts elsewhere read whatever value the bit holds at the moment they are evaluated.
- **One-shot (rising-edge) instruction:** A contact-like instruction (for example `ONS`/`OSR` in Allen-Bradley, `P_TRIG`/`R_TRIG` in Siemens/IEC, `PLS`/`LDP` in Mitsubishi, `DIFU` in Omron) that passes power for one scan when the input condition changes from false to true. It uses a storage (memory) bit to remember the previous condition.
- **Seal-in (latching) circuit:** A rung where an output's own contact is placed in parallel with the start condition so the output holds itself ON after the start condition is released.
- **TON (on-delay timer):** Times while its rung is true. Its Done (`.DN`) bit turns true after the preset elapses, and the timer resets when the rung goes false.

### Notation Used

```text
--[ X ]--     Normally open contact (XIC / examine if closed)
--[/X ]--     Normally closed contact (XIO / examine if open)
--( Y )--     Output coil (OTE)
--(L Y)--     Latch coil (OTL, set)
--(U Y)--     Unlatch coil (OTU, reset)
--[ONS M]--   One-shot rising-edge instruction with storage bit M
```

### Why a Naive Toggle Fails

A first attempt often looks like this:

```text
 Rung 1 - Naive (BROKEN) toggle

 --[ Button ]--[/Out ]--( Out )--
```

The rung computes $Out_{new} = Button \cdot \overline{Out}$. While the button is held, the output flips on every scan:

| Scan | Button | Out (before) | Out (after) |
| --- | --- | --- | --- |
| 1 | 1 | 0 | 1 |
| 2 | 1 | 1 | 0 |
| 3 | 1 | 0 | 1 |
| 4 | 1 | 1 | 0 |

The output flickers at half the scan rate, and its final state after release is effectively random. The input is level-sensitive, and a toggle requires an **edge-sensitive** trigger.

### Building Block: Edge Detection

The edge pulse is generated in its own rung, so that every other rung can use a clean one-scan bit.

```text
 Rung 0 - Rising-edge pulse

 --[ Button ]--[ONS ONS_Mem_1]--( Pulse )--
```

The pulse is defined mathematically as:

$$P_n = B_n \land \lnot B_{n-1}$$

where $B_n$ is the button state at the current scan and $B_{n-1}$ is its state on the previous scan.

**Important rules for one-shots:**

- Give every `ONS` its own unique storage bit. Sharing a storage bit corrupts edge detection.
- Place the one-shot rung before the rungs that consume `Pulse`, or accept one scan of latency.
- Do not bury an `ONS` inside a branch or a routine that is skipped on some scans, because the storage bit stops updating and spurious or missed edges result.
- Many platforms may also generate a pulse on the first scan or after a mode change. Mask this with a first-scan bit if it matters.

### Debouncing the Input

Mechanical contacts can chatter for several milliseconds, producing multiple edges per press. Debounce with an on-delay timer before the one-shot:

```text
 Rung D - Debounce (30 ms)

 --[ PB_Raw ]--------------------------( TON Deb_Tmr  PRE=30ms )--

 Rung 0 - Rising-edge pulse from debounced signal

 --[ Deb_Tmr.DN ]--[ONS ONS_Mem_1]-----( Pulse )--
```

The timer preset should be shorter than the shortest legitimate press and longer than the contact bounce. Typical values are 10 to 50 ms, depending on the device. Many digital input modules also provide configurable hardware input filters, which achieve the same effect.

### Method 1: Single-Rung XOR (Feedback) Toggle

**Concept:** A coil is evaluated at the end of its rung, so contacts earlier in the same rung read the coil's **old** value. Combining the pulse with the old output state in an exclusive-OR arrangement yields the new state.

$$Q_{n+1} = Q_n \oplus P_n$$

**Example**

```text
 Rung 0 - Pulse generation

 --[ Button ]--[ONS ONS_Mem_1]------------------------( Pulse )--

 Rung 1 - Toggle (XOR with fault reset)

     +--[ Pulse ]--[/Out  ]--+
|                       |
 ----+                       +--[/Fault ]------------( Out )----
|                       |
     +--[/Pulse ]--[ Out  ]--+
```

**How it works:**

- Upper branch: when a pulse arrives and `Out` is OFF, power flows and the coil turns ON.
- Lower branch: when there is no pulse and `Out` is ON, the output seals itself in (holds).
- When a pulse arrives and `Out` is ON, both branches are false and the output turns OFF.
- The series `/Fault` contact forces the state OFF on a fault and prevents an automatic restart. The operator must press the button again after the fault clears.

**Output**

Scan-by-scan trace (button pressed at scan 2, released at scan 5, pressed again at scan 6):

| Scan | Button | ONS Storage | Pulse | Out |
| --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 0 | 0 |
| 2 | 1 | 1 | 1 | 1 |
| 3 | 1 | 1 | 0 | 1 |
| 4 | 1 | 1 | 0 | 1 |
| 5 | 0 | 0 | 0 | 1 |
| 6 | 1 | 1 | 1 | 0 |
| 7 | 1 | 1 | 0 | 0 |

Because `Pulse` is true for only one scan per press, the output changes state exactly once per press, regardless of how long the button is held.

### Timing Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 290" width="720" height="290" role="img" aria-label="Toggle timing diagram (svg_diagram)">
<title>Toggle Timing Diagram (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="monospace" font-size="15" fill="currentColor">Toggle Timing Diagram (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.4">
<line x1="150" y1="40" x2="150" y2="255" />
<line x1="290" y1="40" x2="290" y2="255" />
<line x1="430" y1="40" x2="430" y2="255" />
<line x1="570" y1="40" x2="570" y2="255" />
</g>
<g fill="none" stroke="currentColor" stroke-width="2">
<path d="M 120 100 H 150 V 60 H 220 V 100 H 290 V 60 H 360 V 100 H 430 V 60 H 500 V 100 H 570 V 60 H 640 V 100 H 700" />
<path d="M 120 170 H 150 V 130 H 158 V 170 H 290 V 130 H 298 V 170 H 430 V 130 H 438 V 170 H 570 V 130 H 578 V 170 H 700" />
<path d="M 120 240 H 150 V 200 H 290 V 240 H 430 V 200 H 570 V 240 H 700" />
</g>
<g font-family="monospace" font-size="13" fill="currentColor">
<text x="8" y="85">Button</text>
<text x="8" y="155">Pulse</text>
<text x="8" y="225">Out</text>
<text x="150" y="272" text-anchor="middle">edge 1</text>
<text x="290" y="272" text-anchor="middle">edge 2</text>
<text x="430" y="272" text-anchor="middle">edge 3</text>
<text x="570" y="272" text-anchor="middle">edge 4</text>
<text x="700" y="285" text-anchor="end">time</text>
</g>
</svg>

The output period is twice the button-press period, so the toggle acts as a **divide-by-two** counter:

$$f_{out} = \frac{f_{in}}{2}$$

Cascading $n$ toggle stages gives:

$$f_{out} = \frac{f_{in}}{2^{n}}$$

### State Diagram

```mermaid
stateDiagram-v2
    [*] --> OFF
    OFF --> ON : Pulse = 1
    ON --> OFF : Pulse = 1
    ON --> OFF : Fault = 1
```

### Method 2: Latch/Unlatch Toggle with Previous-State Memory

**Why the obvious version fails.** Consider two rungs:

```text
 Rung A (BROKEN):  --[ Pulse ]--[/Out ]--(L Out)--
 Rung B (BROKEN):  --[ Pulse ]--[ Out ]--(U Out)--
```

When `Out` is OFF and a pulse arrives, Rung A latches `Out`. Later in the **same scan**, Rung B sees `Pulse` still true and `Out` now true, and unlatches it. The output never changes. Reversing the rung order fails symmetrically.

**Fix:** Both rungs must decide from the **same snapshot** of the state, captured in a separate bit that is updated at the **end** of the scan.

**Example**

```text
 Rung 1 - Set when pulse and state was OFF

 --[ Pulse ]--[/Out_Prev ]-------------------------(L Out)--

 Rung 2 - Reset when pulse and state was ON

 --[ Pulse ]--[ Out_Prev ]-------------------------(U Out)--

 Rung 3 - Update snapshot (MUST be the LAST rung that uses Out_Prev)

 --[ Out ]------------------------------------------( Out_Prev )--
```

**Output**

| Event | Pulse | Out_Prev (read) | Rung 1 | Rung 2 | Out after scan | Out_Prev after Rung 3 |
| --- | --- | --- | --- | --- | --- | --- |
| Press 1 | 1 | 0 | Latch | none | 1 | 1 |
| Idle | 0 | 1 | none | none | 1 | 1 |
| Press 2 | 1 | 1 | none | Unlatch | 0 | 0 |

This method is useful when the platform's coil semantics or the team's standards favor `OTL`/`OTU`. A latched state is naturally retentive on many platforms, so decide deliberately whether the toggle should survive power cycles.

### Method 3: Counter-Based Toggle (Modulo 2)

An up-counter with a preset of 2 counts presses and resets itself. Most counter instructions detect the rising edge of their input internally, so a separate one-shot may not be needed. Confirm this for your platform.

**Example**

```text
 Rung 1 - Count button presses

 --[ Button ]--------------------------( CTU Press_Cnt  PRE=2 )--

 Rung 2 - Output is ON when count is odd (ACC = 1)

 --[ EQU Press_Cnt.ACC  1 ]------------( Out )--

 Rung 3 - Self-reset after the second press

 --[ Press_Cnt.DN ]--------------------( RES Press_Cnt )--
```

**Output**

| Press | ACC | DN | Out |
| --- | --- | --- | --- |
| 1 | 1 | 0 | 1 |
| 2 | 2 | 1 | 0 (ACC is not 1), then reset to 0 |
| 3 | 1 | 0 | 1 |

The equivalent arithmetic form is:

$$Out = ACC \bmod 2$$

Rung 2 must be placed before the reset rung so it evaluates the accumulator value of 2 before the reset clears it. Counter-based toggles also make it easy to count press totals for diagnostics, but the accumulator provides no fault-reset path unless you add an explicit reset condition to Rung 3.

### Method 4: RS Flip-Flop Function Block Toggle

IEC 61131-3 defines the `RS` (reset-dominant) and `SR` (set-dominant) flip-flop function blocks. A toggle is built by feeding each input from the **prior** output state:

```text
 Rung 1 - Toggle using an RS block

 S1 = Pulse AND (NOT Q)
 R1 = (Pulse AND Q) OR Fault

 --[ Pulse ]--[/Q ]--------------------[ S   RS   Q1 ]--( Q )--
 --[ Pulse ]--[ Q ]--+------------------[ R1       ]
 --[ Fault ]---------+
```

Because both `S` and `R1` are computed from the same prior `Q` before the block executes once, the problem seen in the two-rung latch/unlatch arrangement does not occur. The block's internal equation for the reset-dominant form is:

$$Q1 = \lnot R1 \land (S \lor Q1_{prev})$$

Using the reset-dominant form with `Fault` wired into `R1` guarantees that a fault always wins over a simultaneous toggle request.

### Method Comparison

| Method | Rungs | Needs previous-state bit | Retentive by default | Strengths | Weaknesses |
| --- | --- | --- | --- | --- | --- |
| Single-rung XOR | 1 (plus pulse rung) | No (uses coil feedback) | No | Compact, easy to add fault reset | Relies on coil-read-before-write behavior |
| Latch/unlatch with snapshot | 3 (plus pulse rung) | Yes | Often yes | Familiar `OTL`/`OTU` style | Rung order is critical |
| Counter modulo 2 | 3 | No | Depends on counter | Gives press count | Reset path and ordering must be handled |
| RS flip-flop block | 1 (plus pulse rung) | No | Depends on instance | Explicit set/reset dominance | Requires function block support |

### Practical Toggle Patterns

#### Separate the State Bit from the Physical Output

The toggle should live in an internal memory bit, and the physical output should be derived from it with all permissives applied:

```text
 Rung 2 - Physical output

 --[ Run_State ]--[ Guard_Closed ]--[ EStop_OK ]--( Motor_Contactor )--
```

This keeps interlocks out of the toggle logic and avoids corrupting the remembered state when a permissive drops momentarily.

#### Full Example: Single-Pushbutton Motor Start/Stop

```text
 Rung D - Debounce

 --[ PB_Raw ]-------------------------------------( TON PB_Deb  PRE=30ms )--

 Rung 0 - Edge pulse from pushbutton OR HMI command

     +--[ PB_Deb.DN ]--+
 ----+                 +--[ONS ONS_Mem_1]----------( Pulse )--
     +--[ HMI_Toggle ]-+

 Rung 1 - Toggle state (reset by E-stop or overload trip)

     +--[ Pulse ]--[/Run_State ]--+
|                            |
 ----+                            +--[ EStop_OK ]--[ OL_OK ]--( Run_State )--
|                            |
     +--[/Pulse ]--[ Run_State ]--+

 Rung 2 - Physical output

 --[ Run_State ]--[ Guard_Closed ]--------------------( Motor_Contactor )--

 Rung 3 - Status lamp

 --[ Motor_Contactor ]-----------------------------( Run_Lamp )--
```

**Output**

| Condition | Pulse | Run_State | Motor_Contactor |
| --- | --- | --- | --- |
| Press, all healthy | 1 | 1 | 1 |
| Button released | 0 | 1 | 1 |
| Press again | 1 | 0 | 0 |
| Press, then overload trips | n/a | 0 (forced) | 0 |
| Overload clears | 0 | 0 | 0 (operator must press again) |
| Guard opens while running | 0 | 1 | 0 (state remembered) |

If the HMI toggle tag is a momentary bit, the HMI or program must return it to 0 after the PLC has seen it. Avoid writing the same coil from multiple rungs or from both the HMI and logic, since the double-coil situation produces unpredictable results.

#### Retentive vs Non-Retentive State

- Non-retentive: the toggle powers up OFF, which is the safe choice for motors and actuators.
- Retentive: the toggle powers up in its last state, which suits configuration-style flags such as "Auto Mode Enabled".
- Whichever you choose, document it and consider adding a first-scan initialization rung that forces known startup states.

### Alternating Logic

Alternating logic selects among two or more targets in turn. The common patterns are:

1. **Event-driven alternation:** switch after each completed cycle (lead/lag or duty/standby pumps).
2. **Time-driven alternation:** flip on a timed basis (flashers, wig-wag lamps).
3. **Sequence-driven alternation:** step between two actions using sensors or steps (extend/retract).
4. **Balance-driven alternation:** pick the target with the lowest accumulated runtime or cycle count.

### Example: Duty Alternation for Two Pumps with Failover

**Requirements:**

- When demand is present, exactly one pump runs.
- The lead pump alternates after each completed demand cycle to equalize wear.
- If the selected pump is faulted, the other pump takes over.
- The selection must not change while a pump is running (except for failover).

```text
 Rung 0 - Falling edge of demand (cycle complete)

 --[/Demand ]--[ONS ONS_Mem_2]--------------------( Demand_Fall )--

 Rung 1 - Alternate the lead flag only when the cycle ends

     +--[ Demand_Fall ]--[/Alt ]--+
|                            |
 ----+                            +-------------------------( Alt )--
|                            |
     +--[/Demand_Fall ]--[ Alt ]--+

 Rung 2 - Pump 1 selection

            +--[/Alt   ]--+
 -----------+             +--[/Pump1_Fault ]-------------( Pump1_Sel )--
            +--[ Pump2_Fault ]--+

 Rung 3 - Pump 2 selection

            +--[ Alt   ]--+
 -----------+             +--[/Pump2_Fault ]-------------( Pump2_Sel )--
            +--[ Pump1_Fault ]--+

 Rung 4 - Pump 1 command

 --[ Demand ]--[ Pump1_Sel ]--------------------------( Pump1_Cmd )--

 Rung 5 - Pump 2 command

 --[ Demand ]--[ Pump2_Sel ]--------------------------( Pump2_Cmd )--
```

The selection equations are:

$$Pump1\_Sel = (\lnot Alt \lor Pump2\_Fault) \land \lnot Pump1\_Fault$$



$$Pump2\_Sel = (Alt \lor Pump1\_Fault) \land \lnot Pump2\_Fault$$

Note that the `/Demand` + `ONS` combination in Rung 0 detects the rising edge of "demand is OFF", which is a falling edge of `Demand`. It may also fire once on the first scan after a mode change. Where available, a native falling-edge instruction (`OSF`, `N_TRIG`/`F_TRIG`, `PLF`, `DIFD`) is preferable.

**Output**

| Cycle | Alt at start | Faults | Pump running | Alt after cycle ends |
| --- | --- | --- | --- | --- |
| 1 | 0 | none | Pump 1 | 1 |
| 2 | 1 | none | Pump 2 | 0 |
| 3 | 0 | none | Pump 1 | 1 |
| 4 | 1 | Pump 2 faulted | Pump 1 (failover) | 0 |
| 5 | 0 | both faulted | none (raise alarm) | 1 |

**Selection flow**

```mermaid
flowchart TD
    D{Demand ON?} -- No --> W[Idle and hold Alt]
    D -- Yes --> F{Alt equals 0?}
    F -- Yes --> P1{Pump 1 healthy?}
    F -- No --> P2{Pump 2 healthy?}
    P1 -- Yes --> R1[Run Pump 1]
    P1 -- No --> Q2{Pump 2 healthy?}
    P2 -- Yes --> R2[Run Pump 2]
    P2 -- No --> Q1{Pump 1 healthy?}
    Q2 -- Yes --> R2
    Q2 -- No --> X[Raise no pump available alarm]
    Q1 -- Yes --> R1
    Q1 -- No --> X
    R1 --> E[Demand falls and Alt toggles]
    R2 --> E
    E --> W
```

Consider adding a latched fault with a manual reset so a pump that trips repeatedly is not rapidly re-selected.

### Example: Timer-Based Oscillator (Wig-Wag Flasher)

Two cross-coupled on-delay timers produce a continuous alternating square wave. Lamp A and Lamp B flash in opposition.

```text
 Rung 1 - OFF-time timer (self-resets when T2 finishes)

 --[ Enable ]--[/T2.DN ]------------------------( TON T1  PRE=500ms )--

 Rung 2 - ON-time timer

 --[ T1.DN ]------------------------------------( TON T2  PRE=500ms )--

 Rung 3 - Lamp A (ON while T1 is done)

 --[ T1.DN ]------------------------------------( Lamp_A )--

 Rung 4 - Lamp B (ON while T1 is timing)

 --[ Enable ]--[/T1.DN ]-------------------------( Lamp_B )--
```

**Operation:**

1. `T1` times 500 ms. Lamp B is ON and Lamp A is OFF.
2. `T1.DN` turns true. Lamp A turns ON, Lamp B turns OFF, and `T2` starts timing.
3. After 500 ms, `T2.DN` turns true and opens Rung 1, so `T1` resets, `T1.DN` drops, and `T2` is disabled and resets.
4. `T2.DN` falls, Rung 1 closes again, and the cycle repeats.

The period and frequency are approximately:

$$T \approx T_{pre,1} + T_{pre,2} + \epsilon \qquad f = \frac{1}{T}$$

where $\epsilon$ is a small error of roughly one to two scan times introduced by the reset hand-off. Timer accuracy depends on the platform's timer update method and scan time. Many controllers also offer built-in clock or pulse memory bits that give a fixed-frequency square wave, which may be simpler where timing precision is not critical.

### Example: Rotating the Lead Among N Devices

For three or more devices, replace the single flag with an index that advances after each cycle:

$$L_{k+1} = (L_k + 1) \bmod N$$

```text
 Rung 1 - Advance the lead index at end of cycle

 --[ Demand_Fall ]--------------------------------( ADD Lead_Idx 1 Lead_Idx )--

 Rung 2 - Wrap around at N (here N = 3)

 --[ GEQ Lead_Idx 3 ]-----------------------------( MOV 0 Lead_Idx )--

 Rung 3 - Select device 0

 --[ Demand ]--[ EQU Lead_Idx 0 ]-------------------( Dev0_Cmd )--

 Rung 4 - Select device 1

 --[ Demand ]--[ EQU Lead_Idx 1 ]-------------------( Dev1_Cmd )--

 Rung 5 - Select device 2

 --[ Demand ]--[ EQU Lead_Idx 2 ]-------------------( Dev2_Cmd )--
```

**Output**

| Cycle | Lead_Idx at start | Running device |
| --- | --- | --- |
| 1 | 0 | Device 0 |
| 2 | 1 | Device 1 |
| 3 | 2 | Device 2 |
| 4 | 0 (wrapped) | Device 0 |

For runtime-balanced alternation, compare each device's accumulated run-time register and select the lowest. Add a hysteresis margin so devices do not swap on trivial differences.

### Example: Alternating Cylinder Stroke with One Button

A single pushbutton alternately extends and retracts a cylinder, with end-of-stroke sensors preventing a new command until motion finishes:

```text
 Rung 0 - Accept a command only when the cylinder is at an end position

 --[ PB_Deb.DN ]--[ At_Home  OR  At_Extended ]--[ONS ONS_Mem_3]--( Cmd_Pulse )--

 Rung 1 - Toggle extend request

     +--[ Cmd_Pulse ]--[/Extend_Req ]--+
|                                  |
 ----+                                  +--[ EStop_OK ]--( Extend_Req )--
|                                  |
     +--[/Cmd_Pulse ]--[ Extend_Req ]---+

 Rung 2 - Valve solenoid

 --[ Extend_Req ]------------------------------------( Extend_Solenoid )--
```

Gating `Cmd_Pulse` with the end-of-stroke sensors makes the one-shot ignore presses mid-travel, and the solenoid state simply follows `Extend_Req`.

### Structured Text Equivalent

The same logic expressed in IEC 61131-3 Structured Text, useful for comparison and for platforms that mix languages:

```text
(* Edge detection *)
Pulse := Button AND NOT Button_Prev;
Button_Prev := Button;

(* Toggle with fault reset *)
IF Fault THEN
    Out := FALSE;
ELSIF Pulse THEN
    Out := NOT Out;
END_IF;

(* Duty alternation *)
IF Demand_Fall THEN
    Alt := NOT Alt;
END_IF;

Pump1_Sel := (NOT Alt OR Pump2_Fault) AND NOT Pump1_Fault;
Pump2_Sel := (Alt OR Pump1_Fault) AND NOT Pump2_Fault;
Pump1_Cmd := Demand AND Pump1_Sel;
Pump2_Cmd := Demand AND Pump2_Sel;
```

With the standard `R_TRIG` function block, the edge detection becomes `Edge(CLK := Button); IF Edge.Q THEN Out := NOT Out; END_IF;`.

### Vendor Instruction Notes

| Function | Allen-Bradley | Siemens (LAD) | Mitsubishi | Omron | IEC 61131-3 |
| --- | --- | --- | --- | --- | --- |
| Rising edge | `ONS`, `OSR` | `P_TRIG`, `R_TRIG`, positive-edge contact | `PLS`, `LDP` | `DIFU` | `R_TRIG` |
| Falling edge | `OSF` | `N_TRIG`, `F_TRIG`, negative-edge contact | `PLF`, `LDF` | `DIFD` | `F_TRIG` |
| Built-in toggle | None | None | `ALT` / `ALTP` (FX family) | None | None (use `R_TRIG` + logic) |

Mnemonics, edge-memory requirements, and first-scan behavior vary by model, firmware, and programming software version. Confirm the exact instruction semantics in your controller's manual before relying on them.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Output flickers while button is held | No one-shot, level-driven toggle | Insert a rising-edge pulse rung |
| Output toggles twice per press | Contact bounce or two edges | Add on-delay debounce and verify unique `ONS` bits |
| Latch/unlatch toggle never changes | Both rungs act on the same scan snapshot | Use a previous-state snapshot bit, XOR rung, or RS block |
| Toggle works once then stops | Shared or overwritten `ONS` storage bit, or double coil | Give each one-shot its own bit and write each coil from one place |
| Edge missed intermittently | Input pulse shorter than scan or input filter time | Lengthen the signal, use a fast input or interrupt, or reduce scan time |
| Unexpected state at power-up | Retentive memory or first-scan edge | Add first-scan initialization and choose retentivity deliberately |
| Same pump always selected | Demand never drops, or the falling edge is not detected | Toggle on a cycle-complete event or runtime threshold instead |
| Both alternating outputs on together | Selection equations overlap, or output rungs are duplicated | Verify mutually exclusive selection logic and single-coil rule |
| Edge fires on program download or mode change | Storage bit initial state | Mask the first scan with a first-scan bit |

A press must last longer than the controller's scan and input filter times to be reliably seen: $t_{press} > t_{scan} + t_{filter}$.

### Testing and Commissioning Checklist

1. Force the input and confirm `Pulse` is true for exactly one scan.
2. Hold the button for a long time and confirm only one state change occurs.
3. Press rapidly and confirm every press toggles once (and that bounce does not cause extras).
4. Trip every fault and E-stop condition and confirm the state resets and does not restart automatically.
5. Cycle power and confirm the startup state matches the design.
6. For alternation, run several complete cycles and verify the rotation order, failover, and the no-device-available alarm.
7. Switch the controller between program and run modes and confirm no spurious toggle occurs.
8. Verify the program contains only one coil write per toggled bit (check cross-references).

### Practice Exercises

1. Convert the single-rung XOR toggle to the latch/unlatch with snapshot form, and prove with a scan table that both give identical behavior.
2. Build a divide-by-four counter by cascading two toggles, and draw the timing diagram for the input and both outputs.
3. Extend the duty alternation example to three pumps with fault failover and a lowest-runtime selection rule.
4. Design a toggle that requires a one-second press-and-hold to change state (a long-press toggle) using a timer and one-shot.
5. Add an HMI toggle and a physical pushbutton to the same motor toggle without creating a double-coil conflict.

**Conclusion**

Toggle and alternating logic reduce to one principle: respond to **events** (edges), remember **state**, and update that memory in a controlled order within the scan. Edge pulses, XOR feedback, snapshot bits, counters, and flip-flop blocks are different ways to implement the same flip-flop behavior. Add debouncing, fault resets, separation of state from physical outputs, and deliberate retentivity choices to turn these building blocks into reliable machine logic.

**Related Topics**

- Rising-edge and falling-edge detection instructions
- Seal-in (latching) circuits and set/reset dominance
- Debounce and input filtering techniques
- On-delay and off-delay timer applications
- Counters and modulo arithmetic in ladder logic
- Lead/lag and duty/standby equipment control
- Flasher and pulse-generator circuits
- First-scan initialization and retentive memory
- Fault handling, alarm latching, and reset strategies
- Structured Text and function block equivalents of ladder logic