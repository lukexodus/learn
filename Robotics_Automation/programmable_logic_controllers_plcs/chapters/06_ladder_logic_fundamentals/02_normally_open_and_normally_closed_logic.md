## Normally Open and Normally Closed Logic

### Overview

Normally Open (NO) and Normally Closed (NC) are the two fundamental states used to describe both physical switching devices (pushbuttons, limit switches, relay contacts) and their corresponding contact instructions in Ladder Diagram programming. The terms describe the *default, unactuated* state of a device or the *default logical pass condition* of a programmed contact. Correctly distinguishing between the physical device convention and the programmed contact convention is one of the most fundamental — and most commonly mishandled — concepts in industrial control logic.

### Physical Device Conventions

**Normally Open (NO) Device**

A physical switch, pushbutton, or relay contact whose default (unactuated, de-energized) state is an open circuit — no current flows, no signal is present.

- Actuating the device (pressing, closing, energizing) closes the circuit and allows current/signal to flow.
- Example: a standard momentary "Start" pushbutton is typically wired NO — no signal reaches the PLC input until the operator presses it.

**Normally Closed (NC) Device**

A physical switch, pushbutton, or relay contact whose default (unactuated, de-energized) state is a closed circuit — current/signal flows continuously until the device is actuated.

- Actuating the device opens the circuit and interrupts the signal.
- Example: a standard "Stop" pushbutton and virtually all emergency-stop (E-stop) devices are wired NC as a safety practice — this is discussed further below.

### Programmed Contact Conventions

Within the ladder rung itself, contacts are logic symbols that read the Boolean state of a variable (typically a discrete input, but also internal memory bits or coil outputs) and determine whether logical power flows past that point.

**Normally Open Contact Instruction**



```
—| |—
```

- Evaluates as **true** (passes power) when the referenced variable is `1`/`TRUE`.
- Evaluates as **false** (blocks power) when the referenced variable is `0`/`FALSE`.
- This is the *direct* or *non-inverted* read of the variable.

**Normally Closed Contact Instruction**



```
—|/|—
```

- Evaluates as **true** (passes power) when the referenced variable is `0`/`FALSE`.
- Evaluates as **false** (blocks power) when the referenced variable is `1`/`TRUE`.
- This is the *inverted* read of the variable — logically equivalent to a `NOT` operation applied to that variable.

**Key Points**

- The programmed contact type (NO or NC instruction) is an independent choice from the physical device's wiring convention (NO or NC device). The programmer selects the contact instruction based on the *desired logical behavior*, given how the physical device is actually wired.
- A frequent point of confusion for newcomers: an NC-wired physical device (e.g., an E-stop) is read into the PLC's input image table as `TRUE` under normal, non-actuated conditions (because the closed circuit provides continuous 24V/signal to the input), and switches to `FALSE` when actuated (pressed) or when the wiring is broken/faulted.

### The Four Combinations

| Physical Device | Programmed Contact | Resulting Logical Behavior |
| --- | --- | --- |
| NO device | NO contact `—| |—` | Direct pass-through: input reads `TRUE` only while device is actuated |
| NO device | NC contact `—|/|—` | Inverted: input reads `TRUE` while device is *not* actuated, `FALSE` while actuated |
| NC device | NO contact `—| |—` | Input reads `TRUE` while device is unactuated (normal/healthy state); `FALSE` when actuated or wire breaks |
| NC device | NC contact `—|/|—` | Input reads `TRUE` only while device is actuated (inverted relative to normal healthy state) |

**Key Points**

- The "NC device + NO contact" combination is the standard convention for safety-critical stop circuits: the input is normally `TRUE` (healthy), and pressing the E-stop (or a broken wire, loss of power, or a severed cable) drives the input `FALSE`, allowing the same logic path used for a deliberate stop to also catch wiring faults.
- This wiring philosophy is referred to as a **fail-safe** design: any fault condition that could plausibly occur (wire break, connector failure, loss of 24V) produces the same effect as a deliberate stop command, rather than being indistinguishable from "all is well."

### Fail-Safe Design Rationale

**Key Points**

- If a Stop or E-stop circuit were instead wired NO (signal present only while pressed) and read by an NO contact, a broken wire would leave the PLC input permanently `FALSE` — logically indistinguishable from "Stop button not pressed" — meaning a cut cable could silently disable the safety function.
- With the NC-device/NO-contact convention, a broken wire drives the input `FALSE`, which is programmed to be interpreted the same way as "Stop is active," causing the controlled equipment to shut down or remain shut down — the safer failure mode.
- This principle extends to other safety devices: light curtains, door interlocks, and pull-cord switches are conventionally wired NC for the same reason.
- Standard non-safety pushbuttons (e.g., a simple Start button) are typically wired NO, since a wire break in a "permission to run" circuit failing to a de-energized/stopped state is inherently safe by default — the equipment simply cannot start, rather than starting unexpectedly.

### Practical Programming Examples

**Example 1 — Standard Motor Run Permission**



```
—| |——|/|———————————( )—
 StartPB   StopPB_Input      MotorRun
```

Given: `StartPB` is an NO device read by an NO contact (`TRUE` only when pressed); `StopPB_Input` is an NC device read by an NC contact.

Because `StopPB_Input` is `TRUE` under normal (unpressed) conditions, and the contact used is NC (`—|/|—`), the NC contact evaluates as passing power (logically `TRUE`) whenever `StopPB_Input` is `TRUE` — i.e., under normal, non-faulted, non-pressed conditions. Pressing Stop (or a wire fault) drives `StopPB_Input` to `FALSE`, causing the NC contact to block power.

`MotorRun := StartPB AND StopPB_Input` (where `StopPB_Input` is `TRUE` = healthy/not pressed)

**Example 2 — Fault Interlock**



```
—| |——|/|———————————( )—
 RunCmd    OverloadFault    MotorRun
```

`OverloadFault` is an internal Boolean set `TRUE` by protective logic (e.g., an overload relay or a calculated thermal model) when a fault condition is detected. Because the desired behavior is "run only when there is NO fault," the NC contact instruction is used regardless of any physical device wiring, since `OverloadFault` here is a software-derived Boolean, not a direct field device.

`MotorRun := RunCmd AND NOT OverloadFault`

**Key Points**

- When the referenced variable is an internal, software-computed Boolean (rather than a direct field input), the choice of NO vs. NC contact is governed purely by the desired Boolean expression (`AND`, `AND NOT`), independent of any physical wiring consideration.

### Diagram: Signal Flow for Fail-Safe Stop Circuit

```mermaid
flowchart TD
    A[NC E-Stop Device: Healthy = Closed = Signal Present] -->|24V present| B[PLC Input: TRUE]
    A2[NC E-Stop Device: Pressed or Wire Break] -->|No signal| B2[PLC Input: FALSE]
    B --> C[NO Contact in Rung: Passes Power]
    B2 --> C2[NO Contact in Rung: Blocks Power]
    C --> D[Equipment Permitted to Run]
    C2 --> D2[Equipment Stopped / Fault State]
```

### Common Errors and Pitfalls

**Key Points**

- **Wiring/logic mismatch**: Assigning an NO contact instruction to a device the programmer *assumes* is wired NO, without verifying actual field wiring, can invert safety behavior (e.g., treating a healthy `TRUE` E-stop signal as "not pressed = stop" instead of "healthy = run permitted").
- **Overlooking fail-safe philosophy on new safety points**: Wiring a newly added safety device as NO without justification breaks the fail-safe convention expected throughout the rest of a facility's control system.
- **Double negation confusion**: Using an NC contact on a variable that itself represents a negative condition (e.g., `NOT_Ready`) can produce logic that is technically correct but difficult to read; naming Boolean variables in their positive sense (e.g., `Ready` rather than `NotReady`) and using contact type to express negation, rather than negating variable names, generally improves readability. [Inference — style recommendation, not a functional requirement]

**Next Steps**

- Seal-In (Latching) Circuits and Start/Stop Logic
- Timers and Edge-Triggered Contacts in Ladder Logic
- Safety Relays and Category-Rated Safety Circuits
- Input Image Table and Scan Cycle Timing
- Fault Diagnostics Using Redundant NO/NC Contact Pairs