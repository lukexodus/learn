## Common Points and Isolation Groups

### Overview

A digital input or output module with many channels would need two terminals per point if each channel had its own supply and return path. To save terminals, cost, and panel space, most modules **share a return or supply terminal** among several points. That shared terminal is called a **common** (labelled COM, C, M, L+, 1L, and so on, depending on the manufacturer). The points that share one common form a **group**.

**Isolation** is the electrical separation between circuits so that no direct conductive path exists between them. A group may be isolated from the PLC backplane and logic circuitry, from other groups on the same module, and sometimes from each point individually. The separation is built from optocouplers, digital isolators, transformers, or relay gaps.

Together, these two ideas determine how a module is wired:

- Which field devices may share a common.
- Which supplies may be mixed on one module.
- How much current each common may carry.
- How noise, ground potential differences, and fault voltages are prevented from reaching the controller.

Isolation voltage ratings, group sizes, terminal names, and internal circuitry vary by manufacturer, series, and revision. All numeric values below are illustrative and must be verified against the datasheet and installation manual of the specific module.

**Key Points**

- A common is a terminal shared by several points. A group is the set of points that share it.
- Points within a group must be at the same voltage reference, because they are electrically tied together on the field side.
- Different groups can usually be wired to different supplies or voltage levels only if the module specifies the groups as isolated from each other.
- Isolation is specified at three possible levels: field to backplane, group to group, and point to point.
- Group current limits (per common) are normally lower than the sum of the per-point limits.
- A missing or floating common is a frequent cause of inputs that read OFF and outputs that never turn ON.
- Isolation does not replace fusing, grounding, or surge protection. It limits where fault and noise currents can flow.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Common (COM)** | Terminal shared by a group of points; carries the combined current of the group |
| **Group** | A set of points sharing a single common |
| **Isolated group** | A group with no conductive connection to other groups or to the backplane (only a rated insulation barrier) |
| **Field side** | The side of the module connected to sensors, actuators, and field power supplies |
| **Logic (backplane) side** | The side connected to the module's processor, bus, and the PLC CPU |
| **Galvanic isolation** | Separation that blocks DC and low-frequency conduction while allowing signal transfer by light, magnetic field, or electric field |
| **Working voltage** | The maximum continuous voltage the barrier is rated to withstand during normal operation |
| **Isolation (test) voltage** | A short-duration stress voltage (for example, 1 minute) applied during type or production testing; not an operating value |
| **Common-mode voltage** | A voltage that appears equally on both signal conductors relative to a reference such as ground |
| **CMTI** | Common-mode transient immunity: the maximum rate of change of common-mode voltage ($dV/dt$) the barrier tolerates without a false signal |
| **Creepage and clearance** | Surface distance and air distance between conductive parts; the physical basis of insulation ratings |

**Sinking and sourcing refresher.** A *sinking* terminal draws conventional current into itself and passes it to the 0 V side. A *sourcing* terminal pushes current out of itself from the positive side. On DC modules, the common is connected to 0 V for sinking arrangements and to +24 V for sourcing arrangements, and the module type must match the field device type (for example, PNP sensors with a sinking input).

---

### Why Commons Exist

For $N$ points, the number of field terminals depends on the topology:

$$T_{shared} = N + G \qquad \text{versus} \qquad T_{isolated} = 2N$$

where $G$ is the number of commons. A 16-point module has these terminal counts:

| Topology | Calculation | Field Terminals |
| --- | --- | --- |
| One common | $16 + 1$ | 17 |
| Two groups of eight | $16 + 2$ | 18 |
| Four groups of four | $16 + 4$ | 20 |
| Fully isolated points | $2 \times 16$ | 32 |

Sharing commons gives higher channel density and lower cost. Isolated points give maximum wiring freedom at the price of more terminals and a larger module.

### Common Point Topologies

| Topology | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Single shared common** | All points share one common terminal | Fewest terminals; simple wiring | Whole module must share one supply and reference; common carries all current |
| **Multiple commons, isolated groups** | Each group has its own common, and groups are isolated from each other | Different supplies or voltage references per group; fault containment | Fewer points per terminal block; unused groups still need planning |
| **Multiple commons, not isolated from each other** | Separate common terminals exist but are connected internally | Easier distribution of current and terminal layout | All groups must share one supply reference; mixing sources is not allowed |
| **Individually isolated points** | Each point has its own two terminals | Complete freedom per point; typical of relay modules | More terminals and wiring |
| **Mixed** | Some points isolated, others grouped | Flexible | Requires careful reading of the manual |

A module may have several commons that are *not* isolated from each other, so the presence of more than one COM terminal does not prove isolation. The manual's isolation table or internal block diagram is the authority.

---

### Isolation Levels

#### Where Isolation Can Exist

```plaintext
Field device -> [point/channel] -> [group common] -> ===barrier=== -> backplane logic -> CPU

Barrier locations:
  1. Field side to backplane   (almost always present)
  2. Group to group            (present on isolated-group modules)
  3. Point to point            (present on individually isolated modules, notably relays)
```

**Field-to-backplane isolation** protects the CPU and bus from field faults and keeps field noise out of logic circuits. It is present on nearly all industrial digital modules.

**Group-to-group isolation** allows different groups to connect to separate power supplies, different voltage classes, or different ground potentials.

**Point-to-point isolation** allows every channel to be wired to a separate source, as on many relay modules.

#### Insulation Classes

Standards describe the *kind* of insulation provided across a barrier. Names and requirements come from standards such as IEC 61010-1, IEC 60664-1 (insulation coordination), and IEC 61131-2 (PLC equipment requirements); verify the applicable editions.

| Class | Purpose |
| --- | --- |
| **Functional** | Needed only for the equipment to work correctly; does not protect against electric shock |
| **Basic** | Provides basic protection against electric shock |
| **Double** | Basic plus supplementary insulation |
| **Reinforced** | A single insulation system providing protection equivalent to double |

A module that offers only functional isolation between groups must not be used to separate hazardous mains voltage from extra-low-voltage circuits that people can touch. Check the manufacturer's statement of insulation class, working voltage, overvoltage category, and pollution degree.

#### Isolation Technologies

| Technology | How It Works | Characteristics |
| --- | --- | --- |
| **Optocoupler** | An LED and photodetector separated by an insulating gap | Common and inexpensive; limited speed; light output may degrade with age and temperature |
| **Digital isolator (capacitive or magnetic)** | Signal transfers across an insulating layer by electric or magnetic coupling | Higher speed, lower power, and typically higher CMTI than optocouplers |
| **Electromechanical relay** | Coil drives a contact across an air gap | High isolation between coil, contact, and adjacent contacts; mechanical wear |
| **Pulse transformer** | Magnetic coupling through windings | Used in isolated power conversion and some signal paths |
| **Isolated DC-DC converter** | Transformer-coupled power conversion | Supplies the field-side circuit of a group without a conductive link to the backplane supply |

[Inference] Many modules use optocouplers or digital isolators for signals and an isolated DC-DC converter for field-side power, though details depend on the product.

#### Voltage Ratings

Typical illustrative isolation ratings (always check the specific datasheet):

| Barrier | Illustrative Rating |
| --- | --- |
| Low-voltage DC field to backplane | about 500 to 1500 VAC test, 1 minute |
| AC or relay field to backplane | about 1500 to 2500 VAC test, 1 minute |
| Group to group (DC modules) | about 500 to 1500 VAC test, 1 minute |
| Relay coil to contact, or contact to contact | about 1000 to 4000 VAC test, 1 minute |

A high test voltage does not mean the barrier may carry that voltage continuously. The **working voltage** rating is lower and is the figure that governs normal field wiring. A barrier with a 500 VAC test rating is intended to protect against faults and ground offsets of tens of volts, not to isolate hundreds of volts of continuous mains potential.

#### Coupling Across the Barrier

Every barrier has a small capacitance $C_{iso}$ between its two sides. Fast voltage transitions drive a displacement current through it:

$$I = C_{iso}\frac{dV}{dt}$$

**Example**

An optocoupler barrier has $C_{iso} = 2\ \text{pF}$. A nearby drive switching event produces a common-mode transition of $1\ \text{kV/}\mu\text{s} = 1\times10^{9}\ \text{V/s}$:

$$I = (2\times10^{-12})(1\times10^{9}) = 2\ \text{mA}$$

For a transition of $10\ \text{kV/}\mu\text{s}$, the current becomes $20$ mA.

**Output**

- A short 2 mA pulse is comparable to the 2–10 mA drive current of some input circuits, so a poorly shielded or low-CMTI input can false-trigger.
- This is why modules specify CMTI, and why noisy environments favor digital isolators or higher-immunity input filters.

At mains frequency the same capacitance has a very high impedance. For $C_{iso} = 5\ \text{pF}$ at 230 V, 50 Hz:

$$X_C = \frac{1}{2\pi(50)(5\times10^{-12})} \approx 637\ \text{M}\Omega, \qquad I = \frac{230}{6.37\times10^{8}} \approx 0.36\ \mu\text{A}$$

so steady-state leakage across a healthy barrier is negligible.

---

### Input Modules: Commons and Groups

#### DC Input Groups

In a typical DC input group, each point has an input circuit (a resistor network, an optocoupler LED, and a filter) connected between its terminal and the group common. The input draws a few milliamps when active.

Group input current is the sum of the active points:

$$I_{group} = \sum_{k} I_{in,k} \le N_{group}\, I_{in}$$

For eight points at 4 mA each, $I_{group} \le 32\ \text{mA}$. Input group currents are small, so the main constraint is usually not current but voltage reference and supply sharing.

**Sinking input group.** The common connects to the 0 V side of the field supply. Field devices (PNP sensors or switch contacts to +24 V) deliver current into each input.

**Sourcing input group.** The common connects to the +24 V side. Field devices (NPN sensors or contacts to 0 V) pull current out of each input.

**Bidirectional groups.** Some modules use back-to-back optocoupler LEDs so that either polarity works. The polarity of the common wiring then selects sinking or sourcing behavior **per group**. Where a module supports this, a single module may serve both PNP and NPN sensors if they are on different groups.

#### AC Input Groups

AC input groups conduct current from line through a dropping network and rectifier or optocoupler. The common is the AC return (neutral) or the same line as the other points. All points in an AC group must be on the same phase and reference unless the manual explicitly allows otherwise. A 120 VAC group and a 24 VDC group must never share a module group.

#### Illustration: Two Isolated Input Groups

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>16-Point DC Input Module with Two Isolated Groups (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">16-Point DC Input Module with Two Isolated Groups (svg_diagram)</text>
<rect x="20" y="70" width="100" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="70" y="100" text-anchor="middle" fill="currentColor">PS1</text>
<text x="70" y="120" text-anchor="middle" fill="currentColor">24 VDC</text>
<text x="112" y="86" text-anchor="end" font-size="11" fill="currentColor">+</text>
<text x="112" y="139" text-anchor="end" font-size="11" fill="currentColor">0 V</text>
<line x1="120" y1="90" x2="150" y2="90" stroke="currentColor" stroke-width="2" />
<rect x="150" y="78" width="60" height="24" fill="none" stroke="currentColor" stroke-width="2" />
<text x="180" y="95" text-anchor="middle" fill="currentColor">Sensor</text>
<line x1="210" y1="90" x2="240" y2="90" stroke="currentColor" stroke-width="2" />
<line x1="120" y1="125" x2="240" y2="125" stroke="currentColor" stroke-width="2" />
<rect x="240" y="50" width="250" height="120" fill="none" stroke="currentColor" stroke-width="2" />
<text x="365" y="72" text-anchor="middle" font-weight="bold" fill="currentColor">Group 1</text>
<text x="250" y="94" fill="currentColor">Inputs I0 to I7</text>
<text x="250" y="129" fill="currentColor">COM1</text>
<line x1="230" y1="195" x2="500" y2="195" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="365" y="211" text-anchor="middle" font-size="12" fill="currentColor">Group-to-group isolation</text>
<rect x="20" y="240" width="100" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<text x="70" y="270" text-anchor="middle" fill="currentColor">PS2</text>
<text x="70" y="290" text-anchor="middle" fill="currentColor">24 VDC</text>
<text x="112" y="256" text-anchor="end" font-size="11" fill="currentColor">+</text>
<text x="112" y="309" text-anchor="end" font-size="11" fill="currentColor">0 V</text>
<line x1="120" y1="260" x2="150" y2="260" stroke="currentColor" stroke-width="2" />
<rect x="150" y="248" width="60" height="24" fill="none" stroke="currentColor" stroke-width="2" />
<text x="180" y="265" text-anchor="middle" fill="currentColor">Sensor</text>
<line x1="210" y1="260" x2="240" y2="260" stroke="currentColor" stroke-width="2" />
<line x1="120" y1="295" x2="240" y2="295" stroke="currentColor" stroke-width="2" />
<rect x="240" y="220" width="250" height="120" fill="none" stroke="currentColor" stroke-width="2" />
<text x="365" y="242" text-anchor="middle" font-weight="bold" fill="currentColor">Group 2</text>
<text x="250" y="264" fill="currentColor">Inputs I8 to I15</text>
<text x="250" y="299" fill="currentColor">COM2</text>
<line x1="530" y1="40" x2="530" y2="350" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="530" y="372" text-anchor="middle" font-size="12" fill="currentColor">Field-to-backplane isolation barrier</text>
<line x1="490" y1="110" x2="590" y2="175" stroke="currentColor" stroke-width="2" />
<line x1="490" y1="280" x2="590" y2="245" stroke="currentColor" stroke-width="2" />
<rect x="590" y="140" width="140" height="140" fill="none" stroke="currentColor" stroke-width="2" />
<text x="660" y="205" text-anchor="middle" fill="currentColor">Backplane</text>
<text x="660" y="225" text-anchor="middle" fill="currentColor">Logic side</text>
<text x="380" y="402" text-anchor="middle" font-size="12" fill="currentColor">PS1 and PS2 may sit at different potentials, within the rated working voltage</text>
</svg>

---

### Output Modules: Commons and Groups

#### DC Transistor Outputs

On a **sourcing (PNP)** output group, the group common terminal receives the +24 V field supply. Each output switches that positive voltage to its load, and the loads return to 0 V.

On a **sinking (NPN)** output group, the group common is the 0 V connection. Loads connect between +24 V and each output terminal.

In both cases the common carries the **sum of the currents of all points that are ON in the group**, so a group limit applies in addition to the per-point limit:

$$I_{common,j} = \sum_{k \in group\ j} I_k \le I_{common,max}$$

Many modules specify a per-common limit lower than the arithmetic sum of the per-point limits. For example, eight points rated 0.5 A each (4 A total) may share a 3 A common.

#### Relay Outputs

Relay modules commonly come in one of three forms:

- **Individually isolated (Form A) contacts**, with two terminals per point. Each contact can switch a different supply, voltage, or even AC versus DC.
- **Grouped commons**, with several relay contacts sharing a common terminal. All loads on one common must use the same supply.
- **Form C (changeover) contacts**, with normally open, normally closed, and common terminals per point.

Relays provide the strongest group isolation for mixed-voltage use: contact-to-coil and contact-to-contact insulation are physical air gaps. Contact ratings still depend on load type, as covered by the contact manufacturer's resistive and inductive ratings.

#### Triac (AC Solid-State) Outputs

The common on an AC triac group is normally the line (hot) supply for that group, and loads return to neutral. All loads on a common share the same line supply. Group current ratings are set by thermal and triac limits.

#### Group Current Budget

**Example**

A 16-point sourcing module has these illustrative ratings:

- 0.5 A per point
- 3 A per group of eight points
- Two groups: points Q0.0–Q0.7 on COM1, Q0.8–Q0.15 on COM2

The initial load plan:

- Group 1: four solenoids at 0.25 A and two at 0.4 A (six points used, two spare)
- Group 2: eight solenoids at 0.4 A

$$I_{G1} = 4(0.25) + 2(0.4) = 1.8\ \text{A} \le 3\ \text{A}$$



$$I_{G2} = 8(0.4) = 3.2\ \text{A} > 3\ \text{A}$$

Group 2 exceeds its common rating even though every point is below 0.5 A. Moving one 0.4 A load to a spare point in Group 1 gives:

$$I_{G1} = 1.8 + 0.4 = 2.2\ \text{A}, \qquad I_{G2} = 7(0.4) = 2.8\ \text{A}$$

**Output**

- Both groups now fall within the 3 A common rating.
- Group 2 is at about 93% of its rating. If a per-group fuse is sized at about 125% of the load, the result is $2.8 \times 1.25 = 3.5$ A, which exceeds the 3 A group limit.
- [Inference] The 125% fuse sizing rule is a practical guideline rather than a universal standard. In this case it signals that the group has too little margin. Consider re-balancing further, moving a load to another module, or using an interposing relay for some loads.

#### Fusing Per Group

Because a short circuit in any load on a group pulls current through the shared common, place a fuse (or electronic protector) on the supply feeding each common, sized against the group rating, the wire ampacity, and the fuse's $I^2t$ coordination with the output device. Fusing per group also gives fault containment: a blown fuse takes out one group rather than the whole module.

---

### Common-Mode Voltage and Ground Loops

A **ground loop** occurs when two points that should share a reference are connected at more than one place, and a potential difference $\Delta V$ exists between those places. The difference drives a current through the signal return and shifts the voltage seen by the input or output circuit.

On a non-isolated input where the sensor 0 V and the PLC 0 V differ by $\Delta V$, the effective input voltage is:

$$V_{in,eff} = V_{sensor} + \Delta V$$

**Example**

A DC input has these illustrative thresholds: ON at $V_{in} \ge 15$ V, OFF at $V_{in} \le 5$ V, maximum input 30 V. A sensor in a remote enclosure is powered from a different 24 V supply whose 0 V is offset from the PLC 0 V by $\Delta V = +3\ \text{V}$.

- ON state: $V_{in,eff} = 24 + 3 = 27$ V, which is below the 30 V maximum and above the 15 V threshold.
- OFF state with a leaky output at 0.5 V: $V_{in,eff} = 0.5 + 3 = 3.5$ V, which leaves only 1.5 V of margin below the 5 V OFF limit.

If $\Delta V$ grows to 6 V, the OFF-state voltage becomes 6.5 V and the input sits in the undefined region between 5 V and 15 V, producing erratic readings.

**Output**

- Giving that sensor group its own isolated common, wired to the sensor's own 0 V, removes $\Delta V$ from the input circuit entirely, because the group's reference is defined by the sensor supply.
- Isolation raises the tolerable $\Delta V$ from a few volts to the barrier's working voltage rating.

Isolation moves the reference point to the field side, but it does not eliminate the potential difference. The group common still floats at $\Delta V$ relative to the logic side, which is acceptable only within the rated working voltage and CMTI.

**Grounding schemes.** In a PELV system the 24 V supply 0 V is typically connected to protective earth at one point, while a SELV system is not earthed. Connecting an isolated group's common to protective earth at several locations can recreate a ground loop. Follow the machine's grounding scheme and applicable standards such as IEC 60204-1, and verify local codes.

---

### Planning Groups

#### Grouping Strategy

Assign points to groups according to these considerations:

1. **Voltage and type.** Do not combine 24 VDC and 120/230 VAC on one group.
2. **Supply source.** Devices powered from the same supply may share a group. Devices from separate supplies need separate isolated groups, or a shared reference must be deliberately created.
3. **Current.** Sum the loads per common and keep a margin (for example, a target of 70–80% utilization).
4. **Fusing and fault containment.** Put loads that must fail together on one fused group; separate critical and non-critical loads.
5. **Safety and functional zones.** Group devices by zone so that removing one supply de-energizes exactly one zone.
6. **Physical location.** Remote junction boxes with their own supply naturally become their own groups.
7. **Spare capacity.** Reserve spare points in each group for future loads.

**Example**

A machine needs these signals:

- 8 PNP proximity sensors powered from the panel 24 VDC supply (Supply A)
- 8 limit switches in a remote junction box powered from a separate 24 VDC supply (Supply B)
- 8 solenoid valves on Supply A
- 8 pilot lamps on 120 VAC

| Signal Set | Reference | Module Choice | Group Assignment |
| --- | --- | --- | --- |
| 8 proximity sensors | Supply A | 16-point DC input, isolated groups | Group 1 |
| 8 limit switches | Supply B | Same 16-point DC input | Group 2 |
| 8 solenoids | Supply A | 8- or 16-point DC sourcing output | One group, fused |
| 8 pilot lamps | 120 VAC | AC triac or relay output | One AC group, fused |

**Output**

- Distinct supply references: three (Supply A, Supply B, 120 VAC).
- The two input sets share one module but use separate isolated groups.
- The AC lamps must not share a module group with the 24 VDC solenoids unless the module explicitly offers isolated groups, with rated working voltage and insulation class suitable for mixing voltage levels.

#### Decision Workflow

```mermaid
flowchart TD
    A["List all field devices for the module"] --> B{"Same voltage level and same supply reference?"}
    B -- "Yes" --> C["Candidates for one group"]
    B -- "No" --> D{"Module has isolated groups, rated for these voltages and insulation class?"}
    D -- "No" --> E["Use separate modules, individually isolated relay outputs, or interposing relays"]
    D -- "Yes" --> F["Assign each reference to its own isolated group"]
    C --> G{"Group current within per-common and per-point ratings?"}
    F --> G
    G -- "No" --> H["Rebalance loads, add a group or module, or use interposing relays"]
    G -- "Yes" --> I{"Fault containment and safety zones satisfied?"}
    H --> G
    I -- "No" --> J["Split into additional groups or fuse separately"]
    I -- "Yes" --> K["Connect commons, fuse each group, label terminals, and document"]
    J --> I
```

#### Signal Path Across the Barrier

```mermaid
flowchart LR
    A["Field device"] --> B["Group common and channel circuit"]
    B --> C["Isolation barrier: optocoupler or digital isolator"]
    C --> D["Backplane logic"]
    D --> E["CPU I/O image"]
    E --> D
    D --> C
    C --> B
    B --> A
```

---

### Wiring Practices

- **Always connect the common.** An input group with an unconnected common reads OFF for every point, and an output group with an unconnected common supply cannot energize any load. A floating common can also let leakage partially energize sensitive loads.
- **Connect the common to the correct side of the supply.** Reversed polarity on a sinking or sourcing group may produce no response or, on modules without reverse protection, damage.
- **Do not tie isolated commons together unless intended.** Bridging commons from different supplies removes the isolation, creates ground loops, and can force current through the wrong path.
- **Jumper commons deliberately.** Where several commons are internally non-isolated, jumpering them on the terminal block may be required to carry current or may be optional. Follow the manual.
- **Do not daisy-chain high current through terminals.** Feed each common from the supply (or a distribution terminal) so that group current does not flow through terminal screws or jumpers rated for less.
- **Fuse each group.** Use fast-acting protection for solid-state outputs, and verify wire ampacity.
- **Segregate voltage classes.** Keep AC and DC field wiring separated and follow terminal-block spacing and barrier requirements.
- **Label commons.** Mark each common with its supply, voltage, and fuse, so that maintenance can find the source of a dead group.
- **Respect shield and ground practice.** Terminate shields and protective earth per the manufacturer's installation guidance, and avoid connecting isolated commons to earth at multiple points.
- **Check dielectric test limits.** Do not perform insulation-resistance or high-potential testing across installed modules unless the manufacturer allows it, because the test voltage can damage components.

---

### Programming and Diagnostics

Many modules report a per-group status such as field power good, short circuit, or overload. A loss of a group's field supply typically causes every input in that group to read FALSE, which looks identical to "all sensors off". The program should distinguish the two.

```iecst
(* Hypothetical per-group diagnostic tags; real names are vendor-specific *)
alarmInGrp2NoField := NOT diag_InGrp2_FieldPowerOK;

IF alarmInGrp2NoField THEN
    inGrp2Valid := FALSE;        (* inputs on this group must not be trusted *)
    machineReady := FALSE;
ELSE
    inGrp2Valid := TRUE;
END_IF;

(* Use inGrp2Valid to qualify logic that depends on points in that group *)
safeToMove := inGrp2Valid AND limitSwitchOk AND NOT alarmInGrp2NoField;
```

For safety-relevant signals, wire normally closed contacts so that loss of the group supply (reading FALSE) puts the machine in a safe state, but note that standard digital modules are not safety-rated I/O. Safety functions should use certified safety modules or safety relays.

Output groups benefit from similar monitoring. A tripped group fuse or lost common supply should raise an alarm that identifies the group, so maintenance goes straight to the correct fuse.

---

### Commissioning Checks

1. Confirm each group's supply voltage and polarity at the common terminals with the power on and the field wiring connected.
2. Verify that groups intended to be isolated are not bridged: with power removed and locked out, check continuity between commons of different groups and between commons and protective earth according to the manual.
3. Verify that points at the module are mapped to the correct address and group.
4. Simulate a loss of each group supply and confirm the program raises the expected alarm.
5. Measure the actual current in each group under maximum load and compare with the rating.
6. Record group assignments, supplies, and fuses on the drawings.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| All inputs in one group read OFF | Group common not connected, wrong polarity, or group supply lost | Measure supply at the common terminals and verify wiring to the correct side of the supply |
| Outputs in one group never turn ON | No supply to the group common, or tripped group fuse | Check supply, fuse, and diagnostics; check the output's common terminal |
| Inputs read erratically or two groups interact | Commons of different supplies bridged, or ground loop | Remove the unintended connection and verify that each group has a single reference |
| Input ON in wrong state when another supply is applied | Sneak path through bridged commons | Disconnect the commons and check isolation between groups |
| Only some points in a group work | Group current limit exceeded, or a failed point | Measure group current; verify per-point and per-common ratings |
| Load glows when output is OFF | Off-state leakage or cable coupling on a floating common | Verify common connection, add a bleeder resistor or use a relay output |
| False inputs when a drive or contactor switches | Low CMTI or poor shielding and routing | Separate cabling, add filtering, use higher-immunity inputs |
| Module damaged after insulation testing | Test voltage applied across the barrier | Follow the manufacturer's test restrictions; disconnect modules before testing |
| Fuse blows when a group turns on | Short circuit in a load, wrong common wiring, or reversed diode | Inspect loads and wiring; check polarity of the common and suppression diodes |

---

### Common Design Mistakes

1. Assuming that several COM terminals mean several isolated groups.
2. Mixing 24 VDC and mains-voltage devices on one group without confirming isolation class and working voltage.
3. Bridging commons from different supplies, creating a sneak path or ground loop.
4. Leaving a common unconnected on the assumption that "it is internally connected".
5. Overloading a common because only the per-point limits were checked.
6. Treating the isolation *test* voltage as a continuous working voltage.
7. Tying isolated commons to protective earth at multiple points.
8. Not fusing each group.
9. Not distinguishing "input is OFF" from "group has no field power".
10. Performing insulation or high-potential tests on installed modules without checking the manual.

---

### Design Checklist

1. List every field device with its voltage, supply source, and type (sinking or sourcing).
2. Identify the distinct voltage references that exist on the machine.
3. Read the module's isolation table: groups, points per group, group-to-group isolation, working voltage, insulation class, CMTI.
4. Assign each reference to its own group, or to separate modules where needed.
5. Check per-point and per-common current ratings, with margin and temperature derating.
6. Fuse each group on its supply side, sized against the group rating and wire.
7. Wire each common to the correct supply terminal and verify polarity.
8. Keep isolated groups isolated, and ground only at the single point your grounding scheme specifies.
9. Reserve spare points in each group.
10. Map group diagnostics into alarms and qualify inputs on group health.
11. Label commons, supplies, and fuses on terminals and drawings.
12. Verify by measurement at commissioning.

**Conclusion**

Common points reduce wiring and cost by letting a group of points share one terminal, and isolation determines which of those groups may use different supplies, voltage levels, or ground potentials. Reliable designs read each module's group structure and isolation ratings, assign devices to groups by voltage reference and supply, respect per-common current limits, and keep isolated groups truly separate in the field wiring. The result is stable signals, contained faults, and a controller protected from field-side disturbances. The module datasheet and installation manual remain the authority for exact group layout, isolation ratings, and wiring requirements.

**Related Topics**

- Sinking and sourcing wiring for inputs and outputs
- Output current ratings and fusing
- Driving inductive and capacitive loads
- Input filtering, debounce, and noise immunity
- Ground loops, shielding, and grounding schemes in control panels
- SELV and PELV power supplies
- Insulation coordination, creepage, and clearance
- Relay output modules and contact ratings
- Safety-rated digital I/O modules
- Remote and distributed I/O power distribution