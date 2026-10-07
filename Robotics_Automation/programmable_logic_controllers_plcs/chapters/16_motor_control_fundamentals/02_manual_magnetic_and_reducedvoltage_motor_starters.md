## Manual, Magnetic, and Reduced-Voltage Motor Starters


### Overview

A motor starter is an electrical device that connects a motor to its power supply, disconnects it, and provides overload protection. Starters differ in how they switch power (by hand or by an electromagnet) and in how much voltage they apply during start-up (full voltage or reduced voltage). PLCs interact with starters mainly through magnetic types: the PLC energizes a contactor coil through an output, and reads auxiliary contacts and overload status through inputs.

Three categories are covered here:

- **Manual starters**: operated by a person using a toggle, lever, or pushbutton mechanism.
- **Magnetic starters**: a contactor (electromagnetically operated switch) combined with an overload relay, controlled remotely by pilot devices or a PLC.
- **Reduced-voltage starters**: magnetic (or solid-state) starters that limit inrush current and starting torque by applying less than full line voltage while the motor accelerates.

**Key Points**

- A starter combines *switching* and *overload protection*. Short-circuit protection (fuses or circuit breakers) is provided separately, upstream of the starter.
- A three-phase induction motor drawing full voltage at standstill typically pulls about 5-8 times its full-load current (design-dependent, see the nameplate code letter or locked-rotor ratio). Reduced-voltage methods reduce this, at the cost of reduced starting torque.
- Starting torque is proportional to the square of the applied voltage ($T \propto V^2$), so reducing voltage cuts torque faster than current.

---

### Fundamental Concepts

#### Contactor vs. Starter

- A **contactor** is a heavy-duty, electromagnetically operated switch that makes and breaks power circuits. It has no overload protection by itself.
- A **motor starter** = contactor + overload relay (plus enclosure and often control devices).

#### Overload Relay vs. Short-Circuit Protection

| Device | Responds To | Purpose |
| --- | --- | --- |
| Overload relay | Sustained current above rated (inverse-time) | Protects motor windings from thermal damage |
| Fuse / motor circuit protector / circuit breaker | Very high fault currents | Protects conductors and equipment from short circuits and ground faults |

The overload relay must tolerate the brief starting inrush without tripping, but trip on sustained overcurrent. Required device sizing and coordination follow the applicable electrical code and manufacturer data (for example NEC in North America, IEC 60947 series for low-voltage switchgear and controlgear); consult the current standards and manufacturer tables for the installation.

#### Full-Load Amps and Service Factor

Overload relay settings are based on the motor nameplate full-load amps (FLA) and, where applicable, service factor. Exact settings depend on local code and the specific relay type [verify with applicable code and manufacturer documentation].

---

### Manual Motor Starters

#### Description

A manual starter uses a mechanical operator to close and open power contacts. It typically includes a thermal overload element. Once tripped by overload, it must be reset manually.

Common forms:

- **Toggle-switch or lever-type manual starters**: small single-phase or three-phase fractional-horsepower motors.
- **Pushbutton (start/stop) manual starters**: mechanical latch holds contacts closed until the stop button is pressed or the overload trips.
- **Manual motor protectors (motor-protective circuit breakers, MPCBs)**: combine manual switching, adjustable thermal overload, and magnetic short-circuit trip in one device, widely used in IEC installations.

#### Characteristics

| Feature | Detail |
| --- | --- |
| Control | Local only (operator at the device) |
| Voltage-loss behavior | Depends on the design. Many manual starters remain closed after a power interruption (no low-voltage release), so the motor may restart when power returns, which can be hazardous |
| Remote/PLC control | Not possible without adding accessories (shunt trip, auxiliary contacts) |
| Cost | Low |
| Typical use | Small drills, grinders, fans, pumps, conveyors needing no automation |

#### Advantages and Limitations

**Advantages**

- Simple, inexpensive, no control power required.
- Positive visual indication of on/off state.

**Limitations**

- No remote start/stop, no interlocking, no automatic sequencing.
- Manual starters generally offer limited or no undervoltage protection, so unexpected restarts are a safety concern (behavior varies by model).
- Not suitable for frequent operation.

#### PLC Integration of Manual Starters

Manual starters are normally not PLC-controlled, but a PLC can *monitor* them via auxiliary contacts (on/off status, trip signal) wired to digital inputs. MPCBs offer auxiliary contact blocks and signaling contacts for this purpose.

---

### Magnetic Motor Starters

#### Construction

A magnetic starter has these main parts:

1. **Contactor power poles**: three main poles (L1-T1, L2-T2, L3-T3) carrying motor current.
2. **Electromagnetic coil**: when energized, the magnetic circuit pulls in the armature, closing the power contacts. When de-energized, a spring returns the contacts to open.
3. **Auxiliary contacts**: normally open (NO) and normally closed (NC) contacts used for holding (seal-in), interlocking, and status feedback.
4. **Overload relay**: thermal (bimetallic or melting alloy) or electronic; includes an NC contact (95-96) in series with the coil circuit and often an NO contact (97-98) for alarm indication.
5. **Enclosure**: NEMA or IP rated, matched to the environment.

#### Operating Principle

```mermaid
flowchart LR
    A[Start command] --> B[Coil energized]
    B --> C[Armature pulled in]
    C --> D[Main contacts close]
    D --> E[Motor runs]
    F[Stop command or overload trip] --> G[Coil de-energized]
    G --> H[Spring opens contacts]
    H --> I[Motor stops]
```

#### Coil Behavior and Voltage Considerations

- Coils are available in various control voltages (24 V DC, 24 V AC, 120 V AC, 230 V AC, and others).
- The coil draws a high **inrush** current while the armature is open, then a lower **sealed** (holding) current once closed.
- If control voltage drops significantly, the contactor drops out (low-voltage release). Because contact closure is under coil control, magnetic starters restart only when a new command is given (in a *three-wire* circuit) or automatically (in a *two-wire* circuit).

#### Two-Wire vs. Three-Wire Control

| Feature | Two-Wire Control | Three-Wire Control |
| --- | --- | --- |
| Devices | Maintained contact (switch, thermostat, float, or PLC output) | Momentary START (NO) and STOP (NC) pushbuttons with a holding contact |
| Behavior after power loss | Motor restarts automatically when power returns and the command is still present | Motor stays stopped until START is pressed again (low-voltage protection) |
| Typical use | Automatic process control (level, pressure, temperature) | Operator-controlled equipment where unexpected restart is hazardous |
| PLC relevance | A PLC output can act as a maintained contact | The PLC program implements the seal-in in software |

**Example: Hardwired Three-Wire Start/Stop Circuit**

```plaintext
L1 ----[Fuse]----+---------------------------------+
|                                 |
             [STOP NC]--+--[START NO]--+--[OL NC]--[M coil]--- L2
|              |
                        +--[M aux NO]--+   (seal-in)
```

Sequence:

1. Press START: current flows through STOP (closed), START (closed), OL contact (closed), and coil M.
2. Coil M energizes, closing main contacts and the M auxiliary NO seal-in contact.
3. Releasing START does not drop out the coil because the seal-in path holds the circuit.
4. Pressing STOP, or an overload trip opening the OL contact, breaks the circuit and drops out the coil.

#### Same Logic in a PLC (Ladder Logic Concept)

In a PLC-based version, pilot devices connect to inputs, and the contactor coil connects to an output. Example symbolic addresses:

```plaintext
Inputs:   I:STOP_PB   (NC pushbutton wired, TRUE when not pressed)
          I:START_PB  (NO pushbutton)
          I:OL_OK     (Overload relay NC contact, TRUE when healthy)
          I:M_FB      (Contactor auxiliary NO feedback)
Output:   Q:M_COIL

Rung 1:
|  I:START_PB   I:STOP_PB   I:OL_OK              Q:M_COIL  |
|----] [---+-----] [--------] [-----------------( )--------|
|          |                                              |
|  Q:M_COIL|                                              |
|----] [---+                                              |
```

**Key Points**

- Wiring the STOP pushbutton and the overload contact as **NC contacts read as TRUE when healthy** provides fail-safe behavior: a broken wire reads as a stop or fault.
- The PLC output is not a substitute for the emergency stop circuit. Emergency stop functions are typically implemented with safety-rated hardware (safety relays or safety PLCs), following the applicable functional-safety standards.
- Feedback contact `I:M_FB` enables the PLC to detect *fail-to-start* (command on, no feedback after a timeout) and *welded contact* (command off, feedback still on) conditions.

#### Structured Text Version with Feedback Supervision

```iecst
// Motor starter control with feedback supervision
VAR
    bStartPB    : BOOL;   // NO pushbutton
    bStopPB_OK  : BOOL;   // NC pushbutton, TRUE = not pressed
    bOL_OK      : BOOL;   // Overload contact, TRUE = healthy
    bFeedback   : BOOL;   // Contactor aux contact
    bRunCmd     : BOOL;   // Output to contactor coil
    tonStartFb  : TON;    // Feedback timeout timer
    tonStopFb   : TON;
    bFailToStart: BOOL;
    bWelded     : BOOL;
END_VAR

// Seal-in start/stop logic
bRunCmd := (bStartPB OR bRunCmd) AND bStopPB_OK AND bOL_OK AND NOT bFailToStart AND NOT bWelded;

// Fail-to-start: command on but no feedback within 2 seconds
tonStartFb(IN := bRunCmd AND NOT bFeedback, PT := T#2s);
bFailToStart := tonStartFb.Q;

// Welded contact: command off but feedback still present after 2 seconds
tonStopFb(IN := NOT bRunCmd AND bFeedback, PT := T#2s);
bWelded := tonStopFb.Q;
```

Notes:

- Fault latching and reset logic (for example, requiring an operator reset before restart) are typically added in real applications.
- Timer parameters, latching behavior, and instruction syntax vary between PLC platforms.

#### Sizing: NEMA and IEC Ratings

| System | Rating Basis | Examples |
| --- | --- | --- |
| NEMA | Size numbers based on horsepower and voltage (Size 00, 0, 1, 2, ... 9) | NEMA Size 1 is commonly rated for 10 hp at 460 V three-phase [verify against manufacturer table] |
| IEC | Utilization categories based on load type and duty | AC-3 (squirrel-cage motor starting and stopping while running), AC-4 (starting, plugging, jogging) |

IEC utilization category matters: a contactor rated for AC-3 will have a shorter service life if used for AC-4 duty (plugging or inching), which imposes higher make and break currents.

#### Reversing Magnetic Starters

To reverse a three-phase motor, two supply phases are swapped. A reversing starter uses two contactors (FWD and REV) whose power circuits are wired with two phases interchanged.

**Interlocking is mandatory** so that both contactors can never close simultaneously (a phase-to-phase short circuit):

- **Electrical interlock**: NC auxiliary contact of each contactor wired in series with the other's coil.
- **Mechanical interlock**: a physical linkage prevents both armatures from closing.
- **PLC software interlock**: program logic prevents both outputs energizing at once.

Best practice uses hardware interlocks in addition to software, because software alone cannot protect against a welded contact or a logic error.

```mermaid
flowchart TD
    A[FWD command] --> B{REV contactor off and
no feedback from REV?}
    B -- Yes --> C[Energize FWD coil]
    B -- No --> D[Inhibit FWD]
    E[REV command] --> F{FWD contactor off and
no feedback from FWD?}
    F -- Yes --> G[Energize REV coil]
    F -- No --> H[Inhibit REV]
```

```iecst
// Reversing logic with software interlock and dwell time
bFwdCmd := bFwdRequest AND NOT bRevCmd AND NOT bRevFeedback AND tonDwell.Q AND bOL_OK AND bStopOK;
bRevCmd := bRevRequest AND NOT bFwdCmd AND NOT bFwdFeedback AND tonDwell.Q AND bOL_OK AND bStopOK;

// Dwell timer: both contactors off for a minimum time before reversal
tonDwell(IN := NOT bFwdCmd AND NOT bRevCmd, PT := T#1s);
```

A **dwell time** allows the rotor to decelerate and the arc between contacts to extinguish before the opposite contactor closes, reducing plugging current stress.

#### Advantages and Limitations of Magnetic Starters

**Advantages**

- Remote control, automation, and PLC integration.
- Low-voltage release/protection (in three-wire circuits).
- Suitable for frequent operation and long service life.
- Flexible interlocking and sequencing.

**Limitations**

- Full-voltage starting produces high inrush current and starting torque, which can cause voltage dips or mechanical shock.
- Contact wear (arcing) over many operations; contacts require periodic inspection and replacement.
- Coil noise (hum) and pickup issues if control voltage sags.

---

### Reduced-Voltage Motor Starters

#### Why Reduce Voltage?

Reducing voltage during start-up:

- Limits **inrush current** and the voltage dip on the supply.
- Reduces **mechanical shock** to couplings, gears, belts, and driven equipment.
- May be required by the utility or plant electrical rules for larger motors.

The trade-off is lower **starting torque**. The reduced torque must still exceed the load torque throughout acceleration, otherwise the motor will not reach full speed (or will accelerate very slowly and overheat).

If the applied voltage is a fraction $k$ of rated voltage:

$$I_{start,motor} \approx k\, I_{LRC}$$



$$T_{start} \approx k^2\, T_{LRT}$$

where $I_{LRC}$ and $T_{LRT}$ are locked-rotor current and torque at full voltage (approximate, assuming a linear impedance model and no saturation).

#### Comparison of Reduced-Voltage Methods

| Method | Starting Voltage | Line Current at Start (approx.) | Starting Torque (approx.) | Transition | Notes |
| --- | --- | --- | --- | --- | --- |
| Primary resistor | Reduced by resistor drop | Reduced | Reduced (torque ∝ V²) | Closed | Smooth, resistors dissipate heat; less common today |
| Autotransformer | Tapped (commonly 50%, 65%, 80%) | Approximately $k^2$ of full-voltage current on the line side | Approximately $k^2$ | Open or closed depending on design | Better torque per line amp than Y-Δ |
| Wye-delta (star-delta) | $1/\sqrt{3}$ (58%) of line voltage per winding | About 1/3 of DOL line current | About 1/3 of DOL torque | Open or closed | Requires motor with six terminals accessible and delta-rated at line voltage |
| Part-winding | Only part of stator winding energized first | About 50-65% [design-dependent] | About 45-50% [design-dependent] | Closed | Requires dual-winding motor |
| Solid-state soft starter | Ramped by SCR firing angle | Adjustable, current-limit possible | Adjustable | Smooth | Bypass contactor commonly used after ramp; generates some harmonics during ramp |

The percentages above are typical textbook approximations; exact values depend on motor design and manufacturer data.

---

### Primary Resistor Starters

#### Principle

Resistors are inserted in series with each stator phase during start. The voltage drop across the resistors reduces the motor terminal voltage. As the motor accelerates and current falls, the voltage drop across the resistors decreases automatically, so motor voltage rises smoothly. After a timed interval, a run contactor shorts out the resistors and applies full voltage.

Sequence:

1. START: start contactor (S) closes with resistors in series.
2. Timer runs.
3. Timer expires: run contactor (R) closes, bypassing the resistors.
4. Start contactor drops out (in many designs), leaving the motor on full voltage.

Because it stays closed-transition (the motor is not disconnected at switchover), there is no open-transition current surge.

**Limitations**: energy is dissipated in the resistors, and resistor banks are bulky. Starting torque reduction may be significant.

---

### Autotransformer Starters

#### Principle

An autotransformer supplies a reduced voltage tap to the motor during start (for example, 65%). Because of transformer action, the line current is lower than the motor current by the same ratio:

$$I_{line} \approx k^2\, I_{LRC}$$



$$T_{start} \approx k^2\, T_{LRT}$$

For $k = 0.65$: line current is roughly 42% and starting torque roughly 42% of full-voltage values (approximation).

#### Sequence (Korndörfer type, closed transition)

1. Start contactor and autotransformer contactors close; motor sees reduced tap voltage.
2. Timer expires (or current drops).
3. Transformer contactor opens (in open-transition designs the motor is briefly disconnected), then the run contactor closes to apply full voltage.

**Key Points**

- Multiple taps (for example, 50%, 65%, 80%) allow adjustment to load and supply conditions.
- Closed-transition designs keep the motor energized during switchover to limit the transient current spike.
- Autotransformer starters are larger and costlier than wye-delta, but provide better starting torque per amp drawn from the line.

---

### Wye-Delta (Star-Delta) Starters

#### Principle

A motor whose windings are rated for the full line voltage in *delta* is started with its windings connected in *wye* (star). In wye, each winding sees $V_L/\sqrt{3}$, so phase current and torque are reduced:

$$V_{phase,Y} = \frac{V_L}{\sqrt{3}}$$



$$I_{line,Y} = \frac{1}{3}\, I_{line,\Delta}$$



$$T_Y = \frac{1}{3}\, T_\Delta$$

After the motor accelerates (typically to 80-90% of speed), the connection is switched to delta for full-voltage running.

#### Contactor Arrangement

Three contactors are used:

| Contactor | Function |
| --- | --- |
| K1 (Main) | Connects line to motor terminals U1, V1, W1 |
| K2 (Star) | Shorts terminals U2, V2, W2 together (wye point) |
| K3 (Delta) | Connects U2-V1, V2-W1, W2-U1 (delta configuration) |

K2 and K3 must **never be closed simultaneously**, because that would short-circuit the supply lines. Both hardware (mechanical/electrical) and software interlocks are used.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Star: Start command (K1 + K2 close)
    Star --> Transition: Star timer expires
    Transition --> Delta: K2 opens, short delay, K3 closes
    Delta --> Stopped: Stop or overload trip
    Star --> Stopped: Stop or overload trip
```

#### Open-Transition Behavior

In the standard open-transition wye-delta starter, the motor is briefly disconnected while K2 opens and K3 closes. During that interval the motor's residual flux decays, and on reconnection a transient current spike can occur, which may approach DOL levels if the rotor has slowed appreciably or if switching is mistimed. A short delay (commonly tens of milliseconds) is inserted between K2 opening and K3 closing to ensure the star contactor has fully opened. Closed-transition variants using resistors exist to reduce this transient.

#### PLC Program: Wye-Delta Sequence

```iecst
// Wye-Delta starter sequence
VAR
    bStartReq     : BOOL;
    bStopOK       : BOOL;   // NC stop, TRUE = not pressed
    bOL_OK        : BOOL;
    bK1_Main      : BOOL;   // Output: main contactor
    bK2_Star      : BOOL;   // Output: star contactor
    bK3_Delta     : BOOL;   // Output: delta contactor
    bK2_FB, bK3_FB: BOOL;   // Contactor feedbacks
    bRunning      : BOOL;   // Run request latch
    tonStar       : TON;    // Star time
    tonChange     : TON;    // Changeover dead time
    bStarDone     : BOOL;
END_VAR

// Latch run request
bRunning := (bStartReq OR bRunning) AND bStopOK AND bOL_OK;

// Star phase timer
tonStar(IN := bRunning, PT := T#8s);
bStarDone := tonStar.Q;

// Changeover dead time after star drops out
tonChange(IN := bStarDone AND NOT bK2_FB, PT := T#100ms);

// Contactor outputs with mutual interlocks
bK1_Main  := bRunning;
bK2_Star  := bRunning AND NOT bStarDone AND NOT bK3_Delta AND NOT bK3_FB;
bK3_Delta := bRunning AND bStarDone AND tonChange.Q AND NOT bK2_Star AND NOT bK2_FB;
```

**Example Timing Notes**

- The star time (8 s here) is application-specific. It should be long enough for the motor to reach near-rated speed and short enough to avoid overheating in star. Commissioning measurements (current and speed) determine the final value.
- Changeover dead time is commonly tens to a few hundred milliseconds depending on contactor characteristics [verify with the contactor manufacturer].

#### Requirements and Limitations

- Motor must have all six winding terminals brought out and be wound for delta operation at the line voltage.
- The load must be able to start with about one-third of normal starting torque. Loaded conveyors, compressors, and crushers may not meet this. Fans and centrifugal pumps commonly do.
- Best suited to applications with low starting load torque and long acceleration acceptable.

---

### Part-Winding Starters

#### Principle

Some motors have two identical parallel stator windings (for example, dual-voltage motors wired for the lower voltage). At start, only one winding is energized (commonly half or roughly 50-60% of the winding capability). After a short delay (typically one to a few seconds), the second winding is connected in parallel.

**Characteristics**

- Requires a **part-winding-start** motor (or a suitable dual-voltage motor rated for this duty).
- Only two contactors are required.
- Starting current is about 65% of DOL and starting torque about 45-50% [design-dependent].
- The delay before energizing the second winding should be short. Prolonged operation on the first winding alone can cause overheating and abnormal noise or vibration.

---

### Solid-State (Soft) Starters

#### Principle

A soft starter uses back-to-back SCRs (thyristors) in each phase. By controlling the firing angle, it gradually raises the RMS voltage applied to the motor from an initial level to full voltage, following a programmed ramp. Once at full voltage, a **bypass contactor** commonly closes across the SCRs to eliminate SCR conduction losses.

Common features:

| Feature | Description |
| --- | --- |
| Voltage ramp | Initial voltage and ramp time set by parameters |
| Current limit | Limits maximum current during start |
| Kick start | Short high-voltage pulse to break away high-friction loads |
| Soft stop | Ramps voltage down for smoother stopping of pumps (reduces water hammer) |
| Protection | Overload, phase loss, phase imbalance, SCR overtemperature, shorted SCR |
| Communications | Many models support industrial network interfaces |

#### PLC Integration

Typical interface signals:

- **Run/Start command** (digital output from PLC, or a network command bit).
- **Fault status** (digital input).
- **Up-to-speed / bypass status** (digital input).
- Optional analog outputs for motor current, and network parameters for ramp and limit settings.

**Key Points**

- A soft starter does not provide continuous speed control. It only controls the start (and optionally stop) profile. For adjustable speed operation, a variable frequency drive is used instead.
- Non-linear SCR switching generates harmonic currents during the ramp; the bypass contactor removes this during steady-state running.
- Some soft starters allow use of an isolation contactor upstream for complete disconnection, and it should be evaluated per the local codes and product manual.

---

### Comparison of Starting Methods

| Method | Inrush Reduction | Torque at Start | Cost | Complexity | Typical Applications |
| --- | --- | --- | --- | --- | --- |
| DOL (magnetic) | None | 100% | Lowest | Very low | Small motors, stiff supplies |
| Primary resistor | Moderate | Reduced (V²) | Moderate | Moderate | Smooth start, legacy installations |
| Autotransformer | Good | Reduced (k²), better than Y-Δ per amp | High | Moderate to high | Large motors, compressors, crushers |
| Wye-delta | Good (about 1/3) | About 1/3 | Moderate | Moderate | Fans, centrifugal pumps, unloaded start |
| Part-winding | Moderate (about 60-65%) | About 45-50% | Low to moderate | Low | Dual-winding motors |
| Soft starter | Adjustable | Adjustable | Moderate to high | Configurable | Pumps, fans, conveyors |
| VFD | Very good | Full torque possible at low current | Highest | High | Speed-controlled and high-duty applications |

```mermaid
flowchart TD
    A[Select starting method] --> B{Supply able to tolerate DOL inrush?}
    B -- Yes --> C{Frequent starts or remote control?}
    C -- Yes --> D[Magnetic DOL starter]
    C -- No --> E[Manual starter for small motors]
    B -- No --> F{Speed control needed?}
    F -- Yes --> G[VFD]
    F -- No --> H{Load torque at start low?}
    H -- Yes --> I[Wye-delta or soft starter]
    H -- No --> J[Autotransformer or soft starter with current limit]
```

---

### Worked Example: Comparing Starting Currents

A 460 V, 3-phase, 50 hp motor has FLA = 65 A and a locked-rotor current of 6 × FLA.

1. Full-voltage (DOL) locked-rotor current:

$$I_{LRC} = 6 \times 65 = 390 \text{ A}$$

2. Autotransformer at 65% tap (line-side current):

$$I_{line} \approx 0.65^2 \times 390 = 0.4225 \times 390 \approx 165 \text{ A}$$

Motor starting torque is approximately $0.4225 \times T_{LRT}$.

3. Wye-delta starting (line current):

$$I_{line,Y} = \frac{390}{3} = 130 \text{ A}$$

Starting torque is approximately one-third of DOL.

4. Primary resistor: if resistors reduce motor voltage to 65% at the instant of start, motor current is about $0.65 \times 390 \approx 254$ A (the line current equals motor current since there is no transformer action), and torque is about $0.4225\, T_{LRT}$.

**Output**

| Method | Approx. Line Current at Start | Approx. Starting Torque (% of DOL) |
| --- | --- | --- |
| DOL | 390 A | 100% |
| Autotransformer (65% tap) | about 165 A | about 42% |
| Wye-delta | about 130 A | about 33% |
| Primary resistor (65% at motor) | about 254 A | about 42% |

**Conclusion**: the autotransformer delivers the same starting torque as the primary resistor method with much lower line current, and wye-delta gives the lowest line current here at the price of the lowest starting torque. These figures are idealized estimates. Real values depend on motor design, saturation, and source impedance.

---

### PLC Integration Best Practices

#### Typical I/O per Starter

| Signal | Type | Purpose |
| --- | --- | --- |
| Run command | Digital output | Energize contactor coil (through interposing relay if the coil exceeds output rating) |
| Contactor feedback | Digital input | Confirm contact state; detect fail-to-start or welded contacts |
| Overload trip | Digital input | Status/alarm from overload relay |
| Local/Remote (HOA) selector | Digital inputs | Hand-off-auto selection |
| Motor current | Analog input (optional) | Load monitoring, dry-run and jam detection |

#### Design Recommendations

- Use **interposing relays** or contactor-rated outputs when PLC output modules cannot handle coil inrush current.
- Use **surge suppression** (RC snubbers, diodes for DC coils, varistors) across coils to protect PLC outputs and reduce electrical noise.
- Keep **emergency stop and safety functions** in hardware-based safety circuits or safety-rated controllers, independent of standard PLC logic.
- Implement **feedback supervision** with timeouts, and require a manual reset after a fault before restart.
- Apply **starts-per-hour limiting** and minimum off-time so that repeated starts do not overheat the motor or reduce contactor life.
- For sequences involving multiple large motors, use **staggered starting** to avoid simultaneous inrush events.
- Apply **lockout/tagout (LOTO)** and isolation devices per applicable safety regulations when maintaining starter circuits.

---

### Troubleshooting Guide

| Symptom | Possible Cause | Suggested Check |
| --- | --- | --- |
| Contactor does not pull in | No control power, open overload contact, open stop circuit, failed coil | Measure coil voltage; check OL and stop circuit continuity |
| Contactor chatters | Low control voltage, loose wiring, worn or dirty magnet faces | Measure coil voltage during pickup; inspect magnet faces |
| Contactor hums loudly | Dirty or damaged armature faces, broken shading ring (AC coils) | Inspect and clean magnet faces, replace if damaged |
| Overload trips at start | Overload setting too low, wrong trip class, excessive load inertia | Verify FLA setting and class against the nameplate and load |
| Overload trips after running | Sustained overload, single-phasing, low voltage, high ambient | Measure phase currents and voltages |
| Motor hums, does not start | Single-phasing, blown fuse, open contact pole | Check all three phases at the load side |
| Contacts welded | Excessive inrush, short-circuits, plugging duty above rating | Replace contacts or contactor; investigate root cause |
| Wye-delta trips on changeover | Star time too short, motor not at speed, dead-time too short | Measure current and speed during start; adjust timers |
| Coil burns out | Overvoltage, wrong coil voltage, armature not seating fully | Verify coil rating, mechanical freedom of armature |

All troubleshooting on energized equipment must follow applicable electrical safety rules and use appropriate personal protective equipment. De-energize and verify zero energy before touching power terminals.

---

### Summary

- **Manual starters** offer basic switching and overload protection with local operation only; many do not provide low-voltage release.
- **Magnetic starters** use an electromagnetic contactor and overload relay, enabling remote and PLC control, seal-in logic, interlocking, and feedback supervision.
- **Reduced-voltage starters** (primary resistor, autotransformer, wye-delta, part-winding, and solid-state) limit inrush current and mechanical shock, at the expense of starting torque, which scales roughly with the square of applied voltage.
- Selection depends on the supply capacity, load torque profile, duty cycle, cost, and whether speed control is required.
- In PLC systems, keep protection and safety functions in hardware, supervise contactor feedback, and implement correct interlocks and timing.

**Related Topics**

- Variable frequency drive (VFD) fundamentals and PLC integration
- Overload relay classes, settings, and electronic motor protection relays
- Motor control centers (MCCs) and intelligent MCC networking
- Hand-Off-Auto (HOA) control circuits and local/remote logic
- Jogging, plugging, and dynamic braking circuits
- Soft starter parameter configuration and communications
- Interlocking, sequential start/stop, and staggered motor start programming
- Motor protection: phase-loss, undervoltage, and ground-fault detection
- Safety-rated motor disconnection (STO and safety contactors)
- Predictive maintenance using motor current and contactor cycle counting