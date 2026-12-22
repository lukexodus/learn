## Protocol Selection Criteria


### Overview

Selecting a fieldbus or Industrial Ethernet protocol is an engineering decision that determines how a PLC system exchanges data with field devices, drives, other controllers, and higher-level IT systems. The protocol affects achievable control performance, device availability, wiring cost, diagnostics, safety architecture, cybersecurity posture, and the maintenance burden over the plant's lifetime (often 15–25 years).

No single protocol is best for every application. The correct choice emerges from a structured comparison of **application requirements** against **protocol capabilities**, filtered by **ecosystem constraints** (the controller vendor, installed base, and regional support). This reference covers the criteria, the quantitative methods, the characteristics of the major protocols, and a repeatable decision process.

**Scope:** Behavior, limits, and figures vary by protocol version, vendor implementation, and device. Treat the numbers below as typical values and verify them against datasheets and the relevant specifications.

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| **Fieldbus** | A digital, serial, multi-drop (or daisy-chained) industrial network that replaces point-to-point 4–20 mA and discrete wiring (for example, PROFIBUS, DeviceNet, CANopen, FOUNDATION Fieldbus). |
| **Industrial Ethernet** | Ethernet-based protocols adapted for automation, using standard or modified Ethernet hardware (for example, PROFINET, EtherNet/IP, EtherCAT, POWERLINK, SERCOS III, CC-Link IE). |
| **Cyclic data** | Process data exchanged at a fixed period (for example, I/O values and setpoints). |
| **Acyclic data** | Data exchanged on demand (parameters, diagnostics, device identity, firmware). |
| **Update time / cycle time** | The period at which a device's data is refreshed on the network. In EtherNet/IP this is configured as the Requested Packet Interval (RPI). In PROFINET it derives from the send clock and reduction ratio. |
| **Determinism** | The property that a message is delivered within a known, bounded time. |
| **Jitter** | The variation of the actual transmission or delivery time around its nominal value. |
| **Conformance / certification** | A formal test by the technology organization (for example, PI for PROFIBUS/PROFINET, ODVA for EtherNet/IP and DeviceNet, ETG for EtherCAT) confirming interoperability. |
| **Device description file** | A machine-readable file used by the engineering tool: GSD/GSDML (PROFIBUS/PROFINET), EDS (EtherNet/IP, DeviceNet, CANopen), ESI (EtherCAT). |

### Selection Workflow

```mermaid
flowchart TD
    A["1. Capture requirements: data, timing, topology, environment, safety, security"] --> B["2. Identify constraints: controller family, installed base, standards, region"]
    B --> C["3. Build long list of candidate protocols"]
    C --> D["4. Eliminate protocols that fail mandatory requirements"]
    D --> E["5. Quantify timing, bandwidth and device capacity"]
    E --> F["6. Score remaining candidates with a weighted decision matrix"]
    F --> G["7. Assess risk: lifecycle, security, supply, skills"]
    G --> H["8. Prototype or pilot the top candidate"]
    H --> I{"Meets timing, diagnostics and interoperability goals?"}
    I -->|"No"| F
    I -->|"Yes"| J["9. Freeze selection and document the rationale"]
```

The key discipline is to separate **mandatory** requirements (pass/fail, such as "must support a hazardous-area instrument" or "must update 8 axes every 250 µs") from **desirable** requirements (scored). Eliminating non-compliant options first keeps the scoring step meaningful.

### Core Selection Criteria

#### Application and Data Requirements

Start by describing what must travel over the network.

| Item | Questions to answer |
| --- | --- |
| **Signal types** | Binary I/O, analog values, drive control words, encoder feedback, instrument variables, safety signals, recipe or batch data? |
| **Data volume per node** | Bytes of cyclic input and output per device, and the total across all nodes. |
| **Update requirement per signal group** | Which signals need 1 ms, which 10 ms, and which 1 s? |
| **Acyclic needs** | Remote parameterization, diagnostics, firmware updates, asset management (for example, HART data, IO-Link ISDU parameters). |
| **Communication pattern** | Master/slave polling, producer/consumer, publish/subscribe, controller-to-controller exchange. |
| **Node count and growth** | Present count, expansion allowance (commonly 20–30%), and the maximum supported by the controller and the protocol. |
| **Integration needs** | SCADA, MES, historian, cloud, or other PLC brands. |

A useful practice is to produce a **signal list with required update rates** and aggregate it into groups. This often shows that only a small subset of signals is time-critical, which allows a mixed architecture (for example, a fast motion network plus a general-purpose I/O network).

#### Timing Performance: Update Time, Latency, and Jitter

Three different timing quantities are often confused:

- **Update (cycle) time:** how often a device's data is refreshed on the network.
- **Latency:** the delay from an event (for example, a sensor change) to its availability in the controller, or from a controller output to the physical actuator response.
- **Jitter:** the variation of timing between cycles. For synchronized motion, jitter matters as much as the average cycle time.

**Why determinism differs between protocols**

| Mechanism | Examples | Effect |
| --- | --- | --- |
| **Master-controlled polling** (one master addresses each slave in turn) | Modbus RTU, PROFIBUS DP, DeviceNet | Deterministic but limited by serial speed and the sum of all transactions. |
| **Processing on the fly** (one frame passes through all devices, each reading and inserting data) | EtherCAT | Very short cycle times and very low jitter, because bandwidth is used efficiently. |
| **Time-slotted (TDMA-like) scheduling in hardware** | PROFINET IRT, SERCOS III, POWERLINK (slot communication), CC-Link IE TSN | Hard real-time with sub-microsecond jitter. [Inference: the exact jitter figure depends on implementation and topology.] |
| **Prioritized frames on standard switched Ethernet** | PROFINET RT, EtherNet/IP (with QoS) | Soft real-time. Delivery depends on switch configuration, network load, and priority handling. |
| **Best-effort TCP/IP request/response** | Modbus TCP, OPC UA client/server | No hard timing guarantee. Suited to supervision and non-critical data. |

**Frame transmission time on Ethernet**

For an Ethernet frame with payload length $L$ bytes (minimum 46), line rate $R$ in bit/s, and fixed overhead of 38 bytes (8 preamble, 14 header, 4 FCS, 12 inter-frame gap):

$$T_{tx} = \frac{8\,(L + 38)}{R}$$

For the minimum frame at 100 Mbit/s: $T_{tx} = 8 \times 84 / 10^8 = 6.72\ \mu s$. For a full 1500-byte payload: $T_{tx} = 8 \times 1538 / 10^8 = 123.04\ \mu s$.

**Latency through store-and-forward switches**

For a path crossing $n$ store-and-forward switches (or devices with integrated switches in a line topology), with $T_{sw}$ as the per-switch processing latency:

$$T_{path} \approx (n + 1)\,T_{tx} + n\,T_{sw} + T_{cable}$$

[Inference: this first-order model ignores queueing delay, which grows under load and which priority mechanisms are designed to bound.]

**End-to-end response of an I/O loop**

With asynchronous bus and controller cycles, a worst-case estimate of the delay from an input change to the corresponding output reaction is:

$$T_{resp,worst} \approx T_{filter} + T_{bus,in} + 2\,T_{scan} + T_{bus,out} + T_{out}$$

Here $T_{filter}$ is the input filter time, $T_{bus,in}$ and $T_{bus,out}$ are the update periods on the network, $T_{scan}$ is the PLC task period, and $T_{out}$ is the output module update time. The factor of 2 on $T_{scan}$ represents an input that changes just after sampling plus one execution of the program. [Inference: synchronizing the network cycle to the controller task, as isochronous modes do, can reduce this.]

**Example:** Filter 3 ms, input bus period 4 ms, task period 10 ms, output bus period 4 ms, output update 1 ms:

$$T_{resp,worst} \approx 3 + 4 + 2(10) + 4 + 1 = 32\ \text{ms}$$

If the process requires a reaction within 20 ms, this architecture fails the requirement regardless of the protocol brand. The task period and bus update times must be reduced or the logic moved closer to the I/O.

**Standards-based comparison indicators**

IEC 61784-2 defines performance indicators for real-time Ethernet profiles (such as delivery time, number of end-stations, throughput, non-real-time bandwidth, time synchronization accuracy, and redundancy recovery time). Vendors can state these values per profile, which allows more objective comparison than marketing statements such as "real-time capable."

**Typical update time ranges**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 370" width="800" height="370" font-family="Arial, Helvetica, sans-serif">
<title>Typical Update Time Ranges by Protocol (svg_diagram)</title>
<rect x="0" y="0" width="800" height="370" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Typical Update Time Ranges by Protocol (svg_diagram)</text>
<line x1="200" y1="44" x2="200" y2="300" stroke="#cccccc" />
<line x1="312" y1="44" x2="312" y2="300" stroke="#cccccc" />
<line x1="424" y1="44" x2="424" y2="300" stroke="#cccccc" />
<line x1="536" y1="44" x2="536" y2="300" stroke="#cccccc" />
<line x1="648" y1="44" x2="648" y2="300" stroke="#cccccc" />
<line x1="760" y1="44" x2="760" y2="300" stroke="#cccccc" />
<text x="190" y="67" text-anchor="end" font-size="12" fill="#111111">EtherCAT</text>
<rect x="312" y="52" width="224" height="20" rx="3" fill="#2e7d32" />
<text x="190" y="98" text-anchor="end" font-size="12" fill="#111111">PROFINET IRT</text>
<rect x="255" y="83" width="236" height="20" rx="3" fill="#3b6ea5" />
<text x="190" y="129" text-anchor="end" font-size="12" fill="#111111">PROFINET RT</text>
<rect x="424" y="114" width="224" height="20" rx="3" fill="#3b6ea5" />
<text x="190" y="160" text-anchor="end" font-size="12" fill="#111111">EtherNet/IP</text>
<rect x="458" y="145" width="190" height="20" rx="3" fill="#a53b3b" />
<text x="190" y="191" text-anchor="end" font-size="12" fill="#111111">PROFIBUS DP</text>
<rect x="424" y="176" width="146" height="20" rx="3" fill="#b8860b" />
<text x="190" y="222" text-anchor="end" font-size="12" fill="#111111">CANopen / DeviceNet</text>
<rect x="424" y="207" width="190" height="20" rx="3" fill="#7b5ea7" />
<text x="190" y="253" text-anchor="end" font-size="12" fill="#111111">Modbus RTU (polled)</text>
<rect x="536" y="238" width="224" height="20" rx="3" fill="#666666" />
<text x="190" y="284" text-anchor="end" font-size="12" fill="#111111">HART / FF H1 / PROFIBUS PA</text>
<rect x="648" y="269" width="112" height="20" rx="3" fill="#8d6e63" />
<line x1="200" y1="300" x2="760" y2="300" stroke="#333333" stroke-width="1.5" />
<text x="200" y="318" text-anchor="middle" font-size="11" fill="#111111">10 µs</text>
<text x="312" y="318" text-anchor="middle" font-size="11" fill="#111111">100 µs</text>
<text x="424" y="318" text-anchor="middle" font-size="11" fill="#111111">1 ms</text>
<text x="536" y="318" text-anchor="middle" font-size="11" fill="#111111">10 ms</text>
<text x="648" y="318" text-anchor="middle" font-size="11" fill="#111111">100 ms</text>
<text x="760" y="318" text-anchor="middle" font-size="11" fill="#111111">1 s</text>
<text x="480" y="338" text-anchor="middle" font-size="12" fill="#111111">Update time (logarithmic scale)</text>
<text x="480" y="358" text-anchor="middle" font-size="11" font-style="italic" fill="#333333">Typical, configuration- and vendor-dependent ranges, shown for orientation only</text>
</svg>

#### Bandwidth and Data Volume

Bandwidth is rarely the limit on 100 Mbit/s or 1 Gbit/s Ethernet for I/O traffic, but it matters on serial buses and on networks that carry large volumes of motion, vision, or non-real-time traffic.

For cyclic traffic from $N$ devices, with frame size on the wire $S_i$ bits and period $T_i$:

$$U = \frac{1}{R}\sum_{i=1}^{N} \frac{S_i}{T_i}$$

**Example:** 50 devices, each exchanging a 100-byte frame on the wire in each direction every 4 ms, on a 100 Mbit/s link:

$$\text{per direction: } \frac{50 \times 100 \times 8}{0.004} = 10\ \text{Mbit/s} \;\Rightarrow\; U = 10\%$$

On a full-duplex switched network, each direction is counted separately. The controller's port aggregates all device traffic, so it is the first place to check. A common design guideline is to keep cyclic utilization well below 50% to leave headroom for acyclic traffic, diagnostics, and bursts. [Inference: this is a rule of thumb, and the right margin depends on the protocol and the traffic mix.]

**Payload limits that influence the choice** (verify per product):

| Protocol | Typical limit |
| --- | --- |
| Modbus (RTU/TCP) | 253-byte PDU: up to 125 registers per read and 123 per write |
| PROFIBUS DP | Up to 244 bytes input and 244 bytes output per slave |
| DeviceNet | 8 bytes per I/O message (fragmentation available for larger data) |
| CANopen | 8 bytes per PDO |
| IO-Link | Up to 32 bytes of process data per device |
| PROFINET IO / EtherNet/IP / EtherCAT | Around 1.4 kB per IO connection (PROFINET) and about 500 bytes for a standard EtherNet/IP connection, with large connections available. EtherCAT frames carry up to roughly 1.5 kB of datagram payload and can be chained. |

#### Topology, Distance, and Physical Layer

| Factor | Considerations |
| --- | --- |
| **Topology support** | Line, star, tree, ring, and daisy-chain options differ. EtherCAT and PROFINET (with integrated switches) support line topologies natively, while EtherNet/IP and Modbus TCP generally use switched star topologies, with DLR enabling rings on supporting devices. |
| **Segment length** | 100BASE-TX copper: 100 m per segment. Fiber is used for long runs and for electrical isolation. Serial buses trade speed for distance. |
| **Speed versus distance (PROFIBUS DP, RS-485)** | About 1200 m up to 93.75 kbit/s, falling to about 100 m at 12 Mbit/s. |
| **Cable and connectors** | Industrial-grade shielded cable and connectors (M12, RJ45 in an enclosure, etc.). Ethernet needs more attention to EMC and cable categories than many installers expect. |
| **Power over the bus** | DeviceNet and AS-Interface carry power with data. PROFIBUS PA and FOUNDATION Fieldbus H1 provide bus power with intrinsic safety support. Ethernet-APL provides power over two-wire 10BASE-T1L. |
| **Hazardous areas** | Intrinsically safe media (PROFIBUS PA, FOUNDATION Fieldbus H1, HART, Ethernet-APL) simplify installation in classified zones. |
| **Wireless or mobile** | Rotating, moving, or mobile machinery may need slip rings, wireless links, or contactless connectors. Determinism over wireless is limited. |

#### Number of Nodes and Scalability

- Each protocol has an addressing and electrical limit: Modbus RTU supports addresses 1–247 (with 32 unit loads per RS-485 segment unless repeaters or low-load transceivers are used), PROFIBUS up to 126 addresses (32 stations per segment), DeviceNet 64 nodes, CANopen 127 nodes, AS-Interface up to 62 slaves per master in the extended addressing scheme.
- On Industrial Ethernet, the practical limit is usually the **controller**: the number of devices, connections, or I/O data bytes that its CPU or communication module supports. This limit often appears only in the controller's datasheet.
- For polled serial buses, node count directly increases cycle time because transactions are serialized.

#### Controller and Device Ecosystem

The ecosystem is frequently the deciding criterion. A protocol that is technically superior but poorly supported by the selected PLC family adds engineering effort, third-party hardware, or gateways.

| Question | Why it matters |
| --- | --- |
| Which protocols does the PLC support **natively** as master/controller/scanner? | Native support minimizes cost and risk. Add-on modules and software masters are possible but add components. |
| Is the required **device range** available (drives, I/O, valves, vision, robots, instruments)? | Check for a device with the required function and a validated description file. |
| Does the vendor provide **engineering tool integration** (device catalog, topology view, diagnostics)? | Reduces commissioning time and error rate. |
| Are **multi-protocol** devices available? | Drives and I/O with swappable communication modules or selectable firmware reduce lock-in. |
| Is local **support and expertise** available? | Staff skills and regional vendor support affect lifecycle cost. |

**Regional and sector tendencies:** PROFINET has a strong installed base in Europe, EtherNet/IP in North America, and CC-Link IE in Japan and elsewhere in Asia. EtherCAT has strong adoption in machine building and motion. These are tendencies, not rules, and they vary by industry and vendor.

#### Standards, Openness, and Governance

- **International standards:** IEC 61158 (fieldbus specifications) and IEC 61784-1/-2 (communication profile families) include profiles such as CPF 2 (CIP), CPF 3 (PROFIBUS and PROFINET), CPF 12 (EtherCAT), CPF 13 (Ethernet POWERLINK), and CPF 16 (SERCOS). IEC 61131-9 standardizes IO-Link, and IEC 61784-3 covers functional safety communication profiles. [Inference: profile family numbering should be confirmed against the current edition when citing it formally.]
- **Governance:** Technology organizations (PI, ODVA, ETG, CLPA, EPSG, and others) own the specifications, run conformance tests, and publish development kits. Assess how open the licensing is, how many vendors implement the protocol, and how actively the specification is maintained.
- **Vendor neutrality:** A multi-vendor open protocol lowers dependency risk, while a vendor-driven protocol may give tighter integration within one vendor's ecosystem.

#### Functional Safety

If safety signals must travel over the same network (safe emergency stops, light curtains, safe drive functions), the protocol must have a certified safety layer:

| Network | Safety protocol |
| --- | --- |
| PROFIBUS / PROFINET | PROFIsafe |
| EtherNet/IP / DeviceNet | CIP Safety |
| EtherCAT | Fail-safe over EtherCAT (FSoE) |
| POWERLINK | openSAFETY |
| CC-Link IE | CC-Link IE Safety |
| AS-Interface | ASIsafe |

These follow the **black channel principle** of IEC 61784-3: the safety layer adds its own CRC, sequence number, timeout, and addressing, so the underlying standard network is not part of the safety function's integrity. Verify the achievable safety integrity level (SIL 3 / PL e is typical), the maximum safety reaction time, and the availability of certified safe I/O and drive modules in the required form. Using a single network for both standard and safety data reduces cabling, but the safety response time calculation must include the network's worst-case delay and the safety device's watchdog time.

#### Cybersecurity

Many legacy protocols have no authentication or encryption. When selecting a protocol, evaluate:

| Aspect | Considerations |
| --- | --- |
| **Protocol-level security** | CIP Security (EtherNet/IP), PROFINET security classes, Modbus/TCP Security (TLS), and OPC UA security modes exist. Device support varies widely, so verify each device. |
| **Attack surface** | Standard Ethernet protocols bring TCP/IP services (web servers, FTP, SNMP) that must be hardened. Fieldbus segments are not reachable from IP networks except through a gateway or controller. |
| **Segmentation** | Support for VLANs, managed switches, firewalls with protocol inspection, and the IEC 62443 zones-and-conduits model. |
| **Device authentication and update** | Signed firmware, role-based access, and secure remote access. |
| **Operational burden** | Industrial Ethernet networks need patching, asset inventory, and monitoring, which should be planned from the start. |

Security should be a **weighted criterion** and not an afterthought. A protocol with strong security options adds little value if the chosen devices do not implement them.

#### Redundancy and Availability

| Redundancy type | Mechanism and examples |
| --- | --- |
| **Media (ring) redundancy** | MRP (Media Redundancy Protocol, IEC 62439-2) for PROFINET, DLR (Device Level Ring) for EtherNet/IP, ring with a second master port for EtherCAT. Recovery time is typically tens to a few hundred milliseconds, so it must be shorter than the device watchdog time. |
| **Seamless redundancy** | PRP and HSR (IEC 62439-3) provide zero recovery time by sending duplicate frames over two paths. |
| **Controller redundancy** | PROFINET system redundancy (for example, S2/R1), and vendor-specific redundant controller pairs for EtherNet/IP. Devices must support it. |
| **Power and device redundancy** | Dual power inputs, hot-swappable I/O, and redundant gateways. |

Serial buses such as Modbus RTU generally have no standard redundancy, so redundancy there is built with separate buses or redundant devices.

#### Diagnostics, Engineering, and Commissioning

- **Device description and import:** GSDML, EDS, and ESI files allow an engineering tool to configure devices without manual entry. Modbus has no standard device description, so register maps must be entered manually, which is slow and error-prone.
- **Topology and naming:** PROFINET supports automatic topology detection (LLDP) and device naming (DCP). EtherCAT can scan and identify devices on the network. EtherNet/IP relies on IP addressing (DHCP/BOOTP) and EDS.
- **Diagnostics:** Standardized diagnostic alarms (PROFINET, PROFIBUS), explicit messaging (CIP), and per-slave error counters reduce troubleshooting time. Check whether the PLC exposes diagnostics natively and whether web and SNMP services are available.
- **Tools:** Availability of protocol analyzers (Wireshark dissectors exist for most Ethernet-based protocols) and simulators.
- **Hot-swap and replacement:** Device replacement without engineering tools (name assignment from the neighbor, automatic parameter restore) speeds up maintenance.

#### Cost and Total Cost of Ownership

Evaluate the whole lifecycle and not just the price per node:

$$TCO = C_{hw} + C_{eng} + C_{inst} + C_{comm} + \sum_{t=1}^{L} \frac{C_{maint,t} + C_{down,t}}{(1+r)^t}$$

where $C_{hw}$ is hardware, $C_{eng}$ engineering, $C_{inst}$ installation and cabling, $C_{comm}$ commissioning, $C_{maint,t}$ maintenance and spares in year $t$, $C_{down,t}$ the cost of downtime, $L$ the lifetime in years, and $r$ the discount rate.

Typical cost drivers:

- **Node cost:** Protocols needing dedicated hardware in each device (for example, an EtherCAT slave controller or an IRT-capable ASIC) differ in device price from those that run on a standard Ethernet MAC. The difference narrows as volumes rise. [Inference: price differences are product- and volume-dependent.]
- **Cabling:** Line topologies with integrated switches reduce cable runs and switch counts. Star topologies need more cable and switches but isolate faults more easily.
- **Engineering effort:** Native integration and automatic topology tools reduce hours.
- **Spare parts and training:** Fewer protocol families in a plant mean fewer spares and less training.

#### Lifecycle, Brownfield Compatibility, and Future-Proofing

- **Installed base:** If most existing devices use PROFIBUS DP or Modbus RTU, a **protocol gateway** (a device that translates application-layer data between two different networks) or a linking device may be the economical path, compared with replacing field devices.
- **Product lifecycle:** Check the vendor's long-term availability, the protocol's roadmap, and whether new designs in the same product line still support the protocol. [Inference: PROFIBUS is widely regarded as a mature technology that is being gradually replaced by PROFINET in new designs, although its installed base remains large.]
- **Convergence technologies:**
  - **Time-Sensitive Networking (TSN, IEEE 802.1):** standard Ethernet mechanisms for time synchronization (802.1AS), scheduled traffic (802.1Qbv), and frame preemption, aiming to let multiple protocols share a network with bounded latency.
  - **OPC UA FX (Field eXchange):** an OPC UA framework for controller-to-controller and controller-to-device communication, intended to run over TSN.
  - **Ethernet-APL (Advanced Physical Layer):** 10BASE-T1L (IEEE 802.3cg) single-pair Ethernet with power and intrinsic safety options for process instrumentation, with reach up to about 1000 m.
  - **Single Pair Ethernet (SPE):** smaller, lighter cabling for field devices.[Inference: adoption timelines for these technologies differ by vendor and region, so they should be verified against the devices actually available for the project.]

### Protocol Characteristics at a Glance

#### Serial and Fieldbus Protocols

| Protocol | Physical layer | Typical speed | Topology | Node limit | Strengths | Limitations |
| --- | --- | --- | --- | --- | --- | --- |
| **Modbus RTU** | RS-485 (also RS-232) | 1.2–115.2 kbit/s (typically 9.6–19.2) | Line (daisy chain) | 247 addresses, 32 unit loads per segment | Simple, ubiquitous, easy to implement | No device description files, no native diagnostics or security, slow with many devices |
| **PROFIBUS DP** | RS-485 or fiber | 9.6 kbit/s–12 Mbit/s | Line, with repeaters for trees | 126 addresses, 32 per segment | Large installed base, GSD files, rich diagnostics | Maturing technology, speed-distance trade-off |
| **PROFIBUS PA** | MBP, IEC 61158-2 | 31.25 kbit/s | Line, tree, via DP/PA coupler | Segment-limited | Bus power, intrinsic safety, process instruments | Low speed, needs coupler or link |
| **DeviceNet** | CAN with 24 V power | 125/250/500 kbit/s | Trunk and drop | 64 nodes | Power on the cable, CIP object model | Small payloads, declining use in new designs [Inference] |
| **CANopen** | CAN | Up to 1 Mbit/s | Line | 127 nodes | PDO/SDO model, strong in embedded and mobile machines | Short distance at high speed, 8-byte PDOs |
| **AS-Interface** | Two-wire yellow cable (data plus power) | Cycle about 5 ms (31 slaves) or about 10 ms (62 A/B slaves) | Free topology | Up to 62 slaves per master | Low-cost binary sensors/actuators, piercing connection | Small data per slave, 100 m (300 m with extension) |
| **IO-Link** | 3-wire, point-to-point | 4.8, 38.4, or 230.4 kbit/s | Star from a master | 1 device per port | Parameterization, diagnostics, sensor-level standard | Needs an IO-Link master to a fieldbus, up to 20 m |
| **HART** | 4–20 mA plus FSK | 1200 bit/s | Point-to-point (multidrop possible) | 1 (or more in multidrop) | Digital data over existing analog wiring | Slow, mainly for configuration and diagnostics |
| **FOUNDATION Fieldbus H1** | IEC 61158-2 | 31.25 kbit/s | Bus or tree | 32 theoretical per segment, fewer in practice | Control in the field with function blocks | Complex engineering, limited controller support outside process DCS |

#### Industrial Ethernet Protocols

| Protocol | Governance | Real-time mechanism | Typical cycle times | Topology | Strengths | Limitations |
| --- | --- | --- | --- | --- | --- | --- |
| **Modbus TCP** | Modbus Organization | None (TCP/IP request-response) | Tens of ms, load-dependent | Star | Simple, universal, easy for gateways and SCADA | No determinism, limited diagnostics and device description |
| **EtherNet/IP** | ODVA | CIP implicit messaging over UDP with QoS | About 1–100 ms (RPI) | Star, ring (DLR), line (device-embedded switches) | Wide device range, CIP Safety, CIP Motion, CIP Sync, strong in North America | Determinism depends on managed switches, multicast handling, and network design |
| **PROFINET IO RT** | PI | Prioritized Ethernet frames (EtherType 0x8892) | About 1–10 ms and above | Star, line, ring (MRP) | Strong tooling, topology detection, PROFIsafe, large device range | Soft real-time |
| **PROFINET IRT** | PI | Time-slotted, hardware-supported | Down to 31.25 µs | Line, ring, star | Hard real-time and synchronization for motion | Requires IRT-capable hardware and planned topology |
| **EtherCAT** | ETG | Processing on the fly, distributed clocks | Often 100 µs or below achievable in small networks | Line, tree, star (with junctions), ring | Very short cycles, low jitter, efficient bandwidth use | Requires an EtherCAT slave controller in each device, specific master software, 100 m per segment |
| **Ethernet POWERLINK** | EPSG | Slot communication with managed cycle | Hundreds of µs and above | Line, star, tree | Open-source stack, hard real-time on standard-like hardware | Smaller device ecosystem |
| **SERCOS III** | SERCOS International | Time-slotted, ring or line | Down to 31.25 µs | Ring, line | Specialized for motion and drives | Narrower device scope, motion-centric |
| **CC-Link IE Field / TSN** | CLPA | Token-based (Field) or TSN scheduling | Sub-ms to ms ranges | Line, star, ring | Strong in Japan/Asia, gigabit options | Smaller ecosystem outside Asia |
| **OPC UA (client/server, PubSub)** | OPC Foundation | Client/server over TCP, or PubSub over UDP/MQTT/TSN | ms to seconds (higher with TSN/FX) | Any IP network | Vendor-neutral, rich information model, built-in security | Not for hard real-time device-level control unless combined with TSN/FX |
| **MQTT / Sparkplug B** | OASIS / Eclipse | Broker-based publish/subscribe over TCP | Seconds typical | Any IP network | Lightweight, cloud-friendly, report-by-exception | Not for control; needs a broker and a payload convention |

### Matching Protocols to Application Classes

| Application class | Typical requirements | Candidate choices |
| --- | --- | --- |
| **Discrete machine I/O** | 1–10 ms updates, many binary and analog points, low cost per point | PROFINET RT, EtherNet/IP, EtherCAT with remote I/O; AS-Interface and IO-Link at the sensor level |
| **Synchronized multi-axis motion, robotics, CNC** | 31.25 µs–1 ms cycle, jitter below about 1 µs, clock synchronization | EtherCAT, PROFINET IRT, SERCOS III, POWERLINK, CC-Link IE TSN, EtherNet/IP with CIP Motion |
| **Drive speed control (non-synchronized)** | 4–20 ms, parameter access | PROFINET RT, EtherNet/IP, PROFIBUS DP, Modbus, CANopen |
| **Process instrumentation (transmitters, valves)** | 100 ms–1 s, intrinsic safety, bus power, device diagnostics | PROFIBUS PA, FOUNDATION Fieldbus H1, HART, Ethernet-APL |
| **Hazardous (classified) areas** | Intrinsically safe or Ex-rated communication | PROFIBUS PA, FOUNDATION Fieldbus H1, HART, Ethernet-APL, Ex-rated remote I/O |
| **Mobile and embedded machinery** | Robust, low-cost, compact | CANopen, CAN-based J1939 (outside industrial PLC scope), IO-Link |
| **Controller-to-controller data exchange** | Moderate rate, reliability, interoperability | EtherNet/IP produced/consumed tags, PROFINET controller coupling (I-Device), OPC UA, Modbus TCP |
| **Supervisory and MES/IT integration** | Information modeling, security, firewall-friendliness | OPC UA, MQTT with Sparkplug B, REST APIs |
| **Utilities, substations, telecontrol** | Event-driven, time-stamped, wide area | IEC 61850 (GOOSE and MMS), DNP3, IEC 60870-5-104 |
| **Building automation** | Many slow points, open standards | BACnet, KNX, Modbus |
| **Legacy retrofit** | Existing serial or fieldbus devices | Modbus RTU or PROFIBUS DP with protocol gateways to the modern network |

### Decision Tree for Initial Shortlisting

```mermaid
flowchart TD
    A["Define data, timing, topology and environment"] --> B{"Only binary sensors and actuators at this level?"}
    B -->|"Yes"| C["AS-Interface or IO-Link behind a fieldbus or Ethernet master"]
    B -->|"No"| D{"Process instruments in hazardous areas?"}
    D -->|"Yes"| E["PROFIBUS PA, FOUNDATION Fieldbus H1, HART or Ethernet-APL"]
    D -->|"No"| F{"Synchronized motion or cycle below 1 ms?"}
    F -->|"Yes"| G["EtherCAT, PROFINET IRT, SERCOS III, CC-Link IE TSN, POWERLINK, CIP Motion"]
    F -->|"No"| H{"Which controller ecosystem?"}
    H -->|"Siemens"| I["PROFINET IO"]
    H -->|"Rockwell"| J["EtherNet/IP"]
    H -->|"Mitsubishi"| K["CC-Link IE"]
    H -->|"Mixed or multi-vendor"| L["EtherCAT, Modbus TCP or OPC UA, with gateways where needed"]
    C --> M["Verify safety, security, redundancy, lifecycle"]
    E --> M
    G --> M
    I --> M
    J --> M
    K --> M
    L --> M
    M --> N["Prototype and confirm timing and interoperability"]
```

This tree gives only a **starting shortlist**. Final selection must account for the quantified timing, device availability, and the other criteria.

### Weighted Decision Matrix

A weighted decision matrix converts multi-criteria judgment into a transparent, auditable score. For candidate $j$, criterion weights $w_i$ (summing to 1), and scores $s_{ij}$ (for example, 1–5):

$$S_j = \sum_{i=1}^{n} w_i\, s_{ij}, \qquad \sum_{i=1}^{n} w_i = 1$$

**Procedure:**

1. Remove candidates that fail any mandatory requirement.
2. Choose criteria and assign weights that reflect the project's priorities.
3. Score each candidate per criterion using evidence (datasheets, tests, references), not impressions.
4. Compute totals, then perform a **sensitivity analysis** by varying the weights and the least certain scores to see whether the ranking changes.
5. Record the rationale.

**Example:** A packaging machine with 8 servo axes, about 60 I/O points on remote I/O blocks, and a controller from a vendor whose CPU provides native PROFINET controller functions and supports EtherNet/IP and EtherCAT only through add-on modules. The scores below are illustrative for this assumed scenario and are not general rankings.

| Criterion | Weight | PROFINET IO (IRT for axes) | EtherNet/IP (CIP Motion) | EtherCAT |
| --- | --- | --- | --- | --- |
| Cycle time and jitter | 0.30 | 5 | 4 | 5 |
| Native controller support | 0.25 | 5 | 3 | 3 |
| Device availability | 0.15 | 5 | 5 | 4 |
| Topology flexibility | 0.10 | 4 | 4 | 5 |
| Cost per node | 0.10 | 3 | 3 | 4 |
| Diagnostics and engineering | 0.10 | 5 | 4 | 4 |
| **Weighted total** | 1.00 | **4.70** | **3.80** | **4.15** |

**Sensitivity:** If the controller instead supported EtherCAT natively (score 5 instead of 3 for that criterion), the EtherCAT total would rise by $0.25 \times 2 = 0.50$ to 4.65, almost tying with PROFINET at 4.70. This shows that the controller ecosystem criterion dominates the outcome in this scenario, and a small change in the assumptions can change the decision, so the assumptions should be validated before the decision is finalized.

**Example: Automated scoring in Python**

```python
criteria = {
    "Cycle time and jitter": 0.30,
    "Native controller support": 0.25,
    "Device availability": 0.15,
    "Topology flexibility": 0.10,
    "Cost per node": 0.10,
    "Diagnostics and engineering": 0.10,
}

scores = {
    "PROFINET IO": [5, 5, 5, 4, 3, 5],
    "EtherNet/IP": [4, 3, 5, 4, 3, 4],
    "EtherCAT":    [5, 3, 4, 5, 4, 4],
}

weights = list(criteria.values())
assert abs(sum(weights) - 1.0) < 1e-9, "Weights must sum to 1"

totals = {
    name: sum(w * s for w, s in zip(weights, vals))
    for name, vals in scores.items()
}

for name, total in sorted(totals.items(), key=lambda kv: kv[1], reverse=True):
    print(f"{name:<12} {total:.2f}")
```

**Output:**

```text
PROFINET IO  4.70
EtherCAT     4.15
EtherNet/IP  3.80
```

### Quantitative Feasibility Check for a Serial Bus

Serial buses must be checked numerically before they are selected, because each transaction consumes bus time. For a Modbus RTU function code 03 read of $N$ registers, the request is 8 bytes and the response is $5 + 2N$ bytes. Each character occupies 11 bits (start, 8 data, parity, stop), and the master observes a silent interval of at least 3.5 character times before each frame:

$$T_{trans} = \frac{\left(8 + 5 + 2N\right) \times 11 + 2 \times 3.5 \times 11}{baud} + T_{slave}$$

For baud rates above 19200, the Modbus specification fixes the inter-frame silent interval at 1.75 ms instead of scaling with character time, so the formula above applies as written only at or below 19200 baud. The bus scan time for $n$ identical devices is $T_{scan} = n \cdot T_{trans}$.

**Example: Structured Text calculation of the bus budget**

This code runs in a PLC (or a simulation) to check whether a proposed polling plan meets a required update period. The function declaration style varies between platforms, so adapt it to the target environment.

```pascal
FUNCTION F_RtuTransMs : REAL
VAR_INPUT
    nRegs    : UINT;   // registers read with function code 03
    rBaud    : REAL;   // baud rate in bit/s
    rSlaveMs : REAL;   // slave processing time in ms
END_VAR
VAR
    rBits : REAL;
END_VAR

// Request: 8 bytes. Response: 5 + 2*N bytes. 11 bits per character.
// Two silent intervals of 3.5 characters each (valid up to 19200 baud).
rBits := (8.0 + 5.0 + 2.0 * UINT_TO_REAL(nRegs)) * 11.0 + 2.0 * 3.5 * 11.0;
F_RtuTransMs := rBits / rBaud * 1000.0 + rSlaveMs;
END_FUNCTION

PROGRAM BusBudget
VAR
    rTrans    : REAL;
    rScan     : REAL;
    nDevices  : UINT := 8;
    rRequired : REAL := 100.0;   // required update period in ms
    bBudgetOk : BOOL;
END_VAR

rTrans    := F_RtuTransMs(nRegs := 10, rBaud := 19200.0, rSlaveMs := 3.0);
rScan     := rTrans * UINT_TO_REAL(nDevices);
bBudgetOk := rScan <= rRequired;
END_PROGRAM
```

**Output:**

- `rTrans` ≈ 25.92 ms per transaction
- `rScan` ≈ 207.3 ms for 8 devices
- `bBudgetOk` = FALSE, because 207.3 ms exceeds the required 100 ms

**Interpretation:** At 19200 baud this plan misses the target by about a factor of two. Options are to raise the baud rate, to reduce the registers read per device, to split the devices across two RS-485 buses, or to choose a different protocol. At 115200 baud, with the fixed 1.75 ms silent intervals, the transaction is about $363/115200 \times 1000 + 3.5 + 3 \approx 9.65$ ms and the scan is roughly 77 ms, which meets the requirement but leaves limited margin once retries and timeouts of a failing device are added. [Inference: real devices can have longer turnaround times, so measure on the actual hardware.]

### Quantitative Check for a Line-Topology Ethernet Network

**Example:** A line of 20 devices with integrated two-port switches and a 100 Mbit/s link, using minimum-size frames (6.72 µs each) and an assumed 3 µs switching latency per device:

$$T_{one-way} \approx n\,(T_{tx} + T_{sw}) = 20 \times (6.72 + 3) \approx 194\ \mu s$$

A frame to the farthest device therefore takes roughly 0.2 ms in one direction under no load. This does not matter for a 4 ms update period, but it consumes a large share of a 250 µs cycle, which is why long line topologies need specialized hardware (EtherCAT, IRT) for fast cycles, and why such systems are planned with a topology and timing calculation. [Inference: actual per-hop forwarding delays are device-specific and can be lower than the assumed value in cut-through or hardware-assisted implementations.]

### Mixed Architectures and Coexistence

Plants often use more than one protocol, each in the role it fits best.

```mermaid
flowchart LR
    IT["MES, SCADA, historian, cloud<br/>OPC UA or MQTT"] <--> PLC["PLC / controller"]
    PLC <-->|"Motion network<br/>EtherCAT or PROFINET IRT"| MOT["Servo drives"]
    PLC <-->|"I/O network<br/>PROFINET RT or EtherNet/IP"| RIO["Remote I/O and drives"]
    RIO <-->|"IO-Link"| SEN["Smart sensors and actuators"]
    PLC <-->|"Gateway<br/>Modbus RTU"| LEG["Legacy meters and instruments"]
```

Guidelines:

- Use a **protocol gateway** only where a native option is not available. A gateway adds latency, caches data, and requires its own mapping and monitoring.
- Keep time-critical motion traffic on a dedicated network or segment to protect determinism.
- Standardize on as few protocol families as the requirements allow to reduce spares, tools, and training.
- Define clear boundaries and firewalls between the control network and the IT network.

### Common Selection Mistakes

| Mistake | Consequence | Prevention |
| --- | --- | --- |
| Choosing by brand preference or habit | Mismatch with timing or device needs | Document requirements first |
| Using "real-time Ethernet" as a single category | Unsuitable choice for motion or for simple I/O | Distinguish soft and hard real time and quantify jitter |
| Ignoring the controller's connection and device limits | Network cannot be expanded as planned | Check datasheet limits and growth allowance |
| Estimating serial bus speed from baud rate alone | Scan time far above the requirement | Calculate transactions, gaps, and retries |
| Overlooking device description file quality and versions | Import errors, inconsistent behavior | Test the actual device and firmware with the engineering tool |
| Assuming safety works over any network | Non-compliant safety function | Verify the safety protocol, certified devices, and response time budget |
| Treating security as optional | Open, unauthenticated control network | Include security in the criteria and plan segmentation |
| Ignoring EMC, cabling, and installation quality | Intermittent errors that look like protocol problems | Follow the technology's installation guidelines and test the cabling |
| Selecting purely on node price | Higher engineering, maintenance, and downtime cost | Use a TCO model |
| Skipping a pilot | Late discovery of timing or interoperability issues | Prototype the critical path |

### Selection Checklist

1. List all signals with data size, update requirement, and criticality.
2. Identify mandatory requirements (hard real-time, hazardous area, safety level, existing devices).
3. Identify the controller family, its supported protocols, and its limits (devices, connections, I/O bytes).
4. Confirm that required devices exist for each candidate, including description files and tested firmware.
5. Calculate update times, end-to-end latency, and bandwidth utilization for the proposed topology.
6. Define the topology, maximum cable lengths, and media (copper, fiber, intrinsically safe).
7. Define safety communication needs and verify certified components.
8. Define security measures (segmentation, protocol security options, device hardening, update process).
9. Define redundancy needs and verify recovery times against device watchdog times.
10. Evaluate the engineering and diagnostic tool chain, including replacement procedures.
11. Estimate TCO, including cabling, engineering, training, spares, and downtime.
12. Assess lifecycle, vendor roadmap, and the convergence path (TSN, OPC UA FX, APL).
13. Score the candidates, run a sensitivity analysis, and record the decision.
14. Validate the choice with a pilot or a laboratory setup before committing.

**Key Points**

- Protocol selection starts from **requirements** (data, timing, topology, environment, safety, security) and then applies **constraints** (controller ecosystem, installed base, standards, region).
- Update time, latency, and jitter are different quantities, and hard real-time applications such as synchronized motion call for mechanisms like EtherCAT, PROFINET IRT, SERCOS III, or TSN-based profiles.
- Serial buses and polled networks must be checked numerically because their scan time grows with every node and register.
- Ecosystem factors (native controller support, device availability, engineering tools) are often decisive and should carry significant weight.
- Safety needs a certified safety layer on the chosen network, and security needs both protocol support and architectural measures such as segmentation.
- A weighted decision matrix with sensitivity analysis makes the decision transparent, and a pilot validates it.
- Mixed architectures are normal. Use gateways for legacy integration and keep time-critical traffic isolated.
- Include lifecycle and total cost of ownership, not just node price.

**Conclusion**

Choosing a fieldbus or Industrial Ethernet protocol is a multi-criteria engineering trade-off among performance, ecosystem, safety, security, cost, and lifecycle. A disciplined process (requirements capture, mandatory-criteria filtering, quantitative timing and bandwidth checks, weighted scoring, sensitivity analysis, and a pilot) produces a defensible choice and avoids the most common failures, such as selecting by habit, underestimating serial bus scan times, or discovering ecosystem gaps late in the project. Because plants combine technologies over time, the best architecture is usually the one that places each protocol where it fits best and documents the boundaries between them.

**Related Topics**

- Protocol gateways and converters, including mapping, timing, and fail-safe behavior
- Real-time Ethernet mechanisms: PROFINET RT versus IRT, EtherNet/IP QoS and CIP Sync, EtherCAT distributed clocks
- Time-Sensitive Networking (IEEE 802.1) and OPC UA FX
- Ethernet-APL and Single Pair Ethernet for process instrumentation
- Functional safety communication (PROFIsafe, CIP Safety, FSoE) and the black channel principle
- Network redundancy protocols: MRP, DLR, PRP, HSR, and system redundancy
- Industrial network design: segmentation, VLANs, managed switches, and IGMP snooping for multicast
- Industrial cybersecurity with IEC 62443 zones and conduits, CIP Security, PROFINET Security, OPC UA security
- Device description files and engineering workflows (GSDML, EDS, ESI)
- Network diagnostics and troubleshooting with protocol analyzers
- Life-cycle management, migration strategies, and brownfield modernization of PROFIBUS and Modbus RTU systems