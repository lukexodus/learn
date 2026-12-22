## Manual Override in SFC

### Overview

A **Sequential Function Chart (SFC)** is the IEC 61131-3 language that organizes a PLC program as steps, transitions, and actions. A **step** is a state that is either active or inactive. A **transition** is a Boolean condition that lets control pass from its preceding steps to its following steps. A transition is *enabled* when all its preceding steps are active, and it is *cleared* (fired) when it is enabled and its condition is `TRUE`. An **action** is the logic or output attached to a step through a qualifier such as `N` (non-stored), `S` (set), or `R` (reset).

Automatic sequencing is only part of a real machine. Operators need to **take control** for commissioning, maintenance, recovery from a jam, or operation when a sensor has failed. A **manual override** is any mechanism that lets a person bypass, suspend, force, or redirect the automatic evolution of the chart. Done well, it makes a machine recoverable. Done badly, it is a source of unsafe states, stuck charts, and outputs that disagree with the chart's marking.

This reference covers the override design space: mode selection, step-forcing, pause and hold, manual output control, interlock preservation, resynchronization, vendor-specific controls, and the common errors. It is a design reference for control logic. **Manual override is not a safety function.** Protection of people and equipment must be implemented with a safety-rated architecture (for example, safety relays or a safety PLC with e-stops and guard interlocks) and must not depend on SFC logic alone.

Behavior described as "implementation-dependent" or "vendor-dependent" may vary by PLC manufacturer, programming tool, and runtime version. Verify it against the documentation of the target controller.

---

### Override Categories

Manual intervention in an SFC falls into five categories. They differ in how much of the automatic sequence they keep.

| Category | What the operator does | Chart behavior | Typical use |
| --- | --- | --- | --- |
| **Mode selection (Auto / Manual)** | Switches the machine between automatic and manual operation | Chart is held at a defined step or reset while manual mode is active | Setup, maintenance, jogging |
| **Pause / Hold** | Freezes the sequence temporarily | Marking is preserved, transitions are blocked | Operator break, product check |
| **Step advance (single-step)** | Forces one transition to clear on command | Chart moves one step per command | Commissioning, debugging |
| **Step forcing / jump** | Moves the marking to a chosen step | Marking is replaced | Recovery after a fault |
| **Output override** | Drives outputs directly | Chart is bypassed for selected outputs | Jogging, valve testing |

(svg_diagram) The following drawing shows how an operator layer sits between the sequence logic and the physical outputs.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img" aria-labelledby="ovrTitle">
<title id="ovrTitle">Override Layer Between SFC and Outputs (svg_diagram)</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Override Layer Between SFC and Outputs (svg_diagram)</text>

<rect x="20" y="60" width="150" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="95" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Operator panel</text>
<text x="95" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Mode, Hold, Step, Jog</text>

<rect x="20" y="190" width="150" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="95" y="218" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">SFC sequence</text>
<text x="95" y="238" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Step flags (Step.X)</text>

<rect x="250" y="120" width="150" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<text x="325" y="148" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Mode and override</text>
<text x="325" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Select auto or manual</text>
<text x="325" y="186" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Apply permissives</text>

<rect x="480" y="120" width="140" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<text x="550" y="148" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Output stage</text>
<text x="550" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Interlocks always last</text>
<text x="550" y="186" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Physical outputs</text>

<line x1="170" y1="95" x2="248" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#oarr)" />
<line x1="170" y1="225" x2="248" y2="185" stroke="currentColor" stroke-width="2" marker-end="url(#oarr)" />
<line x1="400" y1="165" x2="478" y2="165" stroke="currentColor" stroke-width="2" marker-end="url(#oarr)" />
<line x1="250" y1="190" x2="172" y2="215" stroke="currentColor" stroke-width="1" stroke-dasharray="4,3" marker-end="url(#oarr)" />
<text x="180" y="300" font-family="sans-serif" font-size="11" fill="currentColor">Dashed line: mode logic can hold or reset the chart. Interlocks act on every output in every mode.</text>
</svg>

The key architectural point is that **interlocks sit after the override layer**. A manual command can select which signal drives an output, but it cannot remove the interlock that protects that output.

---

### Operating Mode Selection

#### Auto and Manual Modes

The most common design separates the machine into two modes:

- **Automatic mode.** The SFC runs normally. Outputs are driven by the step actions.
- **Manual mode.** The SFC is held at a safe step or reset, and outputs are driven by operator commands through the output stage.

Possible additional modes are **semi-automatic** (one cycle per command), **maintenance**, and **homing**.

#### Mode Interlocking

Mode changes are a hazard point, because the marking and the physical state may disagree at the moment of change. Common safeguards:

| Rule | Reason |
| --- | --- |
| Allow a switch to manual at any time, but stop the sequence outputs immediately | Operator must be able to intervene |
| Allow a switch to automatic only from a defined state (for example, machine at home, no fault) | Avoids resuming from an inconsistent state |
| Require the operator to acknowledge a mode change on the panel | Avoids accidental changes |
| Use a keyed or access-controlled selector for maintenance mode | Limits who can bypass sequence logic |
| Latch the mode request and apply it only at a defined point of the scan | Avoids the mode flickering during evolution |

#### Mode Selection as a Transition Condition

The simplest integration is to add the mode to the transition conditions. Each transition combines the process condition with the permissive `Auto_Mode`:

$$C_t' = C_t \wedge \text{Auto\_Mode} \wedge \neg\,\text{Hold}$$

When `Auto_Mode` goes `FALSE`, no transition can clear, so the chart freezes in its current marking. Step actions continue, however, unless they are also gated. This is the basis of the **Hold** pattern described later.

---

### Pattern 1: Mode Reset to the Initial Step

The chart is forced back to the initial step whenever manual mode is selected. This gives a clean, safe starting point for manual operation, and the sequence restarts from the beginning on return to automatic.

Each step has an exit transition to the initial step when the mode is manual:

```iecst
TRANSITION T_AbortFill  FROM Fill  TO Idle := NOT Auto_Mode; END_TRANSITION
TRANSITION T_AbortHeat  FROM Heat  TO Idle := NOT Auto_Mode; END_TRANSITION
TRANSITION T_AbortDrain FROM Drain TO Idle := NOT Auto_Mode; END_TRANSITION
```

With many steps, drawing an abort transition for each one clutters the chart. Many tools provide a control flag that forces the initial step instead:

| Platform | Typical mechanism | Notes |
| --- | --- | --- |
| CODESYS / TwinCAT 3 | `SFCInit` flag | Forces the chart to the initial step and holds it while the flag is `TRUE`. `SFCReset` restarts and continues. Verify exact semantics for the target version |
| Siemens S7-GRAPH | `INIT_SQ` parameter | Returns the sequencer to its initial step |
| Rockwell Studio 5000 (Logix) | SFC reset instruction | Resets the chart. Check the restart options for the controller version |

```iecst
// Hold the chart at its initial step whenever manual mode is selected
SFCInit := NOT Auto_Mode;
```

**Consequences to design for:**

- Stored actions (`S` qualifier) may keep outputs on after the chart is forced to the initial step, if the initial step does not reset them. Always reset stored outputs in the initial step, or use `N` actions.
- A forced reset does **not** bring the physical process home. A cylinder may be mid-stroke and a tank half full. The restart logic must check the physical state before allowing automatic mode again.

---

### Pattern 2: Hold (Pause) Without Losing the Marking

Hold freezes the sequence at its current step, so that it can resume exactly where it stopped.

#### Transition-Blocking Hold

Add `NOT Hold` to every transition condition. The chart stops evolving, and the marking is preserved:

```iecst
TRANSITION T2 FROM Fill TO Heat := Level_High AND NOT Hold; END_TRANSITION
```

Because step actions with an `N` qualifier keep running while the step is active, the **outputs also continue**. If the hold must stop the process (for example, stop the conveyor motor), gate the outputs as well:

```iecst
Motor := Run.X AND NOT Hold;
```

#### Runtime Pause Flag

Some runtimes offer a built-in pause flag that freezes evolution without editing every transition:

| Platform | Typical mechanism | Notes |
| --- | --- | --- |
| CODESYS / TwinCAT 3 | `SFCPause` flag | Pauses the chart, and step timers behave according to the tool's documentation. Verify per version |
| Others | Vendor-specific | Check whether pause stops step timers |

#### Timer Behavior During Hold

The step timer `StepName.T` measures time since activation. During a hold, the step stays active, so the timer **keeps counting** unless the runtime pauses it. A timeout transition that reads `Fill.T >= T#30s` can therefore fire as soon as the hold is released, even though the process itself was stopped.

[Inference] Whether a runtime pause flag also freezes step timers varies by tool. For portable behavior, use a **hold-aware timer**: a separate `TON` timer that runs only while the step is active and the hold is not set.

```iecst
VAR
    FillTimer : TON;
END_VAR

FillTimer(IN := Fill.X AND NOT Hold, PT := T#30s);

TRANSITION T_FillTimeout FROM Fill TO Fill_Fault :=
    FillTimer.Q AND NOT Level_High; END_TRANSITION
```

Here `FillTimer` loses its elapsed time whenever `IN` goes `FALSE`, so a hold restarts the timeout. If the elapsed time should be preserved across the hold instead, use a retentive timer (`RTO` in some tools) or accumulate time with a counter. Both approaches are valid, so choose the one that fits the process, and document it.

---

### Pattern 3: Single-Step (Step-by-Step) Mode

Single-step mode advances the chart by one transition per operator command. It is mainly used for commissioning and debugging.

```iecst
VAR
    Step_Cmd_Edge : R_TRIG;
    Step_Permit   : BOOL;
END_VAR

Step_Cmd_Edge(CLK := Step_PB);

// Permit is set by a rising edge and cleared once the chart advances
IF Step_Cmd_Edge.Q THEN
    Step_Permit := TRUE;
END_IF;
```

Each transition then combines its process condition with the mode:

$$C_t' = C_t \wedge \big(\text{Auto\_Mode} \vee (\text{Single\_Step\_Mode} \wedge \text{Step\_Permit})\big)$$

The permit must be cleared **after one evolution**. A practical method is to clear it on the rising edge of any step flag, or when the marking changes. If it is not cleared, the chart runs through several steps in a row.

A variation, often called **forced transition**, ignores the process condition and clears the transition on command. This is a powerful and dangerous tool. It is appropriate only during commissioning, with the equipment in a safe condition and with the interlocks still active.

---

### Pattern 4: Step Forcing and Recovery

After a fault, a stop, or a power loss, the marking may not match the physical state. The operator may need to **choose the step** from which the sequence continues.

#### Recovery by Re-Entry Transitions

Provide an explicit recovery path rather than editing the marking directly. For each recoverable step, add a transition from a **recovery step** whose condition is a restart command with that step selected:

```iecst
TRANSITION T_RecFill  FROM Recover TO Fill  := Restart_PB AND (Resume_Select = 1) AND Fill_Permissive;  END_TRANSITION
TRANSITION T_RecHeat  FROM Recover TO Heat  := Restart_PB AND (Resume_Select = 2) AND Heat_Permissive;  END_TRANSITION
TRANSITION T_RecDrain FROM Recover TO Drain := Restart_PB AND (Resume_Select = 3) AND Drain_Permissive; END_TRANSITION
```

This is an alternative divergence. The conditions are mutually exclusive because `Resume_Select` takes one value at a time. A `*_Permissive` term confirms the physical state is compatible with that step. For example, `Drain_Permissive` can require that the tank level is above its low limit.

#### Direct Step Forcing

Some tools allow the engineer or operator to set a step active through an online or debug function. Treat this as an engineering facility, not an operator function. Forcing steps in a parallel structure is particularly hazardous, because all branches must hold a consistent marking. A forced marking that activates only part of a parallel structure can leave the convergence transition permanently disabled.

[Inference] Direct step forcing from an HMI is usually not offered as a standard feature. Where a tool exposes it, the exact behavior, such as whether it deactivates other steps first, varies by tool.

---

### Pattern 5: Manual Output Control

In manual mode, the operator drives actuators directly. The standard approach is a **multiplexer per output**: a mode-dependent selection between the automatic source (from the SFC) and the manual source (from the panel).

```iecst
// Automatic command from SFC step flags
Pump_Auto := Fill.X OR Drain.X;

// Per-output selection
IF Auto_Mode THEN
    Pump_Cmd := Pump_Auto;
ELSE
    Pump_Cmd := Pump_Manual;
END_IF;

// Interlocks always applied last, in every mode
Pump_Out := Pump_Cmd AND NOT Pump_Overload AND NOT E_Stop_Active AND NOT Dry_Run_Protect;
```

Key design rules:

| Rule | Reason |
| --- | --- |
| Apply interlocks **after** the auto/manual selection | A manual command must never defeat a protective interlock |
| Use **momentary** (hold-to-run) commands for jogging | Releasing the button stops the motion |
| Keep the manual command variables separate from the SFC step flags | Avoids two sources writing one output |
| Write each physical output in **one place only** | Prevents the last-writer-wins race |
| Show the current mode and any forced outputs on the HMI | Operator awareness |

#### The Two-Writers Problem

An SFC action that writes `Pump := TRUE` and a manual routine that writes `Pump := manual_cmd` fight for the same variable. The value that remains is the one written last in the scan, and that order is implementation-dependent. Avoid this by routing every output through a single output stage, and by driving it from step flags (`Step.X`) rather than writing it from action bodies.

#### Stored Actions in Manual Mode

An output set by an `S` action stays on until a reset. If the operator takes over while that output is on, the output remains on until manual logic overrides it. The output stage in the example above handles this, because in manual mode `Pump_Cmd` comes from `Pump_Manual`, regardless of the stored state. Make sure the stored flag is also cleared when returning to automatic mode, so the output does not jump on unexpectedly.

---

### Resynchronization When Returning to Automatic

The hardest part of a manual override is **handing control back**. Before returning to automatic, the chart's marking and the physical process must agree.

| Strategy | Description | Typical use |
| --- | --- | --- |
| **Return to home** | Operator or a homing routine moves the machine to its home position. The chart is reset to the initial step | Most machines |
| **Resume from selected step** | Operator selects the step, and permissives verify the physical state matches | Long batch processes |
| **Automatic recovery sequence** | A dedicated recovery chart checks sensors and drives actuators to a known state, then hands over to the main chart | Complex machines |
| **Restart from the beginning** | Discard the partial product and begin a new cycle | When material can be scrapped |

A switch to automatic should be accepted only when:

1. No fault is active.
2. All required position and level sensors report a state compatible with the target step.
3. Manual commands are inactive (all manual command variables are `FALSE`).
4. The operator has acknowledged the mode change.

$$\text{Auto\_Request\_Accepted} = \text{Auto\_Select} \wedge \neg\,\text{Fault} \wedge \text{Home\_OK} \wedge \neg\,\text{Any\_Manual\_Cmd} \wedge \text{Ack}$$

(Mermaid) The following diagram shows a mode-handling chart with a manual step, a homing step, and a guarded return to automatic.

```mermaid
flowchart TD
    S0[["S0 Idle (initial step)"]]
    S1["S1 Auto_Run - sequence outputs"]
    S2["S2 Hold - outputs stopped"]
    S3["S3 Manual - operator drives outputs"]
    S4["S4 Homing - move to known state"]

    S0 -->|"T1: Start_PB AND Auto_Mode AND Home_OK"| S1
    S1 -->|"T2: Hold_PB"| S2
    S2 -->|"T3: Resume_PB AND Auto_Mode"| S1
    S1 -->|"T4: NOT Auto_Mode"| S3
    S2 -->|"T5: NOT Auto_Mode"| S3
    S0 -->|"T6: NOT Auto_Mode"| S3
    S3 -->|"T7: Auto_Mode AND NOT Fault AND Ack_PB"| S4
    S4 -->|"T8: Home_OK"| S0
    S1 -->|"T9: Cycle_Done"| S0
```

In this design, manual mode is itself a step. The sequence logic for the actual process lives in a separate chart or in the actions of `Auto_Run`, and the output stage reads `Manual.X` to select the manual command source.

---

### Fault Handling and Override

Faults and overrides interact. A few rules keep them consistent:

- A **fault has higher priority than a manual override** for protective actions. A fault may stop an output even in manual mode, because the interlock stage acts in every mode.
- A fault should **not** automatically reset the chart in a way that hides its cause. Hold the chart in a fault step, record which step was active when the fault occurred, and let the operator recover through the defined path.
- Record the **last active step** at the moment of the fault. For example, a monitoring routine can latch the step number whenever a fault rises, to support the resume-from-step strategy.
- **Acknowledge before restart.** A fault that is still present must block the return to automatic.
- Log mode changes and forced actions with a timestamp. This supports troubleshooting and accountability.

---

### Safety and Security Considerations

- **Manual override is not a safety function.** The e-stop, guard door, light curtain, and similar protections must act through a safety-rated path that does not depend on the SFC or on the standard PLC program. This reference describes functional control logic only.
- **Do not let an override remove an interlock.** Manual commands select a source. They do not disable protective conditions.
- **Restrict access.** Maintenance and force functions should require authorization, such as a keyswitch or a login level on the HMI.
- **Avoid permanent bypasses.** Any bypass that disables a sensor or interlock should be time-limited, visible on the HMI, logged, and cleared automatically on mode change or restart.
- **Prefer hold-to-run** for any manual motion that could injure someone or damage equipment.
- **Make the active mode obvious.** A lamp, banner, or beacon showing that the machine is in manual or maintenance mode reduces unexpected motion.
- **Review against applicable standards.** Machinery safety standards (such as ISO 13849, IEC 62061, and IEC 60204-1) and local regulations govern how mode selection and manual operation must be designed for hazardous machinery. Consult them and a qualified safety engineer for the specific machine.

---

### Examples

**Example: Tank Sequence with Auto, Manual, and Hold**

A tank fills and drains. The operator can pause the sequence, switch to manual jogging, and return to automatic only when the tank is in a known state.

```iecst
PROGRAM TankControl
  VAR_INPUT
    Auto_Select    : BOOL;     // keyswitch: TRUE = auto, FALSE = manual
    Start_PB       : BOOL;
    Hold_PB        : BOOL;     // latched hold request from the HMI
    Ack_PB         : BOOL;
    Level_High     : BOOL;
    Level_Low      : BOOL;
    Fault_Active   : BOOL;
    Man_Inlet_PB   : BOOL;     // hold-to-run
    Man_Drain_PB   : BOOL;     // hold-to-run
  END_VAR
  VAR_OUTPUT
    Inlet_Valve    : BOOL;
    Drain_Valve    : BOOL;
    Manual_Lamp    : BOOL;
  END_VAR
  VAR
    Inlet_Auto     : BOOL;
    Drain_Auto     : BOOL;
    Inlet_Cmd      : BOOL;
    Drain_Cmd      : BOOL;
    Fill_Timer     : TON;
  END_VAR

  // ---------- SFC ----------
  INITIAL_STEP Idle:    END_STEP
  STEP Fill:            END_STEP
  STEP Drain:           END_STEP
  STEP Fill_Fault:      END_STEP
  STEP Manual:          END_STEP
  STEP Resync:          END_STEP

  TRANSITION T1  FROM Idle  TO Fill   := Start_PB AND Auto_Select AND Level_Low AND NOT Fault_Active; END_TRANSITION
  TRANSITION T2  FROM Fill  TO Drain  := Level_High AND NOT Hold_PB;                                  END_TRANSITION
  TRANSITION T3  FROM Drain TO Idle   := Level_Low  AND NOT Hold_PB;                                  END_TRANSITION

  // Hold-aware timeout (timer stops while Hold_PB is set)
  TRANSITION T4  FROM Fill  TO Fill_Fault := Fill_Timer.Q AND NOT Level_High;                         END_TRANSITION
  TRANSITION T5  FROM Fill_Fault TO Idle  := Ack_PB AND NOT Fault_Active;                             END_TRANSITION

  // Mode change to manual from any running step
  TRANSITION T6A FROM Idle       TO Manual := NOT Auto_Select; END_TRANSITION
  TRANSITION T6B FROM Fill       TO Manual := NOT Auto_Select; END_TRANSITION
  TRANSITION T6C FROM Drain      TO Manual := NOT Auto_Select; END_TRANSITION
  TRANSITION T6D FROM Fill_Fault TO Manual := NOT Auto_Select; END_TRANSITION

  // Guarded return to automatic through a resync step
  TRANSITION T7  FROM Manual TO Resync := Auto_Select AND NOT Man_Inlet_PB AND NOT Man_Drain_PB AND Ack_PB; END_TRANSITION
  TRANSITION T8  FROM Resync TO Idle   := Level_Low AND NOT Fault_Active;                                   END_TRANSITION

  // ---------- Timer, outside the SFC ----------
  Fill_Timer(IN := Fill.X AND NOT Hold_PB, PT := T#30s);

  // ---------- Automatic commands from step flags ----------
  Inlet_Auto := Fill.X  AND NOT Hold_PB;
  Drain_Auto := Drain.X AND NOT Hold_PB;

  // ---------- Output stage: select source ----------
  IF Manual.X THEN
      Inlet_Cmd := Man_Inlet_PB;
      Drain_Cmd := Man_Drain_PB;
  ELSE
      Inlet_Cmd := Inlet_Auto;
      Drain_Cmd := Drain_Auto;
  END_IF;

  // ---------- Output stage: interlocks last, in every mode ----------
  Inlet_Valve := Inlet_Cmd AND NOT Level_High AND NOT Fault_Active;
  Drain_Valve := Drain_Cmd AND NOT Level_Low  AND NOT Fault_Active;
  Manual_Lamp := Manual.X;
END_PROGRAM
```

Notes on the design:

- Outputs are written **once**, in the output stage, from step flags and manual command variables. No step has an action that writes a physical output.
- Interlocks (`NOT Level_High` on the inlet, `NOT Level_Low` on the drain, `NOT Fault_Active` on both) apply in both modes. A jog command cannot overfill the tank.
- `Fill_Timer` runs only while `Fill.X` is `TRUE` and no hold is active, so a hold restarts the timeout. Alternatively, an accumulating timer can preserve elapsed time. Choose per process requirements.
- `T2` and `T3` use `NOT Hold_PB`, so the sequence waits, while the output stage also stops the valves.
- `Resync` verifies that the tank is at its low level before returning to `Idle`, and `T7` requires both jog buttons to be released and an operator acknowledgment.
- The transitions `T6A` to `T6D` form a manual-mode abort from every step. On tools with an `SFCInit`-style flag, a single flag can replace them.
- The textual SFC syntax shown here varies by tool, and many tools offer only the graphical editor. Treat the code as a structural illustration.

**Example: Single-Step Commissioning Mode**

A machine can be advanced one step at a time, with process conditions still required unless the engineer explicitly forces them.

```iecst
VAR
    StepEdge     : R_TRIG;
    Step_Permit  : BOOL;
    Marking_Now  : INT;
    Marking_Prev : INT;
END_VAR

StepEdge(CLK := Single_Step_PB);

Marking_Now := (BOOL_TO_INT(Idle.X) * 1) + (BOOL_TO_INT(Fill.X) * 2) + (BOOL_TO_INT(Drain.X) * 4);

IF StepEdge.Q THEN
    Step_Permit := TRUE;
END_IF;

// Clear the permit once the marking has changed
IF Marking_Now <> Marking_Prev THEN
    Step_Permit := FALSE;
END_IF;
Marking_Prev := Marking_Now;

// Each transition uses a common enable
Run_Enable := Auto_Mode OR (Single_Step_Mode AND Step_Permit);

TRANSITION T2 FROM Fill TO Drain := Level_High AND Run_Enable; END_TRANSITION
```

**Output**

Scan-by-scan trace of the tank example with a hold and a manual takeover. This assumes a runtime that clears at most one transition per path per scan. `Fill.T` is shown for reference, and the hold-aware `Fill_Timer` is the one used for the timeout.

| Scan | Event / inputs | Active step | `Inlet_Valve` | `Fill_Timer` | Comment |
| --- | --- | --- | --- | --- | --- |
| 0 | Initialization, `Auto_Select = 1` | `Idle` | 0 | idle | Initial step active |
| 1 | `Start_PB = 1`, `Level_Low = 1` | `Fill` | 1 | starts | T1 cleared, inlet opens |
| 2 | none | `Fill` | 1 | counting | Normal filling |
| 50 | `Hold_PB = 1` | `Fill` | 0 | reset (`IN` is `FALSE`) | Output gated off, timeout restarts, T2 blocked |
| 80 | `Hold_PB = 0` | `Fill` | 1 | restarts from 0 | Filling resumes with a full timeout |
| 120 | `Auto_Select = 0` | `Manual` | 0 | idle | T6B cleared, auto source ignored |
| 130 | `Man_Inlet_PB = 1`, `Level_High = 0` | `Manual` | 1 | idle | Jogging, interlocks still apply |
| 140 | `Man_Inlet_PB = 1`, `Level_High = 1` | `Manual` | 0 | idle | Overfill interlock closes the valve despite the jog command |
| 150 | `Auto_Select = 1`, `Ack_PB = 1`, jog released | `Resync` | 0 | idle | T7 cleared, waiting for a safe state |
| 160 | `Level_Low = 1` | `Idle` | 0 | idle | T8 cleared, automatic operation is available again |

---

### Vendor Implementations

Names and behavior are version-dependent, so confirm them in the vendor documentation.

| Platform | Whole-chart control | Typical override facilities | Notes |
| --- | --- | --- | --- |
| IEC 61131-3 (standard) | None defined for override | Transition conditions, step flags, qualifiers | The standard leaves mode and override handling to the program |
| CODESYS / TwinCAT 3 | `SFCInit`, `SFCReset`, `SFCPause`, `SFCError`, `SFCQuit` | Forced reset, pause, error handling | Also offers step-by-step online debugging. Verify behavior of timers during pause |
| Rockwell Studio 5000 (Logix) | SFC reset, pause, and restart instructions and chart options | Restart position and step control | Verify the controller version for the available options |
| Siemens S7-GRAPH | `INIT_SQ`, `ACK_EF`, `SW_AUTO`, `SW_MAN`, `SW_TAP`, `SW_TOP` and related parameters | Built-in operating modes (automatic, manual, step-by-step) with per-step supervision and interlock | The block provides its own mode handling, so the mode logic is largely configuration rather than custom code. Confirm parameter names and semantics in the manual |
| GRAFCET (IEC 60848) | Forcing orders (`FORCE`, `INIT`, `FREEZE`) | Specification language that defines forcing and freezing formally | A formal reference for the concepts used in this topic |

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Output stays on after switching to manual | Stored (`S`) action never reset, and no output stage | Route outputs through one output stage, and reset stored actions in the initial or manual step |
| Output jumps on when returning to automatic | Chart resumed in a step whose action output was already latched | Clear stored actions on mode change, and resynchronize before enabling auto |
| Timeout fires immediately after a hold | Step timer kept counting during the hold | Use a hold-aware `TON`, or confirm that the runtime pause freezes step timers |
| Jog command overrides an interlock | Interlock applied before the mode selection | Apply interlocks last, in every mode |
| Output flickers between two values | Both the SFC action and the manual routine write the same variable | Write each output in a single place |
| Chart skips several steps in single-step mode | Step permit not cleared after one evolution | Clear the permit when the marking changes |
| Parallel convergence never fires after recovery | Marking forced into only part of the parallel structure | Re-enter through the parallel divergence, or reset to the initial step |
| Chart cannot leave manual mode | Resync condition never true, or an acknowledgment is missing | Check sensor inputs, and show the missing permissive on the HMI |
| Machine starts unexpectedly when switching to auto | Start request still held, or level-sensitive start condition | Use a rising-edge start, and require release of start before resync |
| Mode flickers during evolution | Selector read at different points of the scan | Latch the mode once per scan |
| Fault disappears after a mode change | Fault latch cleared by the reset to the initial step | Keep fault latches outside the SFC, and clear them only by acknowledgment |
| Behavior differs on a different PLC | Different pause, reset, or timer semantics | Use portable constructs (transition gating, `TON`) and document the target runtime's behavior |

---

### Best Practices

1. Define a **single, explicit mode model** (for example auto, manual, hold, homing) and implement it as a mode chart or a clearly labeled block.
2. Drive **each physical output from one place**, using step flags and a mode selector, rather than writing outputs from many actions.
3. Apply **interlocks last**, in every mode, so no override can defeat them.
4. Use **hold-to-run** commands for manual motion.
5. Provide a **hold-aware timer** for every timeout that must not expire while the sequence is paused.
6. Require a **resynchronization step** with sensor-based permissives before returning to automatic.
7. Reset stored actions in the initial step and on mode changes.
8. Never allow a manual command to enter a parallel structure partially. Recover through the initial step or through the divergence.
9. Keep fault latches and logs outside the chart, so they survive resets.
10. Show the **active mode, hold state, and forced outputs** on the HMI, with an obvious indicator for manual or maintenance mode.
11. Protect maintenance and force functions with an access control mechanism, and time-limit any bypass.
12. Do not use SFC override logic as a safety function. Implement protective functions in a safety-rated system, and review the design against applicable machinery safety standards.
13. Test every mode transition, including switching modes in the middle of every step and during a fault.
14. Document the target runtime's behavior for pause, reset, step timers, and stored actions.

---

**Key Points**

- A **manual override** is any mechanism that lets an operator suspend, redirect, or bypass the automatic evolution of the chart. The main categories are mode selection, hold, single-step, step forcing, and output override.
- Gating transitions with a mode and hold permissive freezes the chart but does **not** stop `N` action outputs, so outputs must be gated too.
- Reset-to-initial-step is the simplest and safest takeover. Most tools offer a control flag for it, such as `SFCInit` or `INIT_SQ`.
- Step timers keep counting during a hold unless the runtime pauses them, so use a hold-aware `TON` for timeouts that must not expire during a pause.
- Route every output through one output stage, select the source by mode, and apply **interlocks last**, in every mode.
- Returning to automatic needs a **resynchronization** step that checks sensors, faults, and operator acknowledgment, because the marking and the process may disagree after manual operation.
- Never force a marking into part of a parallel structure, since the convergence would never fire.
- Manual override is not a safety function. Protection of people and equipment belongs in a safety-rated architecture.

**Conclusion**

Manual override turns a rigid automatic sequence into a machine that can be commissioned, maintained, and recovered. The core ideas are simple: a clear mode model, a single output stage that selects between automatic and manual sources, interlocks that act on every output in every mode, and a guarded return to automatic that checks the physical state before handing control back to the chart. Details such as how timers behave during a hold, how stored actions are cleared, and how the marking is recovered after a fault are where designs succeed or fail, and many of them are implementation-dependent, so they must be tested and documented for the target controller. Overrides complement, and never replace, a properly designed safety system.

**Related Topics**

- Initial Step and Execution Rules
- Alternative and Parallel Branches
- Jumps and Loops
- Step Timers and Step Flags
- Actions, Action Blocks, and Qualifiers
- SFC Control Flags (`SFCInit`, `SFCReset`, `SFCPause`)
- Fault Handling, Abort, and Reset in SFC
- Timeouts and Watchdog Patterns in SFC
- Operating Modes and Mode Management in PLC Programs
- HMI Design for Manual and Maintenance Operation
- Machine Safety Functions and Safety PLC Fundamentals