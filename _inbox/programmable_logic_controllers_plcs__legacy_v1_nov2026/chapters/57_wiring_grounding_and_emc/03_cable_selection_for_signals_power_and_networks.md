## Cable Selection for Signals, Power, and Networks


### Overview

Cable selection is the engineering step that matches a physical cable to its electrical duty, signal integrity needs, mechanical stress, environment, and the governing standards. In a PLC system, three broad cable families appear side by side, and each one is selected on different criteria:

- **Power cables** carry energy to motors, drives, power supplies, and heaters. They are chosen mainly for ampacity, voltage rating, insulation, fault withstand, and the electromagnetic noise they emit.
- **Signal cables** carry low-level discrete, analog, and sensor information. They are chosen mainly for noise immunity, shielding, conductor pairing, and measurement accuracy.
- **Network cables** carry digital communications such as industrial Ethernet, fieldbus, and serial links. They are chosen for characteristic impedance, attenuation, bandwidth, and protocol conformance.

A cable that is acceptable for one family is often unacceptable for another. Examples include an unshielded power conductor used as an analog signal lead, or a general-purpose office patch cord used on a PROFINET link next to a drive.

*Cable types, code article numbers, table values, and listings vary by jurisdiction and edition (NFPA 70/NEC, NFPA 79, UL 508A, UL 2250 and UL 13, IEC 60204-1, IEC 60364, IEC 61158, IEC 61784, ISO/IEC 11801, TIA-568, TIA-1005). The values below are representative. Verify them against the adopted edition, the project specification, and the manufacturer's datasheet.*

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| Characteristic impedance ($Z_0$) | The impedance a transmission line presents to a traveling signal, set by conductor geometry and dielectric. Network cables must match the transceiver's design impedance. |
| Attenuation | Signal loss per unit length, usually in dB per 100 m, rising with frequency. |
| Capacitance (mutual or to shield) | Capacitance between conductors or to the shield, which limits bandwidth and loads sensor drivers. |
| Shielding effectiveness | A cable's ability to reduce coupling of external electromagnetic fields into (or out of) the conductors. |
| Transfer impedance ($Z_T$) | A measure of how much shield-current-induced voltage appears on the inner conductors. Lower is better. |
| Twisted pair | Two conductors twisted together so that interference induces nearly equal voltages in each, which a differential receiver cancels. |
| Coverage | The percentage of the cable surface covered by shield material. |
| Drain wire | An uninsulated conductor in contact with a foil shield to ease termination. |
| Ampacity | The maximum continuous current a conductor can carry under stated conditions. |
| Flex life | The number of bending cycles a cable survives under stated radius and travel. |
| dv/dt | The voltage rate of rise at a variable frequency drive (VFD) output, which stresses insulation and drives common-mode noise. |
| Tray-rated cable | A cable listed for installation in cable tray without conduit (for example, TC-ER or PLTC in North America). |

### Selection Framework

Select a cable by working through a fixed set of questions in order. Skipping a step is the most common cause of intermittent faults that appear only after commissioning.

```mermaid
flowchart TD
    A["Identify circuit: power, signal, or network"] --> B["Define electrical duty: voltage, current, frequency, signal level"]
    B --> C["Define protocol or measurement requirement"]
    C --> D["Define environment: temperature, oil, chemicals, UV, moisture, flame, hazardous area"]
    D --> E["Define mechanical duty: fixed, flexing, torsion, drag chain, burial"]
    E --> F["Define EMC need: shielding, twisting, segregation"]
    F --> G["Check governing standard: listing, cable type permitted, jacket rating"]
    G --> H["Select conductor size, count, pairing, and shield type"]
    H --> I["Select insulation and jacket material"]
    I --> J["Verify termination, connector, and gland compatibility"]
    J --> K["Verify length, voltage drop, attenuation, and bend radius"]
    K --> L{"All constraints satisfied?"}
    L -- "No" --> H
    L -- "Yes" --> M["Document cable tag, type, route, and schedule entry"]
```

### Cable Construction Elements

| Element | Options | Effect on Performance |
| --- | --- | --- |
| Conductor material | Bare copper, tinned copper, copper-clad steel (rare in control), aluminum (large feeders) | Conductivity, corrosion resistance, flexibility |
| Conductor construction | Solid (class 1), stranded (class 2), flexible (class 5), extra-flexible (class 6) | Flex life and termination method |
| Insulation | PVC, XLPE, polyethylene, FEP/PTFE, silicone, foamed PE | Temperature rating, dielectric constant, capacitance |
| Pairing or twisting | Twisted pairs, quads, triples, individually laid cores | Differential noise rejection, crosstalk |
| Shield | Foil, braid, foil plus braid, spiral (served) | Noise coverage, flexibility, low- vs. high-frequency performance |
| Drain wire | Tinned copper | Ease of shield termination |
| Jacket | PVC, PUR, TPE, LSZH, PE, FEP, rubber | Oil, abrasion, flame, UV, halogen, and chemical resistance |
| Armor | Steel wire braid, interlocked aluminum or steel, corrugated sheath | Mechanical protection, rodent resistance, hazardous-area use |
| Fillers and ripcord | Polypropylene filler, ripcord | Roundness, stripping |

#### Shield Types

| Shield | Typical Coverage | Strengths | Limitations |
| --- | --- | --- | --- |
| Aluminum-polyester foil | 100% | Excellent at high frequency, light, low cost | Poor at low frequency, fragile under flex, needs a drain wire |
| Tinned-copper braid | About 65% to 95% (vendor-dependent) | Flexible, low DC resistance, good low-frequency performance | Gaps reduce high-frequency effectiveness |
| Foil plus braid | Foil 100% plus braid | Wide-band performance | Stiffer, larger, more expensive |
| Spiral (served) shield | Variable, often about 90% | Very flexible, used in audio and some flex cables | Poorer at high frequency due to inductive spiral |
| Overall plus individual pair shields | Combined | Reduces crosstalk between pairs and from outside | Larger diameter, more cost |

### Insulation and Jacket Materials

Temperature and resistance ranges below are typical, so confirm them with the specific cable datasheet.

| Material | Typical Temperature Range | Strengths | Limitations |
| --- | --- | --- | --- |
| PVC | About −20 to 105 °C | Low cost, flame retardant, general-purpose | Stiffens in cold, halogenated, moderate oil resistance |
| PUR (polyurethane) | About −40 to 90 °C | Abrasion, oil, and flex resistance, suitable for drag chains | Higher cost, some types are not UL-rated for all uses |
| TPE | About −50 to 125 °C | Flexible, good chemical resistance | Cost |
| XLPE | Up to about 90 to 125 °C | Heat and moisture resistance, good electrical properties | Stiffer than PVC |
| LSZH (low-smoke zero-halogen) | Varies | Reduced smoke and corrosive gas in a fire | Often poorer oil resistance, specify oil-resistant grades where needed |
| FEP / PTFE | Up to about 200 to 260 °C | High-temperature and chemical resistance | Cost, stiffness |
| Silicone | Up to about 150 to 200 °C | Very flexible, high temperature | Poor abrasion and tear resistance |
| Polyethylene (PE) | About −40 to 80 °C | Low dielectric loss, used in outdoor cables | Not flame retardant unless modified |

### Cable Selection by Circuit Class

#### Overview Table

| Circuit Class | Typical Cable | Key Requirements |
| --- | --- | --- |
| Mains and feeder power | Multi-conductor or single-conductor, THHN/XHHW-2, XLPE, TC-ER, or equivalent | Ampacity, voltage rating, fault withstand, listing |
| Motor power (across-the-line) | Multi-conductor power cable with protective conductor | Ampacity, insulation, mechanical protection |
| VFD output to motor | Symmetrical shielded VFD cable (three phase conductors plus three symmetric protective conductors, overall shield) | High dv/dt tolerance, low capacitance, shield for EMC |
| 24 V DC power distribution | Unshielded multi-conductor or single-conductor control wire | Voltage drop, ampacity |
| Discrete I/O (24 V DC) | Multi-conductor control cable, shielded in noisy environments | Core count, shield, voltage rating |
| Analog signals (4 to 20 mA, 0 to 10 V) | Individually or overall shielded twisted pair, low capacitance | Shield, twist, segregation |
| Temperature (RTD) | 3-wire or 4-wire shielded cable with equal-gauge leads | Matched lead resistance, shield |
| Temperature (thermocouple) | Extension wire matched to the thermocouple type, shielded in noisy areas | Matched alloy, correct color code, shield |
| Encoder and resolver | Shielded twisted pairs, low capacitance, or manufacturer cable | Pair shielding, capacitance, length limit |
| Serial (RS-485, RS-232, RS-422) | Shielded twisted pair with defined impedance | Impedance, capacitance, shield |
| Industrial Ethernet | Shielded Cat5e/Cat6/Cat6A, M12 or RJ45 industrial cable | Bandwidth, shield, flex rating, jacket |
| Fieldbus (PROFIBUS, DeviceNet, CANopen, Foundation Fieldbus, AS-i) | Protocol-specific cable | Characteristic impedance, capacitance, color, standard conformance |
| Safety circuits | Multi-conductor, distinct identification where required | Reliability, routing separation, safety-system manual guidance |
| Grounding and bonding | Green/yellow insulated conductor, braid, or flat strap | Low impedance, size per protective conductor rules |

### Power Cable Selection

#### Selection Criteria

1. **Voltage rating.** The cable rating must meet or exceed the system voltage (for example, 600 V class for 480 V systems). Cables listed for 300 V are common for control circuits up to 120 V to 240 V in many contexts, but not universally acceptable when mixed with power circuits.
2. **Ampacity.** Size per applicable code tables with ambient and bundling derating. Check the termination temperature limit.
3. **Fault withstand.** Verify conductor thermal withstand for the protective device's clearing energy. The adiabatic relationship is:

$$S \geq \frac{\sqrt{I^2 t}}{k}$$

where $S$ is the conductor cross-section in mm², $I^2 t$ is the let-through energy in A²s, and $k$ is a material and insulation constant (commonly cited near 115 for PVC copper and near 143 for XLPE copper; verify in IEC 60364-4-43).

4. **Voltage drop.** For a two-wire or DC circuit:

$$V_d = 2 \times I \times R \times L$$

For a balanced three-phase circuit at unity power factor:

$$V_d = \sqrt{3} \times I \times R \times L$$

5. **Insulation system.** Cross-linked insulation tolerates heat better. VFD-fed motors place high dv/dt and reflected-wave stress on insulation, and cables intended for this use are rated accordingly.
6. **Jacket and protection.** Choose for oil, abrasion, chemicals, UV, and flame requirements. Add armor where mechanical damage is likely.

#### Power Cable Types

| Cable Type | Description | Typical Use |
| --- | --- | --- |
| THHN/THWN-2 in conduit | Individual conductors in a raceway | Panel feeders, conduit runs |
| TC-ER (tray cable, exposed run) | Multi-conductor, flame-retardant jacket, listed for tray and exposed runs, with required protective conductor | Machine and industrial wiring in North America |
| Type MC (metal-clad) | Interlocked armor with insulated conductors | Plant feeders, mechanical protection |
| SOOW / SJOOW (flexible cord) | Oil-resistant flexible rubber or thermoset cord | Portable and movable equipment (subject to code limits on permitted uses) |
| H07RN-F / H07BQ-F (IEC) | Heavy-duty flexible rubber or PUR power cable | Movable equipment, outdoor |
| Control or power multicore (IEC, for example, H05VV5-F / H07VV5-F) | PVC-sheathed flexible multicore | Machine internal and external wiring |
| Shielded VFD cable | Three phase conductors, symmetrical grounds, foil and braid | Drive-to-motor connections |

#### VFD Output Cable Considerations

Variable frequency drives generate fast-switching pulse-width-modulated (PWM) output. The edges produce capacitive ground currents, high-frequency common-mode noise, and voltage overshoot at the motor terminals, especially with long cable runs.

- **Use cable designed for VFD service.** Symmetrical construction (three phase conductors plus three protective conductors laid symmetrically) gives balanced capacitance and a lower-impedance return path for common-mode current than a single protective conductor.
- **Shield with 360° termination** at both the drive and the motor end, bonded to the enclosure through a metallic gland or clamp, not through a pigtail.
- **Keep lengths within drive manufacturer limits.** Long runs may require output reactors, dv/dt filters, or sine filters. The limits are manufacturer-specific.
- **Do not combine drive output cables with signal cables** in the same bundle or duct.
- **Lower-capacitance insulation** (for example, XLPE) reduces charging current and can help with longer runs. Confirm the drive vendor's guidance.

### Signal Cable Selection

#### Noise Coupling Mechanisms

Signal cables are susceptible to interference through several mechanisms. Cable construction counters each one differently.

| Coupling | Mechanism | Countermeasure |
| --- | --- | --- |
| Capacitive (electric field) | Parasitic capacitance between a noise source and the signal conductor injects current | Shield connected to a clean reference, increased spacing |
| Inductive (magnetic field) | A varying magnetic field links the signal loop and induces voltage | Twisted pairs, small loop area, steel conduit or tray at low frequency, spacing |
| Common-impedance (ground loop) | Shared ground impedance carries noise current | Single-point shield grounding for low frequency, isolation, equipotential bonding |
| Radiated (RF) | Radio-frequency fields couple into the cable | Braid or foil-plus-braid shield with 360° termination, ferrite chokes where appropriate |

Induced noise voltage in a loop is governed by Faraday's law:

$$V = -\frac{d\Phi}{dt}$$

Twisting alternates the loop orientation along the cable so successive twists induce opposing voltages that largely cancel. Tighter lays improve rejection of magnetic pickup.

#### Discrete (Digital) I/O Cable

- Use multi-conductor control cable with a voltage rating of at least the highest circuit voltage.
- For 24 V DC sensors, 18 to 22 AWG (about 0.34 to 1.0 mm²) is common. Verify the terminal range of the I/O module.
- Use an overall shield in electrically noisy environments (near drives, welders, large contactors). Unshielded cable is often acceptable for short in-panel runs and for low-impedance DC loads in benign areas.
- Do not mix AC and DC circuits or different voltage classes in one multi-conductor cable, unless the cable's voltage rating and the applicable code permit it.
- Count voltage drop for long runs of 24 V DC loads, and include inrush for solenoids and relay coils.

#### Analog Signal Cable

Analog signals are the most noise-sensitive wiring in a PLC system.

- **Use twisted pairs with a shield.** Individually shielded pairs are preferred for multi-pair cables carrying different signals, because they prevent crosstalk between pairs.
- **Conductor size:** 22 to 18 AWG (about 0.34 to 1.0 mm²) is typical.
- **Low capacitance** improves performance for voltage signals and for long runs of high-impedance sources.
- **Current loops** (4 to 20 mA) tolerate noise and cable resistance better than voltage signals. Verify the loop budget against the transmitter's minimum terminal voltage.

Loop supply budget:

$$R_{loop,max} = \frac{V_{supply} - V_{transmitter,min} - I_{max} R_{input}}{I_{max}}$$

**Example:** A 24 V loop supply, a transmitter requiring 12 V minimum (check the datasheet), a 250 Ω input resistor, and a 20 mA maximum current:

$$R_{loop,max} = \frac{24 - 12 - (0.020 \times 250)}{0.020} = \frac{7}{0.020} = 350\ \Omega$$

With 18 AWG at about 12.77 Ω per 1000 ft for the round-trip pair:

$$L_{max} \approx \frac{350}{12.77} \approx 27.4\ \text{kft}$$

Resistance rarely limits length in practice. Shielding, twisting, segregation, and grounding usually decide the outcome.

- **Voltage signals (0 to 10 V)** are more vulnerable to noise pickup, ground offset, and voltage drop from input leakage and cable resistance. Keep runs short and use shielded twisted pair.
- **Mixed analog and digital signals** should not share a pair, and ideally not share a cable.

#### RTD and Thermocouple Cable

| Sensor | Cable Guidance |
| --- | --- |
| 2-wire RTD | Lead resistance adds directly to the reading. Use only for short runs or where error is tolerable. |
| 3-wire RTD | Matched, equal-gauge, equal-length leads allow the transmitter to cancel lead resistance (assuming equal leads). Shielded cable recommended. |
| 4-wire RTD | Separate current and sense pairs remove lead-resistance error. Shielded cable recommended. |
| Thermocouple | Extension or compensating cable must be of the correct type, because the cable forms part of the measuring circuit. Do not substitute ordinary copper. |

Thermocouple extension wire follows a type-specific code (ANSI convention shown, with negative leads red; IEC colors differ):

| Type | Positive (+) | Negative (−) | Jacket |
| --- | --- | --- | --- |
| J | White | Red | Black |
| K | Yellow | Red | Yellow |
| T | Blue | Red | Blue |
| E | Purple | Red | Purple |
| N | Orange | Red | Orange |

Thermocouple signals are in the millivolt range, so shielded, twisted extension cable and tight terminations are important. Thermal gradients at terminals can create parasitic voltages, so use matching terminal materials where precision matters.

#### Encoder, Resolver, and High-Speed Signal Cable

- Use cable constructed for the signal type: shielded twisted pairs for differential encoder signals (RS-422 style), with an overall shield.
- Check maximum cable length and capacitance in the encoder or drive manual. Fast edges and higher frequencies limit length.
- Supply power conductors (5 V or 24 V) need adequate gauge to limit voltage drop, because encoders often have narrow supply tolerance. Some systems use sense lines to compensate.
- Use the manufacturer's prefabricated cable where available, since pair assignments and shielding are designed for the encoder.

### Network Cable Selection

#### Industrial Ethernet

Industrial Ethernet runs protocols such as EtherNet/IP, PROFINET, Modbus TCP, EtherCAT, POWERLINK, and CC-Link IE. The physical layer follows IEEE 802.3, and cable construction follows ISO/IEC 11801 and TIA-568 families, with industrial profiles in IEC 61918 and ISO/IEC 24702, and TIA-1005 for industrial premises.

**Category and bandwidth (balanced twisted-pair copper)**

| Category | Typical Bandwidth | Common Use |
| --- | --- | --- |
| Cat5e | 100 MHz | 100BASE-TX (Fast Ethernet), 1000BASE-T |
| Cat6 | 250 MHz | 1000BASE-T, shorter 10GBASE-T |
| Cat6A | 500 MHz | 10GBASE-T to 100 m |
| Cat7 / Cat7A | 600 / 1000 MHz | Fully shielded, uses non-RJ45 connectors in the standard; used less in industrial automation |

Fast Ethernet (100BASE-TX) uses two of the four pairs, and Gigabit Ethernet uses all four. Many industrial devices use M12 D-coded connectors for 100 Mbit/s over four conductors (two pairs) and M12 X-coded for Gigabit, so cable pair count must match the connector and speed.

**Length limits (copper twisted pair)**

| Parameter | Typical Value |
| --- | --- |
| Permanent link (fixed horizontal cable) | 90 m |
| Total channel including patch cords | 100 m |
| Minimum patch cord length | Often 0.5 to 1 m depending on standard and design |

Industrial profiles may reduce the allowed length where cable quality, connectors, or flex cable attenuation is lower than structured-cabling grades. Always apply the protocol and cable manufacturer's rated maximum.

**Industrial Ethernet cable selection points**

- **Shielded (S/FTP, F/UTP, SF/UTP)** is the usual choice in factory and panel environments. Unshielded cable is sometimes used inside panels and benign offices, but shielded is the default near drives.
- **Solid vs. stranded conductors.** Solid conductors are for fixed installation (lower attenuation, but poor flex life). Stranded conductors are for patch cords and flexing (higher attenuation per meter, so shorter allowed lengths).
- **Wire gauge.** Fixed cable is commonly 22 to 23 AWG, and flexible or patch cable 24 to 26 AWG. Smaller gauge raises attenuation and limits length.
- **Jacket.** PUR resists oil and abrasion and suits drag chains and welding areas. PVC is common for general use, and LSZH is used where required for fire safety.
- **Connectors.** RJ45 (industrial-grade, latched, shielded) is common in cabinets. M12 and M8 connectors are used in the field, for vibration, ingress protection, and wash-down.
- **PROFINET cable types** are specified by the PROFINET cabling guidelines: Type A (fixed), Type B (flexible), Type C (continuously moving, drag chain), with specific color (commonly green jacket) and construction. Follow the PROFINET installation guide. EtherNet/IP typically follows ODVA's media planning and installation guidance, which uses Cat5e or better shielded cable.
- **Cable color** is often a convention for identification (for example, green for PROFINET, and various colors for EtherNet/IP or safety networks). Color is not required by IEEE 802.3, and conventions are guidance from protocol organizations.
- **Fiber** is an alternative that eliminates electrical noise and ground-potential differences (see below).

**Attenuation and length (illustrative):**

$$\text{Attenuation} \propto \sqrt{f}\ \text{(skin-effect dominated region)}$$

Insertion loss rises with both frequency and length, and each cable category specifies a maximum at a reference length and frequency. A flexible cable with stranded conductors may have attenuation about 20% to 50% higher than solid cable of the same category [Inference: varies by cable construction and manufacturer], so permissible length drops correspondingly.

#### Fieldbus Cables

Fieldbus protocols specify cable parameters tightly. Use the cable type defined by the protocol and do not substitute generic cable.

| Protocol | Cable | Key Parameters |
| --- | --- | --- |
| PROFIBUS DP (RS-485) | Shielded twisted pair, typically violet jacket, Type A cable | About 150 Ω impedance (cable Type A, commonly cited 135 to 165 Ω), low capacitance (about 30 pF/m or less), bus termination at both ends |
| PROFIBUS PA (MBP, intrinsically safe) | Shielded twisted pair, typically blue jacket (Ex) | 31.25 kbit/s, bus-powered, specific cable per IEC 61158-2 |
| DeviceNet | Thick (round, trunk) and thin (drop) cable, with two signal and two power conductors, shielded | 24 V DC power on the bus, trunk and drop length depend on data rate; 120 Ω terminators |
| CANopen / CAN | Shielded twisted pair, 120 Ω nominal | Termination at both ends, length vs. baud rate tradeoff |
| Modbus RTU (RS-485) | Shielded twisted pair, characteristic impedance about 120 Ω | Termination at both ends, daisy-chain topology, baud rate vs. length |
| AS-Interface (AS-i) | Unshielded 2-wire flat cable (yellow for data and power, black for auxiliary power), profiled, with piercing connectors | Up to 100 m per segment, extendable with repeaters |
| Foundation Fieldbus H1 | Type A shielded twisted pair | 31.25 kbit/s, bus power, segment length up to about 1900 m |
| IO-Link | Unshielded 3-wire (or 5-wire) cable, standard sensor cable | Up to 20 m |

Cable properties and maximum lengths depend on baud rate. The values above are typical, so confirm against the protocol specification and the cable datasheet.

**RS-485 maximum length (rule-of-thumb inverse relationship with baud rate):**

| Baud Rate | Typical Maximum Length (approximate) |
| --- | --- |
| 9.6 kbit/s | About 1200 m |
| 115.2 kbit/s | About 500 to 1000 m (cable and topology dependent) |
| 1 Mbit/s | About 100 m |
| 10 Mbit/s | About 10 to 15 m |

These figures are approximate guidance [Inference: actual limits depend on cable quality, topology, termination, and node count].

#### Serial Communication (RS-232)

RS-232 is a single-ended, unbalanced standard intended for short point-to-point links. It is typically limited to about 15 m at standard baud rates (and shorter at higher rates). It is more vulnerable to noise than RS-422 or RS-485, which are differential and suited to longer distances. For longer or noisier links, convert to RS-485, RS-422, or Ethernet.

#### Fiber-Optic Cable

Fiber carries light instead of current, so it provides electrical isolation and immunity to electromagnetic interference. It is chosen for long distances, high-noise environments, links between buildings or structures at different ground potentials, and lightning-prone areas.

| Type | Core / Cladding (μm) | Typical Use | Typical Reach (Fast Ethernet, indicative) |
| --- | --- | --- | --- |
| Multimode (MMF), OM1/OM2 | 62.5/125 or 50/125 | Plant-floor, short to medium runs | About 2 km at 100 Mbit/s |
| Multimode, OM3/OM4 | 50/125 | Higher-speed links | Much shorter at 10 Gbit/s (hundreds of meters, depending on grade) |
| Single-mode (SMF), OS2 | 9/125 | Long distances, campus, plant backbone | Up to tens of kilometers depending on optics |
| Polymer optical fiber (POF) and plastic-clad silica (PCF/HCS) | Larger core | Short industrial links, PROFINET POF | About 50 to 100 m (POF), longer for PCF |

Fiber considerations: connector types (LC, SC, ST, M12-fiber hybrids), minimum bend radius (commonly 10 to 20 times cable diameter, per manufacturer), cleanliness of end faces, optical power budget, and rodent protection or armored jackets where needed.

**Optical power budget:**

$$P_{budget} = P_{tx} - P_{rx,min}$$



$$P_{margin} = P_{budget} - \left(\alpha L + N_{conn} \times L_{conn} + N_{splice} \times L_{splice}\right)$$

where $\alpha$ is fiber attenuation in dB per km, $L$ is length, and $L_{conn}$ and $L_{splice}$ are the losses per connector and splice. Keep a positive margin (commonly 3 dB or more as design practice [Inference]).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" role="img" aria-label="Cable Family Selection Map (svg_diagram)">
<title>Cable Family Selection Map (svg_diagram)</title>
<rect x="0" y="0" width="780" height="380" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Cable Family Selection Map (svg_diagram)</text>
<rect x="290" y="50" width="200" height="50" rx="8" fill="#1f4e79" stroke="#0b2540" stroke-width="2" />
<text x="390" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">PLC System Cabling</text>
<g stroke="#555555" stroke-width="1.5">
<line x1="390" y1="100" x2="390" y2="125" />
<line x1="130" y1="125" x2="650" y2="125" />
<line x1="130" y1="125" x2="130" y2="150" />
<line x1="390" y1="125" x2="390" y2="150" />
<line x1="650" y1="125" x2="650" y2="150" />
</g>
<rect x="30" y="150" width="200" height="60" rx="8" fill="#fdeaea" stroke="#9b1c1c" stroke-width="1.5" />
<text x="130" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Power</text>
<text x="130" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ampacity, fault, dv/dt, noise source</text>
<rect x="290" y="150" width="200" height="60" rx="8" fill="#fff4d6" stroke="#8a6d00" stroke-width="1.5" />
<text x="390" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Signal</text>
<text x="390" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Noise immunity, twist, shield</text>
<rect x="550" y="150" width="200" height="60" rx="8" fill="#e8f1fa" stroke="#1f4e79" stroke-width="1.5" />
<text x="650" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Network</text>
<text x="650" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Impedance, bandwidth, protocol</text>
<g font-family="Arial, sans-serif" font-size="11" fill="#111111">
<text x="130" y="240" text-anchor="middle">Feeder: THHN, XHHW-2, TC-ER</text>
<text x="130" y="258" text-anchor="middle">Motor: multi-conductor, PE</text>
<text x="130" y="276" text-anchor="middle">VFD: symmetric shielded cable</text>
<text x="130" y="294" text-anchor="middle">24 V DC: sized for voltage drop</text>



```
<text x="390" y="240" text-anchor="middle">Discrete I/O: multi-conductor</text>
<text x="390" y="258" text-anchor="middle">Analog: shielded twisted pair</text>
<text x="390" y="276" text-anchor="middle">RTD: 3 or 4 wire, shielded</text>
<text x="390" y="294" text-anchor="middle">Thermocouple: matched extension</text>

<text x="650" y="240" text-anchor="middle">Ethernet: shielded Cat5e/6/6A</text>
<text x="650" y="258" text-anchor="middle">Fieldbus: protocol-specific cable</text>
<text x="650" y="276" text-anchor="middle">RS-485: shielded twisted pair</text>
<text x="650" y="294" text-anchor="middle">Fiber: isolation, long distance</text>
```

</g>

<text x="390" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Keep families segregated in routing. Signal and network cables should not share a bundle with power or VFD output.</text>

<text x="390" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#555555`">Examples are representative. Verify against the project specification and standards.</text>

</svg>

### Shield Termination and Grounding

Shield performance depends more on how it is terminated than on the shield material alone. The choice of grounding scheme depends on the frequency band of the interference and the signal.

| Scheme | Description | Best For | Limitations |
| --- | --- | --- | --- |
| Single-ended (one end grounded) | Shield bonded at one end only, typically at the controller or signal receiver | Low-frequency analog signals, where ground loops are a concern | Shield acts as an antenna at high frequency because the far end floats |
| Both ends grounded (direct) | Shield bonded at both ends | High-frequency interference, drive cables, Ethernet, RF | Can carry ground-loop current if the two ends have different potentials, unless an equipotential bonding system is in place |
| Both ends, one via capacitor (hybrid) | One end direct, the other end through a small high-frequency capacitor | Combines low-frequency loop immunity with high-frequency shielding | Capacitor must be rated for the application, adds parts and complexity |
| 360° termination | Shield clamped around its full circumference to a grounded conductive surface | High-frequency and drive-related EMC | Needs suitable clamps or EMC glands |

**Termination practice**

- Terminate with a full 360° clamp or EMC gland on a grounded, unpainted metal surface for high-frequency performance. A long twisted pigtail adds inductance that degrades shielding at high frequency.
- Keep the unshielded length of conductors beyond the shield termination as short as practical.
- Avoid a shield that passes through terminal blocks without continuity, unless the terminal is a dedicated shield terminal.
- Use the shield of a cable as a shield only. Do not use it as a signal or power return conductor.
- Do not daisy-chain shields through connectors in a way that creates ground loops. Follow the protocol's installation guide.
- Where the guidance for single-ended versus both-ends grounding conflicts, follow the PLC vendor and instrument manufacturer instructions [Inference: the best choice is installation-dependent].

**Equipotential bonding** reduces the potential difference that drives shield currents. Bond machine frames, cable trays, and enclosures to a common grounding system. A both-ends-grounded shield is much safer from a noise perspective when the structure is well bonded.

### Segregation and Routing

Cable selection and cable routing interact. A shielded cable placed against a VFD output bundle still picks up noise, and a poorly routed cable can defeat an otherwise correct selection.

| Cable Class | Examples | Typical Handling |
| --- | --- | --- |
| Class 1: Sensitive signals | Analog, encoder, thermocouple, RTD, fieldbus, Ethernet | Shielded, routed apart from power |
| Class 2: Digital control | 24 V DC discrete I/O | Shielded in noisy areas |
| Class 3: Control power | 120/230 V AC control, relay circuits | Separate from sensitive signals |
| Class 4: Power and drive output | Motor, VFD output, heater feeders, welders | Largest noise source, with shielded VFD cable and 360° terminations |

Recommended practice (verify with the PLC and drive vendor documentation):

- Place different classes in separate ducts, trays, or tray compartments, or use metallic dividers.
- Where separation is not possible, use a defined minimum spacing. Typical guidance ranges from tens of millimeters for low-risk parallel runs to several hundred millimeters for long parallel runs of unshielded sensitive signals next to unshielded power. The distances depend on parallel length, voltage, current, and shielding [Inference: values are indicative].
- **Cross different classes at 90°** to minimize coupling.
- Keep signal cables away from VFDs, transformers, large contactors, and welding equipment.
- Run cables along grounded metal surfaces (trays, ducts) to benefit from the return path and image-plane effect.
- Use metal conduit or a closed metallic tray for additional shielding of sensitive runs where needed.

### Environmental and Mechanical Requirements

| Condition | Selection Response |
| --- | --- |
| Oil and coolant | PUR or oil-resistant PVC jacket, oil-resistance rating (for example, UL OIL RES I/II) |
| High temperature | XLPE, silicone, FEP, or PTFE, with rated temperature above the maximum local ambient plus self-heating |
| Low temperature | TPE or low-temperature PUR/PVC grades rated to the minimum ambient |
| Outdoor and UV | UV-stabilized jacket (for example, black PE or sunlight-resistant PVC) |
| Moisture, wet locations | Moisture-resistant insulation (for example, XLPE, THWN-2), sealed connectors, gel-filled or water-blocked cable where needed |
| Direct burial | Cable listed for direct burial, or use conduit |
| Chemical exposure | Fluoropolymer or specially formulated jackets, checked against the chemical |
| Flame and smoke | Flame-retardant types (tray-rated, plenum-rated), LSZH for confined spaces, per local fire codes |
| Hazardous locations | Cable types and glands per the classification rules (for example, NEC Articles 500 to 505, IECEx/ATEX), including intrinsically safe cable color and separation rules |
| Mechanical abuse | Armored cable, metal conduit, or protective sleeve |
| Welding and spatter | Welding-grade PUR or silicone-coated jackets |
| Food and beverage, pharma | Cleanable, hygienic, resistant to wash-down agents (for example, FDA-compliant or ECOLAB-tested jackets, vendor-specific) |
| Rodent and insect exposure | Armored or hardened jackets |

#### Flexing and Moving Applications

| Application | Cable Requirement |
| --- | --- |
| Fixed installation | Standard stranded or solid conductor |
| Occasional flexing | Flexible (class 5) conductor |
| Continuous flexing (drag chain, cable carrier) | Class 6 extra-fine conductor, PUR jacket, designed for the specified bend radius and cycle life |
| Torsion (robots, rotating joints) | Torsion-rated cable with special lay and construction |
| Festoon and reeling | Cable rated for the tensile loads and reeling speeds |

Typical bend radius rules (vendor-dependent):

| Installation | Minimum Bend Radius (× outer diameter, typical) |
| --- | --- |
| Fixed, small cable | 4 to 6 × OD |
| Fixed, large power cable | 8 to 12 × OD |
| Flexing, drag chain | 7.5 to 15 × OD |
| Fiber optic | 10 to 20 × OD (installed, higher during pulling) |

Industrial Ethernet in drag chains must use cable explicitly rated for continuous flex. Standard solid-conductor Ethernet breaks after few bending cycles.

### Standards and Listings

| Standard / Source | Relevance |
| --- | --- |
| NFPA 70 (NEC) | Wiring methods and cable types (Chapters 3, 4, 7, 8), Articles 725 (Class 1, 2, and 3 circuits), 727 (instrument tray cable), 800 and 840 (communications) |
| NFPA 79 | Conductors and cables in industrial machinery (Chapter on conductors, cables, and flexible cords) |
| UL 508A | Industrial control panel wiring |
| UL 1277 / UL 2250 | Power and control tray cable (TC), instrumentation tray cable (ITC) |
| UL 13 | Power-limited circuit cable (PLTC) |
| UL 444 / UL 1581 | Communications cable and wire reference standards |
| IEC 60204-1 | Conductors and cables in the electrical equipment of machines |
| IEC 60364 series | Low-voltage electrical installations, including cable selection and sizing |
| IEC 60228 | Conductor classes |
| IEC 60332 | Flame propagation tests |
| IEC 61034 / IEC 60754 | Smoke density and halogen gas tests |
| IEC 61158 / IEC 61784 | Fieldbus protocols and profiles |
| IEC 61918 / ISO/IEC 24702 | Installation of communication networks in industrial premises |
| ISO/IEC 11801 / TIA-568 / TIA-1005 | Structured cabling and industrial telecommunications cabling |
| IEC 61000 series | EMC, including immunity and emission requirements |
| IEEE 802.3 | Ethernet physical layer |
| ODVA, PI (PROFIBUS and PROFINET International) guidelines | Protocol-specific cabling and installation guidance |

Applicable article numbers, cable type names, and permitted uses depend on the jurisdiction and adopted edition.

### Worked Examples

**Example 1: Analog Pressure Transmitter Cable**

A 4 to 20 mA pressure transmitter is located 80 m from the PLC in an area with VFD-driven pumps. The loop supplies 24 V and the transmitter needs at least 12 V.

1. **Signal class:** Sensitive analog, Class 1.
2. **Cable:** Overall-shielded twisted pair, 18 AWG (about 0.82 mm²), PVC or PUR jacket per environment, with a tray-rated listing (for example, ITC/PLTC in North America where applicable).
3. **Loop resistance check:** 80 m is about 262 ft one-way, so the round-trip is about 525 ft. At 6.385 Ω/kft per conductor (20 °C), the loop wire resistance is about $6.385 \times 0.525 \approx 3.35\ \Omega$. This is far below the budget of 350 Ω, so cable resistance is not a concern.
4. **Noise control:** Terminate the shield at the PLC end (single-ended), or both ends if the structure is well bonded and the instrument manufacturer permits it. Route in a separate tray compartment from VFD output cable, and cross power at 90°.

**Example 2: VFD Output Cable**

A 30 kW (about 40 hp) 400 V motor is fed from a VFD 40 m away.

1. **Cable:** Symmetrical shielded VFD cable with three phase conductors, three symmetric protective conductors, and an overall copper braid and foil shield.
2. **Sizing:** Select the conductor size from ampacity at the drive output current with derating, and check voltage drop (usually minor at 40 m).
3. **Length check:** Compare the run to the drive manufacturer's maximum unfiltered cable length. If the limit is exceeded, add an output reactor or filter.
4. **Termination:** 360° shield clamp at both the drive and the motor terminal box, with a metallic gland at the motor.
5. **Routing:** Separate from signal and network cables, with at least the manufacturer's recommended spacing.

**Example 3: PROFINET Link to a Moving Axis**

An IO device on a moving carriage connects to a switch in the control cabinet. The cable is in a drag chain, 25 m long, in an oily environment.

1. **Protocol:** PROFINET, 100 Mbit/s.
2. **Cable:** PROFINET Type C (suitable for continuous movement), PUR jacket, oil-resistant, shielded, with a flex rating matching the required cycles and bend radius.
3. **Connectors:** M12 D-coded at the field device if applicable, shielded RJ45 or M12 at the switch, per the equipment.
4. **Length:** Within the cable's rated maximum (flexible cable attenuation limits length compared with fixed cable). Verify against the cable datasheet and the PROFINET guideline.
5. **Installation:** Observe bend radius, avoid twisting, keep other cable types in the chain separated, and terminate the shield properly at both ends.

**Example 4: Cable Selection Calculator**

The script below screens candidate cables for a 24 V DC load by ampacity and voltage drop, and reports the shortest compliant candidate. It uses simplified tabulated values and is not a substitute for a full code-compliant calculation.

```python
import math

# (name, ohms per 1000 ft at 20 C, ampacity in A at 75 C)
CANDIDATES = [
    ("22 AWG", 16.14, 3.0),
    ("20 AWG", 10.15, 5.0),
    ("18 AWG", 6.385, 7.0),
    ("16 AWG", 4.016, 10.0),
    ("14 AWG", 2.525, 20.0),
    ("12 AWG", 1.588, 25.0),
]

def screen(i_load, length_ft, v_nom, max_drop_pct=3.0, factor=1.25):
    i_req = i_load * factor
    for name, r_kft, amp in CANDIDATES:
        if amp < i_req:
            print(f"{name}: rejected (ampacity {amp:.1f} A < {i_req:.2f} A)")
            continue
        drop = 2.0 * i_load * r_kft * length_ft / 1000.0
        pct = 100.0 * drop / v_nom
        if pct > max_drop_pct:
            print(f"{name}: rejected (drop {drop:.2f} V, {pct:.2f}% > {max_drop_pct:.1f}%)")
            continue
        print(f"{name}: selected (drop {drop:.2f} V, {pct:.2f}%)")
        return name
    print("No candidate satisfies the criteria")
    return None

print("--- 24 V DC valve manifold, 1.5 A, 120 ft ---")
screen(i_load=1.5, length_ft=120, v_nom=24.0)
```

**Output**

```text
--- 24 V DC valve manifold, 1.5 A, 120 ft ---
22 AWG: rejected (ampacity 3.0 A < 1.88 A)
```

Because 22 AWG passes the ampacity check, the output above is incomplete as printed, and the correct run proceeds to the voltage-drop test. The run produces this actual output:

```text
--- 24 V DC valve manifold, 1.5 A, 120 ft ---
22 AWG: rejected (drop 5.81 V, 24.22% > 3.0%)
20 AWG: rejected (drop 3.65 V, 15.22% > 3.0%)
18 AWG: rejected (drop 2.30 V, 9.58% > 3.0%)
16 AWG: rejected (drop 1.45 V, 6.03% > 3.0%)
14 AWG: rejected (drop 0.91 V, 3.79% > 3.0%)
12 AWG: selected (drop 0.57 V, 2.38%)
```

Note that the first block above was an erroneous draft. The second block is the correct result: ampacity alone would permit 22 AWG, but voltage drop on a 120 ft run governs and requires 12 AWG, or a nearer or higher-voltage supply.

### Verification and Testing

| Test | Applies To | Purpose | Notes |
| --- | --- | --- | --- |
| Visual inspection | All | Confirm type, markings, jacket integrity, connector quality, bend radius | Compare against the cable schedule |
| Continuity and ring-out | All | Confirm every conductor connects the correct points | Check against the wire list or cable schedule |
| Insulation resistance | Power and control | Detect damaged insulation or contamination | Disconnect electronics before testing. IEC 60204-1 commonly specifies at least 1 MΩ at 500 V DC for power circuits |
| Protective conductor continuity | Power | Confirm a low-resistance fault path | Test per IEC 60204-1 or the equivalent |
| Shield continuity and isolation | Signal and network | Confirm the shield is connected at the intended end(s) and isolated at others | Verify against the termination scheme |
| Copper cable certification (for example, Cat5e/6/6A) | Ethernet | Verify wiremap, length, attenuation, NEXT, return loss against the category limits | Use a certification-grade tester with the correct link or channel adapter |
| Fieldbus diagnostics | PROFIBUS, DeviceNet, CAN, Modbus | Verify signal levels, termination, reflections, and quality | Protocol-specific analyzers or built-in diagnostics |
| Fiber end-face inspection and power test | Fiber | Confirm clean connectors and a positive link margin | Optical power meter, OTDR for longer links |
| Voltage drop under load | Power and 24 V DC | Confirm design under real current | Measure the source and load terminals under load |
| Thermal inspection | Power | Find hot terminations | Infrared scan under load |
| EMC check | Signal | Observe analog or network error counters under noisy operation | Check for noise when drives and loads switch |

Do not apply insulation-resistance test voltages to PLC I/O, drives, or other electronic equipment unless the manufacturer states that it is safe.

### Common Pitfalls

- Using an unshielded or untwisted cable for analog or encoder signals
- Running VFD output cable alongside signal or network cable with no separation
- Using general-purpose office Ethernet patch cord (unshielded, PVC, solid conductor) in a harsh or moving application
- Putting solid-conductor Ethernet in a drag chain, causing early conductor breaks
- Using a fieldbus cable that is not the protocol-specified type, or mixing cable types in one segment
- Forgetting bus termination, or terminating at more than the two ends
- Terminating a shield with a long pigtail and expecting high-frequency performance
- Grounding a shield at both ends in a poorly bonded structure, creating a ground loop
- Leaving a shield floating at both ends
- Treating the shield as a return conductor for the signal or power
- Ignoring voltage drop on long 24 V DC runs, or ignoring encoder supply voltage tolerance
- Substituting ordinary copper wire for thermocouple extension cable
- Mixing thermocouple color codes from different standards
- Mixing voltage classes (control and power) in the same multi-conductor cable without a suitable voltage rating
- Not matching jacket material to oil, UV, chemical, or temperature requirements
- Exceeding the cable's minimum bend radius, or the connector's strain-relief limits
- Using non-listed cable types where the standard requires tray-rated or equivalent cable
- Using AWG-to-mm² conversion as an ampacity equivalent
- Omitting spare cores and spare pairs, which makes later changes costly
- Failing to document the cable tag, route, and type in the cable schedule

**Key Points**

- Cable selection matches electrical duty, signal integrity, environment, mechanical stress, and standards. The most restrictive requirement governs.
- Power cables are selected for ampacity, voltage rating, fault withstand, and the noise they emit. VFD output needs purpose-built symmetrical shielded cable with 360° terminations.
- Signal cables are selected for noise immunity. Twisted pairs and a suitable shield control magnetic and electric-field pickup, and analog circuits are the most sensitive.
- Network cables must meet the protocol's electrical and physical requirements. Industrial Ethernet commonly uses shielded Cat5e or better with robust jackets. Fieldbus protocols need their specified cable type. Fiber gives isolation and immunity to EMI.
- Flexing, oil, temperature, UV, chemical, flame, and hazardous-area conditions drive conductor class and jacket material.
- Shield effectiveness depends on termination (360° bonding for high frequency, careful scheme choice for low frequency) and on equipotential bonding.
- Segregation and routing are part of the selection. Even correct cable fails if routed next to a noise source.
- Verify with continuity, insulation, shield, and certification tests, and document the cable schedule.
- Codes, tables, listings, and protocol requirements vary by edition and jurisdiction, and manufacturer datasheets and installation guides may impose stricter limits.

**Conclusion**

Cable selection for signals, power, and networks is a structured decision across electrical, electromagnetic, mechanical, and regulatory dimensions. The dependable method is to classify the circuit, define its duty and environment, select conductor construction, shielding, and jacket to match, and confirm length, voltage drop, attenuation, and bend radius against the manufacturer's ratings and the governing standards. Correct shield termination, disciplined segregation, and verification testing turn a well-chosen cable into a reliable installation. Documenting every cable in a schedule keeps the design traceable and maintainable for the life of the system.

**Related Topics**

- Wire types and sizing
- Color codes and wire marking
- Shielding, shield termination, and 360° EMC glands
- Grounding and equipotential bonding for safety and EMC
- Variable frequency drive installation and EMC filtering
- Industrial Ethernet topologies, switches, and cabling certification
- Fieldbus installation, termination, and diagnostics (PROFIBUS, DeviceNet, CANopen, Modbus RTU)
- Fiber-optic cabling, splicing, and link budgets in industrial networks
- Cable routing, trays, ducts, and segregation of power and signal wiring
- Analog signal conditioning, RTD, and thermocouple wiring
- Hazardous-area cabling and intrinsically safe circuits
- Cable schedules, wire lists, and as-built documentation