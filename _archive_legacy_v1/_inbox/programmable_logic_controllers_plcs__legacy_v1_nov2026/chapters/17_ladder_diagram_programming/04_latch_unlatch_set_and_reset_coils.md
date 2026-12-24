## Latch, Unlatch, Set, and Reset Coils

### Overview

**Set** and **Reset** coils (called **Latch** and **Unlatch** on some platforms) are Ladder Diagram (LD) output elements, defined in IEC 61131-3, that give a Boolean bit memory. Unlike a standard output coil, which copies the rung state to its bit on every scan, a set or reset coil acts only when its rung is TRUE and leaves the bit alone when its rung is FALSE.

Three terms used throughout:

- A **rung** is one horizontal network of conditions (contacts) and actions (coils or instructions) between the left and right power rails.
- **Power flow** (logical continuity) is the metaphor for whether a path of TRUE elements exists from the left rail to a given point. No electrical current moves through a PLC program, because the processor evaluates Boolean values stored in memory.
- A **standard (energize) output coil** writes the rung state to its bit every scan it executes: bit = 1 when the rung is TRUE and bit = 0 when it is FALSE.

**Key Points**

- A set (latch) coil writes 1 when its rung is TRUE. A reset (unlatch) coil writes 0 when its rung is TRUE. Neither does anything when its rung is FALSE.
- A latched bit needs a separate, deliberate path to clear it. A bit with no reset logic stays at 1 until forced or cleared by other means.
- When a set and a reset rung for the same bit are both TRUE in one scan, the rung executed **later** in the scan determines the result.
- Retention across power loss and mode changes varies by platform, memory area, and configuration. Verify it for each target controller.
- Latched outputs can restart equipment unexpectedly. Use them for alarms, sequence steps, and remembered states, and be cautious with motor and actuator outputs.

---

### Terminology Across Platforms

| Function | IEC 61131-3 Symbol | Rockwell (Logix) | Siemens (TIA Portal LAD) | Mitsubishi / Others |
| --- | --- | --- | --- | --- |
| Set / Latch | `--(S)--` | OTL (Output Latch) | `--(S)--` Set output | SET |
| Reset / Unlatch | `--(R)--` | OTU (Output Unlatch) | `--(R)--` Reset output | RST |
| Set-dominant bistable block | `SR` function block | Not native; build from OTL/OTU or logic | `SR` flip-flop box | Varies |
| Reset-dominant bistable block | `RS` function block | Not native; build from OTL/OTU or logic | `RS` flip-flop box | Varies |

Names, symbols, and available instructions differ by vendor and software version. Consult the target platform's instruction reference.

**Naming note:** "Latch" and "Set" describe the same behavior, as do "Unlatch" and "Reset." This reference uses **set/reset** for the general behavior and **latch/unlatch** when the vendor naming matters.

---

### Behavior Definition

| Instruction | Rung TRUE | Rung FALSE |
| --- | --- | --- |
| Set / Latch | Bit becomes 1 | Bit unchanged |
| Reset / Unlatch | Bit becomes 0 | Bit unchanged |
| Standard coil (for comparison) | Bit becomes 1 | Bit becomes 0 |

#### Structured Text Equivalent



```
IF Set_Cmd THEN
    Y := TRUE;
END_IF;

IF Reset_Cmd THEN
    Y := FALSE;
END_IF;
```

The two IF statements execute in the order written, which mirrors the rung-order behavior of separate set and reset coils.

#### Coil Symbols

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 170" width="520" height="170" font-family="monospace" font-size="13">
<rect x="0" y="0" width="520" height="170" fill="white" />
<text x="260" y="22" text-anchor="middle" font-weight="bold">Set and Reset Coil Symbols (svg_diagram)</text>
<g stroke="black" stroke-width="2" fill="none">
<line x1="30" y1="85" x2="70" y2="85" />
<path d="M 70 65 Q 56 85 70 105" />
<path d="M 130 65 Q 144 85 130 105" />
<line x1="130" y1="85" x2="170" y2="85" />
</g>
<text x="100" y="90" text-anchor="middle">S</text>
<text x="100" y="54" text-anchor="middle">Alarm_Latched</text>
<text x="100" y="135" text-anchor="middle">Set / Latch</text>
<text x="100" y="152" text-anchor="middle">bit = 1 when rung TRUE</text>
<g stroke="black" stroke-width="2" fill="none">
<line x1="290" y1="85" x2="330" y2="85" />
<path d="M 330 65 Q 316 85 330 105" />
<path d="M 390 65 Q 404 85 390 105" />
<line x1="390" y1="85" x2="430" y2="85" />
</g>
<text x="360" y="90" text-anchor="middle">R</text>
<text x="360" y="54" text-anchor="middle">Alarm_Latched</text>
<text x="360" y="135" text-anchor="middle">Reset / Unlatch</text>
<text x="360" y="152" text-anchor="middle">bit = 0 when rung TRUE</text>
</svg>

---

### Timing Behavior

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 270" width="620" height="270" font-family="monospace" font-size="13">
<rect x="0" y="0" width="620" height="270" fill="white" />
<text x="310" y="20" text-anchor="middle" font-weight="bold">Set and Reset Timing Diagram (svg_diagram)</text>
<text x="8" y="95" text-anchor="start">Set_Cmd</text>
<text x="8" y="165" text-anchor="start">Reset_Cmd</text>
<text x="8" y="235" text-anchor="start">Y (bit)</text>
<polyline points="100,100 140,100 140,60 200,60 200,100 580,100" fill="none" stroke="black" stroke-width="2" />
<polyline points="100,170 320,170 320,130 380,130 380,170 580,170" fill="none" stroke="black" stroke-width="2" />
<polyline points="100,240 140,240 140,200 320,200 320,240 580,240" fill="none" stroke="black" stroke-width="2" />
<line x1="140" y1="45" x2="140" y2="250" stroke="gray" stroke-width="1" stroke-dasharray="4,4" />
<line x1="320" y1="45" x2="320" y2="250" stroke="gray" stroke-width="1" stroke-dasharray="4,4" />
<text x="230" y="192" text-anchor="middle">held after Set_Cmd ends</text>
<text x="310" y="262" text-anchor="middle">time (scans)</text>
</svg>

The bit rises when the set rung becomes TRUE and **stays high** after the set condition ends. It falls only when the reset rung becomes TRUE.

---

### Boolean Model and Dominance

For set input $S$, reset input $R$, previous bit state $Q_n$, and next state $Q_{n+1}$, the result depends on which instruction executes last in the scan when both are TRUE.

**Reset executes last (reset-dominant):**

$$Q_{n+1} = \overline{R} \cdot (S + Q_n)$$

**Set executes last (set-dominant):**

$$Q_{n+1} = S + \overline{R} \cdot Q_n$$

| S | R | Q (before) | Reset-Dominant Q (after) | Set-Dominant Q (after) |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 1 | 1 |
| 1 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 1 | 1 | 0 | **0** | **1** |
| 1 | 1 | 1 | **0** | **1** |

The two models differ only in the row where both inputs are TRUE.

#### Dominance by Rung Order

```plaintext
Reset-dominant (reset rung placed LAST):

Rung 0:  Set_Cmd                                    Y
         --[ ]--------------------------------------(S)--

Rung 1:  Reset_Cmd                                  Y
         --[ ]--------------------------------------(R)--
```

```plaintext
Set-dominant (set rung placed LAST):

Rung 0:  Reset_Cmd                                  Y
         --[ ]--------------------------------------(R)--

Rung 1:  Set_Cmd                                    Y
         --[ ]--------------------------------------(S)--
```

Choose dominance deliberately and comment the rung order, because someone who moves a rung during editing silently changes behavior.

**Rule of thumb [design opinion, not a standard requirement]:** Make **reset dominant** for outputs and permissives where "off" is the safe state, so a simultaneous stop and start request resolves to stop. Make **set dominant** for fault or alarm capture, so a simultaneous clear and trip request keeps the fault.

#### Order-Independent Alternative: SR and RS Function Blocks

IEC 61131-3 defines two bistable function blocks that state dominance explicitly, so rung order does not decide it.

| Block | Dominant Input | Output Equation |
| --- | --- | --- |
| `SR` | Set | $Q1 = S1 + \overline{R} \cdot Q1_{prev}$ |
| `RS` | Reset | $Q1 = \overline{R1} \cdot (S + Q1_{prev})$ |



```
SR_Alarm(S1 := High_Temp, R := Ack_PB);
Alarm_Active := SR_Alarm.Q1;
```

Each block instance stores its own state, so dominance is fixed by the block type regardless of where it sits in the routine. Block availability and exact parameter names vary by platform.

---

### Worked Example 1: Alarm Memory

**Requirement:** Capture a high-temperature condition even if it clears quickly. Keep the alarm active until the operator acknowledges **and** the condition is gone.

| Tag | Type | Description |
| --- | --- | --- |
| `High_Temp` | Input | 1 = temperature above limit |
| `Ack_PB` | Input | 1 = acknowledge pressed |
| `Alarm_Latched` | Internal | Latched alarm memory |

```plaintext
Rung 0:  Capture alarm
|  High_Temp                                       Alarm_Latched |
|---[ ]----------------------------------------------(S)--------|

Rung 1:  Clear alarm only when acknowledged and condition is gone
|  Ack_PB       High_Temp                          Alarm_Latched |
|---[ ]-----------[/]---------------------------------(R)-------|
```

**Scan trace**

| Scan | High_Temp | Ack_PB | Alarm_Latched | Explanation |
| --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 0 | Normal |
| 2 | 1 | 0 | 1 | Condition trips; alarm sets |
| 3 | 0 | 0 | 1 | Condition clears; alarm remains latched |
| 4 | 0 | 1 | 0 | Operator acknowledges; reset rung TRUE |
| 5 | 0 | 0 | 0 | Alarm cleared |
| 6 | 1 | 0 | 1 | New event latches again |
| 7 | 1 | 1 | 1 | Ack pressed while condition persists; reset blocked, and the set rung (earlier) is overridden only if the reset rung is TRUE, which it is not |

**Output**

The alarm captures brief events and cannot be cleared while the fault persists. The reset rung is placed after the set rung, so reset dominates when both conditions would be TRUE. In this example the reset rung includes `High_Temp` as an NC contact, so both rungs are never TRUE together.

---

### Worked Example 2: Sequence Steps with Latch and Unlatch

Sequences often use one bit per step. A transition rung sets the next step and clears the current one.

| Tag | Description |
| --- | --- |
| `Step_Idle` | 1 = machine waiting |
| `Step_Fill` | 1 = filling |
| `Step_Drain` | 1 = draining |

```plaintext
Rung 0:  Idle to Fill
|  Step_Idle   Start_Cmd                           Step_Fill  |
|---[ ]----------[ ]--------------------------------(S)------|
|                                                             |
|  Step_Idle   Start_Cmd                           Step_Idle  |
|---[ ]----------[ ]--------------------------------(R)------|

Rung 1:  Fill to Drain
|  Step_Fill   Level_High                          Step_Drain |
|---[ ]----------[ ]--------------------------------(S)------|
|                                                             |
|  Step_Fill   Level_High                          Step_Fill  |
|---[ ]----------[ ]--------------------------------(R)------|

Rung 2:  Drain to Idle
|  Step_Drain  Level_Low                           Step_Idle  |
|---[ ]----------[ ]--------------------------------(S)------|
|                                                             |
|  Step_Drain  Level_Low                           Step_Drain |
|---[ ]----------[ ]--------------------------------(R)------|

Rung 3:  Actions (standard coils, one per output)
|  Step_Fill                                       Fill_Valve |
|---[ ]----------------------------------------------( )-----|
|  Step_Drain                                      Drain_Valve|
|---[ ]----------------------------------------------( )-----|
```

**Key Points**

- Each transition sets the next step and resets the current step in the same rung group, so exactly one step bit is active.
- Because rungs execute in order, a step set in rung 0 can be seen by rung 1 in the **same scan**. If the same-scan condition for the next transition is already TRUE, the sequence advances two steps in one scan. Use a one-step-per-scan scheme, such as an explicit step number or transition pulses, when this must be avoided.
- Actions use standard coils so that valves close automatically when their step bit clears.
- Provide a defined initial state, such as setting `Step_Idle` and clearing all other steps on the first scan or at program start.

---

### Worked Example 3: Toggle Using Set and Reset

**Requirement:** Each press of a pushbutton flips a light on or off.

A natural but **incorrect** attempt uses two rungs that each test the current state:

```plaintext
Rung 1:  PB_Pulse   Light_State                    Light_State
         --[ ]--------[/]------------------------------(S)--

Rung 2:  PB_Pulse   Light_State                    Light_State
         --[ ]--------[ ]------------------------------(R)--
```

In one scan, rung 1 sets `Light_State`. Rung 2 then reads the **updated** bit as 1 and resets it. The light never changes. This is a rung-order effect of immediate memory updates within the scan.

**Correct approach:** Capture the decision first in separate bits, then act on them.

```plaintext
Rung 0:  One-shot of the button
|  Toggle_PB                                          PB_Pulse |
|---[ ]----------------------------------------------(P)------|

Rung 1:  Decide: turn on
|  PB_Pulse   Light_State                           Cmd_On     |
|---[ ]----------[/]-----------------------------------( )-----|

Rung 2:  Decide: turn off
|  PB_Pulse   Light_State                           Cmd_Off    |
|---[ ]----------[ ]-----------------------------------( )-----|

Rung 3:  Act
|  Cmd_On                                           Light_State|
|---[ ]----------------------------------------------(S)------|

Rung 4:  Act
|  Cmd_Off                                          Light_State|
|---[ ]----------------------------------------------(R)------|
```

Both decision rungs (1 and 2) read `Light_State` **before** any rung changes it, so only one of `Cmd_On` or `Cmd_Off` is TRUE in a given scan. In Structured Text, the equivalent is:



```
Light_State := Light_State XOR PB_Pulse;
```

The one-shot instruction (`--(P)--` in Rung 0) stores its previous state in an auxiliary memory bit. Its symbol and storage requirements vary by platform.

---

### Retention: Power Loss, Mode Changes, and Downloads

Whether a set bit stays set after an event depends on the memory type and platform configuration.

| Event | Possible Behavior [platform dependent] |
| --- | --- |
| Power loss and restore | Retentive memory keeps the bit; non-retentive memory resets it to 0 |
| Run to Stop to Run | Bit may keep its value, or be cleared, depending on the memory area and settings |
| Program download | Bits may be reinitialized to configured initial values |
| First scan after restart | Program logic can explicitly clear or initialize bits |
| Online forcing or manual data edits | Value changes immediately regardless of logic, until overwritten |

#### First-Scan Initialization Pattern

```plaintext
|  First_Scan                                       Motor_Latched |
|---[ ]----------------------------------------------(R)---------|
```

`First_Scan` stands for the platform's first-scan or startup bit (for example, a system status bit or a startup organization block). The name and mechanism differ across vendors.

**Key Points**

- Decide explicitly, for every latched bit, whether the state must survive a restart.
- Clear latched **start**, **run**, and **motion** bits on startup so equipment does not restart without an operator command.
- Preserve latched **fault** and **alarm** bits across a restart when the history matters.

---

### Latch Coils versus Seal-In Circuits

| Feature | Seal-In (Standard Coil + Own Contact) | Set/Reset Coil Pair |
| --- | --- | --- |
| Holding mechanism | Rung stays TRUE through the output's own contact | Bit stored; rung can go FALSE |
| Effect of power-flow loss | Output drops out immediately | Output stays until reset rung is TRUE |
| After power or mode change | Typically starts de-energized [platform dependent] | May remain set if memory is retentive [platform dependent] |
| Duplicate-coil exposure | Single coil, low risk | Multiple writers by design, so rung order matters |
| Typical use | Motor start/stop, actuators | Alarms, step bits, remembered states |

A seal-in circuit is generally the safer default for motor and actuator outputs because loss of power flow always de-energizes the output. This is a design consideration rather than a platform guarantee.

**Seal-in for comparison**

```plaintext
|   Start_PB    Stop_PB     Overload_OK         Motor_Run   |
|---[ ]----+-----[ ]----------[ ]-------------------( )------|
|          |                                                |
|  Motor_Run                                                |
|---[ ]----+                                                |
```

$$Motor\_Run = (Start\_PB + Motor\_Run) \cdot Stop\_PB \cdot Overload\_OK$$



---

### Set and Reset Coils in the Scan Cycle

```mermaid
flowchart TD
    A[Scan reaches set or reset rung] --> B{Rung state}
    B -->|TRUE and coil is Set| C[Bit = 1]
    B -->|TRUE and coil is Reset| D[Bit = 0]
    B -->|FALSE| E[Bit unchanged]
    C --> F[Later rungs read the new value in the same scan]
    D --> F
    E --> F
    F --> G{Bit mapped to physical output?}
    G -->|Yes| H[Output image updated]
    G -->|No| I[Internal memory bit only]
    H --> J[Output image copied to hardware at scan end]
```

**Key Points**

- The bit changes in memory at the moment the coil executes. Later rungs in the same scan read the new value, and earlier rungs read the value from the previous scan.
- If the bit is a physical output, the field device usually sees only the **final** value at the end-of-scan output update. Platforms with immediate-output instructions can bypass this.
- If the set or reset rung is **not executed** (jumped over, in a routine that is not called, or in a disabled task), the bit holds its last value.
- Behavior of jumps, subroutines, and master control zones differs across PLC families. Consult the target platform's documentation.

#### Effect of Flow-Control Instructions

| Situation | Set/Reset Bit |
| --- | --- |
| Jump (JMP) skips the rung | Unchanged |
| Subroutine not called | Unchanged |
| Master control zone FALSE | Typically unchanged for latched bits, while non-retentive coils are typically de-energized [platform dependent] |
| Controller in Stop or Program mode | Logic does not execute; bit unchanged unless retention or initialization rules apply |

---

### Application Guidelines

| Good Uses | Cautions |
| --- | --- |
| Alarm and fault memory | Latched motor or actuator commands can restart after power-up |
| Sequence step bits | Same-scan advancement across steps |
| Operator mode selection (Auto/Manual) | Mode bits must reset to a safe state at startup |
| Remembering that an event happened | Stale latched flags can block later cycles |
| Handshaking between program sections | Set and reset in different routines are hard to trace |

---

### Design Best Practices

- **Keep set and reset logic for a bit together**, with the reset rung placed according to the intended dominance, and add a comment stating it.
- **Prefer clear-then-set patterns on startup**, so every latched bit has a defined initial state.
- **Always provide a reset path.** Every set coil needs a documented condition that clears the bit.
- **Use SR or RS function blocks when dominance must be explicit** and independent of rung order, if the platform supports them.
- **Use pulses (one-shots) for transitions**, so a held button or sensor does not repeatedly re-trigger logic.
- **Separate decision from action** (as in the toggle example) when several rungs read and write the same bit.
- **Avoid scattering writers across many routines.** Use cross-reference tools to confirm where each latched bit is written.
- **Prefer standard coils for outputs that must follow a condition**, and use set/reset for state that must be remembered.
- **Do not use latched software bits as the sole means of stopping equipment for personnel protection.** Emergency stops and safety functions require certified, hard-wired safety devices or safety-rated controllers that comply with applicable standards.
- **Add rung comments and descriptive tag names**, for example `Tank1_HighLevel_Alarm_Latched`.

---

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Latched bit never clears | No reset logic, reset rung never TRUE, or reset rung in a skipped routine | Check reset conditions online and confirm the rung executes |
| Bit set and reset in the same scan, final value unexpected | Both rungs TRUE, with the later rung winning | Decide dominance and reorder rungs, or use SR/RS blocks |
| Toggle does nothing or flickers | Two state-testing rungs acting on the same bit in one scan | Use decision bits, then act (see toggle example) |
| Equipment restarts after power restoration | Retentive latched run bit | Clear start/run bits on first scan, or use non-retentive memory |
| Output stays ON when the machine is "disabled" | Latch in a skipped section, or reset rung never executed | Reset outputs explicitly when leaving a section |
| Alarm re-latches immediately after reset | Fault condition still TRUE | Block reset while the fault persists, as in the alarm example |
| Sequence skips a step | Same-scan advancement across consecutive transition rungs | Use one transition per scan or step-number logic |
| Bit differs from rung logic after online edits | Forced value or manual data edit | Check force tables and remove forces |
| Latched output unaffected by program changes | Value retained from the previous download | Initialize bits on first scan or after download |

**Online troubleshooting method**

1. Monitor both the set rung and the reset rung in RUN mode and note which is TRUE.
2. Read the bit's value in the tag or data table.
3. Search cross-references for **every** instruction that writes the bit (set, reset, standard coil, move, communications).
4. Check for forces or manual overrides on the bit.
5. Confirm that the rungs containing the instructions actually execute (not jumped, not in an uncalled routine, task enabled).
6. Confirm the order of the set and reset rungs against the intended dominance.

---

### Practice Exercises

1. Write the Boolean expression for a bit with set input $S$ and reset input $R$ when reset dominates, then convert it to Structured Text.
2. Given a set coil on rung 4 and a reset coil on rung 8 for bit `Y`, state `Y` after a scan in which both rungs are TRUE. Then swap the rung order and state `Y` again.
3. Design a fault latch that sets on `Overload_Trip`, resets only when the operator presses `Reset_PB` **and** `Overload_Trip` is FALSE.
4. A motor output driven by a latch coil restarts after a power outage. List two design changes that prevent this.
5. Explain why the two-rung toggle that tests `Light_State` in both rungs fails, and describe the corrected structure.
6. Convert a seal-in start/stop rung into a set/reset implementation, then compare how each behaves when the stop signal is lost due to a wiring fault.

**Exercise answer outlines**

- Exercise 1: $Q_{n+1} = \overline{R} \cdot (S + Q_n)$, and in ST: `Q := NOT R AND (S OR Q);`
- Exercise 2: With reset last, `Y` = 0. With set last, `Y` = 1.
- Exercise 3: Rung A sets the latch from `Overload_Trip`. Rung B (placed after A) resets it using `Reset_PB` in series with an NC contact of `Overload_Trip`.

---

**Conclusion**

Set and reset (latch and unlatch) coils give ladder logic memory: a TRUE rung changes the bit, and a FALSE rung leaves it unchanged. This makes them well suited to alarms, fault capture, mode flags, and sequence steps. Reliable use depends on four decisions: which rung executes last when both are TRUE, how the bit is reset, whether the bit must survive a power cycle or mode change, and whether a rung skipped by flow control can leave an output stuck. Safety functions belong in hard-wired or safety-rated hardware, never in latched software bits alone.

**Related Topics**

- Output coils: standard, negated, and edge-triggered
- Seal-in circuit design
- SR and RS bistable function blocks
- Edge detection and one-shot instructions
- First-scan and startup initialization
- Retentive and non-retentive memory
- Sequence and state-machine programming in ladder logic
- Alarm management and acknowledgment logic
- Master control, jump, and subroutine effects on outputs
- Cross-reference and force-table troubleshooting