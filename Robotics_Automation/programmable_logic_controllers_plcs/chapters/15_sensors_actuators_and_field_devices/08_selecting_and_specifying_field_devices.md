## Selecting and Specifying Field Devices


Field devices are the sensors, transmitters, switches, actuators, valves, drives, and interface hardware that connect a PLC to the physical process. **Selection** is the engineering activity of choosing a device type and model that fits the process, the environment, the PLC hardware, and the safety and lifecycle requirements. **Specification** is the documented result: a datasheet, requirement list, or purchase description that is complete enough for a supplier to quote against, for an installer to build against, and for a commissioning team to test against. Poor selection is a common source of nuisance faults, inaccurate measurements, unsafe failure states, and expensive rework after installation.

### Role in the PLC Project Lifecycle

Device selection begins after the process is understood (typically from a Piping and Instrumentation Diagram, or P&ID) and before the I/O list is frozen and the control panel is designed. Decisions made here determine I/O module types, power supply sizing, cable schedules, hazardous-area barriers, and the software's scaling and diagnostic logic.

```mermaid
flowchart TD
    A[Process Requirements: P&ID, Functional Description] --> B[Define Measurement and Actuation Duties]
    B --> C[Establish Operating and Environmental Conditions]
    C --> D[Choose Technology per Duty]
    D --> E[Check PLC and Network Compatibility]
    E --> F[Check Safety, Hazardous-Area, and Regulatory Needs]
    F --> G[Write Datasheet and Update I/O List]
    G --> H[Vendor Evaluation and Purchase]
    H --> I[Installation, Loop Check, Commissioning]
    I --> J[Operation, Calibration, Maintenance]
    J -.->|Lessons learned| B
```

### Gathering Requirements

Before comparing products, collect the facts that constrain the choice.

| Category | Information to Collect |
| --- | --- |
| Process duty | What is measured or actuated, purpose (control, indication, alarm, interlock, custody transfer) |
| Range | Normal, minimum, maximum, and upset values; startup and shutdown extremes |
| Medium | Fluid or material, phase (liquid, gas, steam, solid, slurry), viscosity, density, conductivity, corrosiveness, abrasiveness, fouling tendency |
| Conditions | Operating and design temperature and pressure, vacuum possibility, cleaning or sterilization cycles (CIP/SIP) |
| Performance | Required accuracy, repeatability, resolution, response time, stability between calibrations |
| Environment | Ambient temperature range, humidity, washdown, dust, vibration, EMI, sunlight, altitude |
| Hazardous area | Classification (Zone/Division), gas or dust group, temperature class |
| Safety | Whether the device is part of a safety function, and the required integrity level |
| Control system | PLC I/O type, voltage, network protocol, available channels |
| Power | Available supply voltages, loop-powered versus externally powered |
| Site and lifecycle | Standards used by the plant, preferred manufacturers, spares policy, expected life, accessibility for maintenance |
| Regulatory | Hygiene (food, pharma), drinking-water, marine, or other approvals |

**Key Points**

- Record **design limits**, not just normal values, because devices must survive upsets and cleaning cycles.
- Confirm whether a device is used for control, protection, or billing purposes, since this changes the accuracy, redundancy, and certification requirements.
- Undocumented assumptions (for example, "clean water") are a frequent cause of failure when the real medium differs.

### Selection Criteria in Depth

#### Range, Span, and Turndown

Choose a range so the normal operating value lies within the middle portion of the span, with headroom for upsets. A range that is too wide reduces effective resolution; one that is too narrow risks saturation.

Turndown is the ratio of the maximum measurable value to the minimum useful value:

$$\text{Turndown} = \frac{URL}{\text{Calibrated Span}}$$

Accuracy is often specified as a percentage of span, of reading, or of full scale. These behave differently at low readings:

$$\text{Error}_{\%FS} = \frac{\Delta}{FS}\times 100, \qquad \text{Error}_{\%RD} = \frac{\Delta}{\text{Reading}}\times 100$$

**Example**

A flow sensor has an accuracy of ±1% of full scale with a full scale of 100 m³/h. The absolute error is ±1 m³/h everywhere.

At a reading of 10 m³/h the error relative to reading is:

$$\frac{1}{10}\times 100 = 10\%$$

A sensor rated ±0.5% of reading would give ±0.05 m³/h at the same point, so the two specifications differ greatly at low flow, even though ±1% of full scale looks comparable at full range. Always compare accuracy statements on the same basis.

#### Total Measurement Uncertainty

A measurement chain includes sensor, transmitter, wiring, and PLC input error. Independent error sources are commonly combined by root-sum-square (RSS):

$$U_{total} = \sqrt{U_1^2 + U_2^2 + U_3^2 + \dots}$$

**Example**

A temperature loop has a sensor error of ±0.3 °C, transmitter error of ±0.2 °C, and PLC input error of ±0.15 °C.

$$U_{total} = \sqrt{0.3^2 + 0.2^2 + 0.15^2} = \sqrt{0.09 + 0.04 + 0.0225} \approx 0.39\ ^\circ\text{C}$$

Add drift between calibrations and installation effects (such as thermowell lag or ambient temperature effect) where they matter. Whether errors are truly independent is an assumption to state.

#### Response Time

Match device speed to the process dynamics. A fast pressure loop needs a fast sensor and short impulse lines, while a slow tank level tolerates slow devices. For a first-order sensor, the output after a step change follows:

$$y(t) = y_{final}\left(1 - e^{-t/\tau}\right)$$

where $\tau$ is the time constant. After about $5\tau$ the response is essentially complete. Thermowells, protective housings, and damping settings all add to $\tau$.

#### Process Compatibility

| Concern | Selection Response |
| --- | --- |
| Corrosive media | Wetted materials such as 316L stainless steel, Hastelloy, titanium, PTFE or other lined or coated parts, chosen against a chemical compatibility chart |
| Abrasive slurries | Obstruction-free technology (magnetic flow, radar level), hardened or lined wetted parts |
| Viscous or clogging media | Flush-diaphragm or remote-seal pressure sensors, non-contact measurement |
| High temperature | High-temperature rated sensors, cooling elements, remote electronics |
| Hygienic service | Sanitary fittings (tri-clamp), polished surfaces, drainable designs, CIP/SIP-rated devices |
| Foam, vapor, condensation | Guided radar or other technologies not affected by them |
| Low conductivity liquid | Avoid electromagnetic flowmeters (conductivity requirement applies) |

Seal and elastomer material (NBR, EPDM, FKM, PTFE) must also suit the medium and temperature range, since seals often fail before the metal parts.

#### Environmental Protection

**Ingress Protection (IP)** codes (IEC 60529) state protection against solids and water, for example IP65 (dust-tight and water-jet resistant) or IP67 (dust-tight and temporary immersion). Washdown areas often need IP69K. The **NEMA/UL Type** system is used in North America and does not map one-to-one onto IP codes.

Consider also:

- Ambient temperature limits, both for the electronics and for LCD displays.
- Vibration and shock ratings on machinery-mounted devices.
- UV resistance of plastics and cable jackets outdoors.
- EMC immunity where drives or welders are nearby.
- Conformal coating or corrosion-resistant housings in harsh atmospheres.

### Electrical Interface and PLC Compatibility

Every selected device must be matched to an available PLC input or output type.

| Device Signal | PLC Interface Needed | Checks |
| --- | --- | --- |
| 24 VDC discrete (PNP or NPN) | Sinking or sourcing DC input | Polarity match, input current, leakage current of 2-wire sensors |
| 4–20 mA analog | Analog current input | Loop power arrangement (2-, 3-, 4-wire), input impedance, isolation |
| 0–10 V analog | Analog voltage input | Cable length and noise sensitivity |
| Thermocouple or RTD | Dedicated TC or RTD module or a transmitter | Type selection, cold-junction compensation, lead configuration |
| Pulse or frequency | High-speed counter or frequency input | Maximum input frequency, signal level, debounce |
| Encoder (incremental or absolute) | High-speed counter, motion module, or bus interface | Signal type (HTL, TTL, SSI, fieldbus), resolution |
| Digital communication | Fieldbus or Ethernet interface | Protocol, device description files, address plan, network load |
| Relay or contactor coil | Discrete output | Coil current versus output rating, suppression |
| Proportional valve | Analog output | Voltage or current command, enable signal |

#### Sensing Output Conventions

For 3-wire discrete sensors, **PNP (sourcing)** outputs switch the positive supply to the load; **NPN (sinking)** outputs switch the load to 0 V. The sensor type must match the PLC input type. Also note whether the output is normally open (NO) or normally closed (NC). Normally closed wiring for critical inputs gives a fail-safe signal, because a broken wire looks like an active condition.

#### Loop Power Budget

For a 4–20 mA loop, verify that the supply can drive the total series resistance at the maximum current. The available supply voltage must satisfy:

$$V_{supply} \ge V_{min,tx} + I_{max}\,\left(R_{load} + R_{cable}\right)$$

where $V_{min,tx}$ is the transmitter's minimum operating voltage, $I_{max}$ is usually taken as 20 mA (or a higher alarm current such as 22–23 mA where applicable), $R_{load}$ is the input or barrier resistance, and $R_{cable}$ is the cable loop resistance.

**Example**

A loop-powered transmitter needs at least 12 V. The PLC input presents 250 Ω, the cable adds 40 Ω, and the loop is powered from 24 V. At 22 mA:

$$V_{required} = 12 + 0.022\times(250 + 40) = 12 + 6.38 = 18.38\ \text{V}$$

Since 24 V exceeds 18.4 V, the loop has margin. If an intrinsically safe barrier adds 300 Ω more, the requirement becomes about 25 V and the design fails, so the supply or components must be revised.

#### Voltage Drop on 24 VDC Supplies

For devices with significant current draw (valves, solenoids, some drives), check the voltage at the far end of the cable:

$$V_{drop} = I \times R_{cable}, \qquad R_{cable} = \rho\,\frac{2L}{A}$$

with $\rho \approx 1.72\times10^{-8}\ \Omega\cdot\text{m}$ for copper, $L$ the one-way length, and $A$ the conductor cross-section. The factor 2 accounts for the outgoing and return conductors. Excess drop can prevent coils from pulling in.

**Example**

A solenoid draws 0.25 A over 50 m of 0.75 mm² copper cable ($A = 0.75\times10^{-6}\ \text{m}^2$):

$$R_{cable} = 1.72\times10^{-8}\times\frac{2\times50}{0.75\times10^{-6}} \approx 2.29\ \Omega, \qquad V_{drop} \approx 0.57\ \text{V}$$

That is acceptable on 24 V (about 2.4%), but a longer run or heavier load would need larger conductors.

#### Communication and Smart Devices

| Option | Advantages | Considerations |
| --- | --- | --- |
| Hardwired 4–20 mA or discrete | Simple, universal, easy to troubleshoot | More cable and I/O channels, limited diagnostics |
| HART over 4–20 mA | Adds configuration and diagnostics on existing wiring | Requires HART-capable I/O or multiplexer to use the digital data |
| IO-Link | Point-to-point smart sensors, parameter storage, diagnostics over standard cable | Needs an IO-Link master |
| Fieldbus (PROFIBUS, Modbus, DeviceNet, PROFINET, EtherNet/IP, EtherCAT, and others) | Less wiring, rich data | Network design, device files, scan and update time, skills required |
| Wireless (for example WirelessHART, ISA100) | Reaches remote or difficult locations | Battery life, update rate, security, coverage |

Choosing a protocol is a system-level decision. Verify the PLC vendor's support and the availability of device description files (for example GSD, EDS, IODD, or DD) before committing.

### Hazardous Areas and Regulatory Approvals

Where flammable gas, vapor, or combustible dust may be present, devices must carry certification appropriate to the classified area.

| Concept | Description |
| --- | --- |
| Zone system (IEC/ATEX) | Zones 0/1/2 for gas and 20/21/22 for dust, based on frequency and duration of hazard |
| Division system (North America) | Class I/II/III, Division 1 or 2 |
| Intrinsic safety (Ex i) | Limits energy so sparks or heat cannot ignite the atmosphere; needs barriers or isolators and entity parameter checks |
| Flameproof / explosion-proof (Ex d) | Enclosure withstands an internal explosion and prevents propagation |
| Increased safety (Ex e), pressurization (Ex p), encapsulation (Ex m) | Other protection methods |
| Temperature class | Maximum surface temperature (T1–T6) must stay below the ignition temperature of the gas |

For intrinsically safe loops, check that the device's input parameters ($U_i$, $I_i$, $P_i$, $C_i$, $L_i$) are compatible with the barrier's output parameters ($U_o$, $I_o$, $P_o$, $C_o$, $L_o$) and that the cable capacitance and inductance are within the permitted limits:

$$U_o \le U_i, \qquad I_o \le I_i, \qquad P_o \le P_i, \qquad C_o \ge C_i + C_{cable}, \qquad L_o \ge L_i + L_{cable}$$

Hazardous-area classification is a legal and safety matter that must be done by qualified personnel; the applicable regional codes and certification marks (ATEX, IECEx, UL/CSA/FM) govern. Other approvals to consider include CE, UKCA, UL, CSA, RoHS, hygiene (3-A, EHEDG, FDA-compliant materials), and marine (DNV, ABS, Lloyd's) certifications.

### Functional Safety Considerations

If a device is part of a **Safety Instrumented Function (SIF)** or a machine safety function, ordinary selection criteria are not enough.

| Concept | Meaning |
| --- | --- |
| SIL (IEC 61508 / 61511) | Safety Integrity Level for process-industry functions |
| PL and Category (ISO 13849-1) | Performance Level for machinery safety |
| PFDavg | Average probability of failure on demand for low-demand functions |
| Safe Failure Fraction (SFF), hardware fault tolerance (HFT) | Architectural constraints on the SIL achievable |
| Proof-test interval | Interval at which hidden failures are revealed by testing |
| Certified device | Third-party assessed device with a safety manual and failure data |

The safety manual for each device defines its conditions of use, and the overall function's achieved integrity depends on the whole loop (sensor, logic solver, final element), the proof-test regime, and the architecture (for example, 1oo2 or 2oo3 voting). Standard PLC logic and standard field devices are not automatically safety-rated. Safety loops must be designed by competent functional-safety engineers.

### Failure Modes and Fail-Safe Behavior

Specify what each device does on loss of power, signal, or air:

| Device | Fail-Safe Choice | Example Rationale |
| --- | --- | --- |
| Control valve | Fail-open, fail-closed, or fail-in-place | Cooling water valve fail-open; fuel valve fail-closed |
| Analog transmitter | Alarm direction (upscale or downscale, per NAMUR NE43) | Wire break detected as out-of-range current |
| Discrete sensor for protection | Normally closed contact (opens on trip or wire break) | Broken wire causes trip |
| Emergency stop and guard switches | Redundant NC contacts, monitored | Standard safety practice |
| Motor starter | De-energize to stop | Loss of control power stops the motor |
| Spring-return actuator | Spring drives to a defined position | Air or power loss produces a known state |

Ensure the PLC program interprets sensor faults consistently with these choices (for example, treating an out-of-range analog value as a bad-quality condition, not a valid reading).

### Standardization and Lifecycle Considerations

- **Standardize** on a small set of manufacturers and models to reduce spares, training, and documentation.
- Consider **availability and obsolescence**: confirm the manufacturer's product lifecycle status and support commitments.
- Evaluate **total cost of ownership** (purchase, installation, calibration, downtime, spares, energy) rather than price alone.
- Prefer **replaceable, hot-swappable** or plug-in connectors (for example M12) to speed maintenance.
- Provide **accessibility** for calibration, cleaning, and replacement; a sensor that cannot be reached will not be maintained.
- Plan **spare parts** based on criticality and lead time, with critical devices held in stock.
- Where the process cannot tolerate downtime, consider **redundant** sensors (2oo3 voting, for example), taking care that redundancy is independent (separate taps, separate cabling) to avoid common-cause failure.

**Total cost of ownership** over service life $N$ years can be estimated as:

$$TCO = C_{purchase} + C_{install} + N\,\left(C_{calibration} + C_{maintenance} + C_{energy}\right) + C_{downtime}$$

Lower-cost devices often shift cost into maintenance and downtime.

### Writing the Specification

A specification should be unambiguous, testable, and complete. A standard instrument datasheet (for example, following ISA-20 style forms) typically holds:

| Section | Content |
| --- | --- |
| Identification | Tag number, service description, P&ID reference, location |
| Process data | Fluid, normal/min/max flow, pressure, temperature, density, viscosity |
| Measurement | Range, calibrated span, units, accuracy, repeatability, response time |
| Construction | Wetted materials, process connection (size, rating, standard), housing, IP rating |
| Electrical | Power supply, output signal, protocol, connector or cable entry, isolation |
| Area classification | Zone or Division, protection method, certificates required |
| Safety | SIL/PL requirement, certificates, fail-safe direction |
| Options | Display, local indicator, HART or bus configuration, diagnostics, mounting hardware |
| Documentation | Calibration certificate, material certificates, manuals, drawings |
| Commercial | Manufacturer and model (or approved equivalents), quantity, delivery, warranty |

**Example: Pressure Transmitter Datasheet Excerpt**

| Field | Value |
| --- | --- |
| Tag | PT-101 |
| Service | Boiler feedwater discharge pressure |
| Fluid / Temperature | Treated water / 105 °C normal, 120 °C max |
| Operating pressure | 8 bar(g) normal, 12 bar(g) max |
| Calibrated range | 0–16 bar(g) |
| Accuracy | ±0.25% of span or better |
| Output | 4–20 mA, HART, 2-wire loop-powered |
| Alarm direction | Downscale per NAMUR NE43 |
| Process connection | G1/2 male, 316L wetted parts |
| Housing | IP66/67, stainless steel |
| Area classification | Safe area |
| Options | Local display, mounting bracket, manifold valve |

Include the **tag numbering convention** (ISA-5.1 style, for example PT-101 for a pressure transmitter in loop 101) so devices are identified consistently across P&IDs, the I/O list, the PLC program, and the HMI.

### I/O List and Documentation Handoff

The I/O list links each field device to a PLC channel and is the central document between electrical design, programming, and commissioning.

| Tag | Description | Type | Signal | Range / Units | PLC Address | Panel Terminal | Alarm Limits |
| --- | --- | --- | --- | --- | --- | --- | --- |
| PT-101 | Feedwater pressure | AI | 4–20 mA | 0–16 bar | %IW10 | X1:12–13 | L 4 / LL 2 / H 12 |
| LSH-201 | Tank high level switch | DI | 24 VDC NC | — | %I0.3 | X2:5 | Trip |
| XV-305 | Inlet valve solenoid | DO | 24 VDC | — | %Q0.2 | X3:8 | — |
| TT-401 | Reactor temperature | AI | Pt100 3-wire | 0–200 °C | %IW14 | X1:20–22 | H 180 / HH 190 |

Addresses above are illustrative and platform-specific. Keep the I/O list under version control, and include a spare allowance (commonly 10–20%) when sizing I/O modules.

Other deliverables typically produced or updated: loop diagrams, wiring and cable schedules, instrument index, hook-up drawings, hazardous-area drawings, and the functional description.

#### Reflecting Selection in the PLC Program

Selection decisions appear in software as scaling ranges, alarm limits, filtering, and diagnostics. Keeping these parameters in a structured data type makes them traceable to the datasheet.

```iecst
TYPE ST_AnalogCfg :
STRUCT
    Tag        : STRING[16];
    EuMin      : REAL;     // engineering value at 4 mA
    EuMax      : REAL;     // engineering value at 20 mA
    Units      : STRING[8];
    LowLow     : REAL;
    Low        : REAL;
    High       : REAL;
    HighHigh   : REAL;
    FilterTau  : TIME;     // input filter time constant
    Deadband   : REAL;     // alarm deadband in EU
END_STRUCT
END_TYPE

PROGRAM PRG_Config
VAR CONSTANT
    // Values traced to datasheet PT-101
END_VAR
VAR
    PT101 : ST_AnalogCfg := (Tag := 'PT-101', EuMin := 0.0, EuMax := 16.0,
                             Units := 'bar', LowLow := 2.0, Low := 4.0,
                             High := 12.0, HighHigh := 14.0,
                             FilterTau := T#500MS, Deadband := 0.2);
END_VAR
END_PROGRAM
```

**Output**

The configuration structure records the transmitter range (0–16 bar), alarm limits, filter, and deadband in one place, so a change to the device (for example a new range) requires editing a single, documented data element. Field names and data-type syntax vary among PLC platforms.

### Vendor Evaluation and Procurement

| Evaluation Topic | Questions |
| --- | --- |
| Technical compliance | Does the model meet every datasheet line, with certificates? |
| Track record | References in similar service, field failure experience |
| Support | Local service, calibration facilities, lead time for spares |
| Integration | PLC library or add-on profile availability, device description files |
| Documentation | Quality of manuals, safety manuals, drawings |
| Lifecycle | Product roadmap, obsolescence policy |
| Commercial | Price, delivery, warranty, payment terms |

Use a **bid tabulation** or weighted scoring matrix to compare vendors and document why a choice was made. Approved equivalents should be listed in the specification so that substitutions are controlled, not ad hoc.

### Verification: FAT, SAT, and Loop Checks

Selection is verified during testing.

| Stage | Purpose |
| --- | --- |
| Incoming inspection | Check model, serial number, range, certificates, damage |
| Bench calibration | Confirm calibration against a reference before installation |
| Factory Acceptance Test (FAT) | Test panel and logic with simulated I/O at the supplier |
| Installation check | Verify mounting, orientation, tubing, wiring, grounding, labeling |
| Loop check | Inject or simulate signals end to end, confirming PLC value, scaling, alarms, and HMI display |
| Site Acceptance Test (SAT) | Test the complete system on site with real devices |
| Functional and proof testing | Confirm safety functions and interlocks operate as designed |

Document as-found and as-left values, so drift can be tracked over the device's life.

### Common Selection Errors and Mitigations

| Error | Consequence | Mitigation |
| --- | --- | --- |
| Specifying only normal process values | Failure at upsets or cleaning cycles | Record design and extreme conditions |
| Ignoring turndown and accuracy basis | Inaccurate low-range measurements | Compare accuracy on reading and span bases |
| Sensor and PLC input type mismatch (PNP/NPN, sourcing/sinking) | Non-functional input | Check I/O types before ordering |
| Wetted materials not checked against the medium | Corrosion, leaks | Use compatibility charts and supplier confirmation |
| Loop power budget not calculated | Transmitter brownout, especially with barriers | Perform the voltage budget calculation |
| No fail-safe direction specified | Unsafe state on failure | Specify per device and check PLC handling |
| Unclassified hazardous-area assumptions | Non-compliant, unsafe installation | Use the area classification drawings and certified devices |
| Relying on one sensor for control and protection | Common-cause failure | Use independent sensors for protection |
| Poor accessibility | Deferred maintenance, drift | Review installation access during design |
| Too many device variants | Spares and training burden | Standardize models |
| Late protocol decision | Rework of network and I/O | Decide communication architecture early |
| No spare I/O or capacity | Costly change orders | Allow spare channels and power headroom |

### Selection Checklist

| # | Question |
| --- | --- |
| 1 | Is the duty (control, alarm, safety, billing) clearly defined? |
| 2 | Are normal, minimum, maximum, and upset conditions documented? |
| 3 | Do wetted materials and seals suit the medium and temperature? |
| 4 | Is the measurement technology appropriate and free from known limitations of the process? |
| 5 | Are range, accuracy, and response time adequate, compared on a consistent basis? |
| 6 | Does the electrical interface match the PLC I/O type, voltage, polarity, and protocol? |
| 7 | Has the loop power and cable voltage-drop budget been checked? |
| 8 | Are the hazardous-area, safety, and regulatory certifications identified and held? |
| 9 | Is the fail-safe behavior defined for power, signal, and air loss? |
| 10 | Is the environmental rating (IP, temperature, vibration, EMC) adequate? |
| 11 | Is the device accessible, standardized, and supported over its expected life? |
| 12 | Are the datasheet, I/O list, tag, and loop documentation complete and consistent? |
| 13 | Is a verification plan (calibration, loop check, FAT/SAT) defined? |

### Diagram: Selection Workflow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" font-family="sans-serif" font-size="12">
<title>Field Device Selection Workflow (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold">Field Device Selection Workflow (svg_diagram)</text>
<rect x="10" y="60" width="110" height="60" fill="#e8f0fe" stroke="#333" />
<text x="65" y="86" text-anchor="middle">Define duty</text>
<text x="65" y="104" text-anchor="middle">and conditions</text>
<rect x="145" y="60" width="110" height="60" fill="#fef3e0" stroke="#333" />
<text x="200" y="86" text-anchor="middle">Choose</text>
<text x="200" y="104" text-anchor="middle">technology</text>
<rect x="280" y="60" width="110" height="60" fill="#e6f4ea" stroke="#333" />
<text x="335" y="86" text-anchor="middle">Check PLC,</text>
<text x="335" y="104" text-anchor="middle">power, network</text>
<rect x="415" y="60" width="110" height="60" fill="#fce8e6" stroke="#333" />
<text x="470" y="86" text-anchor="middle">Check area,</text>
<text x="470" y="104" text-anchor="middle">safety, approvals</text>
<rect x="550" y="60" width="100" height="60" fill="#f3e8fd" stroke="#333" />
<text x="600" y="86" text-anchor="middle">Datasheet</text>
<text x="600" y="104" text-anchor="middle">and I/O list</text>
<rect x="660" y="140" width="90" height="60" fill="#e8f0fe" stroke="#333" />
<text x="705" y="166" text-anchor="middle">Procure,</text>
<text x="705" y="184" text-anchor="middle">install, test</text>
<line x1="120" y1="90" x2="145" y2="90" stroke="#333" marker-end="url(#arr)" />
<line x1="255" y1="90" x2="280" y2="90" stroke="#333" marker-end="url(#arr)" />
<line x1="390" y1="90" x2="415" y2="90" stroke="#333" marker-end="url(#arr)" />
<line x1="525" y1="90" x2="550" y2="90" stroke="#333" marker-end="url(#arr)" />
<line x1="600" y1="120" x2="600" y2="170" stroke="#333" />
<line x1="600" y1="170" x2="660" y2="170" stroke="#333" marker-end="url(#arr)" />
<text x="380" y="230" text-anchor="middle">Review and iterate whenever a check fails or process conditions change</text>
</svg>

### Quick Selection Guide by Constraint

| Constraint | Typical Response |
| --- | --- |
| Long cable runs with noise | Current-loop (4–20 mA) or digital signals instead of low-level voltage |
| Many similar sensors in a small area | IO-Link or fieldbus to reduce wiring |
| Explosive atmosphere | Certified Ex devices with barriers or isolators, following the area classification |
| Washdown or hygienic environment | IP66/67/69K housings, stainless steel, sanitary process connections |
| Need for diagnostics and remote configuration | HART, IO-Link, or fieldbus-enabled devices |
| Frequent switching of heaters or valves | SSR or non-mechanical switching, or a valve rated for the required cycle life |
| Safety function required | Certified safety devices with safety manuals and a documented proof-test plan |
| Limited maintenance access | Non-contact or maintenance-free technology, remote seals, robust housings |
| Retrofit with fixed wiring | Loop-powered devices that reuse existing cable |

### Conclusion

Selecting and specifying field devices combines process knowledge, electrical interfacing, environmental and hazardous-area awareness, safety engineering, and lifecycle thinking. A disciplined approach gathers complete process data, compares technologies against real conditions, checks compatibility with PLC hardware and power budgets, defines fail-safe behavior, records everything in datasheets and an I/O list, and verifies the result through calibration and loop checks. Manufacturer data, applicable standards, and local regulations remain the authoritative references for ratings and approvals, and specific values in this material are illustrative and should be confirmed for each project.

**Related Topics**

- Instrument datasheet standards and tag numbering (ISA-5.1, ISA-20)
- Hazardous-area classification and intrinsic safety loop calculations
- Functional safety lifecycle and SIL verification (IEC 61508 / 61511)
- I/O list development and PLC I/O module sizing
- HART, IO-Link, and fieldbus device integration
- Loop checking, calibration, and commissioning procedures
- Control panel design and 24 VDC power distribution
- Measurement uncertainty and calibration management
- Sensor redundancy, voting, and diagnostics in PLC programs
- Obsolescence management and spare parts planning