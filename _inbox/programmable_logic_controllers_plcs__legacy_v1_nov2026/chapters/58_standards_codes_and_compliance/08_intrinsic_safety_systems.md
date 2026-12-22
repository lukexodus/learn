## Intrinsic Safety Systems


### Overview and Scope

**Intrinsic safety (IS)** is an explosion-protection technique that limits the **electrical and thermal energy** available in a circuit, in normal operation and under specified fault conditions, to a level below what can ignite a specific hazardous atmosphere. Unlike techniques that contain an explosion (flameproof enclosures) or keep the atmosphere away from ignition sources (pressurization), IS prevents the circuit from being an ignition source at all. In IEC and ATEX marking it is designated **Ex i**, with levels of protection **ia**, **ib** and **ic**.

In PLC-based systems, intrinsic safety is the usual method for connecting **field instrumentation** (transmitters, NAMUR proximity sensors, RTDs, thermocouples, solenoid valves, and fieldbus devices) located in hazardous areas to a PLC or remote I/O located in a safe area, or in a less hazardous zone.

**Key Points**

- IS limits **voltage, current, power, stored energy (capacitance and inductance) and surface temperature**. It does not rely on an enclosure to contain an explosion.
- An IS system has three parts: **IS (field) apparatus** in the hazardous area, **associated apparatus** (barriers or isolators) that limit the energy, and the **interconnecting cable**. Safety is a property of the whole loop, not of one device.
- IS is the only protection technique that permits **live working** on field wiring in many cases, which makes commissioning and maintenance easier. Conditions apply.
- Compatibility is verified with the **entity concept** (parameter matching) or a **system certificate**, supported by cable parameter checks and correct earthing.
- IS is best suited to **low-power** devices (roughly up to a few watts). Motors, heaters and high-power loads need other protection techniques.
- Figures in this material are commonly published values. Always confirm limits against the certificates, datasheets, installed standard edition and the authority having jurisdiction. Behavior and requirements vary by product, standard edition and jurisdiction.

### Hazardous Area Fundamentals

#### Ignition Requires Three Elements

An explosion needs fuel (gas, vapor, mist or dust) in the flammable range, an oxidizer (normally air), and an **ignition source**. Hazardous-area protection techniques remove or control one of these. IS controls the ignition source.

Ignition sources in electrical circuits include:

| Source | Mechanism |
| --- | --- |
| **Inductive spark** | Interrupting a circuit with inductance $L$ releases the stored magnetic energy |
| **Capacitive spark** | Discharging a capacitor $C$ charged to voltage $U$ across a gap |
| **Resistive spark / arc** | Breaking or making a circuit that carries a current with a source voltage high enough to sustain an arc |
| **Hot surface** | A component or conductor whose temperature exceeds the ignition temperature of the atmosphere |

Stored energy is:

$$E_L = \tfrac{1}{2} L I^2 \qquad\qquad E_C = \tfrac{1}{2} C U^2$$

**Example**

An inductance of 3 mH carrying 93 mA stores:

$$E_L = \tfrac{1}{2}\times 0.003\times (0.093)^2 \approx 1.3\times10^{-5}\ \text{J} = 13\ \mu\text{J}$$

[Inference] This stored energy cannot be compared directly with a minimum ignition energy figure. Only part of the energy is delivered to the spark, and the spark's timing, electrode geometry and gas mixture matter. For that reason IEC 60079-11 uses empirical **ignition curves** and a standardized **spark test apparatus**, not a simple energy comparison.

#### Gas Groups and Minimum Ignition Energy

Gases are grouped by how easily they ignite. The group determines how strict the energy limits must be.

| Group (IEC) | Representative gas | Approx. minimum ignition energy | North American equivalent (Class I) |
| --- | --- | --- | --- |
| **IIC** | Hydrogen, acetylene | about 0.017 mJ | Groups A (acetylene) and B (hydrogen) |
| **IIB** | Ethylene | about 0.07 mJ | Group C |
| **IIA** | Propane | about 0.25 mJ | Group D |
| **I** | Methane (mining, firedamp) | about 0.28 mJ | Not applicable (mining is regulated separately) |

Group IIC apparatus is acceptable for IIB and IIA atmospheres, but the reverse is not true. [Unverified: the energy values are typical literature figures and vary with the source and test conditions.]

For combustible dusts, IEC groups are **IIIA** (combustible flyings), **IIIB** (non-conductive dust) and **IIIC** (conductive dust). In North America, Class II (Groups E, F, G) and Class III cover dusts and fibers.

#### Area Classification

| System | Frequent or continuous | Occasional in normal operation | Unlikely, short duration |
| --- | --- | --- | --- |
| IEC / ATEX, gas | **Zone 0** | **Zone 1** | **Zone 2** |
| IEC / ATEX, dust | **Zone 20** | **Zone 21** | **Zone 22** |
| North America (traditional) | **Division 1** (covers continuous and occasional) |  | **Division 2** |

Typical guidance associates Zone 0 with a flammable atmosphere present more than about 1000 hours per year, Zone 1 with roughly 10 to 1000 hours, and Zone 2 with less than about 10 hours. [Unverified: the actual classification is a documented engineering assessment per IEC 60079-10-1 and 60079-10-2 or the NEC, and the hour figures are guidance only.]

#### Equipment Protection Levels (EPL)

| Zone | Required EPL | Intrinsic safety level that satisfies it |
| --- | --- | --- |
| 0 | Ga | **Ex ia** |
| 1 | Gb | Ex ia or **Ex ib** |
| 2 | Gc | Ex ia, ib or **Ex ic** |
| 20 | Da | Ex ia (dust) |
| 21 | Db | Ex ia or ib |
| 22 | Dc | Ex ia, ib or ic |
| Mining, very high protection | Ma | Ex ia (Group I) |
| Mining, high protection | Mb | Ex ib (Group I) |

Equipment with a higher level of protection may be used where a lower level is required. An **ia** circuit can be installed in a Zone 0 area with the correct group and temperature class.

### Standards and Regulatory Framework

| Standard / Directive | Scope |
| --- | --- |
| **IEC 60079-0** | General requirements for equipment in explosive atmospheres |
| **IEC 60079-11** | Equipment protection by intrinsic safety "i" (construction and verification of IS apparatus and associated apparatus) |
| **IEC 60079-25** | Intrinsically safe electrical systems (system-level assessment) |
| **IEC 60079-14** | Design, selection and erection of electrical installations |
| **IEC 60079-17** | Inspection and maintenance of electrical installations |
| **IEC 60079-10-1 / 10-2** | Classification of gas and dust hazardous areas |
| **IEC 60079-27** | Fieldbus intrinsically safe concept (FISCO) and fieldbus non-incendive concept (FNICO) |
| **IEC TS 60079-39** | Intrinsically safe systems with electronically controlled spark duration limitation |
| **IEC 60079-47** | Two-wire intrinsically safe Ethernet concept (2-WISE), the basis for Ethernet-APL |
| **EN 60079 series** | European adoption of the IEC series |
| **ATEX Directive 2014/34/EU** | Equipment and protective systems for use in potentially explosive atmospheres (manufacturer obligations, CE marking) |
| **ATEX Directive 1999/92/EC** | Minimum requirements for improving the safety of workers (user obligations, explosion protection document) |
| **IECEx Certified Equipment Scheme** | International certification of equipment, with an IECEx Certificate of Conformity |
| **NEC Articles 500 to 506 and 504** | US classification of areas, wiring methods and intrinsically safe systems |
| **ANSI/UL 60079-11, UL 913, FM 3610** | North American IS apparatus requirements |
| **ANSI/ISA-RP12.06.01** | Recommended practice for wiring methods for hazardous (classified) locations, intrinsic safety |
| **CSA C22.2 No. 60079-11, Canadian Electrical Code Section 18** | Canadian equivalents |
| **NAMUR NE 43** | Signal levels for failure information of digital transmitters |
| **EN 60947-5-6** | NAMUR proximity sensor interface (DC two-wire sensors for hazardous areas) |

Standards are revised periodically, and the edition cited in the equipment certificate may differ from the current edition. [Unverified: check which editions and national adoptions apply to the project and the jurisdiction.]

### Levels of Protection: ia, ib and ic

The level of protection determines how many faults the circuit must tolerate while remaining non-incendive, and the **safety factor** applied to the ignition curves.

| Level | Faults counted | Safety factor on voltage and current | Typical EPL / Zone |
| --- | --- | --- | --- |
| **ia** | Normal operation, plus **any one** and **any two** countable faults | 1.5 for normal operation and one fault; 1.0 for two faults | Ga, Zone 0 |
| **ib** | Normal operation plus **any one** countable fault | 1.5 | Gb, Zone 1 |
| **ic** | **Normal operation only** (no fault counted) | 1.0 | Gc, Zone 2 |

[Unverified: exact safety factors and the treatment of specific components differ between editions of IEC 60079-11. Confirm in the edition that applies.]

Key design concepts used in IEC 60079-11 are:

- **Countable faults**: faults of components that are not "infallible", such as shorted or open-circuited semiconductors.
- **Infallible components and connections**: certain components, such as correctly rated wire-wound or film series resistors, specified transformers, and certain creepage and clearance distances, are assumed not to fail in specified ways.
- **Redundancy**: ia barriers use redundant limiting elements (commonly two or three Zener diodes in parallel), so that a single diode failure does not compromise voltage limiting.
- **Separation and insulation**: IS circuits are separated from non-IS circuits by defined distances or by insulation that must withstand a **500 V r.m.s.** test to earth.
- **Temperature**: components and wiring in the hazardous area must not exceed the allowed surface temperature for the stated temperature class.

#### Temperature Classes

| Class | Maximum surface temperature |
| --- | --- |
| T1 | 450 °C |
| T2 | 300 °C |
| T3 | 200 °C |
| T4 | 135 °C |
| T5 | 100 °C |
| T6 | 85 °C |

The apparatus temperature class is the temperature it cannot exceed at the specified ambient, and the gas ignition temperature must be above it. For simple apparatus (see below), IEC 60079-11 gives a table that relates **power dissipation and ambient temperature** to a temperature class. For example, roughly 1.3 W at 40 °C ambient corresponds to T4 for small components. [Unverified: confirm the values and surface-area conditions in the standard.]

For dust, the maximum surface temperature rule used in installation standards is:

$$T_{max} \le \min\!\left(\tfrac{2}{3}\,T_{cloud},\; T_{5\text{ mm layer}} - 75\ \text{K}\right)$$

where $T_{cloud}$ is the minimum ignition temperature of the dust cloud in °C and $T_{5\text{ mm layer}}$ is the minimum ignition temperature of a 5 mm dust layer. [Unverified: confirm the margins in the edition of IEC 60079-14 and the applicable dust standard.]

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" role="img">
<title>Intrinsically Safe Loop Architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="380" fill="#ffffff" stroke="#888888" />
<text x="390" y="28" font-family="sans-serif" font-size="18" font-weight="bold" text-anchor="middle" fill="#111111">Intrinsically Safe Loop Architecture (svg_diagram)</text>
<rect x="20" y="50" width="355" height="300" fill="#e8f5e0" stroke="#555555" />
<text x="197" y="72" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Safe Area (non-hazardous)</text>
<rect x="405" y="50" width="355" height="300" fill="#ffe9d0" stroke="#555555" />
<text x="582" y="72" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Hazardous Area (Zone 0 / 1 / 2)</text>
<line x1="390" y1="50" x2="390" y2="350" stroke="#aa0000" stroke-width="2" stroke-dasharray="8,5" />
<text x="390" y="368" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#aa0000">Hazardous area boundary</text>
<rect x="35" y="110" width="125" height="64" fill="#cfe8ff" stroke="#555555" />
<text x="97" y="137" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">PLC I/O Module</text>
<text x="97" y="156" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">AI / DI / AO / DO</text>
<rect x="215" y="110" width="140" height="64" fill="#e6d8f5" stroke="#555555" />
<text x="285" y="133" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">Barrier / Isolator</text>
<text x="285" y="150" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">associated apparatus</text>
<text x="285" y="165" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">[Ex ia Gb] IIC</text>
<line x1="160" y1="142" x2="215" y2="142" stroke="#555555" stroke-width="2" />
<rect x="215" y="235" width="140" height="44" fill="#ffffff" stroke="#555555" />
<text x="285" y="254" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">IS earth bus (Zener</text>
<text x="285" y="270" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">barriers only)</text>
<line x1="285" y1="174" x2="285" y2="235" stroke="#555555" stroke-width="2" stroke-dasharray="4,3" />
<rect x="35" y="235" width="140" height="44" fill="#ffe9b8" stroke="#555555" />
<text x="105" y="254" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">24 V DC loop supply</text>
<text x="105" y="270" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">(non-IS side)</text>
<line x1="105" y1="235" x2="105" y2="174" stroke="#555555" stroke-width="2" />
<line x1="355" y1="142" x2="440" y2="142" stroke="#1f6fbf" stroke-width="4" />
<text x="400" y="128" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1f6fbf">IS cable</text>
<rect x="440" y="110" width="150" height="64" fill="#cfe8ff" stroke="#555555" />
<text x="515" y="133" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">Transmitter</text>
<text x="515" y="150" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">Ex ia IIC T4 Ga</text>
<text x="515" y="165" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">Ui, Ii, Pi, Ci, Li</text>
<line x1="440" y1="142" x2="440" y2="142" stroke="#1f6fbf" stroke-width="4" />
<rect x="440" y="200" width="150" height="44" fill="#d8f0d0" stroke="#555555" />
<text x="515" y="219" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">NAMUR proximity</text>
<text x="515" y="235" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">sensor (Ex ia)</text>
<rect x="440" y="262" width="150" height="44" fill="#f5d8d8" stroke="#555555" />
<text x="515" y="281" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">Simple apparatus</text>
<text x="515" y="297" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">(RTD, switch)</text>
<text x="675" y="140" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">Energy limited</text>
<text x="675" y="156" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">by the barrier</text>
<text x="675" y="172" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">and the cable</text>
</svg>

```mermaid
flowchart LR
    A["PLC input or output module (safe area)"] --> B["Associated apparatus: Zener barrier or galvanic isolator"]
    B --> C["IS cable: capacitance, inductance, L/R"]
    C --> D["IS field apparatus: transmitter, valve, sensor"]
    C --> E["Simple apparatus: RTD, switch, thermocouple"]
    F["IS earth connection (Zener barriers)"] -.-> B
    G["Loop descriptive document and entity check"] -.-> B
    G -.-> C
    G -.-> D
```

#### The Three Parts of an IS Loop

| Part | Location | Role | Marking style |
| --- | --- | --- | --- |
| **Intrinsically safe apparatus** | Hazardous area | Field device certified to limit its own internal energy storage | `Ex ia IIC T4 Ga` |
| **Associated apparatus** | Normally safe area (or in a less hazardous zone with additional protection) | Limits energy into the hazardous area | `[Ex ia Ga] IIC` (square brackets) |
| **Simple apparatus** | Hazardous area | Passive or low-energy devices that need no certification but must meet limits | None required (some carry marking) |

The **square brackets** around the protection marking show that the apparatus is *associated*: it must be located outside the hazardous area (or protected by another technique) but has terminals that connect into it.

#### Simple Apparatus

Under IEC 60079-11 (and equivalent definitions in North American codes), a device can be treated as **simple apparatus** without a certificate if it does not generate or store more than the following, and complies with the temperature class requirement:

| Limit | Value |
| --- | --- |
| Voltage | 1.5 V |
| Current | 100 mA |
| Power | 25 mW |
| Stored energy | not more than 20 μJ |

Typical examples are passive switches, junction boxes, resistors, and thermocouples or RTDs with a very low-power circuit. Simple apparatus must still be assessed for temperature classification and for creepage and clearance distances, and it must be installed on a certified associated apparatus. [Unverified: the allowed list and conditions differ slightly between IEC and NEC definitions.]

### Associated Apparatus: Barriers and Isolators

#### Zener Barriers

A **Zener barrier** (shunt-diode safety barrier) limits voltage with diodes and current with a resistor. It is a passive device connected to a dedicated safety earth.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<title>Zener Barrier Internal Circuit (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" stroke="#888888" />
<text x="380" y="28" font-family="sans-serif" font-size="18" font-weight="bold" text-anchor="middle" fill="#111111">Zener Barrier Internal Circuit (svg_diagram)</text>
<text x="70" y="62" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">Safe side</text>
<text x="620" y="62" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">Hazardous side</text>
<line x1="500" y1="70" x2="500" y2="300" stroke="#aa0000" stroke-width="2" stroke-dasharray="7,5" />
<text x="500" y="318" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#aa0000">Barrier terminals (energy-limited side to the right)</text>
<circle cx="60" cy="120" r="5" fill="#111111" />
<circle cx="60" cy="240" r="5" fill="#111111" />
<line x1="60" y1="120" x2="110" y2="120" stroke="#111111" stroke-width="2" />
<rect x="110" y="105" width="70" height="30" fill="#ffe9b8" stroke="#555555" />
<text x="145" y="125" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">Fuse</text>
<line x1="180" y1="120" x2="340" y2="120" stroke="#111111" stroke-width="2" />
<line x1="230" y1="120" x2="230" y2="160" stroke="#111111" stroke-width="2" />
<rect x="210" y="160" width="40" height="40" fill="#cfe8ff" stroke="#555555" />
<text x="230" y="185" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">Z1</text>
<line x1="230" y1="200" x2="230" y2="240" stroke="#111111" stroke-width="2" />
<line x1="290" y1="120" x2="290" y2="160" stroke="#111111" stroke-width="2" />
<rect x="270" y="160" width="40" height="40" fill="#cfe8ff" stroke="#555555" />
<text x="290" y="185" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">Z2</text>
<line x1="290" y1="200" x2="290" y2="240" stroke="#111111" stroke-width="2" />
<circle cx="230" cy="120" r="3" fill="#111111" />
<circle cx="290" cy="120" r="3" fill="#111111" />
<circle cx="230" cy="240" r="3" fill="#111111" />
<circle cx="290" cy="240" r="3" fill="#111111" />
<rect x="340" y="105" width="90" height="30" fill="#d8f0d0" stroke="#555555" />
<text x="385" y="125" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">Resistor R</text>
<line x1="430" y1="120" x2="580" y2="120" stroke="#111111" stroke-width="2" />
<circle cx="580" cy="120" r="5" fill="#111111" />
<line x1="60" y1="240" x2="580" y2="240" stroke="#111111" stroke-width="2" />
<circle cx="580" cy="240" r="5" fill="#111111" />
<line x1="150" y1="240" x2="150" y2="280" stroke="#111111" stroke-width="2" />
<line x1="130" y1="280" x2="170" y2="280" stroke="#111111" stroke-width="2" />
<line x1="137" y1="288" x2="163" y2="288" stroke="#111111" stroke-width="2" />
<line x1="144" y1="296" x2="156" y2="296" stroke="#111111" stroke-width="2" />
<text x="190" y="286" font-family="sans-serif" font-size="11" fill="#111111">Safety earth connection</text>
<text x="145" y="92" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">Protects Zeners</text>
<text x="260" y="148" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">Zeners limit Uo</text>
<text x="385" y="92" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111111">Limits Io = Uo / R</text>
</svg>

Operation:

1. Normal signal levels (below the Zener breakdown) pass through the series resistor and fuse with small voltage drop.
2. If a fault pushes the safe-side voltage above the Zener voltage, the Zener diodes conduct and clamp the hazardous-side voltage to about $U_o$.
3. The resulting fault current flows through the **fuse** and into the safety earth, and the fuse opens if the fault persists. The barrier must then be replaced.
4. The series resistor limits the short-circuit current available to the hazardous side:

$$I_o = \frac{U_o}{R} \qquad\qquad P_o = \frac{U_o \, I_o}{4}$$

The expression for $P_o$ assumes a **linear (resistive)** output characteristic. Other characteristics (trapezoidal or rectangular) use different factors.

**Example**

A typical positive 28 V, 300 Ω barrier has:

$$I_o = \frac{28\ \text{V}}{300\ \Omega} \approx 93\ \text{mA} \qquad P_o = \frac{28 \times 0.093}{4} \approx 0.65\ \text{W}$$

These are illustrative values. Real barriers add the fuse resistance and show tolerances, so the datasheet and certificate values apply.

Zener barrier characteristics:

- Needs a **high-integrity safety earth** (the Zener diodes shunt fault energy there). A commonly specified limit is **1 Ω or less** to the plant equipotential bonding system, and a dedicated insulated conductor of adequate cross-section (commonly at least 4 mm² Cu). [Unverified: confirm the exact requirement in the standard and the barrier manual.]
- **No galvanic isolation**: the loop is referenced to earth, so ground loops and grounded field devices (for example grounded thermocouples) can cause measurement errors.
- Low cost and low signal distortion, with a significant voltage drop (the series resistance, often 300 Ω class) that must be included in the loop budget.
- Limited to devices with simple interfaces: 4 to 20 mA transmitters, switches, simple sensors and some solenoid valves.

#### Galvanic Isolators (Isolated Barriers)

A **galvanic isolator** provides electrical isolation between the safe side and the hazardous side using transformers, optocouplers or other isolation, plus electronic energy limiting on the hazardous side. It needs a power supply but does not need an IS earth.

| Aspect | Zener barrier | Galvanic isolator |
| --- | --- | --- |
| Isolation | None (earth-referenced) | Yes (typically 250 V r.m.s. working voltage, $U_m$ = 250 V) |
| Safety earth | Required (high integrity) | Not required for IS function |
| Power | Passive (loop powered) | Needs 24 V DC or other supply |
| Loop voltage available to field | Lower (series resistance) | Higher (can regenerate loop power) |
| Signal handling | Simple signals | HART pass-through, bidirectional, 2-wire and 3-wire, frequency, RTD, thermocouple |
| Typical channel density | Moderate | Higher on rail-mounted multi-channel modules |
| Line fault detection | Limited | Often available (wire break, short circuit) |
| Cost | Lower per channel | Higher per channel |
| Typical use | Small installations, simple loops | Large systems, remote I/O, fieldbus segments, SIL loops |

[Unverified: individual products vary in $U_m$, isolation values and safety certification.]

Safety-instrumented-function (SIF) loops often use isolators certified to **IEC 61508** for the required SIL, with safety manual data such as PFD and failure rates. Certification applies per product, and the overall function must be validated by the integrator.

#### Typical Interface Types

| Interface | Typical signal | Comment |
| --- | --- | --- |
| **Analog input, 2-wire transmitter** | 4 to 20 mA loop-powered | Barrier or isolator supplies loop power; HART may pass through |
| **Analog output** | 4 to 20 mA to I/P converter or positioner | Isolator drives the field device |
| **Digital input, NAMUR** | Proximity sensor per EN 60947-5-6 | Current-based detection, with line fault detection |
| **Digital input, mechanical contact** | Switch with resistor network | Resistors added for line fault detection |
| **Digital output** | Solenoid valve, LED, alarm | Low-power coil rated for IS circuits |
| **Temperature** | RTD (2, 3 or 4 wire) or thermocouple | Converters or multiplexers |
| **Fieldbus** | PROFIBUS PA, FOUNDATION Fieldbus, Ethernet-APL, RS-485-IS | Covered below |

**NAMUR sensor characteristics (typical):**

| Quantity | Typical value |
| --- | --- |
| Supply | 8.2 V nominal, source resistance about 1 kΩ |
| Current for "off" | about 1.2 mA or less |
| Current for "on" | about 2.1 mA or more |
| Wire break | below roughly 0.1 to 0.35 mA (device dependent) |
| Short circuit | above roughly 6 mA (device dependent) |

[Unverified: thresholds and line fault limits are defined by EN 60947-5-6 and by the specific isolator, so check the datasheet.]

**NAMUR NE 43** defines the valid measurement range of a 4 to 20 mA signal as about **3.8 to 20.5 mA**, with failure signalling at or below **3.6 mA** or at or above **21 mA**. A PLC analog input should be scaled so that a wire break or device fault is recognized rather than interpreted as a valid value.

### The Entity Concept and Loop Verification

#### Parameters

Every associated apparatus and every IS apparatus carries a set of **entity parameters** on its certificate and nameplate.

| Symbol | Meaning | Belongs to |
| --- | --- | --- |
| $U_o$ (or $V_{oc}$, $V_t$) | Maximum output voltage | Associated apparatus |
| $I_o$ (or $I_{sc}$, $I_t$) | Maximum output current | Associated apparatus |
| $P_o$ | Maximum output power | Associated apparatus |
| $C_o$ (or $C_a$) | Maximum external capacitance allowed | Associated apparatus |
| $L_o$ (or $L_a$) | Maximum external inductance allowed | Associated apparatus |
| $L_o/R_o$ | Maximum external inductance-to-resistance ratio | Associated apparatus |
| $U_m$ | Maximum voltage that may be applied to the non-IS terminals | Associated apparatus |
| $U_i$ (or $V_{max}$) | Maximum input voltage the IS apparatus can safely receive | IS apparatus |
| $I_i$ (or $I_{max}$) | Maximum input current | IS apparatus |
| $P_i$ | Maximum input power | IS apparatus |
| $C_i$ | Internal equivalent capacitance | IS apparatus |
| $L_i$ | Internal equivalent inductance | IS apparatus |

#### Matching Rules

A loop is acceptable when the associated apparatus output limits are no more than the IS apparatus input limits, and the energy storage of the field side does not exceed what the associated apparatus can tolerate:

$$U_o \le U_i \qquad I_o \le I_i \qquad P_o \le P_i$$



$$C_o \ge \sum C_i + C_{cable} \qquad L_o \ge \sum L_i + L_{cable}$$

where cable capacitance and inductance are $C_{cable} = c' \cdot \ell$ and $L_{cable} = l' \cdot \ell$ for per-metre values $c'$ and $l'$ and cable length $\ell$. As an alternative to the inductance sum, the cable's inductance-to-resistance ratio can be compared with the permitted $L_o/R_o$:

$$\frac{l'}{r'} \le \frac{L_o}{R_o}$$

where $r'$ is the cable's resistance per metre.

**Additional rules (verify in the applicable edition):**

- **Reduced capacitance when inductance is significant**: when the total $L_i$ of the field apparatus exceeds about **1 percent** of the associated apparatus $L_o$, the permitted $C_o$ is commonly reduced to **50 percent** for the check. [Unverified: this derating appears in installation and system standards and is applied to certain gas groups and certificates. Confirm the exact rule for the standard edition and the certificate.]
- **Several devices in one circuit**: more than one active IS device in a loop requires a careful system assessment, because voltages and currents may add and the power limit changes. This falls under IEC 60079-25 and the certificate's conditions.
- **Gas group**: the associated apparatus parameters ($C_o$, $L_o$) are published per gas group, and the stricter group for the application applies.

**Example**

A 4 to 20 mA transmitter in a Zone 1 area (IIC) is connected through a 200 m cable to an Ex ia IIC 28 V, 300 Ω barrier (illustrative values).

| Parameter | Associated apparatus (barrier) | IS apparatus (transmitter) | Cable (200 m) |
| --- | --- | --- | --- |
| Voltage | $U_o$ = 28 V | $U_i$ = 30 V |  |
| Current | $I_o$ = 93 mA | $I_i$ = 100 mA |  |
| Power | $P_o$ = 0.65 W | $P_i$ = 0.75 W |  |
| Capacitance | $C_o$ = 83 nF | $C_i$ = 10 nF | 100 pF/m → 20 nF |
| Inductance | $L_o$ = 3 mH | $L_i$ = 100 μH | 0.8 μH/m → 160 μH |

Checks:

- $U_o = 28\ \text{V} \le U_i = 30\ \text{V}$: pass
- $I_o = 93\ \text{mA} \le I_i = 100\ \text{mA}$: pass
- $P_o = 0.65\ \text{W} \le P_i = 0.75\ \text{W}$: pass
- Total capacitance: $10 + 20 = 30\ \text{nF}$. Because $L_i = 100\ \mu\text{H}$ exceeds 1 percent of $L_o$ (30 μH), the permitted capacitance is derated to $0.5 \times 83 = 41.5\ \text{nF}$: $30 \le 41.5$ pass
- Total inductance: $100 + 160 = 260\ \mu\text{H} \le 3000\ \mu\text{H}$: pass

The loop passes the entity check.

#### Loop Voltage Budget

An IS loop must also function electrically. With supply voltage $U_s$, loop current $I$ at 20 mA (worst case 21 to 22 mA when failure current is considered), barrier resistance $R_b$, cable resistance $R_c$ and input sense resistor $R_s$, the voltage at the transmitter terminals is:

$$U_{tx} = U_s - I\,(R_b + R_c + R_s)$$

**Example**

For $U_s = 24$ V, $R_b = 300\ \Omega$, $R_c = 4.8\ \Omega$ (200 m of 1.5 mm² two-conductor cable), $R_s = 250\ \Omega$ and $I = 20$ mA:

$$U_{tx} = 24 - 0.020\,(300 + 4.8 + 250) \approx 12.9\ \text{V}$$

If the transmitter minimum operating voltage is 12 V, only a small margin remains. A galvanic isolator, a lower-resistance barrier or a higher loop supply (within the barrier's rated working voltage) improves the margin. [Inference: real products specify their own minimum terminal voltage and loop supply limits, so check each datasheet.]

#### Python Entity Parameter Checker

This vendor-neutral sketch checks a single-device loop. Multi-device loops and certificate-specific conditions need a full system assessment.

```python
from dataclasses import dataclass


@dataclass
class Associated:           # barrier or isolator output parameters
    uo: float               # V
    io: float               # A
    po: float               # W
    co: float               # F
    lo: float               # H


@dataclass
class FieldDevice:          # IS apparatus input parameters
    ui: float
    ii: float
    pi: float
    ci: float               # F
    li: float               # H


def check_entity(src, dev, c_per_m, l_per_m, length_m):
    cc = c_per_m * length_m
    lc = l_per_m * length_m
    # Derate permitted Co to 50 % when the device Li exceeds 1 % of Lo
    # (rule varies by standard edition; confirm before use)
    co_limit = src.co * (0.5 if dev.li > 0.01 * src.lo else 1.0)
    rows = [
        ("Uo <= Ui",    src.uo,            dev.ui,           "V",  src.uo <= dev.ui),
        ("Io <= Ii",    src.io * 1e3,      dev.ii * 1e3,     "mA", src.io <= dev.ii),
        ("Po <= Pi",    src.po,            dev.pi,           "W",  src.po <= dev.pi),
        ("Ci+Cc <= Co", (dev.ci + cc) * 1e9, co_limit * 1e9, "nF", dev.ci + cc <= co_limit),
        ("Li+Lc <= Lo", (dev.li + lc) * 1e6, src.lo * 1e6,   "uH", dev.li + lc <= src.lo),
    ]
    return rows


def loop_voltage(us, i_a, r_barrier, r_cable, r_sense):
    return us - i_a * (r_barrier + r_cable + r_sense)


barrier = Associated(uo=28.0, io=0.093, po=0.65, co=83e-9, lo=3e-3)
txmtr = FieldDevice(ui=30.0, ii=0.100, pi=0.75, ci=10e-9, li=100e-6)

rows = check_entity(barrier, txmtr, c_per_m=100e-12, l_per_m=0.8e-6, length_m=200)
for name, value, limit, unit, ok in rows:
    print(f"{name:<12} {value:>8.2f} {unit:<2}  limit {limit:>8.2f}  {'PASS' if ok else 'FAIL'}")

print("Loop OK:", all(r[4] for r in rows))
print(f"Voltage at transmitter: {loop_voltage(24.0, 0.020, 300, 4.8, 250):.2f} V")
```

**Output**

Illustrative output for the example values above:



```
Uo <= Ui        28.00 V   limit    30.00  PASS
Io <= Ii        93.00 mA  limit   100.00  PASS
Po <= Pi         0.65 W   limit     0.75  PASS
Ci+Cc <= Co     30.00 nF  limit    41.50  PASS
Li+Lc <= Lo    260.00 uH  limit  3000.00  PASS
Loop OK: True
Voltage at transmitter: 12.90 V
```

#### Documentation: Loop Descriptive Document and Control Drawing

The result of the verification is recorded in an **intrinsically safe system documentation set**, typically a loop diagram or **control drawing** (a "descriptive system document" in IEC 60079-25 terms). It lists:

- Each associated and IS apparatus with its certificate number, protection level, group and temperature class
- Entity parameters and the comparison calculations
- Cable type, maximum length and per-metre $C$, $L$ (or $L/R$)
- Earthing requirements, and the location of each item relative to the hazardous area boundary
- Any special conditions of use from the certificates

Any later change (for example a different transmitter, a longer cable, or an added device) requires a new verification and an updated document.

### Installation Requirements

#### Cabling and Wiring

| Topic | Requirement or practice |
| --- | --- |
| **Identification** | IS cables and enclosures are commonly marked light blue (a widely used convention). Labelling and terminal identification are required. |
| **Separation from non-IS circuits** | IS and non-IS wiring in cable trays, ducts and enclosures must be kept apart. A common figure is at least 50 mm between bare terminals or conductors of IS and non-IS circuits, or a rigid insulating or earthed metal partition. [Unverified: confirm the distances in the installed standard edition.] |
| **Separation between IS circuits** | Distances (commonly around 6 mm between terminals of different IS circuits) or partitions apply. Different IS circuits in one multicore cable need the right cable construction for the protection level. [Unverified: see standard.] |
| **Cable parameters** | $C'$, $L'$ and $R'$ per metre are taken from the cable manufacturer's data or from typical default values. Cable capacitance in IS instrumentation cable is often around 100 to 200 pF/m. |
| **Screens** | Earthing of cable screens is usually at the safe-area end only (to avoid circulating currents), unless the system documentation says otherwise. |
| **Multicore cables** | The permitted mixing of ia circuits in one multicore cable depends on the cable type and the insulation and screen design. |
| **Terminals** | IS terminals need sufficient creepage and clearance to non-IS terminals and to earth, and are often coloured blue. |
| **Enclosures** | Enclosures in the hazardous area containing only IS circuits and simple apparatus may need only an ingress protection rating (commonly IP20 minimum for gas, with dust requiring IP5X or IP6X) unless other techniques apply. [Unverified: check IEC 60079-14 and the certificate.] |

#### Earthing and Bonding

- **Zener barriers** require a dedicated, low-resistance, insulated IS earth connection to the plant equipotential bonding system. The earth connection should be tested at commissioning and during periodic inspection.
- **Galvanic isolators** do not need an IS earth for their safety function.
- IS apparatus in the hazardous area may be earthed or floating, as stated on its certificate. Equipotential bonding along the cable route is important for avoiding potential differences that could produce a spark.
- **Surge protection**: surge protective devices (SPDs) in IS circuits must be certified for use in IS loops, and their capacitance and inductance included in the entity check. The IS circuit's insulation to earth must withstand a **500 V r.m.s.** test. If a surge protector breaks down below that voltage, the circuit is treated as earthed at that point, which requires equipotential bonding along the cable. [Unverified: confirm the requirement for the specific SPD and standard edition.]

#### Common Installation Mistakes

- Running IS and non-IS conductors in the same duct without segregation
- Adding a device, longer cable, or SPD without recalculating the entity parameters
- Poor or shared earthing for Zener barriers (high resistance, or earth shared with noisy power earth)
- Using a non-certified instrument or multimeter on an energized IS circuit in the hazardous area
- Mixing up associated apparatus (square-bracket marking) with IS apparatus, or installing associated apparatus inside the hazardous area without additional protection
- Selecting a barrier for the wrong gas group (a IIB barrier on an IIC hazard)
- Ignoring the temperature class or the ambient temperature range on the nameplate

### Equipment Marking and Certification

#### Decoding an Ex Marking

An ATEX marking for field apparatus might read:



```
CE 0344   II 1 G   Ex ia IIC T4 Ga
```

| Element | Meaning |
| --- | --- |
| `CE` and number | CE marking, with the notified body number for quality assurance |
| `II` | Equipment group II (surface industries; group I is mining) |
| `1` | Equipment category 1 (very high protection, for Zone 0) |
| `G` | Gas atmospheres (D for dust) |
| `Ex` | Explosion-protected equipment |
| `ia` | Intrinsic safety, level of protection ia |
| `IIC` | Gas group (suitable for IIC, IIB and IIA) |
| `T4` | Temperature class, maximum surface temperature 135 °C |
| `Ga` | Equipment protection level for Zone 0 |

Associated apparatus is marked in brackets, for example `[Ex ia Ga] IIC` or `[Ex ia IIIC Da]`. A dust example is `Ex ia IIIC T85°C Da`.

North American apparatus may show a combined marking such as `Class I, Division 1, Groups A, B, C, D` and `Class I, Zone 0, AEx ia IIC T4`. Equipment approved for Division 1 under an entity approach is also acceptable in Division 2 (for that class and group).

#### Certificates and Conditions

- IEC/ATEX certificates carry an **"X"** suffix when special conditions for safe use apply. These must be read and followed.
- Certification scheme examples: **IECEx**, **ATEX (EU-type examination)**, UKCA (Great Britain), UL, FM, CSA, and national schemes. [Unverified: acceptance of one scheme's certificate in another jurisdiction varies.]
- Marking and documentation must match the actual installed device. A replaced or substituted device must be certified for the area, group and temperature class.

### Intrinsic Safety in Fieldbus and Industrial Networks

#### FISCO and FNICO

The **Fieldbus Intrinsically Safe Concept (FISCO)**, standardized in IEC 60079-27, simplifies IS verification for two-wire fieldbus segments (PROFIBUS PA and FOUNDATION Fieldbus H1, both 31.25 kbit/s). Instead of calculating $C$ and $L$ for each device, the system is checked against defined limits for the power supply, cable and devices.

Typical FISCO rules (summary):

| Item | Typical limit (IIC) |
| --- | --- |
| Power supply output voltage $U_o$ | up to about 17.5 V (a trapezoidal characteristic) |
| Power supply output power | about 1.8 W for IIC, higher for IIB |
| Device input rating | $U_i \ge 17.5$ V, $I_i \ge$ about 380 mA, $P_i \ge$ about 5.32 W |
| Device internal parameters | $C_i \le 5$ nF, $L_i \le 10$ μH |
| Cable total length (trunk plus spurs) | up to about 1000 m (IIC) |
| Spur length | up to about 60 m |
| Cable loop resistance | about 15 to 150 Ω/km |
| Cable inductance | about 0.4 to 1 mH/km |
| Cable capacitance | about 45 to 200 nF/km |
| Terminators | two, one at each trunk end (typically 90 to 100 Ω with up to 2.2 μF) |

[Unverified: these limits are summarized from typical FISCO documentation and differ by gas group and edition. Use IEC 60079-27 and the manufacturer's segment calculation tool for design.]

The number of devices per segment is limited by the available supply current:

$$N \le \frac{I_{supply} - I_{margin}}{I_{device}}$$

where $I_{device}$ is the quiescent current drawn per device (commonly around 10 to 20 mA) and $I_{margin}$ covers the fault-disconnection allowance. The **FNICO** concept applies a similar approach to Zone 2 / Division 2 segments with higher power.

**High-power trunk** designs combine a non-IS (for example Ex e or Ex nA / Ex ic) trunk with **field barriers** (spur modules) that provide IS spurs to individual field devices, giving more power and more devices per segment. Hardware, certification and wiring rules depend on the manufacturer.

#### Other IS Networks and Interfaces

| Network | IS approach |
| --- | --- |
| **PROFIBUS PA / FOUNDATION Fieldbus H1** | FISCO or entity concept, with IS segment couplers or power supplies |
| **PROFIBUS DP** | **RS-485-IS** specification with IS-rated couplers, in IIC with specific voltage and current limits |
| **Ethernet-APL** | **10BASE-T1L** (single-pair Ethernet, 10 Mbit/s, up to about 1000 m) with power and data on one pair, intrinsically safe per **2-WISE** (IEC 60079-47). Port profiles define power levels and the explosion-protection group. [Unverified: port class and power values should be confirmed in the APL specification.] |
| **HART** | Passes through most analog IS isolators and barriers (4 to 20 mA with a superimposed digital signal). Isolators must be HART-transparent and the loop resistance must allow HART communication |
| **Remote I/O in the hazardous area** | IS remote I/O stations (installed in Zone 1 or Zone 2) provide Ex ia/ib field circuits, with the PLC network connection through Ex e, Ex ib or Ex ic interfaces |

Many remote I/O systems combine several protection techniques, for example an Ex e enclosure with Ex ia field circuits and an Ex ib bus connection. Each technique's rules apply to its part of the system.

### PLC Integration

#### Typical Architectures

| Architecture | Description |
| --- | --- |
| **Barrier or isolator rail in the control room** | Conventional I/O modules in the PLC cabinet connect through barriers or isolator modules to long field cables running into the hazardous area |
| **Isolator-integrated I/O** | I/O modules with built-in Ex ia outputs and inputs (no separate isolators), often via system cables to the PLC backplane |
| **Remote I/O in the field** | IS remote I/O stations in Zone 1 or Zone 2 connect to the PLC through a fieldbus or industrial Ethernet network, reducing cabling |
| **Fieldbus segment** | PROFIBUS PA, FOUNDATION Fieldbus or Ethernet-APL segments with IS power supplies and field devices |

#### Scaling and Diagnostics in the PLC

For 4 to 20 mA inputs, the engineering value is calculated from the loop current. With the NAMUR NE 43 valid range of 3.8 to 20.5 mA, a typical linear scaling is:

$$PV = PV_{min} + \frac{I - 4\ \text{mA}}{16\ \text{mA}}\,(PV_{max} - PV_{min})$$

and any current below about 3.6 mA or above about 21 mA is treated as a **loop failure** rather than a measurement.

**Example**

A vendor-neutral Structured Text sketch for a 4 to 20 mA input through an isolator. `AI_mA` is the current in mA derived from the analog input module.



```
(* Loop health and scaling for an IS 4-20 mA transmitter *)
Loop_Fault := (AI_mA < 3.6) OR (AI_mA > 21.0);

IF NOT Loop_Fault THEN
    PV := PV_Min + ((AI_mA - 4.0) / 16.0) * (PV_Max - PV_Min);
    PV_Valid := TRUE;
ELSE
    PV_Valid := FALSE;            (* hold last good value or apply fail-safe in the application *)
END_IF;

(* Delay alarm to avoid nuisance trips during start-up *)
FaultTimer(IN := Loop_Fault, PT := T#500ms);
Alarm_LoopFault := FaultTimer.Q;
```

For NAMUR digital inputs, the isolator typically provides **separate outputs for the switching state and the line fault** (wire break or short circuit), and the PLC should evaluate both. A "safe" value of an input must be defined for a line fault condition.

For safety loops, the field device, isolator and logic solver must be assessed together as a safety instrumented function. IS compatibility does not by itself provide functional safety. IS prevents ignition, while a SIL rating addresses the reliability of a safety function.

### Design and Selection Workflow

```mermaid
flowchart TD
    A["Obtain area classification: zone or division, gas or dust group, temperature class"] --> B["Select field devices certified Ex ia or ib with matching group and T class"]
    B --> C["Select associated apparatus: Zener barrier or galvanic isolator"]
    C --> D{"Entity parameters match? Uo, Io, Po vs Ui, Ii, Pi"}
    D -- No --> E["Choose different barrier or device, or use a system certificate"]
    E --> C
    D -- Yes --> F["Calculate cable Cc and Lc, check Co and Lo, apply derating rules"]
    F --> G{"Cable and energy storage OK?"}
    G -- No --> H["Shorten cable, change cable type or select a higher-capacity barrier"]
    H --> F
    G -- Yes --> I["Check loop voltage budget and signal compatibility"]
    I --> J["Specify earthing, segregation, labelling and SPDs"]
    J --> K["Issue loop descriptive document or control drawing"]
    K --> L["Install, then initial inspection and test"]
    L --> M["Periodic inspection and management of change"]
```

**Selection checklist**

1. Confirm zone or division, gas or dust group, and ambient temperature range with the classification drawing.
2. Select field devices with the required level of protection (ia for Zone 0 and often for dust, ib or ia for Zone 1).
3. Check that the temperature class T of every device is acceptable for the process gas ignition temperature.
4. Select associated apparatus with matching signal type, protection level, group, $U_m$ and (for SIL loops) safety certification.
5. Calculate the entity parameters and the cable limits, and record them.
6. Plan the earthing (for Zener barriers), segregation, enclosure and labelling.
7. Prepare the documentation, then plan the initial and periodic inspections.

### Comparison with Other Protection Techniques

| Technique | Designation | Principle | Typical use | Notes for PLC systems |
| --- | --- | --- | --- | --- |
| **Intrinsic safety** | Ex i (ia, ib, ic) | Limits energy below ignition level | Instrumentation, sensors, low-power I/O | Live working often possible, low weight enclosures |
| **Flameproof enclosure** | Ex d | Contains an internal explosion and cools escaping gases | Motors, switchgear, junction boxes | Heavy, opening requires power isolation |
| **Increased safety** | Ex e | Avoids arcs, sparks and hot surfaces in normal operation | Terminal boxes, lighting, motors | Often used for IS junction boxes and bus couplers |
| **Pressurization** | Ex p | Keeps an overpressure of protective gas inside | Large control panels, analyzers | Needs purge system and monitoring |
| **Encapsulation** | Ex m | Embeds ignition sources in compound | Small electronic components, sensors | Common in sensors and solenoid coils |
| **Type of protection n** | Ex nA, nC, nR | Reduced requirements for Zone 2 | Zone 2 equipment | Often replaced or aligned with Ex ec / Ex ic |
| **Non-incendive (North America)** | NI | Not capable of ignition in normal operation | Division 2 field wiring | Related to Ex ic |
| **Oil immersion** | Ex o | Immerses ignition sources in oil | Transformers, switchgear | Rare in PLC systems |
| **Powder filling** | Ex q | Surrounds components with powder | Capacitors, small devices | Rare in PLC systems |

IS is generally the most flexible technique for instrumentation signals. It is not suitable for high-power loads, so a typical plant uses several techniques together.

### Inspection, Maintenance and Live Working

IEC 60079-17 defines **initial, periodic and sample (continuous supervision)** inspection grades, and **visual, close and detailed** inspection types. IS circuits generally need fewer checks than other techniques, but the documentation and earthing checks are essential.

| Check | Initial | Periodic |
| --- | --- | --- |
| Equipment certified and marked for the area, group, T class | Yes | Yes |
| Equipment matches loop documentation | Yes | Yes (when changes suspected) |
| Cable type, length and parameters match the documentation | Yes | Visual sampling |
| IS and non-IS segregation, labelling and terminal condition | Yes | Yes |
| Safety earth connection (Zener barriers) integrity and resistance | Yes (measure) | Yes (measure periodically) |
| No unauthorized modifications or substitutions | Yes | Yes |
| Enclosure condition, seals and ingress protection | Yes | Yes |
| Barrier and isolator marking legible, no damage | Yes | Yes |
| Equipotential bonding along cable route and SPDs | Yes | Sample |

**Live working on IS circuits.** One of the advantages of IS is that **measurement and adjustment on an energized IS circuit** may be allowed in hazardous areas, provided:

- The test or calibration equipment is **itself certified for IS use** (for example, certified loop calibrators, HART communicators, and portable devices) and its parameters are compatible with the circuit
- The work does not change the IS circuit structure in a way that adds energy
- The company's permit-to-work system and local rules allow it

Standard multimeters, laptops and clamp meters generally are not certified for use inside a hazardous area. Local regulations, permit systems and the authority having jurisdiction decide what is allowed. [Unverified: conditions differ by country and site policy.]

**Management of change.** Any modification (device replacement, added cable, additional device, changing a barrier type, or replacing a surge protector) requires re-verification and an updated descriptive document. Competent persons with training in explosion protection should perform design, inspection and maintenance work, as required by the installed standards.

### Troubleshooting

#### Common Faults

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| 4 to 20 mA signal reads low (below 3.6 mA) or zero | Wire break, blown barrier fuse, device fault, power supply failure | Measure loop supply, check barrier and fuse continuity (power off, using a certified method in the hazardous area), check terminals |
| 4 to 20 mA signal reads high (above 21 mA) | Short circuit in field wiring, device failure condition | Disconnect field cable at the barrier, test cable insulation, check transmitter failure mode |
| Transmitter does not power up or works only intermittently | Insufficient loop voltage (budget exceeded), high cable resistance, poor connection | Calculate and measure voltage at terminals, check barrier type and supply voltage |
| Barrier fuse blown | Overvoltage on the non-IS side (supply miswired, voltage above the barrier rating), surge, earth fault | Check supply voltage and wiring, inspect the earth connection, replace the barrier (fuse is usually not replaceable) |
| Noisy or drifting analog readings | Ground loop through a Zener barrier earth, grounded sensor, poor screen earthing | Check the IS earth and screen arrangement, consider isolators |
| HART communication fails | Isolator or barrier not HART-transparent, loop resistance too low or too high, cable capacitance too high | Check product specification, measure loop resistance, reduce cable capacitance |
| NAMUR input shows constant line fault | Open or shorted cable, wrong sensor type, wrong isolator type | Measure sensor current, check wiring and the isolator's line fault configuration |
| Fieldbus segment communication errors | Wrong termination, cable out of specification, too many devices, exceeded segment current | Check terminators, trunk and spur lengths, supply current budget |
| Entity check fails after a device change | New device has different $C_i$, $L_i$, or group | Re-run the entity calculation, consult certificates |
| Earth resistance for Zener barriers exceeds the limit | Loose or corroded connection, incorrect conductor, shared earth | Re-terminate and measure with a suitable earth test method |

#### Troubleshooting Safety Rules

- Treat the hazardous area as live. Obtain a permit and use certified equipment or de-classify the area as the site procedure requires.
- Do not bypass or substitute barriers, and do not replace a certified component with a non-certified one.
- Record measurements and findings, and update the documentation after repairs.
- Behavior and fault indications vary by product and firmware.

### Related Concepts

- **Associated apparatus in Zone 2 or Division 2**: a barrier or isolator can be mounted in a Zone 2 enclosure (for example, an Ex ec or Ex nA enclosure) where the certificate allows it, and then connected to IS devices in Zone 1 or Zone 0.
- **Electronically controlled spark duration limitation (DART-type approaches)** and related concepts in IEC TS 60079-39 allow higher power IS-type circuits by detecting and terminating arcs. [Unverified: availability and acceptance vary by region and product.]
- **Earlier markings**: Ex nL (older Zone 2 energy-limited marking) is replaced by **Ex ic** in current IEC practice. Older certified equipment may carry earlier designations and edition-specific conditions.

**Conclusion**

Intrinsic safety makes electrical circuits incapable of igniting a specific explosive atmosphere by limiting voltage, current, power, stored energy and surface temperature. A complete IS system is verified as a whole: certified field apparatus, certified associated apparatus (Zener barriers or galvanic isolators), and a cable whose capacitance and inductance are within the permitted limits. The entity concept, FISCO/FNICO, 2-WISE and system certificates provide structured ways to verify compatibility. Reliable and compliant installations depend on the correct area classification and gas group, the right level of protection (ia, ib or ic), documented parameter matching, correct earthing for Zener barriers, segregation from non-IS wiring, certified test equipment, controlled changes and periodic inspection. In PLC systems, careful signal scaling and diagnostics (NAMUR NE 43 limits, line fault detection) turn the IS interface into a monitored part of the control system. Certification, local regulations and the authority having jurisdiction determine the final requirements for each project.

**Related Topics**

- Hazardous area classification: IEC 60079-10-1 and 10-2, NEC Articles 500 to 506
- Explosion protection techniques: Ex d, Ex e, Ex p, Ex m and Ex n selection for PLC panels
- Ignition curves and spark test apparatus: how IEC 60079-11 limits are derived
- FISCO, FNICO and high-power trunk fieldbus design for PROFIBUS PA and FOUNDATION Fieldbus
- Ethernet-APL and 2-WISE: single-pair Ethernet in hazardous areas
- Remote I/O in Zone 1 and Zone 2: system architecture and certification
- Functional safety (IEC 61508 and IEC 61511) for SIF loops using IS isolators
- HART and IS: pass-through, communicators and loop resistance
- Surge protection and equipotential bonding in IS installations
- Documentation and management of change for hazardous-area installations
- Inspection and maintenance of hazardous-area installations: IEC 60079-17 and competence requirements
- ATEX, IECEx and North American certification schemes and marking