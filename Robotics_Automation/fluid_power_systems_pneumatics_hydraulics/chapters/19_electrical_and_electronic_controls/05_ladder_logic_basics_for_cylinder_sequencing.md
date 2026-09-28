## Ladder Logic Basics for Cylinder Sequencing

### Overview

Cylinder sequencing — controlling the order and timing of multiple hydraulic or pneumatic cylinder movements in a coordinated machine cycle — is one of the most common practical applications of PLC ladder logic in fluid power systems. This topic builds on general ladder logic and relay logic conventions to demonstrate the specific patterns used to sequence cylinder extend/retract operations based on limit switch or proximity sensor feedback, ensuring each step completes before the next begins.

### The Core Sequencing Problem

A typical multi-cylinder machine cycle requires that operations happen in a defined order, with each step's completion verified before the next step begins — for example: Cylinder A extends, and only once fully extended (confirmed by a limit switch), Cylinder B extends; once B is fully extended, both retract, or a further step proceeds. Implementing this in ladder logic requires representing "steps" in the sequence and controlling transitions between them based on sensor feedback rather than fixed timing alone (since fixed timing cannot reliably account for load variation, pressure fluctuation, or cycle-to-cycle variability in actual cylinder speed).

### Basic Building Blocks

**Input Contacts Representing Sensors**

Each limit switch, proximity sensor, or push-button is represented as a contact symbol (NO or NC, matching the physical sensor's normal state) on a ladder rung. A cylinder's "extended" limit switch, for example, is wired as an NO contact that closes (becomes true) when the piston reaches full extension.

**Output Coils Representing Solenoids and Internal Memory**

- **Physical output coils**: represent actual PLC output points wired to solenoid valve coils, directly energizing/de-energizing the valve
- **Internal (memory) coils**: not wired to any physical output, but used purely within the program logic to represent an internal state (e.g., "Step 2 active") that other rungs can reference as a contact — internal coils are essential for building multi-step sequences without excessive rung complexity

### Step-Based Sequencing Pattern

A widely used and robust pattern for cylinder sequencing uses one internal memory bit per sequence step, with each step latched on by the completion of the previous step and unlatched when the next step becomes active (or when the sequence resets).

**Example: Two-Cylinder Sequence (A Extends → B Extends → Both Retract → Reset)**

Sequence steps:

1. **Step 1**: Cycle start command energizes Solenoid A-Extend
2. **Step 2**: Once A is fully extended (sensed by limit switch A-Ext), Step 1 transitions to Step 2, energizing Solenoid B-Extend
3. **Step 3**: Once B is fully extended (sensed by limit switch B-Ext), Step 2 transitions to Step 3, energizing both Solenoid A-Retract and Solenoid B-Retract
4. **Reset**: Once both cylinders are fully retracted (sensed by limit switches A-Ret and B-Ret), the sequence resets to a ready state, awaiting the next cycle start command

```mermaid
flowchart TD
    A[Cycle Start button pressed] --> B[Step 1 latches: Solenoid A-Extend energized]
    B --> C{Limit switch A-Ext made?}
    C -->|No| B
    C -->|Yes| D[Step 1 unlatches, Step 2 latches: Solenoid B-Extend energized]
    D --> E{Limit switch B-Ext made?}
    E -->|No| D
    E -->|Yes| F[Step 2 unlatches, Step 3 latches: Solenoid A-Retract and B-Retract energized]
    F --> G{Both A-Ret and B-Ret limit switches made?}
    G -->|No| F
    G -->|Yes| H[Step 3 unlatches - sequence resets to ready state]
    H --> A
```

### Ladder Rung Representation of Step 1 to Step 2 Transition

A representative rung showing the Step 1-to-Step 2 transition logic:

```plaintext
Rung: Step 2 Latch
|--[Step1_Active]--[LS_A_Extended]--+--(Step2_Active)--|
|                                    |
|--[Step2_Active]---------------------+
(seal-in branch)
```

In this pattern, `Step1_Active` (an internal bit set when Step 1 begins) in series with `LS_A_Extended` (the limit switch contact) energizes `Step2_Active`. A seal-in branch using `Step2_Active`'s own contact keeps that step latched even after `Step1_Active` is subsequently turned off by the transition logic elsewhere in the program — this seal-in structure directly parallels the relay logic seal-in circuit pattern, implemented here in software rather than physical contacts.

**Step Unlatching**

Step 1 must be explicitly unlatched when Step 2 becomes active, typically done by wiring an NC contact of `Step2_Active` in series with the rung that latches `Step1_Active`, so that once Step 2 activates, Step 1's latch condition is broken. This prevents multiple steps from remaining simultaneously active in a linear sequence where only one step should be active at a time.

### Output Rungs Driven by Step State

Once step states are established, physical solenoid outputs are driven directly by the relevant step's internal bit:

```plaintext
Rung: Solenoid A-Extend Output
|--[Step1_Active]------------------------(Sol_A_Extend)--|

Rung: Solenoid B-Extend Output
|--[Step2_Active]------------------------(Sol_B_Extend)--|

Rung: Solenoid A-Retract and B-Retract Output
|--[Step3_Active]------------------------(Sol_A_Retract)--|
|--[Step3_Active]------------------------(Sol_B_Retract)--|
```

This separation — step logic determining *which step is active*, and separate output rungs mapping step state to physical solenoid outputs — is a common and maintainable ladder logic pattern, since it keeps sequencing logic and physical output mapping distinct and easier to troubleshoot independently.

### Incorporating Interlocks and Safety Conditions

Sequencing logic should incorporate interlock conditions (e.g., a guard door closed signal, an e-stop not active, or a mode-select switch in "auto" position) as additional series contacts on the step-latching rungs, ensuring the sequence cannot advance (or even begin) unless required safety and mode conditions are satisfied:

```plaintext
Rung: Step 1 Latch (with interlocks)
|--[Cycle_Start]--[Guard_Closed]--[EStop_Not_Active]--[Auto_Mode]--+--(Step1_Active)--|
|                                                                    |
|--[Step1_Active]------------------------------------------------------+
```

As with relay logic, safety-critical interlocks (particularly e-stop and guard circuits) are frequently still implemented as hardwired circuits independent of PLC software in addition to being referenced in the ladder program, rather than relying solely on software logic for the ultimate safety function. [Inference — this dual hardwired-plus-software-reference approach reflects common industrial safety practice, though exact requirements depend on the applicable machine safety standard and risk assessment for the specific application.]

### Timers in Sequencing (Supplementing Sensor-Based Transitions)

While sensor-confirmed transitions (limit switches confirming actual position) are generally preferred over pure time-based transitions for reliability, timers are still commonly used within a sequence for:

- **Dwell periods**: holding a step active for a defined duration (e.g., a clamp dwell before proceeding) even after position confirmation, to allow pressure to stabilize or a process to complete
- **Fault/timeout detection**: if a limit switch fails to make within an expected maximum time after a solenoid is energized, a timer-based timeout can trigger a fault condition/alarm rather than allowing the machine to hang indefinitely waiting for a sensor that may have failed or a cylinder that may be jammed

```plaintext
Rung: Step 1 Timeout Fault Detection
|--[Step1_Active]--[TON Timer, preset 5s]--[NOT LS_A_Extended]--(Fault_Alarm)--|
```

This pattern (a timer running while Step 1 is active, combined with a check that the expected limit switch has still not made after the timer expires) is a common and practical fault-detection technique layered on top of the primary sensor-based sequencing logic.

### Sequencing Logic Structure Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 320">
<text x="330" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Step-Based Cylinder Sequencing Structure (svg_diagram)</text>

<rect x="40" y="80" width="130" height="60" fill="#e8f4fc" stroke="#333" stroke-width="2" />
<text x="105" y="105" text-anchor="middle" font-size="11" fill="#333">Step 1</text>
<text x="105" y="120" text-anchor="middle" font-size="10" fill="#333">A-Extend</text>
<path d="M 170 110 L 230 110" stroke="#333" stroke-width="2" marker-end="url(#a1)" />
<text x="200" y="100" text-anchor="middle" font-size="9" fill="#333">A-Ext LS</text>
<rect x="230" y="80" width="130" height="60" fill="#f5eadd" stroke="#333" stroke-width="2" />
<text x="295" y="105" text-anchor="middle" font-size="11" fill="#333">Step 2</text>
<text x="295" y="120" text-anchor="middle" font-size="10" fill="#333">B-Extend</text>
<path d="M 360 110 L 420 110" stroke="#333" stroke-width="2" />
<text x="390" y="100" text-anchor="middle" font-size="9" fill="#333">B-Ext LS</text>
<rect x="420" y="80" width="140" height="60" fill="#f0e0e0" stroke="#333" stroke-width="2" />
<text x="490" y="105" text-anchor="middle" font-size="11" fill="#333">Step 3</text>
<text x="490" y="120" text-anchor="middle" font-size="10" fill="#333">Both Retract</text>

<path d="M 490 140 L 490 200 L 105 200 L 105 140" stroke="#1a6b34" stroke-width="2" fill="none" stroke-dasharray="4,3" />
<text x="300" y="215" text-anchor="middle" font-size="10" fill="#1a6b34">Both retracted → reset to Step 1 ready state</text>

<text x="330" y="270" text-anchor="middle" font-size="10" fill="#333">Each step: latched by prior step + sensor, unlatched by next step becoming active</text>

<text x="330" y="285" text-anchor="middle" font-size="10" fill="#333">Interlocks (guard, e-stop, mode) gate every step latch rung</text>

</svg>

### Common Sequencing Design Errors

- **Relying purely on timers instead of position feedback**: leads to unreliable sequencing under variable load, pressure, or temperature conditions that affect actual cylinder speed
- **Missing step unlatching logic**: can result in multiple steps' output rungs remaining simultaneously active when only one should be, potentially causing conflicting solenoid commands
- **No timeout/fault detection**: a sequence with no timeout protection can hang indefinitely if a limit switch fails or a cylinder becomes jammed, without any fault indication to the operator
- **Interlocks omitted from step transition logic**: safety or mode conditions checked only at cycle start but not maintained through the full sequence can allow a machine to continue an in-progress sequence even after a safety condition is lost partway through

### Key Points

- Cylinder sequencing in ladder logic is typically implemented using one internal memory bit per step, latched by the prior step plus sensor confirmation, and unlatched when the next step becomes active.
- Physical solenoid outputs are best driven from separate output rungs referencing step state, keeping sequencing logic and output mapping distinct for easier troubleshooting.
- Sensor-confirmed (limit switch/proximity) transitions are generally preferred over pure time-based transitions for sequencing reliability, though timers remain valuable for dwell periods and timeout/fault detection.
- Interlock conditions (guards, e-stops, mode selection) should be included in every step-latching rung, not just the initial cycle-start rung, to maintain safety throughout the sequence.

**Related Topics**

- Relay logic fundamentals (conceptual foundation for step latching/seal-in patterns)
- Introduction to PLC-based fluid power control (scan cycle and ladder logic overview)
- Sensors: pressure switches, limit switches, flow sensors (position feedback devices used in sequencing)
- Sequential Function Chart (SFC) as an alternative to ladder logic for explicitly step-based sequencing
- Fault diagnostics and alarm logic design in PLC programs