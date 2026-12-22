## Normally Open and Normally Closed Contacts

### Overview

In Ladder Diagram (LD) programming, defined in IEC 61131-3, a **contact** is a symbol that tests the state of a Boolean bit and passes or blocks logical power flow along a rung. The two fundamental contact types are the **Normally Open (NO)** contact and the **Normally Closed (NC)** contact. Together with output coils, they form the foundation of nearly all ladder logic.

A refresher on two terms used throughout: a **rung** is one horizontal network of conditions and actions between the left and right power rails, and **power flow** (logical continuity) is the metaphor for whether a path of TRUE elements exists from the left rail to a given point. No electrical current moves through a PLC program. The processor evaluates Boolean values stored in memory.

**Key Points**

- A contact is a **question about a bit**, not a physical switch. The symbol tells the processor what bit state makes it pass power flow.
- An NO contact passes power flow when its referenced bit is **1 (TRUE)**.
- An NC contact passes power flow when its referenced bit is **0 (FALSE)**.
- "Normally" refers to the **resting, de-energized, or logic-0 state** of the referenced element, borrowed from relay terminology.
- The contact symbol in the program and the physical device wiring in the field are **independent decisions**, and mixing them up is among the most common PLC programming errors.

---

### Origin: Relay Terminology

In relay panels, a switch or relay contact has a **normal state**, defined as its state when no force is applied (button not pressed, coil not energized).

| Physical Device | Normal (rest) State | Actuated State |
| --- | --- | --- |
| Normally open pushbutton | Circuit open, no current | Circuit closed, current flows |
| Normally closed pushbutton | Circuit closed, current flows | Circuit open, no current |
| Relay NO contact | Open while coil de-energized | Closes when coil energized |
| Relay NC contact | Closed while coil de-energized | Opens when coil energized |

PLC ladder symbols preserve this vocabulary even though the "contact" is now a software test.

---

### Symbols and Instruction Names

| Contact | Common Symbol | IEC 61131-3 Notation | Typical Vendor Instruction Names |
| --- | --- | --- | --- |
| Normally open | `--[ ]--` | `--| |--` | XIC (Examine If Closed, Rockwell), LD / A (Siemens STL-style load/and), NO contact |
| Normally closed | `--[/]--` | `--|/|--` | XIO (Examine If Open, Rockwell), LDN / AN, NC contact |

**Naming caution:** The vendor names describe what the instruction *examines*, which is why XIC and XIO are often confusing. **Examine If Closed** (XIC) is drawn as an NO contact: it is TRUE when the **bit is 1**, which corresponds to a "closed" circuit. **Examine If Open** (XIO) is drawn as an NC contact: it is TRUE when the **bit is 0**. Instruction names and symbols differ across platforms and versions.

---

### Truth Behavior

The core behavior is captured in a single table.

| Referenced Bit State | NO Contact `--[ ]--` | NC Contact `--[/]--` |
| --- | --- | --- |
| 0 (FALSE) | Blocks flow | **Passes flow** |
| 1 (TRUE) | **Passes flow** | Blocks flow |

In Boolean terms, with bit $A$:

$$NO(A) = A \qquad NC(A) = \overline{A}$$

| Contact | Boolean Expression | Structured Text Equivalent |
| --- | --- | --- |
| NO contact on A | $A$ | `A` |
| NC contact on A | $\overline{A}$ | `NOT A` |
| NO A in series with NO B | $A \cdot B$ | `A AND B` |
| NO A in parallel with NO B | $A + B$ | `A OR B` |
| NO A in series with NC B | $A \cdot \overline{B}$ | `A AND NOT B` |

#### Behavior Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="monospace" font-size="13">
<rect x="0" y="0" width="640" height="260" fill="white" />
<text x="320" y="20" text-anchor="middle" font-weight="bold">NO vs NC Contact Behavior (svg_diagram)</text>
<line x1="40" y1="50" x2="40" y2="240" stroke="black" stroke-width="4" />
<line x1="600" y1="50" x2="600" y2="240" stroke="black" stroke-width="4" />
<line x1="40" y1="90" x2="250" y2="90" stroke="black" stroke-width="2" />
<line x1="250" y1="76" x2="250" y2="104" stroke="black" stroke-width="2" />
<line x1="270" y1="76" x2="270" y2="104" stroke="black" stroke-width="2" />
<line x1="270" y1="90" x2="440" y2="90" stroke="black" stroke-width="2" />
<path d="M 440 74 Q 430 90 440 106" fill="none" stroke="black" stroke-width="2" />
<path d="M 460 74 Q 470 90 460 106" fill="none" stroke="black" stroke-width="2" />
<line x1="460" y1="90" x2="600" y2="90" stroke="black" stroke-width="2" />
<text x="260" y="64" text-anchor="middle">Bit_A (NO)</text>
<text x="450" y="64" text-anchor="middle">Lamp_1</text>
<text x="320" y="128" text-anchor="middle">Lamp_1 = 1 only when Bit_A = 1</text>
<line x1="40" y1="180" x2="250" y2="180" stroke="black" stroke-width="2" />
<line x1="250" y1="166" x2="250" y2="194" stroke="black" stroke-width="2" />
<line x1="270" y1="166" x2="270" y2="194" stroke="black" stroke-width="2" />
<line x1="248" y1="194" x2="272" y2="166" stroke="black" stroke-width="2" />
<line x1="270" y1="180" x2="440" y2="180" stroke="black" stroke-width="2" />
<path d="M 440 164 Q 430 180 440 196" fill="none" stroke="black" stroke-width="2" />
<path d="M 460 164 Q 470 180 460 196" fill="none" stroke="black" stroke-width="2" />
<line x1="460" y1="180" x2="600" y2="180" stroke="black" stroke-width="2" />
<text x="260" y="154" text-anchor="middle">Bit_B (NC)</text>
<text x="450" y="154" text-anchor="middle">Lamp_2</text>
<text x="320" y="218" text-anchor="middle">Lamp_2 = 1 only when Bit_B = 0</text>
</svg>

---

### Physical Device vs. Programmed Contact

The contact symbol examines the **bit value** in memory. The bit value depends on how the field device is wired and on whether the input is actuated. These are two separate choices.

| Field Device | Wiring to Input | Bit State at Rest | Bit State When Actuated |
| --- | --- | --- | --- |
| NO pushbutton | Standard | 0 | 1 |
| NC pushbutton | Standard | 1 | 0 |

**Rule of thumb:** To make a rung respond when a button is **pressed**, use the contact type whose logic matches the bit's pressed state.

| Field Device | Goal | Contact to Use |
| --- | --- | --- |
| NO pushbutton | Act when pressed | NO contact (`--[ ]--`) |
| NO pushbutton | Act when not pressed | NC contact (`--[/]--`) |
| NC pushbutton | Act when pressed | NC contact (`--[/]--`) |
| NC pushbutton | Act when not pressed | NO contact (`--[ ]--`) |

#### Worked Example: Stop Button Wiring

A Stop button is typically a physical **NC** device so that a broken wire or loss of signal reads the same as a Stop press, which is a fail-safe approach.

| Condition | Stop_PB Bit | Meaning |
| --- | --- | --- |
| Button released, wiring healthy | 1 | Permit run |
| Button pressed | 0 | Stop |
| Wire broken | 0 | Stop (fails safe) |

Because the bit is **1** when everything is healthy, the program uses an **NO contact** on `Stop_PB` in series with the run path:

```plaintext
|   Start_PB    Stop_PB                         Motor_Run   |
|---[ ]----+-----[ ]---------------------------------( )-----|
|          |                                                |
|  Motor_Run                                                |
|---[ ]----+                                                |
```

This surprises many beginners: an NC physical stop button is usually represented by an **NO (examine-if-closed) contact** in the program. If the Stop were instead a physical NO button, the program would use an NC contact to achieve the same stop behavior, but that arrangement does **not** fail safe on a broken wire.

**Key Points**

- Match the contact to the **bit state you want**, not to the label on the physical device.
- Prefer NC field wiring for stop, emergency, limit, and safety-related signals so that wire faults de-energize the process.
- Document every input with a tag name and a description that states the bit's meaning, such as `Stop_PB` (1 = not pressed).

---

### Combining Contacts: AND, OR, and Mixed Logic

#### Series Contacts (AND)

All contacts must pass flow for the rung to be TRUE.

```plaintext
|   Guard_Closed   Air_OK    Auto_Mode             Press_Enable  |
|---[ ]-------------[ ]-------[ ]------------------( )------------|
```

$$Press\_Enable = Guard\_Closed \cdot Air\_OK \cdot Auto\_Mode$$

#### Parallel Contacts (OR)

Any one branch passing flow makes the rung TRUE.

```plaintext
|   Manual_Fill                                    Fill_Valve   |
|---[ ]----+--------------------------------------( )-----------|
|          |                                                    |
|   Auto_Fill                                                   |
|---[ ]----+                                                    |
```

$$Fill\_Valve = Manual\_Fill + Auto\_Fill$$

#### Mixed NO and NC Logic

```plaintext
|   Run_Cmd     Fault                              Conveyor     |
|---[ ]--------[/]----------------------------------( )---------|
```

$$Conveyor = Run\_Cmd \cdot \overline{Fault}$$

The conveyor runs only when a run command exists **and** no fault is present.

| Run_Cmd | Fault | Conveyor |
| --- | --- | --- |
| 0 | 0 | 0 |
| 1 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 1 | 0 |

---

### Contacts Referencing Internal Bits and Outputs

Contacts are not limited to physical inputs. They can reference:

- **Input bits** from the input image (field devices)
- **Output bits** (reading the state of a coil)
- **Internal or memory bits** (flags, status bits, mode bits)
- **Timer and counter status bits** (done, timing, enabled)
- **Comparison results** (in platforms that offer comparison contacts)

#### Seal-In (Latching) Circuit

Using an NO contact of the **output's own bit** in parallel with the start condition creates a holding circuit:

```plaintext
|   Start_PB    Stop_PB     Overload_OK    Motor_Run          |
|---[ ]----+-----[ ]----------[ ]-------------( )--------------|
|          |                                                  |
|  Motor_Run                                                  |
|---[ ]----+                                                  |
```

$$Motor\_Run = (Start\_PB + Motor\_Run) \cdot Stop\_PB \cdot Overload\_OK$$

**Scan trace**

| Scan | Start_PB | Stop_PB | Overload_OK | Motor_Run (after) | Notes |
| --- | --- | --- | --- | --- | --- |
| 1 | 0 | 1 | 1 | 0 | Idle |
| 2 | 1 | 1 | 1 | 1 | Start closes the rung |
| 3 | 0 | 1 | 1 | 1 | Seal-in contact holds |
| 4 | 0 | 0 | 1 | 0 | Stop opens the path |

---

### Interlocks with NC Contacts

An **interlock** prevents two outputs from being energized at the same time. Each output rung includes an NC contact of the **opposite** output.

```plaintext
|   Fwd_PB     Rev_Motor                           Fwd_Motor    |
|---[ ]--------[/]------------------------------------( )--------|
|                                                               |
|   Rev_PB     Fwd_Motor                           Rev_Motor    |
|---[ ]--------[/]------------------------------------( )--------|
```

$$Fwd\_Motor = Fwd\_PB \cdot \overline{Rev\_Motor}$$



$$Rev\_Motor = Rev\_PB \cdot \overline{Fwd\_Motor}$$

**Important:** Software interlocks are not a substitute for hardware interlocks. For reversing starters and similar circuits, add **mechanical or electrical interlocks** in the field wiring, because a software fault, forced I/O, or a welded contactor can defeat a software-only interlock.

---

### Edge-Detection Contacts

Transition-sensing contacts are related variants. They are TRUE for only **one scan** at a signal change, instead of for as long as a level persists.

| Contact | Symbol | TRUE When |
| --- | --- | --- |
| Positive-edge (rising) | `--[P]--` | Bit changes 0 to 1 |
| Negative-edge (falling) | `--[N]--` | Bit changes 1 to 0 |

Edge detection is commonly used to count parts, trigger one-time actions, and toggle states. Symbol conventions and the number of auxiliary memory bits required differ between platforms.

---

### Evaluation Within the Scan Cycle

Contacts read bit values at the moment their rung is solved. Execution is top to bottom and left to right, and a bit written by a coil in an earlier rung is visible to contacts in later rungs during the same scan.

```mermaid
flowchart LR
    A[Field input state] --> B[Input image table sampled at scan start]
    B --> C{Contact type}
    C -->|NO| D[Pass flow if bit = 1]
    C -->|NC| E[Pass flow if bit = 0]
    D --> F[Series / parallel logic solved]
    E --> F
    F --> G[Coil writes output image]
    G --> H[Output image copied to hardware at scan end]
```

**Key Points**

- Input contacts normally see a **snapshot** of the input state taken at the start of the scan. A change in the field mid-scan is not seen until the next scan [behavior varies if immediate-input instructions are used].
- Contacts that reference a coil bit read the **latest value written so far** in the scan, which depends on rung order.
- A contact in a rung located **before** the coil that writes its bit reads the bit's value from the **previous scan**.

---

### Design Guidelines

- **Choose contacts by bit meaning.** Define each tag as "1 = condition TRUE" and select NO or NC to match the logic required.
- **Wire stops and safety-related sensors as NC** and document the resulting bit polarity.
- **Avoid hidden inversions.** If a signal is inverted in the I/O configuration or in a tag alias, state it in the tag description.
- **Use the same bit with both contact types as needed.** There is no limit imposed by the physical device, because a contact is a software read. Platform limits on memory or program size apply.
- **Prefer positive logic where practical.** Rungs built from "condition is TRUE" are easier to review than rungs with many inverted contacts.
- **Add comments** to rungs that use NC contacts in non-obvious ways, such as an NC contact examining a fault bit.
- **Do not rely on the PLC program alone for personnel safety.** Use certified safety relays, safety controllers, and hard-wired emergency stops that comply with applicable safety standards.

---

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Motor will not start, Stop contact shows not passing flow | Stop button wired NO but programmed as NO contact, so the bit is 0 at rest | Align field wiring and contact type; verify bit state online |
| Motor does not stop when Stop is pressed | Stop wired NC, but programmed as NC contact, so pressing the button turns the contact into a pass | Use an NO contact for an NC-wired stop |
| Rung never energizes | Wrong contact type for the bit polarity | Check the bit value in the data table and compare to the contact |
| Logic is inverted after replacing a sensor | New sensor has opposite output polarity (PNP/NPN or NO/NC output) | Re-evaluate the contact type, or reconfigure the sensor |
| Output flickers | Contact references a bit written by a coil placed later in the program | Reorder rungs or use a latched memory bit |
| Intermittent missed events | Input pulse shorter than scan time and input filter | Use interrupt tasks, high-speed inputs, or pulse stretching |
| Interlock fails to prevent both outputs | Software-only interlock defeated by forcing or bypass | Add hardwired interlocks |

**Online troubleshooting method**

1. Monitor the rung in RUN mode. Highlighted elements show the ones passing power flow.
2. Trace from the left rail to the first element that does **not** pass flow.
3. Read the referenced bit's actual value in the tag or data table.
4. Compare the bit value with the contact type: an NO contact needs 1, an NC contact needs 0.
5. If the bit comes from a physical input, check the module's status LED, the field wiring, and the device's actual state.

---

### Practice Exercises

1. A Start button is a physical NO device and a Stop button is a physical NC device. State the bit values at rest and when each is pressed, then choose the correct contact types for a start/stop rung.
2. Write the Boolean expression and Structured Text for a rung where a pump runs when `Level_Low` is TRUE and `Level_High` is FALSE and `Manual_Off` is FALSE.
3. Explain why a normally closed physical limit switch is usually preferred for an end-of-travel stop condition, and what contact type the program uses.
4. Draw an interlocked forward/reverse circuit and describe what happens if both buttons are pressed in the same scan.
5. A sensor's output polarity is reversed during maintenance. Describe two ways to restore correct program behavior.

---

**Conclusion**

NO and NC contacts are Boolean tests on a bit: the NO contact passes power flow when the bit is 1, and the NC contact passes it when the bit is 0. Reliable programs treat the contact symbol and the physical device state as separate decisions, define the meaning of each bit clearly, and use NC field wiring for stop and safety-related functions so that faults de-energize the process. Mastery of these two symbols, combined in series, parallel, seal-in, and interlock patterns, is the basis for all later ladder programming.

**Related Topics**

- Output coil types: standard, negated, set (latch), and reset (unlatch)
- Edge detection and one-shot instructions
- Timers and counters in ladder logic
- Seal-in and latching circuit design
- Interlocking and permissive logic
- Sinking and sourcing inputs, PNP and NPN sensor polarity
- Fail-safe design and safety-rated devices
- Reading and troubleshooting ladder logic online
- Comparison contacts and data-based conditions