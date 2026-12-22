## RS-232 Electrical and Mechanical Specification


### Overview

RS-232 is a serial interface standard for point-to-point communication between **Data Terminal Equipment (DTE)**, such as a PC or terminal, and **Data Communications Equipment (DCE)**, such as a modem. It was introduced by the Electronic Industries Association (EIA) in 1960. Its revisions are RS-232-C (1969) and **TIA/EIA-232-F** (1997). The international equivalents are ITU-T **V.28** (electrical characteristics), ITU-T **V.24** (circuit definitions) and ISO/IEC **2110** (the DB-25 connector mechanical specification).

The standard specifies four things: electrical signal levels and timing, the functions of the interchange circuits, the mechanical connector and pin assignment, and a set of common subsets of circuits for particular applications. It does **not** define character framing, bit rate selection or a data-link protocol. Asynchronous framing (start bit, data bits, parity, stop bit) is implemented by a UART, and the 11-bit and 10-bit character formats commonly used with RS-232 are conventions layered on top of it.

**Key Points**

- Single-ended (unbalanced) signaling referenced to a common signal ground
- Bipolar voltage levels with inverted logic: a negative voltage is logic 1 (Mark), a positive voltage is logic 0 (Space)
- Driver output swing of at least ±5 V and at most ±15 V under load; receiver threshold of ±3 V
- Nominal maximum cable length is stated in the standard as a cable capacitance limit (2500 pF in the original revisions), with roughly 15 m (50 ft) as the traditional rule of thumb
- Specified maximum signaling rate of 20 kbps in RS-232-C and TIA-232-F. Practical devices run at 115.2 kbps and beyond over short cables, and this exceeds the original specification
- Connectors: DB-25 (original), DE-9 (commonly called DB-9, from the IBM PC AT) and several other shells
- Point-to-point, full-duplex by circuit definition, one driver and one receiver per line
- Values and behaviors vary between revisions and implementations. Verify against TIA-232-F and the datasheets of the specific transceivers used

### Terminology: DTE and DCE

| Term | Meaning | Typical example |
| --- | --- | --- |
| **DTE** | Data Terminal Equipment: the end device that originates or consumes data | PC, terminal, PLC serial port, data logger |
| **DCE** | Data Communications Equipment: the device that provides the network connection | Modem, multiplexer, many serial-to-network converters |

The names tell each side which pins are driven and which are received. A DTE **transmits** on TxD and **receives** on RxD. A DCE transmits on RxD (from its own point of view, the data it sends *to* the DTE appears on the circuit named RxD) and receives on TxD. Circuit names are always written from the **DTE's perspective**, which is a frequent source of confusion.

### Electrical Specification

#### Voltage Levels and Logic Polarity

RS-232 signals swing both above and below ground. Logic polarity is inverted compared with TTL.

| Condition | Data circuit (TxD, RxD) | Control circuit (RTS, CTS, DTR, DSR, DCD, RI) |
| --- | --- | --- |
| Logic 1 (Mark) | Negative voltage | OFF |
| Logic 0 (Space) | Positive voltage | ON |

| Parameter | Driver (transmitter) | Receiver |
| --- | --- | --- |
| Valid logic 1 / OFF | −5 V to −15 V (loaded) | −3 V or more negative (down to −25 V) |
| Valid logic 0 / ON | +5 V to +15 V (loaded) | +3 V or more positive (up to +25 V) |
| Transition region |  | −3 V to +3 V is undefined, and the receiver output may be either state |
| Open-circuit driver voltage | No more than ±25 V |  |
| Short-circuit current | No more than 500 mA (with the driver surviving a short to any other conductor) |  |
| Load resistance (receiver input) |  | 3 kΩ to 7 kΩ |
| Receiver input capacitance |  | Limited as part of the total 2500 pF cable-plus-receiver budget |

The gap between the receiver threshold (±3 V) and the guaranteed driver level (±5 V) leaves **2 V of noise margin**. A signal between −3 V and +3 V is in the transition region and must be traversed quickly.

#### Why ±12 V or ±9 V Appears in Practice

Old systems often had ±12 V rails, so drivers like the classic MC1488 produced about ±9 V to ±11 V under load. Modern single-supply devices (for example MAX232-style parts) use on-chip **charge pumps** to generate approximately ±6 V to ±10 V from a single 3.3 V or 5 V supply. All of these meet the ±5 V minimum under rated load.

#### Slew Rate Limiting

The standard limits the rate of change of the driver output to reduce crosstalk and radiated emissions.

$$\text{Maximum slew rate} = 30\ \text{V}/\mu\text{s}$$

The signal must also cross the transition region (from −3 V to +3 V, a 6 V span) in a time that is a limited fraction of the bit time. In TIA-232-F this transition time is no greater than 4% of the unit interval (bit time). The 30 V/µs ceiling means a 6 V transition takes at least 0.2 µs.

**Example: transition time at 19 200 bps**

$$T_b = \frac{1}{19\,200} \approx 52.08\ \mu\text{s}$$



$$t_{\text{transition,max}} = 0.04 \times 52.08\ \mu\text{s} \approx 2.08\ \mu\text{s}$$

A driver crossing 6 V in 2.08 µs has a slew rate of about 2.9 V/µs, which is within both limits.

Many modern RS-232 transceivers offer *controlled slew-rate* variants for low EMI and *high-speed* variants (for example 250 kbps to 1 Mbps) that violate the original 30 V/µs limit. Treat the high-speed variants as outside the strict specification and consult the datasheet [Unverified for any particular part].

#### Signal Waveform

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="12">
<text x="380" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">RS-232 Voltage Levels and Receiver Thresholds (svg_diagram)</text>
<g stroke="#888888" stroke-width="1">
<line x1="80" y1="165" x2="700" y2="165" />
</g>
<g stroke="#c05621" stroke-width="1" stroke-dasharray="5 4">
<line x1="80" y1="130" x2="700" y2="130" />
<line x1="80" y1="200" x2="700" y2="200" />
</g>
<g stroke="#718096" stroke-width="1" stroke-dasharray="2 4">
<line x1="80" y1="95" x2="700" y2="95" />
<line x1="80" y1="235" x2="700" y2="235" />
</g>
<rect x="80" y="130" width="620" height="70" fill="#fbd38d" fill-opacity="0.25" stroke="none" />
<text x="76" y="169" text-anchor="end" fill="currentColor">0 V</text>
<text x="76" y="134" text-anchor="end" fill="currentColor">+3 V</text>
<text x="76" y="204" text-anchor="end" fill="currentColor">-3 V</text>
<text x="76" y="99" text-anchor="end" fill="currentColor">+5 V</text>
<text x="76" y="239" text-anchor="end" fill="currentColor">-5 V</text>
<text x="390" y="168" text-anchor="middle" fill="currentColor" font-size="11">Transition region (undefined)</text>
<path d="M80,235 L140,235 L146,95 L260,95 L266,235 L320,235 L326,95 L380,95 L386,235 L500,235 L506,95 L560,95 L566,235 L700,235" fill="none" stroke="#2b6cb0" stroke-width="2.5" />
<text x="110" y="255" text-anchor="middle" fill="currentColor">Idle (1)</text>
<text x="203" y="85" text-anchor="middle" fill="currentColor">Start (0)</text>
<text x="293" y="255" text-anchor="middle" fill="currentColor">1</text>
<text x="353" y="85" text-anchor="middle" fill="currentColor">0</text>
<text x="443" y="255" text-anchor="middle" fill="currentColor">1</text>
<text x="533" y="85" text-anchor="middle" fill="currentColor">0</text>
<text x="633" y="255" text-anchor="middle" fill="currentColor">1 (Stop / Idle)</text>
<text x="380" y="295" text-anchor="middle" fill="currentColor" font-size="11">Schematic: negative voltage = logic 1 (Mark), positive voltage = logic 0 (Space). Edges are slew-rate limited in real drivers.</text>
</svg>

#### Timing Constraints

- Signal rate limit in the standard: 20 kbps (TIA-232-F also references higher rates informally in applications)
- Maximum slew rate: 30 V/µs
- Transition time through the −3 V to +3 V region: no more than 4% of the unit interval, or 1 ms, whichever is smaller [Unverified exact phrasing; confirm in TIA-232-F]
- Control circuits are generally slow-changing and have timing requirements defined by the application (for example modem handshake)

#### Cable Length and Capacitance

TIA-232-F expresses the limit as a **load capacitance** and not as a fixed distance. The driver must work into a total shunt capacitance of up to **2500 pF** (RS-232-C and later), including both the cable and the receiver input.

**Example: capacitance-limited cable length**

With a low-capacitance cable of 50 pF/m (typical of some instrumentation cable) and a receiver input of about 20 pF:

$$L_{\max} \approx \frac{2500 - 20}{50} \approx 49.6\ \text{m}$$

With a standard multi-conductor cable at about 100 pF/m (a 15 m run totals 1500 pF):

$$L_{\max} \approx \frac{2500 - 20}{100} \approx 24.8\ \text{m}$$

The familiar figure of 15 m (50 ft) comes from earlier revisions that cited it directly, and it is conservative for good cable at low rates. Distance at a given baud rate also depends on the transceiver, cable type and noise, and values from vendor application notes should be preferred [Unverified for any specific installation].

**Typical practical guidance (illustrative, cable- and driver-dependent)**

| Baud rate | Typical reliable distance |
| --- | --- |
| 9 600 | Up to roughly 15–60 m, depending on cable capacitance |
| 19 200 | About 15–30 m |
| 115 200 | About 3–15 m |

#### Ground and Isolation

RS-232 uses a **single-ended** signal. Each signal is measured against a shared **signal ground** (pin 5 on DE-9, pin 7 on DB-25). Because the signal ground carries return current, the two devices' grounds are tied together.

- **Ground potential difference.** If the two devices sit at different ground potentials, the offset adds to the signal and eats into the 2 V noise margin. A few volts of offset can corrupt data, and larger offsets can damage drivers.
- **Protective (chassis) ground** (DB-25 pin 1) is for the shield and chassis, and should not be used as signal return.
- **Isolation** (optocouplers, digital isolators or isolated DC/DC converters) is recommended in industrial settings, where long cables, different power circuits and lightning or surge exposure are common. Isolated RS-232 transceivers exist as single packages.
- **Differential alternatives** such as RS-422 and RS-485 are chosen when distance or noise exceeds RS-232's capability.

#### Receiver Input and Fail-Safe Behavior

An unconnected receiver input is pulled toward ground by its internal 3 kΩ to 7 kΩ resistor, so it sits at 0 V in the undefined region. Many modern receivers add hysteresis (for example 0.5 V to 1 V) and some include a fail-safe feature that interprets an open or shorted input as a defined logic level. Behavior varies by device, so check the datasheet.

### Interchange Circuits and Functions

#### Signal Groups

RS-232 defines about 25 circuits (V.24 numbers them 100-series). The ones used in most applications are:

| Circuit | Abbreviation | Direction (from DTE) | Function |
| --- | --- | --- | --- |
| Transmitted Data | TxD (TD) | Out | Data from DTE to DCE |
| Received Data | RxD (RD) | In | Data from DCE to DTE |
| Request To Send | RTS | Out | DTE requests permission to transmit |
| Clear To Send | CTS | In | DCE indicates it is ready to receive |
| Data Set Ready | DSR | In | DCE is powered and ready |
| Data Terminal Ready | DTR | Out | DTE is powered and ready |
| Data Carrier Detect | DCD (CD) | In | DCE sees a valid carrier from the remote end |
| Ring Indicator | RI | In | DCE detects an incoming ring |
| Signal Ground | SG (GND) |  | Common return |
| Protective Ground | PG |  | Chassis and shield |

Additional circuits cover secondary channels, transmitter and receiver signal timing (for synchronous operation), and test modes. They are rarely used on modern equipment.

### Mechanical Specification

#### DB-25 (ISO 2110)

The original standard connector is the **25-pin D-subminiature** (DB-25). The DTE side typically carries a **male** (pins) connector, and the DCE side a **female** (sockets) connector, which allows a straight-through cable to connect them.

| Pin | Circuit | Pin | Circuit |
| --- | --- | --- | --- |
| 1 | Protective Ground | 14 | Secondary TxD |
| 2 | TxD | 15 | Transmit Clock (DCE) |
| 3 | RxD | 16 | Secondary RxD |
| 4 | RTS | 17 | Receive Clock |
| 5 | CTS | 18 | Local Loopback (some uses) |
| 6 | DSR | 19 | Secondary RTS |
| 7 | Signal Ground | 20 | DTR |
| 8 | DCD | 21 | Remote Loopback |
| 9–10 | Reserved (test) | 22 | RI |
| 11 | Unassigned | 23 | Data Rate Select |
| 12 | Secondary DCD | 24 | Transmit Clock (DTE) |
| 13 | Secondary CTS | 25 | Test mode / unassigned |

The secondary channel and clock assignments differ slightly between revisions and between ITU-T V.24 and TIA-232, so treat the listing for pins 11–25 as an approximate overview [Unverified; confirm in the standard].

#### DE-9 (commonly "DB-9")

The IBM PC AT introduced a **9-pin D-subminiature** connector that carries only the signals used by asynchronous serial ports. TIA-574 standardizes this 9-position form. The correct shell name is **DE-9**, and "DB-9" is the widespread colloquial name.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">DE-9 Male Connector, DTE, Front View (svg_diagram)</text>
<path d="M120,60 L520,60 L500,160 L140,160 Z" fill="none" stroke="#2b6cb0" stroke-width="2" />
<g fill="#2b6cb0">
<circle cx="180" cy="90" r="9" />
<circle cx="250" cy="90" r="9" />
<circle cx="320" cy="90" r="9" />
<circle cx="390" cy="90" r="9" />
<circle cx="460" cy="90" r="9" />
<circle cx="215" cy="130" r="9" />
<circle cx="285" cy="130" r="9" />
<circle cx="355" cy="130" r="9" />
<circle cx="425" cy="130" r="9" />
</g>
<g fill="#ffffff" font-size="11" text-anchor="middle" font-weight="bold">
<text x="180" y="94">1</text>
<text x="250" y="94">2</text>
<text x="320" y="94">3</text>
<text x="390" y="94">4</text>
<text x="460" y="94">5</text>
<text x="215" y="134">6</text>
<text x="285" y="134">7</text>
<text x="355" y="134">8</text>
<text x="425" y="134">9</text>
</g>
<g fill="currentColor" text-anchor="middle" font-size="11">
<text x="180" y="50">DCD</text>
<text x="250" y="50">RxD</text>
<text x="320" y="50">TxD</text>
<text x="390" y="50">DTR</text>
<text x="460" y="50">GND</text>
<text x="215" y="185">DSR</text>
<text x="285" y="185">RTS</text>
<text x="355" y="185">CTS</text>
<text x="425" y="185">RI</text>
</g>
<text x="320" y="225" text-anchor="middle" fill="currentColor" font-size="11">Looking at the pins of the male connector: the wider row (pins 1-5) is on top, with pin 1 at the upper left.</text>
</svg>

| DE-9 Pin | Circuit | DE-25 Equivalent | Direction (DTE) |
| --- | --- | --- | --- |
| 1 | DCD | 8 | In |
| 2 | RxD | 3 | In |
| 3 | TxD | 2 | Out |
| 4 | DTR | 20 | Out |
| 5 | GND | 7 |  |
| 6 | DSR | 6 | In |
| 7 | RTS | 4 | Out |
| 8 | CTS | 5 | In |
| 9 | RI | 22 | In |

**Gender rule of thumb.** A PC serial port is a **male DE-9** (DTE). A modem or a DCE device presents a **female** connector. Many other instruments and converters ignore this rule, so always check the documentation and pinout.

**Mechanical parameters of D-subminiature shells (typical)**

| Parameter | DE-9 | DB-25 |
| --- | --- | --- |
| Pin pitch | 2.77 mm (0.109 in) within a row | 2.77 mm (0.109 in) |
| Row spacing | 2.84 mm (0.112 in) | 2.84 mm (0.112 in) |
| Shell width (outer, approximate) | About 30.8 mm | About 53.0 mm |
| Retention | Jackscrews (UNC 4-40) or thumbscrews, with 12.5 mm spacing between screws on DE-9 | UNC 4-40, with 47.04 mm screw spacing on DB-25 [Unverified exact dimensions; see the ISO 2110 / MIL-DTL-24308 drawings] |

#### Other Connectors in the Field

- **RJ45 / RJ12 / RJ11 (modular):** used on network equipment console ports (the Cisco rollover pinout is the well-known case) and in some industrial devices. Pin assignments are vendor-specific.
- **Screw terminals or pluggable terminal blocks:** common on PLCs, RTUs and industrial converters, usually labeled TxD, RxD and GND.
- **Micro-USB, USB-C and other serial-over-USB bridges:** carry UART-level signals that become RS-232 only after an external level shifter.
- **TIA-574 (DE-9 for asynchronous DTE-DCE)** and **EIA-561 (RJ45 serial)** are the formal specifications for the two common reduced forms.

### Cabling: Straight-Through, Null Modem and Loopback

#### Straight-Through (DTE to DCE)

Connect each pin to the same-numbered pin: TxD to TxD, RxD to RxD, and so on. This works when one end is a DTE (for example a PC) and the other is a DCE (for example a modem).

#### Null Modem (DTE to DTE)

Two DTEs would both transmit on TxD and receive on RxD, so a **null modem** crosses the data lines. Three common variants exist for DE-9 to DE-9.

| Variant | Connections | Use |
| --- | --- | --- |
| **3-wire** | TxD(3) ↔ RxD(2), RxD(2) ↔ TxD(3), GND(5) ↔ GND(5) | Software (XON/XOFF) or no flow control |
| **Loopback handshake** | As above, with RTS(7)→CTS(8) and DTR(4)→DSR(6)+DCD(1) looped back on each end | Satisfies handshake checks without real flow control |
| **Full handshake** | TxD↔RxD (crossed), RTS↔CTS (crossed), DTR↔DSR and DCD (crossed), GND↔GND | Hardware (RTS/CTS) flow control |

```mermaid
flowchart LR
    subgraph A[DTE A, DE-9]
        A3[3 TxD]
        A2[2 RxD]
        A7[7 RTS]
        A8[8 CTS]
        A4[4 DTR]
        A6[6 DSR]
        A5[5 GND]
    end
    subgraph B[DTE B, DE-9]
        B2[2 RxD]
        B3[3 TxD]
        B8[8 CTS]
        B7[7 RTS]
        B6[6 DSR]
        B4[4 DTR]
        B5[5 GND]
    end
    A3 --> B2
    B3 --> A2
    A7 --> B8
    B7 --> A8
    A4 --> B6
    B4 --> A6
    A5 --- B5
```

#### Loopback Plug

A **loopback plug** ties TxD to RxD (pins 2 and 3 on DE-9), and often RTS to CTS and DTR to DSR. It is used with terminal software to test a port: any character sent should be received immediately.

### Flow Control Using Handshake Circuits

| Method | Mechanism | Notes |
| --- | --- | --- |
| **None** | Data flows without regard to the receiver's state | Fine for low rates or when the receiver always keeps up |
| **Software (XON/XOFF)** | Receiver sends ASCII DC3 (0x13) to pause, DC1 (0x11) to resume | Needs only 3 wires. Cannot be used with binary data unless those bytes are escaped |
| **Hardware (RTS/CTS)** | DTE asserts RTS when it can receive, and DCE asserts CTS when it can receive | Needs extra wires. Reliable with binary data |
| **DTR/DSR** | Same idea as RTS/CTS, using a different pair | Used by some printers and legacy devices |

Note that the original RTS/CTS meaning was half-duplex modem control, which is "request permission to transmit". Modern use as **bidirectional flow control** (RTS = ready to receive) is a conventional reinterpretation that TIA-232-F does not describe. Interoperability depends on both ends using the same convention.

### Asynchronous Character Framing

RS-232 itself does not define framing, but the typical async format on RS-232 lines is:

| Field | Bits | Notes |
| --- | --- | --- |
| Idle |  | Line held at Mark (negative voltage) |
| Start bit | 1 | Space (0) |
| Data bits | 5 to 8 (commonly 8) | LSB first |
| Parity | 0 or 1 | None, even, odd, mark or space |
| Stop bit(s) | 1, 1.5 or 2 | Mark (1) |

For the common 8N1 format, a character is 10 bits long.

$$\text{Effective byte rate} = \frac{\text{baud}}{10}$$

**Example**

At 115 200 baud with 8N1, the byte rate is

$$\frac{115\,200}{10} = 11\,520\ \text{bytes/s}$$

and one bit lasts $1/115\,200 \approx 8.68\ \mu\text{s}$.

At 9 600 baud with 7E1 (11 bits per character), a character takes $11/9600 \approx 1.146$ ms.

### Level Conversion Between UART and RS-232

A microcontroller UART uses **TTL/CMOS levels** (0 V and 3.3 V or 5 V) with true polarity (idle is high). An RS-232 line needs inverted bipolar levels, so a **level shifter** (line driver/receiver) sits between them.

```mermaid
flowchart LR
    MCU[MCU UART, 3.3 V or 5 V logic] -->|TX, TTL| DRV[RS-232 driver]
    DRV -->|TxD, approx -8 V / +8 V| CONN[DE-9 connector]
    CONN -->|RxD, approx -8 V / +8 V| RCV[RS-232 receiver]
    RCV -->|RX, TTL| MCU
    CP[Charge pump + capacitors] -.->|generates +V and -V rails| DRV
```

Typical single-supply transceivers (the MAX232 family and its 3.3 V successors) include a charge pump and four external capacitors, usually 0.1 µF to 1 µF. Features differ across parts: ESD protection (commonly ±15 kV on the line pins), auto-shutdown, multiple driver/receiver channels (to support RTS/CTS), and data rate (120 kbps up to 1 Mbps) [Unverified for any specific part, check the datasheet].

**Warning:** connecting a ±12 V RS-232 line directly to a microcontroller pin damages the pin. Likewise, a bare TTL-level USB-to-serial adapter is **not** RS-232 and cannot be directly connected to RS-232 equipment, even though the cable ends may look similar.

### Voltage Level Comparison with Related Interfaces

| Interface | Signaling | Logic 1 | Logic 0 | Typical use |
| --- | --- | --- | --- | --- |
| UART TTL (5 V) | Single-ended, unipolar | 5 V (idle high) | 0 V | On-board |
| UART CMOS (3.3 V) | Single-ended, unipolar | 3.3 V (idle high) | 0 V | On-board |
| **RS-232** | Single-ended, bipolar, inverted | −3 V to −15 V | +3 V to +15 V | Short point-to-point |
| RS-423 (V.10) | Single-ended, ±4 V to ±6 V, one-driver-many-receivers |  |  | Legacy |
| RS-422 (V.11) | Differential, point-to-multipoint |  |  | Longer runs, up to about 1200 m |
| RS-485 | Differential, multipoint |  |  | Industrial multidrop, up to about 1200 m |

### Practical Example: Connecting a PLC to a PC

Suppose a PLC has a DE-9 **female** port wired as a DCE-style serial port, and a PC has a **male** DE-9 DTE port.

1. **Check gender and role.** PC is DTE (male). A PLC with a female port is usually wired as DCE, so a straight-through cable is expected. Confirm in the PLC manual, because some PLCs are wired as DTE.
2. **Choose the cable.** Straight-through if the PLC is DCE. Null modem if the PLC is DTE.
3. **Match the framing.** Set baud rate, data bits, parity and stop bits identically on both ends (for example 19 200, 8E1).
4. **Verify the handshake.** If the PLC needs DSR or CTS asserted, either use a cable that supplies them or loop the PC's DTR to DSR and RTS to CTS inside the connector.
5. **Check the voltages.** With a multimeter or scope, an idle TxD line from the PC should read a steady negative voltage (typically −5 V to −12 V). A reading near 0 V suggests an open line or a port that is not powered.
6. **Test with loopback.** Short pins 2 and 3 on the PC's connector and send characters from a terminal program to confirm the port works before attaching the PLC.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| No data in either direction | Wrong cable type (straight vs null modem) or swapped TxD/RxD | Compare pinouts. A DTE-to-DTE link needs a crossover |
| Garbage characters | Baud rate, parity or data-bit mismatch | Set both ends identically. Check for 7 vs 8 data bits |
| Intermittent errors at higher baud | Cable too long, high capacitance or noise | Reduce baud rate, shorten the cable or use low-capacitance shielded cable |
| Works at short distance only | Capacitance exceeds 2500 pF, or marginal driver | Compute cable capacitance and try a stronger transceiver |
| Port dead after a surge or plug-in | Driver or receiver damaged by ground offset, ESD or miswiring | Test the port with a loopback and replace the transceiver |
| Lines near 0 V | Driver not powered, charge pump failed or capacitors missing | Check supply, charge pump capacitors and shutdown pin |
| Data stalls with flow control enabled | Handshake lines not connected or inverted | Enable loopback handshake or fix RTS/CTS wiring |
| Device "not ready" or no carrier | DSR or DCD not asserted | Jumper or loop DTR to DSR and DCD at the connector |
| USB-serial adapter produces garbage on equipment | Adapter outputs TTL, not RS-232 | Use a true RS-232 adapter, or add a level shifter |
| Ground noise or hum | Ground loop between devices | Use isolated transceivers or a shielded cable grounded at one end |

### Design and Installation Guidelines

- Keep RS-232 cables **short** (typically under 15 m) and use shielded, low-capacitance cable where possible.
- Provide a **common signal ground** and a shield, and avoid running signal return through the chassis ground.
- Add **ESD and surge protection** (TVS diodes or transceivers with built-in ±15 kV ESD protection) on ports that are accessible or exposed to long cable runs.
- Use **isolated** RS-232 in industrial environments with differing ground potentials.
- **Document the connector gender and DTE/DCE role** for every port.
- Use **hardware flow control** for binary protocols at higher baud rates, and software flow control only with text-only data.
- For longer distances, multiple devices or noisy environments, consider **RS-422 or RS-485**, or a serial-to-Ethernet converter.
- Never hot-plug equipment that is not designed for it. Connect the ground first where possible.

### Conclusion

RS-232 is a single-ended, bipolar, inverted-logic standard intended for short point-to-point links between DTE and DCE equipment. Its electrical definition (±3 V receiver threshold, ±5 V to ±15 V driver output, 30 V/µs slew limit and 2500 pF load capacitance) bounds speed and distance, and its mechanical definition (DB-25 originally, DE-9 in practice, along with RJ45 and terminal-block variants) fixes pin assignments and connector gender. Reliable use depends on correct DTE/DCE identification, the right cable type (straight-through, null modem or loopback), matching UART framing, proper handshake wiring and a common ground. Because the signaling is unbalanced, it is vulnerable to ground offsets and noise, and industrial installations often add isolation or move to differential standards when range or robustness requires it.

**Related Topics**

- UART operation: baud rate generation, oversampling and framing errors
- RS-422 and RS-485 differential signaling and termination
- TIA-574, EIA-561 and other serial connector pinout standards
- Modem control signals and the AT command set
- Flow control: XON/XOFF, RTS/CTS and DTR/DSR in practice
- Serial-to-Ethernet device servers and virtual COM ports
- Isolation techniques for serial links and surge protection
- Serial protocol analysis with oscilloscopes and logic analyzers
- Modbus RTU over RS-232 and RS-485
- Level shifting between TTL, RS-232 and USB-UART bridges