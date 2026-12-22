## FOUNDATION Fieldbus H1 Physical Layer


### Scope and Terminology

This reference covers the FOUNDATION Fieldbus (FF) H1 physical layer: signaling, coding, cabling, topology, power distribution, termination, intrinsic safety, installation, and commissioning measurements.

- **FOUNDATION Fieldbus H1:** The low-speed (31.25 kbit/s) process-automation fieldbus of the FieldComm Group (formed from the Fieldbus Foundation and HART Communication Foundation). H1 supports field-based control through function blocks executing in the devices.
- **Physical layer (PhL):** In the FF protocol stack, the layer that encodes, transmits, and receives bits on the medium. H1 uses the IEC 61158-2 Type 1 physical layer, also standardized for the ISA-50.02 fieldbus. The same physical layer is used by PROFIBUS PA (where it is called MBP).
- **MAU (Medium Attachment Unit):** The circuitry that couples a device to the medium, including the transmitter, receiver, and power interface.
- **MDS (Medium Dependent Sublayer):** The part of the physical layer that handles encoding and frame delimiting.
- **Manchester encoding:** A self-clocking line code with a mid-bit transition for every bit.
- **Trunk:** The main cable from the host-side power supply and coupler (or the junction box) to the last distribution point.
- **Spur (drop):** A branch cable from a trunk coupler or junction box to a field device.
- **Fieldbus power supply:** A power conditioner (with an impedance that is high at the signaling frequencies) that supplies DC to the segment without shorting the communication signal.
- **Terminator:** A 100 Ω resistor in series with a 1 µF capacitor at each end of the trunk.
- **Link Active Scheduler (LAS):** The device that schedules communication on an H1 segment. Its behavior sits above the physical layer.
- **FISCO / FNICO:** Simplified intrinsically safe and non-incendive concepts for fieldbus segments (IEC 60079-27, IEC 60079-11, IEC 60079-14).
- **Standards:** IEC 61158-2 (physical layer), IEC 61784-1 (CPF 1 profile for FF), ISA-50.02 (historical), IEC 60079-11, -14, -25, -27 (Ex), and FieldComm Group documents such as *FF-816 31.25 kbit/s Physical Layer Profile* and the *Wiring and Installation 31.25 kbit/s, Voltage-Mode, Wire Medium Application Guide* (AG-140). [Unverified: document numbers and revisions vary by source, so check the current FieldComm Group catalogue.]

Numeric limits below are commonly published values. Actual limits depend on cable, devices, power supplies, and Ex certification, so confirm them against manufacturer data sheets and certificates. Behavior may vary between devices and firmware versions.

---

### H1 Position in the FF Architecture

```mermaid
flowchart TD
    UL["User layer: function blocks, resource and transducer blocks, DD"] --> AL["Application layer: FMS and FAS"]
    AL --> DLL["Data link layer: LAS, DLPDU, scheduled and unscheduled traffic"]
    DLL --> PHL["Physical layer: IEC 61158-2 Type 1, 31.25 kbit/s Manchester, bus powered"]
    PHL --> MED["Medium: shielded twisted pair, tree or bus topology"]
```

| FF layer | Role | Typical content |
| --- | --- | --- |
| User layer | Application behavior | Function blocks (AI, AO, PID, and others), device description |
| Application layer (FMS / FAS) | Object access and services | Read, write, publish and subscribe |
| Data link layer (DLL) | Medium access control | LAS scheduling, token (permission to transmit), time distribution |
| Physical layer | Bit-level transmission | Encoding, frame delimiting, preamble, power coupling |

The H1 physical layer is a **voltage-mode, current-signaling** system: transmitting devices modulate their supply current, and receivers detect the resulting voltage across the segment's terminated impedance.

---

### Signaling and Encoding

#### Key Parameters

| Parameter | Value |
| --- | --- |
| Bit rate | 31.25 kbit/s ± 0.2 % |
| Bit time | 32 µs |
| Line code | Manchester biphase-L (IEC 61158-2 convention) |
| Signaling method | Current modulation by the transmitter, voltage sensed at the receiver |
| Transmitter modulation current | ±9 mA (that is, 18 mA peak-to-peak) around the device quiescent current, a standard value for the voltage-mode wire medium |
| Transmit voltage amplitude | 0.75 – 1.0 V peak-to-peak (into the standard 50 Ω test load) |
| Receiver sensitivity | Detects signals down to about 0.15 V peak-to-peak |
| Maximum receive amplitude | About 1.0 V peak-to-peak |
| Bus supply voltage (non-Ex) | Typically 9 – 32 V DC at the device |
| Polarity | Many devices are polarity-insensitive, depending on the device and the coupler |
| Stations per segment | Up to 32 (fewer in practice for power or Ex reasons) |
| Maximum number of network addresses | 240 usable device addresses on the link [Inference: addressing ranges are defined at the data link layer, with practical limits much lower per segment] |

[Inference: exact receiver and transmitter limits are defined in IEC 61158-2. Use the standard and the tester's pass/fail bands for acceptance.]

#### Manchester Encoding

Every bit cell contains a transition at its midpoint. The direction of the transition identifies the bit value, and this makes the signal self-clocking with no DC component. Because the signal has no DC content, the same pair can carry DC power.

Bit time at the specified rate:

$$T_{bit} = \frac{1}{31250\ \text{bit/s}} = 32\ \mu s$$

Fundamental signaling frequencies:

$$f_{1} = \frac{1}{T_{bit}} = 31.25\ \text{kHz} \quad (\text{alternating-pair pattern}), \qquad f_{0} = \frac{1}{2\,T_{bit}} \approx 15.6\ \text{kHz}$$

A sequence of identical bits produces a 31.25 kHz square wave, and an alternating sequence produces 15.625 kHz. The signal energy therefore centers around 15 – 40 kHz, which is why cable attenuation specifications are given at 39 kHz (1.25 times the bit rate).

[Unverified: Manchester polarity conventions (which edge is logic 0 and which is logic 1) differ between textbook descriptions. At waveform level, rely on the polarity table in IEC 61158-2.]

#### Frame Format at the Physical Layer

A transmitted frame consists of:

| Field | Length | Function |
| --- | --- | --- |
| Preamble | 1 byte typically (up to 8 permitted) | Lets receivers synchronize to the clock. Devices can need longer preambles after repeaters |
| Start Delimiter (SD) | 1 byte | Contains deliberately invalid Manchester symbols (violations) to mark the start unambiguously |
| Data link PDU | Variable (up to a data-link-defined maximum) | Payload from the data link layer |
| End Delimiter (ED) | 1 byte | Also contains non-data symbols, marks the end of the frame |

The non-data symbols (N+ and N−, which hold the line high or low for the full bit time without a mid-bit transition) cannot occur inside the data portion, so delimiters are always recognizable. A frame is accepted only if both delimiters are valid and the data link frame check sequence (FCS) is correct.

**Example: wire time of a frame**

A data link PDU of 20 bytes sent with a 1-byte preamble, 1-byte SD, and 1-byte ED:

$$T_{frame} = \frac{8 \cdot (1 + 1 + 20 + 1)}{31250} = \frac{184}{31250} \approx 5.9\ \text{ms}$$

**Output**

The frame occupies about 5.9 ms on the wire. The long bit time explains why H1 is suited to process variables (updates in the 100 ms to second range) and not to fast motion control. Additional time per message comes from inter-frame gaps and device turn-around delay.

---

### Medium: Cable Types

#### Cable Specifications (IEC 61158-2 Types A to D)

| Parameter | Type A | Type B | Type C | Type D |
| --- | --- | --- | --- | --- |
| Construction | Single twisted pair, overall shield | Multiple twisted pairs, overall shield | Multiple twisted pairs, no shield | Multi-core, no twist, overall shield |
| Conductor size (nominal) | 0.8 mm² (18 AWG) | 0.32 mm² (22 AWG) | 0.13 mm² (26 AWG) | 1.25 mm² (16 AWG) |
| Characteristic impedance at 31.25 kHz | 100 Ω ± 20 % | 100 Ω ± 30 % | Not specified | Not specified |
| Max DC resistance (per conductor) | About 22 Ω/km | About 56 Ω/km | About 132 Ω/km | About 20 Ω/km |
| Max attenuation at 39 kHz | About 3 dB/km | About 5 dB/km | About 8 dB/km | About 8 dB/km |
| Max capacitive unbalance (per 1 km) | 2 nF | 2 nF | None | None |
| Max total length including spurs | 1900 m | 1200 m | 400 m | 200 m |
| Recommended for new installations | Yes | Limited | No | No |

[Inference: values vary slightly between published tables. Use IEC 61158-2 and the cable data sheet for design.]

Recommendations:

- **Use Type A cable** for all new installations. It provides the best combination of attenuation, impedance control, and noise immunity.
- Types B, C, and D exist for legacy and retrofit use and reduce the allowed total length. Mixed cable types on a segment require a de-rating calculation, for example:

$$\sum_{k} \frac{L_k}{L_{max,k}} \le 1$$

where $L_k$ is the length of cable type $k$ and $L_{max,k}$ is its maximum allowed length. This is a commonly used engineering approximation for mixed-cable segments. [Inference: confirm against the IEC 61158-2 guidance and the system vendor's rules.]

**Example**

A segment uses 1000 m of Type A (limit 1900 m) and 300 m of Type B (limit 1200 m):

$$\frac{1000}{1900} + \frac{300}{1200} = 0.526 + 0.25 = 0.776 \le 1$$

**Output**

The mixed segment is within the length rule (utilization of about 78 %), although the spurs, capacitance, and the Ex rules must also be checked.

#### Cable Color and Marking

- **Light blue** is the conventional jacket color for intrinsically safe (Ex i) fieldbus cable.
- Other colors (often black, orange, or gray) are used for non-Ex segments, depending on plant standards.

#### Environmental Constructions

Cables are available with PVC, PE, halogen-free, armored, and direct-burial constructions. Choose the jacket and armor for temperature range, chemical exposure, UV, mechanical stress, and fire-safety rules at the site.

---

### Topology

H1 supports several topologies. The physical layer rules define maximum lengths and the number of devices, and the data link layer is topology-agnostic.

| Topology | Description | Comments |
| --- | --- | --- |
| Bus with spurs | A trunk with spurs to devices | Classic layout |
| Tree (chicken-foot) | A trunk to a junction box, with spurs radiating out | Common in plants, clusters of instruments |
| Point-to-point | One device on a segment | Used for isolated or critical devices |
| Daisy chain | Devices connected in series on the trunk | Possible, but removing a device interrupts the line unless the device provides bypass |
| Combination | Mixture of the above | Subject to the length and capacitance limits |

```mermaid
flowchart LR
    PS["Fieldbus power supply + H1 interface + terminator"] --- TRK["Trunk (type A)"]
    TRK --- JB1["Junction box / segment protector 1"]
    TRK --- JB2["Junction box / segment protector 2"]
    TRK --- ET["End-of-trunk terminator"]
    JB1 -- "spur" --> D1["Device 1"]
    JB1 -- "spur" --> D2["Device 2"]
    JB2 -- "spur" --> D3["Device 3"]
    JB2 -- "spur" --> D4["Device 4"]
```

#### Spur Length Limits

A commonly published table for non-Ex segments:

| Devices on the segment | Max spur length |
| --- | --- |
| 1 – 12 | 120 m |
| 13 – 14 | 90 m |
| 15 – 18 | 60 m |
| 19 – 24 | 30 m |
| 25 – 32 | 1 m |

Additional rules:

- The total length of trunk plus all spurs must not exceed the cable-type limit (1900 m for Type A).
- Tree or "chicken-foot" topologies with many short spurs on one coupler are preferred over long spurs.
- For intrinsically safe segments using FISCO, spurs are typically limited to **30 m**, and the total length is limited by the Ex certification (commonly 1000 m for Group IIC).
- A spur counts as a branch for the table above only when its length exceeds a small threshold. [Inference: some guidelines treat spurs under 1 m as part of the trunk. Check the guideline in use.]

[Inference: spur tables differ between vendor documents and standard revisions. Always follow the system vendor's published rules and the Ex certification.]

#### Repeaters and Extension

- **Active repeaters** regenerate the signal and can extend the network by adding a new segment. A maximum of **four repeaters** (five segments) between any two devices is a commonly cited rule. [Inference: confirm in IEC 61158-2 and vendor documents.]
- Repeaters can also supply power to the extended segment (bus-powered or separately powered), and some provide galvanic isolation.
- The total network propagation delay grows with each repeater, and the data link layer timing parameters must account for it.
- The maximum overall distance between any two devices (including repeaters) is commonly cited as **9.5 km** for a fully extended network. [Inference: this figure assumes five segments of 1900 m each.]

---

### Power Distribution

#### Fieldbus Power Supply

H1 segments are powered through a **fieldbus power conditioner** (FPS or fieldbus power supply) that:

- Provides regulated DC (typically 24 V nominal in non-Ex segments, with 9 – 32 V accepted at devices).
- Presents a **high impedance to the communication frequencies** (around 15 – 40 kHz), so the supply does not load the signal. The IEC specification requires the supply's output impedance to be above a minimum value (commonly cited as at least 3 kΩ across the signaling band for the whole supply network). [Inference: the exact impedance profile is defined in IEC 61158-2 and in vendor data sheets.]
- Often includes redundancy (a redundant pair of supplies with diode or active ORing), short-circuit protection, and diagnostic outputs.

**Do not** use a generic 24 V DC supply to power a fieldbus segment. A regular supply has a low output impedance that shorts the communication signal, and the segment will not work.

A segment needs an impedance-conditioned supply. Some supplies integrate the conditioning in the power module, and others use a separate conditioner module fed from a standard supply.

#### Current and Voltage Budget

The two design checks are the segment current and the end-of-line voltage:

$$I_{total} = \sum_{i=1}^{n} I_{dev,i} + I_{margin}$$



$$V_{far} = V_{supply} - I_{total} \cdot R'_{loop} \cdot L \;\ge\; V_{min,dev}$$

Here $R'_{loop}$ is the loop resistance in Ω/km (twice the single-conductor value, so about 44 Ω/km for Type A), $L$ is the distance in km from the supply to the farthest device, $V_{supply}$ is the supply output voltage, and $V_{min,dev}$ is the minimum operating voltage of the device (commonly 9 V). For an accurate result with distributed loads, calculate section by section, since cable sections farther out carry less current.

**Example: non-Ex segment**

12 devices at 15 mA each, a 24 V supply, a worst-case distance of 1000 m, Type A cable, and a margin of 9 mA for a possible short-circuit protection feature:

- $I_{total} = 12 \times 15 + 9 = 189\ \text{mA}$
- $R_{loop} = 44 \times 1.0 = 44\ \Omega$
- $V_{drop} = 0.189 \times 44 \approx 8.3\ \text{V}$
- $V_{far} = 24 - 8.3 = 15.7\ \text{V}$

**Output**

The farthest device receives about 15.7 V, which exceeds the typical 9 V minimum with comfortable margin. The calculation is conservative, because it assumes the whole current flows over the full distance.

**Example: Ex i segment (FISCO supply)**

A FISCO supply provides about 13.5 V and up to about 110 mA for Group IIC. With 8 devices at 12 mA each and a longest run of 700 m of Type A:

- $I_{total} = 8 \times 12 = 96\ \text{mA}$ (below 110 mA)
- $R_{loop} = 44 \times 0.7 = 30.8\ \Omega$
- $V_{drop} = 0.096 \times 30.8 \approx 3.0\ \text{V}$
- $V_{far} = 13.5 - 3.0 = 10.5\ \text{V}$

**Output**

The farthest device sees about 10.5 V, above the 9 V minimum with little margin. Adding devices would quickly reduce the margin or exceed the supply current limit, so Ex i segments carry fewer devices than non-Ex segments. [Inference: 13.5 V and 110 mA are typical FISCO values for IIC. Use the certificate of the actual supply.]

#### Typical Device Current

Field devices commonly draw about 10 – 25 mA of quiescent current (data-sheet dependent), and some positioners or analyzers draw more. Plan 20 mA per device when no data is available, and add a margin of at least one device's current for future expansion. [Inference: planning value, not a standard.]

#### Bus-Powered and Separately Powered Devices

- **Bus-powered devices** draw all operating power from the segment.
- **Separately powered devices** (for example some analyzers or valve controllers) use an external supply for the application and the bus only for communication. They draw little or no current from the segment.
- Some devices are **loop-powered with a high consumption** and reduce the permitted device count.

---

### Termination and Network Impedance

#### Terminators

Each end of the trunk requires one terminator:

- **100 Ω resistor in series with a 1 µF capacitor.**
- The capacitor blocks DC, so the supply current does not flow through the resistor.
- Exactly **two** terminators per segment, one at each trunk end.

Corner frequency of the terminator network:

$$f_c = \frac{1}{2\pi R C} = \frac{1}{2\pi \cdot 100 \cdot 10^{-6}} \approx 1.6\ \text{kHz}$$

At signaling frequencies (15 – 40 kHz) the terminator behaves as a 100 Ω resistor, and at DC it is an open circuit.

#### Effective Line Impedance

With two 100 Ω terminators in parallel, the load seen by a transmitter is:

$$R_{eff} = \frac{100 \cdot 100}{100 + 100} = 50\ \Omega$$

A transmit current swing of 18 mA peak-to-peak therefore gives:

$$V_{pp} = I_{pp} \cdot R_{eff} = 0.018 \times 50 = 0.9\ \text{V}$$

which falls within the specified transmit amplitude of 0.75 – 1.0 V peak-to-peak.

[Inference: reading "±9 mA" as 18 mA peak-to-peak reconciles the published current and voltage values.]

**Consequences of wrong termination**

| Condition | Effect |
| --- | --- |
| Only one terminator | Higher load impedance, so signal amplitude rises (about 1.8 V peak-to-peak in the ideal case), and reflections degrade the waveform |
| Three or more terminators | Lower impedance, so the signal amplitude falls below the receiver threshold on long segments |
| Terminator on a spur | Mismatch and amplitude loss |
| Missing capacitor or wrong value | DC current flows through the resistor, or the termination is ineffective |

**Key Points**

- Many power supplies, couplers, and junction boxes contain **built-in terminators**. Check every device before adding terminators.
- Position terminators at the physical ends of the trunk (typically at the power supply side and at the last junction box or device).
- Document which devices provide terminators in the segment drawing.
- Do not rely on the device terminator at the segment end if the end device may be removed. Use a separate terminator in the junction box.

---

### Segment Protection and Fault Handling

A short circuit or a wiring fault on a spur can reduce the supply voltage across the whole segment. Spur protection limits this effect.

| Protection element | Function |
| --- | --- |
| **Short-circuit protection in the coupler** | Limits the spur current (commonly about 40 – 60 mA, vendor-dependent) and isolates a faulty spur while the rest of the segment keeps running |
| **Segment protector / fieldbus coupler** | Provides the above for multiple spurs, often with LED indication per spur |
| **Fault disconnection electronics (FDE) in devices** | Isolates a failing device from the bus |
| **Supply short-circuit limiting** | Limits the total segment current and protects the cable |
| **Surge protection** | Protects the supply and devices from lightning-induced surges, especially for long outdoor trunks |

**Example: effect of an unprotected short**

A device short circuit on a spur without protection pulls the segment voltage towards zero. All devices lose power and communication, and the whole segment fails. With a spur current limiter at 50 mA, the faulty spur is restricted, the trunk voltage drops only slightly, and the other devices continue to work. The tradeoff is that the protected spur's current limit must exceed the device's normal consumption.

Planning guidance:

- The number of devices that a plant is prepared to lose on one fault drives the number of devices per segment and the use of protected couplers.
- Use spur protection for critical measurements, and also separate critical loops (for example redundant transmitters) onto different segments or couplers.

---

### Intrinsically Safe Operation

#### Concepts

| Concept | Description | Typical use |
| --- | --- | --- |
| Entity concept | Each device and the cable are verified against the limits of the associated apparatus | Mixed device populations, legacy |
| FISCO | Fixed cable and device parameter ranges, so that the segment is verified as a whole | Zone 0/1/2 segments with FISCO-certified devices |
| FNICO | Non-incendive counterpart for Zone 2 | Less restrictive, but still certified |
| High-power trunk with field barriers | A higher-power trunk (Ex e or Ex n protected, not Ex i) with field barriers providing Ex i spurs | Larger segments with many devices |

#### FISCO Conditions (Typical, Group IIC)

| Parameter | Typical requirement |
| --- | --- |
| Cable loop resistance | 15 – 150 Ω/km |
| Cable inductance | 0.4 – 1 mH/km |
| Cable capacitance | 45 – 200 nF/km |
| Max trunk plus spur length | 1000 m (IIC) |
| Max spur length | 30 m |
| Supply output | About 13.5 V, up to about 110 mA (varies by certificate) |
| Terminator | Specific RC limits, total capacitance included |
| Devices | FISCO-certified, passive (no energy fed to the bus) |
| Active sources | Only one active source (the supply) per segment |

The entity-concept equations for a multi-device segment are:

$$U_o \le U_i, \quad I_o \le I_i, \quad P_o \le P_i$$



$$C_o \ge \sum C_i + C_{cable}, \quad L_o \ge \sum L_i + L_{cable}$$

Here the subscript $o$ denotes the output parameters of the associated apparatus (the supply or barrier), and $i$ denotes the input parameters of the field devices. The cable's capacitance and inductance are included.

**Key Points**

- Use certified devices, supplies, and barriers only, and keep the segment's system documentation with the plant records.
- Keep Ex i circuits physically separated from non-Ex i circuits (commonly 50 mm clearance or separation by ducts, as per IEC 60079-14).
- Re-verify the Ex documentation whenever devices, cable lengths, or supplies change.
- With high-power trunk designs, the trunk itself is not intrinsically safe. Live work on it has to follow the protection method's rules and the plant's permit procedures.

[Inference: FISCO values depend on gas group and standard revision. Use IEC 60079-27 and the certificates.]

---

### Shielding, Grounding, and EMC

H1 shielding and grounding practice must balance noise immunity with the avoidance of ground loops and with the Ex requirements.

- Maintain **shield continuity** through all junction boxes and connectors.
- A commonly recommended approach is to **connect the shield to protective earth at one point, near the supply**, or to ground it at multiple points through capacitors (typically a small high-voltage capacitor at field devices) to provide HF shielding while avoiding DC ground loops. [Inference: practice varies by plant and Ex certification. In Ex i systems, follow IEC 60079-14 and the system documentation.]
- Do not use the shield as a signal or power conductor.
- Do not ground either signal conductor. A grounded conductor makes the segment sensitive to ground faults and breaks the isolation principle.
- Use **equipotential bonding** along the cable route where potential differences are expected.
- Separate fieldbus cable from power cables and noisy equipment using the plant's EMC separation rules (for example 20 – 30 cm to low-voltage power cables, more for high-voltage, or metal dividers in trays). [Inference: use the applicable standards and the plant specification.]
- Cross power cables at 90°.
- Protect long outdoor or inter-building trunks with surge protection and, where large potential differences exist, consider fiber-optic media converters to isolate the segments.

---

### Media Converters and Fiber Optics

- **Fiber-optic media converters** convert the electrical H1 signal to optical signals, for long distances, immunity to EMC and ground potential differences, and galvanic isolation.
- Each converter adds delay, so the system timing parameters and the allowed number of repeaters and converters must be respected.
- Converters used in hazardous areas must carry the required Ex certification.
- Wireless extensions of H1 exist in some products (for example gateways to wireless field networks), but they are separate technologies and not part of the H1 physical layer. [Inference: product availability varies.]

---

### Installation Practice

#### Cabling and Routing

- Use Type A, light-blue cable for Ex i segments, and follow the manufacturer's bend radius and tensile limits.
- Keep the trunk free of unnecessary connection points. Every connection is a potential fault.
- Use quality junction boxes with correct ingress protection (IP rating), cable glands, and strain relief for the environment.
- Keep spur lengths short, and keep them roughly consistent to simplify the reflection behavior.
- Label cables, junction boxes, spurs, and terminals consistently with the segment drawings.

#### Junction Box and Coupler Selection

| Selection factor | Consideration |
| --- | --- |
| Ex protection | Matches the area classification and the segment concept (FISCO, high-power trunk) |
| Number of spurs | Meets current needs plus 20 % spare |
| Spur protection | Short-circuit limiting per spur where availability demands |
| Terminator | Built-in, switchable, or external |
| Diagnostics | LED indication, or digital reporting of spur status |
| Ingress protection | IP65 or better outdoors, with corrosion-resistant enclosures |
| Environmental rating | Temperature, UV, chemical exposure |

#### Polarity

Most H1 devices and many junction boxes are **polarity-insensitive**, but some devices and couplers are polarity-sensitive. Keep consistent wiring (for example consistent conductor color for the positive and negative lines) throughout the segment to avoid problems. [Inference: confirm with each device data sheet.]

#### Typical Installation Mistakes

| Mistake | Consequence |
| --- | --- |
| Using a standard 24 V supply without impedance conditioning | The communication signal is shorted, and the segment fails |
| Wrong number of terminators | Reflections or low amplitude |
| Grounding a signal conductor | Ground fault sensitivity, possible loss of communication |
| Exceeding spur or total length limits | Signal distortion, intermittent faults |
| Unshielded or damaged shield sections | Noise pickup |
| Water ingress in junction boxes | Intermittent faults, corrosion, insulation failure |
| Exceeding the supply's current or Ex limits | Under-voltage, or Ex certification violation |

---

### Commissioning and Measurements

#### Workflow

```mermaid
flowchart TD
    A["1. Documentation and Ex system review"] --> B["2. Visual and mechanical inspection"]
    B --> C["3. Passive tests (unpowered)"]
    C --> D["4. Power-up: voltage and current checks"]
    D --> E["5. Signal quality measurement"]
    E --> F{"Within limits?"}
    F -- No --> G["Correct terminators, spurs, grounding, supply"]
    G --> E
    F -- Yes --> H["6. Device commissioning and live list"]
    H --> I["7. Communication statistics and function checks"]
    I --> J["8. Baseline recording and handover"]
```

#### Passive Tests

Perform these with the supply disconnected and the segment isolated:

| Test | Expected result |
| --- | --- |
| Conductor continuity | Low resistance, consistent with the cable data (Type A about 22 Ω/km per conductor) |
| Insulation between conductors and to shield | Very high resistance, no short |
| Shield continuity | End to end through all junction boxes |
| Shield isolation from earth (where required) | Meets the grounding concept (for example isolated except at the designated earth point) |
| Terminator check | Because of the 1 µF capacitors, DC resistance measurement does not show the 100 Ω resistors. Use a capacitance or impedance method, or the tester's dedicated function |
| Cable length | Matches the design (TDR or documented) |

#### Live Measurements

| Measurement | Typical target |
| --- | --- |
| Supply voltage at the power supply | Per the supply specification (for example 24 V non-Ex, about 13.5 V in FISCO) |
| Voltage at the farthest device | Above the device minimum (commonly 9 V), with margin |
| Segment current | Below the supply limit, with margin for expansion |
| Signal amplitude (peak-to-peak) | Roughly 0.75 – 1.0 V at transmitters, and a receiver window of about 0.15 – 1.0 V |
| Signal shape | Clean Manchester waveform without ringing or distortion |
| Noise | Low noise at idle, and no bursts correlated with plant equipment |
| Jitter and distortion | Within tester limits |
| Supply ripple | Low, per supply specification |
| Insulation and ground faults | No unintended grounding of conductors or shield (some testers and supplies report this) |

Use a fieldbus-capable tester or analyzer, or an oscilloscope with differential or isolated probes, and use only certified instruments in hazardous areas. [Inference: acceptance bands are tester- or project-defined.]

#### Communication-Level Checks

- Live list: all expected devices are present, with unique addresses.
- LAS status: exactly one active LAS on the segment, with backup LAS (Link Master) devices configured as designed.
- Retries, lost frames, and checksum errors are essentially zero in steady state. [Inference: thresholds are project-defined.]
- Macrocycle and schedule execution in line with the configured schedule.
- Device diagnostics from the resource and transducer blocks, and NAMUR NE 107 mapping.

#### Baseline

Record at handover: segment drawings with lengths and spur counts, supply voltage and current, voltage at the farthest device, signal amplitudes per device, waveform captures, live list and address table, Ex system documentation, test reports, and tester calibration data.

---

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| No communication on the whole segment | Non-conditioned supply, missing power, trunk break, missing or extra terminators | Check supply type and voltage, trunk continuity, and terminators |
| Segment collapses when one device is connected | Spur short circuit or faulty device without protection | Disconnect devices one by one, add spur protection |
| One device missing | Wrong address, spur fault, low voltage at that device, device failure | Check address, spur wiring, and local voltage |
| Intermittent dropouts | Water ingress, bad connection, noise, marginal signal | Inspect junction boxes, shielding, and measure signal and noise |
| Low signal amplitude | Extra terminator, excessive length, too many devices | Count terminators, verify length and device count |
| High signal amplitude (about double) | Missing terminator | Check both ends |
| Distorted waveform | Long spurs, impedance mismatch, wrong cable type | Shorten spurs, verify cable type |
| Device under-voltage | High current or long run | Recalculate the budget, reduce load, shorten run, or split the segment |
| Ex verification fails | Non-certified device or cable, exceeded limits | Re-check the system certificate and FISCO or entity data |
| Communication errors correlated with drives or switching | EMC coupling or grounding fault | Improve separation, shield bonding, and check for grounded conductors |
| Ground-fault alarms | Conductor or shield contacting earth through moisture or damage | Locate with segment diagnostics, repair cabling |

---

### Comparison with Related Physical Layers

| Aspect | FF H1 | PROFIBUS PA (MBP) | HART | Ethernet-APL |
| --- | --- | --- | --- | --- |
| Standard | IEC 61158-2 Type 1 | IEC 61158-2 Type 1 | HART FSK over 4–20 mA | IEEE 802.3cg 10BASE-T1L plus APL |
| Speed | 31.25 kbit/s | 31.25 kbit/s | 1.2 kbit/s | 10 Mbit/s |
| Power over medium | Yes | Yes | Yes (loop power) | Yes |
| Ex i capable | Yes | Yes | Yes | Yes (designed for Ex) |
| Max trunk length (Type A) | 1900 m | 1900 m | Loop-dependent | Up to 1000 m trunk, 200 m spurs (typical APL profile) |
| Control in field devices | Yes (function blocks) | Controller-based cyclic polling | Controller-based | Depends on the protocol on top |

H1 and PROFIBUS PA share the same physical layer, so cabling, couplers, junction boxes, and many testers can be common to both. The data link and application layers differ, so devices are not interchangeable. [Inference: Ethernet-APL length figures depend on the port profile.]

---

### Best-Practice Checklist

**Key Points**

- Use Type A cable, and respect the total length and spur limits.
- Use a certified fieldbus power supply with the required output impedance, and never a plain 24 V supply.
- Fit exactly two terminators (100 Ω plus 1 µF), at the trunk ends, and account for built-in terminators.
- Calculate the current budget and the voltage at the farthest device, and keep margin for expansion.
- Provide spur short-circuit protection where one fault must not affect the whole segment.
- Choose the Ex concept (entity, FISCO, or high-power trunk with field barriers) early, and keep the certificates and system documentation up to date.
- Do not ground signal conductors, and design the shield grounding to avoid loops and to meet Ex rules.
- Keep fieldbus cables separated from power cables, and use surge protection and equipotential bonding where required.
- Use fiber-optic converters for large potential differences or long distances.
- Commission passively first, then with power and signal measurements, then at communication level, and record a baseline.
- Use fieldbus-capable test equipment, and only certified instruments in hazardous areas.

**Conclusion**

The FOUNDATION Fieldbus H1 physical layer combines Manchester-coded 31.25 kbit/s signaling with DC power distribution over a single shielded twisted pair, and it supports intrinsically safe operation in hazardous areas. Reliable segments depend on the correct supply, termination, cabling, spur design, Ex concept, shielding, and grounding, plus measurement-based commissioning. Following the length, current, and voltage budgets, and recording a baseline at handover, gives maintenance teams a dependable reference for the life of the plant.

**Related Topics**

- FOUNDATION Fieldbus H1 data link layer: LAS, scheduling, and Link Master
- FOUNDATION Fieldbus function blocks, resource and transducer blocks, and device descriptions
- IEC 61158-2 physical layer details and Manchester coding
- FISCO, FNICO, and entity concept calculations (IEC 60079-11, -14, -25, -27)
- High-power trunk and field barrier architectures
- Fieldbus power supply and conditioner design, including redundancy
- FOUNDATION Fieldbus HSE (High Speed Ethernet) and linking devices
- Fieldbus testers, analyzers, and segment diagnostics
- Surge protection and grounding for process fieldbuses
- Migration from FF H1 to Ethernet-APL and FieldComm Group initiatives