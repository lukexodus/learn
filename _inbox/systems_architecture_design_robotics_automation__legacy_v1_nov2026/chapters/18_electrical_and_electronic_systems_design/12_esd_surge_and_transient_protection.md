## ESD, Surge and Transient Protection


### Overview

Robotic and automation electronics operate in an electrically violent environment. Motor drives switch hundreds of volts in nanoseconds, contactors and solenoids interrupt inductive currents, long cables pick up induced energy from lightning and switching events, and human operators and tool changers deliver electrostatic discharge (ESD) to connectors and enclosures. Each of these produces a **transient**: a brief, high-amplitude deviation of voltage or current that can upset logic, corrupt communications, degrade components cumulatively, or destroy them outright.

Transient protection is the discipline of (1) characterizing the threat, (2) deciding where the energy enters, (3) diverting or blocking that energy with the right protective components, and (4) verifying the result against standardized tests. It is a system-level design task that spans schematic, PCB layout, cabling, enclosure grounding, and firmware resilience.

**Key Points**

- Transients are classified by energy and duration: ESD (nanoseconds, low energy, very high voltage), EFT/burst (nanoseconds, repetitive), and surge (microseconds to milliseconds, high energy).
- Protection works by **clamping**, **crowbarring**, **filtering**, or **isolating**; most real designs combine several stages that coordinate with each other.
- Place protection **at the point of entry** and give the diverted current a short, low-inductance path to chassis or reference ground.
- Layout is as important as component choice: a few nanohenries of trace inductance can negate a correctly chosen TVS diode.
- Hardware protection should be paired with firmware tolerance (watchdogs, retries, CRC checks) because some upsets cannot be fully prevented.

### Transient Sources in Robotics and Automation

| Source | Mechanism | Typical character |
| --- | --- | --- |
| Human ESD | Charge on operator discharged through connector, button, or enclosure seam | Rise time under 1 ns, peak currents of tens of amperes, duration around 100 ns |
| Machine/tool ESD | Charged tooling, conveyor belts, plastic film handling, tool changers | Similar to human ESD, with potentially higher stored charge |
| Electrical fast transient (EFT/burst) | Arcing contacts opening on inductive loads (relays, contactors, solenoids) | Bursts of fast pulses, 5 kHz to 100 kHz repetition, coupled through cables |
| Surge | Lightning-induced voltages, large load switching, power-grid faults | Microsecond to millisecond pulses, high energy (hundreds of volts to kilovolts) |
| Inductive kickback | Interrupted current in coils, motor windings, brake coils | Voltage spike of magnitude $L\,di/dt$ across the coil |
| Load dump (mobile and battery systems) | Sudden disconnection of a battery with charged alternator or a regenerating load | Long-duration overvoltage of several times nominal bus voltage |
| Motor drive PWM edges | High dV/dt switching with cable reflections | Overshoot at motor terminals, common-mode currents |
| Hot-plug and inrush | Connecting a live supply to capacitive loads | Ringing overshoot, up to roughly twice the supply voltage |
| Regenerative energy | Decelerating motors pumping energy back into the DC bus | Bus overvoltage over milliseconds to seconds |

#### Physics of the Inductive Spike

When current $I$ through an inductance $L$ is interrupted in time $\Delta t$, the induced voltage is approximately:

$$V = L\,\frac{di}{dt} \approx L\,\frac{I}{\Delta t}$$

**Example**

A 24 V solenoid with $L = 50\,\text{mH}$ carrying $I = 0.5\,\text{A}$ is switched off by a relay contact that opens in $\Delta t = 10\,\mu\text{s}$:

$$V \approx 0.05 \times \frac{0.5}{10\times10^{-6}} = 2500\ \text{V}$$

In practice the voltage is limited by arcing across the opening contact and stray capacitance, but the spike is large enough to damage semiconductors and to radiate into neighbouring wiring.

**Conclusion**: Every inductive load needs a designed current-decay path (flyback diode, TVS, RC snubber, or varistor) selected for the required turn-off time and voltage limit.

#### ESD Energy Model

The standard human-body model (HBM) represents a person as a capacitor discharging through a resistor. The IEC 61000-4-2 network uses 150 pF charged to the test voltage and discharged through 330 Ω:

$$E = \tfrac{1}{2}\,C\,V^2$$

**Example**

At an 8 kV contact discharge with $C = 150\,\text{pF}$:

$$E = 0.5 \times 150\times10^{-12} \times (8000)^2 \approx 4.8\ \text{mJ}$$

The energy is small, but the current peak (roughly 30 A at the first peak for an 8 kV contact discharge, with a sub-nanosecond rise) and the very fast edge are what damage unprotected inputs. [Inference: the exact waveform values should be taken from the current edition of IEC 61000-4-2.]

### Threat Classification and Applicable Standards

| Standard | Phenomenon | Notes |
| --- | --- | --- |
| IEC 61000-4-2 | ESD immunity | Contact and air discharge; typical industrial levels 4 kV contact / 8 kV air, with higher levels used for harsh environments |
| IEC 61000-4-4 | Electrical fast transient/burst | Applied on power, signal, and control ports |
| IEC 61000-4-5 | Surge immunity | 1.2/50 µs voltage and 8/20 µs current combination wave; line-to-line and line-to-ground |
| IEC 61000-4-12 | Ring wave immunity | Oscillatory transients |
| IEC 61000-4-11 / -29 | Voltage dips, interruptions, and variations (AC / DC) | Brownouts and short interruptions |
| IEC 61000-6-2 / 6-4 | Generic industrial immunity / emissions | Common basis for industrial equipment compliance |
| IEC 61131-2 | PLC equipment requirements | Includes immunity levels for industrial controllers |
| IEC 61800-3 | Adjustable speed electrical power drive systems (EMC) | Drive-specific EMC requirements |
| ISO 7637-2 / ISO 16750-2 | Automotive transients and load dump | For vehicle-connected and mobile equipment |
| ANSI/ESDA/JEDEC JS-001, JS-002 | Component-level ESD (HBM, CDM) | Device handling robustness, not system-level immunity |
| ANSI/ESD S20.20 | ESD control programs in manufacturing | Factory handling and assembly |
| IEC 61643 series | Surge protective devices | Classification and testing of SPDs for power and signal lines |
| UL 1449 / IEC 61643-11 | SPDs for low-voltage power | Type 1/2/3 classification |

Performance criteria in these standards (for example Criterion A: normal operation; B: temporary degradation with self-recovery; C: operator intervention required) should be defined for each function, with safety functions normally required to remain at Criterion A or fail safe.

### Protection Architecture

```mermaid
flowchart LR
    EXT[External port: cable, connector, enclosure] --> S1[Stage 1: Coarse protection - GDT / MOV / SPD]
    S1 --> S2[Stage 2: Decoupling - series R / L / ferrite / PTC]
    S2 --> S3[Stage 3: Fine protection - TVS diode / ESD array]
    S3 --> S4[Stage 4: On-chip protection + IC input]
    S1 -.diverted current.-> CH[Chassis / protective earth]
    S3 -.diverted current.-> GND[Board ground plane]
    GND --- CH
```

The layered approach is used because no single device is both high-energy and fast:

- **Stage 1 (coarse)** absorbs most of the energy but clamps to a relatively high voltage and responds more slowly.
- **Stage 2 (decoupling)** provides a series impedance that limits the current into stage 3 and gives coordination between the stages.
- **Stage 3 (fine)** clamps quickly to a low voltage to protect the sensitive silicon.
- Coordination means that the fine stage does not see more energy than it can handle and that the coarse stage actually conducts before the fine stage is overstressed.

### Protection Components

#### Transient Voltage Suppressor (TVS) Diodes

A TVS diode is a silicon avalanche device that remains high impedance below its breakdown voltage and clamps rapidly when the voltage exceeds it.

Key parameters:

| Parameter | Meaning |
| --- | --- |
| $V_{RWM}$ (working/stand-off voltage) | Maximum continuous voltage with negligible leakage; must be at or above the highest normal signal or supply voltage |
| $V_{BR}$ (breakdown voltage) | Voltage at which conduction begins at a specified test current |
| $V_C$ (clamping voltage) | Maximum voltage across the device at the specified peak pulse current $I_{PP}$ |
| $I_{PP}$ / $P_{PP}$ | Peak pulse current and power rating for a defined waveform (for example 10/1000 µs or 8/20 µs) |
| $C_J$ (junction capacitance) | Capacitance added to the protected line; critical for high-speed signals |
| Polarity | Unidirectional (DC rails, single-ended signals) or bidirectional (AC-coupled or bipolar signals) |
| Dynamic resistance $R_{dyn}$ | Slope of the clamping curve; lower means tighter clamp at high current |

The clamping voltage at a given surge current can be estimated from:

$$V_C \approx V_{BR} + I_{PP}\,R_{dyn}$$

The protected device must tolerate $V_C$ (plus any overshoot from trace inductance) without damage.

**Example**

Protect a 24 V DC input (maximum operating voltage 28.8 V including tolerance). Choose a unidirectional TVS with $V_{RWM} \ge 30\,\text{V}$, such as a 30 V stand-off part with $V_{BR} \approx 33\,\text{V}$ and $V_C \approx 48\,\text{V}$ at its rated pulse current. A downstream regulator rated to 60 V absolute maximum is safe with margin, whereas a 40 V-rated regulator would not be. Always confirm $V_C$ against the **absolute maximum rating** of everything behind the clamp.

**Conclusion**: Select $V_{RWM}$ just above the worst-case operating voltage, then verify $V_C$ at the expected surge current against downstream ratings; a lower stand-off voltage gives a lower clamp but risks conduction or leakage under normal tolerance.

#### ESD Protection Arrays (Low-Capacitance TVS)

For high-speed interfaces such as USB, HDMI, Ethernet, CAN-FD, and camera links, use purpose-designed ESD diodes (often steering-diode structures) with very low capacitance (commonly below 1 pF for multi-gigabit links; [Inference: required capacitance depends on the signal rate and the channel's margin budget]). Place them at the connector with short, direct connections.

#### Metal Oxide Varistor (MOV)

A MOV is a voltage-dependent resistor based on zinc oxide grains. It conducts heavily above its varistor voltage and absorbs substantial energy, making it suitable for AC mains and high-energy surge.

- Advantages: high energy handling, low cost, bidirectional.
- Limitations: degrades with repeated surges (leakage increases and the clamping voltage drifts), relatively high capacitance, slower than TVS diodes, and failure mode may be thermal runaway unless thermally protected.
- Use thermally protected or fused MOV assemblies on mains, and follow the manufacturer's derating for repetitive pulses.

#### Gas Discharge Tube (GDT)

A GDT is a sealed ionizing gas gap that becomes a near-short (arc) when the voltage exceeds its spark-over voltage.

- Advantages: very high surge current capability, extremely low capacitance (around 1 pF or less), low leakage.
- Limitations: slow response (firing voltage overshoot under fast edges), **follow-on current** risk on DC supplies when the arc persists after the surge, and a high arc-hold voltage relationship to the circuit's supply.
- Commonly used on telecom, long signal lines, and as a coarse first stage combined with a fine TVS after a decoupling element.

#### Polymer ESD Suppressors and Varistor Arrays

Low-capacitance polymer suppressors suit very fast interfaces and small form factors; multilayer varistors (MLVs) offer surface-mount protection for low-voltage rails and moderately fast signals with good repeatability. Verify the clamping behavior against the required ESD level with the datasheet's IEC 61000-4-2 clamping curves.

#### Thyristor Surge Protectors (TSPD / Crowbar Devices)

A thyristor-based protector switches into a low-voltage "on" state after breakover, dissipating less power than a clamping device during the surge. Use where large currents must be diverted with low residual voltage, noting that the holding current must be higher than the line's available current to allow the device to turn off after the event (otherwise it latches and requires a power cycle, which can be intentional in crowbar designs).

#### Flyback Diodes, Snubbers and Freewheeling Paths

| Method | Behavior | Trade-off |
| --- | --- | --- |
| Flyback (freewheel) diode across coil | Clamps coil voltage to about one diode drop; carries the decay current | Slowest release of relay/solenoid (longer turn-off time) |
| Diode + Zener (or TVS in series with the diode) | Allows a higher reverse voltage, speeding decay | Must be rated for the coil energy |
| TVS across the coil or switch | Clamps to $V_C$ | Faster release than a plain diode |
| RC snubber across contact or coil | Damps ringing and reduces arcing | Dissipates power; needs correct sizing |
| MOV across coil (AC or DC) | Clamps symmetrical spikes | Degradation over cycles |

**Example**

A 24 V relay coil with $L = 0.4\,\text{H}$ and $I = 0.1\,\text{A}$ stores $E = \tfrac12 L I^2 = 2\ \text{mJ}$. A plain flyback diode (about 0.7 V drop) produces a decay time constant $\tau \approx L/R_{coil}$ with $R_{coil} = 240\,\Omega$, so $\tau \approx 1.7\ \text{ms}$, which may delay drop-out noticeably. Adding a 36 V Zener in series with the diode raises the decay voltage and shortens the drop-out time, at the cost of a higher clamp voltage on the switching transistor (which must tolerate roughly 24 + 36 V plus margin).

#### Series Elements and Filters

- **Series resistors** limit current into the clamp and IC pins; typical choices range from tens of ohms to hundreds of ohms depending on signal bandwidth and I/O drive.
- **Ferrite beads and common-mode chokes** block high-frequency transients but can ring with the capacitance that follows; avoid pairing a ferrite with low-ESR ceramic capacitance without damping.
- **PTC resettable fuses and electronic fuses (eFuses)** limit sustained overcurrent after a fault.
- **Pi and LC filters** at power entries attenuate conducted transients; ensure inductor saturation current exceeds the surge current.
- **Feed-through capacitors** at enclosure walls divert high-frequency noise to chassis before it enters.

#### Reverse-Polarity and Overvoltage Protection

- Series diode (simple, with a voltage drop), P-channel or N-channel MOSFET ideal-diode circuits (low loss), or a dedicated ideal-diode controller.
- **Overvoltage protection controllers** disconnect the load with a series FET when the input exceeds a threshold, providing a cleaner result than a clamp alone for long-duration overvoltage such as load dump. The FET must survive the input voltage while open.

### Protection at Each Port Type

#### DC Power Input (24 V Industrial and 48 V Systems)

```mermaid
flowchart LR
    IN[24 V input connector] --> F[Fuse or eFuse]
    F --> TVS[Unidirectional TVS to chassis-referenced ground]
    TVS --> RP[Reverse-polarity FET / ideal diode]
    RP --> OV[Overvoltage cutoff controller]
    OV --> LC[LC filter + bulk capacitor]
    LC --> REG[Downstream regulators]
```

- Use a fuse or eFuse first, then TVS, since a surge that exceeds the TVS rating should blow the fuse instead of destroying the board.
- Size the TVS for the surge waveform required (for example IEC 61000-4-5 at the specified source impedance, often 2 Ω for line-to-line tests) rather than only for the 10/1000 µs datasheet rating.

**Surge current estimate**

For an open-circuit surge voltage $V_S$ with generator source impedance $R_S$, the peak current into a clamp at voltage $V_C$ is approximately:

$$I_{PP} \approx \frac{V_S - V_C}{R_S}$$

**Example**

A 1 kV line-to-line surge with $R_S = 2\,\Omega$ into a TVS clamping at $V_C = 48\,\text{V}$ gives $I_{PP} \approx (1000 - 48)/2 \approx 476\ \text{A}$ for the 8/20 µs current waveform. A small SMBJ-class (600 W) part cannot handle this; a larger SMC/SMD-class (1.5 kW to 5 kW) device, a multi-device array, or a series impedance and coarse MOV/GDT stage is needed. [Inference: peak current ratings are waveform-dependent; consult the datasheet's 8/20 µs curve.]

**Conclusion**: Surge-level immunity requirements drive the protection scheme. For 24 V industrial I/O with low surge levels, TVS alone may suffice, but mains-connected and long-cable interfaces typically require coordinated multi-stage protection.

#### AC Mains Input

- Fuse, then MOV line-to-neutral and line-to-earth (or GDT plus MOV series combination to limit leakage), then common-mode and differential-mode filter stages, then X/Y capacitors, then the rectifier and bulk capacitor.
- Observe safety standard limits on earth leakage current, and ensure MOV and Y-capacitor ratings satisfy creepage, clearance, and safety approvals (for example IEC 62368-1, IEC 61010-1, or IEC 60950 legacy designs).
- Use a **thermal fuse or thermally protected MOV** where the failure mode may cause fire.

#### Digital I/O (24 V PLC-Style Inputs and Outputs)

- Series resistor (and sometimes a PTC) into an opto-isolator or digital isolator input, with a TVS or varistor at the connector.
- Outputs driving inductive loads need a clamp (integrated in high-side switch ICs or external diode/TVS).
- Reverse-polarity and short-circuit protection on output stages; choose smart high-side drivers with integrated diagnostics.

#### Analog Inputs (4-20 mA, 0-10 V, Sensor Bridges)

- Low-leakage TVS or clamping diodes to the rails, with series resistance to limit clamp current; leakage must not corrupt the measurement (check leakage at temperature).
- RC or differential filtering, with matched components for common-mode rejection.
- For isolated measurement, protect the isolation barrier from surges across it (with creepage, clearance, and a rated isolator).

#### Communication Interfaces

| Interface | Protection notes |
| --- | --- |
| CAN / CAN-FD | Bidirectional low-capacitance TVS array on CANH/CANL, common-mode choke, termination; transceivers with high bus-fault tolerance (for example ±40 V) simplify design |
| RS-485 / RS-422 | TVS or protected transceiver with surge rating, optional GDT for long lines, fail-safe biasing; isolated transceivers for ground potential differences |
| Ethernet (100/1000BASE-T) | Magnetics with integrated isolation (typically 1.5 kV rated), low-capacitance ESD array, and optional Bob Smith termination; observe the bonding of the center tap termination to chassis through a high-voltage capacitor |
| USB | Low-capacitance ESD diode at the connector, common-mode choke, VBUS overvoltage protection |
| EtherCAT / PROFINET | As Ethernet, with industrial connectors and shield handling at the enclosure |
| Encoder and sensor lines (RS-422, SSI, BiSS) | ESD arrays at the connector, series resistors, shielded cable terminated 360° |
| Camera links (MIPI, LVDS, GMSL, FPD-Link) | Very low-capacitance ESD at the connector; verify the protection does not degrade eye diagram |

#### Motor and Actuator Outputs

- Use output (dV/dt or sine) filters and shielded motor cable to limit reflected-wave overshoot on long cables, whose amplitude can approach twice the DC bus voltage depending on cable length and rise time. [Inference: the exact overshoot depends on cable length, rise time, and motor impedance.]
- Brake coils need a proper clamp that still permits timely brake release/engagement according to the safety analysis.
- DC bus overvoltage from regeneration is handled by **braking choppers** with brake resistors or by returning energy to the grid, plus a hardware overvoltage trip.

#### Battery and Mobile Robot Supplies

- Load-dump and cranking transients: use TVS rated for the expected transient energy (automotive-class TVS diodes) and overvoltage disconnect.
- Hot-plug of batteries: pre-charge and inrush limiting, with a TVS and snubber or damping network to handle cable-inductance ringing (an abrupt connection of a cable of inductance $L$ to an input capacitance $C$ rings up to nearly $2\,V_{in}$).

$$V_{peak} \approx 2\,V_{in} \quad \text{(underdamped LC ringing)}$$

### ESD Design Practice

#### Where ESD Enters

ESD reaches the electronics through connectors, buttons and switches, displays, seams and gaps in the enclosure, exposed screws, cable shields, and by induction from nearby discharges (radiated field coupling to traces and loops).

#### Current Path Strategy

The guiding rule is to **keep the ESD current out of the circuit ground** and divert it to chassis:

1. Use conductive enclosure or a shielded metal frame bonded to protective earth; bond connector shells to chassis with 360° contact.
2. Provide a low-impedance path from the connector shell to the chassis (screws, spring fingers, conductive gaskets).
3. Place ESD protection devices at the connector pins with the shortest possible loop to the ground the discharge will use.
4. Avoid routing sensitive traces under or near the discharge entry; use guard or ground pour between the entry and sensitive circuits.
5. Use insulating barriers or sufficient air gaps (creepage and clearance) where the enclosure is plastic, and design seam overlaps (labyrinth) to prevent arc-over to internal traces.
6. For isolated designs, provide a controlled **high-voltage capacitor** (for example 1 nF to 4.7 nF, rated for the isolation voltage) between chassis and signal ground to give high-frequency ESD a path across the isolation barrier, balancing this against leakage and isolation requirements.

#### Interface Between Board and Chassis

The board-to-chassis connection is a design decision, not an afterthought:

| Approach | Characteristics |
| --- | --- |
| Direct ground-to-chassis bond (mounting holes) | Lowest impedance path, but brings chassis noise into signal ground and can create ground loops |
| Chassis ground island connected via RC or capacitor to signal ground | Diverts ESD and common-mode current while blocking DC and low-frequency loops |
| Isolated chassis ground plane region with a single controlled bond | Predictable current path; requires discipline in layout |

The choice depends on the system grounding scheme and safety requirements and should be documented.

#### Transient Current Return Path

For a clamp at the connector, the loop formed by the signal entry, the clamp, and the clamp's return path acts as an inductor. Transient current with fast edge rate produces additional voltage:

$$V_{L} = L_{trace}\,\frac{di}{dt}$$

**Example**

An ESD current edge of 30 A in 1 ns ($di/dt = 3\times10^{10}\ \text{A/s}$) through 5 nH of trace and via inductance adds $V_L = 5\times10^{-9} \times 3\times10^{10} = 150\ \text{V}$ on top of the TVS clamping voltage. This additional voltage appears at the protected IC pin if the clamp's ground connection is routed through a long trace.

**Conclusion**: Place the TVS on the signal path itself (signal flows through or past the TVS pad before reaching the IC), use short wide connections with multiple ground vias next to the TVS, and never fan out from the connector to the protected IC first and then to the TVS.

### PCB Layout Rules for Transient Protection

```mermaid
flowchart TD
    A[Connector pin] --> B[TVS / ESD array located at connector]
    B --> C[Series R or ferrite]
    C --> D[Protected IC pin]
    B -.short wide path, multiple vias.-> G[Ground plane / chassis pour]
    style B fill:#ffffff
```

- Place the protection device **closest to the connector**, before any other component on the signal path.
- Keep the path from pad to protection to ground as short and wide as possible, with two or more ground vias adjacent to the ground pad.
- Route the protected signal **through** the protection footprint pad instead of using a stub branch.
- Keep protected and unprotected traces separated; do not route unprotected traces (between connector and the protection) parallel to protected traces, as the transient couples across.
- Maintain creepage and clearance between the connector-side copper and the internal low-voltage copper where the protection is isolating.
- Use a **guard ring** or a moat of chassis copper around the connector area with stitching vias to provide a preferred discharge path.
- Keep loop areas of all traces and power loops small to reduce magnetic coupling from nearby transients.
- Place bulk and high-frequency decoupling capacitors close to the IC and keep reset, boot, and clock lines short and shielded from the entry area, because these are the most sensitive upset paths.
- Avoid placing vias or exposed copper at board edges where ESD can arc.

### Isolation and Barrier Protection

Galvanic isolation (digital isolators, optocouplers, isolated DC-DC, isolation transformers) breaks ground loops and allows large common-mode transients, but the barrier has finite transient ratings:

- **Isolation rating** (for example 2.5 kVrms withstand, basic or reinforced) and **surge rating** (for example 6 kV or 10 kV peak) are separate parameters. Match the barrier surge rating to the required system surge test.
- **Common-mode transient immunity (CMTI)** in kV/µs determines whether fast dV/dt events (for example from SiC or GaN switching) corrupt the isolator output; verify the CMTI exceeds the expected dV/dt at the barrier.
- Provide **creepage and clearance** on the PCB at least equal to the isolator's package and the applicable standard's requirements; use slots to extend creepage when needed.
- Protect across the barrier where a surge can appear between sides, using a high-voltage capacitor or a GDT/varistor combination, as a designed path.

### Coordination and Energy Budgeting

Coordinated protection means each stage handles the energy it is designed for while limiting what reaches the next.

| Consideration | Design action |
| --- | --- |
| Voltage coordination | Ensure upstream clamp voltage plus overshoot is at or below the downstream device's ability; downstream clamp must operate before downstream damage thresholds |
| Energy coordination | Insert series impedance between stages so the upstream device conducts first, and the downstream device sees reduced current |
| Timing coordination | Fast device downstream of a slow device needs adequate decoupling to survive the period before the slow device conducts |
| Follow-on current | Ensure DC source cannot sustain GDT or thyristor conduction beyond the event (current limit, series resistance, or fuse) |
| Repetitive events | Derate for repeated pulses; consider thermal accumulation in MOVs and TVS devices |

**Example**

A GDT (spark-over approx. 90 V under slow rise) in front of a TVS (clamp 48 V) with no series element: under fast surge, the TVS conducts first and takes the entire current while the GDT is still ionizing, possibly exceeding the TVS's rating. Adding a series resistor or inductor (for example a few ohms or a few microhenries) between them drops enough voltage to allow the GDT to fire while limiting TVS current. [Inference: exact values require simulation or test on the actual circuit.]

### Firmware and System-Level Resilience

Hardware protection reduces but rarely eliminates upset probability; system design should tolerate residual events:

- **Watchdog timers** (independent, with a window or challenge-response) to recover from latch-up or program corruption.
- **Brown-out detection and reset supervisors** with hysteresis.
- **CRC and sequence checks** on communication frames, with retry and timeout logic.
- **Input debouncing and plausibility filtering** for digital and analog inputs, which also suppresses short glitches.
- **Safe-state design**: outputs default to a safe state on reset or loss of communication; motor drives disable on fault.
- **Redundant sensing and diagnostics** for safety functions (dual-channel inputs, cross-monitoring), complying with the required performance level.
- **Persistent memory protection**: write-protection, wear and brown-out-safe update schemes to avoid configuration corruption during power events.
- **Fault logging** (event counters for resets, bus errors, overcurrent trips) that supports diagnosis of intermittent transient issues in the field.

### Safety-Related Protection

- Safety-rated devices (E-stop, safety relays, safety PLCs) should have their inputs and outputs protected against the transients defined in their product standards, and the protection components themselves should not introduce a dangerous failure mode (for example a shorted TVS across a safety output must fail to a safe state).
- Account for **failure modes of protective components**: TVS diodes typically fail short (protecting the load but possibly causing overcurrent, hence the upstream fuse), MOVs may fail short or cause thermal events, and GDTs may fail open (losing protection silently). Design the fuse and monitoring accordingly.
- Consider **end-of-life indication** for surge protective devices (status contacts or indicators on SPD modules), with a maintenance plan.
- For hazardous locations, protection components must comply with the relevant approvals and energy-limiting requirements (for example intrinsic safety barriers have specific rules on protection components).

### Testing and Verification

#### Compliance and Pre-Compliance Testing

| Test | Setup | What to check |
| --- | --- | --- |
| ESD (IEC 61000-4-2) | Contact and air discharge to accessible points, horizontal and vertical coupling planes | Functional performance criterion for each discharge point and level; no latent damage |
| EFT/burst (IEC 61000-4-4) | Burst coupled to power and signal ports via coupling clamp or network | Communication errors, resets, I/O glitches |
| Surge (IEC 61000-4-5) | Combination wave applied to power and long signal lines with coupling/decoupling networks | No damage; continued operation per criterion; protective components within rating |
| Ring wave, dips, and interruptions | Per respective standards | Power-supply ride-through, reset behavior |
| Conducted immunity (IEC 61000-4-6) | RF injected into cables | Communication and analog accuracy |
| Latch-up and overstress characterization | Transmission line pulse (TLP) testing of protection devices and IC pins | Clamping curves and failure thresholds |

#### Practical Debug Methods

- Use an ESD simulator (gun) in **pre-compliance** exploration, starting at low voltage and increasing, marking each point that causes upset to identify coupling paths.
- Use **near-field probes** and oscilloscope current probes to observe the discharge current path and identify unwanted routes through ground.
- Use **TLP** data to compare protection device behavior against the IC's own pin vulnerability.
- After stress tests, re-run **functional and parametric tests** to find latent damage such as increased leakage, since partial damage may not show up immediately.
- Keep a **test matrix** (port, test type, level, result, criterion) and trace every failure to a design change.

```mermaid
flowchart TD
    A[Define threat: standards, levels, performance criteria per port] --> B[Architect protection: stages, components, current paths]
    B --> C[Select devices: ratings, clamp, capacitance, derating]
    C --> D[Layout: entry placement, short loops, chassis path]
    D --> E[Simulate / calculate: SPICE, TLP data, thermal]
    E --> F[Pre-compliance test on prototype]
    F -->|fail| G[Debug: probe current path, adjust layout or components]
    G --> D
    F --> H[Formal compliance test]
    H --> I[Release + field monitoring + maintenance of SPDs]
```

### Worked Example: Protecting a 24 V Mobile Robot Drive Board

**Requirements**: A mobile robot drive board is powered from a 24 V battery (range 18 to 29 V), has a CAN-FD interface to the main controller, a connector for an external emergency-stop button with a 3 m cable, an M12 service port accessible to operators, and drives two brushed motors and a holding brake. Target immunity: ESD 8 kV contact / 15 kV air, EFT 2 kV on power, 1 kV on signal lines, and surge 500 V line-to-line on power.

**Architecture decisions**

1. **Power input**: a replaceable fuse, followed by a 30 V stand-off unidirectional TVS (power-rated for the required surge, verified using the 8/20 µs clamp curve), a reverse-polarity ideal-diode MOSFET, and an overvoltage disconnect controller set near 36 V. A bulk capacitor and LC filter follow, with the inductor saturation current above the fuse's prospective current.
2. **Hot-plug**: a damping network (bulk electrolytic capacitor with ESR or an RC damper) at the input to prevent ringing to twice the input voltage when the battery is connected through a long lead.
3. **CAN-FD**: a transceiver with high bus-fault tolerance, a bidirectional low-capacitance ESD array at the connector, a common-mode choke, and split termination with a small capacitor to ground. The ESD array ground connects to chassis at the connector with short vias.
4. **E-stop input**: series resistors and a bidirectional TVS at the connector, RC filtering, and dual-channel digital inputs with cross-monitoring in the safety controller. The filter time constant is chosen to reject EFT glitches without compromising the required safety response time. [Inference: verify the response time budget against the safety analysis.]
5. **Brushed motor outputs**: flyback paths in the H-bridge (body diodes plus TVS across the output), RC snubbers at the motor terminals to attenuate brush noise, and ferrite beads plus a chassis-referenced capacitor at the motor cable entry.
6. **Holding brake**: a clamp selected for fast release within the brake's specified engagement time requirement, with the clamp energy computed from the coil inductance and current.
7. **Service port**: low-capacitance ESD diode at the connector, series resistors, a 360° shielded connector shell bonded to chassis, and a cover or recess to reduce direct finger access.
8. **Board-to-chassis connection**: mounting holes connect a dedicated chassis copper ring around the connector region; this ring connects to signal ground through a single controlled point (a capacitor in parallel with a high-value resistor) near the power entry.
9. **Firmware**: independent watchdog, brown-out supervisor, CAN error counters logged, safe state on CAN timeout, and plausibility filtering on all inputs.
10. **Verification**: pre-compliance ESD and EFT on a prototype with the final enclosure; TLP data for the ESD array; surge testing on the power input; post-test leakage and function checks.

**Output**: A coordinated, multi-stage protection scheme in which each port has a defined entry point, clamp, decoupling element, and current return path, verified by staged testing. Margins and compliance remain to be confirmed by measurement on the final assembly, since results vary with enclosure, cabling, component tolerances, and layout.

### Common Pitfalls

- Placing the TVS or ESD array away from the connector, or branching to it with a stub so the transient reaches the IC first.
- Using long, thin ground connections for protection devices, adding hundreds of volts of inductive overshoot.
- Choosing TVS stand-off voltage too close to (or below) the maximum operating voltage, causing leakage, heating, or conduction at tolerance extremes.
- Selecting protection based on the 10/1000 µs power rating while the required test uses an 8/20 µs waveform with a far higher peak current.
- Ignoring clamping voltage against the absolute maximum rating of downstream parts.
- Using high-capacitance TVS diodes on high-speed lines and degrading signal integrity.
- Omitting the upstream fuse, so a failed-short TVS overheats and damages the board.
- Using a GDT on a DC supply without considering follow-on current.
- Letting ESD current flow through signal ground instead of providing a chassis path.
- Pairing ferrite beads with ceramic capacitors without damping, creating resonances that amplify transients.
- Leaving inductive loads (relays, solenoids, brakes) without a designed clamp, or selecting a clamp that makes the release time unacceptable.
- Testing only for "no damage" and not checking functional performance criteria and latent degradation.
- Treating firmware resilience as optional and relying solely on hardware protection.
- Neglecting degradation of MOVs and other sacrificial devices in long-lived installations.

### Tools and Standards

- **Simulation and analysis**: SPICE with vendor TVS/ESD models (including IEC 61000-4-2 gun models), electromagnetic field solvers for current-path analysis, and thermal analysis for repetitive surge heating.
- **Measurement equipment**: ESD simulators, EFT/surge generators with coupling/decoupling networks, TLP systems, high-bandwidth oscilloscopes with current and near-field probes, and curve tracers for leakage checks.
- **Standards and references** (verify the current edition and applicability): IEC 61000-4-2, -4-4, -4-5, -4-6, -4-11, -4-12, -4-29; IEC 61000-6-2 and -6-4; IEC 61131-2; IEC 61800-3; IEC 61643 series; UL 1449; ISO 7637-2 and ISO 16750-2; ANSI/ESDA/JEDEC JS-001 and JS-002; ANSI/ESD S20.20; IEC 60204-1 (machinery electrical equipment); IEC 62368-1 and IEC 61010-1 (product safety, insulation and creepage considerations).

### Related Topics

- Surge Protective Device Selection and Coordination
- Electromagnetic Compatibility Design and Testing
- Grounding, Bonding and Shield Termination
- Galvanic Isolation Design and CMTI
- Motor Drive Filtering and Reflected-Wave Mitigation
- Power Input Conditioning, Overvoltage and Load Dump Protection
- Transmission Line Pulse Characterization
- Functional Safety Input/Output Protection
- Fault Diagnostics, Watchdogs and Brown-Out Design