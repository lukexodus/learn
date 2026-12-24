## Forward and Reverse Motor Control


### Overview

Forward and reverse motor control changes the direction of rotation of a motor on command. For a three-phase induction motor, direction is reversed by **swapping any two of the three supply phases**. For a single-phase capacitor-start motor, direction is reversed by swapping the connections of the start (auxiliary) winding relative to the main winding. For a DC motor, direction is reversed by reversing the armature (or field, but not both) polarity.

In relay logic, this is done with two contactors, one for each direction, plus interlocking so that both can never be energized at once. Closing both would connect two phases together through the swapped conductors: a **phase-to-phase short circuit** at the contactor terminals.

| Application | Reversing Need |
| --- | --- |
| Conveyors and roller tables | Forward/reverse transport, clearing jams |
| Hoists, cranes, and lifts | Raise and lower |
| Gate, door, and barrier operators | Open and close |
| Machine tool feeds and spindles | Cutting direction, tapping, retract |
| Mixers and agitators | Periodic direction reversal to prevent settling |
| Pumps and fans | Backflush, clearing blockages |
| Winches and tensioners | Pay-out and take-up |
| Positioning slides | Move to either end of travel |

**Key Points**

- Reversing is built from two contactors (F and R) whose power contacts connect the motor to the line in opposite phase sequences.
- **Electrical interlocking** (normally closed auxiliary contacts) and, where required, **mechanical interlocking** (a mechanical linkage) prevent both contactors from closing together.
- Reversing a running motor directly ("plugging") imposes high current and mechanical stress. A stop-before-reverse or time-delay approach is often used. Suitability depends on the motor, load, and drive; confirm with the equipment manufacturer.
- Wiring practices, device ratings, and safety requirements are governed by local codes and standards (for example, NEC/NFPA 70, NFPA 79, IEC 60204-1). Confirm applicable requirements for the installation. [Inference] Specific clause requirements vary by edition and jurisdiction.

---

### Motor Reversal Principles

#### Three-Phase Induction Motor

The stator produces a rotating magnetic field whose direction is set by the phase sequence (L1-L2-L3 versus L1-L3-L2). Swapping any two incoming phases reverses the sequence and therefore the rotation direction.

$$n_s = \frac{120\,f}{p}$$

where $n_s$ is the synchronous speed in RPM, $f$ is the supply frequency in Hz, and $p$ is the number of poles. A 4-pole motor on 60 Hz has $n_s = 120(60)/4 = 1800$ RPM. The direction of the field rotation, not its speed, is what reversal changes.

| Contactor | L1 → Motor | L2 → Motor | L3 → Motor | Sequence | Rotation |
| --- | --- | --- | --- | --- | --- |
| F (forward) | T1 | T2 | T3 | L1-L2-L3 | Forward |
| R (reverse) | T3 | T2 | T1 | L3-L2-L1 | Reverse |

In the reverse contactor, L1 and L3 are interchanged, while L2 goes straight through. The choice of which two phases to swap is arbitrary, but it must be consistent and documented.

#### Single-Phase Capacitor-Start Motor

Direction depends on the relative polarity of the start winding with respect to the main winding. Reversing the start-winding leads reverses rotation. Many single-phase motors are reversed only at standstill, since the centrifugal switch will have opened the start circuit once the motor is running. Permanent split-capacitor (PSC) motors are often used for frequent reversing because both windings remain in circuit. [Inference] Reversal capability depends on the winding design; verify with the motor nameplate or manufacturer.

#### DC Motor

Reversing the polarity of the armature voltage (with a constant field) reverses rotation. Reversing both armature and field cancels out and gives no reversal.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" fill="none" stroke="currentColor" stroke-width="2" font-family="sans-serif" font-size="13">
<text x="10" y="22" fill="currentColor" stroke="none" font-weight="bold">Reversing Power Circuit, Three-Phase (svg_diagram)</text>
<text x="60" y="55" fill="currentColor" stroke="none">L1</text>
<text x="140" y="55" fill="currentColor" stroke="none">L2</text>
<text x="220" y="55" fill="currentColor" stroke="none">L3</text>
<line x1="68" y1="62" x2="68" y2="100" />
<line x1="148" y1="62" x2="148" y2="100" />
<line x1="228" y1="62" x2="228" y2="100" />
<rect x="40" y="100" width="230" height="40" />
<text x="115" y="125" fill="currentColor" stroke="none">Disconnect / Fuses</text>
<line x1="68" y1="140" x2="68" y2="170" />
<line x1="148" y1="140" x2="148" y2="170" />
<line x1="228" y1="140" x2="228" y2="170" />
<rect x="40" y="170" width="110" height="50" />
<text x="58" y="192" fill="currentColor" stroke="none">F contactor</text>
<text x="58" y="210" fill="currentColor" stroke="none">L1-L2-L3</text>
<rect x="170" y="170" width="110" height="50" />
<text x="186" y="192" fill="currentColor" stroke="none">R contactor</text>
<text x="186" y="210" fill="currentColor" stroke="none">L3-L2-L1</text>
<line x1="68" y1="220" x2="68" y2="255" />
<line x1="148" y1="220" x2="148" y2="255" />
<line x1="228" y1="220" x2="228" y2="255" />
<rect x="40" y="255" width="230" height="30" />
<text x="80" y="275" fill="currentColor" stroke="none">Overload relay (OL)</text>
<line x1="155" y1="285" x2="155" y2="305" />
<circle cx="155" cy="318" r="12" />
<text x="147" y="323" fill="currentColor" stroke="none">M</text>
<text x="320" y="130" fill="currentColor" stroke="none">F: L1 to T1, L2 to T2, L3 to T3</text>
<text x="320" y="152" fill="currentColor" stroke="none">R: L1 to T3, L2 to T2, L3 to T1</text>
<text x="320" y="190" fill="currentColor" stroke="none">Two phases swapped between F and R.</text>
<text x="320" y="212" fill="currentColor" stroke="none">F and R must never be closed together.</text>
</svg>

---

### Power Circuit Design

#### Components

| Component | Function |
| --- | --- |
| Disconnect switch / breaker | Isolation and short-circuit protection |
| Branch-circuit protection (fuses or circuit breaker) | Short-circuit protection |
| Contactor F (forward) | Connects motor with the forward phase sequence |
| Contactor R (reverse) | Connects motor with the reverse phase sequence |
| Overload relay (OL) | Thermal or electronic protection against sustained overcurrent |
| Control transformer (optional) | Steps line voltage down to a lower control voltage (for example, 24 V or 120 V) |
| Mechanical interlock (optional) | Physical barrier that prevents both contactors from closing |
| Motor | Load |

#### Contactor Selection

Contactors for reversing duty should be rated for the motor's horsepower or kW and the application's **utilization category** (IEC 60947-4-1). Typical categories are:

| Category | Duty |
| --- | --- |
| AC-3 | Starting and stopping squirrel-cage motors |
| AC-4 | Starting, plugging, and inching (heavy duty) |

Frequent reversing and plugging impose closer-to-AC-4 duty, which reduces contact life and typically requires a larger contactor or a derating. [Inference] Exact derating factors vary by manufacturer; consult the contactor data sheet.

**Example 1: Sizing by current.** A 7.5 kW (about 10 hp), 400 V three-phase motor has a full-load current of roughly 15 A.

- Contactor AC-3 rating must be at least 15 A.
- If frequent reversal or plugging is expected (AC-4), a contactor with AC-3 rating of perhaps 25 A or more may be needed, depending on the manufacturer's AC-4 derating table.
- Overload relay range should bracket 15 A, with the setting at the nameplate full-load current (or per the applicable code).

**Output**

```text
Motor FLA            = ~15 A
Minimum contactor    = rated >= 15 A (AC-3)
Reversing/plugging   = check AC-4 table; likely a larger frame
Overload relay setting = nameplate FLA
```

#### Placement of the Overload Relay

The overload relay is normally placed **after** the reversing contactors (between the contactors and the motor) so a single overload relay protects the motor in both directions. Its normally closed (NC) auxiliary contact is wired in series with the control circuit coil supply so that an overload trip drops out whichever contactor is closed.

---

### Control Circuit Design

#### Basic Terms

| Term | Meaning |
| --- | --- |
| NO | Normally open contact |
| NC | Normally closed contact |
| Seal-in (holding) contact | NO auxiliary contact of a contactor wired in parallel with its start button |
| Interlock | A contact of one circuit that prevents energizing the other |
| Stop button | NC pushbutton in series with the coils |
| OL contact | NC overload auxiliary contact in series with the coils |

#### 1. Forward-Stop-Reverse with Pushbutton Interlock

Two start buttons (Forward, Reverse) and one Stop button. Each start button is a **double-circuit** (NO + NC) pushbutton: the NC half opens the opposite direction's circuit as soon as the button is pressed.

```text
 L1 --+--[STOP NC]--[OL NC]--+---------------------+----------------------+
|                      |                     |                      |
|                  [FWD NO]  +--[F aux NO]    |                      |
|                  [REV NC]--+  (seal-in)     |                      |
|                      |--------[R aux NC]---(F coil)-- L2 ... see below
```

A clearer layout using ladder rungs (control voltage between L1 and L2):

```text
Rung 1 (Forward)

 L1 --[STOP NC]--[OL NC]--+--[FWD PB NO]--+--[REV PB NC]--[R aux NC]--( F coil )-- L2
|               |
                          +--[F aux NO]---+

Rung 2 (Reverse)

 L1 --[STOP NC]--[OL NC]--+--[REV PB NO]--+--[FWD PB NC]--[F aux NC]--( R coil )-- L2
|               |
                          +--[R aux NO]---+
```

Operation:

1. **Press FWD**: the FWD NO closes, the REV NC (in the forward rung) is closed, and the R auxiliary NC contact is closed (R is off), so coil F energizes. F's auxiliary NO contact closes and seals in the circuit. F's auxiliary NC contact in the reverse rung opens, preventing R from energizing.
2. **While running forward, press REV**: the REV NC in the forward rung opens, so F drops out and its NC auxiliary contact recloses. The REV NO then energizes R. This gives direct reversal on a single button press. The F contacts open before the R contacts close due to the sequence of contact action. (See the plugging note below.)
3. **Press STOP**: the NC STOP opens both rungs and drops out the active contactor.
4. **Overload trip**: the OL NC opens both rungs, dropping out whichever contactor is closed.

**Key Points**

- The two safeguards are the pushbutton interlock (NC half of each start button) and the auxiliary-contact interlock (NC auxiliary of the opposite contactor). Using both gives redundancy.
- The auxiliary-contact interlock protects against both buttons being pressed together, and also protects against a **welded contactor**: if F's power contacts weld shut, F's auxiliary NC contact stays open and R cannot be energized.

#### 2. Forward-Stop-Reverse (Stop Before Reverse)

When direct reversal is not acceptable, the Stop button must be pressed before the opposite direction can be started. Use **only** the auxiliary-contact interlocks (no NC halves on the start buttons). Pressing REV while F is running does nothing, since R's rung is blocked by F's NC auxiliary contact until F has dropped out.

```text
Rung 1 (Forward)

 L1 --[STOP NC]--[OL NC]--+--[FWD PB NO]--+--[R aux NC]--( F coil )-- L2
|               |
                          +--[F aux NO]---+

Rung 2 (Reverse)

 L1 --[STOP NC]--[OL NC]--+--[REV PB NO]--+--[F aux NC]--( R coil )-- L2
|               |
                          +--[R aux NO]---+
```

This is the safer, simpler arrangement for loads with high inertia or when mechanical stress from plugging must be avoided.

#### 3. Mechanical Interlock

A mechanical interlock is a physical bar or latch mounted between the two contactors that prevents one armature from closing while the other is closed. It is an additional safeguard in case of a wiring fault or a stuck contact. It does not replace electrical interlocking, since it does not manage the control logic or the seal-in. Many manufacturers supply a kit matched to their contactor frames.

#### 4. Time-Delay Reversal

A **timer** adds a delay so that the first contactor has fully opened and the motor has slowed before the opposite contactor closes. An off-delay approach can be applied with a time-delay relay on each direction.

**Example 2: Delay selection.** A conveyor motor coasts to stop in about 2.4 s. A 3 s delay before reversing allows the motor to stop and arc extinguishing to complete. The delay is selected from measured or estimated coast-down time with a margin.

```text
FWD PB ---> F coil energized ----> F runs
REV PB while F running ----> F drops out ----> TD timer starts (3 s)
|
                          after 3 s ---> R coil allowed to energize
```

[Inference] Required delay depends on load inertia, friction, and drive characteristics. Measure the coast-down time on the real machine.

---

### Variations of the Control Circuit

#### Limit Switches for End-of-Travel

For hoists, gates, and slides, an NC limit switch is placed in series with each direction's coil so that travel stops at its end.

```text
Rung 1 (Forward / raise)

 L1 --[STOP NC]--[OL NC]--+--[UP PB NO]--+--[UPPER LIMIT NC]--[R aux NC]--( F coil )-- L2
|              |
                          +--[F aux NO]--+

Rung 2 (Reverse / lower)

 L1 --[STOP NC]--[OL NC]--+--[DN PB NO]--+--[LOWER LIMIT NC]--[F aux NC]--( R coil )-- L2
|              |
                          +--[R aux NO]--+
```

Each limit switch opens only in its own direction, so the motor can always be moved away from the limit by pressing the opposite button. Use limit switches wired with fail-safe logic (NC contacts that open when actuated, or on a broken wire) in every case where a missed stop can cause damage or injury.

#### Maintained Selector Switch (Fwd-Off-Rev)

A three-position maintained selector can replace pushbuttons: left position energizes F, right position energizes R, and the center is off. The switch contacts inherently prevent simultaneous operation, but auxiliary interlocks should still be wired for protection against welded contacts.

#### Jog Function

A jog pushbutton in each direction energizes the contactor without seal-in, for inching. The jog button's NC contact breaks the seal-in path so the contactor releases when the button is released.

#### Remote and Local Control

Multiple start and stop stations are wired as: start buttons in **parallel**, stop buttons in **series**.

#### Control Voltage

Control circuits commonly use a control transformer (for example, 480 V primary to 120 V secondary, or 24 V DC). Lower control voltages improve operator safety. Transformer secondary fusing and one side of the secondary bonded to ground are standard design practice per applicable codes. [Inference] Details vary by jurisdiction.

---

### Plugging, Braking, and Reversal Stress

**Plugging** means reversing the phase sequence while the motor is still rotating forward. The rotor sees the field rotating in the opposite direction and the slip approaches 2.

$$s = \frac{n_s - n}{n_s}$$

When the motor is running forward at $n \approx n_s$ and the field suddenly reverses ($n_s \to -n_s$), the slip becomes:

$$s = \frac{-n_s - n_s}{-n_s} = 2$$

At $s \approx 2$, the stator current is typically at least as large as the locked-rotor current, and the heating in the rotor is roughly three times the energy of starting the load from rest, plus the kinetic energy of the original motion dissipated in the rotor. [Inference] Exact values depend on motor design and load inertia.

| Concern | Effect |
| --- | --- |
| Very high current surge | Contact wear, nuisance overload trips, voltage dip |
| Rotor and stator heating | Thermal stress and insulation aging with frequent reversals |
| Mechanical torque shock | Couplings, gears, and belts stressed |
| Contact arcing | Contactors in AC-4 duty experience heavier arcing |
| Possible instantaneous overlap | If R closes before F's arc is extinguished, a short can develop |

**Example 3: Heating from reversal.** A load with moment of inertia $J = 0.5\ \text{kg·m}^2$ driven by a 4-pole motor at about 1750 RPM has kinetic energy:

$$E_k = \tfrac12 J \omega^2 = \tfrac12(0.5)\left(\frac{2\pi\times1750}{60}\right)^2 = \tfrac12(0.5)(183.3)^2 = 8.40\ \text{kJ}$$

In a plug reversal, the energy removed from the load during deceleration (about $E_k$) plus the energy needed to accelerate it to reverse speed ($E_k$) is dissipated mostly as heat in the motor's rotor circuit, giving a rough total near $2E_k \approx 16.8$ kJ per reversal in addition to the friction and load terms. [Inference] This is an order-of-magnitude estimate for a no-load-torque case. Repetitive reversals multiply this loss, which defines the maximum safe reversals per hour, a figure that should come from the motor manufacturer.

**Mitigation options:**

- Use a time delay or a zero-speed relay so the reverse contactor closes only after the motor has stopped or slowed enough.
- Use a mechanical or DC-injection brake.
- Use a **variable frequency drive (VFD)** with a reverse command; the drive controls deceleration and acceleration ramps, limiting current.
- Use a **soft starter with reversing** or a dedicated reversing starter, if rated for it.
- Derate the contactors for AC-4 duty.

---

### Safety Considerations

| Hazard | Protective Measure |
| --- | --- |
| Both contactors closed (phase short circuit) | Electrical interlock (NC aux), mechanical interlock, pushbutton interlock |
| Welded contactor | NC auxiliary contact feedback prevents the opposite contactor from closing; consider a monitoring relay |
| Unintended restart after power loss | Use a **3-wire** (maintained) control circuit with seal-in so power loss drops out the contactor and restart requires a new start command |
| Overload | Overload relay protects both directions |
| Short circuit | Branch-circuit fuses/breaker sized per code |
| Over-travel | Limit switches, mechanical stops |
| Emergency stop | NC E-stop in series with control power or the coils (hardwired, independent of programmable logic) |
| Maintenance isolation | Lockout/tagout (LOTO) at the disconnect |
| Phase loss / phase reversal | Phase monitor relay; protects against an incorrect phase sequence and single-phasing |

**Key Points**

- A 2-wire (maintained) control circuit restarts automatically when power returns; this can be hazardous for reversing loads. Use a 3-wire (momentary start, seal-in) circuit unless an automatic restart is intended and safe.
- For hoists and lifting equipment, requirements for brakes, limit switches, and overspeed protection are specified by the applicable standards and should be reviewed in detail. A simple reversing starter alone is typically not adequate for a lifting application. [Inference] Requirements depend on the standard and jurisdiction.

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Motor runs in the wrong direction | Phase sequence incorrect at installation | Swap any two leads at the contactor input or motor, and relabel |
| Motor hums, does not start | Single-phasing, blown fuse, or a poor contact | Measure voltages on all three phases, inspect fuses and contacts |
| F and R both pull in | Interlock wiring error or shorted NC contact | Verify NC aux contacts and button NC halves; test with power off |
| Fuses or breaker blow on direction change | Overlap between contactors or arcing short | Check interlock, add a delay, inspect contacts for welding |
| Contactor chatters | Low control voltage, bad coil, or dirty seal-in contact | Measure coil voltage; check the aux contact |
| Overload trips on reversal | Plugging current, wrong setting | Add a reverse delay, verify overload class and setting |
| One direction does not start | Open limit switch, failed NC interlock, or open coil | Check each rung's contacts and coil in sequence |
| Contactor does not drop out on STOP | Welded power contacts or STOP wiring fault | De-energize and inspect |
| Motor reverses at power-up | Wire swap during maintenance | Verify phase sequence with a phase-sequence meter |

A recommended test sequence with power disconnected first:

1. Check continuity of each coil and the NC and NO auxiliary contacts.
2. Manually press each contactor armature and confirm the opposite coil path opens.
3. Apply control power only (power circuit isolated) and exercise all buttons and limit switches.
4. Apply power to the motor circuit with caution, and confirm rotation direction with the motor uncoupled when the load could be damaged by incorrect rotation.

---

### Equivalent PLC Implementation

In a PLC, the relay logic is replaced by software, but the same safety principles apply. The PLC output does **not** replace hardware interlocking: the F and R contactors should still be interlocked with NC auxiliary contacts in the coil circuits, and E-stop and other safety circuits remain hardwired (or use a safety-rated controller/relay).

#### I/O Assignment

| Address (tag) | Type | Description |
| --- | --- | --- |
| `Stop_PB` | Input (NC wired) | Stop pushbutton |
| `Fwd_PB` | Input (NO) | Forward pushbutton |
| `Rev_PB` | Input (NO) | Reverse pushbutton |
| `OL_OK` | Input (NC wired) | Overload relay contact |
| `F_Aux` | Input | F contactor feedback (aux NO) |
| `R_Aux` | Input | R contactor feedback (aux NO) |
| `F_Coil` | Output | Forward contactor |
| `R_Coil` | Output | Reverse contactor |

Stop and overload inputs are wired as NC so that a broken wire is read as a stop (fail-safe), meaning the input is TRUE in normal healthy conditions.

#### Ladder Logic (Stop Before Reverse, Text Form)

```text
Rung 1: Forward

|--[ Stop_PB ]--[ OL_OK ]--+--[ Fwd_PB ]--+--[/ R_Coil ]--[/ Rev_Request ]--( F_Coil )--|
|                          |              |
|                          +--[ F_Coil ]--+

Rung 2: Reverse

|--[ Stop_PB ]--[ OL_OK ]--+--[ Rev_PB ]--+--[/ F_Coil ]--[/ Fwd_Request ]--( R_Coil )--|
|                          |              |
|                          +--[ R_Coil ]--+
```

#### Structured Text Version with a Reversal Delay

```iecst
PROGRAM PRG_FwdRev
VAR
    Stop_PB   : BOOL;     // TRUE = healthy (NC wired)
    OL_OK     : BOOL;     // TRUE = healthy (NC wired)
    EStop_OK  : BOOL;     // TRUE = healthy (from safety circuit)
    Fwd_PB    : BOOL;
    Rev_PB    : BOOL;
    F_Aux     : BOOL;     // feedback from F contactor
    R_Aux     : BOOL;     // feedback from R contactor
    F_Coil    : BOOL;
    R_Coil    : BOOL;

    F_Run     : BOOL;     // internal seal-in memories
    R_Run     : BOOL;
    Fault     : BOOL;

    T_FtoR    : TON;      // dead time after F drops out
    T_RtoF    : TON;      // dead time after R drops out
    F_Off     : BOOL;
    R_Off     : BOOL;
END_VAR

VAR CONSTANT
    DEAD_TIME : TIME := T#3s;
END_VAR

// Permissive: everything healthy
Healthy := Stop_PB AND OL_OK AND EStop_OK AND NOT Fault;

// Dead-time timers start when the opposite contactor is off
T_FtoR(IN := NOT F_Aux AND NOT F_Coil, PT := DEAD_TIME);   // F fully off
T_RtoF(IN := NOT R_Aux AND NOT R_Coil, PT := DEAD_TIME);   // R fully off

// Forward latch with interlocks
F_Run := (Fwd_PB OR F_Run) AND Healthy
         AND NOT R_Run AND NOT R_Aux AND T_RtoF.Q;

// Reverse latch with interlocks
R_Run := (Rev_PB OR R_Run) AND Healthy
         AND NOT F_Run AND NOT F_Aux AND T_FtoR.Q;

F_Coil := F_Run;
R_Coil := R_Run;

// Contactor feedback check: coil on but no aux feedback after 1 s, or vice versa
// (simple diagnostic; implement per the application)
```

[Inference] Exact timer, edge, and scan-order behavior varies by platform. Verify that the first scan after a mode change or power cycle leaves both outputs off, and that the dead-time timers behave as intended on that platform.

**Key Points**

- The program interlock uses both the internal latch states and the **physical auxiliary feedback**, so a welded contactor blocks the opposite direction even if the software "thinks" the contactor is off.
- Hardwire an NC auxiliary of F into R's coil circuit, and vice versa, in addition to the software interlock. A software-only interlock does not protect against a PLC output fault that energizes both outputs, or a program change that removes the interlock.
- E-stop and safety functions must be implemented in hardware or by safety-rated devices per the applicable standard.
- Debounce and edge-detect pushbuttons if bounce or simultaneous presses cause unwanted behavior.

---

### Wiring and Interlock Logic Flow

```mermaid
flowchart TD
    A["Command: FWD or REV pressed"] --> B{"Stop, OL, E-stop healthy?"}
    B -- "No" --> X["Both contactors off"]
    B -- "Yes" --> C{"Opposite contactor off and aux feedback off?"}
    C -- "No" --> X
    C -- "Yes" --> D{"Dead-time delay elapsed?"}
    D -- "No" --> W["Wait; do not energize"]
    W --> D
    D -- "Yes" --> E["Energize selected contactor"]
    E --> F["Seal-in holds contactor"]
    F --> G["Aux NC contact opens opposite circuit"]
    G --> H{"STOP, OL trip, E-stop, or limit?"}
    H -- "No" --> F
    H -- "Yes" --> X
    X --> I["Wait for next command"]
    I --> A
```

---

### Worked Examples

#### Example 4: Current Check at Reversal

A 400 V, 11 kW motor has a nameplate full-load current $I_{FL} = 22$ A and locked-rotor current of about 7 times full load. During a plug reversal the stator current may approach locked-rotor values.

$$I_{LR} \approx 7 \times 22 = 154\ \text{A}$$

The branch-circuit protection must tolerate repeated surges of this magnitude without nuisance trips, while still protecting the circuit. Time-delay fuses and motor-rated breakers are chosen for this reason. The overload relay (trip class 10 or 20, depending on the application) must ride through the brief reversal current. [Inference] Actual locked-rotor ratios vary by motor design class (NEMA A/B/C/D or IEC equivalents) and are listed on the nameplate or data sheet.

**Output**

```text
Locked-rotor current estimate = ~154 A
Reversal surge may approach this value
```

#### Example 5: Coil Circuit Sequence Trace

State at start: F and R off, Stop and OL healthy, stop-before-reverse circuit.

| Step | Action | F coil | R coil | Reason |
| --- | --- | --- | --- | --- |
| 1 | Press FWD | ON | OFF | R aux NC closed; F energizes and seals in |
| 2 | Press REV while F running | ON | OFF | F aux NC open in R rung; R blocked |
| 3 | Press STOP | OFF | OFF | STOP NC opens both rungs |
| 4 | Press REV | OFF | ON | F aux NC closed again; R energizes and seals in |
| 5 | Press FWD while R running | OFF | ON | R aux NC open in F rung; F blocked |
| 6 | OL trips | OFF | OFF | OL NC opens |

#### Example 6: Reversing Count Limit

Motor data indicate a maximum of 60 plug reversals per hour on this load. A PLC counter increments on each reversal and a timer resets it hourly. If the counter exceeds 60 within a rolling hour, the program inhibits reversal and raises an alarm for a cool-down.

$$\text{Reversal rate} = \frac{N_{rev}}{\Delta t} \le 60\ \text{per hour}\ \Rightarrow\ \text{minimum average interval} = 60\ \text{s}$$

[Inference] The permitted number of reversals depends on motor thermal capacity and load inertia; the limit shown is only an example.

---

### Practical Design Checklist

| Item | Check |
| --- | --- |
| Motor data | Voltage, FLA, service factor, duty rating, reversing capability |
| Short-circuit protection | Sized per code and motor data |
| Contactors | Utilization category (AC-3 or AC-4), ampere rating, coil voltage |
| Overload relay | Range and trip class matched to the motor; placed after the contactors |
| Interlocking | Electrical (NC aux) plus mechanical where possible |
| Control scheme | 3-wire, stop-before-reverse or direct reverse, jog as needed |
| Time delay | Selected from coast-down time |
| Limits | End-of-travel limits per direction, fail-safe wiring |
| E-stop | Hardwired and independent of programmable logic |
| Phase protection | Phase monitor for loads sensitive to phase reversal or loss |
| Labeling | Wire numbers, phase sequence, terminal designations |
| Documentation | Schematic, I/O list, and the rule for rotation direction |
| Verification | Dry-run the control circuit with power circuit isolated; check rotation uncoupled |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| No interlock between F and R | Phase-to-phase short circuit when both are closed | Wire NC aux contacts, button interlocks, and a mechanical interlock |
| Interlock in software only | Output fault or program edit removes protection | Add hardwired NC aux interlock |
| Direct reversal of high-inertia loads | Heavy surge current, mechanical shock, overload trips | Stop-before-reverse, delay, brake, or VFD |
| Contactors sized for AC-3 only on frequent plugging duty | Short contact life, welding | Select for AC-4 duty or derate |
| Overload relay placed before the contactors | Does not protect correctly or requires two relays | Place after the reversing contactors |
| 2-wire control on a reversing load | Unexpected restart after power returns | Use a 3-wire circuit unless an automatic restart is safe |
| Wrong direction after maintenance | Swapped phases | Mark leads; verify rotation before coupling the load |
| Limit switches wired NO | Failure to stop on wire break | Wire limits as NC (fail-safe) |
| Stop button wired NO | Wire break defeats stopping | Wire Stop as NC |
| Dead time too short | Arc overlap between F and R contacts | Set the delay from measured coast-down, plus margin |
| Relying on a stop button as the emergency stop | Does not meet safety requirements | Use a hardwired E-stop per the applicable standard |
| Mixed phase sequence between the motor and a driven machine that has a specified direction (pumps, fans, screw conveyors) | Equipment damage or poor performance | Confirm rotation direction before coupling |
| Reversing a single-phase motor under power | Motor may not reverse, or start circuit damaged | Follow motor manufacturer instructions; reverse only at stop if required |

---

**Conclusion**

Forward and reverse motor control combines a two-contactor power circuit (two phases swapped between F and R) with a control circuit that guarantees only one contactor can be closed at a time. Reliable designs layer protection: NC pushbutton interlocks, NC auxiliary-contact interlocks, and mechanical interlocks, together with an overload relay downstream of the contactors, hardwired emergency stop, 3-wire control, limit switches, and a delay or stop-before-reverse rule to manage plugging stress. A PLC can implement the same logic, but should keep hardware interlocks and safety functions independent of software. Ratings, wiring rules, and safety requirements depend on the motor, the load, local codes, and applicable standards, so verify them against equipment documentation and the governing regulations for the installation.

**Related Topics**

- Direct-on-line (DOL) motor starter circuits
- Contactor and overload relay selection (AC-3, AC-4, trip classes)
- Seal-in (holding) circuits, 2-wire versus 3-wire control
- Star-delta and reversing star-delta starters
- Soft starters and reversing with solid-state devices
- Variable frequency drives: reverse command, ramps, and dynamic braking
- Motor braking methods: DC injection, plugging, mechanical brakes
- Interlocking and permissive logic in relay circuits
- Limit switches, proximity sensors, and end-of-travel protection
- Phase monitor relays and phase-sequence testing
- Emergency stop circuits and safety relays
- Lockout/tagout and electrical safety practices
- Motor protection: thermal overload, PTC thermistors, ground fault