## Hazardous Area Protection Methods: Intrinsic Safety, Flameproof, Increased Safety, Pressurization


### Overview and Scope

A **hazardous (explosive) area** is a location where a flammable gas, vapor, mist, or dust may mix with air in quantities that could ignite. Electrical equipment is a potential ignition source because it can produce sparks, arcs, and hot surfaces. **Protection methods** (also called protection concepts or types of protection) are standardized engineering strategies that keep electrical equipment from igniting the surrounding atmosphere.

This material covers the four concepts most used in process automation and fieldbus installations, with the other concepts summarized for context:

| Concept | Marking | Core idea | Principal standard |
| --- | --- | --- | --- |
| Intrinsic safety | Ex i | Limit circuit energy below ignition level | IEC 60079-11 |
| Flameproof enclosure | Ex d | Contain an internal explosion and prevent its transmission | IEC 60079-1 |
| Increased safety | Ex e | Prevent arcs, sparks, and excessive temperatures by construction | IEC 60079-7 |
| Pressurization | Ex p | Keep the flammable atmosphere out with protective gas overpressure | IEC 60079-2 |

**Key Points**

- Every concept breaks the ignition triangle (fuel, oxidizer, ignition source) in a different way. Ex i and Ex e remove the ignition source, Ex p removes the atmosphere from the protected volume, and Ex d accepts an internal ignition but contains it.
- Each concept is tied to equipment protection levels (EPL) that determine the zones where it may be used.
- Ex i suits low-power instrumentation and fieldbus devices, and is the only one of the four that routinely allows live work on the circuit.
- Ex d and Ex e suit power-capable equipment such as motors, switchgear, lighting, terminals, and junction boxes, and are often combined in one product.
- Ex p lets non-certified equipment, such as analyzers, drives, and control cabinets, operate inside a protected enclosure.
- The right concept depends on zone, gas group, temperature class, power demand, maintenance practice, and environment.
- Values and rules in this material are indicative and edition-dependent. Always confirm them against the applicable standard edition and the product certificate.

### Explosion Fundamentals

#### The Ignition Triangle

An explosion needs three elements at once:

1. **Fuel** (gas, vapor, mist, or dust) within its flammable range, between the lower explosive limit (LEL) and upper explosive limit (UEL).
2. **Oxidizer**, normally the oxygen in air.
3. **Ignition source** with enough energy, such as an electrical spark, a hot surface, static discharge, or friction.

Hazardous-area protection normally cannot remove the fuel or the oxidizer from the plant, so electrical protection concepts act on the ignition source, or on the contact between the atmosphere and the ignition source.

#### Ignition Energy

Electrical ignition arises from several mechanisms:

| Mechanism | Description | Quantity limited |
| --- | --- | --- |
| Capacitive discharge | A charged capacitance discharges across a gap | Voltage and capacitance |
| Inductive break spark | An interrupted inductive current drives a spark | Current and inductance |
| Resistive arc | Make or break of a live contact | Voltage and current |
| Hot surface | A component dissipates power and heats its surface | Power and temperature class |

Stored energies in a capacitance and an inductance are:

$$E_C = \frac{1}{2} C U^2 \qquad E_L = \frac{1}{2} L I^2$$

**Example**

A device with 5 nF of internal capacitance at 17.5 V stores:

$$E_C = \frac{1}{2} \times 5\times10^{-9} \times 17.5^2 \approx 0.77\ \mu J$$

The minimum ignition energy of hydrogen is roughly 17 µJ. Real ignition depends on the discharge shape and the gas, not on stored energy alone, so IEC 60079-11 uses experimentally derived ignition curves with safety factors rather than a single threshold.

#### Gas Groups

Gases are grouped by how easily they ignite and by the **maximum experimental safe gap (MESG)**, the largest gap in a standard test that does not transmit an internal explosion to an outer mixture.

| IEC group | Representative gas | Approx. MIE | MESG criterion | Approx. MESG of representative gases |
| --- | --- | --- | --- | --- |
| IIC | Hydrogen, acetylene | About 17–20 µJ | Below 0.5 mm | Hydrogen about 0.29 mm, acetylene about 0.37 mm |
| IIB | Ethylene | About 60–80 µJ | 0.5–0.9 mm | Ethylene about 0.65 mm |
| IIA | Propane | About 250 µJ | Above 0.9 mm | Propane about 0.92 mm |
| I | Methane (mining) | About 280 µJ | Not applicable | Methane about 1.14 mm |

Equipment certified for IIC may be used with IIB and IIA gases. Equipment certified only for IIB or IIA must not be used with IIC gases. North American Class I groups A, B, C, and D correspond roughly to acetylene, hydrogen, ethylene, and propane. Dust is classified separately (IIIA, IIIB, IIIC in the IEC system).

#### Temperature Classes

| Class | Maximum surface temperature |
| --- | --- |
| T1 | 450 °C |
| T2 | 300 °C |
| T3 | 200 °C |
| T4 | 135 °C |
| T5 | 100 °C |
| T6 | 85 °C |

The maximum surface temperature of the equipment must stay below the **auto-ignition temperature (AIT)** of the gas. A higher T-number means a cooler surface, so T4 equipment suits any gas whose AIT is above 135 °C.

| Gas | Gas group | AIT (approx.) | Required T-class |
| --- | --- | --- | --- |
| Hydrogen | IIC | 560 °C | T1 |
| Acetylene | IIC | 305 °C | T2 |
| Ethylene | IIB | 425 °C | T2 |
| Diethyl ether | IIB | 160 °C | T4 |
| Acetaldehyde | IIA | 175 °C | T4 |
| Carbon disulfide | IIC | 90 °C | T6 |

#### Zones, Levels of Protection, and Categories

| Gas zone | Dust zone | Presence of explosive atmosphere | EPL | ATEX category |
| --- | --- | --- | --- | --- |
| 0 | 20 | Continuously or for long periods | Ga / Da | 1G / 1D |
| 1 | 21 | Likely occasionally in normal operation | Gb / Db | 2G / 2D |
| 2 | 22 | Not likely, and short-lived if it occurs | Gc / Dc | 3G / 3D |

Area classification is performed under IEC 60079-10-1 (gas) and IEC 60079-10-2 (dust), which relate zone to the grade and ventilation of releases. North American practice uses Class/Division (Division 1 broadly corresponds to Zones 0 and 1, Division 2 to Zone 2), though the systems are not equivalent.

### Protection Strategies at a Glance

(svg_diagram) of the four protection principles:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 420" width="960" height="420" font-family="Arial, sans-serif" font-size="13">
<rect width="960" height="420" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Four Protection Principles for Hazardous Areas (svg_diagram)</text>
<rect x="20" y="45" width="220" height="285" fill="#fde8e8" stroke="#b71c1c" stroke-width="2" />
<text x="130" y="70" text-anchor="middle" font-weight="bold" fill="#111111">Ex i: Intrinsic safety</text>
<text x="130" y="88" text-anchor="middle" font-size="12" fill="#444444">Energy limitation</text>
<rect x="35" y="130" width="60" height="50" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="65" y="160" text-anchor="middle" font-size="12" fill="#111111">Barrier</text>
<line x1="95" y1="155" x2="150" y2="155" stroke="#1a56c4" stroke-width="3" />
<rect x="150" y="130" width="70" height="50" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="185" y="160" text-anchor="middle" font-size="12" fill="#111111">Device</text>
<line x1="122" y1="108" x2="122" y2="215" stroke="#b71c1c" stroke-width="2" stroke-dasharray="6,4" />
<text x="65" y="205" text-anchor="middle" font-size="11" fill="#444444">safe area</text>
<text x="185" y="205" text-anchor="middle" font-size="11" fill="#444444">hazardous</text>
<text x="130" y="265" text-anchor="middle" font-size="12" fill="#111111">Limits spark and heat energy</text>
<text x="130" y="283" text-anchor="middle" font-size="12" fill="#111111">ia / ib / ic, Zones 0, 1, 2</text>
<text x="130" y="301" text-anchor="middle" font-size="12" fill="#111111">Live work often permitted</text>
<text x="130" y="319" text-anchor="middle" font-size="12" fill="#111111">Low-power circuits only</text>
<rect x="250" y="45" width="220" height="285" fill="#fff4e0" stroke="#b36b00" stroke-width="2" />
<text x="360" y="70" text-anchor="middle" font-weight="bold" fill="#111111">Ex d: Flameproof</text>
<text x="360" y="88" text-anchor="middle" font-size="12" fill="#444444">Containment</text>
<rect x="265" y="115" width="150" height="110" fill="#ffffff" stroke="#333333" stroke-width="5" />
<polygon points="330,140 337,160 358,160 341,172 348,192 330,180 312,192 319,172 302,160 323,160" fill="#e65100" />
<rect x="412" y="163" width="6" height="14" fill="#fff4e0" />
<line x1="418" y1="170" x2="445" y2="170" stroke="#b71c1c" stroke-width="2" />
<polygon points="452,170 442,165 442,175" fill="#b71c1c" />
<text x="340" y="245" text-anchor="middle" font-size="11" fill="#444444">Narrow gap acts as flamepath</text>
<text x="360" y="265" text-anchor="middle" font-size="12" fill="#111111">Contains internal explosion</text>
<text x="360" y="283" text-anchor="middle" font-size="12" fill="#111111">Cools flame in narrow gaps</text>
<text x="360" y="301" text-anchor="middle" font-size="12" fill="#111111">Zones 1, 2 (EPL Gb, Gc)</text>
<text x="360" y="319" text-anchor="middle" font-size="12" fill="#111111">Heavy, power-capable</text>
<rect x="480" y="45" width="220" height="285" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="590" y="70" text-anchor="middle" font-weight="bold" fill="#111111">Ex e: Increased safety</text>
<text x="590" y="88" text-anchor="middle" font-size="12" fill="#444444">Ignition source avoidance</text>
<rect x="500" y="115" width="180" height="110" fill="#ffffff" stroke="#333333" stroke-width="2" />
<circle cx="545" cy="155" r="9" fill="#cccccc" stroke="#333333" stroke-width="2" />
<circle cx="595" cy="155" r="9" fill="#cccccc" stroke="#333333" stroke-width="2" />
<circle cx="645" cy="155" r="9" fill="#cccccc" stroke="#333333" stroke-width="2" />
<line x1="554" y1="185" x2="586" y2="185" stroke="#2e7d32" stroke-width="2" />
<line x1="554" y1="179" x2="554" y2="191" stroke="#2e7d32" stroke-width="2" />
<line x1="586" y1="179" x2="586" y2="191" stroke="#2e7d32" stroke-width="2" />
<text x="590" y="210" text-anchor="middle" font-size="11" fill="#444444">clearance and creepage</text>
<text x="590" y="245" text-anchor="middle" font-size="11" fill="#444444">Spacing prevents arcs and tracking</text>
<text x="590" y="265" text-anchor="middle" font-size="12" fill="#111111">No sparks or hot spots</text>
<text x="590" y="283" text-anchor="middle" font-size="12" fill="#111111">Spacing, IP54, T-class</text>
<text x="590" y="301" text-anchor="middle" font-size="12" fill="#111111">Zones 1, 2 (eb, ec)</text>
<text x="590" y="319" text-anchor="middle" font-size="12" fill="#111111">Terminals, motors, lights</text>
<rect x="710" y="45" width="220" height="285" fill="#e8f0fe" stroke="#1a56c4" stroke-width="2" />
<text x="820" y="70" text-anchor="middle" font-weight="bold" fill="#111111">Ex p: Pressurization</text>
<text x="820" y="88" text-anchor="middle" font-size="12" fill="#444444">Exclusion of the atmosphere</text>
<rect x="745" y="115" width="150" height="110" fill="#ffffff" stroke="#333333" stroke-width="3" />
<text x="820" y="160" text-anchor="middle" font-size="12" fill="#111111">Protective gas</text>
<text x="820" y="178" text-anchor="middle" font-size="12" fill="#111111">at overpressure</text>
<line x1="743" y1="150" x2="728" y2="150" stroke="#1a56c4" stroke-width="2" />
<polygon points="718,150 728,145 728,155" fill="#1a56c4" />
<line x1="743" y1="195" x2="728" y2="195" stroke="#1a56c4" stroke-width="2" />
<polygon points="718,195 728,190 728,200" fill="#1a56c4" />
<line x1="897" y1="150" x2="912" y2="150" stroke="#1a56c4" stroke-width="2" />
<polygon points="920,150 910,145 910,155" fill="#1a56c4" />
<line x1="897" y1="195" x2="912" y2="195" stroke="#1a56c4" stroke-width="2" />
<polygon points="920,195 910,190 910,200" fill="#1a56c4" />
<text x="820" y="245" text-anchor="middle" font-size="12" fill="#444444">overpressure ≥ 50 Pa</text>
<text x="820" y="265" text-anchor="middle" font-size="12" fill="#111111">Keeps gas out by overpressure</text>
<text x="820" y="283" text-anchor="middle" font-size="12" fill="#111111">px, py, pz; purge first</text>
<text x="820" y="301" text-anchor="middle" font-size="12" fill="#111111">Zones 1, 2 (Gb, Gc)</text>
<text x="820" y="319" text-anchor="middle" font-size="12" fill="#111111">Cabinets, analyzer houses</text>
<text x="480" y="360" text-anchor="middle" font-size="12" fill="#111111">Ignition triangle: fuel + oxidizer + ignition source.</text>
<text x="480" y="380" text-anchor="middle" font-size="12" fill="#111111">Ex i and Ex e remove the ignition source. Ex p removes the atmosphere from the protected volume.</text>
<text x="480" y="400" text-anchor="middle" font-size="12" fill="#111111">Ex d tolerates an internal ignition but contains it.</text>
</svg>

#### Full Family of Protection Concepts

| Concept | Marking | Principle | Standard | Typical EPL and zones |
| --- | --- | --- | --- | --- |
| Intrinsic safety | Ex ia, ib, ic | Energy limitation | IEC 60079-11 | Ga (0, 1, 2), Gb (1, 2), Gc (2) |
| Flameproof enclosure | Ex da, db, dc | Containment | IEC 60079-1 | Gb (1, 2) typical, Gc (2) |
| Increased safety | Ex eb, ec | Spark and heat avoidance | IEC 60079-7 | Gb (1, 2), Gc (2) |
| Pressurization | Ex pxb, pyb, pzc | Overpressure exclusion | IEC 60079-2 | Gb (1, 2), Gc (2) |
| Encapsulation | Ex ma, mb, mc | Resin embeds ignition-capable parts | IEC 60079-18 | Ga, Gb, Gc |
| Oil immersion | Ex o | Parts immersed in oil | IEC 60079-6 | Gb (1, 2) |
| Powder filling | Ex q | Quartz sand filling | IEC 60079-5 | Gb (1, 2) |
| Non-sparking and related | Ex ec, nC, nR | Zone 2 equipment, normal operation | IEC 60079-7 and -15 | Gc (2) |
| Dust enclosure | Ex ta, tb, tc | Dust-tight enclosure and surface temperature limit | IEC 60079-31 | Da, Db, Dc |
| Optical radiation | Ex op | Limit optical power | IEC 60079-28 | Ga, Gb, Gc |
| Special protection | Ex s | Case-by-case assessment | IEC 60079-33 | Per certificate |

Gas-protection concepts do not automatically cover dust atmospheres. Dust requires its own marking (Ex t, or Ex i with a dust group) and an enclosure with suitable ingress protection and a surface temperature limit.

### Intrinsic Safety (Ex i)

#### Principle

Intrinsic safety limits the electrical and thermal energy in a circuit so that no spark or hot surface can ignite the atmosphere, in normal operation and under specified faults. The limit is a property of the circuit, not of the enclosure. This allows lightweight housings and often permits live maintenance of the field circuit under site procedures.

The three limited quantities are:

1. **Voltage and current**, which bound spark and arc energy.
2. **Stored energy** in capacitance and inductance, including the cable.
3. **Power**, which bounds surface heating.

#### Levels of Protection and Fault Counting

| Level | Faults tolerated | EPL | Zones |
| --- | --- | --- | --- |
| ia | Two countable faults | Ga | 0, 1, 2 |
| ib | One countable fault | Gb | 1, 2 |
| ic | No fault (normal operation) | Gc | 2 |

A **countable fault** is a component or insulation failure that the standard requires the designer to assume. A **non-countable fault** is one the standard treats as not occurring, for example the failure of a correctly specified infallible component. Safety factors on voltage and current (typically 1.5) are applied to the ignition curves, so certified values sit well below the raw ignition thresholds.

#### Apparatus Categories

| Category | Definition | Examples |
| --- | --- | --- |
| Intrinsically safe apparatus | All circuits are intrinsically safe | Transmitters, positioners |
| Associated apparatus | Contains IS circuits and non-IS circuits, installed outside the hazardous area or in another protection concept | Zener barriers, galvanic isolators, FISCO power supplies |
| Simple apparatus | Does not generate or store more than defined limits | Switches, thermocouples, RTDs, passive junction boxes |

Associated apparatus is marked in square brackets, for example `[Ex ia Ga] IIC`.

#### The Entity Concept

The **entity concept** verifies an IS circuit by comparing the certified output parameters of the source with the certified input parameters of the device and cable:

$$U_o \le U_i \qquad I_o \le I_i \qquad P_o \le P_i$$



$$C_o \ge \sum C_i + C_c \qquad L_o \ge \sum L_i + L_c$$

Here $U_o$, $I_o$, $P_o$, $C_o$, and $L_o$ are the source's maximum open-circuit voltage, short-circuit current, power, and permitted external capacitance and inductance. $U_i$, $I_i$, $P_i$, $C_i$, and $L_i$ are the device's maximum input voltage, current, and power, and its internal capacitance and inductance. $C_c$ and $L_c$ are the cable totals. The $C_o$ and $L_o$ values depend on the gas group.

#### FISCO Refresher

The **Fieldbus Intrinsically Safe Concept (FISCO)** replaces the per-segment entity calculation for 31.25 kbit/s fieldbus segments with fixed rules. It requires a single active source with an output voltage of at most 17.5 V, passive field devices with bounded internal $C_i$ and $L_i$, cable within defined resistance, inductance, and capacitance ranges, and capped total and spur lengths. Its non-incendive counterpart for Zone 2 is FNICO. Exact limits are in IEC 60079-27 and vary with the edition.

#### Energy-Limiting Components

| Property | Zener barrier | Galvanic isolator |
| --- | --- | --- |
| Isolation | None (shunt-diode) | Galvanic between safe and hazardous sides |
| IS earth required | Yes, typically 1 Ω or less to the equipotential system | No |
| Series resistance | Significant (for example about 300 Ω), reducing loop voltage | Lower voltage drop |
| Supply | Passive | Needs its own supply |
| Signal conditioning | None | Often provided (HART transparency, fault detection) |

A zener barrier contains a fuse, a series resistor that sets $I_o$, and redundant zener diodes that clamp the voltage to $U_o$ and divert fault current to earth. For a linear source:

$$P_o = \frac{U_o I_o}{4}$$

The certificate value of $P_o$ governs, because rectangular and trapezoidal output characteristics deliver more power than the linear formula.

#### Installation Essentials

- IS wiring is segregated from non-IS wiring, with typically at least 50 mm between bare conductors or an earthed or insulating partition.
- IS wiring and terminals are commonly marked light blue.
- IS circuits must withstand a 500 V AC insulation test to earth, which affects surge-protection component selection.
- The associated apparatus stays in the safe area or in a suitably protected enclosure.
- Shields are commonly grounded at a single point, following the site earthing policy.

#### Strengths and Limits

| Strengths | Limits |
| --- | --- |
| Only concept permitted for Zone 0 circuits (with ia) | Low power only, typically around 1–2 W [Inference] |
| Live work on the circuit often permitted by site procedure | Cable capacitance and inductance restrict length |
| Light, inexpensive field housings | Needs certified associated apparatus and documentation |
| Safe against ignition even after faults | Not suitable for motors, heaters, or large solenoids |

### Flameproof Enclosures (Ex d)

#### Principle

A flameproof enclosure lets the flammable mixture enter and ignite inside, but it is built to meet two requirements:

1. It withstands the internal explosion pressure without damage.
2. It does not transmit the explosion to the surrounding atmosphere through its joints.

Hot gases escaping through narrow, long gaps (the **flamepaths**) are cooled below the ignition temperature by contact with the metal surfaces, and the flame is quenched.

#### Flamepath Design

The quenching ability of a gap depends on its **width** (gap) and **length** (path), and on the gas group. A joint that is safe for IIA gas may transmit ignition in IIC gas, so IIC enclosures need tighter and longer flamepaths.

| Joint type | Description | Key design points |
| --- | --- | --- |
| Flanged | Two flat or machined faces bolted together | Limited gap, surface roughness controlled (commonly Ra of 6.3 µm or better) |
| Spigot | Stepped joint with cylindrical and flat portions | Combined path length |
| Cylindrical | Shaft, rod, or lid sliding in a bore | Used for operating shafts and rotating machine bearings |
| Threaded | Screw joint | Minimum number of engaged full threads (commonly at least 5), thread tolerance class |

The maximum permitted gap and the minimum path length are given in IEC 60079-1 tables by joint type, gas group, and internal volume. The tables are edition-dependent and should be taken from the standard and the certificate.

#### Reference Pressure and Testing

- **Reference pressure** is the highest explosion pressure measured in type testing with the most easily ignited mixture in the enclosure, with internal components and with the enclosure's free volume.
- The enclosure then undergoes an **overpressure test**, commonly at 1.5 times the reference pressure for routine-tested enclosures. Where no routine test is applied, a higher static overpressure (commonly 4 times the reference pressure) is used.
- **Pressure piling** occurs when a pre-compressed mixture in one compartment is ignited by a flame from another connected compartment, which can raise the peak pressure several-fold. Enclosures with internal partitions or large components must be tested for it.
- **Non-transmission tests** ignite an internal mixture while the surrounding atmosphere holds the same flammable mixture, to demonstrate that the flamepaths do not transmit ignition.

Peak explosion pressures of stoichiometric gas-air mixtures at atmospheric starting pressure are of the order of 7–10 bar [Inference], so enclosures are generally cast or machined metal with thick walls.

#### Temperature Class

The T-class of an Ex d product is set by the **external** surface temperature, which includes heating from internal components. The internal flame is not counted, because it is contained.

#### Cable Entries

| Entry method | Description |
| --- | --- |
| Direct entry | An Ex d certified cable gland or stopping plug is fitted into the flameproof enclosure wall |
| Indirect entry | Cables enter an Ex e terminal compartment, and internal conductors pass into the Ex d compartment through certified bushings or terminals (Ex db eb arrangement) |
| Conduit system (North American practice) | Rigid conduit with sealing fittings placed near the enclosure |

Cables with loose or non-compact cores can allow gas to travel through the interstices between conductors, so **barrier glands** (with a sealing compound) or sealing arrangements are used. Unused entries must be closed with certified Ex d blanking elements.

#### Fasteners, Finishes, and Maintenance

- Replace fasteners only with the type and property class specified by the manufacturer. Substituting ordinary bolts can compromise the enclosure's strength.
- Do not paint, scratch, or contaminate the flamepath surfaces. Use only manufacturer-approved non-setting grease for corrosion protection.
- Do not open an energized enclosure in the presence of a possible gas atmosphere. Open it only after de-energizing and isolating, or under a gas-free permit.
- Inspection under IEC 60079-17 checks enclosure damage, corrosion, missing bolts, gland integrity, and flamepath condition.
- Never modify a flamepath. Repairs affecting a joint must follow the manufacturer's repair procedure or IEC 60079-19.

#### Strengths and Limits

| Strengths | Limits |
| --- | --- |
| Handles large power, arcing, and hot components (motors, switchgear, contactors, lighting) | Heavy and costly, especially for IIC |
| Rugged and widely available | Cannot be opened energized in the hazardous area |
| Suited to Zone 1 and 2 | Pressure piling and gas group limit enclosure size and layout |
| Familiar to maintenance personnel | Corrosion or damage to a joint may invalidate protection without being obvious |

Ex d is the IEC counterpart of North American **explosionproof** equipment. The two share the containment principle but differ in details such as threaded entries and conduit sealing practice.

### Increased Safety (Ex e)

#### Principle

Increased safety applies additional measures to a normal, non-sparking design so that arcs, sparks, and dangerous temperatures cannot occur in normal operation or under defined overload conditions. It does not contain an explosion, so it is only used for equipment that does not produce arcs or sparks in normal operation (terminals, windings, cables, heaters, simple luminaires).

#### Design Requirements (IEC 60079-7)

| Area | Typical requirement |
| --- | --- |
| Enclosure | Minimum ingress protection IP54 for enclosures with bare live parts and IP44 with only insulated live parts, with impact and thermal tests |
| Clearance and creepage | Distances increase with working voltage and decrease with higher comparative tracking index (CTI) of the insulation material |
| Terminals | Certified type, defined conductor cross-sections, conductor retention, and current rating |
| Insulation | Materials stable at the maximum operating temperature, with defined thermal endurance |
| Windings and conductors | Limits on temperature rise and on conductor-spacing |
| Temperature class | Maximum surface and winding temperatures stay below the marked T-class under rated and defined fault conditions |
| Cable entries | Certified glands with the required IP rating, with unused entries blanked using certified plugs |

The surface temperature of a heat-generating component follows:

$$T_{surface} = T_{amb} + P_{diss}\, R_{th}$$

where $P_{diss}$ is the dissipated power and $R_{th}$ is the thermal resistance to ambient. Terminal current ratings are therefore derated at higher ambient temperatures.

#### Rotating Machines and the tE Time

For Ex e motors the standard defines the **tE time**. It is the time for an AC winding to heat up from its rated operating temperature to its limiting temperature when stalled with the starting current ratio $I_A/I_N$. The protective device (for example a motor protection relay) must disconnect the stalled motor within that time:

$$t_E \ge 5\ s \qquad t_{trip}(I_A/I_N) \le t_E$$

The minimum permitted $t_E$ also depends on the starting current ratio [Unverified: the dependence and exact limits are edition-specific]. The motor and its protective relay must be matched, and the relay's trip characteristic at the motor's $I_A/I_N$ is a certification condition. Variable-frequency drive operation of an Ex e motor is generally only permitted where the motor has been certified with that drive or drive type.

#### Common Applications

- Terminal and junction boxes, including fieldbus junction boxes
- Luminaires, control stations, and motors in Zone 1 and 2
- Heating cables (heat tracing) and heaters
- Compartments that provide terminal access in combined Ex d / Ex e equipment

Ex e is frequently combined with Ex d, because switching and arcing parts sit in an Ex d chamber while terminals sit in an Ex e compartment for easy cabling. A marking such as `Ex db eb IIC T6 Gb` identifies this combination.

#### Strengths and Limits

| Strengths | Limits |
| --- | --- |
| Simple, economical enclosures and terminals | Not usable for parts that spark or arc in normal operation |
| No restriction on circuit voltage or current beyond the component ratings | Not suitable for Zone 0 |
| Wide range of enclosures and terminals | Strict installation rules on conductor size, terminal torque, and IP integrity |
| Easy cable termination | Opening while energized is not permitted in the hazardous area |

### Pressurization (Ex p)

#### Principle

Pressurization keeps a flammable atmosphere out of an enclosure, room, or building by maintaining a **protective gas** (clean air or inert gas) at a higher pressure than the surroundings. Equipment inside, which may not be certified for the area, can then operate as if in a safe area, provided the system is purged before energizing and the overpressure is monitored.

#### Types of Pressurization

| Type | Reduces internal classification | EPL | Typical response to pressure loss |
| --- | --- | --- | --- |
| px | From Zone 1 to non-hazardous | Gb | Automatic disconnection of non-certified internal equipment |
| py | From Zone 1 to Zone 2 | Gb | Alarm, with internal equipment suitable for Zone 2 [Unverified: confirm response requirements for the edition and certificate] |
| pz | From Zone 2 to non-hazardous | Gc | Alarm |

In the 2014 edition of the standard, the marking carries the level of protection letter, for example `Ex pxb IIC T4 Gb`. The North American counterpart (NFPA 496) uses **Type X** (Division 1 reduced to unclassified), **Type Y** (Division 1 reduced to Division 2), and **Type Z** (Division 2 reduced to unclassified).

#### Methods of Maintaining Protection

| Method | Description | Typical use |
| --- | --- | --- |
| Static pressurization | Enclosure is filled with protective gas and sealed | Small enclosures with very low leakage |
| Leakage compensation | Protective gas supply compensates for leakage to maintain overpressure | General-purpose cabinets and control panels |
| Continuous flow | Constant gas flow dilutes internal releases | Analyzers and enclosures with a limited internal flammable release |

#### System Components

- **Pressurization controller** (certified), with pressure and flow sensors, timers, and relays.
- **Protective gas supply**, with intake taken from a non-hazardous location, regulated pressure, and filtering.
- **Enclosure**, with sealed construction, door switches, and a mechanically strong shell.
- **Exhaust vent** with spark and particle barrier, positioned so the discharge cannot ignite the outside atmosphere.
- **Bypass or override key**, used only under permit when the area has been confirmed free of flammable gas.

Typical requirements include a minimum overpressure of 50 Pa relative to the surroundings under all operating conditions, an enclosure and system strong enough for the maximum overpressure, and limits on protective-gas temperature (commonly 40 °C unless otherwise marked).

#### Purging

Before energizing, the enclosure and any ducts must be purged to clear any flammable gas that entered while pressurization was off. The purge time depends on the purge flow rate and on the number of volumes required:

$$t_{purge} = \frac{n\,(V_{encl} + V_{duct})}{Q_{purge}}$$

where $n$ is the number of volume exchanges (commonly 4–5 or more, from the manufacturer's tested value), $V_{encl}$ and $V_{duct}$ are the internal volumes, and $Q_{purge}$ is the protective-gas flow rate. Purging is verified by measured flow, pressure, and elapsed time, and the controller does not release power until the sequence completes.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Pressurizing: Start command with doors closed
    Pressurizing --> Purging: Minimum overpressure reached
    Purging --> Operating: Purge volumes completed and overpressure held
    Operating --> PressureLoss: Overpressure or flow falls below limit
    PressureLoss --> Operating: Pressure restored, py or pz alarm only
    PressureLoss --> Isolated: px type, power disconnected
    Isolated --> Pressurizing: Re-purge required before re-energizing
```

#### Strengths and Limits

| Strengths | Limits |
| --- | --- |
| Allows standard industrial equipment (drives, analyzers, PCs, large motors) in hazardous areas | Requires continuous protective-gas supply and monitoring |
| Can protect large cabinets, rooms, and analyzer shelters | Purge delay before every start-up |
| Equipment inside can be serviced like safe-area equipment once the area is cleared | Loss of pressure shuts down or alarms critical equipment |
| Suitable for high power levels | Opening the enclosure requires de-energizing or a gas-free permit |

### Combined Protection and Marking

Many products use more than one concept, either in different compartments or as alternative installation methods.

| Marking example | Meaning |
| --- | --- |
| `Ex ia IIC T4 Ga` | Intrinsically safe, two-fault tolerant, group IIC, T4, Zone 0 capable |
| `[Ex ia Ga] IIC` | Associated apparatus (barrier), installed outside Zone 0 |
| `Ex db IIC T6 Gb` | Flameproof enclosure, group IIC, T6, Zone 1 |
| `Ex db eb IIC T6 Gb` | Flameproof compartment plus increased-safety terminal compartment |
| `Ex ec IIC T4 Gc` | Increased safety for Zone 2 |
| `Ex pxb IIC T4 Gb` | Pressurized, internal classification reduced to non-hazardous |
| `Ex ma IIC T4 Ga` | Encapsulated, Zone 0 capable |

A certificate number ending in **X** means special conditions of use apply and must be read and followed.

**Dual-certified field devices.** Many transmitters carry both an Ex ia and an Ex db (or Ex eb) certificate. The installer chooses one installation method. Manufacturers commonly state that once a device has been wired and powered under the non-IS method, its intrinsically safe status can no longer be relied upon. Follow the manufacturer's instructions on this.

### Comparison of the Four Concepts

| Aspect | Ex i | Ex d | Ex e | Ex p |
| --- | --- | --- | --- | --- |
| Principle | Energy limitation | Containment | Ignition-source avoidance | Atmosphere exclusion |
| Zones (typical) | 0, 1, 2 (ia); 1, 2 (ib); 2 (ic) | 1, 2 | 1, 2 | 1, 2 |
| Power capability | Low | High | High (non-arcing parts only) | High |
| Arcing parts inside | Not applicable (energy limited) | Allowed | Not allowed | Allowed after purge (px) |
| Live work in hazardous area | Often permitted on the IS circuit | Not permitted (open only when de-energized or gas-free) | Not permitted | Not permitted without permit |
| Weight and size | Light | Heavy | Moderate | Enclosure plus gas system |
| Temperature class based on | Component power and fault conditions | External surface | Surfaces, windings, terminals | Outer surface (inside is non-hazardous after purge) |
| Main maintenance concern | IS earth, certified parameters | Flamepath, bolts, glands | Terminals, IP, insulation | Gas supply, controller, seals |
| Typical equipment | Transmitters, positioners, switches, FISCO devices | Motors, switchgear, instruments, lighting | Junction boxes, terminals, luminaires, heaters | Cabinets, analyzers, drives |
| North American equivalent | Intrinsically safe | Explosionproof | AEx e (zone system) | Purged and pressurized (NFPA 496) |

### Selection and Application

#### Selection Flow

```mermaid
flowchart TD
    A["Classify area: zone, gas group, temperature class"] --> B{"Zone 0?"}
    B -- Yes --> C["Ex ia circuits, Ex ma, or specially assessed protection"]
    B -- No --> D{"Low-power circuit, live work needed?"}
    D -- Yes --> E["Ex ia or ib: barrier, isolator, or FISCO"]
    D -- No --> F{"Type of equipment?"}
    F -- "Terminals, junction boxes, lighting, motors" --> G["Ex eb, with Ex db compartments for arcing parts"]
    F -- "Switchgear, contactors, instruments with arcing parts" --> H["Ex db flameproof enclosure"]
    F -- "Standard equipment: cabinets, analyzers, drives" --> I["Ex px or py pressurization, or Ex pz in Zone 2"]
    C --> J["Verify gas group, T-class, ambient range, entries, IP rating"]
    E --> J
    G --> J
    H --> J
    I --> J
    J --> K["Document certificates, X conditions, and inspection grade"]
```

#### Applications in Process Automation and Fieldbus Installations

| Equipment | Typical concept | Notes |
| --- | --- | --- |
| Field transmitter on a fieldbus segment in Zone 0 or 1 | Ex ia (FISCO device) | FISCO or entity verification of the segment |
| Fieldbus junction box with short-circuit-protected spurs | Ex e enclosure with field barrier providing Ex ia spurs | High-energy trunk with intrinsically safe spurs |
| Marshalling or I/O cabinet in a Zone 1 plant | Ex p, or relocation to a safe area | Pressurization controller and purge sequence required |
| Control valve positioner and solenoid | Ex ia, or Ex db or Ex mb for the coil | Check power demand against IS limits |
| Process analyzer with flammable sample | Ex p with continuous flow, or shelter with ventilation | Internal release must be assessed |
| Motors in Zone 1 | Ex db or Ex eb (with tE protection) | Motor and drive certified together for variable-speed use |
| Remote I/O station in Zone 2 | Ex ec or Ex nA style, or Ex pz | Verify ambient and T-class |
| Luminaires | Ex eb or Ex db | Select T-class and IP rating for the environment |

#### Factors That Drive the Choice

1. **Zone and EPL.** Zone 0 effectively restricts the choice to intrinsically safe circuits and Ex ma encapsulation.
2. **Gas group and T-class.** IIC and low-AIT gases demand tighter flamepaths and cooler surfaces.
3. **Power demand.** Higher power pushes toward Ex d, Ex e, or Ex p.
4. **Maintenance philosophy.** If live working in the field is needed, Ex i has a clear advantage.
5. **Environment.** Corrosion, vibration, ambient temperature, ingress protection, and washdown conditions influence enclosure material and seals.
6. **Lifecycle cost and skills.** Ex p adds gas supply and monitoring to the maintenance workload. Ex d needs flamepath discipline.
7. **Regulatory regime.** IECEx and ATEX use the zone-based system. North American sites may use Class/Division or the zone-based NEC articles.

### Worked Calculations

**Example**

The script below covers three recurring calculations: a gas and equipment suitability check (group and temperature class), an Ex p purge time, and an Ex e motor tE check. Values are illustrative and must be replaced by certificate and datasheet data in real work.

```python
T_CLASS_MAX_C = {"T1": 450, "T2": 300, "T3": 200, "T4": 135, "T5": 100, "T6": 85}
GROUP_RANK = {"IIA": 0, "IIB": 1, "IIC": 2}
GASES = {  # name: (gas group, autoignition temperature in C), indicative values
    "Ethylene": ("IIB", 425),
    "Hydrogen": ("IIC", 560),
    "Carbon disulfide": ("IIC", 90),
    "Diethyl ether": ("IIB", 160),
}


def suitable(eq_group, eq_tclass, gas):
    g_group, g_ait = GASES[gas]
    ok_group = GROUP_RANK[eq_group] >= GROUP_RANK[g_group]
    ok_temp = T_CLASS_MAX_C[eq_tclass] < g_ait
    return ok_group, ok_temp


def purge_time_s(v_encl_m3, v_ducts_m3, volumes, flow_m3_s):
    return volumes * (v_encl_m3 + v_ducts_m3) / flow_m3_s


def check_motor(name, te_s, trip_s, te_min_s=5.0):
    ok_min = te_s >= te_min_s
    ok_trip = trip_s <= te_s
    verdict = "PASS" if ok_min and ok_trip else "FAIL"
    reasons = []
    if not ok_min:
        reasons.append("tE below minimum")
    if not ok_trip:
        reasons.append("relay too slow")
    extra = " (" + ", ".join(reasons) + ")" if reasons else ""
    print(f"{name}: tE = {te_s:.1f} s, relay trip = {trip_s:.1f} s -> {verdict}{extra}")


print("Gas group and temperature class")
for eq_group, eq_tclass, gas in [("IIB", "T4", "Ethylene"),
                                 ("IIB", "T4", "Hydrogen"),
                                 ("IIC", "T4", "Carbon disulfide"),
                                 ("IIC", "T6", "Carbon disulfide"),
                                 ("IIA", "T3", "Diethyl ether")]:
    ok_g, ok_t = suitable(eq_group, eq_tclass, gas)
    verdict = "SUITABLE" if ok_g and ok_t else "NOT SUITABLE"
    print(f"{eq_group} {eq_tclass} vs {gas:<16}: "
          f"group {'OK' if ok_g else 'FAIL'}, "
          f"temperature {'OK' if ok_t else 'FAIL'} -> {verdict}")

print("\nEx p purge time")
v_e, v_d, n_vol, q = 0.80, 0.05, 5, 0.020
t = purge_time_s(v_e, v_d, n_vol, q)
print(f"Purge time: {t:.1f} s ({t / 60:.1f} min) for {n_vol} volumes at {q * 3600:.0f} m3/h")

print("\nEx e motor tE")
check_motor("Motor A", 12.0, 9.0)
check_motor("Motor B", 7.0, 9.0)
check_motor("Motor C", 4.0, 3.0)
```

**Output**

```text
Gas group and temperature class
IIB T4 vs Ethylene        : group OK, temperature OK -> SUITABLE
IIB T4 vs Hydrogen        : group FAIL, temperature OK -> NOT SUITABLE
IIC T4 vs Carbon disulfide: group OK, temperature FAIL -> NOT SUITABLE
IIC T6 vs Carbon disulfide: group OK, temperature OK -> SUITABLE
IIA T3 vs Diethyl ether   : group FAIL, temperature FAIL -> NOT SUITABLE

Ex p purge time
Purge time: 212.5 s (3.5 min) for 5 volumes at 72 m3/h

Ex e motor tE
Motor A: tE = 12.0 s, relay trip = 9.0 s -> PASS
Motor B: tE = 7.0 s, relay trip = 9.0 s -> FAIL (relay too slow)
Motor C: tE = 4.0 s, relay trip = 3.0 s -> FAIL (tE below minimum)
```

**Conclusion** of the example:

- Equipment must satisfy both the gas group and the temperature class. A device with a suitable group can still fail on temperature, as with carbon disulfide, which needs T6.
- The purge time scales directly with the enclosure and duct volume and inversely with the purge flow, so adding ducting or lowering the flow lengthens every start-up.
- An Ex e motor can fail either because its tE is too short or because the protective relay is too slow at the starting current ratio. Both the motor and the relay are part of the certified protection.
- These checks are simplified. Real designs use the certificate parameters, the edition-specific tables, and the manufacturer's instructions.

### Installation, Inspection, and Maintenance

| Topic | Practice (summary, per IEC 60079-14, -17, and -19) |
| --- | --- |
| Equipment selection | Match EPL, gas or dust group, T-class, ambient range, and IP rating to the area classification |
| Cable entries | Use certified glands and blanking plugs matching the protection concept and thread type. Adapters must be certified |
| Earthing and bonding | Provide equipotential bonding to the plant system. Provide a dedicated IS earth for zener barriers where required |
| Segregation | Keep IS and non-IS wiring separate, and mark IS circuits |
| Inspection grades | Visual, close, and detailed inspections at initial and periodic intervals |
| Modifications | Re-verify the protection after any change to cable, device, enclosure, or protective settings |
| Repairs | Only the manufacturer or an authorized repairer, or under IEC 60079-19, may repair certified equipment |
| Documentation | Area classification drawings, equipment lists, certificates with X conditions, loop and wiring diagrams, inspection records |
| Personnel competence | Installation and inspection by suitably trained persons |

### Common Errors

| Error | Consequence | Prevention |
| --- | --- | --- |
| Using IIB-certified equipment in an IIC atmosphere | Possible flame transmission or ignition | Match gas group to the most demanding gas present |
| Ignoring T-class and low-AIT gases | Surface exceeds the ignition temperature | Compare T-class with the AIT of every gas |
| Fitting uncertified glands, plugs, or fasteners | Loss of flameproof or IP integrity | Use only certified, correctly threaded parts |
| Painting or damaging flamepaths | Flame transmission | Protect and inspect joints, use approved grease only |
| Opening an energized Ex d, Ex e, or Ex p enclosure in a gas atmosphere | Ignition | De-energize and isolate, or obtain a gas-free permit |
| Mixing IS and non-IS wiring without segregation | Loss of intrinsic safety | Keep clearances, partitions, and clear marking |
| Treating $P_o$ as $U_o I_o / 4$ for every source | Wrong power assessment for non-linear sources | Use the certificate value |
| Overlooking the tE and relay match on Ex e motors | Winding overheating before trip | Verify tE and relay curve at the starting current ratio |
| Running an Ex e motor from a drive not covered by its certificate | Unvalidated heating | Use a motor certified with that drive |
| Bypassing pressurization alarms or interlocks | Equipment energized without protection | Allow bypass only under permit with confirmed gas-free area |
| Short purge time or wrong volume | Residual flammable gas in the enclosure | Use the certified purge parameters, including duct volume |
| Not recording certificate X conditions | Use outside certified limits | Read, record, and implement every special condition |

**Conclusion**

Intrinsic safety, flameproof enclosures, increased safety, and pressurization are four distinct ways of preventing electrical equipment from igniting an explosive atmosphere. Ex i limits circuit energy and suits low-power instrumentation and fieldbus devices, including Zone 0. Ex d contains an internal explosion and suits power-capable equipment with arcing parts. Ex e removes sparks and hot spots by construction and is the usual choice for terminals, junction boxes, and certain motors and luminaires. Ex p keeps the atmosphere out of a protected volume and allows standard equipment inside, at the cost of a gas supply, a purge cycle, and monitoring. In practice, products often combine these concepts, and the selection rests on zone, gas group, temperature class, power demand, maintenance practice, and environment. Rules, limits, and test values vary with the standard edition and the certificate, so confirm them against the applicable IEC 60079 parts and the manufacturer's documentation.

**Related Topics**

- IEC 60079-10-1 hazardous area classification and release grades
- Intrinsic safety fundamentals, ignition curves, and the entity concept
- FISCO and FNICO fieldbus intrinsic safety models (IEC 60079-27)
- High-energy trunk (Ex e) with Ex i spur architecture and field barriers
- Flameproof flamepath design, reference pressure, and pressure piling
- Ex e motor protection, tE time, and variable-frequency drive certification
- Pressurization controllers, purge calculations, and analyzer shelter ventilation
- Encapsulation (Ex m), oil immersion (Ex o), powder filling (Ex q), and Ex ec
- Dust explosion protection (Ex t) and dust-tight enclosure design
- Non-electrical ignition sources and ISO 80079-36 and -37
- Cable glands, conduit seals, and entry selection in hazardous areas
- NEC Class/Division, explosionproof, purged and pressurized (NFPA 496), and non-incendive practice
- Inspection, maintenance, and repair of explosion-protected equipment (IEC 60079-17 and -19)