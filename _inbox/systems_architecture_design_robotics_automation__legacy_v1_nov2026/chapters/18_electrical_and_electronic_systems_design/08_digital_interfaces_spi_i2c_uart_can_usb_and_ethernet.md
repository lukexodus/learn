## Digital Interfaces: SPI, I2C, UART, CAN, USB and Ethernet


### Purpose and Scope

A robot is a network of electronic nodes: sensors, motor drives, controllers, cameras, radios and human-interface devices. **Digital interfaces** are the wires and protocols that move data between those nodes. No single interface fits every link. Interfaces differ in speed, distance, node count, determinism, noise tolerance, wiring cost and software complexity, and selecting them is a system-architecture decision.

| Interface | Class | Typical role in a robot |
| --- | --- | --- |
| **SPI** | Synchronous, on-board, controller to peripheral | ADCs, encoders, IMUs, gate-driver configuration, flash memory, displays |
| **I2C** | Synchronous, on-board, multi-drop, addressed | Temperature sensors, IO expanders, power monitors, EEPROMs, slow IMUs |
| **UART** | Asynchronous point-to-point (multi-drop with RS-485) | Debug console, GNSS and radio modules, smart actuators, Modbus RTU |
| **CAN / CAN FD** | Differential multi-master bus | Joint controllers, battery management, drives (CANopen), distributed sensors |
| **USB** | Host-centric tiered star | Cameras, LiDAR, service ports, storage, USB-serial adapters |
| **Ethernet** | Switched packet network | Backbone, real-time fieldbus (EtherCAT, PROFINET), sensors, cloud and ROS 2 traffic |

**Key Points**

- Interface choice follows from the **link requirement**: bandwidth, latency and jitter, distance, node count, electrical environment, safety integrity and cost.
- **Protocol** (framing, addressing, arbitration, error handling) and **physical layer** (voltage levels, termination, cabling) are separate design layers. Many failures in robots are physical-layer failures that look like protocol bugs.
- SPI, I2C and UART have **little or no built-in error protection**, so critical links need CRCs, timeouts and plausibility checks added at the application layer. CAN, USB and Ethernet include CRC-based detection in hardware.
- The fastest interface is not automatically the best. A 1 kHz joint-control loop needs bounded **latency** and **jitter** more than raw throughput.

---

### Physical-Layer Foundations

#### Signaling Styles

**Single-ended signaling** carries information as a voltage on one wire relative to a common ground. It is simple and cheap but sensitive to ground offsets and common-mode noise, so it suits short on-board links (SPI, I2C, TTL-level UART).

**Differential signaling** carries information as the voltage *difference* between two wires that are twisted together. Noise that couples equally onto both wires (common-mode noise) cancels at the receiver. It suits cables and noisy environments (CAN, RS-485, USB, Ethernet).

**Open-drain (open-collector) signaling** lets a driver only pull a line low, while a pull-up resistor returns it high. Several drivers can share a line safely (wired-AND). I2C and the CAN dominant/recessive scheme rely on this idea.

#### Transmission-Line Behavior

A trace or cable behaves as a transmission line when its propagation delay is significant compared with the signal's edge time. A common rule of thumb treats a line as electrically long when

$$l_{crit}\approx\frac{v\,t_r}{6}$$

where $v\approx15\ \text{cm/ns}$ on FR-4 and $t_r$ is the 10–90% rise time.

**Example**

A 10 MHz SPI clock with 2 ns edges gives $l_{crit}\approx 15\times2/6=5\ \text{cm}$. A 20 cm clock trace is therefore electrically long, and a series termination resistor (commonly 22 to 47 Ω, placed at the driver) limits ringing and overshoot. The figure is a rule of thumb, so verify by measurement [Inference: the exact threshold depends on the acceptable overshoot].

**Termination** matches the load to the line's characteristic impedance $Z_0$ to suppress reflections. Differential buses use parallel termination across the pair at the ends of the line (120 Ω for CAN and RS-485, 100 Ω differential for Ethernet, 90 Ω differential for USB).

#### Logic Levels and Translation

| Situation | Approach |
| --- | --- |
| Two devices at different logic voltages (1.8 V, 3.3 V, 5 V) | Level translator, or a device with input thresholds tolerant of the driver's voltage |
| Bidirectional open-drain (I2C) | Open-drain-aware translator or a pass-gate (FET) translator |
| Unidirectional push-pull (SPI, UART) | Directional buffer or translator |
| Input tolerance | Check the datasheet's absolute maximum input rating. A 5 V signal can damage a pin limited to VDD + 0.3 V |

#### Galvanic Isolation Refresher

**Galvanic isolation** blocks the conductive path between two circuits using a transformer, capacitive or optical barrier, while still passing information. It breaks ground loops and protects logic from hazardous or noisy potentials. The **common-mode transient immunity (CMTI)** of an isolator is the maximum $dV/dt$ across the barrier it tolerates without an error. Every isolator adds propagation delay, which reduces the maximum clock rate of synchronous interfaces such as SPI.

---

### SPI

#### Overview

The **Serial Peripheral Interface (SPI)** is a synchronous, full-duplex, controller-to-peripheral interface. It has no formal standard document, but it is universally implemented. Modern terminology uses *controller* and *peripheral*, with signals named COPI and CIPO in place of the older MOSI and MISO.

| Signal | Direction | Function |
| --- | --- | --- |
| **SCLK** | Controller to peripheral | Clock generated by the controller |
| **MOSI / COPI** | Controller to peripheral | Data out of the controller |
| **MISO / CIPO** | Peripheral to controller | Data into the controller (tri-state when the peripheral is not selected) |
| **CS / SS** (active low) | Controller to peripheral | Selects one peripheral and frames a transaction |

Data shifts out and in simultaneously, one bit per clock. A transaction moves the same number of bits in both directions, even if one direction is meaningless (a "dummy" transfer).

#### Clock Modes

Two settings define the clock relationship. **CPOL** is the clock's idle level, and **CPHA** selects whether data is sampled on the first or second clock edge of each bit.

| Mode | CPOL | CPHA | Idle clock | Data sampled on | Data changes on |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | Low | Rising edge | Falling edge |
| 1 | 0 | 1 | Low | Falling edge | Rising edge |
| 2 | 1 | 0 | High | Falling edge | Rising edge |
| 3 | 1 | 1 | High | Rising edge | Falling edge |

The controller must use the mode each peripheral specifies. Peripherals on one bus with different modes need per-transaction mode reconfiguration.

#### Topologies

| Topology | Description | Trade-off |
| --- | --- | --- |
| **Independent chip selects** | Shared SCLK, MOSI and MISO, one CS per peripheral | Simple and fast, one GPIO per peripheral |
| **Daisy chain** | The MISO of one device feeds the MOSI of the next, one shared CS | Few pins, but every transaction shifts through all devices and latency grows with chain length |
| **Multi-lane (Dual, Quad, Octal SPI)** | Two, four or eight data lines | Higher throughput, used heavily for flash memory |
| **SPI over differential pairs** | LVDS or RS-422 drivers carry SPI-style signals | Longer distance and better noise immunity, needs driver ICs |

Serial encoder protocols such as SSI and BiSS-C behave like SPI variants carried over RS-422 differential pairs, which makes them common for robot joint encoders.

#### Timing Budget

In mode 0, the peripheral updates MISO on the falling edge and the controller samples on the next rising edge, so the available time is half a clock period. The clock travels to the peripheral, the peripheral's clock-to-output delay elapses, and the data returns:

$$\frac{T_{SCLK}}{2}\ \ge\ t_{co}+t_{su}+2\,t_{pd}+t_{iso}$$

where $t_{co}$ is the peripheral's clock-to-output delay, $t_{su}$ is the controller's input setup time, $t_{pd}$ is the one-way wiring delay and $t_{iso}$ is the round-trip isolator delay (forward on SCLK plus return on MISO).

**Example**

Take $t_{co}=15\ \text{ns}$, $t_{su}=5\ \text{ns}$ and $t_{pd}=1\ \text{ns}$ (a short trace). Without an isolator, $T/2\ge22\ \text{ns}$, which gives $f_{max}\le22.7\ \text{MHz}$. With a digital isolator that adds 10 ns each way ($t_{iso}=20\ \text{ns}$), $T/2\ge42\ \text{ns}$, which gives $f_{max}\le11.9\ \text{MHz}$. The isolator halves the usable clock. Some controllers offer a sampling-delay or "MISO capture on a later edge" option to recover speed.

**Transaction time.** Reading a 16-bit sample at 10 MHz takes $16/10\ \text{MHz}=1.6\ \mu\text{s}$ of clock time, plus CS setup and hold and any controller-software overhead. Hardware peripherals with DMA keep timing deterministic. Software bit-banging does not.

#### Design Practices

- Keep SCLK traces short, route them away from analog inputs, and consider a series termination resistor at the driver.
- Peripherals that do not tri-state MISO when deselected corrupt a shared bus, so buffer them or give them a separate bus.
- Drive CS high between transactions for devices that require it to reset their shift register.
- Add an **application-layer CRC** or a counter for critical data, since SPI has no acknowledgment, no error detection and no flow control.
- Verify the mode (CPOL and CPHA), bit order (MSB or LSB first) and word size against each device's datasheet.
- For high-speed SPI (above roughly 20 MHz), check edge rates, trace lengths and the peripheral's rated maximum clock.

**Key Points**

- SPI is the go-to interface for **fast, low-latency, on-board** peripherals.
- Its weaknesses are pin count growth (one CS per device), no addressing, no error detection and a short reach without differential drivers.

---

### I2C

#### Overview

**I2C (Inter-Integrated Circuit)** is a two-wire, multi-drop, addressed, half-duplex bus. It uses **SDA** (data) and **SCL** (clock), both open-drain with pull-up resistors. Terminology uses *controller* and *target*. The bus is a wired-AND: any device pulling a line low wins.

#### Transaction Structure

- **START**: SDA falls while SCL is high.
- **STOP**: SDA rises while SCL is high.
- Data changes only while SCL is low and is stable while SCL is high.
- Every byte is followed by a 9th clock in which the receiver pulls SDA low (**ACK**) or leaves it high (**NACK**).
- The first byte after START is the 7-bit target address plus a read/write bit. Of the 128 possible 7-bit addresses, 112 are normally usable (0x08 to 0x77), because addresses 0x00 to 0x07 and 0x78 to 0x7F are reserved (general call, 10-bit addressing, high-speed master codes and others).
- A **repeated START** changes direction without releasing the bus. Register reads use it: write the register address, repeated START, then read.
- **Clock stretching** lets a target hold SCL low to delay the controller. Some controllers do not support it.
- **Arbitration** lets several controllers share the bus. A controller that sends a 1 but sees a 0 has lost and stops transmitting.

```mermaid
sequenceDiagram
    participant C as Controller
    participant T as Target at 0x68
    C->>T: START, address 0x68 with W bit
    T-->>C: ACK
    C->>T: Register address 0x3B
    T-->>C: ACK
    C->>T: Repeated START, address 0x68 with R bit
    T-->>C: ACK
    T->>C: Data byte 1
    C-->>T: ACK
    T->>C: Data byte 2
    C-->>T: NACK on last byte
    C->>T: STOP
```

#### Speed Modes

| Mode | Bit rate | Max rise time | Max bus capacitance | Notes |
| --- | --- | --- | --- | --- |
| Standard-mode | 100 kbit/s | 1000 ns | 400 pF | 3 mA sink current |
| Fast-mode | 400 kbit/s | 300 ns | 400 pF | 3 mA sink current |
| Fast-mode Plus | 1 Mbit/s | 120 ns | 550 pF | 20 mA sink current |
| High-speed mode | 3.4 Mbit/s | Active pull-up on SCL | 100 pF (or 400 pF) | Needs special controller and master code |
| Ultra Fast-mode | 5 Mbit/s | Push-pull | Short | Unidirectional, no ACK |

Values follow the I2C-bus specification (UM10204). Confirm against the current revision for a compliance-critical design.

#### Pull-up Resistor Sizing

The pull-up resistor and the bus capacitance $C_b$ form an RC network. The rise time between 30% and 70% of VDD is approximately $0.8473\,R_pC_b$, so

$$R_{p,max}=\frac{t_r}{0.8473\,C_b},\qquad R_{p,min}=\frac{V_{DD}-V_{OL,max}}{I_{OL}}$$

with $V_{OL,max}=0.4\ \text{V}$ and $I_{OL}$ the allowed sink current (3 mA for Standard and Fast modes).

**Example**

Fast-mode (400 kHz), $V_{DD}=3.3\ \text{V}$, $C_b=200\ \text{pF}$, $t_r=300\ \text{ns}$:

$$R_{p,max}=\frac{300\times10^{-9}}{0.8473\times200\times10^{-12}}\approx1.77\ \text{k}\Omega,\qquad R_{p,min}=\frac{3.3-0.4}{3\times10^{-3}}\approx0.97\ \text{k}\Omega$$

A value between 1.0 and 1.77 kΩ works, and 1.2 to 1.5 kΩ is a typical choice. Lower values give faster edges but increase current and static power (here about $3.3\ \text{V}/1.2\ \text{k}\Omega\approx2.75\ \text{mA}$ while a line is held low).

**Example (Transfer Time)**

Reading 6 bytes from an IMU at 400 kHz costs roughly 9 bit-times for the address byte, 9 for the register byte, 9 for the address byte again, and 54 for six data bytes, which is 81 bit-times. START, repeated START and STOP conditions add roughly 3 more, giving about 84 bit-times, or about $84/400\ \text{kHz}=210\ \mu\text{s}$. A 1 kHz loop that reads several I2C sensors can therefore consume a large share of its 1 ms period.

#### Practical Issues

| Issue | Cause | Remedy |
| --- | --- | --- |
| **Bus stuck low** | A target was reset mid-byte and is still driving SDA low | Toggle SCL up to 9 times until SDA releases, then issue a STOP, and add a bus-recovery routine to firmware |
| **Address conflict** | Two devices share a fixed address | Use an address-select pin, an I2C multiplexer or a second bus |
| **Capacitance limit exceeded** | Too many devices or long wiring | Use a buffer or repeater, lower the speed, or split the bus |
| **Slow edges at high speed** | Pull-up too large for the capacitance | Reduce $R_p$ within the sink-current limit |
| **Noise on long runs** | Single-ended open-drain lines are poor cable drivers | Keep I2C on-board, or use a differential I2C extender over cable |
| **Clock-stretching hangs** | A target stretches indefinitely | Implement a timeout in the controller |
| **Voltage mismatch** | Targets at different supply voltages | Use an I2C-rated level translator |

**Variants.** **SMBus** is a stricter I2C subset with timeouts, optional packet-error checking (an 8-bit CRC) and defined alert signaling, used widely for power and battery management (PMBus builds on it). **I3C** (MIPI) is a newer, faster, backward-compatible-in-part successor with dynamic addressing and in-band interrupts. [Inference: mixed I2C and I3C buses have electrical constraints, so check the device datasheets.]

**Key Points**

- I2C trades speed for **pin economy and addressing**. It is the natural choice for a handful of slow sensors on one board.
- It is a poor choice for long cables, high noise, or hard real-time control loops.

---

### UART

#### Overview

A **UART (Universal Asynchronous Receiver/Transmitter)** sends bytes serially without a shared clock. Both ends agree in advance on the **baud rate** (symbols per second), and the receiver recovers timing from each frame's start bit. A basic link uses TX, RX and a common ground, optionally with RTS and CTS for flow control.

#### Frame Format

The line idles high. A typical frame contains:

1. A **start bit** (low).
2. 5 to 9 **data bits**, least significant bit first (8 is the norm).
3. An optional **parity bit** (even, odd, mark or space).
4. One or two **stop bits** (high).

The notation **8N1** means 8 data bits, no parity, 1 stop bit: a 10-bit frame carrying 8 data bits, so 80% efficiency.

**Example**

At 115200 baud with 8N1, the byte rate is $115200/10=11{,}520\ \text{bytes/s}$ and one byte takes $86.8\ \mu\text{s}$.

#### Receiver Timing and Baud Error

The receiver oversamples the line, commonly at 16 times the baud rate, and samples each bit near its middle. After detecting the start edge, the stop bit of an 8N1 frame is sampled at about 9.5 bit times. The accumulated timing error between transmitter and receiver must stay below half a bit time at that point:

$$\frac{\Delta f}{f}<\frac{0.5}{9.5}\approx5.3\%$$

This is a theoretical ceiling for the combined mismatch. A design target of about 2% or less (combined) leaves margin for edge distortion and sampling uncertainty [Inference: practical margin depends on the receiver's sampling method].

**Example (Baud-Rate Generation)**

A UART with a 16 MHz clock and 16× oversampling needs a divisor of $16{,}000{,}000/(16\times115200)=8.68$. With an integer divisor of 9, the real baud rate is $16{,}000{,}000/(16\times9)=111{,}111$, an error of $-3.55\%$. A peripheral with a fractional divisor (1/16 steps) uses $8.6875$ and produces $115{,}108$ baud, an error of $-0.08\%$. Choose clock frequencies and baud rates together, and prefer fractional baud generators or crystal frequencies such as 7.3728 MHz and 11.0592 MHz that divide evenly.

#### Error Detection and Flow Control

| Mechanism | Function |
| --- | --- |
| **Parity** | Detects any odd number of flipped bits in a frame |
| **Framing error** | Stop bit not seen high, often from a baud mismatch or a break |
| **Overrun error** | The receiver's buffer was not read before the next byte arrived |
| **Break condition** | Line held low for longer than one frame, used as a signal |
| **RTS/CTS (hardware flow control)** | The receiver deasserts CTS to pause the sender |
| **XON/XOFF (software flow control)** | In-band control characters (awkward for binary data) |

Receive-side design matters for robotics. Use **DMA with an idle-line interrupt** or a ring buffer to receive variable-length packets without per-byte interrupts, and size buffers for worst-case burst length and interrupt latency.

#### Physical Layers

| Standard | Signaling | Distance and speed (typical) | Topology | Notes |
| --- | --- | --- | --- | --- |
| **TTL/CMOS UART** | Single-ended 0 to VDD | On-board or a short cable | Point-to-point | Direct microcontroller pins |
| **RS-232** | Single-ended, about ±5 to ±15 V drivers, receivers switch near ±3 V, inverted logic | About 15 m at up to ~20 kbit/s (specification), longer with careful design | Point-to-point | Needs a level-shifter IC |
| **RS-422** | Differential, one driver and up to 10 receivers | Up to 10 Mbit/s at short range, about 1200 m at 100 kbit/s | Multi-drop receive, full duplex (4 wires) | Common for encoders and instruments |
| **RS-485** | Differential, multi-drop, common-mode range about −7 to +12 V, receiver threshold ±200 mV | 10 Mbit/s at about 12 m, about 1200 m at 100 kbit/s | Bus of 32 unit loads (more with low-load transceivers) | Half duplex on 2 wires |

**RS-485 design rules.**

- Terminate **both ends** of the bus with a resistor matched to the cable's characteristic impedance (commonly 120 Ω), and do not terminate mid-bus nodes.
- Add **fail-safe biasing** (pull-up on the non-inverting line, pull-down on the inverting line, at one point) so the idle bus sits in a defined state when no driver is active.
- Manage **driver-enable (DE)** timing: enable before the first start bit, and disable only after the last stop bit has fully left the line. Many UARTs support automatic direction control in hardware.
- Use twisted-pair cable, daisy-chain the bus, and keep stubs short.
- Give every node a path to a common reference (a third wire or a bounded common-mode path), or use isolated transceivers where ground potentials differ.

#### Protocols Built on UART

| Protocol | Characteristics |
| --- | --- |
| **Modbus RTU** | Address, function code, data, CRC-16. A silent interval of about 3.5 character times separates frames, and the master polls the slaves |
| **NMEA 0183** | ASCII sentences from GNSS receivers, with an XOR checksum |
| **Vendor smart-actuator protocols** | Packet headers, IDs, instruction and checksum fields, often half-duplex over a single wire or RS-485 |
| **Custom framing (COBS, SLIP, HDLC-like)** | Delimiter-based framing with a CRC, suitable for robust binary links |

**Key Points**

- UART is simple, ubiquitous and cheap, and it is the right default for **debug consoles and point-to-point modules**.
- For a robust binary link, add framing, a length field, a CRC and a timeout. Raw byte streams lose sync after a single corrupted or dropped byte.

---

### CAN and CAN FD

#### Overview

The **Controller Area Network (CAN)** is a differential, multi-master, message-oriented bus designed for electrically noisy environments. It is specified by ISO 11898. There are no node addresses. Each frame carries an **identifier** that labels the message's content and sets its **priority**, and every node receives every frame and filters by identifier.

#### Physical Layer (ISO 11898-2 High-Speed)

- A twisted pair (**CAN_H**, **CAN_L**) with a linear bus topology and a **120 Ω termination resistor at each end**. The resistance measured between CAN_H and CAN_L with power off should be about 60 Ω.
- **Recessive** state (logic 1): both lines at about 2.5 V, differential voltage near 0 V.
- **Dominant** state (logic 0): CAN_H about 3.5 V, CAN_L about 1.5 V, differential voltage about 2 V.
- The dominant state overrides recessive, which enables wired-AND arbitration.
- Receivers tolerate a common-mode range of roughly −2 V to +7 V.
- **Split termination** (two 60 Ω resistors with a capacitor, commonly around 4.7 nF, to ground at the midpoint) improves common-mode noise behavior.

| Bit rate | Typical maximum bus length (rule of thumb) |
| --- | --- |
| 1 Mbit/s | About 40 m |
| 500 kbit/s | About 100 m |
| 250 kbit/s | About 250 m |
| 125 kbit/s | About 500 m |
| 50 kbit/s | About 1000 m |

These figures are classical guidelines [Inference: actual limits depend on cable, stub lengths, transceiver delay and oscillator tolerance]. Keep stubs as short as possible, especially at high rates.

#### Frame Format (Classical CAN, 11-bit Identifier)

| Field | Bits | Function |
| --- | --- | --- |
| SOF | 1 | Start of frame (dominant) |
| Identifier | 11 | Message ID and priority (lower value wins) |
| RTR | 1 | Remote request bit |
| IDE | 1 | Identifier extension (0 = standard, 1 = 29-bit extended) |
| r0 | 1 | Reserved |
| DLC | 4 | Data length code, 0 to 8 bytes |
| Data | 0 to 64 | Payload |
| CRC | 15 | Cyclic redundancy check |
| CRC delimiter | 1 | Recessive |
| ACK slot | 1 | Receivers that got a valid frame drive it dominant |
| ACK delimiter | 1 | Recessive |
| EOF | 7 | End of frame |
| Intermission (IFS) | 3 | Minimum gap between frames |

An extended frame uses a 29-bit identifier (11 base bits plus 18 extension bits).

#### Non-Destructive Arbitration

When several nodes start transmitting at the same time, each sends its identifier bit by bit while monitoring the bus. A node that sends a recessive bit but reads a dominant bit has lost arbitration, stops transmitting, and becomes a receiver. The lowest identifier wins, and the winner's frame is not corrupted.

**Example**

Node A sends ID 0x123 and node B sends ID 0x12B. Written as 11 bits, they are:

- A: `0 0 1 0 0 1 0 0 0 1 1`
- B: `0 0 1 0 0 1 0 1 0 1 1`

The first difference is at bit 8, where A sends dominant 0 and B sends recessive 1. B reads a 0, loses, and retries after A's frame completes. A's transmission continues without any loss of time or data.

#### Bit Stuffing

To guarantee enough edges for resynchronization, the transmitter inserts a complementary bit after every five consecutive identical bits in the region from SOF through the CRC sequence. Receivers remove them automatically. A run of six identical bits is a **stuff error**.

**Example (Frame Length)**

A standard frame with 8 data bytes has 108 bits before stuffing plus 3 bits of intermission, for 111 bits. The stuffed region covers $1+11+1+1+1+4+64+15=98$ bits, so the worst case adds $\lfloor(98-1)/4\rfloor=24$ stuff bits, giving 135 bits including intermission. At 500 kbit/s, one bit is 2 µs, so a frame takes about 222 µs nominally and 270 µs worst case.

#### Bit Timing

Each bit is divided into **time quanta (TQ)**:

$$t_{TQ}=\frac{\text{BRP}}{f_{clk}},\qquad \text{bit}=\underbrace{1}_{\text{Sync}}+\text{Prop\_Seg}+\text{Phase\_Seg1}+\text{Phase\_Seg2}$$

The controller samples at the end of Phase_Seg1, and the **sample point** is

$$SP=\frac{1+\text{Prop\_Seg}+\text{Phase\_Seg1}}{\text{total TQ}}$$

The propagation segment must cover the round-trip delay of the bus and the transceivers:

$$t_{Prop\_Seg}\ \ge\ 2\,(t_{bus}+t_{loop})$$

where $t_{bus}\approx5\ \text{ns/m}\times\text{length}$ and $t_{loop}$ is the transceiver's transmit-to-receive delay (often 100 to 250 ns [Inference: typical range, check the datasheet]). The *synchronization jump width* (SJW) sets how far the controller may adjust to correct oscillator drift.

**Example**

A 500 kbit/s bus of 100 m with $t_{loop}=150\ \text{ns}$ needs $t_{Prop\_Seg}\ge2(500+150)=1300\ \text{ns}$. With a 40 MHz clock and BRP = 4, $t_{TQ}=100\ \text{ns}$ and 20 TQ make one bit of 2 µs. A valid allocation is Sync = 1, Prop_Seg = 13, Phase_Seg1 = 2 and Phase_Seg2 = 4, giving a sample point of $16/20=80\%$. Higher-layer profiles such as CANopen recommend a sample point of about 87.5%. All nodes must use compatible bit timing and sample points.

#### Error Handling

CAN detects five error types: **bit error**, **stuff error**, **CRC error**, **form error** and **ACK error**. A node that detects an error transmits an error frame, which destroys the current frame and forces a retransmission. Each controller keeps a transmit error counter (TEC) and a receive error counter (REC):

| State | Condition | Behavior |
| --- | --- | --- |
| **Error active** | TEC and REC below 128 | Sends an active error flag (6 dominant bits) |
| **Error passive** | TEC or REC of 128 or more | Sends a passive error flag (6 recessive bits), waits longer between transmissions |
| **Bus-off** | TEC above 255 | Disconnects from the bus, recovers after 128 sequences of 11 recessive bits, or on a software request |

This isolates faulty nodes automatically. A node with a broken transceiver or a wrong bit rate eventually takes itself off the bus.

#### CAN FD and CAN XL

**CAN FD (Flexible Data-rate)** keeps CAN's arbitration but adds two changes:

- A **higher bit rate in the data phase** (switched by the BRS bit), commonly 2 to 5 Mbit/s, and up to about 8 Mbit/s with signal-improvement transceivers [Inference: depends on the transceiver and topology].
- **Payloads up to 64 bytes**. DLC values 9 to 15 encode 12, 16, 20, 24, 32, 48 and 64 bytes.

Other differences include a longer CRC (17 bits for payloads up to 16 bytes, 21 bits above) and fixed stuff bits in the CRC field. At data rates above about 1 Mbit/s, controllers use **transmitter delay compensation (TDC)** so the sample point inside the data phase accounts for the transceiver loop delay.

**Example (Throughput Comparison)**

Moving 64 bytes (512 bits) with classical CAN at 500 kbit/s needs eight 8-byte frames of 111 bits each, which is 888 bits, or about 1.78 ms. A single CAN FD frame with a 500 kbit/s arbitration phase and a 2 Mbit/s data phase needs about 30 nominal-rate bits (60 µs) plus about 549 data-phase bits (about 275 µs), for roughly 335 µs, about five times faster. The data-phase count is approximate and excludes dynamic stuff bits.

**CAN XL** is a further extension aimed at much larger payloads (up to 2048 bytes) and higher data rates [Unverified: confirm current standard status and limits before relying on it].

#### Higher-Layer Protocols

| Protocol | Use |
| --- | --- |
| **CANopen (CiA 301)** | Object dictionary, PDOs for real-time data, SDOs for configuration, NMT network management, heartbeat, SYNC. The **CiA 402** profile standardizes servo drives |
| **SAE J1939** | Heavy vehicles and machinery, 29-bit identifiers, parameter groups |
| **Cyphal/CAN** | Publish-subscribe for robots and UAVs |
| **DeviceNet, NMEA 2000, ISOBUS** | Industrial, marine and agricultural networks |

#### Bus Load and Latency

Bus utilization is the sum of each message's transmission time divided by its period:

$$U=\sum_i\frac{C_i}{T_i}$$

**Example**

Ten nodes each send one 8-byte frame every 10 ms on a 500 kbit/s bus. The worst-case frame time is 270 µs, so $U=10\times270\ \mu\text{s}/10\ \text{ms}=27\%$. Keeping worst-case load well below saturation (a common guideline is 30 to 50%, depending on deadlines [Inference]) leaves room for retransmissions and bursts. The worst-case latency of a low-priority message includes blocking by one longer frame and interference by all higher-priority messages. Formal **response-time analysis** (Tindell, Burns and Wellings, later corrected by Davis and colleagues) computes it.

**Key Points**

- CAN offers **priority-based, deterministic arbitration**, strong error handling and excellent noise immunity over a two-wire bus.
- Assign identifiers deliberately: safety and control messages get low (high-priority) IDs, diagnostics get high ones.
- Always terminate correctly and verify the bit timing on the real cable.

---

### USB

#### Overview

The **Universal Serial Bus (USB)** is a host-centric interface. One **host** controls the bus and every transfer, and up to 127 devices share one bus through hubs in a **tiered star** (a maximum of 7 tiers including the root hub, so at most five external hubs in a chain). Devices never speak unprompted. The host polls or schedules each transfer.

#### Speeds and Physical Layers

| Generation and name | Signaling rate | Physical layer notes |
| --- | --- | --- |
| **Low-speed** (USB 1.x) | 1.5 Mbit/s | 4 wires (VBUS, D+, D−, GND) |
| **Full-speed** | 12 Mbit/s | Differential D+/D− pair |
| **High-speed** (USB 2.0) | 480 Mbit/s | Current-mode differential, 90 Ω differential impedance |
| **SuperSpeed** (USB 3.2 Gen 1) | 5 Gbit/s | Adds two differential pairs (separate TX and RX), 8b/10b coding |
| **SuperSpeed+** (USB 3.2 Gen 2) | 10 Gbit/s | 128b/132b coding |
| **USB 3.2 Gen 2x2** | 20 Gbit/s | Two lanes |
| **USB4** | 20 to 40 Gbit/s (80 Gbit/s in USB4 Version 2) | Tunnels protocols over USB-C |

USB 2.0 cables are limited to about 5 m per segment, and USB 3.x passive cables are typically shorter (around 3 m at 5 Gbit/s) [Inference: depends on cable quality]. Connector families include Type-A, Type-B, micro and the reversible **Type-C**.

#### Transfer Types

| Type | Delivery guarantee | Bandwidth guarantee | Typical use |
| --- | --- | --- | --- |
| **Control** | Error-checked, retried | Reserved share | Enumeration, configuration, commands |
| **Bulk** | Error-checked, retried | None (uses leftover bandwidth) | Files, image transfers, serial data |
| **Interrupt** | Error-checked, retried | Bounded polling interval | Keyboards, sensors with periodic reports |
| **Isochronous** | No retry | Reserved bandwidth and bounded latency | Audio and video streams |

The host schedules transfers within **frames** (1 ms at full speed) or **microframes** (125 µs at high speed). The bounded polling interval of interrupt endpoints sets a hard floor on latency. A full-speed interrupt endpoint polled every 1 ms cannot respond faster than 1 ms on average.

Maximum packet sizes per endpoint: bulk is 64 bytes at full speed, 512 at high speed and 1024 at SuperSpeed. Isochronous is up to 1023 bytes per frame at full speed, and up to 1024 bytes (with up to three transactions per microframe) at high speed.

**Example (High-Speed Bulk Throughput)**

The protocol allows up to 13 bulk transactions of 512 bytes per microframe, so the ceiling is $13\times512\times8000=53.2\ \text{MB/s}$. Real systems usually achieve less, depending on the host controller, the operating system and driver overhead, and other traffic on the bus [Inference: typically in the range of tens of MB/s].

#### Enumeration and Descriptors

When a device attaches, the host detects it (by a pull-up on D+ for full-speed or D− for low-speed), resets it, reads its **device descriptor**, assigns a unique address, then reads the configuration, interface and endpoint descriptors before selecting a configuration. Descriptors identify the device by **vendor ID (VID)** and **product ID (PID)**, and by a **class code** that selects the operating-system driver. Commercial products need a VID licensed through the USB Implementers Forum.

| Common class | Used for |
| --- | --- |
| **CDC (ACM)** | Virtual serial port, widely used for robot debug and command links |
| **HID** | Joysticks, gamepads, teach pendants |
| **Mass Storage** | Flash drives, logging media |
| **Video (UVC)** | Standard cameras without a vendor driver |
| **Audio** | Microphone arrays, speakers |
| **Vendor-specific** | Custom protocols using a custom driver or libusb |

Industrial camera standards such as USB3 Vision add a defined protocol for machine-vision use.

#### Power

| Source or mode | Available current at 5 V |
| --- | --- |
| USB 2.0 unconfigured | 100 mA (one unit load) |
| USB 2.0 configured | Up to 500 mA |
| USB 3.x configured | Up to 900 mA |
| Battery-charging (BC 1.2) dedicated port | Up to 1.5 A |
| USB Type-C default | 1.5 A or 3 A, advertised through the CC pin resistors |
| **USB Power Delivery** | Negotiated voltages up to 20 V and 5 A (100 W), extended power range up to 48 V and 5 A (240 W) |

Design for inrush current at plug-in with a current-limited load switch, and never assume a port can supply more than it advertises.

#### Robotics Considerations

- **Latency and determinism**: USB is scheduled by the host and the operating system, so jitter is not bounded for hard real-time control. It suits cameras, sensors and service links. Put tight control loops on a deterministic fieldbus instead.
- **Connector reliability**: standard USB connectors can loosen under vibration. Use screw-locking or industrial locking connectors on moving machinery.
- **EMI and coexistence**: high-speed USB 3.x signals radiate broadband noise that can desensitize nearby 2.4 GHz receivers, so shield cables and connectors, and keep antennas away from USB 3.x ports.
- **Ground loops and protection**: add ESD protection at every external port. Use a USB isolator (full-speed is common, high-speed isolators exist) when a host and a robot electronics domain sit at different ground potentials.
- **Cabling**: use quality shielded cables, keep cable runs short, and avoid unpowered hubs in the signal path for critical devices.
- **Bandwidth sharing**: several cameras on one host controller share its bandwidth, so budget the isochronous or bulk load per controller.

**Key Points**

- USB is ideal for **high-bandwidth, plug-and-play peripherals** attached to a computer.
- It is host-controlled and non-deterministic, with modest cable length and fragile connectors unless hardened.

---

### Ethernet

#### Overview

**Ethernet (IEEE 802.3)** carries addressed frames over a switched network. It scales from 10 Mbit/s links to hundreds of Gbit/s, and it connects a robot's internal devices, its cell network and the wider IT network through the same technology.

#### Layers and Media

| Layer | Function |
| --- | --- |
| **MAC** | Framing, MAC addressing, FCS (CRC-32), flow control, timestamping |
| **PHY** | Line coding, link negotiation, signal conditioning |
| **Magnetics** | Transformer coupling that provides galvanic isolation (rated for 1500 V rms) and common-mode filtering |

| Standard | Rate | Medium | Key features |
| --- | --- | --- | --- |
| **10BASE-T** | 10 Mbit/s | 2 pairs | Manchester coding |
| **100BASE-TX** | 100 Mbit/s | 2 pairs, Cat5 or better | 4B5B with MLT-3 |
| **1000BASE-T** | 1 Gbit/s | 4 pairs, Cat5e or better | PAM-5, all pairs used in both directions |
| **2.5G/5G/10GBASE-T** | 2.5 to 10 Gbit/s | Cat5e to Cat6A | Higher-grade cable |
| **100BASE-T1 / 1000BASE-T1** | 100 Mbit/s or 1 Gbit/s | Single twisted pair | Automotive and compact robotics |
| **10BASE-T1L** | 10 Mbit/s | Single pair, up to about 1000 m | Long-reach process and factory automation |
| **10BASE-T1S** | 10 Mbit/s | Single pair, multidrop, short reach | Replaces low-speed buses, uses PLCA scheduling |
| **Fiber (100BASE-FX, 1000BASE-SX/LX)** | 100 Mbit/s and up | Optical | Complete galvanic isolation and EMI immunity |

Copper channels reach 100 m for the BASE-T family. Use **shielded, flex-rated cable** with M12 (D-coded or X-coded) connectors in cable chains and on moving joints.

#### Frame Format and Efficiency

| Field | Bytes |
| --- | --- |
| Preamble | 7 |
| Start frame delimiter | 1 |
| Destination MAC | 6 |
| Source MAC | 6 |
| EtherType (or length) | 2 |
| Payload | 46 to 1500 |
| FCS (CRC-32) | 4 |
| Interframe gap | 12 (idle time on the wire) |

The wire occupancy of a frame is the frame plus preamble, delimiter and gap: 84 bytes at minimum and 1538 bytes at maximum.

**Example**

- Efficiency with a 1500-byte payload is $1500/1538=97.5\%$.
- Efficiency with a minimum 46-byte payload is $46/84=54.8\%$.
- The maximum frame rate of minimum-size frames is $100\ \text{Mbit/s}/(84\times8)\approx148{,}810\ \text{frames/s}$ at 100 Mbit/s and $\approx1{,}488{,}095\ \text{frames/s}$ at 1 Gbit/s.
- **Serialization time** is $t_{ser}=8L/R$. A full 1538-byte frame at 100 Mbit/s occupies the wire for 123 µs, and a minimum frame for 6.7 µs.
- A 64-byte control payload sent as UDP/IPv4 adds 28 bytes of headers, giving a 92-byte Ethernet payload and a wire footprint of $92+18+20=130$ bytes, or 10.4 µs at 100 Mbit/s.

#### MAC-to-PHY Interfaces

| Interface | Speeds | Width and clock | Notes |
| --- | --- | --- | --- |
| **MII** | 10/100 | 4-bit, 25 MHz | Many pins |
| **RMII** | 10/100 | 2-bit, 50 MHz | Common on microcontrollers |
| **GMII** | 1G | 8-bit, 125 MHz | Many pins |
| **RGMII** | 10/100/1000 | 4-bit double data rate, 125 MHz | Needs a fixed clock-to-data delay (about 2 ns), inserted by the PHY or the MAC, and it must be configured on exactly one side |
| **SGMII** | 10/100/1000 | Serial, 1.25 Gbit/s | Few pins, for PHYs and switch ICs |
| **MDIO/MDC** | Management | Serial, clock up to 2.5 MHz | Reads and writes PHY registers (link status, advertisement) |

#### Switching, Latency and Network Services

- **Switches** forward frames by MAC address. Store-and-forward switches add at least one frame serialization time per hop, and cut-through switches start forwarding after reading the header.
- **VLANs** (802.1Q) separate traffic, and **802.1p priority bits** feed the switch's quality-of-service queues.
- **Redundancy**: spanning-tree protocols, ring protocols such as MRP and DLR, and seamless redundancy such as PRP and HSR.
- **Time synchronization**: IEEE 1588 **Precision Time Protocol (PTP)** with hardware timestamping in the MAC or PHY provides sub-microsecond clock alignment.
- **Time-Sensitive Networking (TSN)**: a set of IEEE 802.1 standards for deterministic delivery on standard Ethernet, including 802.1AS (time synchronization), 802.1Qbv (time-aware scheduled traffic), 802.1Qbu with 802.3br (frame preemption) and 802.1CB (frame replication for redundancy).

#### Industrial Real-Time Ethernet

| Protocol | Approach | Characteristics |
| --- | --- | --- |
| **EtherCAT** | One master frame passes through every slave, each of which extracts and inserts data **on the fly** in hardware (EtherType 0x88A4) | Very high efficiency, cycle times down to tens of microseconds, distributed clocks for sub-microsecond synchronization, line or ring topology |
| **PROFINET (RT, IRT)** | Prioritized or time-scheduled real-time traffic on switched Ethernet | Widely used with PLCs |
| **EtherNet/IP** | CIP over standard TCP/UDP | IT-friendly |
| **Modbus TCP** | Modbus over TCP | Simple, non-deterministic |
| **POWERLINK, SERCOS III, CC-Link IE** | Other real-time protocols | Vendor ecosystems |

Robotics software such as ROS 2 typically runs over UDP with multicast discovery (DDS/RTPS). It is fine for sensor and command streams that tolerate jitter, but it is not a hard real-time transport by itself.

#### Power over Ethernet (PoE)

| Standard | Power at the source | Power available at the device |
| --- | --- | --- |
| **802.3af (Type 1)** | 15.4 W | 12.95 W |
| **802.3at (Type 2)** | 30 W | 25.5 W |
| **802.3bt (Type 3)** | 60 W | About 51 W |
| **802.3bt (Type 4)** | About 90 W | About 71 W |

PoE simplifies wiring for cameras and sensors. For single-pair Ethernet, **Power over Data Line (PoDL)** provides an equivalent.

#### Protection and Layout

- Use a PHY with a compliant **magnetics module** (integrated RJ45 jacks simplify layout) and route each differential pair at 100 Ω with matched length.
- Terminate unused pairs and the magnetics center taps as the PHY datasheet specifies (commonly a "Bob Smith" termination network, which is 75 Ω resistors to a capacitor referenced to chassis).
- Place **low-capacitance TVS arrays** for ESD protection near the connector and bond the connector shield to the chassis.
- Keep the PHY's clock and reference circuits clean, and follow the datasheet for strap pins and reset timing.

**Key Points**

- Ethernet provides **high bandwidth, flexible topology and IT compatibility**.
- Standard Ethernet is not deterministic. Determinism comes from a real-time protocol such as EtherCAT, or from TSN features.
- Budget latency per hop, because each switch adds serialization and queuing delay.

---

### Comparison

| Attribute | SPI | I2C | UART | CAN / CAN FD | USB | Ethernet |
| --- | --- | --- | --- | --- | --- | --- |
| **Signaling** | Single-ended | Open-drain | Single-ended (RS-485 differential) | Differential | Differential | Differential |
| **Wires (minimum)** | 4 plus one CS per device | 2 | 2 plus ground | 2 | 4 (USB 2.0) | 4 (100 Mbit/s), 8 (1 Gbit/s) |
| **Typical speed** | 1 to 50+ MHz | 0.1 to 5 Mbit/s | 9.6 kbaud to a few Mbaud | Up to 1 Mbit/s (FD 2 to 8) | 1.5 Mbit/s to 80 Gbit/s | 10 Mbit/s to hundreds of Gbit/s |
| **Typical reach** | On-board | On-board (well under 1 m) | Short, or 1200 m with RS-485 | 40 m at 1 Mbit/s, 1 km at 50 kbit/s | 5 m (USB 2.0 cable) | 100 m (copper), kilometers (fiber) |
| **Topology** | Controller with peripherals | Multi-drop bus | Point-to-point (or RS-485 bus) | Multi-master bus | Host with tiered star | Switched star, line or ring |
| **Addressing** | Chip select | 7-bit or 10-bit address | None (RS-485: by protocol) | Message identifier | Host-assigned device address | MAC address (plus IP) |
| **Arbitration** | Controller decides | Yes (multi-controller) | None | Bitwise, priority-based | Host scheduling | Switch queuing, optional scheduling |
| **Error detection** | None built in | ACK only | Parity (optional) | CRC, stuffing, ACK, error frames | CRC and retry | CRC-32 FCS |
| **Determinism** | High (controller-driven) | Moderate | Moderate | High, priority-based | Low to moderate | Low (standard), high (EtherCAT, TSN) |
| **Noise immunity** | Low | Low | Low (RS-485: good) | Very good | Good | Very good (with magnetics) |
| **Typical robot use** | Encoders, ADCs, IMUs | Environmental sensors, configuration EEPROM | Debug, modules, RS-485 devices | Joint and drive networks | Cameras, service ports | Backbone, real-time fieldbus, vision |

---

### Interface Selection

```mermaid
flowchart TD
    A["Define data rate, distance, node count, determinism, isolation and cost"] --> B{"Where do the endpoints sit?"}
    B -- "Same board or module" --> C{"Many slow devices on two wires?"}
    C -- "Yes, low rate" --> D["I2C"]
    C -- "No, fast or streaming" --> E["SPI"]
    B -- "Across a cable inside the machine" --> F{"Multi-node network needed?"}
    F -- "Yes, priority based, up to about 5 Mbit/s" --> G["CAN or CAN FD"]
    F -- "Yes, hard real time, tight synchronization" --> H["EtherCAT or other real-time Ethernet"]
    F -- "No, point to point" --> I{"Data volume?"}
    I -- "Low, simple link" --> J["UART, or RS-485 for long runs and multi-drop"]
    I -- "High bandwidth to a computer" --> K["USB or Ethernet"]
    B -- "Across the plant or to the IT network" --> L["Ethernet with UDP or TCP, TSN where needed"]
```

| Requirement | Guidance |
| --- | --- |
| Control loop at 1 kHz or faster with bounded jitter | Deterministic fieldbus (EtherCAT, CAN with analyzed load) or on-board SPI. Avoid a general-purpose host stack |
| Camera or other high-bandwidth stream | USB 3.x or Gigabit Ethernet, and budget bandwidth per host controller |
| Many low-rate sensors on one board | I2C, with a bus-recovery routine |
| Long cable in an electrically noisy environment | CAN, RS-485, or Ethernet over shielded cable (not single-ended links) |
| Different ground potentials between nodes | Isolated transceivers, digital isolators, USB isolators, or Ethernet magnetics and fiber |
| Fewest wires through rotating joints | Daisy-chained EtherCAT or a CAN bus over a slip ring or a single cable |
| Safety-related data | Protocol with integrity mechanisms (black-channel safety layers such as FSoE, CIP Safety or PROFIsafe) on top of the physical link |

---

### Error Handling and Robustness

| Layer of defense | Practice |
| --- | --- |
| **Framing** | Use delimiters, a length field and a version or type field, so a receiver can resynchronize after corrupted data |
| **Integrity** | Add a CRC on SPI, I2C and UART application data, and monitor counters on CAN, USB and Ethernet (CRC errors, error-passive events, dropped frames) |
| **Timeouts** | Every read needs a timeout, because a hung bus must not hang the control loop |
| **Retry policy** | Bound the number of retries and flag a persistent failure instead of retrying forever |
| **Watchdogs** | Hardware watchdogs restart a stuck node, and a bus-level heartbeat detects a silent node |
| **Safe state** | Define what actuators do on communication loss (hold, ramp down, or stop) and test it |
| **Bus recovery** | Implement I2C SCL toggling, UART resynchronization, CAN bus-off recovery and Ethernet link-down handling |
| **Plausibility** | Range-check values and rate-check changes before using data in a control loop |

**Example (Simple Framed UART Packet with CRC)**

A robust binary packet has a sync byte, a length, a payload and a CRC-16. COBS encoding can remove the delimiter byte from the payload, which lets a zero byte mark every frame boundary.

```c
#include <stdint.h>
#include <stddef.h>

/* CRC-16/CCITT-FALSE: polynomial 0x1021, initial value 0xFFFF */
uint16_t crc16_ccitt(const uint8_t *p, size_t n)
{
    uint16_t crc = 0xFFFF;
    while (n--) {
        crc ^= (uint16_t)(*p++) << 8;
        for (int i = 0; i < 8; i++)
            crc = (crc & 0x8000) ? (uint16_t)((crc << 1) ^ 0x1021)
                                 : (uint16_t)(crc << 1);
    }
    return crc;
}
```

---

### Software Access Examples (Linux)

Bring up a CAN interface and a CAN FD interface:

```bash
sudo ip link set can0 up type can bitrate 500000 sample-point 0.8
# CAN FD with a 2 Mbit/s data phase:
sudo ip link set can0 up type can bitrate 500000 dbitrate 2000000 fd on
candump can0                 # monitor all frames
cansend can0 123#DEADBEEF    # send ID 0x123 with 4 data bytes
i2cdetect -y 1               # scan I2C bus 1 for responding addresses
```

SPI with the `spidev` module:

```python
import spidev

spi = spidev.SpiDev()
spi.open(0, 0)              # bus 0, chip select 0
spi.max_speed_hz = 1_000_000
spi.mode = 0b00             # CPOL = 0, CPHA = 0 (mode 0)
rx = spi.xfer2([0x80, 0x00, 0x00])   # CS stays asserted for the whole transfer
spi.close()
```

I2C register read with `smbus2`, and CAN with `python-can`:

```python
from smbus2 import SMBus
import can

with SMBus(1) as bus:
    data = bus.read_i2c_block_data(0x68, 0x3B, 6)   # 6 bytes starting at register 0x3B

can_bus = can.Bus(interface="socketcan", channel="can0")
can_bus.send(can.Message(arbitration_id=0x123, data=[1, 2, 3], is_extended_id=False))
msg = can_bus.recv(timeout=1.0)
```

---

### Robot Joint Module Architecture

A typical robot joint combines several interfaces, each chosen for one job.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 420" width="820" height="420" role="img" aria-label="Interface map of a robot joint module">
<title>Robot Joint Module: Interface Map (svg_diagram)</title>
<rect x="0" y="0" width="820" height="420" fill="#ffffff" stroke="#999999" />
<text x="410" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#000000">Robot Joint Module: Interface Map (svg_diagram)</text>
<rect x="20" y="150" width="150" height="110" rx="6" fill="#e6f0ff" stroke="#1f4e9c" stroke-width="2" />
<text x="95" y="196" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#000000">Central Controller</text>
<text x="95" y="214" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Motion planning,</text>
<text x="95" y="230" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">supervision</text>
<rect x="330" y="130" width="170" height="150" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="415" y="196" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#000000">Joint Controller</text>
<text x="415" y="214" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">MCU, current loop,</text>
<text x="415" y="230" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">position loop</text>
<line x1="170" y1="190" x2="330" y2="190" stroke="#000000" stroke-width="2" />
<text x="250" y="182" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">EtherCAT / Ethernet</text>
<line x1="170" y1="232" x2="330" y2="232" stroke="#000000" stroke-width="2" />
<text x="250" y="224" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">CAN FD (alternative)</text>
<rect x="650" y="40" width="150" height="50" rx="6" fill="#fff3e0" stroke="#b36b00" stroke-width="2" />
<text x="725" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Absolute Encoder</text>
<text x="725" y="78" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">SPI</text>
<rect x="650" y="110" width="150" height="50" rx="6" fill="#fff3e0" stroke="#b36b00" stroke-width="2" />
<text x="725" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Current-Sense ADC</text>
<text x="725" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">SPI</text>
<rect x="650" y="180" width="150" height="50" rx="6" fill="#ede7f6" stroke="#5e35b1" stroke-width="2" />
<text x="725" y="202" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">IMU, Temperature</text>
<text x="725" y="218" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">I2C</text>
<rect x="650" y="250" width="150" height="50" rx="6" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="725" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Debug Console</text>
<text x="725" y="288" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">UART</text>
<rect x="650" y="320" width="150" height="50" rx="6" fill="#fffde7" stroke="#f9a825" stroke-width="2" />
<text x="725" y="342" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Service Port</text>
<text x="725" y="358" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">USB</text>
<line x1="500" y1="150" x2="650" y2="65" stroke="#000000" stroke-width="2" />
<line x1="500" y1="170" x2="650" y2="135" stroke="#000000" stroke-width="2" />
<line x1="500" y1="205" x2="650" y2="205" stroke="#000000" stroke-width="2" />
<line x1="500" y1="238" x2="650" y2="275" stroke="#000000" stroke-width="2" />
<line x1="500" y1="262" x2="650" y2="345" stroke="#000000" stroke-width="2" />
<text x="410" y="396" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Fast, deterministic local links use SPI. Slow sensors use I2C. The network side uses a fieldbus.</text>
<text x="410" y="412" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Isolation barriers are placed according to safety and ground-potential requirements.</text>
</svg>

**Design decisions**

1. **Position and current measurement**: SPI links to the absolute encoder and to the current-sense ADC give fixed, low-latency transactions driven by a hardware peripheral and triggered in step with the control loop.
2. **Slow environmental sensing**: I2C reads the temperature and inertial sensors at a low rate outside the fastest loop, with a recovery routine for a hung bus.
3. **Network**: the joint connects to the central controller over EtherCAT (hard real-time, distributed clocks) or CAN FD (priority-based, lower cost), chosen by the required cycle time and synchronization accuracy.
4. **Service and debug**: UART provides a low-level console, and a USB port provides firmware update and diagnostics.
5. **Protection**: ESD protection on every external connector, shielded cable with 360° shield termination at the enclosure, and isolation where the joint's ground may differ from the controller's.

**Output (Bring-Up Verification Plan)**

| Test | Purpose |
| --- | --- |
| Logic analyzer with protocol decoders on SPI and I2C | Confirm mode, clock rate, chip-select timing and ACK behavior |
| Oscilloscope on I2C edges | Check rise time against the mode limit and the pull-up choice |
| Differential probe on CAN_H/CAN_L | Confirm dominant and recessive levels, termination and reflections |
| CAN analyzer or `candump` with bus-load statistics | Measure real bus load and error counters under full traffic |
| Sample-point measurement on the real cable | Confirm the bit timing has margin |
| Packet capture (Wireshark) and `ethtool -S` counters | Check frame errors, drops and link state |
| Cable tester or TDR | Find opens, shorts and impedance discontinuities |
| Fault injection (unplug, short, power cycle) | Verify timeouts, bus recovery and safe state |
| Full-motion test with power stages running | Confirm the links remain error-free with drive noise present |

---

### Diagnostics

| Interface | Symptom | Likely cause | Remedy |
| --- | --- | --- | --- |
| SPI | All bits read as 0xFF or 0x00 | Wrong CS, wrong mode, peripheral unpowered or MISO floating | Verify CS polarity, the mode, power and MISO connection |
| SPI | Corrupted data at higher clock | Timing margin exceeded, isolator delay, ringing | Lower the clock, add series termination, use a MISO sampling delay |
| I2C | No ACK | Wrong address (7-bit versus 8-bit notation), missing pull-ups, target held in reset | Scan the bus, check the address convention and the pull-ups |
| I2C | Bus stuck low | Interrupted transaction | Run the 9-clock recovery sequence |
| UART | Garbled characters | Baud mismatch or wrong frame format | Compare the actual baud error against the tolerance, verify 8N1 and parity |
| UART / RS-485 | Lost first byte of a reply | Driver-enable turnaround too late | Enable DE before the start bit and release it after the last stop bit |
| CAN | Node goes bus-off | Bit-rate mismatch, missing termination, wiring fault | Check bit timing on all nodes, measure 60 Ω, check the wiring |
| CAN | Intermittent errors under load | Stub too long, sample point wrong, noise | Shorten stubs, adjust the sample point, improve shielding |
| USB | Device not enumerating | Poor cable, insufficient power, wrong descriptors | Try another cable or port, check the power budget and descriptor contents |
| USB | Camera frames drop | Shared controller bandwidth or host CPU load | Move devices to separate controllers, lower the frame rate or resolution |
| Ethernet | No link | Polarity, cable fault, strap or clock misconfiguration | Check PHY status through MDIO, swap the cable, verify clocks |
| Ethernet | CRC errors and drops | Bad cable or connector, EMI, RGMII delay misconfiguration | Replace the cable, improve shielding, configure the RGMII delay on exactly one side |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Assuming SPI or UART data is correct without a check | Silent corruption reaches the control loop | Add CRCs and plausibility checks |
| Forgetting the I2C pull-ups, or sizing them wrongly | No communication or slow edges | Calculate $R_p$ from $C_b$, rise time and sink current |
| Running I2C across a long cable | Noise, capacitance, hangs | Keep I2C on the board, or use differential extenders |
| Missing or extra CAN terminations | Reflections and error frames | Terminate exactly at the two ends, verify 60 Ω |
| Nodes with different CAN bit timing | Bus errors and bus-off nodes | Standardize bit rate and sample point for the whole network |
| Overloading a CAN bus | Latency and missed deadlines | Budget bus load and run a response-time analysis |
| Treating USB as a real-time link | Jitter in control loops | Keep the control loop on a deterministic bus |
| Floating RS-485 bus when idle | Spurious characters | Add fail-safe biasing and termination |
| Mismatched logic levels | Damaged pins or unreliable logic | Use level translators rated for the protocol |
| Ignoring isolator delay | SPI speed limit lower than expected | Include $t_{iso}$ in the timing budget |
| No timeout or recovery code | One fault hangs the whole robot | Give every transaction a timeout and a recovery path |
| Unprotected external connectors | ESD damage and field failures | Add TVS and shield bonding at the connector |
| Consumer connectors on a moving robot | Intermittent disconnects | Use locking industrial connectors and strain relief |

---

### Design Checklist

- Each link has documented requirements for data rate, latency, jitter, distance, node count and environment.
- The interface for each link is justified against those requirements, and determinism-critical traffic is on a deterministic network.
- SPI modes, clock rates and chip-select timing are verified against each peripheral, including any isolator delay.
- I2C pull-ups are calculated from the bus capacitance and the speed mode, and a bus-recovery routine exists.
- UART baud error is within tolerance, framing includes a length and CRC, and RS-485 has termination, biasing and direction control.
- CAN bit timing, sample point, termination and stub lengths are validated on the real cable, and bus load is budgeted.
- USB power budgets, enumeration behavior, connector retention and EMI coexistence are addressed.
- Ethernet cabling, PHY interface settings, switch latency and any real-time or TSN configuration are defined.
- Every external connector has ESD and surge protection and a defined shield termination.
- Isolation is placed where ground potentials differ or safety requires it, and its delay is accounted for.
- Timeouts, watchdogs, retry limits and the safe state on communication loss are defined and tested.
- Error counters and diagnostics are logged, and verification includes fault injection and operation with the power electronics running.

**Conclusion**

SPI, I2C, UART, CAN, USB and Ethernet each fill a distinct niche. SPI gives fast, low-latency on-board links. I2C gives economical access to many slow devices. UART and RS-485 provide simple serial links and robust multi-drop buses. CAN gives priority-based, noise-immune networking with strong error handling. USB gives plug-and-play bandwidth for computer peripherals. Ethernet gives scalable bandwidth and, with real-time extensions, deterministic fieldbus performance. A reliable robot uses each interface where its strengths apply, adds application-layer integrity where the protocol provides none, and verifies the physical layer and failure behavior by measurement under real operating conditions.

**Related Topics**

- CANopen and CiA 402 servo-drive profiles
- EtherCAT master and slave design, distributed clocks and synchronization
- Time-Sensitive Networking (TSN) configuration and scheduling
- RS-485 and Modbus RTU network design
- Differential signaling, termination and eye-diagram analysis
- Digital isolators, isolated transceivers and CMTI selection
- USB device stack design: descriptors, endpoints, UVC and USB3 Vision
- Industrial Ethernet cabling, connectors (M12) and cable-chain design
- DMA-driven peripheral design and interrupt-latency budgeting
- Safety communication layers: FSoE, CIP Safety, PROFIsafe and black-channel principles
- ROS 2 communication middleware (DDS), QoS and network tuning