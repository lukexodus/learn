## PROFIBUS PA and MBP Transmission


### Scope and Terminology

This reference covers PROFIBUS PA (Process Automation), its Manchester Bus Powered (MBP) physical layer, segment design, power and hazardous-area considerations, device profiles, and the engineering and commissioning of PA segments.

- **PROFIBUS PA:** The process-automation variant of PROFIBUS. It uses the DP communication protocol (DPV0, with DPV1 acyclic services) on top of the IEC 61158-2 physical layer, and adds the PA device profile for process instruments.
- **MBP (Manchester Bus Powered):** The transmission technology of IEC 61158-2 (Type 1 physical layer). It uses Manchester II coding at 31.25 kbit/s and supplies power to devices over the same twisted pair that carries the data. "Bus Powered" also covers the intrinsically safe variant. The "Lifeline" concept in older literature refers to the live-powered, reliable supply of field devices over the bus.
- **Segment coupler:** A gateway between RS-485 DP and MBP, transparent to the protocol, with a fixed DP baud rate of 45.45 kbit/s.
- **DP/PA link:** A gateway that presents the PA segment as a set of slaves behind a DP slave interface, allowing the DP side to run at any baud rate up to 12 Mbit/s.
- **Trunk:** The main cable from the coupler or link to the last junction box or field barrier, terminated at both ends.
- **Spur (drop line):** A branch cable from a trunk junction box to a field device.
- **Junction box / field barrier:** A passive or active distribution device where spurs connect to the trunk. Field barriers add intrinsically safe outputs to each spur.
- **FISCO (Fieldbus Intrinsically Safe Concept):** A simplified Ex i model in which the whole segment is verified against fixed cable and device parameters instead of detailed per-device entity calculations.
- **FNICO:** The non-incendive counterpart of FISCO for Zone 2 / Division 2 installations.
- **FDE (Fault Disconnection Electronics):** Circuitry in a spur or device that limits fault current on a short circuit.
- **GSD file:** The device description used to configure the device in the DP master or link.
- **Standards:** IEC 61158-2 (physical layer), IEC 61784-1 (CPF 3), IEC 60079-11 (intrinsic safety), IEC 60079-25 (intrinsically safe systems), and PI (PROFIBUS & PROFINET International) guidelines for PA.

Numeric limits below are commonly published values. Actual limits depend on cable, devices, couplers, and Ex certification, so confirm them against the manufacturer data sheets and certificates. Behavior may vary between devices and firmware versions.

---

### Position of PA in the Protocol Stack

PROFIBUS PA shares the DP data link and application layer. Only the physical layer and the device profile differ from DP.

| Layer | PROFIBUS DP | PROFIBUS PA |
| --- | --- | --- |
| Application | DPV0 / DPV1 / DPV2 services | DPV0 / DPV1 services plus PA profile |
| Data link (FDL) | Token passing plus master/slave, 9.6 kbit/s to 12 Mbit/s | Same protocol, at 31.25 kbit/s on the PA side |
| Physical | RS-485 | MBP (IEC 61158-2) |
| Device description | GSD | GSD (and EDD / FDI package / DTM for tools) |
| Typical devices | Drives, remote I/O, valves | Transmitters, valve positioners, analyzers |

```mermaid
flowchart LR
    M["DP Master (Class 1)"] -- "RS-485 DP" --> C["Segment Coupler or DP/PA Link"]
    C -- "MBP 31.25 kbit/s (data + power)" --> T["PA Trunk"]
    T --> J1["Junction Box / Field Barrier"]
    T --> J2["Junction Box / Field Barrier"]
    J1 --> D1["Pressure Transmitter"]
    J1 --> D2["Temperature Transmitter"]
    J2 --> D3["Flow Meter"]
    J2 --> D4["Valve Positioner"]
    M2["Class 2 Master / Asset Tool"] -. "acyclic DPV1" .-> M
```

---

### MBP Physical Layer

#### Key Characteristics

| Parameter | Value |
| --- | --- |
| Coding | Manchester II (self-clocking, DC-free) |
| Bit rate | 31.25 kbit/s (bit time 32 µs) |
| Signaling | Voltage mode (transmitting devices modulate current, receivers sense voltage across the line impedance) |
| Transmit signal amplitude | About 0.75 – 1.0 V peak-to-peak (at the transmitter) |
| Receive sensitivity | Down to about 0.15 V peak-to-peak (varies with the standard's receiver window) |
| Device supply | Typically 9 – 32 V DC at the device (non-Ex), with lower values in Ex segments |
| Current signaling | Device modulates ±9 mA around its quiescent current (a standard value for IEC 61158-2 voltage-mode current signaling) |
| Device quiescent current | Typically around 10 – 20 mA per device (data-sheet dependent) |
| Topology | Line (trunk) with spurs, tree, and star variants |
| Station limit | Up to 32 stations per segment (fewer in Ex or with higher current draw) |
| Bus address range | 0 – 125 on the network, with PA device addressing handled by the DP master |

[Inference: exact amplitude and receiver limits are defined in IEC 61158-2 and may be expressed differently in different documents, so use the standard and tester documentation for acceptance values.]

#### Manchester Encoding

In Manchester II coding, every bit contains a mid-bit transition, which carries both the clock and the data. As commonly defined for IEC 61158-2:

- A **logical 0** is a transition from high to low at mid-bit... [Unverified: polarity conventions differ between standard descriptions, so always check the official polarity table in IEC 61158-2 when decoding at the waveform level.]
- A **logical 1** has the opposite mid-bit transition.

Because every bit has a transition, the signal carries no DC component. That allows the same pair to carry DC power, and the signal can be extracted with a simple coupling network.

The bit period at 31.25 kbit/s is:

$$T_{bit} = \frac{1}{31250\ \text{bit/s}} = 32\ \mu s$$

A transition occurs at least every 16 µs (at the half-bit boundary).

#### Frame Structure on the PA Physical Layer

An MBP frame wraps the data link frame with a preamble, start delimiter, and end delimiter, so receivers can synchronize.

| Field | Purpose |
| --- | --- |
| Preamble | Synchronizes receiver clock and detector, 1 to 8 octets (commonly configured to 1 or more) |
| Start Delimiter (SD) | Marks frame start, contains non-data (violation) symbols |
| Data link PDU | Standard PROFIBUS telegram carried in 8-bit octets |
| End Delimiter (ED) | Marks frame end, also contains non-data symbols |

The coupler translates the asynchronous UART characters of the DP side into synchronous Manchester frames on the PA side. A segment coupler adds a small, constant delay, and a DP/PA link adds scheduling delay because it acts as a DP slave that buffers PA data.

#### Voltage-Mode Signaling Principle

- Each transmitting device behaves as a current source that modulates its supply current by about ±9 mA.
- The modulated current flows through the effective line impedance (the parallel combination of the two end-of-line terminators, nominally 50 Ω).
- The resulting voltage swing at the receivers is on the order of 0.45 V peak-to-peak for a 9 mA step through 50 Ω... Checking this, the commonly published transmitter figure of 0.75 – 1.0 V peak-to-peak is the amplitude measured at the transmitter with the standard test network.

The line impedance seen by transmitters and the termination arrangement is:

$$R_{eff} = \frac{R_{T1} \cdot R_{T2}}{R_{T1} + R_{T2}} = \frac{100 \cdot 100}{200} = 50\ \Omega$$

Here $R_{T1}$ and $R_{T2}$ are the 100 Ω resistors of the two bus terminators. A modulation current $I_{mod}$ of 18 mA peak-to-peak (±9 mA) through 50 Ω would give:

$$V_{pp} = I_{pp} \cdot R_{eff} = 0.018 \times 50 = 0.9\ \text{V}$$

This is consistent with the commonly quoted 0.75 – 1.0 V peak-to-peak transmit amplitude. [Inference: interpreting "±9 mA" as 18 mA peak-to-peak reconciles the published current and voltage figures. Confirm against IEC 61158-2 for design-critical work.]

---

### Cable and Terminator

#### Cable Types

| Parameter | Type A (recommended) | Type B | Type C | Type D |
| --- | --- | --- | --- | --- |
| Construction | Twisted pair, overall shield | Multiple twisted pairs, overall shield | Unshielded twisted pairs | Multi-core, unshielded, non-twisted |
| Nominal conductor area | 0.8 mm² (about 18 AWG) | 0.32 mm² | 0.13 mm² | 1.25 mm² |
| Characteristic impedance at 31.25 kHz | About 100 Ω ± 20 % | About 100 Ω ± 30 % | Not specified | Not specified |
| Max DC loop resistance | About 44 Ω/km | About 112 Ω/km | About 264 Ω/km | About 40 Ω/km |
| Max attenuation at 39 kHz | About 3 dB/km | About 5 dB/km | About 8 dB/km | About 8 dB/km |
| Max trunk length (with spurs) | 1900 m | 1200 m | 400 m | 200 m |
| Recommended for new installations | Yes | Limited | No | No |

Type A is the standard choice. Types B to D are legacy variants with reduced length and noise immunity and are not recommended for new installations. [Inference: values vary slightly among published tables, so use IEC 61158-2 and the cable data sheet.]

Cable color conventions:

- **Blue** jacket for intrinsically safe (Ex i) cabling.
- **Black** (or other, per plant standard) for non-Ex cabling.

#### Bus Terminator

Each end of the trunk requires one terminator:

- 100 Ω resistor in series with a 1 µF capacitor (the capacitor blocks DC so the supply current does not flow through the resistor).
- Exactly **two** terminators per segment, at the physical ends of the trunk.
- Many couplers and field barriers include a switchable or fixed built-in terminator. Check which devices already terminate the trunk before adding another.

Corner frequency of the terminator network, with $R = 100\ \Omega$ and $C = 1\ \mu F$:

$$f_c = \frac{1}{2\pi R C} = \frac{1}{2\pi \cdot 100 \cdot 10^{-6}} \approx 1.6\ \text{kHz}$$

At 31.25 kbit/s the signal content is well above this corner, so the terminator behaves as a 100 Ω resistor for signals and as an open circuit for DC.

---

### Topologies and Segment Layout

#### Topology Options

| Topology | Description | Typical use |
| --- | --- | --- |
| Line with spurs | A single trunk with short spurs to devices | Most common general layout |
| Tree | Trunk to a central junction box, with spurs radiating out | Clustered instruments, such as a tank farm |
| Point-to-point | Coupler directly to one device | Small or special applications |
| Star | All devices on spurs from a central distribution | Skid or cabinet-based installations |
| Redundant | Redundant couplers or links on a redundant trunk | High-availability processes |

```mermaid
flowchart TD
    CPL["Segment Coupler / DP-PA Link (terminator integrated)"] --- TRK["Trunk cable (type A)"]
    TRK --- JB1["Junction box 1"]
    TRK --- JB2["Junction box 2"]
    TRK --- TERM["End-of-trunk terminator"]
    JB1 -- "spur" --> D1["Device 1"]
    JB1 -- "spur" --> D2["Device 2"]
    JB1 -- "spur" --> D3["Device 3"]
    JB2 -- "spur" --> D4["Device 4"]
    JB2 -- "spur" --> D5["Device 5"]
```

#### Spur Length Limits

Spur length limits depend on the number of devices (or spurs). A commonly published table for non-Ex segments:

| Devices (spurs) on the segment | Max length per spur |
| --- | --- |
| 1 – 12 | 120 m |
| 13 – 14 | 90 m |
| 15 – 18 | 60 m |
| 19 – 24 | 30 m |
| 25 – 32 | 1 m |

In FISCO / Ex i segments the permitted spur length is typically shorter, commonly **30 m**, and the total of trunk plus all spurs must stay within the certified limits. [Inference: spur tables differ between standards and vendor documents. Always follow the product documentation and the system certification.]

#### Overall Length

For non-Ex type A cable, the total length (trunk plus all spurs) is limited to **1900 m**. In Ex i segments the limit is lower, often **1000 m** (Group IIC) or other value according to certification. The Ex limits come from the concept used (FISCO or entity) and the gas group.

#### Layout Recommendations

- Keep the trunk free of unnecessary branches, and place junction boxes close to device clusters.
- Avoid spurs that are much longer than needed, since each spur adds capacitance and signal distortion.
- Terminate only the trunk ends. Never add terminators on spurs.
- Plan spare capacity (typically 20 % of devices or spurs) for future additions, remembering the current and device-count limits.
- Use short, consistent spur lengths so reflections are small and predictable.

---

### Power Supply and Segment Current Budget

The coupler or power supply feeds all devices on the trunk. Two constraints apply:

1. The sum of device currents must be within the coupler's current capability.
2. The voltage at the farthest device, after cable drops, must exceed that device's minimum operating voltage.

$$I_{total} = \sum_{i=1}^{n} I_{dev,i} + I_{FDE}$$



$$V_{far} = V_{supply} - I_{total} \cdot R'_{loop} \cdot L$$

Here $R'_{loop}$ is the loop resistance in Ω/km, $L$ is the distance to the farthest device in km, and $I_{FDE}$ is the current margin reserved for fault disconnection electronics (commonly about 9 mA in many designs). [Inference: the FDE allowance differs by vendor.]

For a more precise estimate with devices distributed along the trunk, compute the voltage drop section by section, since cable segments farther from the supply carry less current.

**Example**

A non-Ex segment has 14 devices at 12 mA each, a coupler output of 24 V, and a worst-case distance of 900 m on type A cable (44 Ω/km loop). Take $I_{FDE} = 9$ mA.

- $I_{total} = 14 \times 12\ \text{mA} + 9\ \text{mA} = 177\ \text{mA}$
- $R_{loop} = 44 \times 0.9 = 39.6\ \Omega$
- $V_{drop} = 0.177 \times 39.6 \approx 7.0\ \text{V}$
- $V_{far} \approx 24 - 7.0 = 17.0\ \text{V}$

**Output**

The farthest device receives about 17 V, comfortably above the common 9 V minimum. This is a worst-case, lumped estimate with all current drawn at the far end, so it is conservative. In an Ex i segment the supply is typically about 13.5 V or lower, and the same load would not fit.

**Example (Ex i segment, FISCO-type supply)**

A segment powered at about 13.5 V with a 110 mA limit and 8 devices at 12 mA each, longest run 600 m on type A cable.

- $I_{total} = 8 \times 12 = 96\ \text{mA}$ (below the 110 mA limit)
- $R_{loop} = 44 \times 0.6 = 26.4\ \Omega$
- $V_{drop} = 0.096 \times 26.4 \approx 2.5\ \text{V}$
- $V_{far} \approx 13.5 - 2.5 = 11.0\ \text{V}$

**Output**

The far device sees roughly 11 V, above a 9 V minimum, with limited margin. Adding more devices would quickly reduce the margin and exceed the supply current limit, so Ex segments typically carry fewer devices than non-Ex segments. [Inference: the 13.5 V / 110 mA values are typical of FISCO power supplies, but certificates define the real limits.]

---

### Hazardous-Area Installation

#### Protection Concepts Used with PA

| Concept | Use with PA | Notes |
| --- | --- | --- |
| Intrinsic safety (Ex i) | Most common for Zone 0/1/2 | Limits energy available in the circuit |
| Increased safety (Ex e) | Used for junction boxes and terminations | Protects against sparks and excess temperature |
| Flameproof (Ex d) | Used for device or coupler enclosures | Contains an internal explosion |
| Non-incendive (FNICO) | Zone 2 / Division 2 | Reduced requirements, fault-limited |
| Non-hazardous (safe area) | Control room | Couplers and power supplies normally installed here |

#### Intrinsically Safe Systems: Entity Concept

The classical entity concept verifies each device and the cable against the limits of the associated apparatus (barrier or Ex i supply):

$$U_o \le U_i,\quad I_o \le I_i,\quad P_o \le P_i$$



$$C_o \ge \sum C_i + C_{cable},\quad L_o \ge \sum L_i + L_{cable}$$

Here $U_o, I_o, P_o, C_o, L_o$ are the maximum output values of the associated apparatus, $U_i, I_i, P_i$ are the maximum input values of each field device, and $C_i, L_i$ are the internal capacitance and inductance of each device. The cable's capacitance and inductance must be included. Entity calculations are tedious on a multi-drop segment, which led to the FISCO concept.

#### FISCO

FISCO simplifies verification by fixing parameter ranges for cable and requiring each device and supply to be FISCO-certified. Typical conditions (values from the IEC 60079-27 / PTB framework, with Group IIC being the most restrictive):

| Parameter | Typical FISCO requirement |
| --- | --- |
| Cable loop resistance | 15 – 150 Ω/km |
| Cable inductance per length | 0.4 – 1 mH/km |
| Cable capacitance per length | 45 – 200 nF/km |
| Max cable length (trunk plus spurs) | 1000 m (IIC), up to 1900 m with IIB |
| Max spur length | 30 m |
| Supply output (IIC) | About 13.5 V and up to about 110 mA (for the 13.5 V option) |
| Terminator | Specific RC values with limits on total C |
| Each device | Must be FISCO-certified, with $U_i$, $I_i$, $P_i$ at or above the supply's output |

Key FISCO rule: only **one** active source (the power supply or barrier) may feed the segment, and the field devices must be passive (they draw power but do not feed energy to the bus). The simplified limits are the main benefit, since the segment length and device count become predictable. [Inference: exact FISCO tables vary by gas group and by version of the standard, so use the current version of IEC 60079-27 (FISCO) or the equivalent regional standard and the supply's certificate.]

#### High-Power Trunk Concept

High-power trunk designs feed the trunk at higher power (non-Ex or Ex e or Ex n protection on the trunk) and use **field barriers** at the spurs to provide intrinsically safe outputs. This allows more devices per segment and longer trunks than a pure FISCO segment.

```mermaid
flowchart LR
    SAFE["Safe area: Coupler / Power Supply"] -- "High-power trunk (Ex e or Ex n)" --> FB1["Field Barrier 1 (Ex i spur outputs)"]
    FB1 -- "trunk" --> FB2["Field Barrier 2"]
    FB1 -- "Ex i spur" --> D1["Device 1"]
    FB1 -- "Ex i spur" --> D2["Device 2"]
    FB2 -- "Ex i spur" --> D3["Device 3"]
    FB2 -- "Ex i spur" --> D4["Device 4"]
```

| Aspect | FISCO (full Ex i trunk) | High-power trunk with field barriers |
| --- | --- | --- |
| Trunk protection | Ex i | Ex e or Ex n (not Ex i) |
| Devices per segment | Limited by low supply current | More, limited by trunk power |
| Trunk length | Up to about 1000 m | Typically up to about 1900 m |
| Live work on trunk | Allowed under Ex i rules | Requires gas-free conditions or hot work permit |
| Spur fault isolation | Needs spur protection from FDE | Each spur is current-limited by its barrier |
| Cost and complexity | Lower, simpler | Higher, more flexible |

[Inference: live-work rules depend on the protection method and local permits, so follow the plant's hazardous-area procedures.]

**Key Points**

- Ex i installations require certified devices, supplies, barriers, and documentation, and installers should follow IEC 60079-14 for design, selection, and erection.
- Install a single documented "system description" per Ex i segment, and keep it with the as-built records.
- Use blue cables, and keep Ex i circuits physically separated from non-Ex i circuits (typically 50 mm clearance or separate ducts, per IEC 60079-14).
- Do not exchange devices for non-certified or non-FISCO versions in a FISCO segment.
- Re-verify the segment whenever devices, cable lengths, or couplers change.

---

### Spur Protection and Fault Handling

A short circuit on a spur can pull down the whole trunk and disturb all devices. Two mechanisms limit the impact:

- **Short-circuit limiting (spur protection):** Each spur in a field barrier or junction box has a current limiter (commonly about 40 – 60 mA) that disconnects the faulty spur and keeps the trunk voltage up. Different vendors use different limits and recovery methods.
- **FDE in devices (or couplers):** Fault disconnection electronics in the device decouples a faulty device. This is cheaper but protects less strongly than a spur barrier.

Without protection, one shorted device can bring down the entire segment. Planning therefore usually includes either spur protection or a limit on devices per segment based on how many a plant is prepared to lose at once.

Other recommended practices:

- Use junction boxes with per-spur LED indication of short circuit and spur status.
- Choose couplers or links that report segment faults (overcurrent, undervoltage, noise) to the control system.
- For critical measurements, spread redundant devices across different segments or barriers.

---

### Couplers and Links

#### Segment Coupler

- Presents the PA segment as a transparent extension of the DP segment.
- Fixed DP baud rate of **45.45 kbit/s** on the DP side (some couplers also support 93.75 kbit/s).
- All PA devices appear as normal DP slaves, with their own PROFIBUS addresses on the DP segment.
- The DP cycle time grows with the number of PA devices, and the 45.45 kbit/s speed is slow compared to DP's top rates, so the whole DP segment is limited by it.
- Suitable for small installations.

#### DP/PA Link

- Acts as a DP slave on the DP side (any DP baud rate up to 12 Mbit/s).
- Acts as a master on the PA side, managing the PA devices at 31.25 kbit/s.
- Presents the PA devices to the DP master as modules or sub-slaves, with a single DP address (in typical designs).
- Decouples the DP speed from the PA speed, so the DP segment can run fast.
- Supports a larger number of PA devices (multiple PA segments behind one link).
- Offers redundancy options (redundant link modules or redundant trunks).

| Aspect | Segment coupler | DP/PA link |
| --- | --- | --- |
| DP baud rate | Fixed 45.45 kbit/s (typical) | Up to 12 Mbit/s |
| DP addresses used | One per PA device | One per link (typical) |
| Max PA devices per DP network | Limited by DP address space and cycle time | Larger |
| PA behavior | Transparent | Link manages PA cycle |
| Redundancy | Limited, vendor-dependent | Common option |
| Cost | Lower | Higher |
| Typical use | Small segments and retrofits | Large process plants |

---

### PA Cycle Time

On the PA side, each device exchange (request plus response) takes time determined by the frame lengths and the slave response time. At 31.25 kbit/s each bit takes 32 µs, so even short telegrams take milliseconds.

An approximate expression for the PA-side cycle time with $n$ devices exchanging $B$ payload bytes each:

$$T_{cycle,PA} \approx n \cdot \left[ T_{req} + T_{resp} + T_{SDR} + T_{overhead} \right]$$

**Example**

A DP/PA link serves 10 PA devices, each with 5 bytes of cyclic input data (a measured value and status). Take the request telegram to be about 10 bytes and the response telegram about 14 bytes on the wire, with 8 bit times of Manchester preamble and delimiter overhead per frame (approximated here as 3 bytes each). Slave response and idle time per exchange are taken as 1 ms.

- Request time ≈ $(10 + 3) \times 8 \times 32\ \mu s / 1 \approx$ ... computing per octet: 8 bits × 32 µs = 256 µs per octet, so about $13 \times 256\ \mu s \approx 3.3$ ms
- Response time ≈ $(14 + 3) \times 256\ \mu s \approx 4.4$ ms
- Per device ≈ $3.3 + 4.4 + 1.0 = 8.7$ ms
- $T_{cycle,PA} \approx 10 \times 8.7 = 87$ ms

**Output**

The PA-side cycle time is on the order of 90 ms for 10 devices. Typical PA applications such as level, temperature, and flow measurement tolerate cycle times of 100 ms to several hundred ms. Fast loops are not typical for PA, and the PA side usually limits the loop time. [Inference: this estimate ignores acyclic traffic, token handling, and implementation-specific optimizations. Link manufacturers publish cycle time tables for their products, and those should be used for design.]

Practical limits: by the manufacturer's design, a typical PA segment with 10 to 15 devices gives a cycle time in the range of about 100 – 400 ms, depending on the link and the amount of acyclic and diagnostic traffic. [Inference]

---

### PA Device Profile

The **PROFIBUS PA Profile** (current versions commonly referred to as PA Profile 3.x) standardizes the data model of process instruments so devices from different vendors are interchangeable at the cyclic data level.

#### Block Model

A PA device is described by blocks:

| Block type | Role |
| --- | --- |
| Physical Block (PB) | Holds device-wide data: ident number, hardware and software revision, write protection, and device status |
| Transducer Block (TB) | Converts raw sensor or actuator signals to or from engineering values (calibration, linearization, units) |
| Function Block (FB) | Standardized functions, such as Analog Input (AI), Analog Output (AO), Discrete Input (DI), Discrete Output (DO), and Totalizer (TOT) |

```mermaid
flowchart LR
    SENSOR["Sensor"] --> TB["Transducer Block"]
    TB --> AI["Analog Input Function Block"]
    AI --> BUS["Cyclic data: value + status"]
    PB["Physical Block (device-wide data)"] -.-> TB
    PB -.-> AI
```

#### Cyclic Data Format

A typical PA analog value uses 5 bytes:

| Bytes | Content |
| --- | --- |
| 1 – 4 | Measured value as IEEE 754 32-bit floating point |
| 5 | Status byte (quality, substatus, and limits) |

The **status byte** carries quality information:

| Quality bits | Meaning |
| --- | --- |
| Good | Value valid, subcategories indicate alarms or maintenance-related conditions |
| Uncertain | Value usable with caution (for example substitute value, sensor out of range, or last usable value) |
| Bad | Value invalid (for example device failure or sensor failure) |

The controller program should evaluate the status byte and not just the value, so it can react to bad or uncertain readings.

The numeric value can be recovered from the four bytes by treating them as a big-endian IEEE 754 float:

$$x = (-1)^{s} \cdot 2^{e - 127} \cdot \left(1 + \frac{m}{2^{23}}\right)$$

where $s$ is the sign bit, $e$ is the 8-bit exponent field, and $m$ is the 23-bit mantissa field.

#### Acyclic Services and Parameterization

- DPV1 acyclic services (Read and Write by slot and index, with a Class 2 master or a Class 1 master) are used for configuration, calibration, and diagnostics.
- Device description technologies (EDD, DTM / FDT, or FDI packages) provide the user interface in asset management and engineering tools.
- The **Identification & Maintenance (I&M)** functions give a standard way to read device identity, location tag, and maintenance dates in newer devices.

#### Ident Numbers and Profile-Specific GSDs

PA devices may be configured with their vendor-specific GSD or with a **profile-specific GSD** (a generic GSD based on the PA profile, with a profile ident number). Profile-specific operation lets a replacement device from another vendor operate in the segment with limited functions, and the vendor GSD gives access to the full feature set. A device with a "profile ident number" mode can be a quick stop-gap in maintenance.

#### Device Diagnostics

PA devices report standardized diagnostic information:

- Device status in the DP diagnostic telegram, including standard diagnosis bits (such as `Ext_Diag`) and extended diagnostic data.
- Device-specific diagnostics of the **Physical Block**, such as hardware failure, maintenance required, function check, and out of specification.
- Many devices support **NAMUR NE 107** categories (Failure, Function check, Out of specification, Maintenance required) that can be mapped to the status bytes and diagnostics.

---

### Addressing and Configuration

| Item | Practice |
| --- | --- |
| PA device address | Set by software (`Set_Slave_Add`) or by switches or local display, depending on the device. Factory default address is often 126 |
| Address planning | Reserve ranges per segment, and keep addresses unique across the whole DP network |
| Tag and descriptor | Store the plant tag in the device for asset management |
| GSD import | Import vendor GSDs (or profile GSDs) into the DP master or link configuration |
| Cyclic data layout | Select modules (for example AI, AO, DI, DO, Totalizer) that match the device function blocks, in the order the GSD requires |
| Watchdog | Configure the slave watchdog to a multiple of the PA cycle time, with margin for acyclic traffic |

**Configuration notes**

- A device with the default address 126 should be given its working address before it enters the cyclic exchange.
- Mismatch between configured and actual modules produces configuration faults, and the master does not start data exchange with that device.
- Parameter changes made over DPV1 (for example calibration or units) can interact with the configured cyclic data format, so check units and scaling after changes.

---

### Installation Practice

#### Cabling and Routing

- Use type A shielded twisted-pair cable, and keep the pair twisted up to the terminal.
- Route PA cables away from power cables and other noise sources, using the same separation principles as for other fieldbus cabling.
- Observe bend radius and tensile limits from the cable data sheet.
- Keep the trunk continuous and avoid unnecessary connection points, since every connection is a potential fault.

#### Shielding and Grounding

PA shielding practice differs between installations and plants, particularly in hazardous areas.

- Keep the shield continuous through all junction boxes and connections.
- Connect the shield to protective earth at the **supply end** (coupler, power supply, or barrier). In Ex installations, the shield treatment must follow IEC 60079-14 and the certification documentation.
- Connect the shield at field devices in a capacitive way (or per the manufacturer's recommendation) in many designs to avoid ground loops, while maintaining HF shielding. [Inference: practice varies. Some plants ground at multiple points through capacitors, and others ground at one end only. Follow the system certification and the plant standard.]
- Use equipotential bonding along the trunk to limit potential differences between the control room and the field.
- Never use the shield as a signal or supply conductor.

#### Polarity

MBP devices are generally **polarity-insensitive** (they detect and compensate for reversed connections), and many junction boxes and devices tolerate swapped conductors. This simplifies installation, but consistent wiring is still recommended, because polarity-sensitive devices or couplers may exist. [Inference: check each device's data sheet.]

#### Junction Boxes and Distribution

- Choose junction boxes (or field barriers) with appropriate ingress protection and Ex rating for the location.
- Mark each spur and keep a wiring list showing which device connects where.
- Use spur short-circuit protection where plant availability demands it.
- Place junction boxes where service access is practical.

---

### Commissioning and Testing

#### Workflow

```mermaid
flowchart TD
    A["1. Documentation and Ex system review"] --> B["2. Visual and mechanical inspection"]
    B --> C["3. Passive cable tests (unpowered)"]
    C --> D["4. Power-up: supply voltage and current"]
    D --> E["5. Live signal quality measurement"]
    E --> F{"Signal and supply within limits?"}
    F -- No --> G["Correct terminators, spurs, shielding, supply"]
    G --> E
    F -- Yes --> H["6. Device addressing and configuration"]
    H --> I["7. Cyclic data and diagnostics check"]
    I --> J["8. Loop checks and functional tests"]
    J --> K["9. Baseline recording and handover"]
```

#### Passive Tests

Perform these with the supply disconnected and the segment isolated:

| Test | Expected |
| --- | --- |
| Conductor continuity | Low resistance consistent with the cable data (for type A, about 22 Ω/km per conductor) |
| Insulation between conductors and to the shield | Very high resistance with no short |
| Shield continuity | End-to-end, through all junction boxes |
| Terminator presence | Exactly two, at the trunk ends. A measurement across the pair with both terminators connected and DC-blocked reads high at DC because of the capacitors, so verify with the right instrument or with a documented procedure |
| Cable length | Matches the design (TDR or documented drawings) |

Note: The 1 µF capacitors in the terminators block DC, so a simple resistance measurement does not show the 100 Ω terminator resistors. Use a capacitance or impedance measurement, or the tester's dedicated function, to confirm terminators. [Inference: PA testers typically provide a dedicated function for this.]

#### Live Measurements

| Measurement | Purpose |
| --- | --- |
| Supply voltage at the coupler or supply | Confirms correct output and no overload |
| Voltage at the farthest device | Confirms enough supply after cable drop (typically above 9 V) |
| Segment current | Confirms the load is below the supply's limit, with margin |
| Signal amplitude (peak-to-peak) | Within the transmit and receive limits of the standard (roughly 0.75 – 1.0 V transmit and a receiver window of about 0.15 – 1.0 V) |
| Signal shape | Check for ringing or distortion indicating mismatch or missing terminators |
| Noise and ripple | Low ripple on supply and no noise bursts on the line |
| Jitter and bit distortion | Within tester limits |
| Device-specific levels | Compare the amplitude from each device, and look for outliers |

Use PA-capable testers or analyzers and oscilloscopes with differential or isolated probes, and only use certified instruments in hazardous areas.

#### Functional Tests

- Confirm the live list: all expected devices appear with the correct addresses and no duplicates.
- Check cyclic data and the status byte for each device (value plausible, status "good").
- Simulate or force process conditions where possible (for example a pressure calibrator or a loop simulation) and compare the controller readings with the reference.
- Verify alarm limits and diagnostic messages (including NAMUR NE 107 mapping).
- Test fail-safe behavior (for example unplugging a device or removing a spur) and check that the substitute value or fail-safe action behaves as designed.
- Check redundancy functions (couplers, links, power supplies) by controlled failover tests.
- Run a soak test and review error counters.

#### Baseline

Record at handover:

- Segment topology drawing with lengths and spur numbers.
- Supply voltage, segment current, and voltage at the farthest device.
- Signal amplitudes per device and typical waveforms.
- Live list, address table, and GSD versions.
- Ex system documentation and certificates (for Ex segments).
- Test reports, tester serial numbers, and calibration dates.

---

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| No devices appear in the live list | No supply, coupler fault, reversed or open trunk, missing terminators | Check supply voltage, trunk continuity, and terminators |
| Whole segment unstable | Too many devices or excessive current, shorted spur, terminator error | Check segment current, isolate spurs, verify two terminators |
| One device missing | Wrong address, bad spur or connection, device failure, low voltage at that device | Check address, spur wiring, and local voltage |
| Intermittent dropouts | Noise, bad connection, moisture in junction box, marginal signal level | Inspect connections, check shielding, measure signal and noise |
| Low signal amplitude | Missing or extra terminator, excessive cable length, too many devices | Verify terminators, length, and device count |
| High signal distortion | Long spurs, bad impedance match, poor cable | Shorten spurs, check cable type |
| Device undervoltage | High current or long run, supply too low | Recalculate the budget, reduce load, shorten run, or split the segment |
| Device in configuration fault | Module mismatch between GSD configuration and device | Correct the module selection |
| Values shown with bad status | Sensor or device failure, wrong configuration | Read the device diagnostics, and check the sensor and block mode |
| Whole segment fails when a device shorts | No spur protection | Add spur short-circuit protection or field barriers |
| Slow cycle times | Too many devices on the link, or acyclic traffic | Split into more segments, or use a DP/PA link with multiple PA channels |
| Ex segment fails verification | Unapproved device or cable parameters, exceeded length | Recheck against the system certificate and FISCO or entity rules |
| Moisture ingress problems | Poor sealing of junction boxes and glands | Use correct IP rating, seal properly, and inspect periodically |

---

### Comparison with Other Process Fieldbuses

| Aspect | PROFIBUS PA | FOUNDATION Fieldbus H1 | HART (4–20 mA) | Ethernet-APL |
| --- | --- | --- | --- | --- |
| Physical layer | MBP (IEC 61158-2) | MBP (IEC 61158-2) | Analog loop with FSK | 10BASE-T1L (single pair Ethernet) with power |
| Speed | 31.25 kbit/s | 31.25 kbit/s | 1.2 kbit/s (FSK on analog) | 10 Mbit/s |
| Power over bus | Yes | Yes | Yes (2-wire loop) | Yes |
| Ex i capable | Yes | Yes | Yes | Yes (designed for Ex) |
| Control location | Controller or master (cyclic polling) | Control in the field possible | Controller | Controller or edge |
| Common ecosystem | PROFIBUS / PROFINET | FOUNDATION Fieldbus | Universal | PROFINET, EtherNet/IP, HART-IP, OPC UA (via different protocol options) |

PROFIBUS PA and FOUNDATION Fieldbus H1 share the same physical layer standard but have different data link and application layers, so devices are not interchangeable. Ethernet-APL is the Ethernet-based successor to these fieldbuses for process automation, and its transition is typically staged at instrument end-of-life. [Inference: adoption pace depends on the plant, the vendor, and the roadmap.]

---

### Best-Practice Checklist

**Key Points**

- Use type A cable, and respect total length and spur limits for the chosen Ex or non-Ex configuration.
- Terminate exactly twice per segment, at the trunk ends.
- Calculate the current budget and the voltage at the farthest device, and keep reserves (including the FDE allowance).
- Provide spur protection so that a single spur fault does not take down the segment.
- Choose between segment coupler and DP/PA link by size, speed, and redundancy needs.
- In hazardous areas, follow IEC 60079-14, and use FISCO or entity verification, or the high-power trunk with field barriers, with the full set of certificates.
- Keep Ex i cabling (blue) separate and documented, and re-verify after any change.
- Use PA-capable test equipment, and in Ex areas only certified instruments.
- Evaluate the status byte for every process value in the controller logic.
- Design for the PA cycle time, which is typically in the hundreds of milliseconds.
- Record a baseline (voltages, currents, amplitudes, live list) and archive it with the system documentation.
- Plan for lifecycle, including profile-specific GSD use for replacement and possible later migration to Ethernet-APL.

**Conclusion**

PROFIBUS PA combines the DP protocol with the MBP physical layer, which supplies power and data over one twisted pair and supports intrinsically safe operation in hazardous areas. Reliable PA installations rest on correct cabling and termination, a verified current and voltage budget, appropriate spur protection, a documented Ex concept (FISCO, entity, or high-power trunk with field barriers), and structured commissioning that records a baseline. The standardized PA device profile, with its block model and status-qualified process values, gives plants vendor-independent integration and strong diagnostics.

**Related Topics**

- IEC 61158-2 physical layer details and Manchester coding
- FISCO and FNICO design calculations and certification
- High-power trunk and field barrier architectures
- Intrinsic safety fundamentals (IEC 60079-11, IEC 60079-14, IEC 60079-25)
- PROFIBUS PA device profile (PA Profile 3.x) and function blocks
- DPV1 acyclic services, EDD, FDT/DTM, and FDI
- NAMUR NE 107 diagnostics
- DP/PA link redundancy and system redundancy
- PROFIBUS PA testers and analyzers
- FOUNDATION Fieldbus H1 in comparison
- Ethernet-APL and 10BASE-T1L migration