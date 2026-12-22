## Serial Communication (RS232, RS422, RS485)


### Overview

Serial communication transfers data one bit at a time over a small number of conductors. In industrial automation, three electrical standards dominate PLC-to-device links:

- **RS-232 (TIA/EIA-232-F):** single-ended, point-to-point, short-distance link. It suits programming ports, barcode readers, scales, printers, and modems.
- **RS-422 (TIA/EIA-422-B):** differential, one driver and up to 10 receivers, full duplex over two pairs. It suits long, noise-robust point-to-point and one-to-many links.
- **RS-485 (TIA/EIA-485-A):** differential, multi-drop, half duplex over one pair (or full duplex over two pairs with a master-slave arrangement). It is the physical layer under Modbus RTU, PROFIBUS DP, BACnet MS/TP, DF1 (in multi-drop use), and many drives, meters, and sensors.

These standards define **only the electrical layer** (voltage levels, driver and receiver characteristics, and in RS-232's case connector pin assignments). They do not define framing, addressing, error checking, or message formats. Those belong to protocols layered on top, such as Modbus RTU, DF1, ASCII protocols, or a vendor protocol.

This reference covers serial framing, the electrical characteristics of each standard, wiring and topology, termination and biasing, PLC configuration, protocol layering, a worked Modbus RTU example, ladder and Structured Text programming patterns, diagnostics, and troubleshooting.

**Key Points**

- RS-232, RS-422, and RS-485 are electrical standards. The protocol on top (Modbus RTU, DF1, custom ASCII) defines message meaning.
- Both ends of a link must match on baud rate, data bits, parity, and stop bits, or communication fails or produces framing and parity errors.
- Differential signaling (RS-422/RS-485) rejects common-mode noise and supports distances up to about 1200 m (4000 ft) at lower rates. Single-ended RS-232 is limited to about 15 m (50 ft) at standard rates.
- RS-485 multi-drop networks need correct topology (daisy chain), termination at both ends, bias resistors, a common reference, and unique device addresses.
- Most field problems trace to wiring, polarity labeling, missing termination or biasing, mismatched serial parameters, or duplicate addresses.

---

### Serial Communication Fundamentals

#### Synchronous Versus Asynchronous

| Mode | Description | Typical Use |
| --- | --- | --- |
| **Asynchronous** | No shared clock. Each character is framed by start and stop bits, and both sides use agreed baud rates | PLC serial ports, Modbus RTU, ASCII devices |
| **Synchronous** | A clock line or embedded clock synchronizes bits | HDLC, SPI, specialized links (less common on PLC serial ports) |

Industrial PLC serial ports are almost always asynchronous, using UART hardware (Universal Asynchronous Receiver/Transmitter), which converts parallel bytes into framed serial bits and back.

#### Character Frame

An asynchronous character consists of:

1. **Idle line:** held at the "mark" level (logic 1).
2. **Start bit:** one bit time at the "space" level (logic 0). The falling edge synchronizes the receiver.
3. **Data bits:** 5 to 9 bits (7 or 8 typical), **least significant bit first**.
4. **Parity bit (optional):** even, odd, mark, space, or none.
5. **Stop bit(s):** 1, 1.5, or 2 bit times at the mark level.

```text
Idle  Start  D0 D1 D2 D3 D4 D5 D6 D7  Parity  Stop  Idle
 1     0     b0 b1 b2 b3 b4 b5 b6 b7    P      1     1
```

Common notations: **8N1** (8 data bits, no parity, 1 stop bit), **8E1** (8 data, even parity, 1 stop), **7E1**, **8N2**, **8O1**.

#### Baud Rate, Bit Rate, and Throughput

**Baud rate** is the number of signal symbols per second. For RS-232/422/485 (two-level signaling), baud rate equals bit rate in bits per second (bps). Standard rates are 300, 1200, 2400, 4800, 9600, 19200, 38400, 57600, and 115200 bps, plus higher rates such as 230400 and 460800 in some devices, and up to 10 Mbps for RS-422/485 transceivers over short runs.

Bits per character:

$$N_{char}=1+N_{data}+N_{parity}+N_{stop}$$

For 8E1: $N_{char}=1+8+1+1=11$ bits.

Time per character:

$$T_{char}=\frac{N_{char}}{R_{baud}}$$

Effective payload throughput:

$$R_{eff}=R_{baud}\cdot\frac{N_{data}}{N_{char}}$$

**Example: Throughput at 9600 8N1 and 8E1**

- 8N1: $N_{char}=10$, $T_{char}=10/9600=1.042$ ms, $R_{eff}=9600\times8/10=7680$ payload bits/s (960 bytes/s).
- 8E1: $N_{char}=11$, $T_{char}=11/9600=1.146$ ms, $R_{eff}=9600\times8/11\approx6982$ payload bits/s (about 873 bytes/s).

Adding parity reduces payload throughput by about 9% in this case, before any protocol overhead.

#### Bit Timing and Baud Rate Tolerance

The receiver samples each bit near its center, typically using a clock 16 times the baud rate. Over a character of $N_{char}$ bits, cumulative clock error must stay below half a bit time at the last sampled bit. A common rule of thumb for 10-bit characters is a combined transmitter-plus-receiver baud error below about 4 to 5% [typical design guidance; actual tolerance depends on UART implementation]. Mismatched baud rate settings (for example, 9600 versus 19200) lie far outside this and produce garbage characters or framing errors.

**Example: Baud rate error with clock division**

A UART derives its baud rate by integer division of a 11.0592 MHz clock: $\text{divisor}=\frac{11{,}059{,}200}{16\times9600}=72$, which gives exactly 9600 baud (0% error). With a 12 MHz clock the divisor is $\frac{12{,}000{,}000}{16\times9600}=78.125\rightarrow78$, giving $\frac{12{,}000{,}000}{16\times78}=9615.4$ baud, an error of about $+0.16\%$, which is acceptable.

#### Parity and Error Detection at the Character Level

| Parity | Rule | Detects |
| --- | --- | --- |
| None | No parity bit | Nothing at character level |
| Even | Total number of 1s in data plus parity is even | Any odd number of flipped bits |
| Odd | Total number of 1s is odd | Any odd number of flipped bits |
| Mark / Space | Parity bit fixed at 1 / 0 | Only that the bit itself is corrupted (rarely used) |

Parity cannot detect an even number of flipped bits. Protocols add message-level checks (CRC-16 in Modbus RTU, LRC in Modbus ASCII, BCC or CRC in DF1).

**Example: Even parity for 0x4B**

$0x4B=0100\ 1011_2$ contains four 1s. Even parity requires the total to be even, so the parity bit is 0.

#### Serial Error Types

| Error | Cause | Typical Origin |
| --- | --- | --- |
| **Framing error** | Stop bit not seen at the expected time | Baud or character format mismatch, noise, line break |
| **Parity error** | Parity of received bits does not match | Noise, wrong parity setting |
| **Overrun error** | New character arrives before the previous one is read | Slow software, no FIFO or flow control |
| **Break condition** | Line held in the space state for longer than a character time | Cable fault, deliberate break signal |

---

### Common Terminology

| Term | Meaning |
| --- | --- |
| **DTE (Data Terminal Equipment)** | End-user device such as a PC or PLC port that transmits on TxD and receives on RxD in RS-232 convention |
| **DCE (Data Communications Equipment)** | Modem-type device with TxD and RxD roles reversed from the DTE |
| **Simplex** | One direction only |
| **Half duplex** | Both directions, but only one at a time (RS-485 two-wire) |
| **Full duplex** | Both directions simultaneously (RS-232, RS-422, RS-485 four-wire) |
| **Single-ended** | Signal measured against a common ground (RS-232) |
| **Differential** | Signal is the voltage difference between two conductors (RS-422/RS-485) |
| **Common-mode voltage** | Voltage that appears equally on both conductors relative to ground |
| **Driver / Receiver / Transceiver** | Transmit circuit / receive circuit / combined device |
| **Unit load (UL)** | RS-485 receiver input loading unit of 12 kΩ. Standard allows 32 UL per segment |
| **Multi-drop** | Many devices sharing one bus |
| **Master/slave (client/server)** | One device initiates all transactions and the others respond |

---

### RS-232

#### Electrical Characteristics

RS-232 is a **single-ended, bipolar** interface. Each signal is referenced to a common signal ground.

| Parameter | Value |
| --- | --- |
| Driver output (loaded) | ±5 V to ±15 V |
| Receiver threshold | Valid between ±3 V and ±25 V; the region between −3 V and +3 V is undefined |
| Logic 1 (Mark) on data lines | Negative voltage (−3 V to −15 V) |
| Logic 0 (Space) on data lines | Positive voltage (+3 V to +15 V) |
| Control line ON | Positive voltage |
| Control line OFF | Negative voltage |
| Maximum driver output | ±25 V (open circuit) |
| Receiver input resistance | 3 kΩ to 7 kΩ |
| Typical maximum cable capacitance | 2500 pF (the standard's load limit, which in practice sets the length) |
| Short-circuit current | Limited to about 500 mA |
| Maximum rate | 20 kbps in the original standard; many modern transceivers support 115.2 kbps to 1 Mbps and higher |
| Typical maximum distance | About 15 m (50 ft) at 19.2 kbps. Longer at lower rates with low-capacitance cable |

Because the data lines use inverted logic (negative = 1), a UART's TTL/CMOS output (0 V/3.3 V/5 V) cannot connect directly. A **level translator** such as the MAX232 family (which uses charge pumps to generate ±10 V from a single 5 V supply) is required.

```text
TTL idle (mark)     = 1 =  +3.3 V / +5 V   →   RS-232 line = about −6 V to −12 V
TTL start (space)   = 0 =  0 V             →   RS-232 line = about +6 V to +12 V
```

#### Connectors and Pinouts

The standard DB-25 connector is rarely used today. The **DB-9 (DE-9)** connector, as used on PC serial ports and many PLC programming ports, is the common form.

| DB-9 Pin | Signal | Name | Direction (DTE perspective) |
| --- | --- | --- | --- |
| 1 | DCD | Data Carrier Detect | In |
| 2 | RxD | Received Data | In |
| 3 | TxD | Transmitted Data | Out |
| 4 | DTR | Data Terminal Ready | Out |
| 5 | GND | Signal Ground | n/a |
| 6 | DSR | Data Set Ready | In |
| 7 | RTS | Request To Send | Out |
| 8 | CTS | Clear To Send | In |
| 9 | RI | Ring Indicator | In |

Connectors on PLC ports vary. Some use RJ-45, mini-DIN, or screw terminals instead of DB-9. Pinouts are vendor-specific. Always confirm against the module's documentation.

#### Wiring Variants

**Null-modem (DTE to DTE) cable.** TxD and RxD cross over, because both ends expect to transmit on TxD:

| DTE A | DTE B |
| --- | --- |
| TxD (3) | RxD (2) |
| RxD (2) | TxD (3) |
| GND (5) | GND (5) |
| RTS (7) | CTS (8) |
| CTS (8) | RTS (7) |
| DTR (4) | DSR (6) |
| DSR (6) | DTR (4) |

**Straight-through cable** (DTE to DCE): pin 2 to pin 2, pin 3 to pin 3, and so on.

**Minimum 3-wire connection (TxD, RxD, GND)** works when no hardware flow control is required, for example PLC to barcode scanner at modest speed. If a receiving device waits for DSR, CTS, or DCD to go active, loop back control signals at the connector (for example, tie RTS to CTS and DTR to DSR on the same connector).

#### Flow Control

| Method | Mechanism | Notes |
| --- | --- | --- |
| None | Sender transmits regardless | Safe only if the receiver is always faster than the sender |
| **Hardware (RTS/CTS)** | Receiver drops CTS (or RTS, depending on role) to pause the sender | Reliable. Requires extra wires |
| **Software (XON/XOFF)** | Receiver sends DC1 (0x11) to resume and DC3 (0x13) to pause | Works over 3 wires. Cannot be used with binary data unless 0x11 and 0x13 are escaped |

#### Limitations

- Short distance and low noise margin because of single-ended signaling and the common ground reference.
- **Ground potential differences** between distant equipment flow through the signal ground and can corrupt data or damage ports. Use isolation (see isolation section).
- Point-to-point only (one driver, one receiver per line).
- Many incompatible cable pinouts across vendors.

---

### RS-422

#### Electrical Characteristics

RS-422 uses **balanced differential signaling**. Each signal travels on a twisted pair, and the receiver responds to the voltage difference between the two conductors (A and B, or − and +).

| Parameter | Value |
| --- | --- |
| Signaling | Balanced differential, unidirectional per pair |
| Driver output (differential, loaded with 100 Ω) | ≥ 2 V |
| Receiver sensitivity | ±200 mV |
| Receiver input resistance | ≥ 4 kΩ |
| Common-mode range | −7 V to +7 V |
| Number of drivers | 1 |
| Number of receivers | Up to 10 |
| Maximum cable length | About 1200 m (4000 ft) at up to about 100 kbps |
| Maximum data rate | Up to 10 Mbps at short distances (about 12 m) |
| Cable | Twisted pair, characteristic impedance about 100 to 120 Ω |

The distance versus rate relationship is roughly:

$$R_{max}\cdot L \approx 10^{9}\ \text{(bps}\cdot\text{m)}$$

This is a rough rule of thumb, conservatively stated as roughly 10 Mbps at 12 m, 1 Mbps at about 120 m, and 100 kbps at 1200 m, and real limits depend on cable attenuation, driver quality, and the receiver's eye margin.

#### Logic Levels

By convention, for a differential pair with lines **A** (inverting) and **B** (non-inverting):

| Condition | Voltage Relation | Logic State |
| --- | --- | --- |
| $V_A-V_B<-200$ mV | A negative relative to B | **Mark / Logic 1 (OFF)** |
| $V_A-V_B>+200$ mV | A positive relative to B | **Space / Logic 0 (ON)** |

Caution: labeling is **inconsistent among manufacturers**. Some label the pair A/B, others +/−, TxD+/TxD−, or Y/Z. Always verify with a multimeter or the device manual, because swapped polarity is a very common failure (see troubleshooting).

#### Typical Four-Wire Configuration (Full Duplex)

Two twisted pairs carry data in opposite directions, so master and slave can transmit simultaneously.

```mermaid
flowchart LR
    subgraph DevA["Device A (driver and receiver)"]
        A_TX["TX driver"]
        A_RX["RX receiver"]
    end
    subgraph DevB["Device B (driver and receiver)"]
        B_RX["RX receiver"]
        B_TX["TX driver"]
    end
    A_TX -- "Pair 1: TX+ / TX-" --> B_RX
    B_TX -- "Pair 2: TX+ / TX-" --> A_RX
```

#### Multi-Drop RS-422

One driver sends to up to 10 receivers on the same pair (a "party line" arrangement). Only the master can transmit, so this is effectively one-to-many broadcast. Receivers may reply only on separate return pairs. Genuine multi-point bidirectional communication requires RS-485.

#### Termination

A terminating resistor equal to the cable's characteristic impedance (commonly **120 Ω**) is placed across each receiver pair **at the far end** of the cable to prevent signal reflections. For a one-driver, many-receiver party line, only the final receiver is terminated.

#### Advantages over RS-232

- Differential reception provides high common-mode noise rejection, so ground offsets of several volts and induced noise are tolerated.
- Long cable runs.
- Full duplex without hardware flow control.

---

### RS-485

#### Electrical Characteristics

RS-485 extends RS-422 to **multi-point** operation with multiple drivers on one bus, using tri-state (high-impedance) driver enable control.

| Parameter | Value |
| --- | --- |
| Signaling | Balanced differential |
| Driver output (differential, loaded with 54 Ω, i.e., two 120 Ω terminations in parallel plus loading) | ≥ 1.5 V |
| Receiver sensitivity | ±200 mV |
| Receiver input resistance | ≥ 12 kΩ per unit load |
| Common-mode range | −7 V to +12 V |
| Standard number of nodes | 32 unit loads (more with low-load transceivers, 1/4 UL, 1/8 UL, giving up to 128 or 256 nodes) |
| Maximum cable length | About 1200 m (4000 ft) |
| Maximum data rate | Up to 10 Mbps (short distances). Typical industrial rates are 9.6 to 115.2 kbps |
| Driver state | Enabled only while transmitting; otherwise high-impedance |
| Cable | Shielded twisted pair, characteristic impedance about 120 Ω |

**Node count example.** A transceiver rated at 1/8 UL presents 96 kΩ of receiver impedance, so 256 such devices equal 32 UL of loading. Mixing devices of different unit loads requires summing the loads: for example, 20 devices at 1 UL plus 48 devices at 1/4 UL equals $20+12=32$ UL.

#### Two-Wire Half Duplex

All nodes connect to the same pair (A and B) plus a reference conductor. Only one node transmits at a time, so a protocol must arbitrate bus access. The most common arbitration method in industrial systems is **master/slave polling** (as in Modbus RTU).

```mermaid
flowchart LR
    M["Master PLC (RS-485 port)"] --- N1["Slave 1"]
    N1 --- N2["Slave 2"]
    N2 --- N3["Slave 3"]
    N3 --- N4["Slave N"]
    R1["120 ohm termination at start"] -.-> M
    R2["120 ohm termination at end"] -.-> N4
```

#### Four-Wire Full Duplex

Four-wire RS-485 is used in master/slave systems where the master transmits on one pair received by all slaves, and slaves transmit on a separate return pair received by the master only. Slave drivers still need to tri-state when not responding, since all slave outputs share one pair.

#### Driver Direction Control

In half-duplex RS-485, a node must **enable its driver only while sending** and then release the bus so others can respond. Implementations:

| Method | Description |
| --- | --- |
| **Hardware auto-direction transceivers/converters** | A circuit senses the TxD activity and enables the driver automatically. Most converters and many PLC serial modules do this |
| **RTS-controlled direction** | The UART's RTS output drives the transceiver's DE/RE pins. Software or the driver must assert RTS before sending and release it after the last stop bit has left the shift register (not merely after the last byte was written to the buffer) |
| **GPIO-controlled** | A general-purpose I/O pin toggles DE/RE. Timing handled in firmware |

**Turnaround time.** The delay between the last transmitted bit and the driver releasing the bus must be shorter than the time before the responder starts, or the beginning of the response is lost. Conversely, the master should not release the bus too early or the end of its own message is truncated.

#### Topology

RS-485 must be wired as a **linear bus (daisy chain)**. The bus runs from device to device, with two ends.

| Topology | Acceptable? | Reason |
| --- | --- | --- |
| Daisy chain / linear bus | Yes | Controlled impedance and two defined ends |
| Short stubs (drops) | Limited | Keep stubs as short as practical (a common guideline is under about 1/10 of the signal rise time length, or a few centimeters to under 1 m at typical rates; check device guidance) |
| Star | Avoid | Multiple branch points cause reflections and impedance discontinuities. Use RS-485 hubs or repeaters instead |
| Ring | No | No defined ends for termination |

**Stub length rule of thumb.** The rise time of the driver, $t_r$, relates to the maximum unterminated stub length:

$$L_{stub}<\frac{t_r\cdot v}{10}$$

where $v\approx2\times10^8$ m/s is the propagation velocity in typical cable. With $t_r=100$ ns: $L_{stub}<\frac{100\times10^{-9}\times2\times10^{8}}{10}=2$ m. At rates and drivers with faster edges, the maximum stub length shrinks accordingly [Inference: guideline only; follow the transceiver and device vendor's installation guide].

#### Termination

Place a **120 Ω resistor between A and B at each of the two physical ends** of the bus, and nowhere else. Termination:

- Matches the cable's characteristic impedance ($Z_0$, typically 120 Ω for RS-485 twisted pair) to avoid reflections that cause bit errors, especially at higher baud rates or long cables.
- Is often unnecessary at low baud rates and short runs (for example, 9600 bps and under 50 m), but is still recommended practice for reliability [Inference: the need depends on the cable length relative to the bit time and driver edge rate].

Some devices include a switchable internal termination resistor or DIP switch. Enable it only on the units at the ends of the bus.

With both ends terminated by 120 Ω, a driver sees about 60 Ω loaded by terminations alone, plus loading from receivers. This is why the standard specifies driver output with a 54 Ω test load.

#### Biasing (Fail-Safe Network)

When no driver is active (bus idle between messages), the differential voltage is undefined and noise can look like data. A **bias network** forces a known idle state (mark, $V_A-V_B<-200$ mV, or per the device's A/B convention):

- A **pull-up** resistor from B (non-inverting, +) to $V_{CC}$, and a **pull-down** resistor from A (inverting, −) to ground, both at one point on the bus, typically at the master or at one bus end.
- Typical values are in the range of 450 to 650 Ω on each leg when two 120 Ω terminations are present, yielding an idle differential voltage of at least 200 mV with margin.

Biasing resistor calculation. The idle differential voltage for a bus with two 120 Ω terminations (60 Ω combined) biased by $R_b$ from $V_{CC}=5$ V and $R_b$ to ground:

$$V_{diff}=V_{CC}\cdot\frac{R_{term}}{2R_b+R_{term}}$$

with $R_{term}=60\ \Omega$ and $R_b=560\ \Omega$:

$$V_{diff}=5\times\frac{60}{1120+60}=5\times0.0508=0.254\ \text{V}$$

This exceeds the 200 mV receiver threshold, but with little margin. Many designs use lower bias resistances (for example, 390 to 470 Ω) to achieve larger margin, at the cost of extra loading on the driver. Practical bias resistance is limited by the driver's ability to drive the bus with the biasing network connected [Inference: verify against transceiver datasheets].

Some modern transceivers have built-in **fail-safe** receivers (for example, thresholds shifted to −50 mV to −200 mV), which guarantee a high output when inputs are open or shorted, removing the need for external bias. Check the datasheet.

**Important:** Apply bias at **exactly one location** on the bus. Multiple bias networks in parallel reduce the effective resistance and overload the drivers.

#### Reference Conductor and Grounding

RS-485 receivers tolerate a common-mode voltage range of −7 V to +12 V relative to their local ground. Nodes powered from different supplies or distant ground points may exceed this range. Provide:

- A third conductor (**signal common / reference**) interconnecting the node commons, preferably through a small resistance (about 100 Ω) at each node to limit ground-loop currents, or
- **Galvanic isolation** at each node (isolated transceivers or isolated converters) so each node's common-mode range floats independently.

**Cable shield.** Connect the shield to protective earth at **one end only** (commonly at the master or the cabinet entry) to avoid ground loops. At very high frequencies, capacitive coupling at the other end is sometimes used [Inference: practice varies by site EMC policy and applicable standards].

#### Cable Selection

| Parameter | Guideline |
| --- | --- |
| Type | Shielded twisted pair (STP) with a characteristic impedance of about 120 Ω (for example, Belden 9841, Belden 3105A, or equivalents, or PROFIBUS cable with 150 Ω nominal) |
| Capacitance | Low (typically ≤ 16 pF/ft or ≤ 52 pF/m for long runs) |
| Gauge | 24 AWG (0.22 mm²) typical. Lower AWG (thicker) reduces DC resistance on long runs |
| Do not use | Unshielded flat telephone cable, Category cable in untwisted pairs, or mixed-impedance cables on one bus |
| Pair use | One pair for A/B data (half duplex) and a second conductor or pair for the reference, with the shield dedicated to shielding |

#### Maximum Length Versus Baud Rate (Typical, Conditions Vary)

| Baud Rate | Typical Maximum Length |
| --- | --- |
| 9.6 kbps | 1200 m (about 4000 ft) |
| 19.2 kbps | About 1200 m |
| 115.2 kbps | About 800 to 1000 m |
| 1 Mbps | About 100 to 120 m |
| 10 Mbps | About 10 to 12 m |

Real limits depend on cable, number of nodes, termination, and EMI. Derate for noisy environments.

#### Collision and Bus Contention

If two nodes enable their drivers at once, the result is a **bus collision**, which corrupts data and can stress drivers (the standard requires drivers to tolerate it through thermal shutdown or current limiting). Master/slave polling prevents contention by design. In multi-master or token-passing schemes (for example, PROFIBUS), a protocol-level mechanism avoids collisions.

---

### Comparison of RS-232, RS-422, and RS-485

| Attribute | RS-232 | RS-422 | RS-485 |
| --- | --- | --- | --- |
| Signaling | Single-ended | Differential | Differential |
| Mode | Full duplex | Full duplex (4-wire) | Half duplex (2-wire) or full duplex (4-wire) |
| Topology | Point-to-point | One driver, multiple receivers | Multi-point (multi-drop) |
| Drivers per line | 1 | 1 | Up to 32 UL (more with low-load devices) |
| Receivers per line | 1 | Up to 10 | Up to 32 UL (more with low-load devices) |
| Typical maximum distance | About 15 m (50 ft) | About 1200 m (4000 ft) | About 1200 m (4000 ft) |
| Maximum data rate | 20 kbps (standard), higher in practice | 10 Mbps | 10 Mbps |
| Driver output | ±5 to ±15 V | ≥ ±2 V differential | ≥ ±1.5 V differential |
| Receiver sensitivity | ±3 V | ±200 mV | ±200 mV |
| Common-mode range | Ground reference only, limited | −7 to +7 V | −7 to +12 V |
| Noise immunity | Low | High | High |
| Termination | None | 120 Ω at the far end | 120 Ω at both ends |
| Typical industrial use | Programming ports, scanners, scales, modems | Long point-to-point links, drives, encoders | Fieldbus (Modbus RTU, PROFIBUS DP, BACnet MS/TP), meters, drives |

---

### Isolation and Surge Protection

Industrial plants have ground potential differences, induced transients, and lightning surge exposure. Serial links that leave a cabinet benefit from protection.

| Protection | Purpose | Notes |
| --- | --- | --- |
| **Galvanic isolation (optocoupler, magnetic, capacitive)** | Breaks ground loops and protects ports from common-mode surges | Typically 1 to 5 kV isolation ratings. Provide isolated power to the bus side (isolated DC-DC converter) |
| **TVS diodes** | Clamp transients | Choose clamping voltage within the transceiver's absolute maximum |
| **Gas discharge tubes (GDT)** | Divert high-energy surges | Slower response. Often combined with TVS |
| **Series resistors / PTC fuses** | Limit fault current | Add small loading or delay |
| **Shield grounding** | Drain induced noise | Ground one end at a low-impedance earth |

Isolated RS-485 transceivers and converters are widely available, and are strongly recommended whenever nodes lie in separate buildings, on separate power systems, or are separated by long cable runs.

---

### Protocols Over Serial Links

The RS-232/422/485 standards carry any protocol. Common industrial choices include:

| Protocol | Typical Physical Layer | Notes |
| --- | --- | --- |
| **Modbus RTU** | RS-485 (also RS-232, RS-422) | Binary, CRC-16, master/slave, up to 247 slave addresses (1 to 247) |
| **Modbus ASCII** | RS-232/RS-485 | Human-readable hex ASCII, LRC checksum, slower and less efficient |
| **DF1** (Allen-Bradley) | RS-232 (full duplex), RS-485 (half duplex multidrop) | Point-to-point, master/slave, or Radio modem modes |
| **PROFIBUS DP** | RS-485 (EN 50170 / IEC 61158 Type 3) | 9.6 kbps to 12 Mbps, specific cable and connector, token passing with master/slave polling |
| **BACnet MS/TP** | RS-485 | Master-slave token passing for building automation |
| **DMX512** | RS-485 | Lighting and entertainment control |
| **CANopen (CAN physical layer)** | Not RS-485 | Listed only to distinguish: CAN is a different differential standard (ISO 11898) |
| **Custom ASCII protocols** | Any | Barcode readers, scales, printers, instrumentation |

#### Modbus RTU Framing (Serial)

Modbus RTU frames are separated by **silent intervals** of at least 3.5 character times.

| Field | Size | Notes |
| --- | --- | --- |
| Address | 1 byte | 1 to 247 for slaves. 0 is broadcast (no reply). 248 to 255 reserved |
| Function code | 1 byte | For example, 03 = read holding registers, 06 = write single register, 16 (0x10) = write multiple registers |
| Data | N bytes | Depends on function |
| CRC-16 | 2 bytes | Low byte first, polynomial 0xA001 (reflected 0x8005), initial value 0xFFFF |

Modbus RTU uses 11 bits per character: 1 start, 8 data, and then either parity plus 1 stop (even parity is the default) or no parity plus 2 stop bits.

**Timing at 9600 baud, 8E1 (11 bits per character).**

$$T_{char}=\frac{11}{9600}\approx1.146\ \text{ms}$$



$$T_{3.5}=3.5\times1.146\approx4.01\ \text{ms}$$

For baud rates above 19200, the specification fixes the interframe gap at **1.75 ms** (and the intercharacter limit at 750 µs) because strict 3.5-character timing would become impractically short for software [per the Modbus over Serial Line specification].

**Example: Complete Modbus RTU exchange.** Read 2 holding registers starting at address 0x0000 (register 40001) from slave 17:

Request (hex): `11 03 00 00 00 02 C6 9B`

| Byte(s) | Value | Meaning |
| --- | --- | --- |
| 1 | 0x11 | Slave address 17 |
| 2 | 0x03 | Function: read holding registers |
| 3 to 4 | 0x0000 | Starting address |
| 5 to 6 | 0x0002 | Quantity of registers |
| 7 to 8 | 0xC69B | CRC-16 (low byte 0xC6, high byte 0x9B) |

Response (hex): `11 03 04 00 0A 00 14 xx xx` where the byte count is 4, register 1 = 0x000A (10), register 2 = 0x0014 (20), and the final two bytes are the CRC-16 of the preceding bytes.

The expected CRC bytes depend on the exact frame contents, so verify with a CRC routine rather than assuming a value (see the code below). The request CRC bytes shown above are for illustration of byte order and should be validated against a calculator before use [Unverified: compute with the routine below].

**Example: Modbus RTU transaction time at 9600 8E1**

- Request: 8 bytes × 1.146 ms = 9.17 ms
- Silent interval before response (turnaround, device-dependent), for example 10 ms
- Response: 9 bytes × 1.146 ms = 10.3 ms
- Inter-frame gap before the next request: at least 4.01 ms

Total ≈ 33.5 ms per transaction. A master polling 10 slaves sequentially therefore needs roughly 335 ms per full cycle (plus any timeouts for slaves that do not respond). A response timeout is typically configured at 100 to 1000 ms.

#### CRC-16 (Modbus) Reference Implementation

```python
def modbus_crc16(data: bytes) -> int:
    crc = 0xFFFF
    for byte in data:
        crc ^= byte
        for _ in range(8):
            if crc & 0x0001:
                crc = (crc >> 1) ^ 0xA001
            else:
                crc >>= 1
    return crc & 0xFFFF

frame = bytes([0x11, 0x03, 0x00, 0x00, 0x00, 0x02])
crc = modbus_crc16(frame)
# Modbus RTU transmits CRC low byte first
print(frame.hex(" "), f"{crc & 0xFF:02X} {crc >> 8:02X}")
```

---

### Configuring a Serial Port

All devices on a link must agree on every setting below.

| Parameter | Typical Options | Notes |
| --- | --- | --- |
| Baud rate | 1200 to 115200 (or higher) | Slower rates improve noise tolerance and allow longer cables |
| Data bits | 7 or 8 | 8 for Modbus RTU |
| Parity | None, even, odd | Modbus RTU default is even |
| Stop bits | 1 or 2 | Modbus RTU uses 2 stop bits with no parity |
| Flow control | None, RTS/CTS, XON/XOFF | RS-232 only |
| Protocol / mode | Modbus RTU, DF1, ASCII, custom |  |
| Address | 1 to 247 (Modbus) | Unique on the bus |
| Timeout / retries | 100 ms to several seconds, 1 to 3 retries | Tune against response time |
| Interframe delay | 3.5 chars or per vendor setting | Some devices need a longer delay |

**Example: Linux serial port configuration and test**

```text
# Display and set parameters (9600 baud, 8 data bits, even parity, 1 stop bit, no flow control)
stty -F /dev/ttyUSB0 9600 cs8 parenb -parodd -cstopb -crtscts raw -echo

# Show the current configuration
stty -F /dev/ttyUSB0 -a

# Send a test string and watch received data
echo "TEST" > /dev/ttyUSB0
cat /dev/ttyUSB0
```

**Example: Python serial master for Modbus RTU (pyserial, minimal)**

```python
import serial
import time

def modbus_crc16(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc & 0xFFFF

def read_holding(ser: serial.Serial, slave: int, start: int, qty: int):
    pdu = bytes([slave, 0x03, start >> 8, start & 0xFF, qty >> 8, qty & 0xFF])
    crc = modbus_crc16(pdu)
    frame = pdu + bytes([crc & 0xFF, crc >> 8])

    ser.reset_input_buffer()
    ser.write(frame)
    ser.flush()                        # wait until the data has left the UART

    expected = 5 + 2 * qty             # addr + fn + count + data + 2 CRC bytes
    resp = ser.read(expected)
    if len(resp) < expected:
        raise TimeoutError(f"Short response: {len(resp)} of {expected} bytes")
    if modbus_crc16(resp[:-2]) != (resp[-2] | (resp[-1] << 8)):
        raise ValueError("CRC mismatch")
    if resp[1] & 0x80:
        raise RuntimeError(f"Modbus exception code {resp[2]:#04x}")
    return [(resp[3 + 2*i] << 8) | resp[4 + 2*i] for i in range(qty)]

with serial.Serial("/dev/ttyUSB0", baudrate=9600, bytesize=8,
                   parity=serial.PARITY_EVEN, stopbits=1, timeout=0.5) as ser:
    print(read_holding(ser, slave=17, start=0, qty=2))
```

A USB-to-RS-485 adapter with automatic direction control is assumed. Library behavior may vary by version and operating system.

**Output**

```text
[10, 20]
```

(Illustrative output. Actual values depend on the connected device.)

---

### PLC Implementation

#### Port Types on PLCs

| Option | Description |
| --- | --- |
| **Built-in serial port** | Many compact PLCs include one or two RS-232 or RS-485 ports |
| **Serial communication module / card** | Plug-in module (for example, RS-232/422/485 selectable) for modular PLCs |
| **Serial gateway / protocol converter** | A device that converts serial to Ethernet (Modbus RTU to Modbus TCP), allowing a PLC with only Ethernet to reach serial devices |
| **Device server** | Serial-to-Ethernet adapter that tunnels raw serial over TCP or UDP |

#### Common Configuration Steps

1. Identify the physical layer of the port (RS-232, RS-422, RS-485) and any DIP switches or jumpers that select termination, biasing, or mode (two-wire versus four-wire).
2. Set the serial parameters (baud, data bits, parity, stop bits) to match the target device.
3. Select the protocol (Modbus RTU master, Modbus RTU slave, ASCII, custom/freeport).
4. Configure master parameters: response timeout, number of retries, interframe delay, and polling list. For a slave, set its address.
5. Map data addresses (Modbus registers) to PLC memory.
6. Download, then monitor communication status bits and counters.

#### Vendor Terminology (Illustrative, Verify Against Current Manuals)

| Vendor / Family | Serial Capabilities |
| --- | --- |
| Siemens S7-1200 / S7-1500 | CM 1241 (RS-232/RS-422/RS-485) and CB 1241 RS-485 modules. Instructions such as `Modbus_Comm_Load`, `Modbus_Master`, `Modbus_Slave`, and `Send_P2P`/`Receive_P2P` for point-to-point |
| Rockwell Logix | Serial port on some controllers. DF1 and ASCII configuration. Instructions such as `MSG` for DF1 or Modbus-over-serial through supported modules, and `ARD`/`AWT` for ASCII |
| Schneider Modicon (M221, M241, M340) | Serial line ports configurable as Modbus RTU master or slave, or ASCII. Instructions such as `READ_VAR`, `WRITE_VAR` |
| Mitsubishi MELSEC | Built-in RS-232/RS-485 ports and modules. MC protocol, Modbus RTU, non-procedural protocols |
| Omron | Serial communications units and ports. Protocol macros, Modbus-RTU easy master |
| CODESYS-based controllers | Modbus RTU through serial libraries and device tree configuration |

[Unverified: module names, instruction names, and features vary by model and firmware version.]

#### Pattern: Modbus RTU Polling State Machine in Structured Text

A vendor-neutral state machine that polls multiple slaves in turn, handles timeouts, and tracks communication health. The function block `FB_ModbusReadRegs` stands for the vendor's Modbus master read function, with the interface assumed below. Replace it with the actual instruction.

```iecst
TYPE ST_SlaveStatus :
STRUCT
    xOnline        : BOOL;
    udiOkCount     : UDINT;
    udiErrCount    : UDINT;
    uiConsecErrors : UINT;
END_STRUCT
END_TYPE

PROGRAM PRG_SerialPoll
VAR CONSTANT
    NUM_SLAVES   : INT  := 3;
    MAX_ERRORS   : UINT := 3;               // consecutive errors before offline
    RETRY_DELAY  : TIME := T#2S;            // back-off for offline slaves
END_VAR
VAR
    aSlaveAddr   : ARRAY[1..3] OF USINT := [11, 12, 13];
    aData        : ARRAY[1..3] OF ARRAY[0..1] OF UINT;
    aStatus      : ARRAY[1..3] OF ST_SlaveStatus;
    aOfflineTmr  : ARRAY[1..3] OF TON;

    iIdx         : INT := 1;
    iState       : INT := 0;                // 0 = select, 1 = start, 2 = wait
    xExecute     : BOOL;
    fbRead       : FB_ModbusReadRegs;       // vendor-specific block (assumed interface)
END_VAR

CASE iState OF
    0:  // select the next slave that is online or ready for a retry
        aOfflineTmr[iIdx](IN := NOT aStatus[iIdx].xOnline, PT := RETRY_DELAY);
        IF aStatus[iIdx].xOnline OR aOfflineTmr[iIdx].Q THEN
            aOfflineTmr[iIdx](IN := FALSE);
            iState := 1;
        ELSE
            iIdx := iIdx MOD NUM_SLAVES + 1;
        END_IF;

    1:  // start the read of two holding registers from address 0
        fbRead(xExecute := TRUE, usiSlave := aSlaveAddr[iIdx],
               uiStartAddr := 0, uiQuantity := 2, tTimeout := T#500MS);
        iState := 2;

    2:  // wait for completion
        fbRead(xExecute := TRUE);
        IF fbRead.xDone THEN
            aData[iIdx][0] := fbRead.auiData[0];
            aData[iIdx][1] := fbRead.auiData[1];
            aStatus[iIdx].xOnline := TRUE;
            aStatus[iIdx].uiConsecErrors := 0;
            aStatus[iIdx].udiOkCount := aStatus[iIdx].udiOkCount + 1;
            fbRead(xExecute := FALSE);
            iIdx := iIdx MOD NUM_SLAVES + 1;
            iState := 0;
        ELSIF fbRead.xError THEN
            aStatus[iIdx].udiErrCount := aStatus[iIdx].udiErrCount + 1;
            aStatus[iIdx].uiConsecErrors := aStatus[iIdx].uiConsecErrors + 1;
            IF aStatus[iIdx].uiConsecErrors >= MAX_ERRORS THEN
                aStatus[iIdx].xOnline := FALSE;
            END_IF;
            fbRead(xExecute := FALSE);
            iIdx := iIdx MOD NUM_SLAVES + 1;
            iState := 0;
        END_IF;
END_CASE;
```

**Programming guidelines for serial communication:**

1. Poll one slave at a time on a shared bus, and never start a new request before the previous one completes or times out.
2. Skip or back off for offline slaves so that one dead device does not consume timeouts on every cycle.
3. Mark data from an offline device as **stale or invalid**, and do not let control logic keep using the last value silently.
4. Keep communication in a background task or asynchronous function block so the control scan time is not affected by slow serial transactions.
5. Expose counters (successful, errors, timeouts, CRC errors) for diagnostics.
6. Make timeouts and retry counts configurable parameters.

#### Ladder Logic Pattern: Communication Watchdog

```text
         Comm Alive Pulse        TON (Preset T#5S)
|----[ ]----------------|-------[/]--------------( Comm_Timeout )
```

A device-side "heartbeat" register is incremented by the remote device and read by the PLC. When the value stops changing for the preset time, the timer completes and `Comm_Timeout` is set, enabling a safe state or alarm.

#### Throughput Planning

The scan-to-scan update time for a polled network is:

$$T_{cycle}=\sum_{i=1}^{N}\left(T_{req,i}+T_{turn,i}+T_{resp,i}+T_{gap}\right)$$

where $T_{req}$ and $T_{resp}$ are the frame transmission times, $T_{turn}$ is the slave's turnaround (processing) time, and $T_{gap}$ is the interframe delay. With timeouts for failed slaves, the worst case increases to:

$$T_{cycle,worst}=T_{cycle}+N_{fail}\cdot T_{timeout}\cdot(1+N_{retry})$$

**Example: Worst-case polling cycle.** With 10 slaves each taking 33.5 ms, and 2 slaves failing with a 500 ms timeout and 2 retries: $T_{cycle,worst}=335+2\times500\times3=3335$ ms. This shows why a few missing devices can degrade a whole serial network. Reduce timeouts and retries, or skip offline devices.

---

### Serial Wiring Quick Reference

#### RS-232 Three-Wire

```text
PLC (DTE)               Device
TxD  ───────────────►  RxD
RxD  ◄───────────────  TxD
GND  ────────────────  GND
```

(Assuming the device is also a DTE-type device; use a null-modem crossover as shown. For DCE-type devices use a straight-through connection.)

#### RS-485 Two-Wire Half Duplex Daisy Chain

```text
Master            Slave 1           Slave 2           Slave N
A(−/D−) ───────── A ─────────────── A ─────────────── A
B(+/D+) ───────── B ─────────────── B ─────────────── B
COM     ───────── COM ───────────── COM ───────────── COM
|                                                      |
 [120Ω across A-B]                          [120Ω across A-B]
 (bias network at master, one place only)
```

#### RS-485 Four-Wire (Full Duplex Master/Slave)

```text
Master TX+  ───────► all slaves RX+
Master TX−  ───────► all slaves RX−
Master RX+  ◄─────── all slaves TX+
Master RX−  ◄─────── all slaves TX−
```

A and B naming varies by vendor. If the network does not work and everything else is verified, **swap A and B at one device** and retest, because mislabeled polarity is common.

---

### Diagnostics and Testing

#### Instruments

| Tool | Use |
| --- | --- |
| **Multimeter** | Measure idle differential voltage (RS-485 idle should show a defined offset of at least 200 mV), supply, and continuity. Verify polarity, terminations (power off: about 60 Ω across A–B with two 120 Ω terminators), and shorts |
| **Oscilloscope** | Check signal amplitude, edge shape, reflections, ringing, and bus contention. A differential probe or two channels with math is preferred |
| **Serial protocol analyzer / USB sniffer** | Capture traffic with timestamps and decode Modbus RTU, flagging CRC errors and gaps |
| **Breakout box / LED monitors** | Show RS-232 line activity (TxD, RxD, control lines) |
| **Loopback plug** | Tie TxD to RxD (and RTS to CTS) to test a port independently of the device |
| **Software terminal / Modbus tester** | Send test frames with tools such as PuTTY, `minicom`, or a Modbus master simulator |

#### RS-485 Measurements to Expect

| Measurement | Expected |
| --- | --- |
| Bus idle differential voltage (A relative to B), biased | Per device convention, at least 200 mV |
| Bus resistance, power off, with two 120 Ω terminators | About 60 Ω between A and B |
| Bus resistance, power off, with only one terminator | About 120 Ω |
| Driver active differential amplitude | At least 1.5 V into a 54 Ω load (often 2 to 5 V) |

A reading of about 120 Ω with two terminators correctly fitted suggests one is missing or a conductor is open. A reading of about 40 Ω suggests three terminators.

**Example: Loopback test of an RS-232 port**

```text
1. Disconnect the external cable.
2. Fit a plug connecting pin 2 (RxD) to pin 3 (TxD), and pin 7 to pin 8 (RTS to CTS).
3. Open a terminal at the configured baud rate and type characters.
4. Every typed character should echo back. If not, the port or its configuration is faulty.
```

For RS-485 half duplex, a basic loopback uses an adapter whose receiver is enabled during transmission (echo), or two converters connected A-to-A and B-to-B.

#### PLC-Level Diagnostics

Most platforms expose status bits, error codes, and counters:

- Message sent, received, and error counters
- Timeout and CRC error counts
- Exception codes returned by Modbus slaves (01 illegal function, 02 illegal data address, 03 illegal data value, 04 slave device failure, 06 slave busy)
- Port status (enabled, receiving, transmitting)

Log these counters over time. Growing CRC or framing error counts indicate noise, termination, or grounding problems even when communication appears to work.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| No communication at all | Wrong cable type, missing ground, wrong port, or the device is unpowered | Verify the physical layer, pinout, and power. Loopback-test the port |
| Garbage or random characters | Baud rate, data bits, or parity mismatch | Match all serial parameters on both ends |
| Framing errors | Baud or stop-bit mismatch, or noise | Check settings. Review cabling and grounding |
| Parity errors | Parity mismatch or noise | Match parity. Inspect shielding and routing |
| Works at low baud rates but fails at high rates | Missing termination, long stubs, poor cable, or excessive length | Add termination at both ends. Shorten stubs. Use proper twisted pair |
| Works with a few devices but fails when more are added | Exceeding unit load limit, loose branch connections, or reflections | Calculate unit loads. Use repeaters. Fix the topology |
| Intermittent CRC errors | Electrical noise, ground loop, poor shield connection, or marginal biasing | Route away from power and VFD cables. Ground the shield at one end. Add isolation and biasing |
| First bytes of the response are lost | Driver turnaround too slow or too fast, or the converter's automatic direction is not releasing | Adjust RTS delays or the converter. Verify the half-duplex direction control |
| Response is truncated or the request is incomplete | Master releases the driver before the last bit has left the UART | Use the transmit-complete flag, not the buffer-empty flag, to disable the driver |
| Master receives its own transmitted frame | Receiver enabled during transmit (echo) in half duplex | Disable the receiver while transmitting or discard the echo |
| One device not responding | Duplicate address, wrong address, wrong polarity, or a damaged transceiver | Check address uniqueness and A/B polarity. Test with that device alone on the bus |
| Whole network down after one device powers off or is faulty | A shorted transceiver, a node loading the bus, or an unpowered node with a leaky input | Isolate by disconnecting nodes one at a time. Use isolated or fail-safe-tolerant transceivers |
| Bus idle level unstable, spurious characters between frames | No biasing, or multiple conflicting bias networks | Apply bias at a single point. Use fail-safe receivers |
| Damage to ports after a lightning event or equipment installation | Ground potential differences or surges | Add isolation, TVS protection, and proper earthing |
| Slave responds with exception code 02 | Wrong register address or an off-by-one error (0-based versus 1-based) | Confirm the vendor's address base. Some documents list 40001 as register 0 |
| Intermittent timeouts with many slaves | Slow slave response or short master timeout | Increase the timeout. Reduce polled data. Increase baud rate if cable permits |
| Slow update of data | Sequential polling with large timeouts for offline devices | Back off offline slaves. Use block reads. Raise the baud rate |

**Systematic procedure:**

1. Confirm both ends use the same electrical standard and compatible cable.
2. Match baud rate, data bits, parity, and stop bits.
3. Verify addresses and protocol mode (RTU versus ASCII, master versus slave).
4. Check polarity (A/B) and wiring continuity with the power off.
5. Check termination and biasing with a multimeter.
6. Isolate the problem by testing one slave at a time, shortening the cable, and lowering the baud rate.
7. Use a protocol analyzer or oscilloscope to inspect the actual signals.
8. Re-introduce nodes and distance gradually.

---

### Design Best Practices

1. **Choose the right standard.** RS-232 for short point-to-point links, RS-422 for long point-to-point or one-to-many, RS-485 for multi-drop.
2. **Prefer RS-485 (or RS-422) over RS-232** for anything leaving the cabinet, because of noise margin.
3. **Use a linear daisy-chain** with terminations only at the two ends. Avoid stars.
4. **Specify proper cable:** shielded twisted pair with about 120 Ω impedance and low capacitance.
5. **Bias the bus at a single point,** or use fail-safe transceivers.
6. **Provide a common reference or galvanic isolation** to keep common-mode voltage within range.
7. **Ground the shield at one end** unless the site's EMC design says otherwise.
8. **Protect against transients** with TVS, GDT, and isolation in exposed installations.
9. **Segregate serial cables** from power, VFD output, and other noisy conductors, and cross them at right angles where unavoidable.
10. **Select baud rate for the distance and noise environment.** Use the lowest rate that meets the update-time requirement.
11. **Document addresses, polarities, and settings** for every device, and label the A/B conductors.
12. **Plan for future growth:** leave unit-load headroom and consider repeaters, or splitting into segments or migrating to Ethernet-based protocols (Modbus TCP, EtherNet/IP, PROFINET) where practical.
13. **Monitor diagnostics** (error counters, timeouts) and alarm on degradation.

---

### Migration to Ethernet

Many plants run serial networks for legacy devices alongside Ethernet. Common migration paths:

| Approach | Description |
| --- | --- |
| **Serial-to-Ethernet gateway** | Converts Modbus RTU to Modbus TCP, so the PLC polls over Ethernet and the gateway polls serial slaves locally |
| **Device server (raw tunneling)** | Carries the serial byte stream over TCP or UDP. The PLC or software treats it as a virtual COM port |
| **Replace devices with Ethernet-capable versions** | Gains speed, diagnostics, and simpler topology |
| **Protocol converters (for example, PROFIBUS to PROFINET)** | Bridge fieldbus segments to Ethernet |

Gateways add latency and a single point of failure, so size poll rates, configure timeouts, and secure the gateway (change default credentials, restrict access, and segment the network) because serial protocols have no inherent authentication or encryption.

---

### Security Considerations

- Serial protocols (Modbus RTU, DF1, ASCII) have **no authentication or encryption**. Any device on the bus can read and write data.
- Physical access to the cable or a port is access to the bus. Protect cabinets, junction boxes, and unused ports.
- Serial-to-Ethernet gateways expose serial devices to IP networks and should be placed in a controlled zone behind a firewall, with unneeded services disabled and firmware kept current.
- Use write-protection and address-range restrictions on devices that support them, and review which function codes are accepted.
- Under IEC 62443 thinking, treat a serial bus as part of the zone containing its devices, and treat every gateway as a conduit to be firewalled and monitored.

---

**Key Points**

- RS-232 is single-ended, short, and point-to-point. RS-422 and RS-485 are differential, long, and noise-resistant, and RS-485 supports multi-drop with 32 unit loads (more with low-load devices).
- Match baud rate, data bits, parity, and stop bits on both ends. Eight data bits, even parity, one stop bit (8E1) or 8N2 are the Modbus RTU conventions.
- RS-485 needs a daisy-chain topology, 120 Ω termination at both ends only, bias at one point, a common reference or isolation, and shielded twisted-pair cable.
- Modbus RTU frames are delimited by 3.5-character silent times (fixed 1.75 ms above 19200 baud) and protected by CRC-16.
- Polling time grows with the number of devices and with timeouts, so design polling lists and back-off for offline slaves.
- Diagnose with a multimeter (idle voltage, terminations), an oscilloscope, a protocol analyzer, and PLC error counters.
- Serial links carry no built-in security, so isolate, restrict physical access, and secure any gateways.

**Conclusion**

RS-232, RS-422, and RS-485 remain central to industrial automation because they are simple, inexpensive, and well supported by PLCs, drives, meters, and instruments. Reliable serial networks come from selecting the right electrical standard for the topology and distance, matching communication parameters exactly, building the wiring correctly (topology, termination, biasing, grounding, isolation), and implementing the PLC-side polling with timeouts, retries, and health monitoring. Mastering these fundamentals also makes it easier to integrate legacy serial devices into modern Ethernet-based systems.

**Related Topics**

- Modbus RTU and Modbus ASCII protocol details (function codes, exceptions, register mapping)
- PROFIBUS DP physical layer, cabling, and diagnostics
- DF1 and other vendor serial protocols
- Serial-to-Ethernet gateways and device servers
- RS-485 repeaters, hubs, and fiber converters
- Galvanic isolation and surge protection design
- Cable shielding, grounding, and EMC practices for industrial networks
- Modbus TCP and migration from serial to Ethernet
- CRC and LRC error-detection algorithms
- Serial diagnostics with oscilloscopes and protocol analyzers
- Multi-drop addressing, token passing, and bus arbitration schemes
- IO-Link and other point-to-point sensor communication

**Next Steps**

- Build a lab RS-485 network with two or more Modbus RTU slaves, measure idle voltage and termination resistance, and observe the effect of removing termination and bias at higher baud rates.
- Capture Modbus RTU traffic with a protocol analyzer and verify the interframe gaps, the CRC bytes, and the response times against the calculations in this reference.
- Implement the polling state machine on a PLC or software controller and test behavior when slaves are disconnected, addresses are duplicated, and timeouts are tuned.
- Design a serial-to-Ethernet gateway architecture for a legacy serial device group, including addressing, polling rates, network segmentation, and monitoring.