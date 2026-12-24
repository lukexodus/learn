## Control Circuits Versus Power Circuits


### Overview

An electrical machine installation is built from two functionally distinct circuit types:

- The **power circuit** (also called the main circuit or load circuit) carries the energy that does the actual work: it feeds motors, heaters, solenoid valves, lamps, and other loads.
- The **control circuit** carries the low-energy signals that decide *when* and *how* the power circuit operates: pushbuttons, selector switches, limit switches, relay and contactor coils, timers, pilot lights, and PLC I/O.

A contactor is the bridge between the two: a small control signal energizes its coil, and its power contacts switch a much larger current. This separation is the foundation of relay logic and of PLC-based control.

| Aspect | Power Circuit | Control Circuit |
| --- | --- | --- |
| Purpose | Delivers energy to the load | Decides when the load is energized |
| Typical voltage | 208–690 V AC three-phase, or DC bus | 24 V DC, 24 V AC, 120 V AC, 230 V AC |
| Typical current | Amperes to hundreds of amperes | Milliamperes to a few amperes |
| Conductors | Larger cross-section, per load current | Smaller cross-section, per control current |
| Devices | Disconnects, breakers, fuses, contactors (power poles), overload relays, drives, motors | Pushbuttons, selector switches, limit switches, sensors, relay coils, timers, PLC I/O |
| Protection | Short-circuit and overload protection | Control-circuit overcurrent protection (fuses, small breakers) |
| Failure consequence | Equipment damage, fire, shock | Loss of control, unintended motion, nuisance stops |
| Typical wire color convention (varies by region and standard) | Black or L1/L2/L3 colors | Red (AC control), blue (DC control), per local practice |

**Key Points**

- The two circuits share the same machine but have different voltages, currents, conductor sizes, protection requirements, and safety roles.
- Control circuits use low-power devices so operators and sensors can be small, inexpensive, and safer to handle.
- Many installation rules (conductor sizing, protection, grounding, separation, labeling) differ between the two. Requirements depend on the governing code and standard (for example, NEC/NFPA 70, NFPA 79, IEC 60204-1) and on the jurisdiction. Confirm them for each installation.

---

### Power Circuits

#### Function and Components

A power circuit conducts the full load current from the supply to the load. For a standard three-phase motor starter, the power path is:

```text
Supply (L1, L2, L3)
   -> Disconnect / Main switch
   -> Short-circuit protective device (fuses or motor circuit breaker)
   -> Contactor power poles (1/L1-2/T1, 3/L2-4/T2, 5/L3-6/T3)
   -> Overload relay (thermal or electronic)
   -> Motor (U, V, W)
```

| Component | Role |
| --- | --- |
| Disconnect switch | Isolates the machine from the supply for maintenance (lockout/tagout point) |
| Fuses or circuit breaker | Interrupt short-circuit currents; also provide branch-circuit protection |
| Contactor power contacts | Make and break the load current under command of the coil |
| Overload relay | Protects the motor from sustained overcurrent |
| Variable frequency drive (VFD) or soft starter | Controls motor speed or starting current |
| Motor or other load | Converts electrical energy into work |
| Power terminals and busbars | Distribute energy within the panel |

#### Design Considerations

- **Conductor sizing** follows the load's full-load current, with factors for ambient temperature, grouping, and insulation rating. Rules vary by code.
- **Short-circuit rating** of the panel and components (SCCR/Icc) must exceed the available fault current at the installation point.
- **Contactor selection** follows the load's utilization category (IEC 60947-4-1): AC-1 for resistive loads, AC-3 for starting and stopping squirrel-cage motors, AC-4 for plugging and inching.
- **Voltage drop and thermal limits** affect long runs and heavily loaded conductors.
- **Harmonics and EMI**: VFD outputs and large switched loads generate noise that can couple into nearby control wiring.

**Example 1: Full-load current of a three-phase motor.**

$$I = \frac{P}{\sqrt{3}\,V\,\eta\,\cos\varphi}$$

For a 7.5 kW motor at 400 V with efficiency $\eta = 0.90$ and power factor $\cos\varphi = 0.85$:

$$I = \frac{7500}{1.732 \times 400 \times 0.90 \times 0.85} = \frac{7500}{530.0} = 14.2\ \text{A}$$

Use the **nameplate** full-load current for the real installation, since this calculation is only an estimate.

**Output**

```text
Estimated FLC = 14.2 A
Select contactor AC-3 rating >= nameplate FLA
Set overload relay to nameplate FLA
```

---

### Control Circuits

#### Function and Components

A control circuit processes operator commands, sensor states, and interlock conditions, and produces output signals that energize contactor coils, solenoids, and indicator lamps. It carries little power but implements all the machine's logic.

| Component | Role |
| --- | --- |
| Control transformer or DC power supply | Provides the control voltage, isolated from the power circuit |
| Control fuses or miniature breakers | Protect control wiring and the transformer secondary |
| Pushbuttons and selector switches | Operator inputs |
| Limit switches, proximity sensors, photoeyes | Position and process feedback |
| Auxiliary and overload contacts | Status and interlock signals |
| Relay and contactor coils | Output devices that drive the power circuit |
| Timers and counters | Time- and count-based logic |
| Pilot lamps and horns | Operator indication |
| PLC inputs and outputs | Programmable replacement for hard-wired logic |

#### Control Circuit Ladder Diagram

A control circuit is conventionally drawn as a **ladder diagram**: two vertical rails (L1 and L2, or +24 V and 0 V) with horizontal rungs. Each rung contains input devices (contacts) on the left and an output device (coil or lamp) on the right.

```text
 L1 ------------------------------------------------------------ L2

 Rung 1: 3-wire start/stop of a motor contactor

 L1 --[ STOP NC ]--[ OL NC ]--+--[ START NO ]--+--( M coil )-- L2
|                |
                              +--[ M aux NO ]--+
```

Rung operation:

1. STOP (NC) and OL (NC) are closed in normal conditions, giving a continuous path from L1.
2. Pressing START (NO) completes the path and energizes the coil M.
3. The M auxiliary NO contact closes in parallel with START, **sealing in** (holding) the coil after START is released.
4. Pressing STOP or an overload trip opens the series path and drops out the coil.

#### Control Voltage Selection

| Control Voltage | Advantages | Considerations |
| --- | --- | --- |
| 24 V DC | Common with PLCs and sensors; low shock hazard; no coil hum; unaffected by long-wire capacitance | Needs a DC power supply; voltage drop over long runs |
| 24 V AC | Safe low voltage; simple transformer | Coil inrush and holding current differ; limited PLC compatibility |
| 120 V AC | Widely used in North American panels; standard devices | Higher shock energy than 24 V; capacitive coupling can cause false signals in long wire runs |
| 230 V AC | Common in IEC regions for direct control | Higher shock risk; follows local regulations |
| Line voltage (direct) | No transformer needed | Hazard to operators; often restricted by standards for operator-accessible circuits |

Standards often prefer or require a control transformer (or a safe low-voltage supply) so that control devices operate at reduced voltage and are isolated from the line. Exact limits depend on the applicable standard. [Inference] Confirm control voltage requirements against the governing standard for the machine type.

#### Control Transformer Sizing

A control transformer must handle the steady-state load of all energized coils and lamps, and the **inrush** of coils at pickup, without excessive voltage dip.

$$S_{required} \ge S_{steady} + S_{inrush\ (largest\ coil\ increment)}$$

**Example 2: Control transformer.** A panel has three contactors with sealed (holding) burden of 8 VA each and an inrush of 80 VA each, plus six pilot lamps at 2 VA each, and a relay bank at 12 VA total. The worst case is the simultaneous pickup of one contactor while all others are sealed:

- Steady load, all sealed: $3(8) + 6(2) + 12 = 48$ VA
- Added inrush of one contactor above its sealed value: $80 - 8 = 72$ VA
- Worst-case peak: $48 + 72 = 120$ VA

A 150 VA or 200 VA transformer is a reasonable selection after considering regulation and allowing margin. [Inference] Transformer manufacturers publish inrush and regulation data; use them where available, and consider whether several contactors can pick up together.

**Output**

```text
Sealed load      = 48 VA
Peak with inrush = 120 VA
Selected size    = 150 VA or larger (confirm with manufacturer data)
```

#### Control Circuit Protection

- The **secondary** of the control transformer is protected with a fuse or breaker rated for the secondary current and the wire rating.
- The **primary** is protected by a fuse or breaker sized per the transformer data and applicable code (primary protection requirements differ between jurisdictions).
- One side of the secondary is commonly **bonded to ground** (grounded control circuit), so a single ground fault on the control side becomes an overcurrent that opens the fuse rather than energizing a coil. Alternatively, an **ungrounded** control system with ground-fault monitoring is used in some designs. Requirements depend on the standard.

**Key Points**

- Fuse the *hot* side(s), and place the **coil** on the grounded side of the circuit so that a ground fault cannot bypass the control contacts and energize the coil.
- Place switching contacts (STOP, START, limits, OL) between the hot side and the coil, and the coil directly on the return side.

---

### Interaction Between Control and Power Circuits

The contactor couples the two circuits while keeping them electrically separated:

| Contactor Element | Circuit | Description |
| --- | --- | --- |
| Coil (A1–A2) | Control | Draws a small current at control voltage |
| Main (power) contacts (1-2, 3-4, 5-6) | Power | Switch the load current |
| Auxiliary contacts (NO/NC, for example 13-14, 21-22) | Control | Provide feedback, seal-in, and interlocking |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" fill="none" stroke="currentColor" stroke-width="2" font-family="sans-serif" font-size="13">
<text x="10" y="22" fill="currentColor" stroke="none" font-weight="bold">Power Circuit and Control Circuit Linked by a Contactor (svg_diagram)</text>
<text x="40" y="55" fill="currentColor" stroke="none" font-weight="bold">POWER CIRCUIT</text>
<text x="60" y="80" fill="currentColor" stroke="none">L1</text>
<text x="110" y="80" fill="currentColor" stroke="none">L2</text>
<text x="160" y="80" fill="currentColor" stroke="none">L3</text>
<line x1="68" y1="88" x2="68" y2="120" />
<line x1="118" y1="88" x2="118" y2="120" />
<line x1="168" y1="88" x2="168" y2="120" />
<rect x="45" y="120" width="145" height="30" />
<text x="62" y="140" fill="currentColor" stroke="none">Fuses / Breaker</text>
<line x1="68" y1="150" x2="68" y2="185" />
<line x1="118" y1="150" x2="118" y2="185" />
<line x1="168" y1="150" x2="168" y2="185" />
<rect x="45" y="185" width="145" height="40" />
<text x="62" y="209" fill="currentColor" stroke="none">M power contacts</text>
<line x1="68" y1="225" x2="68" y2="250" />
<line x1="118" y1="225" x2="118" y2="250" />
<line x1="168" y1="225" x2="168" y2="250" />
<rect x="45" y="250" width="145" height="28" />
<text x="72" y="269" fill="currentColor" stroke="none">Overload relay</text>
<line x1="118" y1="278" x2="118" y2="298" />
<circle cx="118" cy="318" r="18" />
<text x="110" y="323" fill="currentColor" stroke="none">M</text>
<text x="300" y="55" fill="currentColor" stroke="none" font-weight="bold">CONTROL CIRCUIT</text>
<line x1="300" y1="75" x2="650" y2="75" />
<text x="655" y="79" fill="currentColor" stroke="none">L1c</text>
<line x1="300" y1="75" x2="300" y2="115" />
<rect x="285" y="115" width="30" height="30" />
<text x="270" y="108" fill="currentColor" stroke="none">STOP (NC)</text>
<line x1="300" y1="145" x2="300" y2="175" />
<rect x="285" y="175" width="30" height="30" />
<text x="325" y="195" fill="currentColor" stroke="none">OL (NC)</text>
<line x1="300" y1="205" x2="300" y2="240" />
<line x1="300" y1="240" x2="430" y2="240" />
<rect x="430" y="225" width="40" height="30" />
<text x="425" y="218" fill="currentColor" stroke="none">START (NO)</text>
<line x1="470" y1="240" x2="540" y2="240" />
<circle cx="560" cy="240" r="20" />
<text x="550" y="245" fill="currentColor" stroke="none">M</text>
<line x1="580" y1="240" x2="620" y2="240" />
<line x1="620" y1="240" x2="620" y2="320" />
<line x1="300" y1="320" x2="650" y2="320" />
<text x="655" y="324" fill="currentColor" stroke="none">L2c</text>
<line x1="620" y1="320" x2="650" y2="320" />
<path d="M215 205 C 260 205, 380 290, 545 262" stroke-dasharray="6 4" />
<text x="305" y="345" fill="currentColor" stroke="none">Dashed: coil M closes the power contacts (magnetic coupling, no electrical connection)</text>
</svg>

**Key Points**

- The coil and the power contacts are **galvanically isolated**: the control signal operates the power contacts magnetically, so a fault on one side does not directly place line voltage on the other.
- The overload relay straddles both circuits: its heater or current sensors sit in the power circuit, while its NC auxiliary contact sits in the control circuit.
- The motor's **line voltage** and the control voltage can be completely different (for example, 400 V motor, 24 V control).

---

### Wiring, Layout, and Installation Practices

| Practice | Power Circuit | Control Circuit |
| --- | --- | --- |
| Conductor size | Sized from the load current | Often 0.75–1.5 mm² (about 18–16 AWG), depending on current and code |
| Insulation rating | Matches line voltage | Matches control voltage (but often higher for mixed raceways) |
| Color coding | Phase colors per local practice | Distinct control colors (for example, red for AC control, blue for DC control, orange for foreign voltage) per standard |
| Wire numbering | Terminal-based (L1, T1) | Sequential or device-based, shown on the schematic |
| Routing | Separate wire ducts | Segregated from power wiring, crossing at right angles where unavoidable |
| Shielding | VFD output cable often needs shielded cable | Analog and communication cables use shielded twisted pair |
| Terminal blocks | Heavy-duty, high-current | Compact, often with fuse or disconnect terminals |
| Documentation | Power schematic and single-line diagram | Control schematic (ladder), I/O list, terminal plan |

**Separation and EMI**

- Keep control wiring physically separated from power and VFD output wiring, in different wire ducts or with a barrier. Where the circuits must cross, cross at 90°.
- Use shielded and twisted cable for analog signals and fieldbus, with the shield grounded per the manufacturer's instruction (typically one end for low-frequency noise, both ends in some high-frequency installations).
- Add **surge suppression** across inductive coils (RC snubbers, varistors, or flyback diodes on DC coils), because switching a coil produces a voltage spike that can disturb electronics and shorten contact life.

$$V_{spike} = L\,\frac{di}{dt}$$

When a coil's current is interrupted quickly, $di/dt$ is large and the inductance $L$ generates a high voltage. A DC coil with a flyback diode limits this spike to about one diode drop above the supply rail.

**Example 3: Flyback diode.** A 24 V DC relay coil of 1.2 kΩ carries $24/1200 = 20$ mA. Without a diode, opening the controlling contact can produce a spike in the hundreds of volts, depending on coil inductance. A diode placed across the coil (cathode to the positive terminal) provides a path for the decaying current. [Inference] A diode on the coil lengthens the drop-out time of the relay, so a diode plus Zener or a resistor in series may be used when fast release matters.

**Panel Layout**

- Group power devices (disconnect, breaker, contactors, drives) in one zone and control devices (PLC, relays, power supplies, terminals) in another, with room for heat dissipation.
- Keep control-voltage transformers and power supplies away from sensitive analog modules to reduce magnetic and thermal interference.
- Maintain the minimum clearances and creepage distances required by the component ratings and applicable standards.

---

### Protection and Safety Differences

| Topic | Power Circuit | Control Circuit |
| --- | --- | --- |
| Short-circuit protection | Fuses or magnetic breakers sized to the branch circuit and motor | Control fuse or miniature breaker on the transformer secondary |
| Overload protection | Thermal or electronic overload relay | Generally not needed for coils, but supply must tolerate inrush |
| Ground-fault protection | Per code (GFCI/RCD where required) | Grounded secondary, or insulation monitor on ungrounded systems |
| Isolation | Disconnect with lockout/tagout | Transformer isolation; control voltage may remain energized from another source (foreign voltage) |
| Shock hazard | High: treat as hazardous | Lower, but 120–230 V control can still be dangerous |
| Emergency stop | Removes power from hazardous motion (de-energizing contactors or using safe torque off) | E-stop contacts are wired in the control circuit, hardwired and independent of the PLC program |

**Key Points**

- **Foreign (external) voltage**: control circuits that are fed from another source (a PLC output rack on a different supply, an interlock from a different panel) can stay energized after the main disconnect is opened. Mark and separate these conductors, and indicate them on the panel (often with orange wiring or labels).
- **Fail-safe design**: STOP, E-stop, overload, and safety limit contacts are wired normally closed so that a broken wire or a lost supply de-energizes the load.
- **Emergency stop** must act through hardwired safety circuits (safety relays or safety PLCs rated to the required performance level or SIL), not just through a standard PLC output. The category and performance level depend on the risk assessment and standard (for example, ISO 13849-1). [Inference] Specific requirements depend on the machine and jurisdiction.

---

### Control Circuit Variations

#### Two-Wire Control

A single maintained contact (thermostat, float switch, pressure switch, selector) directly controls the coil. When power returns after an outage, the load restarts automatically.

```text
L1 --[ Maintained device NO ]--[ OL NC ]--( M coil )-- L2
```

#### Three-Wire Control

Momentary START and STOP buttons with a seal-in contact. After a power loss the coil stays off until START is pressed again, which provides **low-voltage release** protection against unexpected restart.

```text
L1 --[ STOP NC ]--[ OL NC ]--+--[ START NO ]--+--( M coil )-- L2
|                |
                             +--[ M aux NO ]--+
```

#### Multiple Stations

Start buttons wired in **parallel** and stop buttons wired in **series** allow control from several locations.

```text
L1 --[ STOP-A NC ]--[ STOP-B NC ]--[ OL NC ]--+--[ START-A NO ]--+--( M coil )-- L2
                                              +--[ START-B NO ]--+
                                              +--[ M aux NO ]----+
```

#### Interlocked Circuits

Auxiliary NC contacts of one contactor are placed in series with the other contactor's coil, so that two incompatible contactors (forward/reverse, star/delta) cannot close together.

```text
Rung F: L1 --[ STOP ]--[ OL ]--+--[ FWD ]--+--[ R aux NC ]--( F coil )-- L2
                               +--[ F aux NO ]--+
Rung R: L1 --[ STOP ]--[ OL ]--+--[ REV ]--+--[ F aux NC ]--( R coil )-- L2
                               +--[ R aux NO ]--+
```

---

### From Hard-Wired Control to PLC Control

A PLC replaces the relay-logic section of the control circuit, but **not** the power circuit. The PLC's output module drives the contactor coil (directly or through an interposing relay), and the PLC's input module reads the pushbuttons and sensors.

| Hard-Wired Element | PLC Equivalent |
| --- | --- |
| NO contact | Examine-if-closed / `XIC` / normally open input contact |
| NC contact | Examine-if-open / `XIO` / normally closed input contact |
| Relay coil | Output coil or internal bit |
| Seal-in contact | Latch rung or set/reset bit |
| Timer relay | TON / TOF function block |
| Hard-wired interlock | Interlock rung plus (recommended) retained hardware interlock |
| Terminal block wiring | I/O module wiring and I/O list |

#### I/O Interface Between Circuits

| Interface Point | Considerations |
| --- | --- |
| PLC input (sensors, buttons) | Input voltage type (sinking/sourcing), filtering time, wiring of NC devices for fail-safe signals |
| PLC output to coil | Output type (relay, transistor, triac), current rating, coil inrush, inductive-load suppression |
| Interposing relay | Used when the coil exceeds the PLC output rating or has a different voltage |
| Isolation | Opto-isolators or relays keep PLC logic electrically separate from field voltages |
| Feedback | Contactor auxiliary contact wired to a PLC input confirms that the contactor actually closed |

#### Structured Text Equivalent of a Start/Stop Circuit

```iecst
PROGRAM PRG_StartStop
VAR
    Stop_PB   : BOOL;   // wired NC: TRUE = healthy / not pressed
    OL_OK     : BOOL;   // wired NC: TRUE = healthy
    EStop_OK  : BOOL;   // from the hardwired safety circuit: TRUE = healthy
    Start_PB  : BOOL;   // wired NO
    M_Aux     : BOOL;   // contactor feedback (aux NO)
    M_Coil    : BOOL;   // output to contactor coil
    M_Run     : BOOL;   // internal seal-in
END_VAR

M_Run  := (Start_PB OR M_Run) AND Stop_PB AND OL_OK AND EStop_OK;
M_Coil := M_Run;
```

**Key Points**

- The PLC program is only the *logic* part. The **safety functions** (E-stop, guard interlocks) and the **protection devices** (fuses, overload relay) remain in hardware, independent of the program.
- Wire STOP, overload, and E-stop to the PLC input as NC devices so a wire break reads as a stop condition (fail-safe).
- Contactor feedback inputs allow the program to detect **welded contacts** or a failure to close, and to raise an alarm.
- Behavior of outputs on a PLC fault or STOP-mode transition (de-energize, hold last state) is a platform setting and must be configured deliberately. Behavior varies by vendor and module.

---

### Reading Control and Power Schematics

#### Common Symbols

| Symbol / Marking | Meaning |
| --- | --- |
| L1, L2, L3 | Three-phase supply conductors |
| T1, T2, T3 (or U, V, W) | Motor leads |
| A1, A2 | Contactor coil terminals |
| 13-14 | NO auxiliary contact terminals |
| 21-22 | NC auxiliary contact terminals |
| 95-96 | NC contact of an overload relay |
| 97-98 | NO contact of an overload relay |
| 1/L1, 3/L2, 5/L3 and 2/T1, 4/T2, 6/T3 | Contactor power poles (line and load) |

#### Drawing Conventions

- **Power schematic** (single-line or three-line): shows supply, protective devices, contactor power poles, overload relays, and motors.
- **Control schematic** (ladder): rungs are numbered, and contactor contacts are cross-referenced to the rung of their coil so the reader can find all contacts of a device.
- **Wiring diagram / panel layout**: shows physical locations and terminal numbers.
- **I/O list and terminal plan**: map every field device to a PLC address and terminal.

---

### Troubleshooting

| Symptom | Likely Area | Checks |
| --- | --- | --- |
| Contactor does not pull in | Control circuit | Measure voltage at the coil; check the control fuse, STOP/OL contacts, interlocks, and PLC output |
| Contactor pulls in but motor does not run | Power circuit | Check fuses, power contacts, overload relay, motor connections, and phase voltages |
| Motor runs briefly then stops | Overload or control | Check overload trip, seal-in contact, and control voltage dip at motor start |
| Contactor chatters | Control voltage or coil | Check coil voltage under load, control transformer size, loose connections, or a dirty seal-in contact |
| Control fuse blows | Control circuit | Look for a shorted coil, a ground fault, wrong fuse size, or an incorrect coil voltage |
| Main fuses blow | Power circuit | Check for a short, ground fault, locked rotor, or overlapped contactors |
| Motor starts unexpectedly | Control circuit | Check for a stuck or welded contact, sneak circuits, or wiring errors |
| Intermittent false inputs | EMI or wiring | Check cable routing, shielding, grounding, and suppression across coils |
| Control voltage present with the main disconnect off | Foreign voltage | Identify the external source (PLC rack, remote panel); apply lockout/tagout to each |

**Safe Troubleshooting Approach**

1. Follow lockout/tagout and the applicable electrical-safety procedure before opening any panel for non-live work.
2. Test live circuits only when qualified, using properly rated test equipment, and treat the power circuit as hazardous.
3. Start with the control circuit (lower voltage) to see whether the coil is receiving its command, then proceed to the power circuit.
4. Verify the absence of voltage with a rated tester (test, then re-test the tester) before touching conductors.

---

### Circuit Relationships Diagram

```mermaid
flowchart TD
    S["Supply L1-L2-L3"] --> D["Disconnect"]
    D --> P["Short-circuit protection (fuses or breaker)"]
    P --> K["Contactor power contacts"]
    K --> O["Overload relay"]
    O --> M["Motor (load)"]
    D --> T["Control transformer or DC supply"]
    T --> CF["Control fuse"]
    CF --> I["Input devices: STOP, START, limits, interlocks"]
    I --> C["Contactor coil (A1-A2)"]
    C -. "magnetic coupling" .-> K
    O -. "NC aux contact 95-96" .-> I
    K -. "aux contact feedback" .-> I
    PLC["PLC inputs and outputs"] -. "optional replacement of relay logic" .-> I
    PLC -. "drives coil via output or interposing relay" .-> C
```

---

### Worked Examples

#### Example 4: Voltage Drop on a Control Circuit

A 24 V DC contactor coil draws 0.25 A at pick-up (inrush) and sits 40 m from the supply. The control cable is 0.75 mm² copper (about $24\ \Omega/\text{km}$ per conductor at room temperature), with a two-conductor loop length of $2\times40 = 80$ m.

$$R_{wire} = 24\ \Omega/\text{km} \times 0.080\ \text{km} = 1.92\ \Omega$$



$$\Delta V = I\,R_{wire} = 0.25 \times 1.92 = 0.48\ \text{V}\quad(2.0\ \%\ \text{of}\ 24\ \text{V})$$

The coil sees about 23.5 V at pick-up. This is within the typical allowable range for most coils, which commonly operate down to about 85 % of rated voltage for pick-up (check the data sheet). A 400 m run would produce a drop of about 4.8 V (20 %), which could cause failure to pick up, so a larger conductor or a local interposing relay would be needed.

**Output**

```text
Wire resistance (loop) = 1.92 ohm
Voltage drop           = 0.48 V (2.0 %)
Coil voltage at pickup = about 23.5 V
```

#### Example 5: Coil Current from VA Rating

A 120 V AC contactor coil is rated 60 VA inrush and 7 VA sealed.

- Inrush current: $60/120 = 0.50$ A
- Sealed current: $7/120 = 0.058$ A

A PLC relay output rated 2 A (resistive) can drive this coil directly in terms of current, but the inductive nature of the load reduces the rated life of the output contact. A surge suppressor across the coil and a derated contact rating are good practice. Always check the output module's inductive-load rating on the data sheet.

#### Example 6: Power Versus Control Circuit Comparison

A 15 kW, 400 V motor draws about 28 A. The 120 V control coil of its contactor draws about 0.058 A sealed (7 VA).

$$\frac{I_{power}}{I_{control}} = \frac{28}{0.058} \approx 480$$

A control current less than a fraction of a percent of the load current commands the full power. This is the reason pushbuttons, thin wiring, and PLC output modules are able to control large machines.

**Output**

```text
Power current   = 28 A
Control current = 0.058 A
Ratio           = about 480 : 1
```

---

### Design Checklist

| Item | Check |
| --- | --- |
| Voltages | Power and control voltages defined; control voltage derived through an isolating transformer or an appropriate supply |
| Protection | Short-circuit protection for power and control circuits; overload relay sized to the motor |
| Isolation | Disconnect with lockout capability; foreign-voltage circuits identified and labeled |
| Control scheme | 2-wire or 3-wire chosen deliberately; seal-in and low-voltage release addressed |
| Fail-safe wiring | STOP, E-stop, overloads, and safety limits wired NC |
| Interlocks | Electrical interlocks (and mechanical where required) on conflicting contactors |
| Coil suppression | RC, varistor, or diode across inductive coils |
| Wire sizing and color | Power and control conductors sized and color-coded per code |
| Separation | Control wiring routed apart from power and VFD output cables |
| Grounding | Grounded control secondary or insulation monitoring as required; shields terminated correctly |
| Documentation | Power schematic, control ladder, I/O list, terminal plan, and panel layout complete and consistent |
| Verification | Control circuit tested with the power circuit isolated before energizing the load |
| Safety functions | Emergency stop and guard circuits implemented with hardwired or safety-rated devices |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Mixing power and control wiring in the same duct without segregation | Noise, false signals, higher shock hazard | Separate ducts or barriers; cross at 90° |
| No control fuse or transformer-secondary protection | Control wiring or transformer damaged by a fault | Fuse the control circuit at the transformer secondary |
| Coil connected on the hot side and switches on the return side | A ground fault can energize the coil, bypassing the control contacts | Place switching contacts on the hot side; coil on the grounded side |
| Control transformer undersized for coil inrush | Voltage dip, contactor chatter, failed pick-up | Size for worst-case simultaneous inrush |
| Stop, E-stop, or overload wired NO | A wire break defeats the stop function | Wire protective and stop devices NC |
| Relying on PLC logic alone for emergency stop | Unsafe if the program, output, or CPU fails | Use hardwired safety circuits or safety-rated controllers |
| Using 2-wire control where restart after outage is hazardous | Unexpected restart on power return | Use 3-wire (low-voltage release) control |
| No suppression across coils | Voltage spikes shorten contact life and upset electronics | Add RC, varistor, or flyback diode |
| Ignoring foreign voltage | Shock while the main disconnect is off | Identify, label, and lock out every source |
| Voltage drop on long control runs | Coils fail to pick up | Use larger conductors, higher control voltage, or interposing relays |
| PLC output driving a coil beyond its rating | Output module damage | Use an interposing relay or check inductive ratings |
| Overload relay NC contact left out of the control circuit | Motor not protected after a trip | Wire the OL NC contact in series with the coil |
| Inconsistent wire numbering and drawings | Slow commissioning and troubleshooting | Keep schematics, terminal plan, and wiring synchronized |

---

**Conclusion**

Power circuits and control circuits divide a machine's electrical system into an energy path and a decision path. The power circuit is sized for load current, short-circuit duty, and thermal limits, whereas the control circuit is sized for signal and coil current, with attention to control voltage, isolation, fail-safe wiring, and noise immunity. The contactor couples them magnetically while keeping them electrically separated, and the overload relay's contacts tie protection in the power circuit to action in the control circuit. A PLC replaces hard-wired relay logic in the control section, but protective devices, disconnects, and safety functions must still be implemented in hardware. Voltages, wire colors, protection rules, and safety categories depend on the applicable code, standard, and jurisdiction, so verify them against the governing documents and the equipment documentation for each installation.

**Related Topics**

- Relay and contactor construction, coil ratings, and contact ratings
- Start/stop, seal-in, and three-wire control circuits
- Forward/reverse motor control and interlocking
- Ladder diagram conventions and cross-referencing
- Control transformers, DC power supplies, and control-circuit protection
- Overload relays, motor protection, and trip classes
- Emergency stop circuits, safety relays, and performance levels (ISO 13849)
- Grounding, bonding, and EMC practices in control panels
- PLC input/output modules, sinking and sourcing, and interposing relays
- Surge suppression for inductive loads
- Lockout/tagout and electrical safety in control panels
- Panel layout, wire sizing, and color-coding standards