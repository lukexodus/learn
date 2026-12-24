## Electrical Safety and Grounding Standards


### Scope and Relevance to End-Effectors and Tooling

End-effectors range from low-power 24 V DC pneumatic grippers to servo-electric hands, tool changers, and welding guns carrying kiloamps on the secondary side. Each is an electrical subsystem attached to a moving robot, so it must satisfy the same shock-protection, bonding, overcurrent, and verification requirements as the rest of the machine's electrical equipment. Tooling adds extra risks: repeated cable flexing, hot-plugging at tool changers, process currents (welding), electrostatic charging, high-voltage sub-modules (ionizers, electroadhesion), and stored energy in drives and capacitors.

**Key Points**

- Electrical safety for tooling rests on four layers: basic protection (insulation, enclosures), fault protection (protective earth bonding with automatic disconnection, or SELV/PELV supply), additional protection (RCDs, insulation monitoring), and safe work practices (lockout/tagout, stored-energy verification).
- Protective earth (PE) and functional earth (FE) serve different purposes. PE protects people and must be continuous, low-impedance, and verified. FE improves EMC and signal integrity and must never replace PE.
- The tool changer is a break point in the PE path and in the power path. It needs deliberate design (a dedicated PE contact, power interlocks, and sequencing).
- Compliance is demonstrated through risk assessment, design to harmonized standards, verification tests, documentation, and periodic re-inspection.
- Standard editions, clause numbers, and regional adoption change over time. Confirm the current edition and local requirements before relying on any specific number below.

### Hazard Fundamentals

#### Electric Shock Physiology

Effects of current through the body depend on magnitude, duration, frequency, and path. IEC 60479-1 gives time-current zones. Approximate AC (15–100 Hz) values:

| Effect | Approximate current |
| --- | --- |
| Perception threshold | about 0.5 mA |
| Let-go limit (muscles can no longer release) | about 10 mA |
| Risk of ventricular fibrillation (long exposure) | from about 30 mA upward |

Body current follows Ohm's law with body impedance, which varies with skin condition, contact area, and voltage:

$$I_{body} = \frac{U}{Z_{body}}$$

With $U = 230$ V and a body impedance on the order of 1 kΩ (illustrative), $I_{body} \approx 230$ mA, far above the fibrillation range. This is why disconnection times and touch-voltage limits are strict.

#### Other Electrical Hazards in Tooling

- **Arc flash and arc blast:** Energy depends on available fault current, arc duration, and working distance (NFPA 70E, IEEE 1584).
- **Burns and fire:** Overloaded tool cables, loose terminals, and arcing at worn tool-changer contacts.
- **Stored energy:** DC-link capacitors in servo drives, and inductive loads (solenoid valves, brakes, motor windings).
- **Process currents:** Welding return current taking unintended paths through robot bearings, encoders, and gearboxes.
- **Electrostatic discharge (ESD):** Damages electronics and can ignite flammable atmospheres.
- **EMI:** Poor grounding and shielding cause false signals, which can become safety problems when the signals feed safety functions.

### Standards and Regulatory Landscape

| Standard / Regulation | Domain | Relevance to end-effectors and tooling |
| --- | --- | --- |
| IEC 60204-1 | Electrical equipment of machines | PE bonding rules, control circuit protection, marking, and verification tests (clause 18) |
| NFPA 79; NFPA 70 (NEC) Art. 250, Art. 670 | US industrial machinery and grounding/bonding | US counterpart to IEC 60204-1 |
| ISO 10218-1 / -2; ANSI/A3 R15.06; CSA Z434 | Industrial robot and robot-system safety | Robot-side electrical safety, end-effector power-loss hazards, tool-change safety. Revised ISO 10218 editions were published in 2025, so confirm the current edition and transition dates. |
| ISO/TS 15066 | Collaborative robot operation | Contact-force limits. Electrical aspects are limited, and its content has been largely folded into the revised ISO 10218-2 (verify). |
| ISO 12100 | Risk assessment and reduction | Framework for hazard identification, including electrical |
| ISO 13849-1; IEC 62061 | Functional safety of machine controls | Performance Level / SIL for safety functions that remove tool power or hold loads |
| IEC 61800-5-1 / -2 | Adjustable-speed drive safety and functional safety | Leakage current, residual voltage, and Safe Torque Off (STO) for tool motors |
| IEC 61140; IEC 60364-4-41 | Shock protection fundamentals; fault protection | Protection classes, SELV/PELV, disconnection times |
| IEC 60529 | Ingress protection (IP codes) | Enclosure and connector ratings for washdown and dust |
| UL 1740; UL 508A | Robots; industrial control panels (US) | NRTL listing for robot equipment and control panels |
| IEC 60974-1; IEC 62135-1 | Arc welding; resistance welding equipment | Electrical safety of welding tooling and circuits |
| IEC 60079 series; ATEX 2014/34/EU | Explosive atmospheres | Paint and solvent-handling cells, purge/pressurization |
| IEC 61000-6-2 / -6-4; IEC 61000-4-2 | EMC immunity/emission; ESD immunity | Tool electronics, shield terminations |
| ANSI/ESD S20.20; IEC 61340-5-1 | ESD control programs | ESD-safe tooling for electronics handling |
| NFPA 70E; OSHA 29 CFR 1910 Subpart S and 1910.147 | Workplace electrical safety; lockout/tagout | Maintenance and tool changing practices |
| EU Low Voltage Directive 2014/35/EU; EMC Directive 2014/30/EU; Machinery Regulation (EU) 2023/1230 | EU conformity | The Machinery Regulation replaces Directive 2006/42/EC and applies from 20 January 2027 (verify transition details) |

### Voltage Classes and Protection Concepts

#### Voltage Bands

- **Extra-low voltage (ELV):** at or below 50 V AC rms or 120 V ripple-free DC (IEC 61140/IEC 60449 band I).
- **Low voltage (LV):** up to 1000 V AC or 1500 V DC. The EU Low Voltage Directive applies from 50 V AC and 75 V DC.

#### SELV, PELV, FELV

- **SELV:** ELV circuit electrically separated from earth and from other circuits, with safe isolation from the primary supply.
- **PELV:** Same safe isolation, but the circuit (typically the 0 V conductor) is intentionally connected to earth. This is the common choice for 24 V DC machine and tool control circuits.
- **FELV:** ELV circuit without safe separation. It needs full LV protective measures.

#### Equipment Protection Classes

| Class | Principle |
| --- | --- |
| Class I | Basic insulation plus PE connection of exposed conductive parts |
| Class II | Double or reinforced insulation, no PE connection |
| Class III | Powered from SELV or PELV |

#### Layers of Protection Against Shock

1. **Basic protection (direct contact):** insulation, barriers, enclosures, and IP rating.
2. **Fault protection (indirect contact):** automatic disconnection of supply with PE bonding, double insulation, or SELV/PELV.
3. **Additional protection:** RCDs of 30 mA or lower where applicable. Drives and EMC filters can produce DC or high-frequency residual currents, so RCD type selection (A, F, or B) must match the load. Behavior varies by device, so follow the drive manufacturer's guidance.

### Grounding and Bonding Fundamentals

#### Protective Earth vs. Functional Earth vs. Signal 0 V

| Term | Purpose | Key rule |
| --- | --- | --- |
| Protective earth (PE) | Carries fault current; limits touch voltage | Green/yellow conductor, continuous, verified, never interrupted by switches or fuses |
| Functional earth (FE) | EMC and signal reference, noise drain | Does not substitute for PE; may be combined with PE bonding at defined points |
| Control 0 V / signal ground | Reference for logic and I/O | In PELV, bonded to PE at one defined point |

#### Supply Earthing Systems

| System | Description | Implication for tooling |
| --- | --- | --- |
| TN-S | Separate PE and N throughout | Preferred for electronics-heavy cells |
| TN-C-S | Combined PEN upstream, separated at origin | Do not recombine N and PE downstream |
| TT | Local earth electrode at the installation | Fault loop impedance is high, so an RCD is typically required |
| IT | Isolated or high-impedance supply | Needs insulation monitoring and a second-fault strategy |

#### Fault Loop Condition for Automatic Disconnection

The protective device must trip fast enough at the fault current the loop allows:

$$Z_s \cdot I_a \le U_0$$

where $Z_s$ is the earth fault loop impedance, $I_a$ is the current that trips the device within the required time, and $U_0$ is the nominal line-to-earth voltage. IEC 60364-4-41 gives maximum disconnection times (for TN systems at 230 V, 0.4 s for final circuits up to 32 A and 5 s for distribution circuits).

#### PE Conductor Sizing (IEC 60204-1 Style)

| Phase conductor cross-section $S$ (mm²) | Minimum PE cross-section |
| --- | --- |
| $S \le 16$ | $S$ |
| $16 < S \le 35$ | 16 mm² |
| $S > 35$ | $S/2$ |

These values apply to the same conductor material. Where protective conductor current in normal operation exceeds 10 mA (common with drive EMC filters), a larger PE conductor (at least 10 mm² Cu) or a second PE conductor is required. Confirm exact wording in the current edition.

PE resistance follows:

$$R_{PE} = \rho \frac{L}{A}$$

with $\rho \approx 0.0175\ \Omega\,\text{mm}^2/\text{m}$ for copper near 20 °C. A rough touch voltage during a fault is:

$$U_{touch} \approx I_f \cdot R_{PE}$$

#### Capacitor Discharge and Stored Energy

For servo drive DC links or tool power electronics:

$$V(t) = V_0 e^{-t/(RC)}$$

The maximum bleeder resistance to reach a safe voltage $V_{safe}$ within time $t$ is:

$$R_{max} = \frac{t}{C \ln(V_0/V_{safe})}$$

Stored energy is:

$$E = \tfrac{1}{2} C V^2$$

IEC 60204-1 requires accessible live parts with stored charge to fall to 60 V or less within 5 s of disconnection. Drive manufacturers often instead specify a waiting time with a warning label because the capacitors are inside an enclosure.

### Grounding Topology of a Robot Cell

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Protective Earth Bonding Topology of a Robot Cell with End-Effector (svg_diagram)</title>
<rect x="0" y="0" width="760" height="440" fill="#ffffff" stroke="#888888" />
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Protective Earth Bonding Topology of a Robot Cell (svg_diagram)</text>
<rect x="30" y="60" width="140" height="50" fill="#eef5ee" stroke="#2e7d32" stroke-width="2" />
<text x="100" y="82" text-anchor="middle" fill="#111111">Main PE terminal</text>
<text x="100" y="99" text-anchor="middle" fill="#111111">and earth electrode</text>
<rect x="220" y="60" width="160" height="50" fill="#f4f4f4" stroke="#444444" stroke-width="2" />
<text x="300" y="82" text-anchor="middle" fill="#111111">Control cabinet</text>
<text x="300" y="99" text-anchor="middle" fill="#111111">(PE bar, PELV 0 V bond)</text>
<rect x="430" y="60" width="140" height="50" fill="#f4f4f4" stroke="#444444" stroke-width="2" />
<text x="500" y="90" text-anchor="middle" fill="#111111">Robot controller</text>
<rect x="600" y="60" width="130" height="50" fill="#f4f4f4" stroke="#444444" stroke-width="2" />
<text x="665" y="82" text-anchor="middle" fill="#111111">Cell frame</text>
<text x="665" y="99" text-anchor="middle" fill="#111111">and fixture</text>
<rect x="220" y="170" width="160" height="50" fill="#f4f4f4" stroke="#444444" stroke-width="2" />
<text x="300" y="200" text-anchor="middle" fill="#111111">Robot base</text>
<rect x="220" y="250" width="160" height="50" fill="#f4f4f4" stroke="#444444" stroke-width="2" />
<text x="300" y="272" text-anchor="middle" fill="#111111">Wrist flange</text>
<text x="300" y="289" text-anchor="middle" fill="#111111">(arm structure and strap)</text>
<rect x="430" y="250" width="140" height="50" fill="#f4f4f4" stroke="#444444" stroke-width="2" />
<text x="500" y="272" text-anchor="middle" fill="#111111">Tool changer</text>
<text x="500" y="289" text-anchor="middle" fill="#111111">(dedicated PE contact)</text>
<rect x="430" y="330" width="140" height="50" fill="#f4f4f4" stroke="#444444" stroke-width="2" />
<text x="500" y="352" text-anchor="middle" fill="#111111">End-effector</text>
<text x="500" y="369" text-anchor="middle" fill="#111111">(gripper, gun, torch)</text>
<g stroke="#2e7d32" stroke-width="3" stroke-dasharray="8 4" fill="none">
<line x1="170" y1="85" x2="220" y2="85" />
<line x1="380" y1="85" x2="430" y2="85" />
<line x1="570" y1="85" x2="600" y2="85" />
<line x1="300" y1="110" x2="300" y2="170" />
<line x1="300" y1="220" x2="300" y2="250" />
<line x1="380" y1="275" x2="395" y2="275" />
<line x1="415" y1="275" x2="430" y2="275" />
<line x1="500" y1="300" x2="500" y2="330" />
<path d="M665 110 L665 150 L100 150 L100 110" />
</g>
<rect x="395" y="262" width="20" height="26" fill="#ffebee" stroke="#c62828" stroke-width="2" stroke-dasharray="4 3" />
<text x="405" y="318" text-anchor="middle" fill="#c62828" font-size="11">optional insulating flange</text>
<text x="405" y="332" text-anchor="middle" fill="#c62828" font-size="11">(weld tools)</text>

<text x="420" y="143" fill="`#2e7d32`" font-size="12">Equipotential bonding of cell frame to main PE</text>

<line x1="30" y1="408" x2="70" y2="408" stroke="#2e7d32" stroke-width="3" stroke-dasharray="8 4" />
<text x="78" y="412" fill="#111111" font-size="12">PE bonding conductor</text>
<rect x="260" y="400" width="20" height="16" fill="#ffebee" stroke="#c62828" stroke-width="2" stroke-dasharray="4 3" />
<text x="288" y="412" fill="#111111" font-size="12">Insulation break in process-current path</text>
<text x="30" y="432" fill="#111111" font-size="12">24 V PELV supply: 0 V bonded to PE at a single point in the cabinet.</text>
</svg>

### Design Workflow for Tool Electrical Safety

```mermaid
flowchart TD
    A["Define tool electrical architecture"] --> B{"Operating voltage class"}
    B -->|"ELV 24 V DC, PELV or SELV"| C["Specify isolated PELV supply and fusing"]
    B -->|"Above ELV or HV sub-module"| D["Specify PE bonding, RCD or fault monitoring, guarding, interlocks"]
    C --> E["Define PE and 0 V bonding scheme"]
    D --> E
    E --> F["Select IP rating, connectors, tool changer contacts"]
    F --> G["Integrate safety functions: STO, power removal, fail-safe grip"]
    G --> H["Verify: continuity, insulation, leakage, residual voltage"]
    H --> I{"All criteria met?"}
    I -->|"No"| E
    I -->|"Yes"| J["Document, label, release to service, schedule re-inspection"]
```

### End-Effector-Specific Electrical Design

#### Electric Grippers and Tool-Side Electronics

- Supply from a PELV source with fuse or current-limit protection sized to the cable and the weakest conductor.
- Flange power on collaborative robots is typically current-limited by the robot vendor. Verify the tool's inrush and peak current against the flange rating, since values differ between vendors.
- Provide reverse-polarity protection and suppress inductive spikes (flyback diodes or TVS devices on solenoid valves and brakes).
- A loss of power must not release a load in a way that creates a hazard. Use spring-applied or self-locking mechanisms where the risk assessment requires it.

#### Tool Changers

- **PE continuity:** Anodized or coated plates, lubricants, and paint can interrupt the metallic path. Provide a dedicated PE pin or a bonding strap, and verify continuity across the coupled interface.
- **Contact sequencing:** PE should make first and break last. Confirm that your vendor's module follows this.
- **Power interlock:** De-energize tool power before unlocking, and re-energize only after the tool-locked sensor confirms a secure coupling. Hot-plugging causes arcing, contact erosion, and possible inrush faults.
- **Mechanical interface:** ISO 9409-1 standardizes the mechanical flange. Electrical interfaces at the flange are generally vendor-specific.
- ISO 11593 defines vocabulary and characteristics for automatic end-effector exchange systems.

#### Welding Tools

- **Spot welding:** The secondary circuit carries high current at low voltage, while the primary side is at line voltage (often 400–480 V). Keep the process current path in the weld cables and electrodes, and minimize leakage through coolant hoses (use insulating hoses or non-conductive couplings where specified).
- **Arc welding:** Connect the workpiece return directly to the fixture. Use an insulating adapter between the torch and the robot wrist so process current does not pass through bearings, gears, or encoders.
- Keep welding return conductors separate from PE. PE must not be a current-carrying return path.

#### High-Voltage Sub-Modules

Ionizers (used to neutralize static near vacuum cups) and electroadhesive grippers operate at kilovolt levels from current-limited supplies. Require shielded HV cable, rated connectors, current limiting, and discharge paths. Treat any stored-charge element as a stored-energy hazard.

#### ESD-Safe Tooling

For PCB and semiconductor handling, use dissipative or conductive materials on contact surfaces, with a defined resistance-to-ground path per ANSI/ESD S20.20 or IEC 61340-5-1. Resistance windows depend on the control program and the item being protected, so verify the target range with the applicable standard.

#### Hazardous Atmospheres

Paint and solvent cells require equipment certified for the zone (IEC 60079 series, ATEX), typically using purge/pressurization of the robot and tool. Do not retrofit uncertified tooling.

#### Battery-Powered and Wireless Tooling

Cell-level protection, short-circuit protection, and certified cells and packs (for example IEC 62133-2 and UN 38.3 for transport) are the baseline. Safety functions that depend on a wireless link need a defined safe state on link loss. The details are system-specific.

### Safety Functions Involving Tool Power

- **Safe Torque Off (STO)** and related functions (IEC 61800-5-2) remove drive torque on request. Where tool motion is hazardous, tool drives should be integrated into the safety function, with a performance level or SIL derived from the risk assessment (commonly PL d, Category 3 under ISO 13849-1 for robot stop functions, but derive this per application).
- **Tool power removal** during tool change must be monitored. Use dual-channel signaling where the risk requires it.
- **Control circuit earth faults:** IEC 60204-1 and NFPA 79 require that a single earth fault in a control circuit must not cause unintended motion or prevent stopping. Grounded PELV control circuits with the common bonded to PE satisfy this in a common way, while ungrounded circuits need insulation monitoring.

### Enclosure Ratings (IP Codes)

| Code | Protection (summary) | Typical tooling use |
| --- | --- | --- |
| IP54 | Dust-protected; splashing water | General assembly |
| IP65 | Dust-tight; water jets | Machining and light washdown |
| IP67 | Dust-tight; temporary immersion | Wet environments, coolant exposure |
| IP69 (IEC 60529) / IP69K (ISO 20653) | High-pressure, high-temperature jets | Food and pharma washdown |

IP ratings apply to the assembled and mated condition. An unmated connector or an open tool-changer interface loses its rating.

### Verification and Testing

Typical machine-electrical verification tests (IEC 60204-1 clause 18). Confirm limits in the current edition:

| Test | Method (typical) | Typical criterion |
| --- | --- | --- |
| PE continuity | ELV source, test current roughly 0.2–10 A, measure voltage drop | Voltage drop within the clause-18 table for the PE cross-section, roughly 1–3.3 V from larger to smaller conductors [Unverified, confirm values] |
| Insulation resistance | 500 V DC between power conductors and PE | At least 1 MΩ |
| Voltage withstand | Twice rated supply voltage or 1000 V, whichever is greater, for about 1 s | No breakdown |
| Residual voltage | Measure after disconnection | 60 V or less within 5 s for accessible parts |
| Leakage (touch) current | Measure per IEC 60990 | Within drive and product limits |
| Functional test | Exercise interlocks, E-stop, tool change sequence | Safe state reached as specified |

Disconnect or bypass surge arresters, EMC filter capacitors, and electronics rated below the test voltage before withstand testing, otherwise the test can damage them or give misleading results.

### Worked Example

Consider a tool supply branch in a 230 V TN system protected by a type C 16 A breaker (magnetic trip taken as 10 × I<sub>n</sub> for a conservative simplification). The PE run is 20 m of 6 mm² copper, and the cell controller has a 2200 µF DC link charged to 680 V.

**Example**

```python
import math

RHO_CU = 0.0175  # ohm*mm^2/m at ~20 C

def max_zs(u0, i_a):
    return u0 / i_a

def pe_resistance(length_m, area_mm2, rho=RHO_CU):
    return rho * length_m / area_mm2

def touch_voltage(i_fault, r_pe):
    return i_fault * r_pe

def bleeder_max_r(c_f, v0, v_safe, t_s):
    return t_s / (c_f * math.log(v0 / v_safe))

def stored_energy(c_f, v):
    return 0.5 * c_f * v ** 2

u0 = 230.0
in_a = 16
i_a = 10 * in_a
zs_max = max_zs(u0, i_a)
r_pe = pe_resistance(20, 6)
u_t = touch_voltage(i_a, r_pe)
r_b = bleeder_max_r(2200e-6, 680, 60, 5)
e = stored_energy(2200e-6, 680)

print(f"I_a (type C, 10 x In)       : {i_a:.0f} A")
print(f"Max Zs                      : {zs_max:.2f} ohm")
print(f"PE resistance (6 mm2, 20 m) : {r_pe*1000:.1f} mohm")
print(f"Touch voltage on PE drop    : {u_t:.2f} V")
print(f"Max bleeder R               : {r_b:.0f} ohm")
print(f"Stored energy               : {e:.1f} J")
```

**Output**

```text
I_a (type C, 10 x In)       : 160 A
Max Zs                      : 1.44 ohm
PE resistance (6 mm2, 20 m) : 58.3 mohm
Touch voltage on PE drop    : 9.33 V
Max bleeder R               : 936 ohm
Stored energy               : 508.6 J
```

Interpretation:

- The loop impedance must stay below about 1.44 Ω for the breaker to trip magnetically.
- The PE conductor drop of roughly 9 V stays well under the 50 V ELV band, a simplified check that excludes the rest of the fault loop.
- A bleeder reaching 60 V within 5 s would need to be 936 Ω or lower. At 680 V it would dissipate roughly 490 W initially, which is impractical for continuous bleeding. This is why drives use a longer discharge time plus a warning label, or an active discharge circuit.

Real installations require measured $Z_s$, manufacturer trip curves, and tolerance and temperature derating, so this example is a sanity check, not a design calculation.

### Common Pitfalls

- Relying on cable shields as the PE conductor.
- Painted or anodized mounting surfaces under bonding lugs, tool-changer plates, and fixtures.
- Running welding return current through the robot structure or PE.
- Hot-plugging tool power at the changer.
- Creating ground loops through the fixture, robot base, and cabinet, especially with analog sensors on long cables.
- Mixing PE and signal 0 V at more than one point, or not at all, in PELV circuits.
- Using high-voltage test equipment on assemblies with drives or electronics connected.
- Ignoring leakage current from EMC filters, which drives PE sizing and RCD selection.
- Cable fatigue in dress packs breaking insulation or PE conductors, so flex-rated cable and periodic inspection are required.

### Grounding and Shielding for Signal Integrity

- Terminate shields 360° at the cabinet or connector entry. Use both-end shield bonding at high frequency, and where low-frequency ground-loop currents are a problem, consider single-end bonding with an equipotential bonding conductor running alongside the cable.
- Common rule of thumb: single-point grounding works at low frequencies (below roughly 1 MHz), while multipoint grounding suits higher frequencies [Inference, rule of thumb varies with layout].
- Separate noisy conductors (motor and weld cables) from sensitive signal lines.
- Use ferrites and filters on tool cables when EMC tests (IEC 61000-6-2/-6-4) show margin problems.

### Safe Work Practices and Maintenance

1. Identify all energy sources, including stored energy (capacitors, springs, pneumatic) and process circuits.
2. Isolate and apply lockout/tagout (OSHA 29 CFR 1910.147; NFPA 70E for electrically safe work conditions).
3. Verify absence of voltage with a rated tester (test, verify the tester on a known source, and test again).
4. Wait for the specified discharge time, then confirm residual voltage.
5. Re-inspect PE continuity after tool or cable replacement.
6. Schedule periodic inspection, thermography, and tests per the applicable maintenance standard (for example NFPA 70B in the US).

### Documentation and Compliance

- Risk assessment (ISO 12100) with electrical hazards recorded.
- Electrical diagrams showing PE and 0 V bonding points, protective device ratings, and cable specifications.
- Verification test records with instrument identification and dates.
- Declaration of conformity and technical file (CE), or NRTL listing and field evaluation (US), as applicable.
- Warning labels for residual voltage, HV modules, and lockout points.
- Component certificates for connectors, power supplies, and safety devices.

### Design Checklist

- [ ] Voltage class identified; PELV or SELV used wherever practical
- [ ] PE path continuous across the tool changer, with a dedicated contact
- [ ] PE conductor cross-section checked against phase conductors and leakage current
- [ ] Fault loop impedance and disconnection time verified
- [ ] Control circuit earth-fault behavior confirmed (no unintended motion)
- [ ] Tool power interlocked with tool-locked sensing and the safety system
- [ ] Process-current paths (welding) isolated from robot structure
- [ ] Stored-energy discharge time verified and labeled
- [ ] IP rating suitable for the environment and maintained when mated
- [ ] Verification tests performed and recorded
- [ ] Hazardous-area certification where required

**Conclusion**

Electrical safety for end-effectors is a systems problem. It combines a correct supply concept (PELV where possible), a verified protective earth path that survives the tool changer, protection devices coordinated to the fault loop, safe handling of stored energy and process currents, and a documented test and maintenance regime. The numerical limits and clause references above are common reference values. Always confirm against the current edition of each standard and local regulation, and note that device behavior varies by vendor.

**Related Topics**

- Risk assessment for robot systems (ISO 12100 hazard identification)
- Functional safety integration (ISO 13849-1, IEC 62061, STO and safe tool power)
- Tool changer interlocking and safety-rated tool I/O
- Collaborative robot end-effector safety (ISO/TS 15066 contact limits)
- Welding robot electrical isolation and process-current routing
- EMC, shielding, and cable routing for robot dress packs
- ESD control programs for electronics handling tooling
- Hazardous-area robotics (IEC 60079, ATEX)
- Arc flash assessment (NFPA 70E, IEEE 1584)
- Periodic inspection, thermography, and electrical preventive maintenance