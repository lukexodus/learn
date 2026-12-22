## Segment Couplers, Terminators, and Surge Protection


### Overview and Scope

A **fieldbus segment** is one terminated cable run that carries both data and DC power to field devices. This material covers the 31.25 kbit/s voltage-mode physical layer of IEC 61158-2 Type 1. It uses Manchester-encoded signaling superimposed on DC power on one shielded twisted pair, and it is the physical layer of FOUNDATION Fieldbus H1 and PROFIBUS PA. It also covers the intrinsically safe FISCO variant (Fieldbus Intrinsically Safe Concept, IEC 60079-27).

Three classes of infrastructure components determine whether such a segment is electrically and operationally sound:

1. **Segment couplers** (and related linking, power, and protection devices) connect the segment to the host system, supply it with power, and protect it against short circuits.
2. **Terminators** give the cable the correct AC load so that the transmitted signal has the right amplitude and reflections are suppressed.
3. **Surge protective devices (SPDs)** limit transient overvoltages induced by lightning and switching so that devices and the host interface survive.

**Key Points**

- A DP/PA segment coupler is a physical-layer converter. A DP/PA link is a protocol gateway with its own bus address.
- FOUNDATION Fieldbus uses H1 interface cards or linking devices on the host side, a power conditioner on the segment, and segment protectors or field barriers on the trunk-to-spur transition.
- Exactly two terminators are required per segment, one at each end of the trunk. Each is 100 Ω in series with 1 µF.
- The transmitter drives a current into the combined terminator load of about 50 Ω, so terminator count directly sets the signal amplitude.
- SPDs add series resistance and capacitance to the segment. They must be included in the voltage-drop, signal-integrity, and intrinsic-safety budgets.
- Surge protection depends as much on low-impedance equipotential bonding and short earth leads as on the SPD itself.
- Component values in this material are indicative. Always use the certified parameters and datasheets of the actual products, and note that behavior can vary by vendor and standard edition.

### Component Roles at a Glance

| Component | Primary function | Typical location | Main design concern |
| --- | --- | --- | --- |
| DP/PA segment coupler | RS-485 to IEC 61158-2 conversion plus power | Marshalling cabinet or remote I/O | Baud-rate limit, supply current, Ex rating |
| DP/PA link | Gateway between a fast DP network and one or more PA segments | Cabinet | Address mapping, cycle time, redundancy |
| H1 interface or linking device | Connects H1 segment to FF host or HSE network | Cabinet | Segment count, macrocycle |
| Power conditioner (impedance-matching power supply) | Supplies DC and isolates the supply from the signal band | Cabinet | High signal-band impedance, current rating |
| Segment protector or field barrier | Spur short-circuit limiting, optional Ex ia spur conversion | Field junction box | Spur current limit, drop, certification |
| Terminator | AC termination (100 Ω + 1 µF) | Both trunk ends | Exactly two per segment |
| SPD | Limits transient overvoltage | Building entry, cabinet, junction box, device | Series resistance, capacitance, Ex parameters, bonding |

(svg_diagram) of a fieldbus segment with coupler, terminators, and surge protection:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 400" width="960" height="400" font-family="Arial, sans-serif" font-size="13">
<rect width="960" height="400" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Segment Coupler, Terminators, and SPD Placement (svg_diagram)</text>
<rect x="20" y="120" width="130" height="100" fill="#e8f0fe" stroke="#333333" stroke-width="2" />
<text x="85" y="162" text-anchor="middle" fill="#111111">Controller /</text>
<text x="85" y="180" text-anchor="middle" fill="#111111">DP master or</text>
<text x="85" y="198" text-anchor="middle" fill="#111111">H1 host</text>
<line x1="150" y1="170" x2="190" y2="170" stroke="#333333" stroke-width="3" />
<text x="170" y="158" text-anchor="middle" fill="#444444" font-size="11">host link</text>
<rect x="190" y="110" width="150" height="120" fill="#fff4e0" stroke="#333333" stroke-width="2" />
<text x="265" y="150" text-anchor="middle" fill="#111111">Segment coupler</text>
<text x="265" y="168" text-anchor="middle" fill="#111111">+ power conditioner</text>
<text x="265" y="190" text-anchor="middle" fill="#111111">Terminator T1</text>
<text x="265" y="208" text-anchor="middle" fill="#111111">(integrated)</text>
<line x1="340" y1="170" x2="700" y2="170" stroke="#1a56c4" stroke-width="5" />
<text x="520" y="150" text-anchor="middle" fill="#1a56c4">Trunk (Type A, shielded twisted pair)</text>
<rect x="365" y="145" width="60" height="50" fill="#fde8e8" stroke="#b71c1c" stroke-width="2" />
<text x="395" y="174" text-anchor="middle" fill="#111111">SPD 1</text>
<line x1="395" y1="195" x2="395" y2="250" stroke="#b71c1c" stroke-width="2" />
<text x="395" y="268" text-anchor="middle" fill="#b71c1c" font-size="11">bonding bar</text>
<line x1="470" y1="70" x2="470" y2="300" stroke="#777777" stroke-width="2" stroke-dasharray="8,6" />
<text x="460" y="88" text-anchor="end" fill="#555555" font-size="11">Inside structure (LPZ 1)</text>
<text x="480" y="88" fill="#555555" font-size="11">Outdoor run (LPZ 0B)</text>
<rect x="590" y="145" width="60" height="50" fill="#fde8e8" stroke="#b71c1c" stroke-width="2" />
<text x="620" y="174" text-anchor="middle" fill="#111111">SPD 2</text>
<line x1="620" y1="195" x2="620" y2="250" stroke="#b71c1c" stroke-width="2" />
<text x="620" y="268" text-anchor="middle" fill="#b71c1c" font-size="11">local bonding</text>
<rect x="700" y="120" width="140" height="100" fill="#f3e8ff" stroke="#333333" stroke-width="2" />
<text x="770" y="162" text-anchor="middle" fill="#111111">Field barrier /</text>
<text x="770" y="180" text-anchor="middle" fill="#111111">segment protector</text>
<text x="770" y="198" text-anchor="middle" fill="#111111">(spur limiting)</text>
<line x1="840" y1="170" x2="870" y2="170" stroke="#333333" stroke-width="3" />
<rect x="870" y="150" width="60" height="40" fill="#fff4e0" stroke="#333333" stroke-width="2" />
<text x="900" y="175" text-anchor="middle" fill="#111111">T2</text>
<line x1="725" y1="220" x2="725" y2="290" stroke="#2e7d32" stroke-width="3" />
<line x1="770" y1="220" x2="770" y2="290" stroke="#2e7d32" stroke-width="3" />
<line x1="815" y1="220" x2="815" y2="290" stroke="#2e7d32" stroke-width="3" />
<rect x="700" y="290" width="50" height="36" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="725" y="313" text-anchor="middle" fill="#111111">Dev 1</text>
<rect x="745" y="290" width="50" height="36" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="770" y="313" text-anchor="middle" fill="#111111">Dev 2</text>
<rect x="790" y="290" width="50" height="36" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="815" y="313" text-anchor="middle" fill="#111111">Dev 3</text>
<text x="770" y="350" text-anchor="middle" fill="#444444">Short-circuit-protected spurs (one device per spur preferred)</text>
<text x="480" y="385" text-anchor="middle" fill="#444444">T1 and T2: 100 Ω + 1 µF terminators, one at each trunk end. SPDs add series resistance and capacitance to the segment.</text>
</svg>

### Segment Couplers

#### Coupler Families

| Family | Network | Role | Notes |
| --- | --- | --- | --- |
| Non-Ex DP/PA segment coupler | PROFIBUS | RS-485 to 31.25 kbit/s conversion, 24 V-class segment power | For safe areas or Ex e style installations |
| Ex [i] DP/PA segment coupler | PROFIBUS | Same, with intrinsically safe segment output | FISCO or entity parameters, lower segment current |
| DP/PA link (gateway) | PROFIBUS | Protocol-processing gateway to one or more couplers | Has its own DP address |
| H1 interface card or H1 gateway | FOUNDATION Fieldbus | Host connection to H1 segment | Combined with an external power conditioner |
| Linking device | FOUNDATION Fieldbus | H1 to High Speed Ethernet (HSE) bridge | Often hosts several H1 ports |
| Power conditioner or power hub | Both | Segment power with high signal-band impedance | Often hosts one terminator and diagnostics |
| Segment protector | Both | Short-circuit-limited spurs on a non-IS trunk | Per-spur current limiting |
| Field barrier (high-energy trunk concept) | Both | Ex e or non-IS trunk to Ex ia spurs | Spur outputs certified for Ex ia |

#### DP/PA Segment Coupler Versus DP/PA Link

A **PROFIBUS DP/PA segment coupler** performs physical-layer conversion only. It converts the RS-485 signal of the PROFIBUS DP network into the IEC 61158-2 Type 1 signal and supplies power to the PA segment. It has no bus address and is transparent to telegrams, so PA devices appear to the DP master as ordinary DP slaves.

A **DP/PA link** is a gateway with its own DP slave address. It acts as the master of its PA side and runs the PA network independently of the DP baud rate.

| Aspect | Segment coupler | Link (gateway) |
| --- | --- | --- |
| Function | Physical-layer converter | Protocol-processing gateway |
| Bus address | None (transparent) | One DP address |
| DP-side baud rate | Limited, commonly 45.45 kbit/s, with some types supporting 93.75 kbit/s or higher | Up to 12 Mbit/s on the DP side (vendor-dependent) |
| Effect on DP cycle | Whole DP network runs at the coupler's baud rate | PA activity is decoupled from DP speed |
| Typical use | Small PA installations, few segments | Large, fast, or mixed DP/PA networks |
| Redundancy options | Redundant coupler pairs (vendor-specific) | Redundant link modules (vendor-specific) |

Because couplers force the whole DP segment to a low baud rate, a plant that needs fast DP communication generally uses links. Some designs place couplers behind a link, with the link running DP at a high rate and the couplers operating at a lower internal rate.

**Indicative coupler electrical data** (vendor and certificate dependent):

| Coupler type | Segment output | Typical use |
| --- | --- | --- |
| Non-Ex coupler | Up to about 400 mA, with roughly 19 V or more at full load | Safe area, large segments |
| Ex [i] IIC (FISCO) coupler | About 13.5 V, about 100–110 mA | Gas group IIC, strict energy limit |
| Ex [i] IIB coupler | About 13.5 V, about 230–250 mA | Gas group IIB, more devices |

The coupler's PA side includes an integrated terminator on most designs. Check the coupler datasheet to see whether it can be switched off, and never add a second terminator at the coupler.

#### FOUNDATION Fieldbus Host and Power Components

FOUNDATION Fieldbus H1 has no protocol-transparent coupler equivalent. Instead the host system connects to each segment through an **H1 interface card** or a **linking device**, and the segment is powered by a separate **power conditioner**.

The power conditioner has two roles:

- It delivers regulated DC power to the segment, typically 19–32 V in non-IS installations.
- It presents a high impedance to the communication band, so that it does not short out the signal. The requirement is commonly specified as roughly 3 kΩ or more across the signal band, with the exact figure defined in IEC 61158-2 and the host vendor's specification.

Many conditioners also host one of the two terminators and offer redundant operation, so a single conditioner failure does not drop the segment.

#### Segment Protectors and Field Barriers

The trunk-to-spur junction is where a single device fault can otherwise collapse the whole segment. Two component types address this:

- A **segment protector** (short-circuit-protected junction box) limits the current into each spur. If a device or spur cable shorts, the protector isolates that spur and the rest of the segment keeps working.
- A **field barrier** additionally converts a non-IS (for example Ex e) trunk into **Ex ia** spurs. Each spur output is certified for intrinsic safety, so devices in Zone 0/1 can be connected, and live work on the spur can often be performed without a gas-free permit, subject to site rules and the certificates.

| Property | Segment protector | Field barrier |
| --- | --- | --- |
| Trunk side | Non-IS | Non-IS, usually Ex e |
| Spur side | Short-circuit limited, not necessarily IS | Ex ia FISCO or entity |
| Typical spur current | Roughly 40–60 mA limit, vendor-specific | Roughly 40–60 mA, certificate-dependent |
| Series drop on the trunk | Small but non-zero | Small but non-zero |
| Typical spur count | 4, 6, 8, or 12 | 4, 6, 8, or 12 |
| Diagnostics | Spur status LEDs, optional remote reporting | Same, with Ex status |

The **high-energy trunk** concept (also called Ex e trunk with Ex i spurs) lets a segment have many devices on a long trunk, because the trunk is not limited by FISCO energy limits. Only the individual spurs are energy-limited.

**Key design rules for protectors and barriers:**

1. Include the series voltage drop of the protector or barrier in the segment voltage budget.
2. Confirm the combined spur current of all active spurs does not exceed the trunk supply capacity, including short-circuit situations that may trigger current limiting.
3. Verify the cable length and capacitance limits of each spur against the certificate.
4. Keep spurs to one device each whenever possible.
5. Confirm that the certified spur parameters (Uo, Io, Po, Co, Lo) are compatible with every device connected.

#### Redundancy and Diagnostics

- **Redundant couplers or power conditioners** are used so a single failure does not interrupt the segment. They must decouple their outputs (diode-OR or purpose-built redundant circuits) so that one failed unit does not load the other.
- **Diagnostic couplers and power hubs** monitor segment voltage, current, signal amplitude, and noise, and can raise alarms before degradation causes a communication loss.
- Remote reporting of spur short circuits helps maintenance teams locate faults quickly.

#### Coupler Selection Flow

```mermaid
flowchart TD
    A[Define network: PROFIBUS PA or FOUNDATION Fieldbus] --> B{PROFIBUS PA?}
    B -- Yes --> C{Fast DP network or many segments?}
    C -- Yes --> D[Use DP/PA link with couplers behind it]
    C -- No --> E[Use DP/PA segment coupler]
    B -- No --> F[Use H1 interface card or linking device plus power conditioner]
    D --> G{Hazardous area devices on segment?}
    E --> G
    F --> G
    G -- Ex ia directly on trunk --> H[Select FISCO or entity Ex coupler or supply]
    G -- Ex ia spurs only --> I[Select Ex e trunk with field barriers]
    G -- No --> J[Select non-Ex coupler or conditioner with segment protectors]
    H --> K[Check current budget and voltage drop]
    I --> K
    J --> K
    K --> L{Redundancy required?}
    L -- Yes --> M[Add redundant couplers or conditioners]
    L -- No --> N[Confirm terminator placement and surge protection]
    M --> N
```

### Terminators

#### Purpose and Construction

A fieldbus terminator is a passive network that terminates the cable at each end with its approximate characteristic impedance in the signal band, while blocking DC so it does not load the power supply. The IEC 61158-2 Type 1 terminator is:

- A resistor of **100 Ω ±2%** in series with
- A capacitor of **1 µF ±20%**.

The capacitor blocks DC and has a small reactance in the signal band. At the 31.25 kHz bit rate:

$$X_C = \frac{1}{2\pi f C} = \frac{1}{2\pi \times 31250 \times 10^{-6}} \approx 5.09\ \Omega$$

The magnitude of the terminator impedance is therefore:

$$|Z_T| = \sqrt{R^2 + X_C^2} = \sqrt{100^2 + 5.09^2} \approx 100.13\ \Omega$$

#### Why Exactly Two Terminators

The transmitter behaves as a current source. It modulates the segment current by about 15–20 mA peak-to-peak. The resulting signal voltage is that current multiplied by the AC load impedance. With two terminators in parallel, each about 100 Ω, the load is about 50 Ω:

$$V_{pp} = I_{pp} \times \frac{|Z_T|}{n}$$

where $n$ is the number of terminators on the segment. For $n=2$ and $I_{pp}$ of 15–20 mA, $V_{pp}$ is about 0.75–1.0 V, which is the nominal transmit amplitude.

| Terminator count $n$ | Load impedance | Signal at transmitter ($I_{pp}$ = 15–20 mA) | Effect |
| --- | --- | --- | --- |
| 0 | Very high (open) | Excessive, limited by transmitter compliance | Strong reflections, distortion |
| 1 | About 100 Ω | About 1.5–2.0 V | Signal too large, reflections at the open end |
| 2 | About 50 Ω | About 0.75–1.0 V | Correct |
| 3 | About 33 Ω | About 0.50–0.67 V | Signal too low, marginal noise margin |
| 4 | About 25 Ω | About 0.38–0.50 V | Receivers may fail to decode reliably |

The receiver minimum is about 0.15 V peak-to-peak, so an extra terminator may not immediately kill communication. It erodes the noise margin and often shows up as intermittent faults, which makes it a classic commissioning error.

#### Terminator Placement Rules

- Place one terminator at **each physical end of the trunk**.
- One terminator is usually integrated in the coupler or power conditioner. The other is at the far end, typically in the last junction box, in a field barrier, or in a device with a switchable terminator.
- Never place a terminator on a spur.
- In a tree topology, the far terminator belongs at the end of the trunk, not at each spur.
- The power supply may sit anywhere along the trunk, but its position does not remove the need for a terminator at each trunk end. Confirm the total terminator count after any modification, because devices with internal switchable terminators are a common source of an extra terminator.
- When a segment is extended or a device is moved, re-check the terminator positions.

#### Terminator Types

| Type | Location | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Integrated in coupler or conditioner | Cabinet end | No extra part, always present | Cannot be moved, count must be known |
| Switchable terminator in junction box or field barrier | Trunk end in the field | Easy to enable or disable during extension | Left ON by mistake leads to extra terminators |
| Plug-in or screw-in terminator | Any terminal block | Flexible, replaceable | Can be forgotten or lost |
| Device-integrated terminator | Field device | No extra hardware | Device removal removes the terminator, so avoid at the trunk end unless intended |
| Automatic terminator (vendor-specific) | Junction box | Reduces configuration errors | Behavior depends on product, so check the datasheet |

#### Terminators in Hazardous Areas

- In an Ex ia circuit, a terminator located in the hazardous area must be covered by the system's intrinsic-safety documentation. Under FISCO, a terminator with a resistance of 90–100 Ω and a capacitance up to 2.2 µF is permitted. Confirm the exact values against IEC 60079-27 and the certificates of the actual components.
- The terminator in the junction box or field barrier is usually part of the certified component. Do not substitute an uncertified part.

#### PROFIBUS DP Side Termination

The DP side of a DP/PA coupler or link uses an RS-485 bus. That bus requires its own termination at both ends of the DP segment. The standard PROFIBUS RS-485 termination is a network of a pull-up resistor (about 390 Ω to +5 V), a line resistor (about 220 Ω between A and B), and a pull-down resistor (about 390 Ω to ground). It is separate from the 100 Ω + 1 µF terminators of the PA segment, and mixing them up is a common mistake.

#### Verifying Terminators

- **DC resistance** is not useful for checking terminators, because the series capacitor blocks DC.
- **Capacitance check.** With the power supply and all devices disconnected, measure capacitance between the two conductors. Two terminators in parallel give about 2 µF nominal, and with the ±20% tolerance a reading around 1.6–2.4 µF plus a small cable contribution suggests two terminators are present. A reading near 1 µF suggests one, and near 3 µF suggests three. Cable capacitance depends on the cable and length, and the exact method and limits depend on the vendor's procedure.
- **Signal amplitude.** An online diagnostic module or fieldbus analyzer shows the signal level at the devices. Commonly, about 350–700 mV peak-to-peak at the device is regarded as healthy.
- **Waveform inspection** with an oscilloscope can show reflections and ringing from missing or extra terminators.

**Example**

The following script computes the terminator impedance and the transmit amplitude for different terminator counts.

```python
import math

R_T = 100.0        # ohm
C_T = 1.0e-6       # farad
F_SIG = 31250.0    # Hz
I_PP_MIN = 0.015   # A, lower end of transmit current swing
I_PP_MAX = 0.020   # A, upper end of transmit current swing

x_c = 1.0 / (2.0 * math.pi * F_SIG * C_T)
z_t = math.hypot(R_T, x_c)

print(f"Xc = {x_c:.2f} ohm, |Zt| = {z_t:.2f} ohm")
for n in (1, 2, 3):
    z_load = z_t / n
    v_min = I_PP_MIN * z_load
    v_max = I_PP_MAX * z_load
    print(f"n={n}: load = {z_load:.2f} ohm, Vpp = {v_min:.2f}-{v_max:.2f} V")
```

**Output**

```text
Xc = 5.09 ohm, |Zt| = 100.13 ohm
n=1: load = 100.13 ohm, Vpp = 1.50-2.00 V
n=2: load = 50.06 ohm, Vpp = 0.75-1.00 V
n=3: load = 33.38 ohm, Vpp = 0.50-0.67 V
```

The script treats the load as a simple impedance magnitude. Real segments also include cable and device loading, so measured amplitudes will differ somewhat.

### Surge Protection

#### Threat Model

Fieldbus electronics operate at low voltage and are sensitive to transients. The main sources of overvoltage are:

- **Direct lightning strikes** to a structure or its lightning protection system, which raise the potential of the local earth.
- **Induced surges**: magnetic coupling into cable loops from nearby lightning currents, which is the most common cause of field-device damage on long cable runs.
- **Ground potential rise** between two buildings or units with separate earth systems, which drives current through the cable shield and conductors.
- **Switching transients** from large inductive loads, motors, and power switchgear.
- **Electrostatic discharge and electrical fast transients** at lower energy.

Long trunks between buildings, tank farms, and outdoor pipe racks are the typical high-risk runs. Device-level immunity (for example the 1 kV line-to-earth level of the IEC 61000-6-2 industrial immunity standard for long signal lines, tested with the IEC 61000-4-5 combination wave) is far below the energy of lightning-induced surges, so SPDs are used in addition to the built-in immunity.

#### Lightning Protection Zones

The lightning protection zone concept of IEC 62305 divides an installation into zones with progressively lower surge exposure:

| Zone | Description | SPD implication |
| --- | --- | --- |
| LPZ 0A | Exposed to direct strikes and the full field | Cables should not run here without protection |
| LPZ 0B | Protected from direct strikes, full electromagnetic field | Outdoor cable runs under the rack or shielding |
| LPZ 1 | Inside a structure, surge currents limited by SPDs at the boundary | First SPD stage at the entry |
| LPZ 2 and above | Further reduced exposure, inside cabinets | Fine-protection stage near equipment |

SPDs are installed at each zone boundary that the cable crosses, so the energy is diverted progressively and each stage stays within its rating.

#### SPD Technologies

| Technology | Response | Energy capability | Capacitance | Notes |
| --- | --- | --- | --- | --- |
| Gas discharge tube (GDT) | Relatively slow, tens of ns to µs | Very high, suitable for lightning currents | Very low | Sparkover voltage typically well above the circuit voltage, so not a tight clamp. Follow-on current is not an issue at fieldbus voltages |
| Metal oxide varistor (MOV) | Fast, tens of ns | High | Moderate to high | Ages with repeated surges and has leakage. Used mainly on power circuits |
| TVS (silicon avalanche) diode | Very fast, near-instantaneous | Low | Low to moderate | Tight clamping, protects sensitive electronics. Needs coarse stage upstream |
| Series impedance (resistor or inductor) | Not a clamp | Dissipates or decouples energy | Not applicable | Decouples stages so the fast stage does not take the full surge |
| Multi-stage hybrid | Combines the above | High | Low to moderate | GDT for energy, series impedance for decoupling, TVS for fine clamping. Typical for fieldbus SPDs |

Typical qualitative values are given. Use manufacturer datasheets for actual numbers.

#### SPD Test Categories and Ratings

Signal-line SPDs are tested and classified according to IEC 61643-21 and applied per IEC 61643-22. Commonly used categories include:

- **Category D1**: lightning impulse current, 10/350 µs waveform, for protection at structure entry with the highest energy.
- **Category C2**: fast surge, 8/20 µs waveform, for fine protection nearer to equipment.

Key rating parameters:

| Parameter | Meaning | Selection guidance |
| --- | --- | --- |
| Maximum continuous operating voltage $U_c$ | Highest voltage the SPD may carry continuously | Above the highest voltage the circuit can reach: the supply maximum for non-IS segments, and the barrier output voltage (limited to 17.5 V for FISCO) for IS segments |
| Voltage protection level $U_p$ | Residual voltage during a surge | Below the device's surge withstand voltage |
| Nominal discharge current $I_n$ (8/20 µs) | Surge current the SPD withstands repeatedly | Matched to the lightning risk assessment |
| Lightning impulse current $I_{imp}$ (10/350 µs) | Energy rating for D1 | Required for entry-point SPDs |
| Nominal current $I_L$ | Continuous load current through the SPD | At least the segment current, including all devices |
| Series resistance per conductor | Added DC resistance | Included in the voltage-drop budget |
| Line-to-line and line-to-ground capacitance | Added capacitive load | Must be small enough not to degrade the signal |
| Bandwidth or data-rate rating | Frequency range where signal loss is acceptable | Must cover 31.25 kbit/s fieldbus signaling |
| Ex parameters ($C_i$, $L_i$, certification) | Intrinsic safety data | Counted in the Ex ia budget |

#### Fieldbus-Specific SPD Considerations

1. **Voltage-drop contribution.** SPDs usually include series elements, typically a few ohms per conductor. These are in the DC path of the segment current, so they consume part of the 9 V device minimum margin. The drop is:

$$\Delta V_{SPD} = I_{seg} \times R_{SPD,loop}$$

where $R_{SPD,loop}$ is the sum of the series resistances of both conductors and of all SPDs in the segment.

2. **Capacitance and signal integrity.** SPD capacitance adds to the cable and device capacitance. It should be small enough that edge distortion remains acceptable, and the manufacturer must confirm suitability for 31.25 kbit/s.
3. **Intrinsic safety.** In an Ex ia circuit the SPD must be certified or otherwise accepted for use in the circuit, and its $C_i$ and $L_i$ must be added to the cable and device values in the FISCO or entity calculation. Intrinsically safe circuits must withstand a 500 V AC insulation test to earth. An SPD from line to earth must therefore not break down below that level, which is why GDTs with a high sparkover voltage are typically used on the earth connection of IS circuits, rather than low-voltage varistors or TVS diodes directly to earth.
4. **Shield handling.** The shield carries a substantial part of any surge current. Bond the shield to the equipotential bonding system where the cable enters a structure, and connect the SPD earth terminal to the same bonding point. The shield-grounding policy of the segment (single-point or capacitive grounding at other points) must be considered. A surge-capable path to earth, such as a GDT or capacitor with adequate rating, can be used where direct grounding would create a ground loop. Practices differ and should follow the site's earthing philosophy.
5. **Coordination.** Where the coarse and fine stages come from different products, confirm energy coordination with the manufacturer, and add decoupling impedance or cable length as the datasheet requires. Many fieldbus SPD modules contain a coordinated multi-stage circuit so no extra decoupling is needed.
6. **Maintenance.** SPDs degrade with surge exposure. Choose plug-in modules with a status indicator or remote signalling, inspect them periodically, and replace them after a known strike.

#### Placement Strategy

| Location | Purpose | Typical SPD |
| --- | --- | --- |
| Cable entry into a building or cabinet room (LPZ 0B to 1) | Divert the bulk of the surge energy | Coarse protection, D1 or high-rated C2 |
| At the coupler or power conditioner | Protect the host interface and segment supply | Fine protection, C2 |
| At a field junction box serving outdoor devices | Protect devices and local protectors | Fine protection near the device group |
| At the field device | Last line of defense, often built into the device | Integrated or inline SPD |
| Between buildings | Reduce reliance on SPDs for long exposed runs | Fiber-optic media converters where practical |

For long inter-building runs, fiber-optic links remove the galvanic path altogether and are a standard alternative to relying only on SPDs. This is a design option and depends on available hardware and site practice.

Additional placement guidance:

- Keep protected and unprotected cable sections physically separate, so surge energy cannot couple from the unprotected side to the protected side.
- Install the SPD as close as practical to the point where the cable enters the protected zone.
- Do not rely on a single SPD to protect several buildings.

#### Bonding and Earth Leads

An SPD only works if its earth connection is low-impedance. The voltage developed across an earth lead during a surge is:

$$V = L \frac{di}{dt}$$

A typical conductor has an inductance of roughly 1 µH per metre. For a surge current rising at 1 kA/µs, each metre of lead therefore adds about 1 kV on top of the SPD's clamping voltage, so long earth leads can defeat the protection. Practical rules:

- Keep the SPD earth lead as short and straight as possible, ideally well under 0.5 m [Inference: a commonly used rule of thumb, not a standard limit].
- Connect SPD earth points to a common equipotential bonding bar with a low-impedance connection.
- Bond the cabinet, cable trays, structure steel, and lightning protection system into a common meshed equipotential system.

#### Voltage-Drop Impact of SPDs

**Example**

A segment has these properties:

- Supply: 19 V minimum
- Trunk: 800 m of Type A cable, loop resistance 44 Ω/km at 20 °C, cable at 60 °C
- Segment current: 216 mA (all devices at the far end, worst case)
- Two SPDs in series with the trunk (one at each end of the outdoor run), each with 2 Ω series resistance per conductor, so 4 Ω loop resistance each and 8 Ω total
- Device minimum operating voltage: 9 V

```python
R_LOOP_20C = 44.0     # ohm/km, Type A loop resistance at 20 C
ALPHA = 0.00393       # copper temperature coefficient (1/C)

def temp_factor(t_c):
    return 1.0 + ALPHA * (t_c - 20.0)

def segment_voltage(v_ps, trunk_m, i_a, t_c, spd_loop_ohm_total):
    d_trunk = i_a * R_LOOP_20C * temp_factor(t_c) * trunk_m / 1000.0
    d_spd = i_a * spd_loop_ohm_total
    return v_ps - d_trunk - d_spd, d_trunk, d_spd

V_PS, TRUNK_M, I_SEG, T_C = 19.0, 800.0, 0.216, 60.0

for label, r_spd in (("Without SPDs", 0.0),
                     ("With 2 SPDs (4.0 ohm loop each)", 8.0)):
    v, dt, ds = segment_voltage(V_PS, TRUNK_M, I_SEG, T_C, r_spd)
    status = "PASS" if v >= 9.0 else "FAIL"
    print(f"{label}: V_dev = {v:.2f} V "
          f"(trunk {dt:.2f} V, SPD {ds:.2f} V) -> {status}")

v0, dt0, _ = segment_voltage(V_PS, TRUNK_M, I_SEG, T_C, 0.0)
r_max_total = (v0 - 9.0) / I_SEG
print(f"Max total SPD loop resistance for >= 9 V: {r_max_total:.2f} ohm")
print(f"Max per SPD if two are equal: {r_max_total / 2:.2f} ohm")
```

**Output**

```text
Without SPDs: V_dev = 10.20 V (trunk 8.80 V, SPD 0.00 V) -> PASS
With 2 SPDs (4.0 ohm loop each): V_dev = 8.47 V (trunk 8.80 V, SPD 1.73 V) -> FAIL
Max total SPD loop resistance for >= 9 V: 5.56 ohm
Max per SPD if two are equal: 2.78 ohm
```

**Conclusion** of the example: a segment that passes without surge protection can fail once SPD series resistance is included. The remedy is to select SPDs with lower series resistance, reduce segment current or trunk length, raise the supply voltage within limits, or split the segment. The 8.47 V result is based on assumed SPD resistances and ignores any temperature dependence of that resistance, so use the datasheet values in a real design.

### Installation and Commissioning Checklist

| Check | Expected result |
| --- | --- |
| Coupler type and baud rate match the host network | DP baud rate within coupler limit |
| Terminator count | Exactly two, at the trunk ends |
| Segment capacitance (supply and devices disconnected) | About 2 µF nominal plus cable contribution, within tolerance |
| Device terminal DC voltage | At least 9 V at the worst-case device |
| Signal amplitude at devices | Commonly about 350–700 mV peak-to-peak |
| Noise level | Commonly below about 75 mV peak-to-peak |
| Shield continuity and grounding | Continuous, consistent with the site policy |
| SPD earth connection | Short, low-impedance, bonded to the equipotential bar |
| SPD status indicators | Healthy, no tripped modules |
| Ex documentation | SPD, terminator, and barrier parameters included in the Ex calculation |
| Spur short-circuit behavior | Protector isolates one spur without disturbing others |
| Redundancy test | Failover of coupler or conditioner does not interrupt communication |

Acceptance limits are set by the project and the host vendor. The values above are commonly used reference values.

### Common Errors

| Error | Consequence | Prevention |
| --- | --- | --- |
| Terminator on a spur | Distortion, reflections | Terminate only at the trunk ends |
| Extra terminator from a switchable device or junction box | Low signal amplitude, intermittent faults | Audit terminator count after every change |
| Missing terminator | Reflections, excessive amplitude | Confirm both ends are terminated |
| Using a segment coupler at a high DP baud rate | Communication fails | Match the baud rate, or use a link |
| Ignoring SPD series resistance in the voltage budget | Device voltage below 9 V | Add SPD resistance to the calculation |
| Long SPD earth leads | Poor protection, high residual voltage | Short leads, bond to a common bar |
| SPD not certified for the Ex circuit | Loss of intrinsic safety | Use certified components and add $C_i$ and $L_i$ |
| Shield used as a surge path into equipment | Damage to devices | Bond the shield at the structure entry and protect the conductors |
| Relying on one SPD for several buildings | Insufficient protection | Protect at each zone boundary |
| No maintenance of SPDs | Hidden failure, no protection after a strike | Periodic inspection, replace after known strikes |
| Mixing the DP RS-485 terminator with the PA terminator | Wrong termination on one side | Treat the DP and PA sides separately |

### Conclusion

Segment couplers, terminators, and surge protection are the supporting infrastructure that makes a fieldbus segment work in practice. The coupler choice, DP/PA coupler or link, power conditioner, and segment protector or field barrier, sets the host interface, the power capacity, the baud-rate limits, and the fault containment. Exactly two terminators of 100 Ω + 1 µF set the load impedance and signal amplitude. Surge protection must be designed as a system of staged SPDs, short low-impedance bonding, and shield handling, with SPD series resistance, capacitance, and intrinsic-safety parameters counted in the segment budgets. Component behavior can vary with vendor, product revision, and standard edition, so confirm all limits against the manufacturer's certificates and datasheets.

### Related Topics

- IEC 61158-2 Type 1 physical layer signal characteristics and Manchester encoding
- Fieldbus segment trunk, spur, power, and voltage-drop calculation
- FISCO and FNICO intrinsic safety models (IEC 60079-27) and entity parameters
- High-energy trunk (Ex e) with Ex i spur architecture
- PROFIBUS DP RS-485 physical layer and termination
- DP/PA links, redundancy, and device-address mapping
- FOUNDATION Fieldbus linking devices, HSE, and macrocycle scheduling
- IEC 62305 lightning protection zones and risk assessment
- IEC 61643-21 and IEC 61643-22 SPD testing and selection
- Equipotential bonding, grounding, and shield-earthing practice
- Online physical-layer diagnostics and fieldbus analyzers
- Fiber-optic media conversion for inter-building fieldbus runs
- Ethernet-APL as a successor to 31.25 kbit/s fieldbus cabling