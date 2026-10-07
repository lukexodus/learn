## RS-232 Electrical and Mechanical Specification


RS-232 (formally **TIA/EIA-232-F**, with the international counterparts **ITU-T V.24** for circuit definitions, **V.28** for electrical characteristics, and **ISO/IEC 2110** for the DB-25 connector) is a single-ended, unbalanced, point-to-point serial interface originally defined to connect **Data Terminal Equipment (DTE)** to **Data Communication Equipment (DCE)**, such as a terminal and a modem. Despite its age, RS-232 remains widely used in industrial networks for PLC programming ports, console ports on switches and gateways, barcode readers, scales, instruments, CNC controllers, and legacy device servers. Understanding its electrical levels, signal definitions, connector pinouts, and cabling limits is essential for interfacing legacy equipment and for troubleshooting.

### Terminology

- **DTE (Data Terminal Equipment):** The endpoint device, typically a computer, terminal, or PLC. A DTE transmits on TxD and receives on RxD.
- **DCE (Data Communication Equipment):** The intermediate device, typically a modem or multiplexer. A DCE receives on TxD and transmits on RxD.
- **Mark / Space:** Logic 1 is the **mark** state (idle), and logic 0 is the **space** state.
- **Single-ended signaling:** Each signal is a voltage on one wire measured relative to a common signal ground. There is no differential pair.
- **Null modem:** A cable or adapter that crosses TxD and RxD (and handshake lines) so two DTEs can communicate directly.
- **Handshaking / flow control:** Control of data flow using hardware lines (RTS/CTS, DTR/DSR) or in-band characters (XON/XOFF).
- **Slew rate:** The rate of voltage change on a transition, in V/µs, limited by the standard to control crosstalk and EMI.
- **Charge-pump transceiver:** An IC that generates the positive and negative RS-232 voltages from a single 3.3 V or 5 V supply.

### Standards Landscape

| Standard | Scope |
| --- | --- |
| TIA/EIA-232-F (1997) | Interface between DTE and DCE employing serial binary data interchange (electrical, functional, and mechanical) |
| ITU-T V.28 | Electrical characteristics for unbalanced double-current interchange circuits |
| ITU-T V.24 | List of definitions for interchange circuits between DTE and DCE |
| ISO/IEC 2110 | 25-pole DTE/DCE interface connector and contact number assignments |
| ISO/IEC 4902 | 37-pole and 9-pole DTE/DCE interface connectors [Inference] The 9-pin connector in common use derives from the IBM PC/AT convention, and its mechanical use is largely de facto. |
| TIA/EIA-574 | 9-position non-synchronous interface between DTE and DCE (formalizes the DE-9 pinout) |

**Key Points**

- The original RS-232-C (1969) defined the DB-25 connector. The DE-9 (commonly called "DB-9") pinout became the de facto standard from the IBM PC/AT and was later formalized in TIA/EIA-574.
- The designation "RS" (Recommended Standard) was replaced by "EIA" and later "TIA/EIA," but "RS-232" remains the universal name.
- Real devices frequently deviate from the standard (for example, omitting handshake lines, using non-standard connectors, or using TTL-level "serial" that is often mislabeled as RS-232), so verifying the actual voltage levels and pinout is necessary.

### Electrical Specification

#### Voltage Levels

RS-232 uses **bipolar, inverted (negative) logic** on data lines, and the meaning of a voltage differs between data and control circuits.

| Signal Type | Logic 1 (Mark / OFF) | Logic 0 (Space / ON) | Undefined Region |
| --- | --- | --- | --- |
| Data circuits (TxD, RxD) | −3 V to −15 V | +3 V to +15 V | −3 V to +3 V |
| Control circuits (RTS, CTS, DTR, DSR, DCD, RI) | −3 V to −15 V (OFF) | +3 V to +15 V (ON) | −3 V to +3 V |

**Driver (transmitter) output levels:**

- Loaded output voltage must be at least **±5 V** and no more than **±15 V** with a load of 3 kΩ to 7 kΩ.
- Open-circuit output voltage must not exceed **±25 V**.
- Common driver supply rails are ±12 V (traditional), ±9 V, or on-chip charge-pump derived levels (typically about ±5.5 V to ±10 V at 3.3 V to 5 V supply).

**Receiver input levels:**

- Input thresholds: a signal above **+3 V** is recognized as ON/space, and below **−3 V** as OFF/mark.
- The region between −3 V and +3 V is the **transition region** and the receiver output is undefined, which is why receivers commonly include hysteresis (often around 0.5 V to 1 V) to reject noise.
- Receiver input voltage tolerance is **±25 V** without damage.
- Receiver input impedance: **3 kΩ to 7 kΩ** (resistive), with input capacitance limited (see below).

```mermaid
flowchart LR
    subgraph Voltage Axis
    A["+15 V  max driver"] --> B["+5 V  min driver output"]
    B --> C["+3 V  receiver ON threshold"]
    C --> D["Transition region -3 V to +3 V undefined"]
    D --> E["-3 V  receiver OFF threshold"]
    E --> F["-5 V  min driver output"]
    F --> G["-15 V  max driver"]
    end
    C -.-> H["Logic 0 / Space / ON"]
    E -.-> I["Logic 1 / Mark / OFF"]
```

**Key Points**

- The **noise margin** is 2 V on the driver side versus receiver thresholds (minimum ±5 V driven against ±3 V threshold). This margin, together with the large voltage swing, is what allows RS-232 to tolerate moderate noise and cable attenuation compared with TTL.
- The inversion of logic relative to voltage is a frequent source of confusion. **Idle line = mark = negative voltage = logic 1.** A start bit is a space (positive voltage, logic 0).
- Many modern "RS-232" ports on embedded products deliver only about ±5 V to ±6 V from charge pumps, which is within specification but leaves less margin on long cables.

#### Timing, Slew Rate, and Data Rate

- **Maximum slew rate:** 30 V/µs. This limit controls crosstalk and radiated emissions.
- **Transition region traversal:** The signal must pass through the ±3 V region monotonically and, for data circuits, within **4 percent of a unit interval** (or 1 ms, whichever is less) for TIA-232-F. [Inference] Exact timing clauses should be confirmed against the standard text.
- **Data rate:** The standard specifies rates up to **20 kb/s** for the maximum cable capacitance and length. In practice, rates of 9600, 19200, 38400, 57600, and 115200 b/s are common, and many transceivers support 230.4 kb/s, 460.8 kb/s, 921.6 kb/s, and higher (up to 1 Mb/s for some "high-speed" parts) over short cables.
- Higher rates over longer cables are non-standard and depend on cable capacitance, driver strength, and receiver design.

The minimum unit interval (bit time) is:

$$T_{bit} = \frac{1}{R_{baud}}$$

At 9600 baud, $T_{bit} \approx 104.2\ \mu s$. At 115200 baud, $T_{bit} \approx 8.68\ \mu s$.

#### Load and Cable Capacitance

- The **total load capacitance** seen by the driver, including cable and receiver, is limited to **2500 pF** in the original RS-232-C definition and V.28 practice. [Inference] TIA-232-F retains this 2500 pF figure as the load capacitance guidance, and some sources cite it as the cable-length-limiting parameter.
- Since typical cable capacitance is about 40 to 100 pF/m depending on construction, the 2500 pF budget gives the commonly quoted **15 m (50 ft)** maximum length for standard cable.
- The driver slew and the RC filtering of the cable both distort edges as cable length or baud rate increases.

The time constant of the driver output resistance and load capacitance approximates edge degradation:

$$\tau = R_{out} C_{load}$$

**Example**

Estimating maximum cable length from the capacitance budget.

Assume cable capacitance is 60 pF/m and the receiver input capacitance plus connector capacitance is 200 pF.

$$C_{cable,max} = 2500 - 200 = 2300\ \text{pF}$$



$$L_{max} = \frac{2300\ \text{pF}}{60\ \text{pF/m}} \approx 38\ \text{m}$$

**Output**

The 2500 pF budget alone would allow roughly 38 m with this low-capacitance cable, but the standard's commonly quoted 15 m is conservative and assumes higher-capacitance cable. Actual reach also depends on baud rate, driver output level, and noise environment, and beyond the standard limit it is a design judgment rather than a compliant configuration. [Inference]

#### Driver and Receiver Characteristics Summary

| Parameter | Specification (typical from TIA-232-F / V.28) |
| --- | --- |
| Driver loaded output | ±5 V min, ±15 V max (3 kΩ to 7 kΩ load) |
| Driver open-circuit voltage | ±25 V max |
| Driver output short-circuit current | 500 mA max (must not be damaged by shorting to any other conductor) |
| Driver output impedance (power off) | 300 Ω min, to protect against powered-off contention |
| Receiver input resistance | 3 kΩ to 7 kΩ |
| Receiver input threshold | ±3 V |
| Receiver input voltage range | ±25 V |
| Maximum slew rate | 30 V/µs |
| Load capacitance | 2500 pF max |
| Maximum data rate | 20 kb/s (standard), higher rates non-standard |

**Key Points**

- Because receiver input resistance is only 3 kΩ to 7 kΩ, one driver can typically drive **only one receiver**. RS-232 is point-to-point and does not support multidrop.
- Drivers must tolerate a **short circuit to any other conductor** in the cable, including other signals and ground, without damage. This robustness is one reason the interface has been durable.
- The 300 Ω power-off output impedance ensures an unpowered device does not load the line excessively.

### Signal Definitions and Circuit Functions

#### Principal Signals (Asynchronous Use)

| Signal | Abbrev. | Direction (from DTE) | Function |
| --- | --- | --- | --- |
| Transmitted Data | TxD | DTE → DCE | Serial data output from the DTE |
| Received Data | RxD | DCE → DTE | Serial data input to the DTE |
| Request To Send | RTS | DTE → DCE | DTE requests permission to send (or, in modern use, indicates it is ready to receive) |
| Clear To Send | CTS | DCE → DTE | DCE indicates it is ready to accept data |
| Data Set Ready | DSR | DCE → DTE | DCE is powered and ready |
| Data Terminal Ready | DTR | DTE → DCE | DTE is powered and ready, and requests a connection |
| Data Carrier Detect | DCD | DCE → DTE | DCE detects a valid carrier from the remote end |
| Ring Indicator | RI | DCE → DTE | Incoming call indication |
| Signal Ground | GND | Common | Reference for all signals |
| Protective Ground | PG | Chassis | Shield or chassis connection (DB-25 pin 1) |

The standard also defines secondary channel signals and synchronous timing signals (transmit clock and receive clock) on the DB-25 connector, but these are rare in modern industrial use.

**Key Points**

- **Direction is defined from the DTE perspective.** The same signal name (for example, TxD) is an output at the DTE and an input at the DCE.
- In modern usage, **RTS/CTS hardware flow control** typically means "RTS = I am ready to receive" (an RTR interpretation) and "CTS = the other side is ready to receive," which differs from the original half-duplex modem meaning of "request to transmit." This is why some equipment documentation labels RTS as RTR. [Inference] The behavior is implementation-specific, so device manuals govern.
- **DTR/DSR** is often used as a second hardware flow control pair or for presence detection. **DCD** and **RI** are unused by most industrial devices.

### Mechanical Specification

#### DB-25 Connector (ISO/IEC 2110, original RS-232-C)

- 25-pin D-subminiature (DB-25), **male** on the DTE and **female** on the DCE by convention.
- The full pin assignment supports primary and secondary channels and synchronous clocks.

| Pin | Signal | Direction (from DTE) |
| --- | --- | --- |
| 1 | Protective (chassis) ground | Chassis |
| 2 | TxD | Out |
| 3 | RxD | In |
| 4 | RTS | Out |
| 5 | CTS | In |
| 6 | DSR | In |
| 7 | Signal ground | Common |
| 8 | DCD | In |
| 15 | Transmit clock (DCE source) | In |
| 17 | Receive clock | In |
| 20 | DTR | Out |
| 22 | RI | In |
| 24 | Transmit clock (DTE source) | Out |

Other pins carry secondary channel signals and test or reserved functions. The table lists the pins most commonly encountered.

#### DE-9 Connector (TIA/EIA-574, de facto "DB-9")

- 9-pin D-subminiature (technically **DE-9**, since the "E" shell size holds 9 pins).
- **Male** on the DTE (for example, a PC serial port) and **female** on the DCE (for example, a modem) by convention.

| Pin | Signal | Direction (from DTE) |
| --- | --- | --- |
| 1 | DCD | In |
| 2 | RxD | In |
| 3 | TxD | Out |
| 4 | DTR | Out |
| 5 | Signal ground | Common |
| 6 | DSR | In |
| 7 | RTS | Out |
| 8 | CTS | In |
| 9 | RI | In |

```mermaid
flowchart LR
    subgraph DTE["DTE: DE-9 male"]
    D3["Pin 3 TxD"]
    D2["Pin 2 RxD"]
    D7["Pin 7 RTS"]
    D8["Pin 8 CTS"]
    D4["Pin 4 DTR"]
    D6["Pin 6 DSR"]
    D5["Pin 5 GND"]
    end
    subgraph DCE["DCE: DE-9 female"]
    C3["Pin 3 TxD in"]
    C2["Pin 2 RxD out"]
    C7["Pin 7 RTS in"]
    C8["Pin 8 CTS out"]
    C4["Pin 4 DTR in"]
    C6["Pin 6 DSR out"]
    C5["Pin 5 GND"]
    end
    D3 --> C3
    C2 --> D2
    D7 --> C7
    C8 --> D8
    D4 --> C4
    C6 --> D6
    D5 --- C5
```

A straight-through cable connects pin n to pin n on both ends and is used between a DTE and a DCE.

#### Connector Gender and Identification

- Male connectors have pins, and female connectors have sockets. On a DE-9, pin 1 is at the upper right of the male face and upper left of the female face when viewed from the mating side, with pins numbered along the wide row first.
- Numbering is printed (or molded) near the pins on most connectors and should be checked, since pin numbering is mirrored between male and female faces.

#### Other Mechanical Forms in Industrial Equipment

- **RJ45 / RJ12 / RJ11 console ports:** Common on network equipment. Pinouts are vendor-specific (for example, the widely used Cisco console rollover pinout), so vendor documentation governs.
- **Terminal blocks and screw terminals:** Used on PLC modules, instruments, and serial device servers, generally labeled TxD, RxD, and GND (and optionally RTS/CTS).
- **3-pin and 5-pin locking connectors, M12 and M8 variants:** Used on sensors and field instruments, with manufacturer-defined pinouts. [Inference] Standard RS-232 pinouts do not apply to these forms.
- **USB-to-serial adapters:** Convert USB to RS-232 (or TTL or RS-485) using a bridge IC. They present a DE-9 or terminal connection, and some provide only TxD, RxD, and GND.

**Key Points**

- **Shield and chassis grounding:** On DB-25, pin 1 is the protective ground and should connect to chassis or cable shield. On DE-9, the connector shell serves this role, and the cable shield is normally terminated at the shell.
- Locking hardware is typically **UNC 4-40 jackscrews** (or hex standoffs) that secure the mated connectors against vibration. [Inference] Other thread standards, such as M3, appear in some metric equipment.
- Cable construction for RS-232 is usually multi-conductor **overall-shielded** cable, with individual signal wires and a shared signal ground. Twisted pairs are not required by the standard, though pairing signals with ground reduces crosstalk.

### Cabling Configurations

#### Straight-Through (DTE to DCE)

Each signal connects to the same-numbered pin on the other end (TxD to TxD, RxD to RxD, and so on). Used between a PC (DTE) and a modem or serial device that is configured as DCE.

#### Null Modem (DTE to DTE)

Because two DTEs both transmit on TxD and receive on RxD, the cable must cross the lines.

**Minimum 3-wire null modem (no handshaking):**

| DTE A (DE-9) | DTE B (DE-9) |
| --- | --- |
| Pin 2 (RxD) | Pin 3 (TxD) |
| Pin 3 (TxD) | Pin 2 (RxD) |
| Pin 5 (GND) | Pin 5 (GND) |

**Null modem with loopback handshaking (each end shorts its own handshake lines):**

| Connection on each end | Purpose |
| --- | --- |
| RTS (7) tied to CTS (8) locally | Makes the local device believe the remote is always ready |
| DTR (4) tied to DSR (6) and DCD (1) locally | Signals presence to the local device |

**Full handshake null modem (7-wire):**

| DTE A (DE-9) | DTE B (DE-9) |
| --- | --- |
| TxD (3) | RxD (2) |
| RxD (2) | TxD (3) |
| RTS (7) | CTS (8) |
| CTS (8) | RTS (7) |
| DTR (4) | DSR (6) and DCD (1) |
| DSR (6) and DCD (1) | DTR (4) |
| GND (5) | GND (5) |

```mermaid
flowchart LR
    subgraph A["DTE A"]
    A3["TxD 3"]
    A2["RxD 2"]
    A7["RTS 7"]
    A8["CTS 8"]
    A4["DTR 4"]
    A6["DSR 6 and DCD 1"]
    A5["GND 5"]
    end
    subgraph B["DTE B"]
    B2["RxD 2"]
    B3["TxD 3"]
    B8["CTS 8"]
    B7["RTS 7"]
    B6["DSR 6 and DCD 1"]
    B4["DTR 4"]
    B5["GND 5"]
    end
    A3 --> B2
    B3 --> A2
    A7 --> B8
    B7 --> A8
    A4 --> B6
    B4 --> A6
    A5 --- B5
```

#### Other Adapters and Wiring Aids

- **Gender changers and DB-25 to DE-9 adapters:** Map signals between connector types, and the pin mapping differs (for example, DE-9 pin 3 TxD maps to DB-25 pin 2).
- **Loopback plug:** Connects TxD to RxD (and RTS to CTS, DTR to DSR) at one connector for self-testing of a port.
- **Breakout box:** Provides LEDs and jumper access to each line for identifying signal direction and wiring faults.
- **Rollover cable (console):** Reverses the pin order of an RJ45 assembly, used for specific vendors' console ports.

### Flow Control

| Method | Mechanism | Wires Needed | Notes |
| --- | --- | --- | --- |
| None | No control | TxD, RxD, GND | Receiver must keep up or data is lost |
| Software (XON/XOFF) | In-band characters, XOFF (0x13, DC3) stops the sender and XON (0x11, DC1) resumes | TxD, RxD, GND | Unsuitable for binary data unless those bytes are escaped |
| Hardware (RTS/CTS) | Dedicated lines signal readiness | TxD, RxD, RTS, CTS, GND | Reliable and works with binary data |
| Hardware (DTR/DSR) | Alternate hardware handshake | TxD, RxD, DTR, DSR, GND | Used by some printers and instruments |

### Asynchronous Frame Format

RS-232 is a physical and electrical standard. The **UART** (Universal Asynchronous Receiver-Transmitter) produces the framing. A typical asynchronous frame is:

- **Idle:** Line at mark (logic 1, negative voltage).
- **Start bit:** One space (logic 0, positive voltage) bit.
- **Data bits:** 5 to 8 bits (7 or 8 in common practice), least-significant bit first.
- **Parity bit:** Optional (none, even, odd, mark, or space).
- **Stop bit(s):** 1, 1.5, or 2 mark bits.

The frame duration for an 8N1 configuration is $10 \times T_{bit}$ (1 start, 8 data, 1 stop). The effective data throughput is:

$$R_{data} = R_{baud} \times \frac{N_{data}}{N_{frame}}$$

For 8N1 at 115200 baud, $R_{data} = 115200 \times 8/10 = 92160$ b/s, or 11520 bytes per second.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Start: Line falls to space
    Start --> Data: Sample at mid-bit
    Data --> Data: Next data bit, LSB first
    Data --> Parity: Data bits complete, parity enabled
    Data --> Stop: Data bits complete, no parity
    Parity --> Stop
    Stop --> Idle: Stop bit is mark
    Stop --> FramingError: Stop bit not mark
    FramingError --> Idle
```

The receiver samples typically at **16 times the baud rate** internally and takes the majority value near the middle of each bit. The permitted baud-rate mismatch between transmitter and receiver is a few percent, since the receiver resynchronizes at each start bit.

**Example**

Transmitting the ASCII character `A` (0x41 = 0b01000001) in 8N1 format at 9600 baud.

- Bit order on the wire: start (0), then data bits LSB first: 1, 0, 0, 0, 0, 0, 1, 0, then stop (1).
- Voltage on the wire (data circuits): start = +V, then 1 = −V, 0 = +V ... , stop = −V.
- Total frame time: $10 \times 104.2\ \mu s = 1.042\ \text{ms}$.

**Output**

The line idles at −V, drops to +V for the start bit, sends the eight data bits, and returns to −V for the stop bit, which then holds until the next frame.

### RS-232 Line Interface Circuits

#### Level Translation

Microcontroller UARTs use **TTL/CMOS levels** (0 V to 3.3 V or 5 V) with normal logic polarity (idle high). They cannot connect directly to RS-232. Connecting a TTL UART directly to an RS-232 port can damage the TTL device with a negative voltage and will not be recognized as valid levels.

- **Charge-pump RS-232 transceivers** (for example, the MAX232 family and many 3.3 V compatible parts) use external capacitors to create ±V rails from a single supply, and they invert polarity on both driver and receiver paths.
- **Isolated transceivers:** Include galvanic isolation (digital isolators and isolated DC-DC) to break ground loops in industrial environments.
- **ESD protection:** Industrial-grade transceivers offer ±15 kV (human body model) protection on the line pins, and additional protective devices (TVS diodes) may be needed for surge exposure. [Inference] Levels vary by part, so datasheets govern.

```mermaid
flowchart LR
    MCU["MCU UART: TTL levels, idle high"] -->|TX| DRV["RS-232 driver: level shift and invert"]
    DRV -->|"±5 to ±15 V"| CONN["DE-9 connector"]
    CONN -->|"±3 to ±25 V input"| RCV["RS-232 receiver: level shift and invert"]
    RCV -->|RX| MCU
    CP["Charge pump with external capacitors"] --> DRV
```

#### Common Wiring Problems from Level Mismatch

- Connecting **RS-422/RS-485** signals to RS-232 pins, or vice versa, without a converter.
- Connecting **TTL serial** header pins (for example, from an embedded module) to an RS-232 port.
- Using an **inverted-polarity** interface (some devices output true RS-232, and others output "RS-232-like" logic-level signals with inverted polarity).

### Limitations of RS-232

| Limitation | Consequence | Common Remedy |
| --- | --- | --- |
| Single-ended signaling | Susceptible to noise and ground potential differences | Shielded cable, isolation, or migration to RS-422/RS-485 |
| Short distance (about 15 m standard) | Not suited to plant-wide runs | Line drivers, fiber converters, or RS-485 |
| Low speed (20 kb/s standard) | Limited throughput | Shorter cable at higher (non-standard) rates, or a different interface |
| Point-to-point only | No multidrop | RS-485 or a device server with multiple ports |
| Common-ground reference | Ground loops and ground-potential differences cause errors or damage | Galvanic isolation, optical isolation |
| No standardized protocol or connector in practice | Interoperability varies | Verify pinouts, level, and framing per device |
| No inherent error detection above parity | Data errors possible in noisy environments | Application-layer checksums or CRC (for example, Modbus RTU CRC) |
| Hot-plug and ESD sensitivity | Connector damage on live plug/unplug | ESD-protected transceivers, careful handling |

### Industrial Application Notes

- **Grounding:** Signal ground (pin 5 on DE-9) is the reference for all signals, and ground potential differences between distant equipment can exceed the receiver's ±25 V tolerance or corrupt data. Use isolated converters or fiber for links between separate power systems or buildings.
- **Cable shield termination:** Terminate the shield at one end (commonly the DTE end) or both ends with proper bonding, depending on the installation guidelines, to limit ground loop currents. [Inference] The best practice depends on the equipment and site grounding scheme.
- **Surge and lightning:** Outdoor or long runs need surge protectors or isolation.
- **Extending distance:** Use **RS-232 to fiber converters**, **RS-232 to RS-485 converters**, **RS-232 to Ethernet device servers (serial-to-Ethernet gateways)**, or **line drivers** to extend reach.
- **Protocols commonly carried over RS-232:** Modbus RTU/ASCII, vendor ASCII command sets (for example, SCPI-style instrument commands), DF1 (Allen-Bradley), PPI and MPI adapters (Siemens), and binary vendor protocols. RS-232 defines only the physical layer, so the protocol is device-specific.
- **Device servers:** Encapsulate serial data in TCP/IP, and their port settings (baud rate, parity, flow control, RS-232/422/485 mode) must match the attached device exactly.
- **Hot-swapping and live connection:** Connecting or disconnecting powered devices may transiently short pins. Drivers are designed to survive this, but ESD and ground-potential transients can still cause damage.

### Troubleshooting

| Symptom | Possible Cause | Investigation |
| --- | --- | --- |
| No communication at all | TxD and RxD not crossed when needed, wrong cable type (straight vs. null modem), or wrong port | Check DTE/DCE roles, use a breakout box or loopback test |
| Garbled or random characters | Baud rate, data bits, parity, or stop bit mismatch | Match all serial parameters on both ends |
| Data received in bursts, or characters dropped | No flow control, buffer overrun, or handshake lines not asserted | Enable RTS/CTS or XON/XOFF, and verify control line states |
| Works on short cable but fails on long cable | Excess capacitance, weak drivers, attenuation, noise | Shorten the cable, lower the baud rate, use low-capacitance shielded cable, or use RS-485 or fiber |
| Device never asserts CTS or DSR | Wrong handshake wiring, or the peer expects DTR to be asserted | Jumper lines locally (RTS to CTS, DTR to DSR and DCD), or configure "no flow control" |
| Voltage measured at pins is near 0 V | Unpowered device, TTL device, or disabled driver | Measure with a multimeter, check for a charge-pump shutdown mode |
| Voltage swings only 0 V to +5 V | TTL-level serial, not RS-232 | Add an RS-232 transceiver, or use the correct port |
| Intermittent errors near machinery | EMI, ground potential difference, poor shield termination | Add isolation, ferrites, improve shielding and bonding |
| Framing errors | Wrong stop bits or baud rate, line noise, or a break condition | Verify the configuration, and check for a break (line held at space) |
| USB adapter works with one device but not another | Adapter provides no handshake lines or uses different voltage levels | Check the adapter's signal support and voltage swing |

**Measurement procedure with a multimeter or oscilloscope**

1. With the link idle, measure TxD to ground at the transmitting device. A valid RS-232 idle is about −5 V to −15 V.
2. Send characters and observe the line swinging between negative and positive levels on an oscilloscope. A TTL device would swing between 0 V and its supply voltage.
3. Measure the control lines (RTS, DTR at the DTE and CTS, DSR at the DCE) for the expected ON (positive) or OFF (negative) state.
4. If a handshake line is undriven (floating), tie it to the correct level locally or configure the software to ignore it.

**Recommended practices**

- Determine whether each port is **DTE or DCE** from its documentation, and select a straight-through or null modem cable accordingly.
- Use the shortest practical cable, shielded, with low capacitance per meter, and keep the baud rate appropriate to the length.
- Confirm **all** serial parameters (baud, data bits, parity, stop bits, flow control) on both ends.
- Use **isolated** RS-232 interfaces between equipment with different grounds or in electrically noisy areas.
- Fit **ESD and surge protection** on ports that are exposed to the field or to frequent handling.
- Keep a **loopback plug and a breakout box** in the toolkit for quick diagnosis.
- Document the pinout of every non-standard connector (RJ45 console, M12, terminal block) since the RS-232 standard does not define them.

**Conclusion**

RS-232 defines a single-ended, bipolar, inverted-logic serial interface between a DTE and a DCE, with driver levels of ±5 V to ±15 V, receiver thresholds of ±3 V, a slew rate limit of 30 V/µs, a 2500 pF load capacitance guideline (about 15 m of standard cable), and a nominal 20 kb/s rate, though practical links often run faster over shorter cables. The mechanical definition centers on the DB-25 (ISO/IEC 2110) and the de facto DE-9 connector (formalized in TIA/EIA-574), with gender and pin assignments that depend on the DTE or DCE role, and cabling configurations of straight-through and null modem types. Because RS-232 is point-to-point, ground-referenced, and lacks noise immunity compared with differential interfaces, industrial use relies on correct DTE/DCE wiring, matching serial parameters, appropriate flow control, isolation, and ESD protection, or migration to RS-422/RS-485 or serial-to-Ethernet gateways where distance, multidrop, or noise demands exceed its capabilities. Implementations frequently deviate from the standard, so device documentation and measurement should govern the final wiring and settings.

**Related Topics**

- RS-422 and RS-485 differential signaling, termination, and multidrop topologies
- UART framing, baud rate error tolerance, and oversampling
- Serial-to-Ethernet device servers and virtual COM port drivers
- Modbus RTU/ASCII over serial lines
- Galvanic isolation, ground loops, and isolated serial converters
- TTL/CMOS UART levels and level translation
- ESD and surge protection for serial ports
- Null modem, loopback, and breakout box wiring practices
- Current loop (20 mA) serial interfaces and legacy conversions
- Serial console access and vendor-specific RJ45 console pinouts