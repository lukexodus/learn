## RS-485 Multidrop Networks


RS-485 (formally **TIA/EIA-485-A**, now maintained as **TIA-485-A**, with the related international specification **ISO 8482** for the twisted-pair multipoint interconnection) defines the electrical characteristics of drivers and receivers for **balanced, multipoint** serial communication. Unlike RS-422, which allows only one driver on a line, RS-485 allows **multiple drivers and multiple receivers** to share the same twisted pair, with driver output enable control and contention tolerance. This makes it the dominant physical layer for industrial multidrop buses: Modbus RTU, PROFIBUS DP and PA (RS-485 variants), BACnet MS/TP, DMX512, DALI-adjacent gateways, Johnson Controls N2, and many vendor-specific PLC, drive, meter, and sensor networks. RS-485 defines only electrical characteristics. Connectors, framing, addressing, and medium access are defined by the protocol layered above it.

### Terminology

- **Multidrop / multipoint bus:** A topology in which several nodes attach to one shared cable segment, and any node with a driver may transmit (one at a time).
- **Half-duplex (two-wire):** One twisted pair carries data in both directions, alternating in time.
- **Full-duplex (four-wire):** Two twisted pairs, one per direction, typically used with a master that transmits on one pair and slaves that respond on the other.
- **Unit load (UL):** Reference receiver loading of 12 kΩ. The original standard allows a maximum of **32 unit loads** per segment.
- **Fractional unit load:** Modern receivers with input resistance of 24 kΩ to 96 kΩ or higher (1/2, 1/4, 1/8 UL), allowing up to 64, 128, or 256 nodes.
- **Driver enable (DE) / receiver enable (RE):** Control inputs that activate the driver output or receiver output. Half-duplex transceivers often tie /RE and DE together for a single direction-control signal.
- **Bus contention:** Two or more drivers active at once, driving opposite states.
- **Stub:** A short branch from the main trunk to a node.
- **Trunk (backbone):** The main cable run, terminated at both ends.
- **Bias (fail-safe bias):** Resistors that set a defined idle differential voltage when no driver is active.
- **Turnaround time:** The interval between one node releasing the bus and the next node beginning to transmit.
- **Master/slave (polled) access:** A medium-access method where one master initiates all exchanges.

### Standards Landscape

| Standard | Scope |
| --- | --- |
| TIA/EIA-485-A (1998, reaffirmed) | Electrical characteristics of drivers and receivers for balanced digital multipoint systems |
| ISO 8482 | Twisted-pair multipoint interconnection, including a physical and electrical description for industrial multipoint links |
| TIA TSB-89-A | Application guidelines for TIA/EIA-485-A (termination, grounding, topology, cable) |
| TIA/EIA-422-B | Related single-driver balanced standard |
| IEC 61158 / IEC 61784 (Type 3) | PROFIBUS, whose RS-485 physical layer (MBP alternatives aside) builds on RS-485 with defined cable, connectors, and termination |
| ASHRAE 135 (BACnet) MS/TP | Master-Slave/Token-Passing MAC over RS-485 |
| Modicon Modbus over Serial Line V1.02 | Defines the two-wire and four-wire RS-485 physical layer options for Modbus RTU |

**Key Points**

- RS-485 is electrically a superset of RS-422 receivers with **added multi-driver capability**, a **wider common-mode range (−7 V to +12 V)**, and **bus contention** tolerance.
- The standard does not define connectors, cable type, or protocol. Protocol standards impose extra requirements (for example, PROFIBUS defines its own cable and connector).
- Many products marked "RS-422/RS-485" use the same transceiver and differ only in wiring (four-wire versus two-wire) and enable control.

### Electrical Specification

#### Driver Characteristics

| Parameter | RS-485 Requirement (typical from TIA-485-A) |
| --- | --- |
| Differential output, loaded (54 Ω, two 120 Ω terminations in parallel plus receivers) | 1.5 V minimum, 5 V maximum |
| Open-circuit differential output | 6 V maximum |
| Driver common-mode output range | −1 V to +3 V (driver output offset) |
| Short-circuit current | 250 mA maximum per output |
| Output when disabled | High-impedance with leakage limited to about 100 µA (at −7 V to +12 V) |
| Number of drivers | Up to 32 unit loads (more with fractional-UL parts) |
| Contention protection | Thermal shutdown or current limiting required to survive bus fights |
| Data rate | Up to 10 Mb/s (standard), with many transceivers rated 20 to 50 Mb/s |

#### Receiver Characteristics

| Parameter | RS-485 Requirement |
| --- | --- |
| Input sensitivity | ±200 mV differential |
| Common-mode input range | −7 V to +12 V |
| Input resistance | 12 kΩ minimum (1 unit load) |
| Differential input voltage range | ±12 V |
| Fail-safe behavior | Not required by the base standard, provided by most modern transceivers |

The logic convention is the same as RS-422.

| Line State | $V_A - V_B$ | Logic |
| --- | --- | --- |
| Mark / idle / logic 1 / OFF | Negative, at least −200 mV at the receiver | Idle |
| Space / logic 0 / ON | Positive, at least +200 mV at the receiver | Active |

[Inference] A/B (or D−/D+) labeling differs between manufacturers, so polarity must be confirmed against device documentation.

**Key Points**

- The driver must deliver **at least 1.5 V differential into a 54 Ω load**, which is what makes a bus terminated at both ends (60 Ω) with loaded receivers electrically valid.
- The **−7 V to +12 V common-mode range** is asymmetric so that ground potential differences and induced noise up to that range are tolerated. It is a hard limit, and nodes on separate power systems may exceed it without isolation.
- The maximum node count is a **loading calculation** based on unit loads, not a fixed count.

**Example**

Calculating the maximum number of nodes with mixed receiver types.

Assume a bus with 10 legacy devices at 1 UL each, 20 devices at 1/4 UL, and transceivers at 1/8 UL for the remaining nodes.

$$UL_{used} = 10 \times 1 + 20 \times \frac{1}{4} = 10 + 5 = 15\ \text{UL}$$

Remaining budget out of 32 UL: $32 - 15 = 17$ UL.

$$N_{additional,1/8} = 17 \times 8 = 136\ \text{nodes}$$

**Output**

Loading alone would permit 136 additional 1/8 UL nodes (166 total). In practice, transceiver receiver input resistance, cable length, data rate, and the protocol's addressing limit (for example, Modbus RTU allows 247 slave addresses) determine the practical limit. Terminations and bias networks also consume part of the driver's drive capability, so the design should be validated against driver datasheet load ratings.

### Topology

#### Recommended: Linear Bus (Daisy Chain)

RS-485 is designed for a **single linear trunk** with nodes attached along it, terminated at **both physical ends**.

```mermaid
flowchart LR
    T1["Termination 120 Ω"] --- N1["Node 1 (end)"]
    N1 --- N2["Node 2"]
    N2 --- N3["Node 3"]
    N3 --- N4["Node N"]
    N4 --- T2["Termination 120 Ω"]
    BIAS["Bias network (one location only)"] -.-> N1
```

- **Trunk:** One continuous twisted pair, with nodes connecting either directly at the terminal (daisy chain, preferred) or via very short stubs.
- **Terminations:** Exactly two, at the two **electrically farthest** ends of the trunk. Do not terminate at intermediate nodes.
- **Stubs:** As short as possible. A common guideline keeps the stub length below about one-tenth of the signal's rise-time distance, and in practice below roughly 0.3 m (1 ft) at higher data rates, with longer stubs acceptable at low baud rates. [Inference] The allowed stub length depends on data rate and edge speed, and the protocol specification may state its own limit.
- **Node connectors:** Use two-cable-in, two-cable-out terminals (or T-connectors with negligible stub length) so the trunk passes through each node.

#### Two-Wire Half-Duplex

- One twisted pair (A/B or D−/D+) plus a signal reference.
- Nodes must share the bus in time, so a **MAC** (for example, master/slave polling or token passing) is required.
- Lowest wiring cost, and the most common form (Modbus RTU, PROFIBUS DP, BACnet MS/TP).

#### Four-Wire Full-Duplex

- Two twisted pairs: the master drives one pair to all slaves, and all slaves share the second pair back to the master (slave drivers must be tri-stated except when responding).
- The master's transmit and receive paths are independent, giving simultaneous send and receive at the master, but slaves still take turns replying, so slave-to-slave contention on the return pair must still be managed.
- Used where the master needs full-duplex capability or in legacy RS-422-to-RS-485 conversions.

```mermaid
flowchart TD
    M["Master: driver on TX pair, receiver on RX pair"] -->|"Pair 1 (master to slaves)"| S1["Slave 1 receiver"]
    S1 --> S2["Slave 2 receiver"]
    S2 --> S3["Slave N receiver"]
    S1 -->|"Pair 2 (slaves to master, tri-state drivers)"| M
    S2 --> M
    S3 --> M
```

#### Topologies to Avoid

| Topology | Problem | Remedy |
| --- | --- | --- |
| Star (multiple long branches from a hub) | Multiple reflections at the junction, and each branch end needs termination that overloads the driver | Use a repeater or hub with isolated ports, or restructure as a daisy chain |
| Long stubs / spurs | Reflections corrupt edges and reduce noise margin | Shorten stubs, lower the baud rate, or use a repeater |
| Ring | No proper termination points, and reflections circulate | Convert to a linear bus |
| Termination on middle nodes | Over-loads the driver, and adds reflections | Terminate only the two far ends |
| Unterminated long bus | Ringing and reflections at high edge rate | Terminate both ends |

**Key Points**

- Where a star-like layout is physically required, use **active RS-485 repeaters, hubs, or isolators**, each of which regenerates the signal and creates a new electrical segment with its own termination.
- **Repeaters** extend node count and distance by splitting the network into separately loaded and terminated segments. They add propagation delay and, for auto-direction repeaters, turnaround uncertainty, which some protocols limit (for example, the number of repeaters in a PROFIBUS line).

### Termination

Termination at both ends absorbs energy and suppresses reflections. The terminating resistor should equal the cable characteristic impedance $Z_0$ (commonly 120 Ω for RS-485 cable).

- With two 120 Ω terminations in parallel, the driver sees a 60 Ω load (plus receiver input resistances), which is why the 54 Ω test load is specified.
- Only the **two end nodes** get a resistor. Intermediate nodes must have termination disabled.
- **AC termination** (a resistor in series with a capacitor, for example 120 Ω and 1 nF) prevents DC current flow through the resistor and avoids interaction with bias networks, at the cost of being effective only for edges faster than the RC time constant.
- Whether termination is required depends on the ratio of cable delay to signal transition time. Termination is recommended for long cables or fast edges, and short, low-speed buses often work unterminated. [Inference] A common guideline is to terminate when the one-way propagation delay exceeds about one-third of the driver's rise time.

The one-way cable delay is:

$$t_{pd} = \frac{L}{v_p}, \qquad v_p = \text{NVP} \times c$$

**Example**

A 200 m cable with NVP = 0.66 and a transceiver with a 20 ns rise time.

$$v_p = 0.66 \times 3\times10^8 = 1.98\times10^8\ \text{m/s}$$



$$t_{pd} = \frac{200}{1.98\times10^8} \approx 1.01\ \mu s$$

**Output**

The one-way delay of about 1 µs is far above one-third of the 20 ns rise time, so this bus must be terminated at both ends. A low-speed (for example, 9600 baud) link with a slow-edge transceiver (rise time in the hundreds of ns) is less sensitive, and termination still helps reliability in noisy plants.

### Fail-Safe Biasing

An RS-485 bus has **no active driver** during idle periods between transmissions (all drivers are tri-stated). Without bias, the differential voltage falls to about 0 V, and receivers may output noise as spurious characters or a false start bit.

- **External bias network:** A pull-up resistor to $V_{CC}$ on line B (idle high side, per convention) and a pull-down resistor to ground on line A, with the two 120 Ω terminations in parallel across the pair. The network should create at least 200 mV of idle differential voltage, and common practice targets 250 to 500 mV or more for margin.
- **Bias location:** Place bias at **one point** on the bus (commonly at the master), not at every node. Multiple bias networks in parallel reduce the effective bias resistance and over-load the bus.
- **Fail-safe receivers:** Many modern transceivers include internal thresholds (for example, −50 mV to −200 mV) that guarantee a logic-high output for open, shorted, or idle inputs, reducing or eliminating the need for external bias. [Inference] Datasheet fail-safe behavior differs, so external bias must be evaluated per part.
- The idle bias voltage is:

$$V_{bias} = V_{CC} \cdot \frac{R_{eq}}{2R_b + R_{eq}}$$

where $R_b$ is each bias resistor and $R_{eq}$ is the parallel combination of the terminations (two 120 Ω resistors gives 60 Ω) and receiver input resistances.

**Example**

A 5 V bus with $R_b = 560\ \Omega$ and two 120 Ω terminations ($R_{eq} \approx 60\ \Omega$, ignoring receiver loading).

$$V_{bias} = 5 \times \frac{60}{2(560) + 60} = 5 \times \frac{60}{1180} \approx 0.254\ \text{V}$$

**Output**

About 254 mV of idle differential bias, only slightly above the 200 mV threshold. Lower bias resistors give more margin but draw more current and reduce the driver's differential swing, so a stronger bias (for example, 390 Ω with these terminations) is often chosen, subject to the 1.5 V minimum driver output into the loaded bus. Actual receiver thresholds vary, so verify by measurement.

### Data Rate and Cable Length

| Cable Length | Approximate Maximum Data Rate |
| --- | --- |
| 12 m (40 ft) | 10 Mb/s |
| 120 m (400 ft) | 1 Mb/s |
| 1200 m (4000 ft) | About 100 kb/s |

The trade-off is roughly $R_{bit} \times L \lesssim 10^8$ b/s·m. These figures assume good-quality 24 AWG twisted pair and a properly terminated bus, and they are guidelines rather than guarantees. Loaded multidrop buses with many nodes and stubs typically achieve less than the point-to-point figures. [Inference]

Practical industrial operating points:

- **Modbus RTU:** Commonly 9600 to 115200 baud, and up to about 1200 m at low rates.
- **PROFIBUS DP:** 9.6 kb/s to 12 Mb/s, with the maximum segment length dropping with speed (for example, about 1200 m at up to 93.75 kb/s, about 100 m at 12 Mb/s, per PROFIBUS specification cable type A).
- **BACnet MS/TP:** Typically 9600 to 115200 baud, and up to 1 Mb/s on some devices.

**Key Points**

- Cable length limits are governed by attenuation, DC loop resistance, and edge degradation. Lower baud rates leave more margin against noise and ground offsets.
- Number of nodes, stub lengths, and cable quality all reduce the practical distance.

### Cabling and Connectors

- **Cable:** Shielded twisted pair, 120 Ω characteristic impedance for RS-485, with low capacitance (about 40 pF/m or less for longer or faster buses). PROFIBUS cable type A is a defined 150 Ω-class cable (135 to 165 Ω) with its own requirements. [Inference] 100 Ω Cat 5e cable is often used in practice and works with appropriate termination, though mismatch with 120 Ω terminations causes minor reflections.
- **Conductors:** Typically 24 AWG. Use larger gauge for very long runs to lower DC loop resistance.
- **Shield and reference:** A third conductor (signal reference/common) is commonly run alongside the pair to keep the common-mode voltage within range. Three-conductor shielded cable (pair plus reference wire plus shield) is widely used.
- **Pair discipline:** A and B must be a single twisted pair through terminals and connectors, and must not be split between pairs.

| Application | Typical Connector |
| --- | --- |
| Modbus RTU devices | Screw terminals, RJ45 (per the Modbus over Serial Line RJ45 pinout, when used), DE-9 |
| PROFIBUS DP | DE-9 (defined pinout: pin 3 B/RxD/TxD-P, pin 8 A/RxD/TxD-N, pin 5 ground, pin 6 +5 V for termination) with bus-terminating switch |
| BACnet MS/TP | Screw terminals |
| DMX512 (RS-485 signaling) | 5-pin XLR (3-pin variants in some equipment) |
| Encoders, drives | M12, DE-9, terminal blocks |

**Key Points**

- Many connectors provide only screw terminals labeled A/B or +/−, with inconsistent polarity naming. When links fail, checking polarity is a routine first step.
- PROFIBUS DE-9 connectors integrate a **switchable termination network** (terminating resistors and bias) that powers from pin 6 (+5 V) and pin 5 (ground), so the connector at the segment end must be powered.

### Grounding, Shielding, and Isolation

- **Common-mode limit:** The receiver tolerates −7 V to +12 V common-mode. Ground-potential differences between distant nodes, plus induced noise and transients, can exceed this and cause errors or damage.
- **Reference conductor:** A dedicated common conductor keeps node grounds close in potential, but connecting separately grounded systems directly creates ground-loop current. A current-limiting resistor (commonly around 100 Ω) in the reference lead at each node limits ground-loop current while still holding the common-mode voltage in range. [Inference] Practice varies, and isolated transceivers are a more robust solution.
- **Isolation:** Isolated RS-485 transceivers (digital isolator plus isolated DC-DC power) break ground loops and tolerate large ground-potential differences. Isolation is recommended between buildings, different power systems, and near drives or motors, and is often built into industrial gateways and converters.
- **Shield termination:** Options include grounding at one end only, grounding at both ends (with proper equipotential bonding), or grounding at one end and capacitively coupling the other for high frequency. [Inference] The correct choice depends on the site's bonding system and the installation standard, so the applicable guidelines (for example, TIA TSB-89 or the protocol installation guide) govern.
- **Routing:** Separate the RS-485 cable from power cabling, VFD output cables, and other noise sources, and cross at right angles when unavoidable.
- **Protection:** TVS diodes, gas discharge tubes, and series resistors or PTC devices protect against ESD, surge, and lightning-induced transients. Industrial-grade transceivers provide ±15 kV HBM ESD protection (and some ±30 kV or higher) on bus pins, but external surge protection is needed for field-exposed cable runs.

### Direction Control and Bus Access

Because two-wire RS-485 is half-duplex, the driver of each node must be **enabled only while that node transmits**.

#### Direction Control Methods

| Method | Description | Notes |
| --- | --- | --- |
| Software GPIO control | The host drives DE/RE from a GPIO, asserting before the first bit and releasing after the last stop bit | Must account for UART transmit-shift-register empty status, since releasing too early truncates the last byte |
| Hardware auto-direction (UART RS-485 mode) | UART peripheral asserts DE automatically for the frame duration (common in microcontrollers with an RS-485 driver-enable output) | Most accurate timing |
| Automatic direction converters | Circuit or IC senses the transmit line and enables the driver | Convenient for USB and RS-232 converters, but timing can be less precise at some baud rates |
| Send-data-control (SDC) in converters | Timing-based enable with fixed hold time | Baud-rate dependent behavior |

**Key Points**

- **Turnaround time:** After a slave finishes transmitting, the master must wait until the driver has disabled and the bus has settled before sending again, and a slave must not begin replying before the master's driver is released. Protocols specify minimum inter-frame delays (for example, Modbus RTU uses a silent interval of 3.5 character times between frames).
- **Bus contention:** A node whose driver stays enabled (stuck enable, software fault) blocks the entire bus. Drivers must be disabled by default at power-up, and contention protection (thermal shutdown, current limiting) prevents damage.
- **Echo:** In half-duplex mode with /RE and DE tied together, the receiver is disabled while transmitting. If the receiver is left enabled, the node hears its own transmission (echo), which software must discard.

```mermaid
sequenceDiagram
    participant M as Master
    participant S1 as Slave 1
    participant S2 as Slave 2
    M->>M: Enable driver (DE high)
    M->>S1: Request frame (all nodes receive)
    M->>M: Release driver after last stop bit
    S1->>S1: Enable driver after turnaround delay
    S1->>M: Response frame
    S1->>S1: Release driver
    Note over S2: Ignores frame addressed to Slave 1
```

#### Medium Access Methods

- **Master/slave polling:** One master initiates every transaction, and only the addressed slave replies (Modbus RTU, many PLC serial protocols). Deterministic and simple, with no collisions if the protocol is obeyed.
- **Token passing:** Masters pass a token to grant transmit rights (PROFIBUS DP multi-master, BACnet MS/TP). Slaves respond only when polled.
- **Multi-master with collision handling:** Some proprietary protocols use CSMA-like methods with collision detection by read-back or arbitration. [Inference] These require careful timing, and contention can corrupt frames.
- **Event or broadcast messages:** Some protocols allow unsolicited or broadcast messages, and these need explicit arbitration rules.

### Protocols Commonly Carried on RS-485 Multidrop

| Protocol | Access Method | Typical Node Limit | Notes |
| --- | --- | --- | --- |
| Modbus RTU | Master/slave polling | 247 slave addresses (32 devices per unloaded segment unless repeaters or low-UL parts) | Frame delimiting by 3.5-character silence, CRC-16 |
| Modbus ASCII | Master/slave polling | Same as RTU | ASCII framing with LRC |
| PROFIBUS DP | Token passing (multi-master) plus polling | 32 per segment, 126 addresses total using repeaters | 9.6 kb/s to 12 Mb/s, defined cable and connectors |
| BACnet MS/TP | Token passing among masters | 127 masters, up to 32 devices per segment (more with low-load parts) | Common in building automation |
| DMX512 | Unidirectional broadcast | 32 devices per line (up to 512 channels) | Single driver, entertainment lighting (RS-485 signaling, daisy-chain) |
| DF1 (multidrop), Johnson Controls N2, and other vendor buses | Vendor-specific | Vendor-specific | Vendor documentation governs |

Values above are typical and depend on the specification edition and product, so protocol documents govern. [Inference]

### Design Procedure

1. **Define requirements:** Node count, data rate, total trunk length, environment (noise, ground potential differences), and protocol.
2. **Choose the topology:** Linear daisy-chain trunk with two terminations. Plan repeaters or isolated hubs if a star or long branches are unavoidable.
3. **Select transceivers:** Choose supply voltage (3.3 V or 5 V), data rate, fractional unit load, ESD and surge rating, fail-safe receiver, and isolation as required.
4. **Choose cable:** Shielded twisted pair with a reference conductor, 120 Ω (or protocol-mandated impedance), and low capacitance.
5. **Calculate loading:** Sum unit loads (including terminations and bias) and confirm within the driver capability.
6. **Terminate and bias:** Terminate the two ends, and place bias at one point unless fail-safe receivers make it unnecessary.
7. **Plan grounding and isolation:** Add the reference conductor with limiting resistors, or use isolated transceivers, and choose a shield termination scheme consistent with site bonding.
8. **Add protection:** TVS and surge protection matched to the environment.
9. **Set direction control and timing:** Choose hardware auto-direction where possible and confirm turnaround times against the protocol.
10. **Verify:** Measure idle bias voltage, differential swing, edge quality at the far end, and run a long-duration error test with all nodes active. Record a baseline.

### Troubleshooting

| Symptom | Possible Cause | Investigation |
| --- | --- | --- |
| No communication with any node | A/B polarity reversed, wrong baud or parity settings, driver stuck disabled, missing power | Check polarity at the master, serial settings, and DE control, and measure idle voltage |
| One node fails, others fine | Wrong address, polarity swap at that node, stub too long, damaged transceiver | Verify address and wiring, shorten the stub, and swap the transceiver or node |
| Entire bus dead after adding a node | Node holds its driver enabled (contention), or the node shorts the bus | Disconnect nodes one at a time to find the offender |
| Garbage characters or false frames on idle | No fail-safe bias, floating inputs, missing termination | Add bias at one point, verify termination, and check idle differential voltage |
| Works at low baud, fails at high baud | Missing termination, long stubs, capacitive loading, excessive length | Terminate both ends, shorten stubs, lower the baud rate, and use low-capacitance cable |
| Intermittent errors near motors or drives | Common-mode noise, ground potential difference, poor shield termination | Add isolation, improve bonding and shield termination, and re-route cable |
| Truncated last byte of transmissions | Driver released too early | Delay release until the UART shift register is empty, or use hardware auto-direction |
| Slave replies collide or overlap | Slave turnaround too short, duplicate addresses | Check addressing and the response delay settings |
| Reflections visible on oscilloscope | Termination missing, wrong value, at intermediate nodes, or long stubs | Terminate the ends only, match to cable impedance, and shorten stubs |
| Transceiver damaged repeatedly | Overvoltage, ground-potential difference, surge | Fit isolation and protection, and measure common-mode voltage |
| Excessive current draw or weak signal | Too many terminations (more than two), multiple bias networks, or overloaded bus | Remove extra terminations and bias, and recompute unit loads |

**Measurement procedure**

1. With power off, measure resistance across A and B at the bus. With two 120 Ω terminations the reading is about 60 Ω (lower with receiver loading). About 120 Ω indicates one termination is missing, and a very high value indicates none.
2. With the bus idle and powered, measure $V_A - V_B$. It should be at least 200 mV in the idle polarity (commonly more than 250 mV with external bias).
3. Measure each conductor to the reference to confirm the common-mode voltage lies within −7 V to +12 V.
4. During a transaction, use an oscilloscope (differential probe or two channels with the math difference function) at both the transmitting node and the farthest node. Look for clean edges, at least 1.5 V swing, and no ringing.
5. Check that only one driver is active at a time by observing DE timing or bus activity.
6. Log CRC or framing error counts over time and correlate with machine operation.

**Recommended practices**

- Use a linear daisy-chain trunk, terminate only the two ends, and keep stubs short.
- Apply bias at one location, or use fail-safe transceivers, and verify the idle voltage by measurement.
- Use fractional-unit-load, fail-safe, ESD-protected, contention-protected transceivers for new designs.
- Use isolated transceivers across separate power systems and in noisy areas.
- Use one twisted pair for the signal, plus a reference conductor and a shield, and follow a consistent polarity and color-coding convention across the installation.
- Use hardware direction control where possible and follow the protocol's turnaround timing.
- Document addresses, baud rate, parity, termination and bias locations, and cable topology.
- Keep spare terminating resistors, a bus tester or RS-485 protocol analyzer, and a documented baseline.

**Conclusion**

RS-485 extends balanced differential signaling to multipoint operation, supporting multiple drivers and receivers on one twisted pair through tri-state drivers, a −7 V to +12 V common-mode range, ±200 mV receiver sensitivity, and a minimum 1.5 V driver output into a 54 Ω load. It is the physical layer behind Modbus RTU, PROFIBUS DP, BACnet MS/TP, and many other industrial multidrop buses. Reliable networks depend on a linear trunk with termination at both ends, short stubs, a single bias point (or fail-safe transceivers), proper loading within the unit-load budget, controlled common-mode voltage through a reference conductor or isolation, correct shield termination and surge protection, and disciplined driver-enable timing and medium access at the protocol layer. Achievable distance, speed, and node count vary with cable, transceivers, topology, and environment, so the protocol specification, transceiver datasheets, and measurement should govern the final design.

**Related Topics**

- RS-485 bus biasing, termination networks, and AC termination design
- Modbus RTU framing, timing, and addressing over RS-485
- PROFIBUS DP physical layer: cable type A, connectors, repeaters, and segment limits
- BACnet MS/TP token passing and timing
- Galvanic isolation and isolated RS-485 transceivers
- Transmission line effects: characteristic impedance, reflections, and stub limits
- Surge, ESD, and lightning protection for RS-485 field wiring
- RS-485 repeaters, hubs, and fiber-optic serial extenders
- Serial-to-Ethernet gateways and device servers with RS-485 ports
- UART hardware auto-direction control and turnaround timing