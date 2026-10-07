## Normally Open and Normally Closed Contacts

### Overview

In **Ladder Diagram (LD)**, a **contact** tests the state of a BOOL variable and decides whether "power flow" (the Boolean state carried along the rung) passes through it. Ladder Diagram is the IEC 61131-3 graphical language derived from electromechanical relay schematics. The two fundamental contact types are the **Normally Open (NO)** contact, which passes power flow when its variable is TRUE, and the **Normally Closed (NC)** contact, which passes power flow when its variable is FALSE.

The names come from relay hardware: a normally open relay contact is open (non-conducting) when the coil is de-energized, and a normally closed contact is closed (conducting) in that same resting state. In a PLC, the terms describe how the contact **evaluates a variable**, not the wiring of any physical device.

**Key Points**

- Contacts only read variables. They never modify the variable they reference.
- An NO contact is logically equivalent to the variable itself. An NC contact is equivalent to the negation of the variable.
- The contact type in the program and the wiring type of the field device are independent decisions, and confusing them is a leading cause of inverted logic.
- Symbols, tool behavior, and instruction names vary by vendor. Behavior and syntax may vary by product and version.

### Symbols and Definitions

| Contact | Common Symbol | IEC 61131-3 Name | Passes Power Flow When |
| --- | --- | --- | --- |
| Normally Open (NO) | `--[ ]--` | Normally open contact | Variable is TRUE |
| Normally Closed (NC) | `--[/]--` | Normally closed contact | Variable is FALSE |

Some vendors draw the NC contact differently, for example `--]/[--`, and instruction mnemonics differ (for example, "examine if closed" for NO and "examine if open" for NC in some Rockwell-style environments). [Unverified: exact symbols and mnemonics depend on the tool and version.]

### Truth Table and Boolean Expressions

| Variable | Incoming Power Flow | NO Contact Output | NC Contact Output |
| --- | --- | --- | --- |
| FALSE | FALSE | FALSE | FALSE |
| FALSE | TRUE | FALSE | TRUE |
| TRUE | FALSE | FALSE | FALSE |
| TRUE | TRUE | TRUE | FALSE |

With $Q_{in}$ as the incoming power flow and $V$ as the contact's variable:

$$Q_{out} = Q_{in} \land V \quad \text{(NO)}$$



$$Q_{out} = Q_{in} \land \lnot V \quad \text{(NC)}$$

Contacts in **series** form a logical AND, and contacts in **parallel** branches form a logical OR:

$$Out = (A \lor B) \land \lnot C$$

```plaintext
|---+---[ A ]---+---[/ C ]---------------( Out )----------|
|   |           |                                         |
|   +---[ B ]---+                                         |
```

The same expression in Structured Text:

```iecst
Out := (A OR B) AND NOT C;
```

### Evaluation Model

```mermaid
flowchart LR
    L[Left rail: TRUE] --> N1{NO contact: Var = TRUE?}
    N1 -- Yes --> N2{NC contact: Var = FALSE?}
    N1 -- No --> X1[Power flow FALSE]
    N2 -- Yes --> K[Coil receives TRUE]
    N2 -- No --> X2[Power flow FALSE]
```

Each contact reads its variable's value at the moment the rung is evaluated during the scan. Rungs are typically evaluated top to bottom and left to right, once per scan of the owning task. If the variable is a mapped physical input, the value usually comes from the **input image**, which is typically latched at the start of the scan. Inputs that change mid-scan are not seen until the next scan. [Unverified: some controllers offer immediate-input instructions or update I/O on separate schedules.]

**Key Points**

- A contact reading a variable written by a later rung sees the value from the previous scan.
- A contact reading a variable written by an earlier rung in the same scan sees the new value.

### Contact Type Versus Field Device Wiring

This distinction is the most important concept for NO and NC contacts.

| Item | Meaning |
| --- | --- |
| **Field device wiring** | Whether the physical switch is normally open or normally closed at rest, which determines the electrical state on the PLC input terminal |
| **Input variable state** | TRUE when the input terminal is energized, FALSE otherwise |
| **Ladder contact type** | Whether the logic tests for TRUE (NO) or FALSE (NC) on that variable |

The ladder contact must be chosen from the **variable state** the device produces, not from the device's name.

| Field Device | Wiring | Input State at Rest | Input State When Actuated | Ladder Contact to Detect "Actuated" | Ladder Contact to Detect "Not Actuated" |
| --- | --- | --- | --- | --- | --- |
| Start pushbutton | NO | FALSE | TRUE | NO | NC |
| Stop pushbutton | NC | TRUE | FALSE | NC | NO |
| Limit switch (closes at target) | NO | FALSE | TRUE | NO | NC |
| Overload relay (opens on trip) | NC | TRUE | FALSE | NC | NO |

```plaintext
Stop pushbutton wired NC (fail-safe):
  Unpressed  -> input TRUE
  Pressed    -> input FALSE
  Wire broken-> input FALSE (treated as a stop request)

To allow the motor to run only while Stop is NOT pressed:
  --[ Stop_PB ]--     (NO contact on the input variable)
```

This is why a stop circuit often appears as a normally open contact in ladder, even though the physical button is normally closed. Wiring stop and protective devices NC is conventional fail-safe practice, because a broken wire or lost supply then produces the same input state as a stop request.

### Worked Example 1: Start/Stop Seal-In Circuit

```iecst
VAR
    Start_PB  AT %IX0.0 : BOOL;   (* wired NO: TRUE when pressed *)
    Stop_PB   AT %IX0.1 : BOOL;   (* wired NC: TRUE when unpressed *)
    Overload  AT %IX0.2 : BOOL;   (* wired NC: TRUE when healthy *)
    Motor_Run AT %QX0.0 : BOOL;
END_VAR
```

```plaintext
|---+---[ Start_PB ]---+---[ Stop_PB ]---[ Overload ]---( Motor_Run )---|
|   |                  |                                                |
|   +---[ Motor_Run ]--+                                                |
```

$$Motor\_Run = (Start\_PB \lor Motor\_Run) \land Stop\_PB \land Overload$$

**Contact roles**

| Contact | Type | Reason |
| --- | --- | --- |
| `Start_PB` | NO | Passes when the NO button is pressed (TRUE) |
| `Motor_Run` (seal-in) | NO | Passes while the output is on, holding the rung |
| `Stop_PB` | NO on a variable that is TRUE when unpressed | Passes while the NC stop button is not pressed |
| `Overload` | NO on a variable that is TRUE when healthy | Passes while no overload trip exists |

**Output (scan-by-scan)**

| Scan | Start_PB | Stop_PB | Overload | Motor_Run | Explanation |
| --- | --- | --- | --- | --- | --- |
| 1 | FALSE | TRUE | TRUE | FALSE | Idle |
| 2 | TRUE | TRUE | TRUE | TRUE | Start pressed |
| 3 | FALSE | TRUE | TRUE | TRUE | Held by seal-in |
| 4 | FALSE | FALSE | TRUE | FALSE | Stop pressed, seal-in broken |
| 5 | FALSE | TRUE | TRUE | FALSE | Stays off until restarted |

### Worked Example 2: Using an NC Contact as a Software Interlock

An NC contact referencing another output blocks a rung when that output is on.

```plaintext
|---[ Fwd_PB ]---[/ Rev_Out ]---[ Stop_PB ]---( Fwd_Out )---|
|---[ Rev_PB ]---[/ Fwd_Out ]---[ Stop_PB ]---( Rev_Out )---|
```

$$Fwd\_Out = Fwd\_PB \land \lnot Rev\_Out \land Stop\_PB$$



$$Rev\_Out = Rev\_PB \land \lnot Fwd\_Out \land Stop\_PB$$

While `Rev_Out` is TRUE, the NC contact in the forward rung blocks power flow, and vice versa. Software interlocks prevent conflicting commands in logic only. Where simultaneous energization could damage equipment or endanger people, add hardware interlocks and use certified safety components, because software alone does not protect against a failed output or a welded contactor.

### Worked Example 3: Alarm With Fault Indication (NC as "Not Healthy")

```plaintext
|---[/ Pump_Fbk ]---[ Pump_Cmd ]---| TON        |---( No_Flow_Alarm )--|
|                                  | IN     Q   |                      |
|                          T#3s ---| PT     ET  |                      |
```

$$No\_Flow\_Alarm = TON\left(\lnot Pump\_Fbk \land Pump\_Cmd,\ 3\,s\right)$$

The NC contact on `Pump_Fbk` passes power when there is no feedback, and the NO contact on `Pump_Cmd` requires that the pump has been commanded to run. The alarm asserts only after the condition persists for 3 seconds. The timer's accuracy is bounded by the task cycle time.

### Equivalent Representations in Other Languages

| Ladder | Structured Text | Function Block Diagram |
| --- | --- | --- |
| `--[ A ]--` | `A` | `A` wired directly to an input pin |
| `--[/ A ]--` | `NOT A` | `A` through a `NOT` block |
| `[ A ]--[ B ]` series | `A AND B` | `AND` block |
| `[ A ]` parallel `[ B ]` | `A OR B` | `OR` block |

Instruction List uses `LD A`, `LDN A`, `AND A`, `ANDN A`, `OR A`, and `ORN A`, where the `N` suffix negates the operand. IL is deprecated in Edition 3 of IEC 61131-3.

```iecst
LD    Start_PB
OR    Motor_Run
AND   Stop_PB
AND   Overload
ST    Motor_Run
```

### Related Contact Variants

| Contact | Symbol | Passes Power When |
| --- | --- | --- |
| Positive transition-sensing (rising edge) | `--[P]--` | Variable changes FALSE to TRUE, for one scan |
| Negative transition-sensing (falling edge) | `--[N]--` | Variable changes TRUE to FALSE, for one scan |
| Comparison contact | `--[ A > B ]--` | The comparison is TRUE (tool dependent) |

Edge contacts hold a stored previous value per use, so each instance consumes its own memory and reusing one instance across unrelated logic causes interference. Some tools instead require `R_TRIG` and `F_TRIG` function blocks. Support varies by vendor.

### Selecting NO or NC: Decision Guide

```mermaid
flowchart TD
    A[Identify the variable state] --> B{Should the rung pass when the variable is TRUE?}
    B -- Yes --> C[Use an NO contact]
    B -- No --> D{Should the rung pass when the variable is FALSE?}
    D -- Yes --> E[Use an NC contact]
    D -- No --> F[Contact not needed for this condition]
```

**Procedure**

1. Determine what the variable equals in each real-world condition (for example, stop unpressed versus pressed).
2. Decide which state should allow the rung to proceed.
3. Use NO if that state is TRUE, and NC if that state is FALSE.
4. Verify against a truth table or a simulation before commissioning.

### Fail-Safe Considerations

| Consideration | Guidance |
| --- | --- |
| Stop and emergency stop devices | Wire NC so that wire breaks and lost supply are treated as stop requests |
| Overload and protective devices | Wire NC for the same reason |
| Start and permissive-to-run devices | Often wired NO, since an unintended closure is less hazardous than an unintended open |
| Safety functions | Use certified safety relays or safety PLCs with the applicable safety standards. Standard ladder logic alone is not a safety function |
| Input failure states | Consider what value an input takes on wiring or module failure, and design so that this value produces the safe state |

[Unverified: applicable regulations and required performance levels depend on the machine, region, and standards applied.]

### Diagnosing With Online Monitoring

Most tools animate contacts during online monitoring, highlighting those that pass power flow. Interpretation depends on the contact type.

| Contact | Highlighted (passing) Means |
| --- | --- |
| NO | Variable is TRUE |
| NC | Variable is FALSE |

A highlighted NC contact therefore means its variable is currently FALSE, which is a frequent source of confusion during troubleshooting. Always check the variable value itself, not only the highlight, when tracing a fault.

### Best Practices

- Choose contact types from the **variable state**, and document the wiring of each input in its name or comment.
- Name variables for their TRUE meaning where possible, for example `Stop_Healthy` or `Overload_Ok`, so that NO contacts read naturally.
- Wire stop, emergency stop, and protective devices NC, and use the resulting TRUE-when-healthy state in logic.
- Limit the number of inverted (NC) contacts in a single rung, since many negations make rungs hard to read.
- Avoid using the same output variable's contact both as a condition and as a seal-in without clear intent.
- Add a rung comment describing the condition that allows the rung to pass power.
- Keep hardware addressing at the top-level program and pass values into reusable function blocks.
- Confirm behavior by forcing or simulating inputs before commissioning, following the site's safety rules for forcing.

### Common Pitfalls

- Confusing the wiring type of a field device (NO or NC) with the contact type used in the logic.
- Using NO where NC is needed on an NC-wired stop, producing a stop button that has no effect or a motor that cannot start.
- Reading an animated NC contact as "closed means TRUE" rather than "highlighted means FALSE."
- Inverting logic when replacing a device with one of the opposite wiring type without updating the program.
- Assuming a contact sees a value written later in the same scan, when it actually sees the previous scan's value.
- Reusing an edge contact instance in more than one place.
- Depending on software interlocks alone for equipment or personnel protection.
- Assuming symbols, mnemonics, and edge or comparison contact behavior are identical across vendors.

**Conclusion**

Normally open and normally closed contacts are the basic conditional elements of Ladder Diagram. An NO contact passes power flow when its variable is TRUE, and an NC contact passes it when its variable is FALSE, which makes them equivalent to a plain variable and its negation in Boolean logic. The key skill is to select each contact from the state of the variable rather than from the physical device's wiring, using fail-safe NC wiring for stop and protective devices and naming variables for their TRUE meaning to keep logic readable and correct.

**Related Topics**

- Output coils: standard, negated, set, and reset
- Edge-detection contacts and R_TRIG/F_TRIG function blocks
- Seal-in (latching) circuits and set/reset dominance
- Interlocks and permissive design patterns
- Scan cycle, I/O image, and rung execution order
- Comparison and math instructions in ladder
- Fail-safe input wiring and safety-rated I/O
- Online monitoring and troubleshooting of ladder logic
- Timers and counters in ladder logic