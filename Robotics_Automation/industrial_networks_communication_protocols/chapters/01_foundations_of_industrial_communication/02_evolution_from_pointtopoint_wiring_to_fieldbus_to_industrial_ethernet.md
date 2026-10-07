## Evolution from Point-to-Point Wiring to Fieldbus to Industrial Ethernet


### Overview

Industrial communication has moved through three broad architectural generations, each driven by the cost, reliability, and information demands of the era:

1. **Point-to-point wiring**: one dedicated conductor pair (or set) per signal, typically the 4–20 mA analog current loop or discrete 24 VDC/120 VAC I/O.
2. **Fieldbus**: a shared digital serial bus connecting many devices over a single cable, with cyclic and acyclic data exchange.
3. **Industrial Ethernet**: IEEE 802.3-based networks adapted with deterministic, real-time extensions and application-layer protocols for automation.

These generations overlap in practice. Brownfield plants commonly run all three at once, joined by gateways.

**Key Points**

- Each generation increased the ratio of *information per cable* while decreasing the ratio of *copper per signal*.
- The shift is from *signal transport* (a voltage or current represents one value) to *message transport* (frames carry many values plus diagnostics).
- Determinism, not raw bandwidth, has historically been the deciding technical criterion for control networks.

### Timeline

```mermaid
timeline
    title Evolution of Industrial Communication
    1950s-1960s : Pneumatic 3-15 psi signals
                : Relay logic, hardwired panels
    1960s-1970s : 4-20 mA analog current loop
                : Discrete I/O to PLCs (Modicon 084, 1969)
    1979-1980s : Modbus RTU serial (Modicon)
               : HART overlay on 4-20 mA
    1980s-1990s : Proprietary and open fieldbuses
                : PROFIBUS, FOUNDATION Fieldbus, DeviceNet, CAN-based buses
    1990s-2000s : Ethernet enters the plant floor
                : Modbus TCP, EtherNet/IP, PROFINET, EtherCAT, POWERLINK
    2010s-present : Convergence and TSN
                  : OPC UA, TSN, Single Pair Ethernet, APL
```

### Generation 1: Point-to-Point Wiring

#### Architecture

Every sensor, actuator, and status signal has its own dedicated wiring run back to a central controller, marshalling cabinet, or control room. Field devices connect through terminal blocks and marshalling panels to I/O cards installed in a PLC or DCS rack.

```mermaid
flowchart LR
    S1[Sensor 1] -- "2 wires" --> IO[I/O Card Channel 1]
    S2[Sensor 2] -- "2 wires" --> IO2[I/O Card Channel 2]
    S3[Sensor 3] -- "2 wires" --> IO3[I/O Card Channel 3]
    A1[Actuator 1] -- "2 wires" --> IO4[I/O Card Channel 4]
    IO --> PLC[(PLC / DCS Backplane)]
    IO2 --> PLC
    IO3 --> PLC
    IO4 --> PLC
```

#### The 4–20 mA Current Loop

The dominant analog standard encodes a process variable as a current between 4 mA (0% of span) and 20 mA (100% of span). The "live zero" at 4 mA distinguishes a valid minimum reading from a broken wire (0 mA).

The engineering value is recovered by linear scaling:

$$PV = PV_{min} + \frac{I - 4}{16}\left(PV_{max} - PV_{min}\right)$$

where $I$ is the loop current in mA.

**Example**

A pressure transmitter is ranged 0–10 bar and reads 12 mA:

$$PV = 0 + \frac{12 - 4}{16}(10 - 0) = 5\ \text{bar}$$

A reading below roughly 3.6 mA or above roughly 21 mA is commonly treated as a fault by NAMUR NE43-style conventions (exact thresholds vary by vendor and configuration).

Loop compliance is checked with Ohm's law. The supply voltage must cover the transmitter minimum operating voltage plus the drop across all series resistances:

$$V_{supply} \ge V_{tx,min} + I_{max}\left(R_{load} + R_{wire}\right)$$

**Example**

With a 24 V supply, a transmitter minimum of 10.5 V, a 250 Ω receiver resistor, and 50 Ω of wire, at $I_{max} = 20\ \text{mA}$:

$$V_{required} = 10.5 + 0.020(250 + 50) = 16.5\ \text{V} \le 24\ \text{V}$$

The loop has adequate headroom.

#### Discrete Signals

On/off devices (limit switches, push buttons, solenoids, contactor coils) use 24 VDC, 120 VAC, or 230 VAC. Each signal needs at least one conductor plus a shared common or return.

#### Strengths

- Conceptually simple and easy to troubleshoot with a multimeter.
- Inherently deterministic: the signal is continuous, with no protocol latency.
- Very high noise immunity for current signals over long runs.
- No software stack, addressing, or configuration on the device.
- Mature intrinsic-safety practice (barriers, isolators) for hazardous areas.

#### Limitations

| Limitation | Consequence |
| --- | --- |
| One signal per wire pair | Large cable counts, heavy cable trays, big marshalling cabinets |
| Labor-intensive installation | Each termination is a cost and a potential failure point |
| Single value per loop | No diagnostics, device identity, or configuration data |
| Difficult modification | Adding or moving a device means new home-run cabling |
| Analog accuracy limits | Resolution and accuracy bounded by DAC/ADC and loop calibration |

#### HART: Digital Overlay on Analog

Highway Addressable Remote Transducer (HART) superimposes a digital signal on the 4–20 mA loop using Frequency Shift Keying (FSK) per the Bell 202 standard: 1200 Hz represents a logic 1 and 2200 Hz a logic 0, at 1200 bit/s. Because the FSK signal averages to zero over time, it does not disturb the analog measurement.

This provided the first path to retrieving diagnostics and configuration over existing wiring without abandoning the analog loop, and it remains widely deployed as a bridge technology.

### Generation 2: Fieldbus

#### Motivation

The drivers for fieldbus were economic and informational:

- Reduce wiring cost by replacing many home runs with a shared trunk and short drops.
- Move from one process value per pair to multiple variables, status, and diagnostics per device.
- Enable device-level configuration, parameterization, and asset management from a central engineering tool.
- Improve accuracy by digitizing at the device rather than transmitting analog signals over long distances.

#### Architecture

Devices attach to a shared multidrop serial medium. Common topologies include bus with drop lines (spurs), daisy chain, tree, and ring. A master (or scheduler) coordinates access.

```mermaid
flowchart TD
    PLC[PLC / Controller with Fieldbus Master Card] --- T1((Trunk Cable))
    T1 --- D1[Drive]
    T1 --- D2[Remote I/O Block]
    T1 --- D3[Valve Terminal]
    T1 --- D4[Transmitter]
    T1 --- TR[Terminator]
```

#### Representative Fieldbus Technologies

| Fieldbus | Origin / Typical Domain | Physical Layer | Access Method | Typical Speeds |
| --- | --- | --- | --- | --- |
| Modbus RTU | Modicon, general automation | RS-485 (or RS-232) | Master/slave polling | 1.2 kbit/s to 115.2 kbit/s |
| PROFIBUS DP | Siemens-led, factory automation | RS-485 | Token passing between masters plus master/slave | 9.6 kbit/s to 12 Mbit/s |
| PROFIBUS PA | Process automation | MBP (IEC 61158-2), 31.25 kbit/s | Same protocol family, intrinsically safe capable | 31.25 kbit/s |
| FOUNDATION Fieldbus H1 | Process automation | IEC 61158-2, 31.25 kbit/s | Scheduled (Link Active Scheduler) plus unscheduled | 31.25 kbit/s |
| DeviceNet | Rockwell/ODVA, device level | CAN | CAN arbitration (CSMA/NBA) | 125, 250, 500 kbit/s |
| CANopen | Motion, embedded systems | CAN | CAN arbitration | Up to 1 Mbit/s |
| AS-Interface | Sensor/actuator level | Unshielded 2-wire, power and data | Master/slave cyclic polling | About 167 kbit/s |
| CC-Link | Mitsubishi, Asia-centric factory automation | RS-485 based | Master/slave cyclic | Up to 10 Mbit/s |
| INTERBUS | Phoenix Contact | RS-485 based | Summation-frame ring | 500 kbit/s |

Speeds listed are representative and vary by variant, cable length, and version.

#### Physical Layer Considerations

For RS-485 based buses the electrical characteristics follow TIA/EIA-485: differential signaling, up to 32 unit loads per segment (more with high-impedance transceivers), and a maximum length that trades off against baud rate. The relationship is roughly inverse, commonly quoted as about 1200 m at low baud rates and on the order of 100 m at 12 Mbit/s [Inference: exact figures depend on cable quality and are quoted differently across vendors].

Key installation rules:

- Terminate both ends of the trunk with a resistor matched to the cable characteristic impedance (commonly 120 Ω for RS-485).
- Keep spur (stub) lengths short, especially at high baud rates, to limit reflections.
- Use shielded twisted pair with correct shield grounding.

The propagation delay contributes to bus timing limits:

$$t_{prop} = \frac{L}{v_p}, \quad v_p = k \cdot c$$

where $L$ is cable length, $c$ is the speed of light, and $k$ is the velocity factor (commonly around 0.6 to 0.7 for typical cable).

#### Cyclic and Acyclic Communication

Fieldbuses distinguish two data classes:

- **Cyclic (process data)**: small, time-critical I/O exchanged at a fixed or polled rate.
- **Acyclic (parameter/diagnostic data)**: configuration, alarms, and asset data exchanged on demand.

**Example: Cycle-time estimate for polled master/slave**

For a master polling $N$ slaves, where each transaction takes $t_{tx}$ and the master adds a turnaround $t_{turn}$:

$$t_{cycle} \approx N \cdot (t_{tx} + t_{turn})$$

For $N = 20$, $t_{tx} = 0.4\ \text{ms}$, $t_{turn} = 0.1\ \text{ms}$:

$$t_{cycle} \approx 20 \times 0.5\ \text{ms} = 10\ \text{ms}$$

This shows why cycle time grows linearly with node count on polled buses.

#### Standardization and the "Fieldbus War"

Multiple incompatible fieldbuses emerged, each backed by different vendors and regions. The IEC 61158 (fieldbus protocol specifications) and IEC 61784 (communication profile sets) standards ended up containing many profiles side by side rather than a single unified bus. Practitioners often refer to this fragmentation as the "fieldbus war."

#### Strengths

- Significant cable and installation savings versus home-run wiring.
- Rich diagnostics and remote parameterization.
- Digital accuracy without repeated D/A and A/D conversion.
- Deterministic behavior on well-designed master/slave or scheduled buses.
- Bus-powered variants (PROFIBUS PA, FOUNDATION Fieldbus H1, AS-Interface) simplify field wiring.

#### Limitations

- Low bandwidth relative to modern data demands, especially on process-oriented buses (31.25 kbit/s).
- Fragmentation and vendor lock-in: separate tools, gateways, and expertise per bus.
- Specialized, often expensive interface hardware and ASICs.
- Limited integration with enterprise IT and no native support for standard IP services.
- Topology and segment-length constraints, plus terminations that are a common source of faults.

### Generation 3: Industrial Ethernet

#### Motivation

Several forces pushed control networks toward Ethernet:

- **Bandwidth**: 10 Mbit/s to 100 Mbit/s, then 1 Gbit/s and beyond, far exceeding fieldbus rates.
- **Commodity economics**: widely available silicon, switches, and cabling, plus a large talent pool.
- **IT/OT convergence**: use of TCP/IP, web servers, SNMP, and common security tooling on the plant floor.
- **Vertical integration**: a single technology from sensors to enterprise systems.

#### The Determinism Problem

Classic shared-medium Ethernet used CSMA/CD (Carrier Sense Multiple Access with Collision Detection) with binary exponential backoff. Collisions introduce nondeterministic delay, which is unacceptable for hard real-time control.

The expected number of retransmission slots after the $n$-th collision is drawn from $\{0, 1, \ldots, 2^{\min(n,10)} - 1\}$, so worst-case delay is probabilistic rather than bounded.

Two developments largely removed the collision problem:

1. **Full-duplex switched Ethernet** eliminates collisions because each link is a dedicated point-to-point pair with independent transmit and receive paths.
2. **Priority mechanisms** such as IEEE 802.1Q VLAN priority tagging (802.1p Class of Service) give time-critical frames precedence at switch egress queues.

Even so, switches introduce queuing delay, so worst-case latency depends on traffic load and frame sizes. Hard real-time systems therefore add further mechanisms, described next.

#### Real-Time Ethernet Approaches

Industrial Ethernet variants are commonly grouped by how they achieve real-time behavior.

```mermaid
flowchart TD
    E[Standard Ethernet IEEE 802.3] --> C1[Class A: TCP/UDP over standard stack]
    E --> C2[Class B: Priority tagging plus optimized stack]
    E --> C3[Class C: Modified MAC / hardware support]
    C1 --> M1[Modbus TCP, EtherNet/IP explicit messaging]
    C2 --> M2[EtherNet/IP implicit I/O via CIP over UDP, PROFINET RT]
    C3 --> M3[PROFINET IRT, EtherCAT, POWERLINK, SERCOS III]
```

| Approach | Mechanism | Examples |
| --- | --- | --- |
| Standard stack (soft real-time) | Uses TCP/UDP over IP with prioritization; timing in the millisecond range | Modbus TCP, EtherNet/IP (CIP) |
| Optimized stack / bypass | Real-time frames bypass parts of the IP stack using a dedicated EtherType or UDP fast path, with 802.1p priority | PROFINET RT |
| Hardware-assisted / scheduled | Time-slotted or on-the-fly processing in dedicated hardware for microsecond-scale cycles | PROFINET IRT, EtherCAT, POWERLINK, SERCOS III |

Cycle times reported by vendors range from a few hundred microseconds to tens of milliseconds depending on protocol and configuration [Unverified: exact figures vary by node count, payload size, and implementation].

#### Representative Industrial Ethernet Protocols

| Protocol | Steward / Origin | Key Mechanism |
| --- | --- | --- |
| Modbus TCP | Modbus Organization | Modbus application PDU encapsulated in TCP, port 502 |
| EtherNet/IP | ODVA (Rockwell-led) | Common Industrial Protocol (CIP) over TCP (explicit) and UDP (implicit I/O) |
| PROFINET | PI (PROFIBUS & PROFINET International), Siemens-led | PROFINET RT and IRT profiles on top of IEEE 802.3 |
| EtherCAT | Beckhoff / EtherCAT Technology Group | Master sends one frame that passes through every slave, which reads and writes data on the fly |
| POWERLINK | B&R / EPSG | Time-slotted polling on standard Ethernet hardware |
| SERCOS III | SERCOS International | Ring/line topology for motion control with cyclic communication |
| CC-Link IE | CLPA / Mitsubishi | Gigabit-class deterministic Ethernet |

**Example: EtherCAT on-the-fly processing**

In EtherCAT, a single Ethernet frame traverses all slaves in a logical ring. Each slave's hardware extracts its outputs and inserts its inputs as the frame passes, adding only a small forwarding delay per node. The approximate cycle time is:

$$t_{cycle} \approx t_{frame} + N \cdot t_{fwd} + t_{return}$$

where $t_{frame}$ is the frame transmission time, $t_{fwd}$ the per-slave forwarding delay, and $N$ the number of slaves. With many nodes in a single frame, this yields cycle times far shorter than one-frame-per-device polling.

#### Frame Transmission Time

The time to transmit a frame is:

$$t_{frame} = \frac{8 \cdot (L_{payload} + L_{overhead})}{R}$$

where $R$ is the link rate in bit/s.

**Example**

A minimum-size Ethernet frame is 64 bytes plus 8 bytes preamble/SFD plus a 12-byte inter-frame gap, i.e. 84 bytes on the wire. At 100 Mbit/s:

$$t_{frame} = \frac{8 \times 84}{100 \times 10^{6}} = 6.72\ \mu\text{s}$$

At 1 Gbit/s this drops to $0.672\ \mu\text{s}$.

#### Network Topologies

Industrial Ethernet supports more topologies than classic buses:

- **Star** (switch-centered): the default for standard Ethernet.
- **Line/daisy chain** (device with embedded switch): reduces cabling, used by PROFINET, EtherCAT, and EtherNet/IP.
- **Ring**: provides media redundancy. Protocols include MRP (Media Redundancy Protocol), DLR (Device Level Ring), and HSR/PRP (High-availability Seamless Redundancy / Parallel Redundancy Protocol, IEC 62439-3).
- **Tree/hybrid**: combinations for plant-scale networks.

**Key Points**

- Line topology with embedded switches recovers much of the cabling economy of fieldbus.
- Ring redundancy protocols trade recovery time for complexity: MRP is specified with recovery times on the order of tens to hundreds of milliseconds, while HSR/PRP provide zero-time recovery through frame duplication.

#### Physical Layer

- **Copper**: 100BASE-TX and 1000BASE-T over Cat5e/Cat6 with RJ45 or, in harsh environments, M12 connectors (D-coded for 100 Mbit/s, X-coded for 1 Gbit/s). Maximum channel length is 100 m per segment.
- **Fiber**: multimode or single-mode for long distances, EMI immunity, and galvanic isolation.
- **Ruggedization**: extended temperature range, DIN-rail mounting, IP65/IP67 connectors, redundant power inputs.

#### Emerging Convergence Technologies

**Time-Sensitive Networking (TSN)**

TSN is a set of IEEE 802.1 standards that add deterministic, bounded-latency behavior to standard Ethernet, allowing real-time and best-effort traffic to share one network. Key mechanisms include:

- **IEEE 802.1AS**: time synchronization (generalized Precision Time Protocol profile).
- **IEEE 802.1Qbv**: time-aware shaper using gate control lists to reserve transmission windows.
- **IEEE 802.1Qbu / 802.3br**: frame preemption to let urgent frames interrupt long ones.
- **IEEE 802.1CB**: frame replication and elimination for redundancy.
- **IEEE 802.1Qci**: per-stream filtering and policing.

**OPC UA**

OPC Unified Architecture is a platform-independent, service-oriented interoperability standard with an information modeling layer. Extended with pub/sub (including over TSN), it targets vendor-neutral controller-to-controller and controller-to-cloud communication.

**Single Pair Ethernet (SPE) and Ethernet-APL**

IEEE 802.3cg defines 10 Mbit/s over a single twisted pair (10BASE-T1L, up to 1000 m), and Ethernet-APL (Advanced Physical Layer) builds on it for intrinsically safe, power-over-data field devices in hazardous process areas, aiming to bring Ethernet to the sensor level and displace 4–20 mA/HART and PROFIBUS PA/FOUNDATION Fieldbus H1 in new installations.

#### Strengths

- High bandwidth supports rich data, diagnostics, video, and web services on one network.
- Standard, low-cost infrastructure and tooling.
- Flexible topologies and straightforward IT integration.
- Multiple protocols can coexist on one physical network (subject to traffic engineering).

#### Limitations

- Determinism requires careful design; standard Ethernet alone does not guarantee bounded latency.
- Multiple competing industrial Ethernet protocols recreate a fragmentation problem similar to fieldbus.
- Cybersecurity exposure increases with IT connectivity, requiring segmentation, firewalls, and standards such as IEC 62443.
- Power-over-bus and intrinsic safety at the field level are harder than in dedicated fieldbuses, motivating SPE and APL.
- Lifecycle mismatch: IT hardware refreshes faster than typical plant equipment lifecycles.

### Comparative Analysis

| Attribute | Point-to-Point | Fieldbus | Industrial Ethernet |
| --- | --- | --- | --- |
| Signal type | Analog current/voltage, discrete | Digital serial messages | Digital Ethernet frames |
| Devices per cable | 1 | Typically 32 to 126 per segment (varies) | Effectively unlimited via switches |
| Typical bandwidth | N/A (continuous signal) | 9.6 kbit/s to 12 Mbit/s | 10 Mbit/s to 10 Gbit/s+ |
| Diagnostics | None (or HART overlay) | Good | Extensive |
| Determinism | Inherent | Good (protocol-dependent) | Achievable with RT/TSN extensions |
| Wiring cost | High | Medium | Low to medium |
| IT integration | None | Via gateways | Native |
| Standardization | Mature (4–20 mA) | Fragmented (IEC 61158/61784) | Multiple profiles (IEC 61784-2), TSN converging |
| Commissioning effort | Simple, physical | Moderate, configuration tools | Moderate, network engineering skills |

```mermaid
flowchart LR
    G1["Point-to-Point<br/>1 signal per wire pair<br/>No diagnostics"] --> G2["Fieldbus<br/>Shared serial trunk<br/>Diagnostics, low bandwidth"]
    G2 --> G3["Industrial Ethernet<br/>Switched, high bandwidth<br/>IT/OT convergence"]
    G3 --> G4["TSN + OPC UA + APL<br/>Converged deterministic<br/>vendor-neutral"]
```

### Wiring Cost Illustration

A simplified comparison for a machine with 40 I/O points spread over 60 m:

**Point-to-point**

Each point needs its own pair: 40 pairs × 60 m = 2400 pair-meters, plus 80 terminations at the cabinet and 80 at the field end.

**Fieldbus or Industrial Ethernet with remote I/O**

One trunk of about 60 m connects, say, four remote I/O blocks of 10 points each. Field devices connect to the nearest block over short sensor cables (assume 3 m each): 120 m of short cables plus 60 m of trunk.

$$\text{Cable saving} \approx 1 - \frac{60 + 120}{2400} \approx 92.5\%\ \text{of pair-meters}$$

[Inference: this is an illustrative model. Real savings depend on conductor counts, sensor cable types, and the cost of the network hardware, which offsets part of the wiring saving.]

### Migration Strategies

Real plants rarely replace everything at once. Common coexistence patterns:

1. **Gateways and protocol converters**: bridge a legacy fieldbus (e.g., PROFIBUS DP) to an Ethernet backbone (e.g., PROFINET) using a proxy device, preserving existing field devices.
2. **Remote I/O over Ethernet**: keep conventional point-to-point wiring locally at a remote I/O rack, then connect the rack to the controller over industrial Ethernet.
3. **Analog overlay retention**: keep 4–20 mA/HART loops and add wireless or multiplexed HART gateways for diagnostics without rewiring.
4. **IO-Link**: a point-to-point digital link (IEC 61131-9) for sensors and actuators, connected through IO-Link masters to a fieldbus or Ethernet upstream. It illustrates that the point-to-point concept persists at the lowest level.
5. **Greenfield choice**: new installations typically specify Ethernet-based systems, with APL for hazardous-area process instrumentation.

**Example: Migration decision checklist**

- Inventory existing devices and protocols.
- Identify which devices have a supported Ethernet successor.
- Determine timing requirements (cycle time, jitter) per control loop.
- Decide on network segmentation and cybersecurity zoning.
- Plan staged cutover with rollback capability.
- Confirm lifecycle and spare-parts availability for legacy segments.

### Design Considerations Across Generations

| Concern | Point-to-Point | Fieldbus | Industrial Ethernet |
| --- | --- | --- | --- |
| Fault isolation | Single failure affects one signal | A shorted trunk can take down the whole segment | Switch/port failure isolates part of the network; redundancy possible |
| Troubleshooting tools | Multimeter, loop calibrator | Bus analyzers, configuration tools | Packet capture (e.g., Wireshark), managed-switch diagnostics |
| Skills required | Instrumentation technician | Fieldbus specialist | Network engineer plus controls engineer |
| Security | Physical only | Largely security-by-obscurity | Requires deliberate defense in depth |
| Scalability | Poor | Limited by segment | High |

### Conclusion

The progression from point-to-point wiring to fieldbus to industrial Ethernet reflects a steady move from carrying *signals* to carrying *information*. Point-to-point wiring offers simplicity and inherent determinism at the price of cabling volume and no diagnostics. Fieldbus reduced wiring and added digital diagnostics but fragmented into many incompatible systems with limited bandwidth. Industrial Ethernet delivers bandwidth, standard infrastructure, and IT integration, while TSN, OPC UA, and Ethernet-APL aim to resolve its remaining gaps in determinism, interoperability, and field-level reach. Because plants are long-lived, all three generations continue to coexist, and practitioners need to understand the strengths, limits, and interconnection methods of each.

### Related Topics

- 4–20 mA loop design, HART, and intrinsic safety fundamentals
- RS-485 physical layer design, termination, and grounding
- PROFIBUS DP/PA architecture and diagnostics
- FOUNDATION Fieldbus H1 scheduling (Link Active Scheduler)
- CAN bus arbitration, DeviceNet, and CANopen
- Modbus RTU/ASCII/TCP protocol details
- EtherNet/IP and the Common Industrial Protocol (CIP)
- PROFINET RT/IRT and conformance classes
- EtherCAT distributed clocks and mailbox protocols
- IEEE 802.1 Time-Sensitive Networking (TSN) standards
- OPC UA information modeling and Pub/Sub
- Ethernet-APL and Single Pair Ethernet
- Media redundancy protocols (MRP, DLR, HSR, PRP)
- Industrial network cybersecurity and IEC 62443
- IO-Link sensor/actuator communication
- Gateway design and brownfield migration planning