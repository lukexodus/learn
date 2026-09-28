## Contacts, Coils, and Basic Rungs

### Overview

Ladder Diagram (LD), also called Ladder Logic, is one of the five IEC 61131-3 programming languages and is modeled visually on electromechanical relay control circuits. A ladder program consists of two vertical rails (representing the power supply, historically) connected by horizontal lines called **rungs**. Each rung expresses a Boolean logic equation using graphical symbols — primarily contacts and coils — that is evaluated left to right, top to bottom, once per PLC scan cycle.

### The Rung

A rung is a single row of the ladder diagram representing one independent logical statement. Conceptually, a rung reads as: "IF this combination of input conditions (contacts) is true, THEN energize this output (coil)."

- The left rail is treated as a logical `TRUE` (energized) source.
- Logic (contacts) is placed between the left rail and the coil.
- The coil is placed at (or near) the right rail.
- Each rung is scanned independently; the resulting coil state is generally not visible to earlier rungs within the same scan unless retentive/latching logic or explicit ordering dependencies are used.

**Key Points**

- Rungs execute in the order they appear in the program (top to bottom), and this order matters when one rung's coil result feeds a contact used in a subsequent rung within the same scan.
- A rung with no contacts (a coil connected directly to the left rail) is always true and its coil is permanently energized — a valid but unusual construct, generally reserved for diagnostic or forcing purposes.

### Contacts

A contact is a graphical element representing a Boolean condition, analogous to a switch. Contacts read (but do not write) the state of a Boolean variable — an input, an internal memory bit, or the result of a coil elsewhere in the program.

**Normally Open (NO) Contact**



```
—| |—
```

- Passes logical power (evaluates as true) when the referenced variable is `TRUE`.
- Analogous to a physical switch that is open (no circuit) when unpressed/de-energized and closes when the associated signal is active.

**Normally Closed (NC) Contact**



```
—|/|—
```

- Passes logical power when the referenced variable is `FALSE`.
- Used to express "condition is NOT true" or to implement fail-safe logic (e.g., an NC contact wired to a physical emergency-stop input that is normally energized, so that a wire break or E-stop press both de-energize the circuit).

**Series Connection (Logical AND)**

Contacts placed one after another along the same horizontal path require all of them to be true for power to flow to the coil.



```
—| |——| |——( )—
   A      B
```

Equivalent to: `Coil := A AND B`

**Parallel Connection (Logical OR)**

Contacts placed on branching paths that reconverge require at least one to be true.



```
—| |———————( )—
   A
—| |———————
   B
```

Equivalent to: `Coil := A OR B`

**Key Points**

- Series and parallel combinations can be nested arbitrarily to represent any Boolean expression (AND, OR, NOT, and combinations thereof).
- Some platforms provide additional contact types beyond simple NO/NC, including positive-transition (rising-edge, `—|P|—`) and negative-transition (falling-edge, `—|N|—`) sensing contacts, which pass power for only one scan when the referenced variable changes state in the specified direction.

### Coils

A coil is the output element of a rung, representing the result of the rung's logic being written to a Boolean variable — an output, an internal memory bit, or occasionally a variable also read elsewhere in the program.

**Standard (Non-Retentive) Coil**



```
—( )—
```

- Reflects the rung's logical result every scan: energized (`TRUE`) when the rung logic evaluates true, de-energized (`FALSE`) when it evaluates false.
- Non-retentive: the coil's state is entirely determined by the current scan's rung evaluation and does not "remember" a prior state independent of the input logic.

**Negated Coil**



```
—(/)—
```

- Writes the inverse of the rung's logical result to the associated variable.

**Set (Latch) Coil**



```
—(S)—
```

- When the rung logic is true, forces the associated variable to `TRUE` and holds it there, even after the rung logic becomes false. The variable remains `TRUE` until explicitly reset elsewhere in the program.

**Reset (Unlatch) Coil**



```
—(R)—
```

- When the rung logic is true, forces the associated variable to `FALSE` and holds it there until explicitly set elsewhere.

**Key Points**

- Set/Reset coil pairs referencing the same variable are a standard pattern for implementing memory/latching behavior (e.g., a "Start/Stop" motor control circuit) and are functionally similar to an SR or RS flip-flop.
- When both a Set and Reset coil for the same variable could be true in the same scan, the outcome depends on program scan order and platform-specific priority rules (commonly, whichever coil is scanned later in the program takes precedence); this behavior should be verified against the target platform's documentation rather than assumed. [Inference — verify against vendor documentation]
- Multiple non-retentive coils referencing the same output variable, on separate rungs, is legal in most implementations but is generally discouraged as a coding practice, since the variable's final state depends on scan order and can obscure logic intent; some platforms flag this as a compile-time warning ("duplicate coil").

### Basic Rung Patterns

**Direct Pass-Through**



```
—| |———————————( )—
   Sensor        Output
```

`Output := Sensor`

**Inverted Logic**



```
—|/|———————————( )—
   Fault         Running
```

`Running := NOT Fault`

**AND Condition (Series)**



```
—| |——| |———————( )—
   StartPB  SafetyOK   MotorRun
```

`MotorRun := StartPB AND SafetyOK`

**OR Condition (Parallel Branch)**



```
—| |———————————( )—
   LocalStart
—| |———————————
   RemoteStart
```

`Output := LocalStart OR RemoteStart`

**Seal-In (Latching) Circuit — Classic Start/Stop**

A foundational ladder pattern combining series and parallel logic to create memory using only standard contacts and a single non-retentive coil (as opposed to Set/Reset coils):



```
—| |——|/|———————————( )—
  Start   Stop           Motor
—| |—————————————————
  Motor
   (seal-in contact, parallel with Start)
```

`Motor := (Start OR Motor) AND NOT Stop`

**Key Points**

- The "seal-in" or "holding" contact is a normally-open contact referencing the rung's own output coil, wired in parallel with the momentary Start contact. Once `Motor` becomes true, this contact keeps the rung true even after the operator releases the Start pushbutton.
- The Stop contact is wired as NC in the physical device but referenced as an NO contact in the logic if the field wiring uses a normally-closed pushbutton (common for fail-safe stop circuits) — the exact contact type used in the ladder depends on whether the field device is wired NO or NC and whether "pressed = energized" or "pressed = de-energized" convention is used. Always confirm field wiring convention before assigning contact type. [Inference — depends on physical device wiring]

### Execution Semantics Within the Scan Cycle

**Key Points**

- During the "read inputs" phase of the scan cycle, physical input states are copied into the input image table; contacts referencing physical inputs read from this snapshot, not directly from the physical terminal, ensuring logical consistency within a single scan.
- Contacts and coils are evaluated left-to-right, top-to-bottom, rung by rung; a coil's new value becomes immediately available to any contact referencing that same internal variable in a *later* rung within the same scan (this is the basis of multi-rung interlocking logic).
- Physical outputs are only updated during the "write outputs" phase, after all rungs have been scanned — a coil's value can change multiple conceptual times within logically dependent rungs, but only the final value at end-of-scan is written to the physical output.

### Diagram: Seal-In Circuit Logic Flow

```mermaid
flowchart LR
    A[Start Contact NO] --> C{OR}
    B[Motor Seal-in Contact NO] --> C
    C --> D{AND}
    E[Stop Contact NC] --> D
    D --> F((Motor Coil))
    F -.feedback.-> B
```

### Common Errors and Pitfalls

**Key Points**

- **Duplicate coil assignment**: Writing to the same output variable from more than one rung leads to scan-order-dependent, ambiguous final values.
- **Missing seal-in contact**: Omitting the holding contact in a latching circuit causes the output to de-energize as soon as the momentary Start input is released.
- **Contact/coil confusion**: Mistaking a coil (write) for a contact (read) reference, or vice versa, is a frequent error for those new to the paradigm coming from general-purpose programming languages, where an "output" assignment and a "condition read" are visually and syntactically distinct.
- **Incorrect NC/NO assumption on field devices**: Assuming a pushbutton's logical state without confirming physical wiring convention can invert intended safety behavior.

**Next Steps**

- Timers (TON, TOF, TONR) in Ladder Logic
- Counters (CTU, CTD, CTUD) in Ladder Logic
- Function Blocks called from Ladder rungs
- Comparison and Math instructions embedded in rung logic
- Structured Text (ST) equivalents of Ladder rung patterns
- PLC Scan Cycle and I/O Image Tables
- Interlocking and Safety Circuit Design Patterns