## Output Coils

### Overview

An **output coil** is the Ladder Diagram (LD) element, defined in IEC 61131-3, that writes the result of a rung to a Boolean bit. The coil sits at the right side of the rung. It takes the rung's logical power flow as its input and acts on a memory bit or a physical output according to the coil type.

Two terms used throughout:

- A **rung** is one horizontal network of conditions (contacts) and actions (coils or instruction blocks) between the left and right power rails.
- **Power flow** (logical continuity) is the metaphor for whether a path of TRUE elements exists from the left rail to a given point. No electrical current moves through a PLC program. The processor evaluates Boolean values in memory.

**Key Points**

- A coil does not "switch a load" directly. It writes a bit. If that bit is mapped to a physical output point, the output module then drives the field device.
- Coils are classified by how they treat the rung state: **non-retentive** (follow the rung), **retentive** (hold until reversed), and **edge-triggered** (act for one scan).
- The same coil bit can be read anywhere in the program by NO or NC contacts, which makes coils useful as internal flags as well as physical outputs.
- Writing the same bit from more than one standard coil is a classic source of bugs. The last executed coil overwrites earlier ones.
- Coil names, symbols, and retention behavior differ across vendors and software versions. Always verify against the target platform's instruction reference.

---

### Coil Types

| Coil Type | IEC 61131-3 Symbol | Rung TRUE | Rung FALSE | Typical Vendor Names |
| --- | --- | --- | --- | --- |
| Standard (energize) | `--( )--` | Bit = 1 | Bit = 0 | OTE (Rockwell), `=` (Siemens) |
| Negated | `--(/)--` | Bit = 0 | Bit = 1 | Negated coil (IEC, Siemens, CODESYS) |
| Set (latch) | `--(S)--` | Bit = 1 and holds | Unchanged | OTL (Rockwell), S (Siemens) |
| Reset (unlatch) | `--(R)--` | Bit = 0 and holds | Unchanged | OTU (Rockwell), R (Siemens) |
| Positive-transition | `--(P)--` | Bit = 1 for one scan on rung FALSE to TRUE | Bit = 0 | OSR-style, P coil |
| Negative-transition | `--(N)--` | Bit = 1 for one scan on rung TRUE to FALSE | Bit = 0 | OSF-style, N coil |
| Retentive / memory | `--(M)--`, `--(SM)--`, `--(RM)--` | Retentive variants of the above | Varies | IEC retentive coils |

Names and symbol availability vary. Some platforms implement edge behavior as a separate instruction block instead of a coil, and some do not offer the IEC retentive-coil symbols at all.

#### Coil Symbol Gallery

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 190" width="680" height="190" font-family="monospace" font-size="13">
<rect x="0" y="0" width="680" height="190" fill="white" />
<text x="340" y="22" text-anchor="middle" font-weight="bold">Output Coil Symbols (svg_diagram)</text>
<g stroke="black" stroke-width="2" fill="none">
<line x1="10" y1="80" x2="30" y2="80" />
<path d="M 30 62 Q 18 80 30 98" />
<path d="M 70 62 Q 82 80 70 98" />
<line x1="70" y1="80" x2="90" y2="80" />
</g>
<text x="50" y="50" text-anchor="middle">Y</text>
<text x="50" y="130" text-anchor="middle">Standard</text>
<g stroke="black" stroke-width="2" fill="none">
<line x1="120" y1="80" x2="140" y2="80" />
<path d="M 140 62 Q 128 80 140 98" />
<path d="M 180 62 Q 192 80 180 98" />
<line x1="180" y1="80" x2="200" y2="80" />
<line x1="150" y1="94" x2="170" y2="66" />
</g>
<text x="160" y="50" text-anchor="middle">Y</text>
<text x="160" y="130" text-anchor="middle">Negated</text>
<g stroke="black" stroke-width="2" fill="none">
<line x1="230" y1="80" x2="250" y2="80" />
<path d="M 250 62 Q 238 80 250 98" />
<path d="M 290 62 Q 302 80 290 98" />
<line x1="290" y1="80" x2="310" y2="80" />
</g>
<text x="270" y="85" text-anchor="middle">S</text>
<text x="270" y="50" text-anchor="middle">Y</text>
<text x="270" y="130" text-anchor="middle">Set</text>
<g stroke="black" stroke-width="2" fill="none">
<line x1="340" y1="80" x2="360" y2="80" />
<path d="M 360 62 Q 348 80 360 98" />
<path d="M 400 62 Q 412 80 400 98" />
<line x1="400" y1="80" x2="420" y2="80" />
</g>
<text x="380" y="85" text-anchor="middle">R</text>
<text x="380" y="50" text-anchor="middle">Y</text>
<text x="380" y="130" text-anchor="middle">Reset</text>
<g stroke="black" stroke-width="2" fill="none">
<line x1="450" y1="80" x2="470" y2="80" />
<path d="M 470 62 Q 458 80 470 98" />
<path d="M 510 62 Q 522 80 510 98" />
<line x1="510" y1="80" x2="530" y2="80" />
</g>
<text x="490" y="85" text-anchor="middle">P</text>
<text x="490" y="50" text-anchor="middle">Y</text>
<text x="490" y="130" text-anchor="middle">Pos. edge</text>
<g stroke="black" stroke-width="2" fill="none">
<line x1="560" y1="80" x2="580" y2="80" />
<path d="M 580 62 Q 568 80 580 98" />
<path d="M 620 62 Q 632 80 620 98" />
<line x1="620" y1="80" x2="640" y2="80" />
</g>
<text x="600" y="85" text-anchor="middle">N</text>
<text x="600" y="50" text-anchor="middle">Y</text>
<text x="600" y="130" text-anchor="middle">Neg. edge</text>
<text x="340" y="170" text-anchor="middle">Symbols follow IEC 61131-3 conventions; vendor editors may differ</text>
</svg>

---

### Coil Position and Placement Rules

- A coil is normally placed at the **right end** of its rung, connected to the right power rail (explicit or implicit).
- Most platforms do **not** allow contacts to the right of an output coil in the same branch.
- **Multiple coils** can be placed on parallel branches at the right side so that one condition drives several outputs.
- Some platforms allow output instructions (timers, math, move) in the action zone alongside or instead of coils.

```plaintext
|   Cycle_Start                                   Pump_On   |
|---[ ]----+--------------------------------------( )--------|
|          |                                                |
|          |                                      Beacon_On |
|          +--------------------------------------( )--------|
```

---

### Standard Output Coil (Energize)

The standard coil is **non-retentive within program logic**: it copies the rung state to its bit on every scan in which it is executed.

$$Y = RungState$$

```plaintext
|   Start_Cmd    Fault                              Conv_Run |
|---[ ]----------[/]--------------------------------( )------|
```

$$Conv\_Run = Start\_Cmd \cdot \overline{Fault}$$

| Start_Cmd | Fault | Rung State | Conv_Run |
| --- | --- | --- | --- |
| 0 | 0 | FALSE | 0 |
| 1 | 0 | TRUE | 1 |
| 1 | 1 | FALSE | 0 |
| 0 | 1 | FALSE | 0 |

**Key Points**

- The coil is written **every scan** it executes, so it turns off automatically when the rung goes FALSE.
- If the rung is not executed (for example, skipped by a jump or located in an uncalled routine), the coil is not updated and holds its last value on most platforms [behavior varies by platform].

---

### Negated Output Coil

A negated coil writes the **inverse** of the rung state.

$$Y = \overline{RungState}$$

```plaintext
|   Pump_Run                                        Pump_Idle_Lamp |
|---[ ]-----------------------------------------------(/)---------|
```

| Pump_Run | Pump_Idle_Lamp |
| --- | --- |
| 0 | 1 |
| 1 | 0 |

A negated coil is a compact way to produce an "OFF indicator." The same result is achieved on platforms without a negated coil by using an NC contact and a standard coil.

---

### Set (Latch) and Reset (Unlatch) Coils

Set and reset coils are **retentive** in behavior. A TRUE rung changes the bit, and a FALSE rung leaves the bit **unchanged**.

| Instruction | Rung TRUE | Rung FALSE |
| --- | --- | --- |
| Set / Latch | Bit set to 1 | No change |
| Reset / Unlatch | Bit cleared to 0 | No change |

#### Equivalent Boolean Behavior

With set input $S$, reset input $R$, and previous bit state $Q_n$:

**Set-dominant** (reset rung placed before the set rung in the program, so the set executes last):

$$Q_{n+1} = S + \overline{R} \cdot Q_n$$

**Reset-dominant** (set rung placed before the reset rung, so the reset executes last):

$$Q_{n+1} = \overline{R} \cdot (S + Q_n)$$

Dominance with separate set and reset coils is decided by **rung order**, because the later rung executes last and wins if both rungs are TRUE in the same scan. IEC 61131-3 function blocks `SR` (set-dominant) and `RS` (reset-dominant) provide explicit, order-independent dominance.

#### Example: Alarm Memory

```plaintext
Rung 0:  High_Temp_Sensor                        Alarm_Latched
         --[ ]--------------------------------------(S)--

Rung 1:  Ack_PB    High_Temp_Sensor              Alarm_Latched
         --[ ]--------[/]---------------------------(R)--
```

**Scan trace**

| Scan | High_Temp_Sensor | Ack_PB | Alarm_Latched | Explanation |
| --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 0 | Normal |
| 2 | 1 | 0 | 1 | Sensor trips; alarm sets |
| 3 | 0 | 0 | 1 | Sensor clears; alarm remains latched |
| 4 | 0 | 1 | 0 | Operator acknowledges; reset rung TRUE |
| 5 | 0 | 0 | 0 | Alarm cleared |

**Key Points**

- Set/reset pairs are used for alarms, sequence steps, mode flags, and fault memory.
- Because the coil does not turn itself off, you must provide a path that resets the bit. A latched bit with no reset logic stays on until forced or cleared.
- Latched states may or may not survive a power cycle or a mode change (Run to Program/Stop). Retention depends on the memory area, the tag or address configuration, and platform behavior. Verify retention for each target controller.

#### Seal-In vs. Latch Coil

| Feature | Seal-In (Standard Coil + Own Contact) | Set/Reset Coil Pair |
| --- | --- | --- |
| Holding mechanism | Rung stays TRUE through own contact | Bit stored; rung can go FALSE |
| Drops out when power flow is lost | Yes, immediately | No, only when reset rung is TRUE |
| Behavior after power or mode change | Typically starts de-energized [platform dependent] | May remain set if the memory is retentive [platform dependent] |
| Typical use | Motor start/stop with hardwired stop | Alarms, sequence steps, remembered states |
| Risk | Duplicate coil mistakes | Output stays on unexpectedly after restart |

A seal-in circuit is generally considered the safer choice for motor outputs, because a loss of power flow always de-energizes the output. Latched motor outputs can restart unexpectedly after a power restoration if retention is not handled deliberately [this is a design consideration, not a platform guarantee].

---

### Edge-Triggered (One-Shot) Coils

Transition-sensing coils produce a **single-scan** pulse when the rung state changes.

$$Pulse_{pos} = Rung_n \cdot \overline{Rung_{n-1}}$$



$$Pulse_{neg} = \overline{Rung_n} \cdot Rung_{n-1}$$

```plaintext
|   Part_Sensor                                      Part_Pulse |
|---[ ]-------------------------------------------------(P)----|

|   Part_Pulse                                       Count_Up   |
|---[ ]-------------------------------------------------( )----|
```

| Scan | Part_Sensor | Part_Pulse | Explanation |
| --- | --- | --- | --- |
| 1 | 0 | 0 | Idle |
| 2 | 1 | 1 | Rising edge detected |
| 3 | 1 | 0 | Sensor still on; no new edge |
| 4 | 0 | 0 | Idle |
| 5 | 1 | 1 | Next rising edge |

**Key Points**

- The processor stores the previous rung state in an auxiliary memory bit. Some platforms require you to supply that bit explicitly.
- Edge detection depends on the scan seeing both states. Signals shorter than a scan plus input filter time can be missed.
- Place the edge detector on its own rung and use its output bit elsewhere. Using the same edge storage bit in two instructions can corrupt both.
- A common use is a toggle: a rising-edge pulse flips a state bit.

```plaintext
|   Toggle_PB                                        PB_Pulse   |
|---[ ]-------------------------------------------------(P)----|

|   PB_Pulse    Light_State                          Light_On   |
|---[ ]-----------[/]-----------------------------------(S)----|
|                                                               |
|   PB_Pulse    Light_State                          Light_On   |
|---[ ]-----------[ ]-----------------------------------(R)----|
```

Both rungs read `Light_State`, so the rung order matters. A common safer form uses a single rung with a mirrored memory bit, or an explicit toggle built from the pulse and a state bit written on one rung [exact structure depends on platform and is a design choice].

---

### Output Coils and the Scan Cycle

```mermaid
flowchart TD
    A[Input image table sampled] --> B[Rung solved: contacts evaluated]
    B --> C{Rung state}
    C -->|TRUE| D[Coil acts per type]
    C -->|FALSE| E[Coil acts per type]
    D --> F[Bit in memory updated]
    E --> F
    F --> G[Later rungs read updated bit]
    F --> H[Output image table updated if bit is a physical output]
    H --> I[Output image copied to output modules at scan end]
    I --> J[Field device driven]
```

| Stage | Behavior |
| --- | --- |
| Rung solved | Coil writes its bit in memory immediately, visible to later rungs in the same scan |
| Earlier rungs | Read the previous scan's value of that bit |
| Output image | For physical output points, the bit is typically held in an output image table until the output-update phase [timing varies by platform and I/O configuration] |
| Immediate output | Some platforms offer an instruction that writes the physical output at that moment instead of waiting for the scan end |

**Key Points**

- On many platforms the physical output follows the coil bit only at the **output update**, so a coil can change several times during a scan, but the field device sees only the final value.
- On distributed or networked I/O, an additional network and module update delay applies after the controller writes its output data.

**Approximate response time to an output action**

$$T_{response,max} \approx T_{filter} + 2 \cdot T_{scan} + T_{output}$$

This is a rough worst-case estimate. Actual timing depends on task configuration, I/O update rates, and module hardware.

---

### Duplicate Coils

If two standard coils write the same bit, the **last one executed** determines the bit state at the end of the scan.

```plaintext
Rung 10: --[ A ]--------------------( Y )--
Rung 20: --[ B ]--------------------( Y )--
```

| A | B | Y at End of Scan |
| --- | --- | --- |
| 0 | 0 | 0 |
| 1 | 0 | 0 (rung 20 overwrites) |
| 0 | 1 | 1 |
| 1 | 1 | 1 |

Intended behavior was probably $Y = A + B$. The fix is to combine the conditions on one rung:

```plaintext
|   A                                                  Y    |
|---[ ]----+-------------------------------------------( )--|
|          |                                                |
|   B      |                                                |
|---[ ]----+                                                |
```

Most programming software warns about duplicate coils. Deliberate multi-location writes are normally done with set and reset coils, where each location acts only under specific conditions.

---

### Coils and Flow-Control Instructions

When rungs are skipped or not called, the coils in those rungs are not updated.

| Situation | Coil in Skipped Rung |
| --- | --- |
| Jump (JMP) over the rung | Holds last state |
| Subroutine not called | Holds last state |
| Master Control zone FALSE | Non-retentive coils typically de-energized; set/reset bits typically unchanged |

An output left ON in a skipped section is a frequent cause of "stuck output" problems. Turn outputs OFF explicitly before the program leaves a section, or structure the code so that output rungs always execute.

[MCR, jump, and subroutine behavior varies by PLC family. Consult the target platform's documentation.]

---

### Physical Output Considerations

A coil bit mapped to a physical output point drives a hardware output channel. The channel type constrains what the coil can safely control.

| Output Module Type | Characteristics | Typical Use | Notes |
| --- | --- | --- | --- |
| Relay | Isolated contact, handles AC or DC, slower switching, limited mechanical life | General-purpose loads, mixed voltages | Do not use for fast or high-frequency switching |
| Transistor (DC) | Fast, solid state, sinking or sourcing, limited current | Solenoids, indicator lamps, small DC loads | Check polarity and current rating |
| Triac (AC) | Solid state AC switching | AC lamps, small AC actuators | Leakage current when off can affect small loads |

**Practical guidelines**

- Stay within the channel's per-point and per-module current ratings.
- Use a **flyback diode** across inductive DC loads (coils, solenoids) and an **RC snubber or varistor** across inductive AC loads, as recommended by the module manufacturer, to protect contacts and electronics.
- Use an **interposing relay or contactor** for loads exceeding module ratings.
- Check the **fault and program-mode behavior** of output modules (hold last state, go to zero, or user-defined value). This setting determines what the machine does when the controller faults or is stopped.

---

### Worked Example: Tank Fill Control with Mixed Coils

**Requirement:** Fill a tank when the level is low and the system is in Auto, stop at high level, latch a high-level alarm until acknowledged, and count each fill cycle.

**Tags**

| Tag | Type | Description |
| --- | --- | --- |
| `Auto_Mode` | Input | 1 = Auto selected |
| `Level_Low` | Input | 1 = tank at or below low level |
| `Level_High` | Input | 1 = tank at high level |
| `Ack_PB` | Input | Alarm acknowledge pushbutton |
| `Fill_Valve` | Output | Fill solenoid valve |
| `Fill_Run` | Internal | Fill-in-progress flag |
| `Overfill_Alarm` | Internal | Latched alarm |
| `Fill_Start_Pulse` | Internal | One-scan fill start pulse |

```plaintext
Rung 0: Fill request (seal-in with standard coil)
|  Auto_Mode   Level_Low     Level_High                Fill_Run  |
|---[ ]----+-----[ ]------------[/]----------------------( )-----|
|          |                                                    |
|  Fill_Run                                                     |
|---[ ]----+                                                    |

Rung 1: Valve output
|  Fill_Run                                            Fill_Valve |
|---[ ]--------------------------------------------------( )-----|

Rung 2: Pulse for counting each fill start
|  Fill_Run                                       Fill_Start_Pulse |
|---[ ]--------------------------------------------------(P)-----|

Rung 3: Latch alarm if high level reached while the valve is not commanded closed in time
|  Level_High    Overfill_Timer.DN                  Overfill_Alarm |
|---[ ]-------------[ ]----------------------------------(S)-----|

Rung 4: Reset alarm after acknowledge
|  Ack_PB       Level_High                        Overfill_Alarm |
|---[ ]-------------[/]----------------------------------(R)-----|
```

**Output**

`Fill_Run` seals in until the tank reaches high level or Auto is lost. `Fill_Valve` follows `Fill_Run`. Each start generates a one-scan pulse for a counter. The alarm is latched by a set coil and remains until an acknowledge is pressed with the level back below high. The overfill timer in rung 3 is assumed to be defined elsewhere in the program.

---

### Design Best Practices

- **Use one standard coil per bit.** Reserve multiple writers for set/reset logic, and document where they are.
- **Keep output coils together** near the end of the routine, or in a dedicated output routine, so the final decision for each output is easy to find.
- **Separate logic from outputs.** Compute permissives and commands in internal bits first, then drive physical outputs from one rung each.
- **Prefer standard coils with seal-in for motors and actuators** unless retained state is a deliberate requirement.
- **Define retention explicitly.** Decide for every latched bit whether it must survive a power cycle, and configure memory accordingly.
- **Plan for the unpowered and faulted states.** Choose output module fault behavior that leaves the process safe.
- **Use meaningful tag names and rung comments**, such as `Conv1_Motor_Run` instead of raw addresses.
- **Use cross-reference tools** before adding a coil to confirm that no other instruction writes the same bit.
- **Never rely on a coil alone for personnel protection.** Emergency stops and safety functions must use certified, hard-wired safety devices or safety-rated controllers in accordance with applicable standards.

---

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Output never turns on although the rung is TRUE online | Output not mapped to the physical channel, module faulted, or output forced OFF | Check I/O configuration, module status, and force table |
| Output flickers or tracks only one rung | Duplicate coils | Combine conditions or use set/reset |
| Output remains ON after the condition ends | Latch coil without reset, or rung skipped by a jump or an uncalled routine | Add reset logic or force outputs OFF when the section is inactive |
| Equipment restarts after power restoration | Latched or retentive bit restored at startup | Clear start bits at first scan or use non-retentive memory |
| Pulse never triggers action | Edge storage bit shared or overwritten, or signal shorter than the scan | Use unique storage bits; use interrupts or high-speed inputs for fast signals |
| Lamp lit but load does not run | Field wiring, fuse, relay, or contactor problem | Measure at the module terminals and the load |
| Output module damaged repeatedly | Overcurrent or missing suppression on an inductive load | Add suppression, check ratings, use an interposing relay |
| Logic one scan late | Reading a coil bit before the rung that writes it | Reorder rungs |

**Online troubleshooting method**

1. Monitor the rung in RUN mode and confirm whether power flow reaches the coil.
2. Read the coil bit's value in the tag table or data table.
3. Search cross-references for every instruction that writes the bit.
4. Check for forces on the bit and on the physical output.
5. Check the output module's status indicator, the field wiring, and the load.

---

### Practice Exercises

1. Write the Boolean expression and the Structured Text for a rung where output `Y` is TRUE when `A` is TRUE and `B` is FALSE, using a standard coil.
2. Given a set coil on rung 5 and a reset coil on rung 9 for the same bit, determine the bit's value when both rungs are TRUE in one scan. Then swap the rung order and repeat.
3. Rewrite a rung with two duplicate coils for output `Y` so that $Y = (A \cdot B) + C$ with a single standard coil.
4. Design a latched fault bit that is reset only when the fault condition is gone and the operator presses acknowledge.
5. A motor output uses a latch coil and unexpectedly restarts after a power outage. List two design changes that prevent this.
6. Explain why a coil may change state several times in a scan while the physical output changes at most once, and name an instruction type that bypasses this.

---

**Conclusion**

Output coils convert rung logic into stored bit states, which drive physical outputs and serve as internal flags for the rest of the program. The standard coil follows the rung, the negated coil inverts it, set and reset coils hold state until reversed, and edge coils give a single-scan pulse. Reliable use depends on three things: one writer per bit, awareness of rung order and the scan cycle, and deliberate choices about retention and fault behavior. Safety-critical functions belong in hard-wired or safety-rated hardware, not in ordinary output coils.

**Related Topics**

- Normally open and normally closed contacts
- Seal-in and latching circuit design
- SR and RS function blocks (set-dominant and reset-dominant)
- Edge detection and one-shot instructions
- Timers and counters in ladder logic
- Output image table and immediate I/O instructions
- Output module types, ratings, and load suppression
- Retentive memory and power-up behavior
- Master control, jump, and subroutine effects on outputs
- Fault handling and output states on controller stop or fault