## Serial Communication: RS-232, RS-485, and Modbus RTU


### Introduction

**Serial communication** transfers data one bit at a time over a single channel. In industrial automation it is the oldest and most widely deployed way to connect controllers, drives, meters, analyzers, and sensors, and it remains common in brownfield plants and in low-cost field devices.

Three terms are central to this topic:

- **RS-232** (standardized as TIA/EIA-232-F) is a single-ended, point-to-point electrical interface. It was designed to connect a computer terminal (DTE) to a modem (DCE) and is now used mainly for configuration ports, console ports, and short device links.
- **RS-485** (TIA/EIA-485-A) is a differential, multidrop electrical interface. It supports many devices on one twisted pair over distances up to about 1200 m. It defines only the electrical layer (signal levels, loading, and termination). It does not define connectors, framing, or protocol.
- **Modbus RTU** is an application protocol that runs on top of a serial link, typically RS-485 or RS-232. It uses a master/slave (client/server) request-response model with a compact binary frame protected by a 16-bit CRC. Modicon (now Schneider Electric) introduced Modbus in 1979 for its PLCs, and it is now maintained as an open specification by the Modbus Organization.

In terms of the **OSI model** (a seven-layer reference model for network communication), RS-232 and RS-485 occupy **Layer 1 (Physical)**. Modbus RTU contributes framing, addressing, and error detection (Layer 2 functions) plus the data model and function codes (Layer 7, **Application**).

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, serial links are mostly reached through **edge gateways** that translate Modbus RTU into MQTT, OPC UA, or Modbus TCP. This keeps legacy field devices usable while their data flows into analytics, historians, and digital twins.

### Serial Communication Fundamentals

#### Synchronous vs. Asynchronous

| Mode | Clocking | Framing | Typical Use |
| --- | --- | --- | --- |
| **Asynchronous** | No shared clock. Each character is framed by start and stop bits, and both ends agree on the baud rate beforehand | Per character | RS-232, RS-485, Modbus RTU, UART peripherals |
| **Synchronous** | Clock sent on a separate line or recovered from the data | Per block/frame | SPI, I2C, HDLC, PROFIBUS-DP at the frame level |

The hardware that generates and receives asynchronous characters is a **UART (Universal Asynchronous Receiver/Transmitter)**. It converts parallel bytes to a timed bit stream and back. A UART works with logic-level signals, and an RS-232 or RS-485 **transceiver** chip converts those signals to the line voltages the standard requires.

#### Asynchronous Character Frame

The line idles at logic 1 (the **mark** state). A character is transmitted as:

1. One **start bit** (logic 0, **space**), which is a falling edge that lets the receiver synchronize.
2. **5 to 8 data bits**, **least significant bit first** (Modbus uses 8).
3. An optional **parity bit** (even, odd, or none) for single-bit error detection.
4. One or two **stop bits** (logic 1), which return the line to idle and give the receiver time to prepare for the next character.

The notation **8E1** means 8 data bits, even parity, 1 stop bit. **8N2** means 8 data bits, no parity, 2 stop bits.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 270" width="740" height="270" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="740" height="270" fill="#ffffff" />
<text x="370" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">UART Frame: 0xA5, 8 Data Bits, Even Parity, 1 Stop Bit (svg_diagram)</text>
<text x="20" y="78" fill="#333333">High = 1 (mark)</text>
<text x="20" y="172" fill="#333333">Low = 0 (space)</text>
<g stroke="#bbbbbb" stroke-width="1" stroke-dasharray="3,3">
<line x1="60" y1="80" x2="60" y2="190" />
<line x1="110" y1="80" x2="110" y2="190" />
<line x1="160" y1="80" x2="160" y2="190" />
<line x1="210" y1="80" x2="210" y2="190" />
<line x1="260" y1="80" x2="260" y2="190" />
<line x1="310" y1="80" x2="310" y2="190" />
<line x1="360" y1="80" x2="360" y2="190" />
<line x1="410" y1="80" x2="410" y2="190" />
<line x1="460" y1="80" x2="460" y2="190" />
<line x1="510" y1="80" x2="510" y2="190" />
<line x1="560" y1="80" x2="560" y2="190" />
<line x1="610" y1="80" x2="610" y2="190" />
</g>
<path d="M20,90 H60 V150 H110 V90 H160 V150 H210 V90 H260 V150 H360 V90 H410 V150 H460 V90 H510 V150 H560 V90 H700" fill="none" stroke="#1565c0" stroke-width="3" />
<g text-anchor="middle" fill="#111111">
<text x="85" y="208">Start</text>
<text x="135" y="208">D0</text>
<text x="185" y="208">D1</text>
<text x="235" y="208">D2</text>
<text x="285" y="208">D3</text>
<text x="335" y="208">D4</text>
<text x="385" y="208">D5</text>
<text x="435" y="208">D6</text>
<text x="485" y="208">D7</text>
<text x="535" y="208">Parity</text>
<text x="585" y="208">Stop</text>
</g>
<g text-anchor="middle" fill="#bf360c" font-weight="bold">
<text x="85" y="227">0</text>
<text x="135" y="227">1</text>
<text x="185" y="227">0</text>
<text x="235" y="227">1</text>
<text x="285" y="227">0</text>
<text x="335" y="227">0</text>
<text x="385" y="227">1</text>
<text x="435" y="227">0</text>
<text x="485" y="227">1</text>
<text x="535" y="227">0</text>
<text x="585" y="227">1</text>
</g>
<line x1="60" y1="240" x2="610" y2="240" stroke="#333333" stroke-width="2" />
<line x1="60" y1="234" x2="60" y2="246" stroke="#333333" stroke-width="2" />
<line x1="610" y1="234" x2="610" y2="246" stroke="#333333" stroke-width="2" />
<text x="335" y="258" text-anchor="middle" fill="#333333">11 bit times = 1 character time. LSB is sent first. Even parity bit = 0 because 0xA5 contains four 1s.</text>
</svg>

#### Timing Mathematics

**Bit time** is the inverse of the baud rate. For asynchronous binary signaling, baud equals bits per second:

$$t_{bit} = \frac{1}{R_{baud}}$$

**Character time** for a frame of $N_{bits}$ total bits (start + data + parity + stop):

$$T_{char} = \frac{N_{bits}}{R_{baud}}$$

For 8E1, $N_{bits} = 1 + 8 + 1 + 1 = 11$. At 9600 baud, $T_{char} = 11 / 9600 \approx 1.146$ ms.

**Effective payload rate.** Only 8 of every 11 bits carry data, so the maximum byte throughput at 9600 baud is about $9600/11 \approx 873$ bytes/s, or roughly 6985 bit/s of payload.

**Baud-rate tolerance.** The receiver detects the start edge, then samples each bit near its center. The last sample occurs about $N_{bits} - 0.5$ bit times after the start edge. The cumulative timing error must stay below half a bit time:

$$\epsilon_{max} \approx \frac{0.5}{N_{bits} - 0.5}$$

For $N_{bits} = 11$, this is about $0.5 / 10.5 \approx 4.8\%$ in the theoretical limit. The error budget covers both transmitter and receiver, so practical designs aim for a combined error of roughly 2 to 3 percent or less.

**Baud divisor example.** On an AVR-style UART in normal mode, $UBRR = \dfrac{f_{osc}}{16 \cdot R_{baud}} - 1$. With $f_{osc} = 16$ MHz and a target of 9600 baud, $UBRR = 103.17$, so the divisor is rounded to 103. The actual baud rate is $\dfrac{16\,\text{MHz}}{16 \times 104} \approx 9615$, an error of about +0.16 percent, which is acceptable. Divisor formulas differ between microcontrollers, so confirm them in the device datasheet.

#### Duplex Modes

| Mode | Description | Example |
| --- | --- | --- |
| **Simplex** | One direction only | Broadcast sensor output |
| **Half-duplex** | Both directions, but only one at a time | 2-wire RS-485, Modbus RTU |
| **Full-duplex** | Both directions simultaneously on separate conductors | RS-232, 4-wire RS-422/RS-485 |

#### Single-Ended vs. Differential Signaling

- **Single-ended** (RS-232) measures each signal voltage against a common ground. A ground potential difference or induced noise adds directly to the signal, which limits distance and noise immunity.
- **Differential** (RS-422, RS-485) sends the signal as the voltage difference between two wires. Noise that couples equally into both wires (**common-mode noise**) is rejected by the receiver, which responds only to the difference:

$$V_{diff} = V_A - V_B$$

This is why RS-485 works over long cables in electrically noisy plants.

### RS-232

#### Electrical Characteristics

RS-232 uses **bipolar, inverted logic** relative to the UART's TTL/CMOS levels:

| Logic State | Data Line Meaning | Voltage at Receiver | Control Line Meaning |
| --- | --- | --- | --- |
| Logic 1 (**mark**) | Idle / binary 1 | −3 V to −15 V | OFF |
| Logic 0 (**space**) | Binary 0 / start bit | +3 V to +15 V | ON (asserted) |

- Receivers treat the region between −3 V and +3 V as the undefined **transition region**.
- Drivers must produce at least about ±5 V under load (a 3 kΩ to 7 kΩ load), typically ±5 V to ±15 V.
- Drivers must tolerate short circuits to ground, and the standard limits slew rate to protect adjacent signals from crosstalk.
- Receiver input resistance is 3 kΩ to 7 kΩ. This heavy load is one reason RS-232 is point-to-point.

**Level translators.** Microcontroller UARTs use 3.3 V or 5 V logic. A **charge-pump transceiver** (for example, the MAX232 family and its many pin-compatible and 3.3 V successors) generates ±8 V to ±10 V rails from a single supply and inverts levels in each direction.

#### Limits

- **Distance:** TIA-232-F limits cable capacitance (commonly quoted as 2500 pF), which gives a commonly cited 15 m maximum at standard rates. Longer runs work at lower baud rates with low-capacitance cable, but noise margin shrinks.
- **Speed:** The original standard specifies up to 20 kbit/s. Modern transceivers reach 250 kbit/s to 1 Mbit/s over short cables.
- **Topology:** Point-to-point only (one driver, one receiver per signal).
- **Noise immunity:** Modest. Single-ended signaling is vulnerable to ground offsets and induced noise.

#### Signals and Connectors

The common **DB-9** connector on a **DTE** (Data Terminal Equipment, such as a PC or PLC port) uses this pinout:

| Pin | Signal | Direction (at DTE) | Function |
| --- | --- | --- | --- |
| 1 | DCD | In | Data Carrier Detect |
| 2 | RXD | In | Received Data |
| 3 | TXD | Out | Transmitted Data |
| 4 | DTR | Out | Data Terminal Ready |
| 5 | GND | – | Signal Ground |
| 6 | DSR | In | Data Set Ready |
| 7 | RTS | Out | Request To Send |
| 8 | CTS | In | Clear To Send |
| 9 | RI | In | Ring Indicator |

A **DCE** (Data Communication Equipment, such as a modem) reverses the direction of TXD/RXD and the handshake pairs. Two DTEs connected directly need a **null-modem** cable that crosses TXD and RXD and typically cross-connects RTS/CTS and DTR/DSR. Many industrial devices use a DTE-style pinout on a DB-9 or an RJ-45 console port, and **pinouts are not universal**, so always check the device manual.

Minimal three-wire link (no handshaking): TXD, RXD, GND.

```text
Device A (DTE)            Device B (DTE)
  TXD (pin 3) ----------- RXD (pin 2)
  RXD (pin 2) ----------- TXD (pin 3)
  GND (pin 5) ----------- GND (pin 5)
```

#### Flow Control

| Method | Mechanism | Notes |
| --- | --- | --- |
| **None** | Sender assumes the receiver keeps up | Common for Modbus and simple command links |
| **Hardware (RTS/CTS)** | Receiver deasserts CTS to pause the sender | Reliable, needs two extra wires |
| **Software (XON/XOFF)** | In-band control characters 0x11/0x13 | Unsuitable for binary protocols like Modbus RTU, because those byte values appear in data |

#### Typical Industrial Uses

- PLC/DCS programming and console ports.
- Point-to-point links to barcode readers, scales, printers, and legacy analyzers.
- Direct connection to a serial-to-Ethernet gateway (**device server**).
- Modbus RTU between one master and one slave (uncommon, because RS-485 handles multidrop and longer runs better).

### RS-422 and RS-485

#### Relationship Between the Standards

| Feature | RS-422 (TIA-422-B) | RS-485 (TIA-485-A) |
| --- | --- | --- |
| Signaling | Differential | Differential |
| Drivers per line | 1 | Multiple (tri-state, only one active at a time) |
| Receivers per line | Up to 10 | Up to 32 unit loads (more with reduced-load receivers) |
| Typical wiring | 4-wire full-duplex (point-to-point or one master to many receivers) | 2-wire half-duplex multidrop, or 4-wire |
| Driver output | ±2 V min into 100 Ω | ±1.5 V min into 54 Ω |
| Common-mode range | −7 V to +7 V | −7 V to +12 V |

RS-485 is effectively an extension of RS-422 that allows multiple drivers on one bus. This adds requirements for tri-state outputs, bus contention tolerance, and a wider common-mode range.

#### Key Electrical Parameters (TIA-485-A)

| Parameter | Typical Value |
| --- | --- |
| Driver differential output | At least 1.5 V into a 54 Ω load (two 120 Ω terminators in parallel is 60 Ω, and the standard test load is 54 Ω). Larger output is typical in practice |
| Receiver sensitivity | ±200 mV differential threshold |
| Common-mode range | −7 V to +12 V |
| Unit load (UL) | A receiver input impedance equivalent to 12 kΩ is 1 UL. The standard allows 32 UL per bus |
| Maximum data rate | 10 Mbit/s (short distances) |
| Maximum length | About 1200 m (4000 ft) at low rates |

**Noise margin.** A driver that delivers 1.5 V to a receiver that needs 0.2 V provides roughly 1.3 V of margin to absorb cable loss, reflections, and noise.

**Logic states.** The standard defines binary 1 (OFF/idle) when terminal A is negative with respect to terminal B, and binary 0 (ON) when A is positive. **Labeling is inconsistent across manufacturers.** Many datasheets call the non-inverting line "A" or "D+", others call it "B", and Modbus documentation uses D0/D1. If a link shows no communication, swapping the two data wires is a standard first diagnostic step and does not damage standard transceivers.

#### Bus Loading with Reduced Unit Loads

Modern transceivers present 1/2, 1/4, or 1/8 unit load. The total load limit is:

$$\sum_{i} UL_i \leq 32$$

For example, 1/8-UL devices allow up to 256 nodes. The actual number of devices on a Modbus RTU segment is also limited by the protocol (247 addresses) and by timing and reliability practices. The Modbus serial-line specification itself assumes a maximum of 32 devices per segment without repeaters.

#### Cable Length vs. Data Rate

Signal degradation limits RS-485 distance as the data rate increases. A widely quoted rule of thumb gives the approximate product:

$$L \times R_{bit} \lesssim 1.2 \times 10^{8}\ \text{m}\cdot\text{bit/s}$$

with a hard practical limit of about 1200 m, set by DC resistance and attenuation rather than by timing.

| Data Rate | Approximate Max Length (rule of thumb) |
| --- | --- |
| 10 Mbit/s | 12 m |
| 1 Mbit/s | 120 m |
| 115.2 kbit/s | About 1000 m (practical limit for good cable) |
| 100 kbit/s or less | 1200 m |

[Unverified] These figures are guidelines that assume good twisted-pair cable and proper termination. Actual limits depend on cable quality, number of nodes, driver strength, and noise environment.

#### Topology

RS-485 requires a **linear bus (daisy chain)**: the cable runs from one device to the next, ending at two physical endpoints.

- **Avoid star and branching topologies.** Each unterminated branch creates reflections.
- **Keep stubs (drops) as short as possible.** The acceptable length depends on the data rate and rise time. At Modbus rates (9600 to 115 200 baud) short stubs of a few tens of centimeters are usually tolerated, while longer stubs should be avoided. [Unverified] Specific stub-length figures vary with driver edge rates and vendor guidance.
- **Use repeaters or hubs** for star-like physical layouts. A repeater regenerates the signal and creates a new segment with its own terminations.

#### Termination

At high enough speeds relative to cable length, a cable behaves as a **transmission line**. A signal reaching an unmatched cable end reflects, producing ringing and false edges. The fix is to place a resistor equal to the cable's **characteristic impedance** ($Z_0$, commonly 120 Ω for RS-485 twisted pair) across the two data lines at **both physical ends** of the bus, and nowhere else.

- Two 120 Ω terminators in parallel present 60 Ω to a driver, which is within what RS-485 drivers are designed to drive.
- Do not terminate intermediate nodes. Extra terminations overload the drivers and reduce signal amplitude.
- At low baud rates over short cables, termination is often not strictly necessary, but it is cheap insurance, and many installers always terminate longer runs.
- **AC termination** (a resistor in series with a capacitor) reduces idle DC loading, which helps when a bus must be biased.
- The Modbus serial-line specification discusses line termination resistors matched to the cable. [Unverified] Cited value for some cable types differ (120 Ω is by far the most common in practice), so consult the specification and the device manuals.

#### Biasing (Fail-Safe Idle)

When no driver is active, the lines float and the receiver output is undefined, which can produce noise interpreted as characters. **Biasing** adds a pull-up resistor on the non-inverting line (to +5 V) and a pull-down resistor on the inverting line (to ground) so that the bus idles at a defined state above the receiver threshold.

With a termination equivalent of $R_T = 60\ \Omega$ (two 120 Ω resistors in parallel) and bias resistors $R_b$ each:

$$V_{idle} = V_{cc} \cdot \frac{R_T}{R_T + 2R_b}$$

For $V_{cc} = 5$ V and $R_b = 650\ \Omega$:

$$V_{idle} = 5 \times \frac{60}{60 + 1300} \approx 0.22\ \text{V}$$

This exceeds the 200 mV receiver threshold only marginally. With $R_b = 450\ \Omega$, $V_{idle} = 5 \times 60 / 960 \approx 0.31$ V, which gives more margin. The Modbus serial-line specification suggests bias resistors in the range of roughly 450 Ω to 650 Ω, applied at **one location only** (commonly at the master or at one end). Applying bias in multiple places adds loads in parallel and lowers $R_b$ effectively.

**Fail-safe receivers.** Many modern transceivers have a built-in fail-safe receiver threshold (for example, a negative threshold that guarantees a logic high output when the bus is open, shorted, or idle). With such parts, external bias may be unnecessary, though it remains common in Modbus systems for compatibility with mixed hardware. Check the datasheet of each transceiver.

#### Grounding and Isolation

RS-485 receivers tolerate a common-mode voltage of −7 V to +12 V relative to the driver's ground. Ground potential differences between distant buildings or panels can exceed this, or can drive current through the cable shield.

- **Include a signal common reference** (a third conductor) so that all transceivers share a reference. Modbus serial-line guidance calls for a common conductor, optionally with a series resistor (commonly about 100 Ω) at each device to limit ground-loop current.
- **Use galvanic isolation** (isolated transceivers or isolated converters) when ground potential differences, lightning exposure, or long runs between buildings are likely.
- **Shield grounding:** Ground the cable shield at one point (typically one end) to avoid ground-loop currents, unless a specific installation standard says otherwise. High-frequency installations sometimes use capacitive grounding at the far end. [Unverified] Practice varies by site standard and EMC design.

#### Protection

Field wiring is exposed to surges, ESD, and miswiring.

- **ESD-rated transceivers** (commonly rated to ±15 kV or more on bus pins).
- **TVS (transient voltage suppressor) diodes** and gas discharge tubes (GDTs) on the bus lines for surge protection.
- **Fault-tolerant transceivers** that survive a short to ±12 V to ±60 V or more (useful where 24 V wiring is nearby).
- **Fuses or PTC** devices for line protection.

#### Direction Control (Half-Duplex)

A 2-wire RS-485 transceiver has a **driver enable (DE)** and **receiver enable (RE)** input. A microcontroller or the UART must enable the driver only while transmitting and release the bus immediately after the last bit has left.

- **DE and RE are often tied together** (RE is active-low, DE is active-high) and driven by one GPIO or by the UART's RTS output.
- **Release timing matters.** The driver must be disabled after the last stop bit has been fully shifted out (the UART **transmission-complete** flag), not merely after the last byte has been written to the transmit buffer. Releasing too early truncates the last character. Releasing too late blocks the slave's reply.
- **Automatic direction control** converters and transceivers detect transmit activity on the data line and switch automatically, which is convenient for USB-to-RS-485 adapters but can cause timing problems at high baud rates or with unusual idle patterns.
- **Linux kernel support:** Some serial drivers expose RS-485 mode through the kernel's `TIOCSRS485` interface, letting the driver manage RTS timing.

#### RS-485 Two-Wire Bus (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 380" width="860" height="380" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="860" height="380" fill="#ffffff" />
<text x="430" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">RS-485 Two-Wire Multidrop Bus (svg_diagram)</text>
<line x1="80" y1="200" x2="780" y2="200" stroke="#1565c0" stroke-width="3" />
<line x1="80" y1="230" x2="780" y2="230" stroke="#ef6c00" stroke-width="3" />
<text x="788" y="204" fill="#0d47a1">B (D1, +)</text>
<text x="788" y="234" fill="#bf360c">A (D0, -)</text>
<rect x="75" y="80" width="110" height="60" rx="6" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="130" y="106" text-anchor="middle" fill="#111111">Master</text>
<text x="130" y="124" text-anchor="middle" fill="#111111">(client)</text>
<rect x="255" y="80" width="110" height="60" rx="6" fill="#e8eefc" stroke="#1565c0" stroke-width="2" />
<text x="310" y="106" text-anchor="middle" fill="#111111">Slave 1</text>
<text x="310" y="124" text-anchor="middle" fill="#111111">addr 1</text>
<rect x="435" y="80" width="110" height="60" rx="6" fill="#e8eefc" stroke="#1565c0" stroke-width="2" />
<text x="490" y="106" text-anchor="middle" fill="#111111">Slave 2</text>
<text x="490" y="124" text-anchor="middle" fill="#111111">addr 2</text>
<rect x="615" y="80" width="110" height="60" rx="6" fill="#e8eefc" stroke="#1565c0" stroke-width="2" />
<text x="670" y="106" text-anchor="middle" fill="#111111">Slave N</text>
<text x="670" y="124" text-anchor="middle" fill="#111111">addr N</text>
<g stroke="#333333" stroke-width="2">
<line x1="118" y1="140" x2="118" y2="200" />
<line x1="142" y1="140" x2="142" y2="230" />
<line x1="298" y1="140" x2="298" y2="200" />
<line x1="322" y1="140" x2="322" y2="230" />
<line x1="478" y1="140" x2="478" y2="200" />
<line x1="502" y1="140" x2="502" y2="230" />
<line x1="658" y1="140" x2="658" y2="200" />
<line x1="682" y1="140" x2="682" y2="230" />
</g>
<g fill="#0d47a1">
<circle cx="118" cy="200" r="3.5" />
<circle cx="298" cy="200" r="3.5" />
<circle cx="478" cy="200" r="3.5" />
<circle cx="658" cy="200" r="3.5" />
<circle cx="90" cy="200" r="3.5" />
<circle cx="770" cy="200" r="3.5" />
<circle cx="205" cy="200" r="3.5" />
</g>
<g fill="#bf360c">
<circle cx="142" cy="230" r="3.5" />
<circle cx="322" cy="230" r="3.5" />
<circle cx="502" cy="230" r="3.5" />
<circle cx="682" cy="230" r="3.5" />
<circle cx="90" cy="230" r="3.5" />
<circle cx="770" cy="230" r="3.5" />
<circle cx="215" cy="230" r="3.5" />
</g>
<g stroke="#333333" stroke-width="2" fill="#ffffff">
<line x1="90" y1="200" x2="90" y2="208" />
<rect x="84" y="208" width="12" height="14" />
<line x1="90" y1="222" x2="90" y2="230" />
<line x1="770" y1="200" x2="770" y2="208" />
<rect x="764" y="208" width="12" height="14" />
<line x1="770" y1="222" x2="770" y2="230" />
<line x1="205" y1="200" x2="205" y2="185" />
<rect x="199" y="171" width="12" height="14" />
<line x1="205" y1="171" x2="205" y2="160" />
<line x1="215" y1="230" x2="215" y2="245" />
<rect x="209" y="245" width="12" height="14" />
<line x1="215" y1="259" x2="215" y2="272" />
<line x1="205" y1="272" x2="225" y2="272" />
<line x1="208" y1="276" x2="222" y2="276" />
<line x1="211" y1="280" x2="219" y2="280" />
</g>
<text x="90" y="246" text-anchor="middle" fill="#111111">RT 120 Ω</text>
<text x="770" y="246" text-anchor="middle" fill="#111111">RT 120 Ω</text>
<text x="205" y="152" text-anchor="middle" fill="#111111">+5 V</text>
<text x="220" y="182" fill="#111111">Rb</text>
<text x="230" y="256" fill="#111111">Rb</text>
<text x="215" y="304" text-anchor="middle" fill="#111111">Bias network (one location only)</text>
<text x="410" y="176" text-anchor="middle" fill="#333333">Daisy chain with short stubs</text>
<line x1="80" y1="332" x2="780" y2="332" stroke="#616161" stroke-width="2" stroke-dasharray="6,4" />
<text x="430" y="352" text-anchor="middle" fill="#333333">Common / signal ground reference (third conductor, optional series resistor at each node)</text>
<text x="430" y="370" text-anchor="middle" font-size="11" fill="#333333">Terminate only at the two physical ends of the bus. Master position on the bus is arbitrary.</text>
</svg>

#### Recommended Cable

- **Shielded twisted pair** with about 120 Ω characteristic impedance (a common choice is a 24 AWG, low-capacitance pair such as the Belden 9841 family or equivalent).
- Use one twisted pair for data (A/B) and, where possible, a second pair or conductor for the signal common. Do not run RS-485 in the same conduit as power conductors, motor drives, or other high-voltage cabling without adequate separation.
- Respect the cable manufacturer's bend radius and avoid sharp kinks that change impedance.

### Comparison of RS-232, RS-422, and RS-485

| Feature | RS-232 | RS-422 | RS-485 |
| --- | --- | --- | --- |
| Signaling | Single-ended | Differential | Differential |
| Topology | Point-to-point | Point-to-multipoint (one driver) | Multidrop (multiple drivers) |
| Max devices | 2 | 1 driver, up to 10 receivers | 32 UL (more with reduced-load parts) |
| Max length | About 15 m (commonly quoted) | About 1200 m | About 1200 m |
| Max rate | 20 kbit/s (standard), higher in practice | 10 Mbit/s | 10 Mbit/s |
| Duplex | Full | Full (4 wire) | Half (2 wire) or full (4 wire) |
| Voltage levels | ±3 V to ±15 V | ±2 V differential | ±1.5 V differential |
| Noise immunity | Low | High | High |
| Typical use | Console, configuration, short links | Long point-to-point, legacy | Fieldbus (Modbus RTU, PROFIBUS-DP, BACnet MS/TP) |

### Modbus Protocol Overview

#### Concept and Architecture

Modbus is an **application-layer request-response protocol**. A **master** (also called a **client**) initiates every transaction, and a **slave** (also called a **server**) responds. On the Modbus serial line:

- There is **one master** and up to **247 slaves** with unique addresses 1 to 247.
- Slaves never transmit unless addressed. This eliminates bus arbitration and makes timing simple and predictable.
- **Address 0** is the **broadcast** address. All slaves act on the request but none reply. Broadcast is used only for write operations.
- **Addresses 248 to 255** are reserved.

The Modbus data unit has a layered structure:

| Term | Meaning |
| --- | --- |
| **PDU (Protocol Data Unit)** | Function code + data. Independent of the underlying network |
| **ADU (Application Data Unit)** | PDU plus the addressing and error-check fields of the specific transport |
| **Serial ADU** | Address (1 B) + PDU + CRC (2 B), so up to 1 + 253 + 2 = 256 bytes |

```mermaid
sequenceDiagram
    participant M as Master
    participant S1 as Slave 1
    participant S2 as Slave 2
    M->>S1: Request - address 1, function 03, CRC
    Note over M,S2: All slaves hear the request. Only the addressed slave replies
    S1-->>M: Response - address 1, function 03, data, CRC
    M->>S2: Request - address 2, function 06, CRC
    S2-->>M: Response - echo of the write, CRC
    M->>S1: Broadcast - address 0, function 06, CRC
    Note over M,S2: Broadcast writes are executed by every slave and never answered
```

#### Data Model

Modbus models a device as four tables of items. Each item is addressed by a 16-bit number.

| Table | Type | Access | Typical Contents |
| --- | --- | --- | --- |
| **Coils** | 1 bit | Read/write | Discrete outputs, relays, enable flags |
| **Discrete inputs** | 1 bit | Read-only | Digital inputs, status bits |
| **Input registers** | 16 bit | Read-only | Analog measurements, counters |
| **Holding registers** | 16 bit | Read/write | Setpoints, configuration, parameters, and often measurements too |

**Addressing convention.** Documentation often uses reference numbers such as `00001` (coils), `10001` (discrete inputs), `30001` (input registers), and `40001` (holding registers). Those are **1-based reference numbers**, while the protocol PDU carries a **zero-based address**. Holding register `40001` is sent as address `0x0000`. Some device manuals document zero-based addresses, others one-based, which causes the common **off-by-one error**. Some devices also use six-digit conventions (for example, 400001). Always confirm what a manual's numbers mean.

**Register content is device-specific.** A 16-bit register may hold a signed or unsigned integer, a scaled value (for example, 0.1 °C units), a bit field, or half of a 32-bit value. Modbus defines no data types beyond the 16-bit register, so the device map document is essential.

#### Modbus Variants

| Variant | Transport | Framing | Error Check | Notes |
| --- | --- | --- | --- | --- |
| **Modbus RTU** | RS-485/RS-232 serial | Binary, time-delimited frames | CRC-16 | Compact, the dominant serial variant |
| **Modbus ASCII** | Serial | ASCII hex text, `:` start and CR/LF end | LRC (8-bit) | Human-readable, about half the efficiency, tolerant of timing gaps |
| **Modbus TCP** | TCP/IP, port 502 | MBAP header (7 bytes) + PDU | TCP/Ethernet checksums, no CRC in the ADU | Replaces the slave address with a Unit ID, supports many simultaneous clients |

**Modbus TCP vs. RTU.** The PDU is identical, so gateways convert between them by replacing the 7-byte MBAP header with the 1-byte address and appending the CRC (and the reverse). The MBAP Unit ID typically maps to the serial slave address.

### Modbus RTU Frame Format

#### Frame Structure

| Field | Size | Description |
| --- | --- | --- |
| Silent interval | At least 3.5 character times | Marks the start of a frame |
| **Address** | 1 byte | Slave address (1 to 247), 0 for broadcast |
| **Function code** | 1 byte | Operation to perform (1 to 127 valid, with bit 7 set in an exception response) |
| **Data** | 0 to 252 bytes | Function parameters or returned data |
| **CRC** | 2 bytes | CRC-16, **low byte transmitted first** |
| Silent interval | At least 3.5 character times | Marks the end of a frame |

The maximum frame is **256 bytes**: 1 + 1 + 252 + 2.

#### Character Format

Each byte is sent in an 11-bit character: 1 start bit, 8 data bits (LSB first), 1 parity bit, and 1 stop bit.

- **Default:** even parity, 1 stop bit (8E1).
- **Required alternative:** the specification calls for no parity with **2 stop bits** (8N2), so the character is still 11 bits long. Many devices also accept 8N1 (10 bits), and some accept odd parity. Both ends must agree.
- **Baud rate:** 9600 and 19 200 are required by the specification, with 19 200 as the default. Devices commonly support 1200 to 115 200 and sometimes higher.

#### Frame Delimiting by Time

Modbus RTU has no start or end markers. A receiver recognizes frame boundaries from **silence on the line**:

- A frame must be transmitted as a **continuous stream**. If a gap longer than **1.5 character times** appears between two characters, the receiver should treat the frame as incomplete and discard it.
- A gap of at least **3.5 character times** separates frames.
- For baud rates **above 19 200**, the specification fixes the timings to **750 µs** (inter-character) and **1.75 ms** (inter-frame), because character times become too short for reliable software timing.

| Baud Rate | $T_{char}$ (11 bits) | 1.5 chars | 3.5 chars | Value Used |
| --- | --- | --- | --- | --- |
| 9600 | 1.146 ms | 1.72 ms | 4.01 ms | Computed |
| 19 200 | 0.573 ms | 0.86 ms | 2.01 ms | Computed |
| 38 400 | 0.286 ms | 0.43 ms | 1.00 ms | Fixed: 0.75 ms and 1.75 ms |
| 115 200 | 0.095 ms | 0.14 ms | 0.33 ms | Fixed: 0.75 ms and 1.75 ms |

Because these timings are tight, a master implemented in a general-purpose operating system can violate them. USB-to-serial adapters add buffering and a latency timer that groups characters, so timing in a master application on such hardware is approximate and relies on timeouts and robust CRC checking.

#### The CRC-16

Modbus uses the CRC-16 with generator polynomial $x^{16} + x^{15} + x^{2} + 1$ (0x8005, applied in its bit-reflected form 0xA001), initial value 0xFFFF, with no final XOR. It is computed over the address, function, and data bytes. The CRC is appended **low byte first**, which is the opposite of the big-endian byte order used for 16-bit data values in the PDU.

```text
crc = 0xFFFF
for each byte b in message:
    crc = crc XOR b
    repeat 8 times:
        if (crc AND 1): crc = (crc >> 1) XOR 0xA001
        else:           crc = crc >> 1
```

**Self-check property.** If a receiver computes the CRC over the entire frame including the two CRC bytes (low byte first), a correct frame produces a result of 0x0000.

**Verified example.** For the message bytes `01 03 00 00 00 02`, the CRC is 0xC40B, sent on the wire as `0B C4`? No: the register value is 0x0BC4 (low byte 0xC4, high byte 0x0B), so it is sent as `C4 0B`. The complete frame is `01 03 00 00 00 02 C4 0B`.

#### Data Encoding

Modbus is **big-endian** for the 16-bit registers and addresses in the PDU: the high byte is sent first. The CRC is the exception (low byte first).

- **32-bit values** (floats, long integers) occupy two consecutive registers. The word order is **not standardized**, so devices use either high word first (often called ABCD) or low word first (CDAB, a word-swapped layout). Some use byte-swapped variants as well.
- **Example:** the IEEE 754 single-precision float 25.5 is 0x41CC0000. In high-word-first order the registers are `0x41CC, 0x0000`, and in low-word-first order they are `0x0000, 0x41CC`.
- **Scaling:** many devices store fixed-point values (for example, 2345 meaning 23.45 °C). Check the register map.

### Function Codes

| Code (Dec) | Hex | Function | Notes |
| --- | --- | --- | --- |
| 01 | 0x01 | Read Coils | Up to 2000 coils per request |
| 02 | 0x02 | Read Discrete Inputs | Up to 2000 inputs |
| 03 | 0x03 | Read Holding Registers | Up to 125 registers |
| 04 | 0x04 | Read Input Registers | Up to 125 registers |
| 05 | 0x05 | Write Single Coil | Value 0xFF00 = ON, 0x0000 = OFF |
| 06 | 0x06 | Write Single Register |  |
| 07 | 0x07 | Read Exception Status | Serial line only |
| 08 | 0x08 | Diagnostics | Serial line only (loopback, counters, listen-only mode) |
| 11 | 0x0B | Get Comm Event Counter | Serial line only |
| 12 | 0x0C | Get Comm Event Log | Serial line only |
| 15 | 0x0F | Write Multiple Coils | Up to 1968 coils |
| 16 | 0x10 | Write Multiple Registers | Up to 123 registers |
| 17 | 0x11 | Report Server ID | Serial line only |
| 20 / 21 | 0x14 / 0x15 | Read / Write File Record |  |
| 22 | 0x16 | Mask Write Register |  |
| 23 | 0x17 | Read/Write Multiple Registers | Combined operation |
| 24 | 0x18 | Read FIFO Queue |  |
| 43 | 0x2B | Encapsulated Interface Transport | Includes MEI type 0x0E, Read Device Identification |

Many devices implement only a subset (most commonly 01, 02, 03, 04, 05, 06, 15, 16). The device manual lists supported codes. Function codes in the range 65 to 72 and 100 to 110 are reserved for user-defined functions.

**Request/response size limits follow from the 256-byte frame limit.** A read of 125 registers returns 1 (address) + 1 (function) + 1 (byte count) + 250 (data) + 2 (CRC) = 255 bytes, which just fits.

### Frame Examples

All CRC values below were calculated with the algorithm above.

#### Read Holding Registers (FC 03)

Request: read 2 registers starting at address 0 from slave 1.

| Byte(s) | Value | Meaning |
| --- | --- | --- |
| Address | `01` | Slave 1 |
| Function | `03` | Read Holding Registers |
| Start address | `00 00` | Register address 0 (reference 40001) |
| Quantity | `00 02` | 2 registers |
| CRC | `C4 0B` | Low byte first |

```text
Request : 01 03 00 00 00 02 C4 0B
Response: 01 03 04 00 FA 01 90 DB FE
```

The response carries a byte count of 4 and two registers: `00 FA` = 250 and `01 90` = 400. If these were temperature in units of 0.1 °C, the values would be 25.0 °C and 40.0 °C.

#### Write Single Coil (FC 05)

Turn coil 10 (address `00 0A`) ON on slave 1:

```text
Request : 01 05 00 0A FF 00 AC 38
Response: 01 05 00 0A FF 00 AC 38   (a successful write echoes the request)
```

#### Write Single Register (FC 06)

Write the value 3 to holding register address 1 on slave 1:

```text
Request : 01 06 00 01 00 03 98 0B
Response: 01 06 00 01 00 03 98 0B
```

#### Write Multiple Registers (FC 16 / 0x10)

Write 10 (`00 0A`) and 258 (`01 02`) to registers 1 and 2 on slave 1:

```text
Request : 01 10 00 01 00 02 04 00 0A 01 02 92 30
Response: 01 10 00 01 00 02 <CRC lo> <CRC hi>   (echoes address and quantity, not the data)
```

#### Exception Response

If the slave cannot perform a request, it replies with the function code with bit 7 set (function + 0x80) followed by a single **exception code**. For example, a read of a nonexistent address:

```text
Request : 01 03 FF FF 00 01 <CRC lo> <CRC hi>
Response: 01 83 02 C0 F1
```

Here `83` is `03 | 0x80`, and `02` is the exception code **Illegal Data Address**.

| Exception Code | Name | Typical Cause |
| --- | --- | --- |
| 01 | Illegal Function | Function code not supported by the device |
| 02 | Illegal Data Address | Address or address range not valid for the device |
| 03 | Illegal Data Value | Value or quantity outside allowed limits |
| 04 | Server Device Failure | Unrecoverable error while executing the request |
| 05 | Acknowledge | Long-running command accepted, still processing |
| 06 | Server Device Busy | Busy with a long command, retry later |
| 08 | Memory Parity Error | Extended file area parity error |
| 0A | Gateway Path Unavailable | Gateway cannot route the request |
| 0B | Gateway Target Device Failed to Respond | No reply from the device behind the gateway |

**Error handling summary.** A slave that detects a frame error (parity, framing, CRC, or incorrect length) **discards the frame silently and does not reply.** The master then detects the failure through a **response timeout**. Exception responses are reserved for valid frames the slave cannot execute. The master should retry a limited number of times before declaring the device failed.

#### Reference Example from the Specification

A commonly cited read request is `11 03 00 6B 00 03 76 87`, which reads 3 holding registers starting at address 0x006B from slave 0x11 (decimal 17). The CRC `76 87` is the low-byte-first form of 0x8776.

### Frame Processing at the Slave

```mermaid
flowchart TD
    A["Bytes arrive, restart silence timer on each byte"] --> B{"Silence of 3.5 character times?"}
    B -->|"No"| A
    B -->|"Yes"| C["Frame complete, stop reception"]
    C --> D{"Parity or framing error flagged?"}
    D -->|"Yes"| X["Discard frame, send no reply"]
    D -->|"No"| E{"CRC valid and length at least 4 bytes?"}
    E -->|"No"| X
    E -->|"Yes"| F{"Address is mine or broadcast 0?"}
    F -->|"No"| X
    F -->|"Yes"| G{"Function code supported?"}
    G -->|"No"| H["Build exception 01"]
    G -->|"Yes"| I{"Address and quantity valid?"}
    I -->|"No"| J["Build exception 02 or 03"]
    I -->|"Yes"| K["Execute request"]
    K --> L{"Broadcast?"}
    L -->|"Yes"| X
    L -->|"No"| M["Build normal response and append CRC"]
    H --> N["Transmit with driver enable, then release bus"]
    J --> N
    M --> N
```

### Performance and Timing

#### Transaction Time

A single poll of one slave consists of the request, the slave's processing and **turnaround** delay, the response, and the inter-frame silence:

$$T_{poll} = T_{req} + T_{ta} + T_{resp} + T_{gap}$$

where $T_{req} = \dfrac{11 \cdot B_{req}}{R_{baud}}$ and $T_{resp} = \dfrac{11 \cdot B_{resp}}{R_{baud}}$ for byte counts $B$ in 8E1 framing, and $T_{gap} \geq 3.5\,T_{char}$.

**Worked example.** Read 2 holding registers (8-byte request, 9-byte response) with $T_{ta} = 5$ ms.

At 9600 baud:

$$T_{req} = \frac{88}{9600} = 9.17\ \text{ms}, \quad T_{resp} = \frac{99}{9600} = 10.31\ \text{ms}, \quad T_{gap} = 4.01\ \text{ms}$$



$$T_{poll} = 9.17 + 5 + 10.31 + 4.01 \approx 28.5\ \text{ms}$$

Polling 20 slaves in turn takes about $20 \times 28.5 = 570$ ms.

At 19 200 baud, $T_{req} = 4.58$ ms, $T_{resp} = 5.16$ ms, $T_{gap} = 2.01$ ms, so $T_{poll} \approx 16.7$ ms and a 20-slave cycle takes about 335 ms. Doubling the baud rate does not halve the cycle time, because the slave turnaround time becomes the dominant term.

#### Payload Efficiency

For a read of $n$ registers, the response contains $2n$ data bytes in a frame of $5 + 2n$ bytes, and the request is 8 bytes. The share of data in the total traffic is:

$$\eta = \frac{2n}{13 + 2n}$$

For $n = 1$, $\eta = 2/15 \approx 13\%$. For $n = 125$, $\eta = 250/263 \approx 95\%$.

**Largest read.** Reading 125 registers at 9600 baud sends a 255-byte response that takes $255 \times 11 / 9600 \approx 292$ ms, and at 19 200 baud about 146 ms.

#### Optimization Guidelines

- **Group data into contiguous blocks** in the device register map, and read large blocks in a single request instead of many small ones.
- **Raise the baud rate** within the limits of cable length, device capability, and noise environment.
- **Poll by priority.** Read fast-changing or critical values more often, and slow-changing values (configuration, totals) less often.
- **Tune the response timeout** per device. A timeout that is too long slows the cycle drastically whenever a device is offline. Skip or back off offline devices instead of polling them at full rate.
- **Use write-on-change** for setpoints instead of rewriting continuously.
- **Use multiple independent buses** (several RS-485 ports) to parallelize polling of large device populations.

### Example 1: CRC-16 in Python and C

**Python**

```python
def crc16_modbus(data: bytes) -> int:
    """Return the Modbus CRC-16 as an integer (low byte is sent first on the wire)."""
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            if crc & 1:
                crc = (crc >> 1) ^ 0xA001
            else:
                crc >>= 1
    return crc


def with_crc(frame: bytes) -> bytes:
    crc = crc16_modbus(frame)
    return frame + bytes((crc & 0xFF, crc >> 8))   # low byte first


if __name__ == "__main__":
    req = with_crc(bytes.fromhex("010300000002"))
    print(req.hex(" "))                        # 01 03 00 00 00 02 c4 0b
    print(hex(crc16_modbus(req)))              # 0x0 -> a frame including its CRC checks to zero
```

**C (small footprint, no lookup table)**

```c
#include <stdint.h>
#include <stddef.h>

uint16_t mb_crc16(const uint8_t *p, size_t n)
{
    uint16_t crc = 0xFFFF;
    while (n--) {
        crc ^= *p++;
        for (int i = 0; i < 8; i++) {
            if (crc & 1u) crc = (uint16_t)((crc >> 1) ^ 0xA001u);
            else          crc >>= 1;
        }
    }
    return crc;   /* transmit (crc & 0xFF) first, then (crc >> 8) */
}
```

**Notes:** A 256-entry lookup-table version is faster on microcontrollers with spare flash, at the cost of 512 bytes. Always test an implementation against known vectors such as `01 03 00 00 00 02` giving CRC bytes `C4 0B`.

### Example 2: Modbus RTU Master with pyserial

This self-contained master builds requests, reads responses by expected length (more robust than relying on millisecond-accurate silence detection in user space), verifies the CRC, and raises exceptions for timeouts and Modbus exception replies. Save it as `modbus_rtu.py`.

```python
import struct
import time
import serial


def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc


class ModbusError(Exception):
    pass


class ModbusTimeout(ModbusError):
    pass


class ModbusCRCError(ModbusError):
    pass


class ModbusException(ModbusError):
    def __init__(self, function, code):
        super().__init__(f"Modbus exception: function 0x{function:02X}, code 0x{code:02X}")
        self.function, self.code = function, code


class ModbusRTUMaster:
    def __init__(self, port, baudrate=19200, parity="E", stopbits=1, timeout=0.5):
        self.ser = serial.Serial(port=port, baudrate=baudrate, bytesize=8,
                                 parity=parity, stopbits=stopbits, timeout=0.02)
        bits = 1 + 8 + (0 if parity == "N" else 1) + stopbits
        t_char = bits / baudrate
        # Spec: fixed 1.75 ms inter-frame delay above 19200 baud, else 3.5 character times
        self.t_frame = 0.00175 if baudrate > 19200 else 3.5 * t_char
        self.timeout = timeout

    def close(self):
        self.ser.close()

    def _read_exact(self, n, deadline):
        buf = b""
        while len(buf) < n:
            if time.monotonic() > deadline:
                raise ModbusTimeout(f"timeout after {len(buf)} of {n} bytes")
            buf += self.ser.read(n - len(buf))
        return buf

    def _transact(self, pdu_with_addr: bytes) -> bytes:
        frame = pdu_with_addr + struct.pack("<H", crc16_modbus(pdu_with_addr))  # CRC low byte first
        self.ser.reset_input_buffer()
        time.sleep(self.t_frame)                 # honour the silent interval before the request
        self.ser.write(frame)
        self.ser.flush()                         # block until bytes have left the UART

        deadline = time.monotonic() + self.timeout
        head = self._read_exact(2, deadline)     # address + function
        fn = head[1]
        if fn & 0x80:                            # exception: 1 code byte + 2 CRC
            rest = self._read_exact(3, deadline)
        elif fn in (1, 2, 3, 4):                 # byte count + data + CRC
            cnt = self._read_exact(1, deadline)
            rest = cnt + self._read_exact(cnt[0] + 2, deadline)
        elif fn in (5, 6, 15, 16):               # 4 bytes echo + CRC
            rest = self._read_exact(6, deadline)
        else:
            raise ModbusError(f"unsupported function 0x{fn:02X} in response")

        resp = head + rest
        if crc16_modbus(resp[:-2]) != struct.unpack("<H", resp[-2:])[0]:
            raise ModbusCRCError("bad CRC in response")
        if resp[0] != frame[0]:
            raise ModbusError("response from unexpected address")
        if fn & 0x80:
            raise ModbusException(fn & 0x7F, resp[2])
        return resp

    def read_registers(self, unit, address, count, input_regs=False):
        fc = 4 if input_regs else 3
        resp = self._transact(struct.pack(">BBHH", unit, fc, address, count))
        nbytes = resp[2]
        return list(struct.unpack(f">{nbytes // 2}H", resp[3:3 + nbytes]))

    def write_register(self, unit, address, value):
        self._transact(struct.pack(">BBHH", unit, 6, address, value & 0xFFFF))

    def write_registers(self, unit, address, values):
        payload = struct.pack(f">{len(values)}H", *values)
        self._transact(struct.pack(">BBHHB", unit, 16, address, len(values), len(payload)) + payload)


def regs_to_float(hi, lo, word_swap=False):
    """Combine two 16-bit registers into an IEEE 754 float. word_swap=True for low-word-first devices."""
    if word_swap:
        hi, lo = lo, hi
    return struct.unpack(">f", struct.pack(">HH", hi, lo))[0]


if __name__ == "__main__":
    master = ModbusRTUMaster("/dev/ttyUSB0", baudrate=19200, parity="E", timeout=0.5)
    try:
        regs = master.read_registers(unit=1, address=0, count=2)
        print("Registers:", regs)
        print("As float :", regs_to_float(*regs))
    except ModbusError as exc:
        print("Communication problem:", exc)
    finally:
        master.close()
```

**Notes:**

- `regs_to_float(0x41CC, 0x0000)` returns 25.5, and `regs_to_float(0x0000, 0x41CC, word_swap=True)` returns 25.5 as well.
- Real systems add retries, per-device timeouts, logging, and diagnostics counters.
- On Linux with a driver that supports kernel RS-485 mode, direction control can be delegated to the driver:

```python
import serial
import serial.rs485

ser = serial.Serial("/dev/ttyS1", 19200, parity="E")
ser.rs485_mode = serial.rs485.RS485Settings(
    rts_level_for_tx=True, rts_level_for_rx=False,
    delay_before_tx=0.0, delay_before_rx=0.0)
```

Whether this works depends on the serial driver and hardware. USB adapters with automatic direction control need no software support. [Unverified] Behavior varies by adapter and OS version.

### Example 3: Embedded Slave Receiver and Transmitter in C

This sketch shows the two parts that determine Modbus RTU reliability on a microcontroller: **frame detection by timer** and **driver-enable control**. Hardware access functions (`timer_restart_us`, `rs485_de`, and so on) stand for the platform's HAL.

```c
#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>

#define MB_MAX_ADU   256
#define MY_ADDRESS   1
#define T35_US       4010u      /* 3.5 character times at 9600 baud, 8E1. Use 1750 above 19200 baud */

extern uint16_t mb_crc16(const uint8_t *p, size_t n);
extern void     timer_restart_us(uint32_t us);   /* (re)starts the one-shot timer */
extern void     timer_stop(void);
extern void     uart_write_byte(uint8_t b);
extern void     uart_wait_tx_complete(void);     /* wait until the shift register is empty */
extern void     rs485_de(bool enable);           /* drives DE and RE */

static uint8_t           rx_buf[MB_MAX_ADU];
static volatile uint16_t rx_len;
static volatile bool     frame_ready, rx_error, rx_overflow;

/* UART receive interrupt: called once per received byte */
void uart_rx_isr(uint8_t byte, bool parity_or_framing_error)
{
    if (frame_ready) return;                 /* previous frame still being processed */
    if (parity_or_framing_error) rx_error = true;
    if (rx_len < MB_MAX_ADU) rx_buf[rx_len++] = byte;
    else                     rx_overflow = true;
    timer_restart_us(T35_US);                /* every byte restarts the silence timer */
}

/* Timer interrupt: 3.5 character times of silence have elapsed */
void t35_timer_isr(void)
{
    timer_stop();
    if (rx_len > 0) frame_ready = true;
}

static void send_frame(uint8_t *buf, uint16_t len)
{
    uint16_t crc = mb_crc16(buf, len);
    buf[len++] = (uint8_t)(crc & 0xFF);      /* low byte first */
    buf[len++] = (uint8_t)(crc >> 8);

    rs485_de(true);                          /* enable driver */
    for (uint16_t i = 0; i < len; i++) uart_write_byte(buf[i]);
    uart_wait_tx_complete();                 /* last stop bit has left the shift register */
    rs485_de(false);                         /* release bus so the master can talk again */
}

void mb_poll(void)
{
    if (!frame_ready) return;

    bool valid = !rx_error && !rx_overflow && rx_len >= 4 &&
                 mb_crc16(rx_buf, rx_len) == 0;   /* CRC over the full frame yields 0 */

    if (valid && (rx_buf[0] == MY_ADDRESS || rx_buf[0] == 0)) {
        bool broadcast = (rx_buf[0] == 0);
        /* ... decode rx_buf[1] (function) and execute, building the reply in tx_buf ... */
        if (!broadcast) {
            /* send_frame(tx_buf, tx_len_without_crc); */
        }
    }
    rx_len = 0; rx_error = rx_overflow = false;
    frame_ready = false;
}
```

**Notes:**

- The frame is declared complete only by silence, so `uart_rx_isr` and the timer must have well-defined priorities. A delayed interrupt can merge or split frames.
- Never release the driver based on "last byte written to the buffer." Wait for the transmission-complete event.
- A real implementation also enforces a minimum **turnaround delay** (some masters need a pause before the reply is on the wire) and bounds the time spent executing requests.

### Example 4: Modbus Library Client (pymodbus)

Libraries speed up development. The unit-ID parameter name and some argument conventions have changed between pymodbus releases, so check the documentation of the installed version.

```python
from pymodbus.client import ModbusSerialClient

client = ModbusSerialClient(
    port="/dev/ttyUSB0",
    baudrate=19200,
    parity="E",
    stopbits=1,
    bytesize=8,
    timeout=1,
)

if client.connect():
    # The keyword for the slave address has varied across versions (slave, unit, device_id)
    rr = client.read_holding_registers(0, count=2, slave=1)
    if rr.isError():
        print("Modbus error:", rr)
    else:
        print("Registers:", rr.registers)
    client.close()
else:
    print("Could not open serial port")
```

### Example 5: Edge Gateway from Modbus RTU to MQTT

A typical Industry 4.0 pattern polls serial devices at the edge and publishes the values to an MQTT broker as JSON, with a timestamp and a quality flag. This example assumes the `ModbusRTUMaster` class shown under Example 2 is saved as `modbus_rtu.py`.

```python
import json
import time
import paho.mqtt.client as mqtt
from modbus_rtu import ModbusRTUMaster, ModbusError, regs_to_float

BROKER = "broker.example.org"
TOPIC = "plant/line1/meter1/telemetry"
POLL_S = 2.0

master = ModbusRTUMaster("/dev/ttyUSB0", baudrate=19200, parity="E", timeout=0.5)

mqttc = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)     # paho-mqtt 2.x
mqttc.tls_set()                                           # encrypted transport
mqttc.connect(BROKER, 8883, keepalive=30)
mqttc.loop_start()

failures = 0
while True:
    started = time.monotonic()
    try:
        regs = master.read_registers(unit=1, address=0, count=2)
        payload = {"v": round(regs_to_float(*regs), 3), "q": "good", "ts": int(time.time() * 1000)}
        failures = 0
    except ModbusError as exc:
        failures += 1
        payload = {"v": None, "q": "bad", "err": str(exc), "ts": int(time.time() * 1000)}
    mqttc.publish(TOPIC, json.dumps(payload), qos=1, retain=True)
    # Back off if the device keeps failing, instead of hammering the bus
    delay = POLL_S if failures < 5 else min(30.0, POLL_S * failures)
    time.sleep(max(0.0, delay - (time.monotonic() - started)))
```

**Notes:**

- Publish **quality** along with the value so consumers can distinguish a stale or failed read from a real zero.
- Production gateways add a store-and-forward buffer for broker outages, structured logging, a device configuration file with register maps, and Sparkplug B or OPC UA mapping where required.
- Keep the gateway in the correct network zone, with outbound-only connections from the control side to the broker.

### Installation and Commissioning

#### Configuration Checklist for Every Device

1. **Unique slave address** (1 to 247) set via DIP switches, display menu, or software.
2. **Baud rate, parity, and stop bits** identical on the master and every slave.
3. **Termination** at the two ends only, **bias** at one location only (or none with fail-safe transceivers).
4. **Wiring polarity:** A to A and B to B throughout, using the manufacturer's actual labeling. Check D0/D1 versus A/B conventions.
5. **Common reference** conductor connected through the segment.
6. **Register map** from the manual, including address base, data types, scaling, and word order.
7. **Timeout and retry** values on the master.

#### Commissioning Procedure

1. Verify wiring continuity, polarity, and shield connection with the bus powered down.
2. Measure resistance between the data lines with the bus unpowered. Two 120 Ω terminators in parallel read about 60 Ω.
3. Power the bus and check the idle differential voltage (typically a few hundred millivolts or more with proper bias).
4. Communicate with one slave first, then add devices one at a time.
5. Log response times and error counters for several hours under normal operation, including when large loads switch on.
6. Document addresses, register maps, and settings.

### Troubleshooting

#### Common Symptoms and Causes

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| No response from any device | Wrong baud/parity/stop bits, A/B swapped, no direction control, wrong port | Compare settings, swap A/B, scope the bus |
| No response from one device | Address mismatch, device powered off, duplicate address, wiring fault | Verify address, test the device alone on a short cable |
| Intermittent timeouts | Missing or extra termination, noise, marginal baud rate, long stubs | Check termination, shield, separate from power cables |
| CRC errors | Noise, reflections, ground potential differences, baud error | Scope for ringing, check grounding and isolation |
| Only devices near the master respond | Cable attenuation, missing termination at far end, too many loads | Check end termination, unit-load count, cable type |
| Master sees its own request echoed | Receiver not disabled during transmit (some 2-wire adapters) | Disable local echo or configure the adapter |
| Garbled characters | Baud mismatch, parity or stop-bit mismatch | Match frame format on all devices |
| Exception 02 | Wrong register address, off-by-one error, unsupported range | Check zero-based vs. one-based addressing |
| Exception 01 | Function not supported | Use a supported function code (often 03/04 for reads, 06/16 for writes) |
| Values wrong but communication works | Wrong data type, scaling, byte or word order | Check the register map, test with known values |
| Collisions (two devices talking) | Duplicate addresses, a second master, or a slave that does not release the bus | Isolate segments, use a protocol analyzer |
| Works at low baud rate only | Cable too long or unterminated, weak driver | Lower rate, add termination, shorten or isolate segments |

#### Tools

- **Protocol analyzers and sniffers:** a USB-RS485 adapter in listen-only mode with logging software, or a dedicated serial analyzer. Always connect passively to avoid disturbing the bus.
- **Oscilloscope with differential probe:** check idle level, amplitude (should comfortably exceed 200 mV differential at the receiver), edge quality, and reflections.
- **Multimeter:** check termination resistance, polarity, and power supply levels.
- **Terminal software** for RS-232 diagnostics.
- **Modbus diagnostic functions** (function 08 loopback and counters) when supported by the device.

```mermaid
flowchart TD
    A["Communication failure"] --> B{"Link settings match? baud, parity, stop bits, address"}
    B -->|"No"| B1["Correct the configuration"]
    B -->|"Yes"| C{"A/B polarity correct? idle differential positive"}
    C -->|"No"| C1["Swap A and B, verify labeling"]
    C -->|"Yes"| D{"Terminated at both ends only, one bias point?"}
    D -->|"No"| D1["Fix termination and bias"]
    D -->|"Yes"| E{"Do errors increase with distance or load?"}
    E -->|"Yes"| E1["Reduce baud, shorten stubs, add repeater or isolation"]
    E -->|"No"| F{"Noise visible on scope?"}
    F -->|"Yes"| F1["Improve shielding, grounding, cable routing, add isolation"]
    F -->|"No"| G["Check master timeouts, direction control timing, device register map"]
```

### Security and Safety Considerations

- **Modbus has no authentication, authorization, or encryption.** Anyone with access to the bus can read and write registers and issue broadcast writes. Physical access control to cabling, panels, and gateways is therefore a security control.
- **Gateways are the security boundary.** A serial-to-Ethernet gateway exposes the serial devices to the IP network. Place gateways inside the correct security zone (for example, the zones and conduits defined in **IEC 62443**), restrict reachable IP addresses with firewall rules, disable unused services, and monitor traffic. Modbus TCP has a TLS-based security profile, but support in field devices varies. [Unverified] Check the vendor's documentation.
- **Write protection:** use devices' write-lock features, restrict write function codes at the gateway (a **protocol-aware firewall** can allow reads and block writes), and validate values before writing setpoints.
- **Functional safety:** Modbus RTU is **not** a safety protocol. Do not use it for safety functions (for example, emergency stop) without a certified safety layer and an independent safety system. A safety function's design should follow **IEC 61508 / IEC 61511** requirements.
- **Electrical safety:** isolate RS-485 where ground potentials differ, protect against surges, and respect hazardous-area requirements (intrinsically safe barriers or certified equipment) in explosive atmospheres.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Star or branched wiring | Reflections, intermittent errors | Daisy-chain topology, repeaters or hubs for branches |
| Terminating every node | Overloaded drivers, low signal amplitude | Terminate only the two physical ends |
| Multiple bias points | Excessive loading on the line | Bias at one location only |
| No common reference | Common-mode violations, ground-loop damage | Run a common conductor, use isolation where grounds differ |
| Ground loops through the shield | Noise, damaged transceivers | Ground the shield at one point, isolate where needed |
| Duplicate slave addresses | Bus collisions, corrupted replies | Maintain an address plan, test devices individually |
| Off-by-one register addressing | Reads or writes the wrong register | Confirm zero-based vs. one-based addressing in the manual |
| Ignoring word order for 32-bit values | Nonsense numbers | Test with known values, make word order configurable |
| Releasing the RS-485 driver too early or late | Truncated frames or missed replies | Release after the transmission-complete flag, minimal delay |
| Timeout too short or too long | False failures, or very slow cycles when a device is offline | Tune per device, back off on repeated failure |
| Polling too many small blocks | Poor throughput | Read contiguous blocks in single requests |
| Mixed parity or stop-bit settings | Garbled frames | Standardize on one frame format across the network |
| Relying on user-space timing for the 3.5-character gap | Missed or merged frames | Use hardware timers or length-based reception, and CRC checks |
| Using Modbus for safety-critical functions | Unsafe failures | Use certified safety communication |
| Leaving serial-to-IP gateways open | Unauthorized access | Segmentation, firewalling, protocol-aware filtering |

### Role in Industry 4.0 and CPS

- **Brownfield integration:** Large installed bases of meters, VFDs, power analyzers, flow computers, and sensors speak Modbus RTU. Edge gateways convert them to **MQTT/Sparkplug B**, **OPC UA**, or Modbus TCP so they can join a **Unified Namespace** or cloud data platform without replacing the field devices.
- **Contextualization:** Gateways add engineering units, scaling, asset identifiers, timestamps, and quality, turning raw register values into meaningful data for analytics and **digital twins**.
- **Condition monitoring and predictive maintenance:** Low-cost retrofit sensors and drive diagnostics are commonly read over RS-485 and forwarded to analytics.
- **Constraints:** Serial polling is slow compared with Ethernet-based fieldbuses, so it suits supervisory and monitoring data rather than fast motion control. Large register maps need careful scan planning.
- **Evolution:** New designs increasingly use Ethernet-based protocols and Single Pair Ethernet, but RS-485 and Modbus RTU persist because of their simplicity, low cost, wide device support, and long lifecycle. [Speculation] Serial fieldbus devices will likely remain in service for decades alongside newer technologies.

### Standards and References

| Standard / Reference | Relevance |
| --- | --- |
| TIA/EIA-232-F | RS-232 electrical and mechanical interface |
| TIA/EIA-422-B | RS-422 differential interface |
| TIA/EIA-485-A | RS-485 multipoint differential interface |
| Modbus Application Protocol Specification (Modbus Organization) | PDU, function codes, data model |
| Modbus over Serial Line Specification and Implementation Guide | RTU/ASCII framing, timing, and physical-layer guidance |
| Modbus Messaging on TCP/IP Implementation Guide | Modbus TCP and the MBAP header |
| IEC 61158 / IEC 61784-1 (communication profile CPF 15) | Modbus as an international fieldbus profile (as Modbus-RTPS in CPF 15) [Unverified for exact profile mapping] |
| IEC 62443 | Industrial cybersecurity, zones and conduits |
| IEC 61000 series | EMC immunity and emission requirements |
| IEC 61508 / IEC 61511 | Functional safety (not provided by Modbus itself) |

### Design Checklist

1. Choose the interface: RS-232 for a short point-to-point link, RS-485 for multidrop and distance, an isolated variant where ground potentials differ.
2. Select cable (shielded twisted pair, about 120 Ω), plan a daisy-chain route, and keep clear of power cabling.
3. Count unit loads and devices per segment, and plan repeaters for large installations.
4. Decide baud rate and frame format (8E1 by default, 8N2 for no parity), and use one setting network-wide.
5. Plan termination (two ends) and biasing (one location, or fail-safe transceivers) and provide a common reference.
6. Add protection (ESD, surge, isolation) suited to the environment.
7. Assign and document slave addresses and register maps, including address base, data types, scaling, and word order.
8. Estimate scan time with $T_{poll}$, and arrange registers to allow block reads.
9. Set master timeouts, retries, and back-off policy.
10. Secure gateways and restrict write access, and never use Modbus RTU as a safety channel.
11. Commission step by step, log error counters, and keep documentation current.

**Key Points**

- **RS-232** is single-ended and point-to-point with inverted bipolar logic (−3 V to −15 V is mark, +3 V to +15 V is space). It suits short links and configuration ports.
- **RS-485** is differential and multidrop. It tolerates noise, supports about 32 unit loads, and reaches about 1200 m at low rates. It needs a daisy-chain topology, 120 Ω termination at both ends, biasing at one point (or fail-safe receivers), a common reference, and careful driver-enable timing.
- **Modbus RTU** is a master/slave protocol with a 1-byte address, 1-byte function code, data, and a 2-byte CRC-16 (low byte first). A frame is delimited by at least 3.5 character times of silence, a gap above 1.5 character times inside a frame invalidates it, and fixed 1.75 ms / 750 µs values apply above 19 200 baud.
- The **data model** (coils, discrete inputs, input registers, holding registers) is simple, but data types, scaling, word order, and address base are device-specific, which makes the device register map essential.
- **Throughput** depends on baud rate, slave turnaround, and block size: reading large contiguous blocks is far more efficient than many small reads.
- Slaves **discard bad frames silently**, so masters detect problems through timeouts and should retry and back off.
- Modbus has **no built-in security and is not a safety protocol**, so protect it with physical security, segmentation, and gateways that filter write functions.
- In Industry 4.0 architectures, serial devices are integrated through **edge gateways** that add context and publish to MQTT, OPC UA, or cloud platforms.
- Specifications, vendor implementations, and library behavior vary by version and device, so verify against current documents and test on the actual installation.

**Conclusion**

RS-232, RS-485, and Modbus RTU form a long-lived, low-cost foundation for industrial device communication. RS-232 handles short point-to-point links, while RS-485 provides robust multidrop connectivity over long distances through differential signaling, and Modbus RTU adds a simple, compact, and widely supported application protocol on top. Reliable systems depend on sound physical-layer practice (topology, termination, biasing, grounding, and protection), correct frame and timing configuration, a well-documented register map, and a polling design matched to the available bandwidth. Because the protocol offers no security or safety features, deployments must rely on network segmentation, controlled gateways, and independent safety systems. As plants adopt Industry 4.0 architectures, these serial links continue to carry valuable field data and are increasingly bridged through edge gateways into MQTT, OPC UA, and analytics platforms.

**Related Topics**

- Modbus TCP and Modbus gateways (MBAP header, unit ID mapping)
- Modbus ASCII framing and LRC calculation
- RS-485-based fieldbuses: PROFIBUS-DP, BACnet MS/TP, DMX512
- Galvanic isolation, surge protection, and EMC design for RS-485
- Serial device servers and serial-to-Ethernet gateways
- Protocol analysis with Wireshark and serial sniffers
- OPC UA and MQTT/Sparkplug B mapping of Modbus data
- Industrial network security: IEC 62443 zones, conduits, and protocol-aware firewalls
- Single Pair Ethernet and Ethernet-APL as successors to serial field wiring
- Edge gateway design: polling schedulers, store-and-forward, and data contextualization