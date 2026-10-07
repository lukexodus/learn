## Start-Stop, Jog, and Forward-Reverse Control Circuits


**Start-stop**, **jog**, and **forward-reverse** circuits are the three foundational patterns of motor control. A start-stop circuit uses a momentary start button and a momentary stop button, with a **seal-in (holding) contact** that keeps the motor running after the start button is released. A jog circuit runs the motor only while a button is held, without sealing in. A forward-reverse circuit reverses rotation by swapping two supply phases through two contactors that must never close together. Each pattern exists in a hardwired relay form and in a PLC form, and every PLC implementation should preserve the safety properties of the hardwired original.

### Role in a PLC System

In a PLC-based design, pushbuttons and selector switches are inputs, the contactor coils are outputs, and the seal-in, interlock, and jog logic live in the program. The overload contact, emergency stop, and contactor feedback are still wired so that protection works independently of the program.

```mermaid
flowchart LR
    A[Start / Stop / Jog / Fwd / Rev Pushbuttons] --> B[PLC Inputs]
    C[Overload Contact, E-Stop, Contactor Feedback] --> B
    B --> D[PLC Program: Seal-in, Interlocks, Jog Logic]
    D --> E[PLC Outputs]
    E --> F[Contactor Coils: Forward / Reverse]
    F --> G[Three-Phase Motor]
    F --> H[Auxiliary Contacts]
    H --> B
```

### Control Devices and Their Contact Conventions

| Device | Typical Contact | Reason |
| --- | --- | --- |
| Stop pushbutton | Normally closed (NC) | A broken wire or pressed button opens the circuit and stops the motor (fail-safe) |
| Start pushbutton | Normally open (NO) | Closes momentarily to start |
| Jog pushbutton | NO | Runs only while pressed |
| Emergency stop | NC, latching, positive-opening | Removes power reliably; should be hardwired into the safety chain |
| Overload relay contact | NC | Opens on trip or wire break |
| Contactor auxiliary contact | NO (seal-in, feedback) and NC (interlock) | Supports holding and mutual exclusion |
| Selector switch (Hand-Off-Auto, Jog-Run) | Multi-position | Selects operating mode |

**Key Points**

- Wiring stop and protective devices as NC and reading them in the PLC as "TRUE = healthy" means a wire break behaves like a stop command.
- If a PLC input for a stop button is wired NC, the ladder logic uses an examine-if-closed (XIC, NO symbol) instruction on it, because the input is TRUE when the button is not pressed. This inverted-looking convention is a frequent source of confusion.

### Start-Stop Circuit

#### Hardwired Operation

The classic three-wire control circuit places the NC stop button in series with the parallel combination of the NO start button and the contactor's NO auxiliary contact (the seal-in), all in series with the coil and the overload contact.

1. Pressing start energizes the coil.
2. The contactor closes; its auxiliary contact closes in parallel with the start button.
3. Releasing start leaves the coil energized through the seal-in contact.
4. Pressing stop (or an overload trip) opens the series path, the coil drops out, and the seal-in opens. The motor stays off until start is pressed again.

This arrangement gives **low-voltage release**: after a power loss the coil drops out, and the motor does not restart automatically when power returns, because the start button must be pressed again. A two-wire circuit (maintained switch) restarts automatically on power return, which can be hazardous and is used only where the code and a hazard assessment allow it.

```plaintext
L1 ---[ STOP (NC) ]---+---[ START (NO) ]---+---[ OL (NC) ]---( M Coil )--- L2
|                    |
                      +---[ M aux (NO) ]---+
```

#### Ladder Logic Form

```plaintext
|  Stop    Start                Overload           Motor           |
|--] [-----] [--------+--------] [----------------( )--------------|
|  I0.0    I0.1       |         I0.2               Q0.0           |
|                     |                                            |
|  Motor              |                                            |
|--] [----------------+                                            |
|  Q0.0                                                            |
```

Here I0.0 is the NC stop button (TRUE when healthy), I0.1 is the NO start button, I0.2 is the NC overload contact, and Q0.0 drives the contactor. Addresses are illustrative and platform-specific.

#### Structured Text Form

```iecst
PROGRAM PRG_StartStop
VAR
    StopPB_OK   : BOOL;   // DI: TRUE = stop button not pressed (NC wiring)
    StartPB     : BOOL;   // DI: TRUE while start pressed (NO wiring)
    OL_OK       : BOOL;   // DI: TRUE = overload healthy (NC wiring)
    EStop_OK    : BOOL;   // DI: TRUE = e-stop chain healthy
    MotorCoil   : BOOL;   // DO: contactor coil
END_VAR

// Seal-in: start OR already running, AND all permissives healthy
MotorCoil := (StartPB OR MotorCoil) AND StopPB_OK AND OL_OK AND EStop_OK;
END_PROGRAM
```

**Output**

Pressing start sets `MotorCoil` TRUE; it stays TRUE after release because the term `MotorCoil` feeds back. Opening any permissive (stop, overload, e-stop) forces it FALSE, and it remains FALSE until start is pressed again with all permissives healthy.

#### Set/Reset Alternative

```iecst
IF StartPB AND StopPB_OK AND OL_OK AND EStop_OK THEN
    MotorCmd := TRUE;              // set
END_IF;
IF NOT StopPB_OK OR NOT OL_OK OR NOT EStop_OK THEN
    MotorCmd := FALSE;             // reset (stop dominant)
END_IF;
```

**Stop-dominant** logic places the reset after the set, so if both are true at once, the stop wins. Rung and statement order determine priority, so verify it on the target platform.

#### Start-Up Behavior

A seal-in built from the output's own state is not retentive unless the output or a memory bit is declared retentive. A retentive run bit would cause the motor to restart after a power cycle or a PLC mode change (STOP to RUN), which defeats low-voltage release. Keep run-command bits non-retentive unless automatic restart is a deliberate, assessed design choice.

#### Feedback and Fault Supervision

```iecst
PROGRAM PRG_StartStopSupervised
VAR
    StopPB_OK, StartPB, OL_OK, EStop_OK : BOOL;
    Contactor_FB : BOOL;          // DI: auxiliary contact (NO)
    RunCmd       : BOOL;
    tPickup      : TON;
    tDropout     : TON;
    FaultNoClose : BOOL;
    FaultWelded  : BOOL;
    ResetPB      : BOOL;
    rReset       : R_TRIG;
END_VAR

rReset(CLK := ResetPB);

// Permissives include supervision faults
RunCmd := (StartPB OR RunCmd) AND StopPB_OK AND OL_OK AND EStop_OK
          AND NOT FaultNoClose AND NOT FaultWelded;

tPickup(IN  := RunCmd AND NOT Contactor_FB, PT := T#500MS);
tDropout(IN := NOT RunCmd AND Contactor_FB, PT := T#500MS);

IF tPickup.Q  THEN FaultNoClose := TRUE; END_IF;
IF tDropout.Q THEN FaultWelded  := TRUE; END_IF;

IF rReset.Q AND NOT RunCmd THEN
    FaultNoClose := FALSE;
    FaultWelded  := FALSE;
END_IF;
END_PROGRAM
```

If the contactor does not confirm within 500 ms of the command, the run command is inhibited and `FaultNoClose` latches. If feedback stays active after the coil is released, `FaultWelded` latches, indicating possible contact welding. Timer values should match the contactor's operate and release times.

### Multiple Start-Stop Stations

Multiple stations follow simple rules: **stop buttons in series** (any one stops the motor) and **start buttons in parallel** (any one starts it).

```iecst
AllStopsOK := Stop1_OK AND Stop2_OK AND Stop3_OK;
AnyStart   := Start1 OR Start2 OR Start3;
MotorCoil  := (AnyStart OR MotorCoil) AND AllStopsOK AND OL_OK AND EStop_OK;
```

If a station is disconnected or its cable is cut, its NC stop wiring opens and the motor stops, which is the intended fail-safe behavior.

### Jog Circuit

**Jogging** (inching) moves a motor in short bursts for positioning, threading, or setup. The motor runs only while the jog button is held.

#### Hardwired Jog

A jog button with a NC contact wired in series with the seal-in path defeats the seal-in whenever it is pressed. The common circuit uses a two-section pushbutton or a selector:

- The jog button's NO contact energizes the coil directly.
- The jog button's NC contact opens the seal-in branch, so releasing the button drops the coil.

If the seal-in were not broken, a slow-releasing contactor could seal in briefly on release, causing an unintended latched run. This is the classic **jog-seal race**, and the NC contact in the seal-in branch is what prevents it.

#### Jog with a Control Relay

A more robust hardwired design uses a **jog control relay (CR)**: pressing jog energizes the CR, which closes a contact to the motor coil but is not part of the seal-in path. Releasing jog drops the CR first, and the seal-in never had a chance to latch.

#### PLC Jog Logic

In a PLC there is no contact race, since each scan evaluates the logic in a defined order, but the logic must still ensure jog does not latch.

```iecst
PROGRAM PRG_StartStopJog
VAR
    StopPB_OK, StartPB, JogPB, OL_OK, EStop_OK : BOOL;
    RunSeal   : BOOL;   // internal seal-in memory (not the output)
    MotorCoil : BOOL;   // DO
END_VAR

// Seal-in is broken whenever jog is pressed
RunSeal := (StartPB OR RunSeal) AND NOT JogPB
           AND StopPB_OK AND OL_OK AND EStop_OK;

// Output runs from seal-in or from jog, both under the permissives
MotorCoil := (RunSeal OR JogPB) AND StopPB_OK AND OL_OK AND EStop_OK;
END_PROGRAM
```

Using a separate seal-in memory bit `RunSeal`, not the output itself, keeps the jog signal from feeding back into the latch.

**Output**

Pressing start latches `RunSeal`, and the motor runs until stop. Pressing and holding jog with the motor stopped runs the motor only while held, since `RunSeal` is forced FALSE. Pressing jog while running cancels the latched run, so releasing jog stops the motor.

#### Jog Refinements

| Refinement | Purpose |
| --- | --- |
| Jog/Run selector | Disables the start seal-in when the selector is in Jog, so accidental start cannot latch |
| Jog speed via VFD | A drive uses a preset jog frequency, lower than run speed |
| Jog time limit | A timer limits continuous jog time to protect against a stuck button |
| Jog counting and start limits | Repeated jogs cause repeated inrush, so starts-per-hour limits still apply |
| Jog permissive by mode | Jog is allowed only in manual or setup mode, with guards handled per the machine safety design |

**Example: Jog with Time Limit**

```iecst
tJogMax(IN := JogPB, PT := T#5S);
JogAllowed := JogPB AND NOT tJogMax.Q AND JogModeSelected;
```

Release of the jog button resets the timer, so the operator can jog again after releasing.

**Key Points**

- Frequent jogging causes repeated starting-current pulses that heat the motor and stress the contactor. Use a higher-duty contactor rating (AC-4 category for inching), a soft starter, or a VFD where jogging is heavy.
- Jogging on a machine with hazardous motion is a safety question. Guarding, enabling devices, and hold-to-run controls are governed by machinery safety standards, not by ordinary logic alone.

### Forward-Reverse Control

#### Principle

A three-phase induction motor reverses direction when any two supply phases are swapped. A reversing starter uses two contactors, forward (F) and reverse (R). Contactor F connects L1-L2-L3 to T1-T2-T3, and contactor R connects L3-L2-L1 (two phases exchanged) to T1-T2-T3. If both close together, the exchanged phases short-circuit the supply line to line through the contactor contacts.

```plaintext
Forward contactor (F):  L1 -> T1,  L2 -> T2,  L3 -> T3
Reverse contactor (R):  L1 -> T3,  L2 -> T2,  L3 -> T1   (two phases swapped)
```

#### Interlocking Layers

| Layer | Method | Notes |
| --- | --- | --- |
| Mechanical interlock | A mechanical linkage between contactors prevents both closing | Independent of any electrical or software fault; strongly recommended |
| Electrical (hardwired) interlock | NC auxiliary contact of F in series with R's coil, and vice versa | Protects against simultaneous energization |
| Pushbutton interlock | Double-contact forward/reverse buttons where pressing one opens the other's circuit | Prevents the operator from commanding both |
| Software interlock | PLC logic excludes the opposite output | Supplements, but never replaces, the layers above |

**Key Points**

- Use the mechanical interlock and the hardwired NC auxiliary interlock together. A software interlock alone can be defeated by a program error, an output-module fault (a shorted transistor or welded relay output), or a forced I/O point.
- The hardwired interlock protects even if the PLC output for the opposite contactor is stuck on.

#### Hardwired Forward-Reverse Circuit Description

- Stop button (NC) in series with the whole control circuit.
- Forward start (NO) energizes coil F through the NC auxiliary contact of R (R-aux NC).
- Reverse start (NO) energizes coil R through the NC auxiliary contact of F (F-aux NC).
- Each contactor has its own seal-in NO contact.
- The overload relay contact (NC) is in series with both coils.

```plaintext
Forward rung:
L1 --[STOP NC]--+--[FWD NO]--+--[R aux NC]--[OL NC]--( F )-- L2
|            |
                +--[F aux NO]+

Reverse rung:
L1 --[STOP NC]--+--[REV NO]--+--[F aux NC]--[OL NC]--( R )-- L2
|            |
                +--[R aux NO]+
```

#### Reversing Without Stopping ("Plugging" Considerations)

| Approach | Behavior | Consequence |
| --- | --- | --- |
| Stop-first reversing (recommended default) | Reverse command is accepted only after the motor stops or after a delay | Gentle on the motor and mechanics |
| Direct reversal with pushbutton interlock | Pressing the opposite button opens the running circuit, then closes the other | Motor is reversed while rotating (plugging), causing very high current and torque |
| Reversal with a time delay | A dead-time timer waits for the arc and rotation to decay before the opposite contactor closes | Reduces stress; time depends on inertia |

Reversing a motor that is still rotating produces a slip near 2 (relative to the reversed field), with large current and mechanical shock:

$$s = \frac{n_s - n_r}{n_s}, \qquad n_r \to -n_{initial}\ \Rightarrow\ s \approx 2$$

For loads with high inertia, allow the motor to coast to a standstill (or use a speed or zero-speed sensor) before the opposite contactor closes. Plugging duty needs suitably rated contactors (AC-4) and motor design.

#### PLC Forward-Reverse Logic

```iecst
PROGRAM PRG_FwdRev
VAR
    StopPB_OK, FwdPB, RevPB, OL_OK, EStop_OK : BOOL;
    Fwd_FB, Rev_FB : BOOL;          // DI: contactor auxiliary contacts (NO)
    FwdMem, RevMem : BOOL;          // internal seal-in memories
    FwdCoil, RevCoil : BOOL;        // DO: contactor coils
    Permit : BOOL;
    tDead  : TON;                   // dead time between directions
END_VAR

Permit := StopPB_OK AND OL_OK AND EStop_OK;

// Seal-in with mutual exclusion and feedback-based interlock
FwdMem := (FwdPB OR FwdMem) AND NOT RevMem AND NOT RevPB AND Permit;
RevMem := (RevPB OR RevMem) AND NOT FwdMem AND NOT FwdPB AND Permit;

// Dead time: opposite contactor must be confirmed open before closing
tDead(IN := NOT Fwd_FB AND NOT Rev_FB, PT := T#1S);

FwdCoil := FwdMem AND NOT Rev_FB AND tDead.Q;
RevCoil := RevMem AND NOT Fwd_FB AND tDead.Q;
END_PROGRAM
```

Note that this simple form has a subtlety: `tDead.Q` requires both feedbacks off for one second, so a running contactor would drop its own coil once feedback is TRUE and the timer resets. A practical version applies the dead-time check only at the moment of starting a direction, not while running. A safer, clearer pattern uses a small state machine.

#### State-Machine Version

```iecst
TYPE E_Dir : (STOPPED, RUN_FWD, RUN_REV, WAIT_TO_REVERSE) ; END_TYPE

PROGRAM PRG_FwdRevSM
VAR
    State       : E_Dir := STOPPED;
    Target      : E_Dir := STOPPED;       // requested direction
    StopPB_OK, FwdPB, RevPB, OL_OK, EStop_OK : BOOL;
    Fwd_FB, Rev_FB : BOOL;
    FwdCoil, RevCoil : BOOL;
    Permit      : BOOL;
    tCoast      : TON;
END_VAR

Permit := StopPB_OK AND OL_OK AND EStop_OK;

IF NOT Permit THEN
    State := STOPPED;                     // any protective opening stops
END_IF;

CASE State OF
    STOPPED:
        FwdCoil := FALSE; RevCoil := FALSE;
        tCoast(IN := FALSE);
        IF Permit AND NOT Fwd_FB AND NOT Rev_FB THEN
            IF FwdPB AND NOT RevPB THEN State := RUN_FWD; END_IF;
            IF RevPB AND NOT FwdPB THEN State := RUN_REV; END_IF;
        END_IF;

    RUN_FWD:
        FwdCoil := TRUE; RevCoil := FALSE;
        IF RevPB AND NOT FwdPB THEN
            Target := RUN_REV;
            State  := WAIT_TO_REVERSE;
        END_IF;

    RUN_REV:
        RevCoil := TRUE; FwdCoil := FALSE;
        IF FwdPB AND NOT RevPB THEN
            Target := RUN_FWD;
            State  := WAIT_TO_REVERSE;
        END_IF;

    WAIT_TO_REVERSE:
        FwdCoil := FALSE; RevCoil := FALSE;   // drop both, let motor coast
        tCoast(IN := NOT Fwd_FB AND NOT Rev_FB, PT := T#3S);
        IF tCoast.Q THEN
            tCoast(IN := FALSE);
            State := Target;
        END_IF;
END_CASE;
END_PROGRAM
```

**Output**

From STOPPED, a forward request moves to RUN_FWD and energizes the forward coil. Pressing reverse while running drops both coils, waits until both contactors report open plus a 3 s coast time, then energizes the reverse coil. Any opening of the stop, overload, or emergency-stop permissive returns to STOPPED. The 3 s value is illustrative; it must be set from the load's actual coast-down time or replaced with a zero-speed input. Hardwired and mechanical interlocks are still required.

### Reversing with VFDs and Soft Starters

| Device | Reversal Method |
| --- | --- |
| VFD | Reverse command via a digital input or bus control word; the drive decelerates through zero speed under its ramp and accelerates in the new direction, with no contactor phase swapping |
| Soft starter (reversing type) | Two contactors ahead of the soft starter, or a reversing soft starter model |
| Servo drive | Direction is part of the motion command |

With a VFD, the reversal is smooth and the PLC issues forward and reverse run commands (via I/O or fieldbus) instead of switching phases. The PLC must still supervise the drive's ready, fault, and running status.

### Star-Delta and Two-Speed Relatives

The same principles (permissives, seal-in, interlocks, feedback, dead time) apply to star-delta, two-speed, and multi-speed motors:

- In **star-delta**, the star and delta contactors must never close together, since that would short the supply through the windings. Use mechanical and NC-auxiliary interlocks between them and a changeover dead time.
- In **two-speed (Dahlander or two-winding)** motors, the high-speed and low-speed contactors are similarly interlocked.

### Common Circuit Patterns Summary

| Pattern | Key Elements | Safety Property |
| --- | --- | --- |
| Two-wire (maintained) control | Maintained switch, contactor, overload | Restarts automatically after power returns; use only where allowed |
| Three-wire start-stop | NC stop, NO start, seal-in, overload | Low-voltage release; no automatic restart |
| Multi-station start-stop | Stops in series, starts in parallel | Any station can stop |
| Jog | Seal-in broken by jog; jog relay optional | Runs only while held |
| Forward-reverse | Two contactors, mechanical and electrical interlocks | Cannot short-circuit the supply |
| Hand-Off-Auto | Selector, manual start, PLC auto command | Clear mode and priority |

### Hand-Off-Auto Mode Selection

Many motor circuits offer a three-position selector. In Hand, the operator controls the motor locally; in Off, the motor is disabled; in Auto, the PLC sequence commands it.

```iecst
HandRun := HOA_Hand AND NOT HOA_Off;
AutoRun := HOA_Auto AND AutoRunReq;
RunCmd  := (HandRun OR AutoRun) AND Permit;
```

Decide whether Hand mode bypasses process interlocks, and document it. Protective permissives (overload, emergency stop, safety chain) are not bypassed by mode selection.

### Hardwired Versus PLC Implementation

| Aspect | Hardwired Relay Logic | PLC Logic |
| --- | --- | --- |
| Change effort | Rewiring | Program edit |
| Diagnostics | Manual tracing | Online monitoring, alarms |
| Fail-safe wiring | Inherent in NC devices and series chain | Requires deliberate NC wiring and TRUE-healthy convention |
| Independence from software | Complete | Only if protective functions are also hardwired |
| Scalability | Limited | High |
| Interlock integrity | Contact-based, verifiable | Must add hardwired and mechanical layers for critical interlocks |

A common practice is a hybrid: hardwire the emergency stop, overload, and reversing interlocks, and use the PLC for sequencing, monitoring, and diagnostics.

### Feedback, Diagnostics, and Alarming

| Signal | Use |
| --- | --- |
| Contactor auxiliary NO | Confirms the contactor closed; detects failure to pull in |
| Contactor auxiliary NC | Detects welded contacts (should be closed when the coil is off; monitored in safety designs) |
| Overload contact | Distinguishes an overload trip from other stops |
| Motor current (transducer or drive) | Confirms load and detects stall or dry running |
| Run-hour and start counters | Maintenance planning, starts-per-hour limits |
| Direction change counter | Wear of reversing contactors |

```iecst
// Start counter with rising-edge detection
rRun(CLK := Contactor_FB);
IF rRun.Q THEN StartCount := StartCount + 1; END_IF;
```

### Testing and Commissioning

| Step | Check |
| --- | --- |
| Wiring verification | Confirm NC/NO device types, terminal numbers, and coil voltage |
| Stop and overload test | Pressing stop or opening the overload contact drops the coil |
| Seal-in test | Momentary start keeps the motor running; power cycle does not restart it |
| Jog test | Motor runs only while jog is held; jog does not latch |
| Interlock test | With the motor uncoupled and under lockout rules, verify that forcing both direction commands never closes both contactors, and that the mechanical interlock physically blocks the second contactor |
| Rotation check | Verify direction labels (forward/reverse) against actual rotation, with the load uncoupled |
| Dead-time and coast check | Confirm reversal timing against the actual coast-down time |
| Feedback fault test | Simulate a missing feedback and confirm the fault and inhibit |
| Emergency stop test | Confirm the motor stops and cannot restart until reset and a fresh start command |

Do not test interlocks by forcing PLC outputs on a live, coupled machine without following lockout/tagout and site procedures.

### Troubleshooting

| Symptom | Possible Causes | Checks |
| --- | --- | --- |
| Motor will not start | Stop or overload circuit open, e-stop chain open, wrong NC/NO wiring, no coil voltage | Check input LEDs for stop, overload, e-stop; measure coil voltage |
| Motor stops when start is released | Seal-in contact not wired or wrong address, seal-in memory not used, auxiliary contact failure | Check the seal-in path and auxiliary contact |
| Motor restarts after power returns | Retentive run bit, two-wire control, automatic restart configured | Remove retention, review restart design |
| Jog latches the motor | Seal-in not broken by the jog contact, jog feeding the latch | Use the separate seal-in memory, check jog NC contact |
| Reversing contactors both energize | Missing interlocks, forced outputs, wiring error | Immediately lock out; check interlocks and wiring before re-energizing |
| Reverse trips overload or breaker | Plugging at speed, no dead time, undersized devices | Add coast delay or zero-speed check, review sizing |
| Contactor chatters | Low control voltage, poor connections, marginal coil supply | Measure coil voltage during pull-in |
| Reverse runs the wrong direction | Phase swap on the wrong contactor, mislabeled direction | Verify power wiring and direction definition |
| Fault "no close" appears intermittently | Feedback timer too short, faulty auxiliary contact, loose wire | Compare timer with contactor timing, inspect the contact |

### Common Pitfalls

- Wiring the stop button NO, so a broken wire disables the stop function.
- Forgetting that an NC field contact reads TRUE when healthy, and inverting the logic by mistake.
- Using the output as the sole seal-in element in a jog circuit, allowing jog to latch.
- Relying only on software interlocks for reversing contactors.
- Omitting the mechanical interlock on reversing starters.
- Reversing a rotating motor without a dead time or speed check.
- Declaring run bits retentive, causing automatic restart after a power cycle.
- Ignoring starts-per-hour limits with frequent jogging or reversing.
- Bypassing protective permissives in Hand mode.
- Treating standard PLC logic as a safety function for hazardous motion.

### Diagram: Reversing Starter Interlocks

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="sans-serif" font-size="12">
<title>Reversing Starter Interlocks (svg_diagram)</title>
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold">Reversing Starter Interlocks (svg_diagram)</text>
<rect x="20" y="50" width="120" height="60" fill="#e8f0fe" stroke="#333" />
<text x="80" y="76" text-anchor="middle">Forward</text>
<text x="80" y="94" text-anchor="middle">command</text>
<rect x="20" y="190" width="120" height="60" fill="#e8f0fe" stroke="#333" />
<text x="80" y="216" text-anchor="middle">Reverse</text>
<text x="80" y="234" text-anchor="middle">command</text>
<rect x="220" y="50" width="130" height="60" fill="#e6f4ea" stroke="#333" />
<text x="285" y="76" text-anchor="middle">Forward coil F</text>
<text x="285" y="94" text-anchor="middle">(via R aux NC)</text>
<rect x="220" y="190" width="130" height="60" fill="#e6f4ea" stroke="#333" />
<text x="285" y="216" text-anchor="middle">Reverse coil R</text>
<text x="285" y="234" text-anchor="middle">(via F aux NC)</text>
<rect x="430" y="120" width="130" height="60" fill="#fef3e0" stroke="#333" />
<text x="495" y="146" text-anchor="middle">Mechanical</text>
<text x="495" y="164" text-anchor="middle">interlock</text>
<rect x="590" y="120" width="90" height="60" fill="#f3e8fd" stroke="#333" />
<text x="635" y="146" text-anchor="middle">Motor</text>
<text x="635" y="164" text-anchor="middle">3-phase</text>
<line x1="140" y1="80" x2="220" y2="80" stroke="#333" marker-end="url(#rv)" />
<line x1="140" y1="220" x2="220" y2="220" stroke="#333" marker-end="url(#rv)" />
<line x1="350" y1="80" x2="430" y2="140" stroke="#333" marker-end="url(#rv)" />
<line x1="350" y1="220" x2="430" y2="160" stroke="#333" marker-end="url(#rv)" />
<line x1="560" y1="150" x2="590" y2="150" stroke="#333" marker-end="url(#rv)" />
<line x1="285" y1="110" x2="285" y2="190" stroke="#d93025" stroke-dasharray="5,3" />
<text x="300" y="155" fill="#d93025">Cross-interlock</text>
<text x="350" y="285" text-anchor="middle">Electrical NC cross-interlock plus mechanical interlock prevent F and R closing together</text>
</svg>

### Quick Selection Guide

| Requirement | Recommended Approach |
| --- | --- |
| Simple one-direction motor with manual start | Three-wire start-stop with seal-in and overload in series |
| Several control locations | Stops in series, starts in parallel |
| Positioning or setup movement | Jog with a broken seal-in, jog time limit, mode selector, and higher-duty contactor |
| Two-direction motor at fixed speed | Reversing starter with mechanical, electrical, and software interlocks and a dead time |
| Frequent or smooth reversals | VFD with forward/reverse command, ramps, and drive status feedback |
| High-inertia reversal | Coast-to-stop or zero-speed check before the opposite contactor closes |
| Hazardous motion during jog | Hold-to-run enabling device and safety-rated circuit per machinery safety standards |

### Conclusion

Start-stop, jog, and forward-reverse circuits combine a small set of ideas: fail-safe NC stop and protective devices, a seal-in that holds the run state, a jog path that deliberately cannot latch, and layered interlocks that prevent opposing contactors from closing together. The PLC implementation gains flexibility, diagnostics, and feedback supervision, but critical protections such as emergency stop, overload, and reversing interlocks remain hardwired and mechanical so they operate independently of software. Timing values, ratings, and coordination details are illustrative and depend on the motor, load inertia, contactor category, and local code, so manufacturer data and applicable standards remain the authoritative references.

**Related Topics**

- Direct-on-line and star-delta starter design
- Overload protection and motor circuit sizing
- Contactor utilization categories and AC-4 duty
- Soft starters and VFD run/reverse control via PLC I/O and fieldbus
- Safety relays, emergency stop circuits, and hold-to-run controls
- Ladder logic seal-in, latch, and priority patterns
- Hand-Off-Auto and local/remote control philosophy
- Two-speed and multi-speed motor control
- Contactor feedback monitoring and welded-contact detection
- Starts-per-hour limiting and motor thermal management