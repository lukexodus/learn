## Power and Grounding Problems


### Overview

Power and grounding form the electrical foundation of every PLC system. Controllers, I/O modules, sensors, drives, HMIs, and network equipment all depend on **stable supply voltage**, **clean return paths**, and **a low-impedance reference to earth**. When this foundation is weak, symptoms rarely point back to it: a controller resets "randomly," analog readings drift or jitter, communications drop when a motor starts, inputs turn on by themselves, or modules fail repeatedly. Because these faults are often intermittent and load-dependent, they are easily misattributed to software, sensors, or "bad modules."

Diagnosing power and grounding problems means working through four areas:

1. **Supply quality:** Is the voltage within specification at the device terminals, under load, at all times?
2. **Distribution:** Are fuses, breakers, terminals, and wiring delivering that voltage without excessive drop or heating?
3. **Grounding and bonding:** Are protective earth, functional earth, and signal references arranged correctly, with low impedance and no unintended current paths?
4. **Noise and transients:** Are disturbances being injected through the supply, ground, or wiring?

**Key Points**

- Measure power at the **device terminals, under load, over time**. A static reading at the supply output proves little.
- Grounding serves several different purposes (safety, noise control, signal reference). Fixing one purpose incorrectly can degrade another.
- Electrical work on supply and grounding circuits involves shock and arc-flash hazards. Follow lockout/tagout (LOTO), site electrical safety procedures, and local electrical codes. Work on live or high-energy circuits should be done only by qualified personnel.
- Requirements and best practices vary by manufacturer, product, region, and applicable code (for example, NEC, IEC 60364, IEC 60204-1). Verify against the equipment's installation manual and the governing standards.

### Safety and Preparation

#### Hazards

| Hazard | Description | Control |
| --- | --- | --- |
| Electric shock | Line-voltage and control-voltage circuits in panels | LOTO, verify zero energy (live-dead-live), insulated tools |
| Arc flash | High fault energy at distribution equipment | Arc-flash labels, PPE per NFPA 70E or local equivalent, qualified persons only |
| Stored energy | Capacitors in drives and power supplies | Wait the specified discharge time; measure before touching |
| Unexpected restart | Power restoration energizes equipment | LOTO, notify operations, secure the machine |
| Ground-fault energization | A faulted conductor can energize enclosures | Verify protective earth continuity, use GFCI/RCD where required |
| Temporary jumpers and test leads | Left behind after troubleshooting | Track and remove all temporary connections |

#### Pre-Work Checklist

1. Record current symptoms, fault logs, and any power-related diagnostics (for example, controller fault log, module diagnostics, drive undervoltage history).
2. Review the single-line diagram, panel schematics, and grounding plan.
3. Use a **CAT-rated** meter with intact leads; prove it on a known source before and after confirming a dead circuit.
4. Photograph the existing wiring before disturbing any termination.
5. Notify operations. Interrupting power can stop a process or trigger unexpected states on restart.
6. Do not remove, bypass, or defeat **protective earth** connections or safety devices at any time, including during troubleshooting.

### Power System Fundamentals for PLC Panels

#### Typical Power Architecture

```mermaid
flowchart TD
    A["Utility / plant distribution"] --> B["Main disconnect and branch protection"]
    B --> C["Control transformer (optional)"]
    B --> D["Drive and motor power circuits"]
    C --> E["AC control circuits: contactor coils, pilot devices"]
    B --> F["24 VDC power supply (AC to DC)"]
    F --> G["PLC CPU and I/O modules"]
    F --> H["Field sensors and actuators"]
    F --> I["HMI, network switches"]
    J["Protective earth (PE) bus"] --- B
    J --- F
    J --- G
    J --- D
```

A single supply often feeds many devices. That sharing is why one failing load or one weak connection can create symptoms in unrelated equipment.

#### Common Supply Voltages

| Circuit | Typical Voltage | Notes |
| --- | --- | --- |
| PLC and I/O logic supply | 24 VDC (most common), some platforms 120/230 VAC | Tolerance specified per product (for example, a percentage band around nominal) |
| Field I/O power | 24 VDC or 120/230 VAC | May be isolated per group |
| Contactor and relay coils | 24 VDC, 120 VAC, 230 VAC | Check coil rating and tolerance |
| Motors and drives | 208-690 VAC three-phase, region-dependent | Separate from control power |
| HMI and network devices | 24 VDC or AC | Often shared with the PLC supply |

Always confirm the **allowed voltage range** in the datasheet. A controller guaranteed to operate down to a minimum input voltage can still misbehave below it.

#### DC Power Supply Basics

A switched-mode 24 VDC supply converts AC to regulated DC. Important specifications:

| Specification | Meaning | Diagnostic Relevance |
| --- | --- | --- |
| Rated output current | Continuous current at rated conditions | Compare with measured load |
| Overload and short-circuit behavior | Current limiting, hiccup mode, latching shutdown, or constant-current | Explains repeated "restarts" or shutdowns |
| Hold-up (ride-through) time | How long output remains in regulation after input loss | Determines survival of brief AC dips |
| Output ripple and noise | AC component on the DC output | Affects analog accuracy and logic stability |
| Efficiency and derating | Output capability vs. temperature | Capability decreases at high ambient temperature |
| Input voltage range | Acceptable AC input window | Low input sags can cause output dropouts |
| Inrush current | Surge at power-up | Can trip breakers or fuses |
| Redundancy modules | Diodes or ORing devices combining supplies | Failed supply can be masked |

**Supply sizing rule of thumb:**

$$I_{supply} \ge 1.25 \times \sum I_{loads}$$

This 25% margin is a commonly used guideline; actual margin depends on design standards, temperature derating, and startup surge.

**Example**

| Load | Current |
| --- | --- |
| PLC CPU and I/O backplane (from datasheets) | 3.5 A |
| 16 sensors at about 0.1 A each | 1.6 A |
| Solenoid valves (4 at 0.5 A) | 2.0 A |
| HMI | 0.8 A |
| Network switch | 0.5 A |

$$\sum I_{loads} = 3.5 + 1.6 + 2.0 + 0.8 + 0.5 = 8.4\ \text{A}$$



$$I_{supply} \ge 1.25 \times 8.4 = 10.5\ \text{A}$$

A 10 A supply is inadequate by this guideline; a 20 A unit (or a 10 A supply with load split across two supplies) is the sensible choice. Verify against the actual datasheets and temperature derating.

### Systematic Diagnostic Method

```mermaid
flowchart TD
    A["Symptom: resets, dropouts, drift, noise, repeated failures"] --> B["Record evidence: fault logs, LEDs, timestamps"]
    B --> C["Check supply at source: voltage, ripple, protective device status"]
    C --> D{"Supply within spec at the supply?"}
    D -- "No" --> E["Check input power, supply loading, supply health"]
    D -- "Yes" --> F["Measure at device terminals under load"]
    F --> G{"Voltage drop or dips at the device?"}
    G -- "Yes" --> H["Trace distribution: terminals, fuses, wiring, shared loads"]
    G -- "No" --> I["Check grounding and bonding: PE continuity, ground potential, loops"]
    I --> J{"Ground problem found?"}
    J -- "Yes" --> K["Correct bonding, shield, or reference arrangement"]
    J -- "No" --> L["Check noise and transients: scope, power quality logger"]
    L --> M["Check suppression, filtering, separation, source of disturbance"]
    E --> N["Correct and verify"]
    H --> N
    K --> N
    M --> N
    N --> O["Monitor over time; document root cause"]
```

#### Step-by-Step Process

1. **Define the symptom and the scope.** One device, one group, or the whole panel? Scope points to where the common element is.
2. **Gather history.** What changed: new loads, relocated cables, drive installations, panel modifications, utility work, seasonal conditions, nearby welding or construction?
3. **Preserve evidence.** Controller fault log, drive undervoltage and DC-bus history, module diagnostics, switch logs, and timestamps.
4. **Measure at the source.** AC input voltage, DC output voltage under load, ripple.
5. **Measure at the load.** Voltage at the far-end device terminals during the fault condition, using Min/Max or a logger.
6. **Inspect distribution.** Terminals, fuses, breakers, splices, and wire gauge.
7. **Inspect grounding and bonding.** Continuity of protective earth, shield terminations, ground potential differences.
8. **Check noise sources and coupling paths.**
9. **Correct one item at a time,** then monitor for an adequate period.

### AC Input Power Problems

#### Common AC Disturbances

| Disturbance | Description | Typical Effects |
| --- | --- | --- |
| **Sag (dip)** | Short-duration voltage decrease | Controller or supply dropout, contactor chatter, drive undervoltage trips |
| **Swell** | Short-duration voltage increase | Component stress, overvoltage trips |
| **Interruption (dropout)** | Complete short loss of voltage | Resets, loss of volatile data, drive trips |
| **Brownout (sustained undervoltage)** | Extended low voltage | Overheating motors, supply and contactor problems |
| **Transient / surge** | Very short high-voltage spike | Component damage, nuisance resets |
| **Harmonic distortion** | Non-sinusoidal waveform | Overheating, meter errors, nuisance trips |
| **Voltage imbalance (three-phase)** | Unequal phase voltages | Motor heating, drive phase-loss faults |
| **Phase loss** | One phase missing | Motor single-phasing, drive faults |
| **Frequency variation** | Deviation from nominal frequency | Typically minor on utility power; significant on generators |

#### Measuring AC Supply Quality

| Tool | Use |
| --- | --- |
| True-RMS multimeter with Min/Max | Captures dips and peaks over time |
| Power quality analyzer | Records sags, swells, transients, harmonics, and events with timestamps |
| Oscilloscope (with an isolated or differential probe) | Waveform inspection; use only with proper isolation and safety practice |
| Drive diagnostics | DC bus voltage history and fault records |

Never connect a grounded oscilloscope probe directly to line-voltage circuits without isolation, because the scope ground can create a short circuit.

#### Voltage Unbalance

For a three-phase supply, percent unbalance is commonly computed as:

$$\%\ \text{unbalance} = \frac{\text{max deviation from average}}{\text{average voltage}} \times 100\%$$

**Example**

Measured line-to-line voltages: 478 V, 470 V, 462 V.

$$V_{avg} = \frac{478 + 470 + 462}{3} = 470\ \text{V}$$



$$\text{max deviation} = 8\ \text{V} \Rightarrow \%\ \text{unbalance} = \frac{8}{470} \times 100\% \approx 1.7\%$$

Industry guidelines (for example, NEMA MG 1) recommend limiting unbalance and derating motors when it is significant. Consult the applicable standard and manufacturer for allowable limits.

#### Hold-Up Time and Brief Dips

A DC supply rides through input interruptions for its **hold-up time**. If the AC input is lost for longer than this, the DC output collapses and downstream devices reset. The stored energy in the supply's bulk capacitance relates to hold-up time approximately as:

$$E = \tfrac{1}{2} C \left(V_1^2 - V_2^2\right)$$

where $C$ is the effective bulk capacitance, $V_1$ the starting capacitor voltage, and $V_2$ the minimum voltage at which regulation is lost. In practice, use the manufacturer's specified hold-up time at a given load and input voltage; it decreases as load increases and as capacitors age.

**Mitigation options:**

| Option | Notes |
| --- | --- |
| Uninterruptible power supply (UPS) | Choose a type and rating appropriate for the control loads; online double-conversion units provide the cleanest output |
| DC UPS or buffer module | Extends hold-up time for 24 VDC loads |
| Larger or additional bulk capacitance modules | Bridges very short dips |
| Constant-voltage transformer | Stabilizes against sags (consider sizing and harmonic behavior) |
| Fix the source | Undersized feeders, loose lugs, shared heavy loads |

#### Loose Power Connections

High-resistance connections in feeders and lugs create voltage drop, heat, and intermittent supply loss. Heat generated in a connection:

$$P = I^2 R_{contact}$$

**Example**

At $I = 20\ \text{A}$ and $R_{contact} = 0.05\ \Omega$:

$$P = 20^2 \times 0.05 = 20\ \text{W}$$

That is enough to discolor insulation and loosen the terminal further. Check with thermal imaging under load, verify terminal torque with a calibrated torque tool (de-energized), and replace damaged lugs and conductors.

### DC Power Problems (24 VDC)

#### Common DC Faults

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Controller or module resets randomly | Supply voltage dips, overloaded supply, loose terminal, failing supply | Min/Max or scope on the DC rail at the controller; inspect terminals |
| Supply output voltage low | Overload, current limiting, low AC input, failing supply | Measure output with load connected; compare load current to the rating |
| Supply cycles on and off ("hiccup") | Short circuit or overload on the output, inrush from many devices | Disconnect load groups progressively; measure current |
| Supply output normal, devices at the far end low | Voltage drop in wiring or terminals | Measure at the device under load |
| Excessive ripple | Failing capacitors in the supply, overload, poor connections | Scope or AC mV measurement across the DC output |
| Fuse or breaker trips | Short, overload, inrush, nuisance trip due to wrong type | Check ratings, inspect for faults |
| One supply of a redundant pair failed | ORing diode or module masks the failure | Check supply status outputs, monitor each supply's current |
| Supply too hot | Overload, blocked ventilation, high ambient temperature | Check derating, clearances, airflow |

#### Voltage Drop in DC Distribution

The voltage at a load is the supply voltage minus drops in conductors and connections:

$$V_{load} = V_{supply} - I_{load} \times \left(R_{wire} + R_{connections}\right)$$

Conductor resistance for a round copper conductor:

$$R_{wire} = \rho \frac{L}{A}$$

where $\rho$ is resistivity (approximately $1.72 \times 10^{-8}\ \Omega\cdot\text{m}$ for copper at about 20 °C), $L$ is conductor length, and $A$ is cross-sectional area. For a two-conductor circuit (supply and return), use the round-trip length.

**Example**

A device draws $3\ \text{A}$ over a $40\ \text{m}$ run (80 m round trip) of $1.5\ \text{mm}^2$ conductor:

$$R_{wire} = 1.72 \times 10^{-8} \times \frac{80}{1.5 \times 10^{-6}} \approx 0.92\ \Omega$$



$$V_{drop} = 3 \times 0.92 = 2.75\ \text{V}$$

A 24.0 V supply delivers about 21.2 V at the load, which may be below the lower tolerance limit of some devices, particularly when the supply or connections add more resistance. Options include a larger conductor, a shorter run, a local supply, or a higher distribution voltage with local conversion.

#### Overload and Short-Circuit Protection

Standard DC power supplies, fuses, and electronic circuit breakers behave differently on overload.

| Device | Behavior | Diagnostic Consideration |
| --- | --- | --- |
| Fuse | Opens permanently when current-time limit is exceeded | Check fuse type (fast, time-delay) and rating |
| Thermal-magnetic breaker | Trips on overload and short circuit | May not trip fast enough for a short at the end of a long, high-resistance cable |
| Electronic circuit breaker / current limiter | Per-channel current limiting, often with status signaling | Useful for isolating faults to branches |
| Power supply current limit | Constant-current or hiccup behavior | Supply voltage may collapse under a fault, resetting everything on the rail |

A **short at the end of a long cable** limits current by cable resistance, so the current may be lower than the breaker's trip threshold yet still collapse the supply voltage. This is a reason to size protection to the cable and to split supplies by function.

**Selectivity and branching:** Use per-branch protection (fuses, electronic breakers, or distribution blocks) so that a fault in one field circuit does not drop the supply to the controller.

#### Separating Supplies

| Practice | Benefit |
| --- | --- |
| Separate supply for the PLC and logic versus the field loads (solenoids, brakes, contactors) | Field-side faults and inductive disturbances do not reset the controller |
| Separate supply for analog instrumentation | Cleaner reference, less noise |
| Separate supply for HMI and network equipment (where appropriate) | Isolation from load disturbances |
| Dedicated supply for safety circuits (per safety design) | Maintains safety integrity |

Separation does not remove the need for a coordinated grounding plan, especially where signals cross between supplies.

### Grounding Fundamentals

#### Types of Grounding

Terminology varies by region and standard; the functions are what matter.

| Type | Purpose | Typical Implementation |
| --- | --- | --- |
| **Protective earth (PE) / equipment grounding** | Safety: provides a low-impedance fault path so protective devices operate and enclosures do not remain energized | Green/yellow conductor bonded to enclosures, back-panel, motors, and the supply earth |
| **System grounding (grounded neutral or earthing system)** | Defines the relationship of the power system to earth | Set by the utility or facility design (TN, TT, IT systems and their variants under IEC; solidly grounded or impedance-grounded under NEC practice) |
| **Functional earth (FE) / signal ground / reference** | Noise control and reference for electronic circuits and shields | Dedicated terminals or rails on PLCs, drives, and shielded cable terminations; connection method per manufacturer |
| **Shield grounding** | Drains induced noise from cable shields | Termination at one or both ends depending on the signal type and the manufacturer's guidance |
| **Equipotential bonding** | Reduces voltage differences between conductive parts | Bonding conductors between enclosures, structures, and machine frames |

**Key Points**

- **Protective earth is a safety system.** Never disconnect, lift, or modify protective earth conductors to "cure" a noise problem. Noise reduction must be achieved within the safety requirements and the installation code.
- A good ground is not only a low resistance to earth. For noise and transients, **impedance at high frequency** matters, so short, wide conductors and braided straps outperform long thin wires.
- "Ground" is not a magic zero-volt sink. Currents flowing through the ground conductors create voltage differences between ground points.

#### Ground Potential Differences

When two ground points carry different currents, or are far apart, the voltage between them is:

$$V_{GPD} = I_{ground} \times Z_{ground}$$

where $Z_{ground}$ is the impedance of the ground path between the points. A shielded cable connecting two devices referenced to different ground points carries part of that current, and the shield can inject noise into the signal circuit or overheat in extreme cases.

**Example**

If $5\ \text{A}$ of stray current flows through a ground path of $0.2\ \Omega$ between two buildings:

$$V_{GPD} = 5 \times 0.2 = 1.0\ \text{V}$$

A 1 V potential difference is enormous compared with a 4-20 mA loop signal of about 1 V to 5 V across a $250\ \Omega$ resistor, or with a low-level thermocouple signal in the millivolt range, and it can corrupt readings or damage ports. Options include fiber optic links between buildings, isolators, and bonding conductors that carry the equalizing current.

#### Ground Loops

A **ground loop** occurs when a signal circuit has more than one connection to ground, so that circulating current flows through the signal reference or shield.

```mermaid
flowchart LR
    A["Device A (grounded at point 1)"] -- "Signal cable with shield" --> B["Device B (grounded at point 2)"]
    G1["Ground point 1"] --- A
    G2["Ground point 2"] --- B
    G1 -. "Ground path with potential difference" .- G2
```

| Symptom | Description |
| --- | --- |
| Hum (50/60 Hz) on analog signals | Mains-frequency component in readings |
| Offset or drift in analog values | A constant voltage added by ground current |
| Readings change when other equipment starts or stops | Ground current changes with other loads |
| Communication errors on serial links | Common-mode voltage exceeding transceiver tolerance |
| Damaged ports | Excess common-mode voltage |

Typical remedies:

| Remedy | Notes |
| --- | --- |
| Use isolated input modules, signal isolators, or isolated serial/network interfaces | Breaks the galvanic path while passing the signal |
| Use differential signaling | Rejects common-mode voltage within limits |
| Use fiber optic communications | Eliminates the electrical path |
| Ground the shield at one end only (for low-level analog signals, commonly the controller end) | Follow the manufacturer's guidance; some systems require both-end termination for high-frequency noise |
| Improve equipotential bonding | Reduces the voltage difference that drives the current |
| Avoid duplicate ground paths | Review all ground connections along the signal path |

Shield termination practice depends on signal type and frequency. Low-frequency analog signals often use single-point shield grounding, whereas high-frequency and EMI-heavy environments often benefit from 360-degree termination at both ends combined with good bonding. Follow the equipment manufacturer's installation guide.

#### Grounded vs. Floating (Ungrounded) Signals and Supplies

Many 24 VDC systems are designed either with the negative (0 V) bonded to PE at one point, or with the 0 V floating, sometimes monitored by a ground-fault detector. Each has implications:

| Arrangement | Characteristics | Diagnostic Considerations |
| --- | --- | --- |
| **0 V bonded to PE at a single point** | Common arrangement; a single ground fault on the positive creates a fault current path that can trip protection | A second, unintended ground connection of 0 V creates a ground loop |
| **Floating 0 V with ground-fault monitoring** | Single ground fault does not trip protection but is detected by monitoring | An undetected first ground fault leaves the system one fault away from an unintended current path |
| **Systems with isolated modules** | Each isolated group has its own reference | Mixing references across groups requires understanding of the isolation design |

Always follow the supply and PLC manufacturers' guidance on where and how to connect 0 V to PE.

### Grounding Diagnostics

#### Protective Earth Continuity

With power removed and verified absent, check continuity between:

| Point A | Point B | Expected |
| --- | --- | --- |
| Panel PE bus | Enclosure door and back-panel | Low resistance (per the applicable code, commonly a small fraction of an ohm; follow the machine standard such as IEC 60204-1 test requirements) |
| Panel PE bus | Motor frames, remote enclosures | Low resistance |
| PE terminal of each device | PE bus | Low resistance |
| Panel PE bus | Plant ground (earth) electrode or building ground | Per the installation's specified test |

Use a low-resistance ohmmeter capable of the required test current (some standards specify a minimum test current for protective bonding tests). A standard multimeter's continuity function applies a very small current and can pass a poor connection. Formal protective bonding and earth fault loop impedance tests are normally performed by qualified personnel with approved instruments.

Painted or anodized surfaces can prevent bonding between a device or back-panel and the enclosure. Remove the coating at contact points or use star washers or bonding straps designed for the purpose.

#### Ground Resistance and Earth Electrode Testing

Earth electrode resistance (resistance of the grounding electrode system to the mass of earth) is measured with specialized earth testers (for example, fall-of-potential or clamp-on methods). Acceptable values depend on the code, soil conditions, and application. This testing is a specialist task that should follow the instrument manufacturer's and applicable standard's methods.

#### Measuring Ground Potential Difference

1. Identify the two ground points of interest (for example, the PLC panel ground bus and a remote device or enclosure).
2. With the system running, measure AC and DC voltage between them with a high-impedance meter, and, where safe and appropriate, a scope.
3. Record readings under different operating conditions (drives running, welders operating).

A reading of more than a small fraction of a volt is generally worth investigating. Typical acceptance thresholds depend on the signal type and equipment; consult the manufacturer's installation guide [thresholds vary].

Also measure the **AC current in the shield or ground conductor** with a clamp meter capable of low-current AC measurement. Significant current on a shield is a sign of a ground loop or stray current path.

#### Identifying Stray Current

Stray currents flow in unintended paths: through structural steel, conduit, cable shields, or process piping. Signs:

| Sign | Interpretation |
| --- | --- |
| Current on a PE conductor during normal operation | Possible leakage, neutral-to-ground connection downstream, or VFD common-mode current |
| Current on cable shields | Ground loop or noisy equipment |
| RCD/GFCI nuisance tripping | Leakage current from filters, long motor cables, or insulation degradation |
| Voltage between enclosures | Poor bonding or stray current |

A **neutral-to-ground bond** in the wrong place (downstream of the service or separately derived system bond) diverts neutral current onto ground paths, creating noise and potential safety issues. Check wiring against the local code.

#### Checking Insulation to Ground

Insulation resistance testing with a megohmmeter reveals leakage to ground from cables and equipment.

**Key Points**

- Perform insulation tests **only** with the circuit de-energized, locked out, and with sensitive electronics (PLC modules, drives, power supplies, sensors) disconnected. The test voltage can destroy electronic equipment.
- Test voltage and acceptance criteria depend on the equipment and standard; use the manufacturer's instructions.
- Trend results over time and correct for temperature when comparing.

### Variable Frequency Drives and Grounding

Drives are among the largest sources of electrical noise in a panel. They generate fast voltage edges (PWM) that create **common-mode currents** which flow through motor cable capacitance and the motor frame to ground, then return through the ground system.

| Issue | Effect | Mitigation |
| --- | --- | --- |
| Common-mode current in PE and shields | Noise in analog signals, communication errors, bearing damage in motors | Shielded motor cable with 360-degree termination, short bonding paths, proper drive grounding, common-mode chokes where specified |
| High-frequency noise radiated by motor cables | Interference with nearby signal cables | Separate routing; maintain spacing; cross at right angles |
| Line-side harmonics and noise | Disturb other loads on the same supply | Line reactors, DC chokes, EMC filters, isolation transformers |
| Leakage current to PE (from EMC filters and cable capacitance) | RCD trips; PE conductor sizing requirements | Follow drive manual for allowable RCD types and PE conductor size |
| Long motor cable reflections | Overvoltage at motor, insulation stress, ground faults | Output reactors or dv/dt filters, shorter cable |

EMC filter and ground-screw (or jumper) configurations vary across drive models and power system types. In some power system arrangements (for example, ungrounded or corner-grounded systems), built-in filter ground connections must be disconnected to avoid damage or unsafe conditions. **Follow the drive manufacturer's instructions** for the power system type in use.

Keep drive power wiring and control or signal wiring physically separate, and use shielded twisted-pair cable for analog references and encoder signals.

### Noise, Transients, and Suppression

#### Noise Coupling Mechanisms

| Mechanism | Description | Typical Fix |
| --- | --- | --- |
| **Conductive** | Noise travels along shared conductors (supply, ground) | Separate supplies, filters, isolation |
| **Capacitive (electric field)** | Voltage changes couple through stray capacitance | Shielding, spacing, grounded shields |
| **Inductive (magnetic field)** | Changing current induces voltage in loops | Twisted pairs, small loop area, separation, magnetic shielding |
| **Radiated (RF)** | Electromagnetic waves from radios, welders, drives | Shielded enclosures, ferrites, distance |
| **Common-impedance** | Two circuits share a return path, so one's current creates a voltage in the other | Separate return paths, star ground arrangements |

#### Inductive Load Suppression

When a coil (relay, contactor, solenoid, brake) is de-energized, the collapsing magnetic field generates a large voltage spike that can damage output contacts and drivers and radiate noise.

| Load | Suppression | Notes |
| --- | --- | --- |
| DC coil | Flyback (freewheeling) diode across the coil, cathode to positive | Slows dropout; verify polarity |
| DC coil needing faster release | Diode plus Zener, or a varistor | Trade-offs with dropout time |
| AC coil | RC snubber or MOV across the coil | Select values per the coil data |
| Contacts switching inductive loads | RC snubber across contacts (AC) or diode (DC) | Choose per contact ratings |

Mount suppression **at the coil** to minimize the radiating loop. A flyback diode with reversed polarity acts as a short circuit when the coil energizes, so check polarity before energizing. Test diodes with the meter's diode function.

#### Surge Protection

| Device | Use |
| --- | --- |
| Transient voltage surge suppressor (TVSS/SPD) at the panel input | Limits lightning- and switching-induced surges on the AC supply |
| Surge protectors on signal and communication lines entering from outdoors or other buildings | Protect I/O and network ports |
| Coordination of protection stages | Primary protection at the service entrance; secondary protection near the equipment |

Surge protective devices need a **low-impedance connection to ground** to be effective; long ground leads reduce protection, because inductance in the lead adds voltage:

$$V_{lead} = L \frac{di}{dt}$$

Typical lead inductance is on the order of one microhenry per meter, so a fast surge current through a long ground lead can generate significant voltage across it. Keep SPD ground leads as short and straight as possible.

#### Wiring Practices for Noise Control

| Practice | Rationale |
| --- | --- |
| Separate power, control, and low-level signal wiring (different ducts or adequate spacing) | Reduces coupling |
| Cross power and signal cables at right angles | Minimizes mutual coupling |
| Twisted pairs for signals | Cancels magnetic-field pickup |
| Shielded cable for analog, encoder, and communication signals | Reduces electric-field pickup |
| Keep unshielded sections of cable short, with the shield terminated close to the entry point | Limits unprotected length |
| Use ferrules and proper termination | Prevents strand-loosening and intermittent contacts |
| Route cables along grounded metal surfaces (back-panel, trays) | Provides a return path and shielding benefit |
| Avoid long parallel runs with VFD output cables | Limits coupling |
| Use fiber optics for long runs or noisy environments | Immune to EMI and ground differences |

### Analog Signals and Grounding

Analog signals are particularly sensitive to power and ground quality.

| Symptom | Likely Power or Grounding Cause | Checks |
| --- | --- | --- |
| Reading jitters, 50/60 Hz hum | Ground loop, unshielded cable, noisy supply | Measure AC on the signal, check the shield, check ground potential |
| Constant offset that changes with other loads | Ground potential difference, common-impedance coupling | Measure voltage between grounds; review the grounding scheme |
| Drift with temperature or time | Supply regulation, reference drift (also sensor effects) | Check supply voltage and ripple, module reference |
| Large spikes | Switching transients from inductive loads or drives | Scope; check suppression and cable routing |
| Reading flatlines near the top of the range | Loop supply compliance too low | Check loop voltage under load |
| Wrong value only when a motor runs | EMI or ground current from the drive | Compare timestamps; shield and ground review |

Where a loop-powered transmitter shares a supply with noisy loads, use a dedicated or filtered supply for instrumentation, or an isolating signal conditioner.

### Specific PLC Symptoms and Their Power or Grounding Causes

| Symptom | Possible Power/Grounding Cause | First Checks |
| --- | --- | --- |
| Controller faults or resets at random | Supply dips, inrush, noisy supply, loose terminal, ground transients | Min/Max on the DC rail at the CPU; controller fault log timestamps |
| Controller loses program or retained data | Low battery, power interruptions, voltage dips | Battery status, supply hold-up, power logs |
| Module drops out of the backplane or rack | Marginal backplane power, poor module seating, noise | Supply loading, seating, grounding of the rack |
| Inputs turn on without the sensor | Leakage, induced voltage (ghost voltage), noise on long unshielded wires, floating reference | Measure with a loaded meter, check wiring separation and shielding |
| Outputs energize unexpectedly | Leakage through solid-state outputs, wiring to wrong common, noise | Measure with the load connected, check commons and suppression |
| Communications dropouts | Common-mode voltage, ground loop, noise, supply sag to network devices | Check switch and device supply, cable shielding, port error counters |
| HMI reboots | Supply dips, shared supply with inductive loads | Separate supplies, check voltage under load |
| Repeated module or port failures | Surges, common-mode overvoltage, static, ground potential difference | Inspect surge protection, grounding, and cabling between buildings |
| Static shocks or random faults when operators touch equipment | Poor bonding, low humidity, ESD | Check bonding, install ESD controls (grounded mats, wrist straps for service work) |
| Drive trips on undervoltage or phase loss | Supply dips, loose lugs, imbalance | Check input voltage, terminals, upstream devices |
| RCD/GFCI trips with no obvious fault | Leakage current from drives, filters, long cables, or damaged insulation | Measure leakage, check the RCD type and settings, insulation test (components disconnected) |
| Enclosure or machine frame tingles when touched | **Hazard.** Ground-fault, missing PE, leakage | Stop work, de-energize, notify qualified electricians; do not continue until resolved |

### Detecting Power Problems from the PLC

The controller itself can supply valuable evidence.

| Technique | Description |
| --- | --- |
| **Supply monitoring input** | Many supplies provide a DC-OK relay or status signal; wire it to a PLC input and log changes |
| **Analog monitoring of 24 VDC** | Measure the rail through an analog input module (via a suitable divider or dedicated monitoring module, following the manufacturer's guidance) to log voltage history |
| **Controller diagnostic buffer** | Review time-stamped power-up, mode-change, and fault events |
| **Power-up and stop counters** | Increment a retentive counter at each startup to reveal unnoticed resets |
| **Drive diagnostics over the network** | Read DC bus voltage, input voltage, and fault history from drives |
| **Heartbeat counters** | Detect resets or frozen devices |

**Example**

```pascal
// Structured Text: detect and log undetected power interruptions
// Assumes: Supply_OK (BOOL) from the supply's DC-OK contact,
//          First_Scan (BOOL, TRUE on the first scan after a start),
//          PowerUp_Count (DINT, retentive), Brownout_Count (DINT, retentive),
//          F_Supply (F_TRIG), TON_Drop (TON)

// Count controller restarts (retentive variable required)
IF First_Scan THEN
    PowerUp_Count := PowerUp_Count + 1;
    Last_Start_DT := Current_DT;
END_IF;

// Count supply "not OK" events lasting more than 20 ms
TON_Drop(IN := NOT Supply_OK, PT := T#20ms);
F_Supply(CLK := TON_Drop.Q);   // F_TRIG: pulse when the drop condition ends
IF TON_Drop.Q AND NOT Drop_Latched THEN
    Brownout_Count := Brownout_Count + 1;
    Last_Brownout_DT := Current_DT;
    Drop_Latched := TRUE;
END_IF;
IF Supply_OK THEN
    Drop_Latched := FALSE;
END_IF;
```

**Output**

| Condition | Result |
| --- | --- |
| Controller restarts | `PowerUp_Count` increments and the start time is recorded |
| Supply status signal drops for more than 20 ms | `Brownout_Count` increments once per event |
| Supply returns | The latch clears and the logic is armed for the next event |

If the controller itself loses power during a supply failure, this logic will not run during the outage; it can only record the event on the next start or when the status signal changes while the controller is still alive. Retentive variable behavior, first-scan flags, and timer instruction syntax vary by platform. The 20 ms threshold is an example value.

### Instruments and Measurement Techniques

| Instrument | Application | Notes |
| --- | --- | --- |
| True-RMS multimeter with Min/Max and logging | Supply voltage dips and swells | Choose appropriate CAT rating |
| Oscilloscope (isolated channels or differential probes) | Ripple, noise, transients, switching events | Never ground a scope probe to a circuit that is not at ground potential |
| Power quality analyzer | Sags, swells, harmonics, transients, flicker | Time-stamped events help correlation |
| Clamp meter (including low-current/leakage clamp) | Load current, ground current, shield current | Verify the clamp's range and accuracy |
| Thermal imaging camera | Hot connections and overloaded components | Take images under load |
| Low-resistance ohmmeter (micro-ohmmeter) | Bonding and connection resistance | Higher test current gives more reliable results on bonds |
| Earth ground tester | Electrode resistance, soil resistivity | Specialist task |
| Megohmmeter | Insulation resistance | Disconnect electronics first |
| Ground-loop impedance tester | Fault-loop impedance for protection verification | Performed by qualified personnel per the code |
| Data logger (voltage, temperature) | Long-term trends | Correlate with machine events |

#### Measuring Ripple and Noise

Measure ripple on the DC rail at the load, not only at the supply output, using a scope with AC coupling and a short ground lead (a "spring" ground clip rather than a long ground wire, which would pick up noise from the environment and distort the reading). Compare with the supply and load datasheets. A scope bandwidth limit (for example, 20 MHz) is often used for ripple measurements as specified by the supply manufacturer; consult the datasheet for the measurement method.

#### Min/Max Capture Method

1. Connect the meter across the suspect DC rail at the controller terminals.
2. Enable Min/Max recording (and, if available, a response-time or "fast" capture mode for short dips).
3. Operate the machine normally or provoke the suspected load (starting a motor, energizing solenoids).
4. Review the minimum voltage and compare with the device's lower limit.

A meter's Min/Max function has a finite response time, so very short dips (microseconds to a few milliseconds) can be missed; use a scope or a power quality recorder with transient capture for these.

### Case Study

**Scenario:** A packaging machine's PLC resets about once per shift, usually when a large conveyor drive accelerates. Fault logs show a "power loss" event. Supply voltage at the 24 VDC power supply reads a steady 24.1 V when checked.

**Investigation steps:**

1. **Preserve evidence.** Export the controller fault log; note reset times.
2. **Correlate.** Reset times match conveyor drive acceleration events.
3. **Measure at the supply under load.** Output holds at 24.0 V during the event: the supply is not the issue.
4. **Measure at the controller terminals** with a Min/Max meter during acceleration.

**Example**

| Measurement point | Normal | During drive acceleration |
| --- | --- | --- |
| Supply output terminals | 24.1 V | 24.0 V |
| Controller power terminals | 23.9 V | 19.4 V minimum |

The controller sees a deep dip that the supply does not. The difference points to the wiring between them.

5. **Inspect distribution.** A thermal image under load reveals a hot terminal on a shared distribution block feeding both the controller and several solenoid valves. The terminal screw is loose; a solenoid group switching on at the same moment as the drive acceleration pulls current through the high-resistance connection and drops the voltage at the controller.

Voltage drop at the loose connection with $I = 6\ \text{A}$ and an added contact resistance of $0.75\ \Omega$:

$$V_{drop} = 6 \times 0.75 = 4.5\ \text{V}$$



$$V_{controller} \approx 23.9 - 4.5 = 19.4\ \text{V}$$

This matches the measured minimum.

6. **Corrective action.** Replace the damaged distribution block, re-terminate with ferrules to the specified torque, and separate the controller feed from the solenoid group using a dedicated branch protection device.
7. **Verification.** Monitoring continues across multiple shifts. The Min/Max readings stay above 23.5 V at the controller, and the power-up counter no longer increments unexpectedly.

**Conclusion:** The supply was healthy. The problem was a high-resistance connection in the distribution path, which only produced a dip when the shared load switched. This is why measurements must be taken **at the device, under load, over time**.

### Diagnostic Quick Reference

| Symptom | First Measurement | Probable Causes |
| --- | --- | --- |
| Controller resets at random | Min/Max on the DC rail at the CPU | Supply dips, loose terminal, overloaded supply |
| Resets correlate with a motor or drive starting | AC input and DC rail during the start | Voltage sag, shared supply, undersized feeder |
| Supply cycles on and off | Output current with loads progressively disconnected | Overload, short circuit, excessive inrush |
| Low voltage at far-end devices | Voltage at the device under load | Conductor too small or long, high-resistance connections |
| Analog values jitter or hum | AC voltage on the signal, shield and ground checks | Ground loop, unshielded or poorly routed cable, noisy supply |
| Analog offset changes with other loads | Voltage between ground points | Ground potential difference, common-impedance coupling |
| Inputs on without a sensor | Voltage at the terminal with the sensor disconnected | Leakage, induced voltage, noise |
| Network errors increase when a drive runs | Port error counters versus drive state | Common-mode noise, shield or ground problem |
| RCD/GFCI nuisance trips | Leakage current measurement | Drive filters, cable capacitance, insulation damage |
| Repeated module failures | Surge protection and grounding inspection | Transients, common-mode overvoltage, poor bonding |
| Static or shock on touch | PE continuity and bonding check (de-energized) | Missing or poor protective earth, ESD |
| Hot terminals or discolored insulation | Thermal image under load | Loose or undersized connection |

### Preventive Practices

| Practice | Benefit |
| --- | --- |
| Size supplies with margin and account for derating and inrush | Prevents overload and shutdown |
| Separate supplies for logic, field loads, and analog instrumentation | Isolates disturbances |
| Provide branch protection and, where useful, supervised electronic breakers | Limits fault impact and aids diagnosis |
| Use properly sized conductors and keep runs short | Limits voltage drop |
| Use ferrules and apply specified torque | Prevents loose connections |
| Re-torque and inspect terminations periodically (de-energized), and use thermal imaging under load | Finds degrading connections |
| Establish a single, documented grounding scheme: PE bonding, functional earth, shield termination | Avoids unintended current paths |
| Bond back-panels and doors with straps designed for the purpose; remove paint at contact points | Maintains low-impedance bonds |
| Use isolators or fiber for connections between separately grounded areas | Eliminates ground loop and potential-difference problems |
| Install surge protection with short, low-impedance ground leads | Protects against transients |
| Suppress inductive loads at the source | Reduces noise and contact wear |
| Install drives per the manufacturer's EMC guidance (filters, shielded cable, 360-degree terminations) | Controls conducted and radiated noise |
| Monitor supply status, DC voltage, and restart counters from the PLC | Early warning of degrading power quality |
| Monitor panel temperature and maintain ventilation | Prevents thermal derating failures |
| Test and record baseline values (voltage, ripple, current, ground leakage) at commissioning | Provides a reference for later diagnosis |
| Keep as-built drawings of power distribution and grounding | Faster troubleshooting |

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Checking voltage only at the supply, unloaded | Misses dips and voltage drop at the device | Measure at the device, under load, with Min/Max or a logger |
| Lifting or modifying protective earth to cure noise | Serious shock hazard, code violation | Never defeat PE; solve noise with approved methods |
| Grounding shields at both ends without understanding the consequences (or at one end when both are required) | Ground loops or insufficient shielding | Follow the manufacturer's shield termination guidance |
| Using a long, thin wire for a ground connection | High impedance at high frequency, poor noise and surge performance | Short, wide, low-impedance conductors or braided straps |
| Using a continuity beeper to verify protective bonding | Poor connections pass the test | Use a low-resistance ohmmeter with adequate test current |
| Painted or coated surfaces at bonding points | No real bond | Remove coating or use bonding hardware |
| Running power and signal cables together | Noise coupling | Separate routing, crossing at right angles |
| Sharing one supply among logic, solenoids, and noisy loads | Resets and noise | Separate supplies or provide isolation |
| Oversized breakers or fuses chosen to stop nuisance trips | Unprotected cables, fire risk | Fix the overload or inrush; size protection to the conductor and equipment |
| Megohmmeter applied with electronics connected | Destroyed equipment | Disconnect sensitive devices before testing |
| Connecting a grounded scope probe to a non-grounded circuit | Short circuit, equipment damage, injury | Use isolated or differential measurement |
| Ignoring a latent failure in a redundant supply | Total outage on the next failure | Monitor each supply, test redundancy |
| Replacing modules repeatedly without addressing the cause | Recurring failures | Investigate surges, grounding, and supply quality |
| Assuming a supply is healthy because the output LED is lit | Missed ripple, dips, and overloads | Measure under load |
| Not documenting grounding changes | Future troubleshooting difficulty, accidental loops | Update drawings and records |

### Safety Considerations

**Key Points**

- **De-energize, lock out, and verify zero energy** before inspecting or modifying power and grounding connections. Use live-dead-live testing with a properly rated meter.
- **Do not defeat or modify protective earth conductors.** If a ground problem is suspected, treat equipment as potentially energized until proven otherwise.
- **Live measurements** (voltage logging, scope work, thermal imaging with panels open) must follow site electrical safety rules, appropriate PPE, and be performed only by qualified personnel.
- **Stored energy in drives and supplies:** wait for the manufacturer's discharge time and measure before touching.
- **Report enclosure or frame voltage immediately:** any indication that a machine frame is energized is a hazard that must be resolved before continuing.
- **Do not bypass safety circuits** or protective devices to eliminate nuisance trips.
- Ground testing (earth resistance, fault-loop impedance, protective bonding) should be performed by qualified persons, using instruments and methods defined by the applicable standard.
- Wiring requirements, colors, and testing criteria differ across regions and codes. Consult the governing code and manufacturer documentation.
- This reference is general technical guidance. It does not replace site procedures, manufacturer instructions, or applicable electrical and machine safety codes.

### Best Practices

1. **Measure where it matters:** at the device terminals, under load, over time.
2. **Capture transients with the right tool:** Min/Max for slow dips, scope or power analyzer for fast events.
3. **Inspect connections first.** Loose terminals and damaged lugs are among the most common causes of power faults.
4. **Design power with margin and separation:** appropriately sized supplies, branch protection, and separate supplies for logic, field, and instrumentation.
5. **Treat grounding as a system:** safety bonding, functional earth, shield termination, and equipotential bonding each have a purpose and must be coordinated.
6. **Never compromise protective earth** for noise reduction.
7. **Avoid ground loops** with isolation, differential signaling, or fiber where grounds are separated.
8. **Suppress inductive loads at the source** and install surge protection with short ground leads.
9. **Follow drive installation guidance** for filters, cable, and grounding.
10. **Instrument the PLC** to log supply status, restarts, and drive power data.
11. **Baseline and trend** voltage, ripple, current, and leakage so that degradation is visible.
12. **Document all changes** and keep drawings, torque records, and test results current.
13. **Verify fixes over a long observation period** appropriate for the fault frequency.

### Next Steps and Practice

1. Measure the voltage at a PLC's power terminals and at the 24 VDC supply output under load on a training panel, and calculate the distribution voltage drop.
2. Use a meter's Min/Max function while switching a representative inductive load, and compare the readings with and without a flyback diode.
3. Calculate the supply size for a sample panel using the 1.25 margin guideline and compare it with real supply datasheets.
4. Capture ripple on a DC supply with a scope using proper probing technique, and compare the result with the datasheet.
5. Perform a supervised thermal imaging scan of a loaded panel and identify temperature differences between similar terminations.
6. Practice a protective earth continuity check with a low-resistance ohmmeter on a trainer, and compare the result with a standard continuity beeper.
7. Build a PLC routine that counts power-ups and supply-OK drops and logs timestamps.
8. Create a grounding diagram for a sample panel showing PE, functional earth, shield terminations, and 0 V bonding.
9. Use a lab setup to demonstrate a ground loop in an analog signal, then correct it with an isolator or revised shield termination.
10. Write an inspection checklist for power distribution and grounding for a recurring preventive maintenance task.

**Related Topics**

- Intermittent Fault Diagnosis
- Using Multimeters and Loop Calibrators
- Diagnosing Sensors and Actuators
- Diagnosing Motors and Drives
- Diagnosing Network Problems
- 24 VDC Power Supply Selection and Sizing
- Grounding, Shielding, and Noise Mitigation
- Surge Protection and Lightning Protection for Control Systems
- Power Quality Analysis and Mitigation
- UPS and Backup Power for Control Systems
- EMC Installation Practices for Variable Frequency Drives
- Inductive Load Suppression
- Thermal Imaging for Electrical Maintenance
- Insulation Resistance Testing
- Lockout/Tagout and Electrical Safety