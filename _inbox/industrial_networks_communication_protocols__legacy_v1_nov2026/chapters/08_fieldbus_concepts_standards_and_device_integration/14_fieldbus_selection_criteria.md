## Fieldbus Selection Criteria


Fieldbus selection is the structured process of choosing the communication technology, topology, and supporting infrastructure that connect field devices (sensors, actuators, drives, analyzers, I/O stations) to controllers and higher-level systems. The choice affects performance, safety, availability, engineering effort, lifecycle cost, and long-term maintainability for decades. This reference covers the criteria, a repeatable selection method, quantitative checks, and a comparison of major technologies. Figures quoted for specific protocols are typical or specification-level values and vary by product, edition, and implementation. Verify them against current standards and vendor documentation before a design decision.

### Why Selection Matters

| Consequence of a poor choice | Typical cause |
| --- | --- |
| Control loops that cannot meet timing requirements | Update time or jitter not checked against the process dynamics |
| Expensive rework in hazardous areas | Intrinsic safety, power, and cable constraints considered too late |
| Vendor lock-in or integration gaps | Proprietary extensions or missing device descriptions |
| Commissioning delays | Unfamiliar engineering tools, missing device files, no replacement strategy |
| Premature obsolescence | Technology with a shrinking device portfolio or ecosystem |
| Security exposure | Open, flat networks without segmentation or protocol-level protection |

**Key Points**

- Selection is a multi-criteria decision, and no technology is best for every application.
- Hard constraints (must-have requirements) are applied first. Weighted scoring then ranks the remaining candidates.
- The existing control platform, installed base, and engineering skills are legitimate and often dominant criteria.
- Decisions should be documented so that they can be audited and revisited at the next major upgrade.

### Selection Process Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" role="img" aria-label="Five-stage fieldbus selection process from requirements to documented decision">
<rect x="0" y="0" width="800" height="380" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Fieldbus Selection Process (svg_diagram)</text>
<rect x="10" y="48" width="140" height="56" rx="8" fill="#dbe8ff" stroke="#2f5da8" stroke-width="2" />
<text x="80" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">1 Define</text>
<text x="80" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Requirements</text>
<rect x="170" y="48" width="140" height="56" rx="8" fill="#dbe8ff" stroke="#2f5da8" stroke-width="2" />
<text x="240" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">2 Knockout</text>
<text x="240" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Filter</text>
<rect x="330" y="48" width="140" height="56" rx="8" fill="#dbe8ff" stroke="#2f5da8" stroke-width="2" />
<text x="400" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">3 Weighted</text>
<text x="400" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Scoring</text>
<rect x="490" y="48" width="140" height="56" rx="8" fill="#dbe8ff" stroke="#2f5da8" stroke-width="2" />
<text x="560" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">4 Pilot and</text>
<text x="560" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Validate</text>
<rect x="650" y="48" width="140" height="56" rx="8" fill="#dbe8ff" stroke="#2f5da8" stroke-width="2" />
<text x="720" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">5 Decide and</text>
<text x="720" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Document</text>
<line x1="150" y1="76" x2="168" y2="76" stroke="#444444" stroke-width="2" marker-end="url(#arr5)" />
<line x1="310" y1="76" x2="328" y2="76" stroke="#444444" stroke-width="2" marker-end="url(#arr5)" />
<line x1="470" y1="76" x2="488" y2="76" stroke="#444444" stroke-width="2" marker-end="url(#arr5)" />
<line x1="630" y1="76" x2="648" y2="76" stroke="#444444" stroke-width="2" marker-end="url(#arr5)" />
<rect x="10" y="124" width="140" height="160" rx="8" fill="#fff2cc" stroke="#b58900" stroke-width="1.5" />
<text x="80" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Application type</text>
<text x="80" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Performance goals</text>
<text x="80" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Environment, Ex zones</text>
<text x="80" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Safety, availability</text>
<text x="80" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Lifecycle horizon</text>
<rect x="170" y="124" width="140" height="160" rx="8" fill="#fff2cc" stroke="#b58900" stroke-width="1.5" />
<text x="240" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Mandatory standards</text>
<text x="240" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ex / IS support</text>
<text x="240" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cycle time limit</text>
<text x="240" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Distance, topology</text>
<text x="240" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Platform support</text>
<rect x="330" y="124" width="140" height="160" rx="8" fill="#fff2cc" stroke="#b58900" stroke-width="1.5" />
<text x="400" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Set criterion weights</text>
<text x="400" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Score candidates 1-5</text>
<text x="400" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sum and rank</text>
<text x="400" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sensitivity check</text>
<rect x="490" y="124" width="140" height="160" rx="8" fill="#fff2cc" stroke="#b58900" stroke-width="1.5" />
<text x="560" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Bench test</text>
<text x="560" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Timing measurement</text>
<text x="560" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Multi-vendor test</text>
<text x="560" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Engineering workflow</text>
<rect x="650" y="124" width="140" height="160" rx="8" fill="#fff2cc" stroke="#b58900" stroke-width="1.5" />
<text x="720" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Decision record</text>
<text x="720" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Design rules</text>
<text x="720" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Spares strategy</text>
<text x="720" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Migration plan</text>
<path d="M 720 284 L 720 330 L 80 330 L 80 286" fill="none" stroke="#444444" stroke-width="2" marker-end="url(#arr5)" />
<text x="400" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Pilot results and reviews can reopen requirements, limits, or weights</text>
</svg>

### Selection Criteria by Category

| Category | Key questions | Typical metrics |
| --- | --- | --- |
| Application domain | Process, discrete, motion, hybrid, building, or a mix? | Signal types, device count, process dynamics |
| Performance | How fast and how deterministic must data exchange be? | Update time, jitter, latency, throughput |
| Physical layer and topology | What distances, topologies, and media are needed? | Segment length, node count, cable type, connectors |
| Power and hazardous areas | Is bus power or intrinsic safety required? | Ex zone/division, supply current, voltage drop |
| Environment | EMC, temperature, vibration, ingress protection? | IP rating, temperature range, shielding concept |
| Interoperability and openness | Is the technology standardized and multi-vendor? | IEC standards, conformance testing, certification |
| Device ecosystem | Are the required devices available? | Device portfolio, vendor support, local support |
| Engineering and integration | How are devices described, configured, and replaced? | Description files, tools, commissioning effort |
| Diagnostics | How much device and network health data is available? | Diagnostic coverage, alarms, remote access |
| Functional safety | Is safety-related communication needed? | SIL/PL target, safety profile availability |
| Availability and redundancy | What are the downtime tolerances? | Recovery time, redundancy mechanisms |
| Cybersecurity | What protection and segmentation are possible? | IEC 62443 alignment, protocol security features |
| Cost and lifecycle | What is the total cost over the lifetime? | CAPEX, OPEX, training, spares, migration cost |
| IT/OT integration | Is direct data access to higher-level systems needed? | OPC UA, MQTT, IP-native devices |

### Detailed Criteria

#### Application Domain

| Domain | Typical needs | Technology families often considered |
| --- | --- | --- |
| Process automation | Analog-like loops, intrinsic safety, long distances, rich diagnostics, long lifecycles | HART, PROFIBUS PA, FOUNDATION Fieldbus H1, Ethernet-APL based protocols |
| Factory / discrete | Many digital I/O points, short cycles, compact devices | PROFINET, EtherNet/IP, EtherCAT, IO-Link, AS-Interface |
| Motion control | Tight synchronization, low jitter, short cycles | EtherCAT, PROFINET IRT, SERCOS III, POWERLINK, TSN-based options |
| Machine-level sensors and actuators | Simple wiring, parameter transfer, low cost per node | IO-Link, AS-Interface, CANopen |
| Hybrid / batch | Mix of process devices and discrete equipment | Combination: process fieldbus plus Industrial Ethernet |

#### Performance: Update Time, Latency, and Determinism

Three terms need to be separated. **Update time** (cycle time) is the interval at which data is refreshed. **Latency** is the delay between an input change and the resulting output action. **Jitter** is the variation in timing. For many control loops, determinism (bounded jitter) matters as much as speed.

A simplified worst-case end-to-end reaction time from a field input to a field output is:

$$T_{worst} \approx t_{in} + T_{bus} + 2\,T_{scan} + T_{bus} + t_{out}$$

where $t_{in}$ is the input device processing and filter time, $T_{bus}$ the bus update time (applied once for the input path and once for the output path), $T_{scan}$ the controller scan time (counted twice because an input change can just miss one scan and the result is computed in the next), and $t_{out}$ the output device and actuator delay. The model ignores switch latency and asynchronous effects, and actual behavior varies by system.

A common rule of thumb sets the budget as a fraction of the fastest relevant process time constant $\tau$:

$$T_{budget} \approx \frac{\tau}{10}$$

**Example**

A flow loop has $\tau = 300\ \text{ms}$, so $T_{budget} \approx 30\ \text{ms}$. With $t_{in} = 2\ \text{ms}$, $T_{bus} = 4\ \text{ms}$, $T_{scan} = 5\ \text{ms}$, and $t_{out} = 1\ \text{ms}$:

$$T_{worst} = 2 + 4 + 2(5) + 4 + 1 = 21\ \text{ms}$$

**Output**

The candidate meets the 30 ms budget with 9 ms of margin. Shortening the bus update time alone would improve the result only slightly, because the controller scan time dominates the sum.

Typical orders of magnitude (approximate and dependent on configuration and node count):

| Technology | Typical cyclic update range |
| --- | --- |
| HART (digital) | Around 0.5 s per transaction on the wire, so it is used for configuration and diagnostics rather than fast control |
| PROFIBUS PA / FOUNDATION Fieldbus H1 | Tens to hundreds of ms per segment cycle |
| PROFIBUS DP | Roughly 1 to 10 ms, depending on baud rate and node count |
| PROFINET RT | Typically 1 to 10 ms |
| PROFINET IRT | Down to 31.25 µs for synchronized motion applications |
| EtherNet/IP | Typically 2 to 10 ms (requested packet interval), faster with CIP Motion-capable devices |
| EtherCAT | Down to roughly 100 µs, depending on node count and process data size |
| SERCOS III | 31.25 µs to 65 ms configured cycles |
| AS-Interface | About 5 ms (31 slaves) and 10 ms (62 slaves) |
| IO-Link | Device-dependent, typically hundreds of µs to a few ms per port cycle |

#### Physical Layer, Topology, and Distance

| Technology | Typical medium | Typical limits (indicative) |
| --- | --- | --- |
| PROFIBUS DP (RS-485) | Shielded twisted pair | About 1200 m at ≤93.75 kbit/s, 100 m at 12 Mbit/s (per segment, without repeaters) |
| PROFIBUS PA / FOUNDATION Fieldbus H1 | Twisted pair, 31.25 kbit/s | Up to about 1900 m per segment without repeaters, bus powered |
| Modbus RTU (RS-485) | Twisted pair | Typically up to 1200 m, up to 32 unit loads without repeaters |
| CAN-based (CANopen, DeviceNet) | Twisted pair | Distance falls as speed rises (e.g., 1 Mbit/s over tens of meters, 125 kbit/s over hundreds of meters) |
| IO-Link | 3-wire unshielded cable | Up to 20 m per port, point-to-point |
| AS-Interface | Two-wire flat cable | About 100 m, extendable with repeaters or extension plugs |
| Industrial Ethernet (copper) | Twisted pair | 100 m per link |
| Industrial Ethernet (fiber) | Multimode or single-mode | Hundreds of meters to kilometers |
| Ethernet-APL | Single twisted pair (10BASE-T1L) | Trunk up to 1000 m and spur up to 200 m [Wikipedia](https://www.wikipedia.org/wiki/Ethernet_APL) |

Topology options vary: line or bus (fieldbus, EtherCAT), trunk and spur (process fieldbuses, Ethernet-APL), star (switched Ethernet), ring (media redundancy), and tree. Consider the plant layout, cable routes, and ease of adding devices. Branching in tight machine spaces favors integrated switches or daisy-chain capable devices.

#### Power Supply and Hazardous Areas

Process plants with flammable atmospheres often require **intrinsic safety (IS)** and power delivered over the communication cable. Relevant concepts include entity-based IS verification, FISCO (Fieldbus Intrinsically Safe Concept) for 31.25 kbit/s fieldbuses, and for Ethernet-APL the 2-WISE concept. The IEC technical specification IEC TS 60079-47 (2-WISE) defines intrinsic safety protection for all hazardous zones and divisions, which allows verification without calculations. [issuu](https://issuu.com/iebmedia/docs/ieb130-final/s/15811494)

A bus-power budget check for an IS segment uses the supply current limit $I_{seg}$ and per-device consumption $I_{dev}$:

$$N_{max} = \left\lfloor \frac{I_{seg}}{I_{dev}} \right\rfloor$$

and a voltage-drop check along the cable:

$$V_{drop} = I_{total}\,R_{loop}\,L$$

where $R_{loop}$ is the cable loop resistance per kilometer and $L$ the length in kilometers.

**Example**

Assume (illustrative values) an IS segment supply limit of $I_{seg} = 100\ \text{mA}$, device consumption $I_{dev} = 12\ \text{mA}$, a type A cable with about $44\ \Omega/\text{km}$ loop resistance, an 800 m trunk, and all devices at the far end (worst case):

$$N_{max} = \left\lfloor \frac{100}{12} \right\rfloor = 8$$



$$V_{drop} = 0.096\ \text{A} \times 44\ \Omega/\text{km} \times 0.8\ \text{km} \approx 3.4\ \text{V}$$

**Output**

Eight devices can be powered, and the cable drops about 3.4 V. If the coupler supplies 13.5 V and the devices need a minimum of 9 V, about 10.1 V remains at the far end, which satisfies the requirement. Actual limits depend on the coupler, device, and cable data sheets and on the approved concept, and spur lengths, terminators, and fault-disconnection electronics need separate consideration.

#### Environment

Evaluate EMC (shielding, grounding, galvanic isolation), temperature range, vibration and shock, ingress protection (IP20 for cabinets versus IP65/67 for machine-mounted devices), chemical exposure, and connector systems (M8, M12, screw terminals). Technologies that support both cabinet and field-mounted devices reduce the number of connector and cable types.

#### Interoperability, Standards, and Openness

| Aspect | What to check |
| --- | --- |
| Standards basis | Inclusion in IEC 61158 and IEC 61784 communication profile families, and in IEC 61918 and IEC 61784-5 for installation |
| Governance | A consortium or standards body with published specifications and conformance tests |
| Certification | Mandatory conformance testing for devices, and an available test laboratory network |
| Multi-vendor reality | Devices from several vendors interoperating in practice, not only in theory |
| Proprietary extensions | Features that work only with one vendor's controller or tools |
| Licensing | Availability and cost of specifications, stacks, and ASICs for device developers |

#### Device Ecosystem and Engineering Integration

| Integration factor | Considerations |
| --- | --- |
| Device availability | Sensors, valves, drives, analyzers, and remote I/O for the target application |
| Description technology | GSD/GSDML, EDS, ESI, IODD, EDD, DTM (FDT), and FDI packages, and whether the host supports them |
| Engineering tools | Existing license base, learning curve, commissioning functions, bulk configuration |
| Device replacement | Automatic name or parameter assignment, parameter servers, and topology detection |
| Parameterization | Whether full device parameters are reachable remotely over the same network |
| Controller support | Native master or scanner interfaces, or gateways only |

The control platform strongly influences selection. A system whose controllers and engineering tools natively support one protocol typically has lower engineering cost with that protocol, even when another one is superior on paper.

#### Diagnostics and Asset Management

Evaluate device diagnostics (standardized status categories such as NAMUR NE 107's failure, function check, out of specification, and maintenance required), network diagnostics (topology, link quality, error counters), and remote parameterization. Ethernet-based technologies generally provide richer diagnostics, standardized web or SNMP access, and easier integration with asset-management systems than low-speed serial buses.

#### Functional Safety

Safety-related communication usually follows the **black channel** principle. A safety protocol layer adds its own integrity measures (such as sequence numbers, time monitoring, and CRCs) on top of a standard transport, so the underlying network does not need to be certified itself. Functional safety fieldbus profiles are defined in the IEC 61784-3 family.

| Safety protocol | Common transport |
| --- | --- |
| PROFIsafe | PROFIBUS, PROFINET |
| CIP Safety | EtherNet/IP, DeviceNet |
| FSoE (Fail Safe over EtherCAT) | EtherCAT |
| openSAFETY | POWERLINK, other transports |
| CC-Link IE Safety | CC-Link IE |
| ASIsafe | AS-Interface |

Check that the target safety integrity level (SIL per IEC 61508 or performance level per ISO 13849) is supported, that certified safety devices are available, and that the existing safety controller supports the protocol.

#### Availability and Redundancy

| Mechanism | Applies to | Typical recovery behavior |
| --- | --- | --- |
| MRP (Media Redundancy Protocol, IEC 62439-2) | PROFINET and other Ethernet rings | Configurable profiles, commonly around 200 ms, with faster profiles available |
| DLR (Device Level Ring) | EtherNet/IP | Typically low milliseconds |
| PRP / HSR (IEC 62439-3) | Parallel or ring redundancy | Zero recovery time (bumpless) |
| RSTP | General Ethernet | Slower, with convergence in the order of seconds, so unsuitable for fast control loops |
| Cable redundancy options | EtherCAT and others | Ring-closing cable with automatic switchover |
| Redundant segments, couplers, or controllers | Process fieldbuses | Vendor-specific |

Choose the redundancy method from the maximum tolerable communication interruption. Many control applications tolerate several cycle times of interruption before a fault reaction, so verify the watchdog and recovery times together.

#### Cybersecurity

| Consideration | Notes |
| --- | --- |
| Exposure | IP-based networks are reachable by IT tools and attackers, so they need segmentation (zones and conduits, IEC 62443) |
| Protocol security features | OPC UA includes authentication and encryption. CIP Security exists for the CIP family. PROFINET Security specifications exist, and product support varies [Unverified: check current status and device support]. |
| Legacy serial buses | Lower remote exposure, but weak or absent authentication once physical access exists |
| Management protocols | Restrict name and address assignment and web services to authorized segments |
| Remote access | Prefer controlled gateways with authentication and logging |

#### Cost and Lifecycle

Total cost of ownership over $N$ years can be written as:

$$TCO = C_{hw} + C_{cab} + C_{eng} + C_{comm} + \sum_{t=1}^{N}\frac{C_{op,t}}{(1+r)^{t}}$$

where $C_{hw}$ is device and infrastructure hardware, $C_{cab}$ cabling and installation, $C_{eng}$ engineering, $C_{comm}$ commissioning and training, $C_{op,t}$ yearly operating and maintenance cost (including spares and downtime), and $r$ the discount rate.

| Cost driver | Notes |
| --- | --- |
| Cabling | Single-pair, bus-powered, or flat-cable systems reduce copper and terminations. Fiber adds cost but improves EMC and distance. |
| Engineering | Native platform support, templates, and automatic replacement features reduce hours |
| Commissioning | Remote parameterization and strong diagnostics reduce loop-check effort |
| Spares | A single technology reduces the spare parts inventory |
| Training | Existing staff competence is a cost saving |
| Obsolescence | Declining device portfolios increase long-term cost |

#### IT/OT Integration and Future Direction

Plants increasingly need direct access from device to enterprise systems. Relevant developments:

- **Ethernet-APL:** An enhanced physical layer for single-pair Ethernet based on 10BASE-T1L (IEEE 802.3cg), specifically expanded for process-industry use. It provides 10 Mbit/s full-duplex communication over distances up to 1,000 m on a single twisted pair and includes intrinsic safety capabilities. It is a physical layer that supports EtherNet/IP, HART-IP, OPC UA, PROFINET, or other higher-level protocols. The APL Project was formed by FieldComm Group, ODVA, OPC Foundation, and PROFIBUS & PROFINET International, together with industrial project members. Device portfolios continue to grow, so verify availability for the required device types. [Unverified: current portfolio breadth.] [ethernet apl +3](https://www.segger.com/products/connectivity/emnet/ethernet-apl/)
- **OPC UA FX (Field eXchange):** The OPC Foundation's Field Level Communications initiative started in November 2018 to extend OPC UA to field-level use cases including real-time, motion, and safety. An early specification set laid the groundwork for field-level OPC UA, with later extensions planned for controller-to-device and device-to-device use cases and for application profiles such as motion control devices, field instruments, and I/O peripherals. Controller-to-controller exchange was the first focus. Check the current specification and product status before planning around it. [Unverified: availability of certified products.] [opcfoundation](https://opcconnect.opcfoundation.org/2021/06/opc-ua-fx-field-exchange-release-candidate-1-completed/)[opcfoundation](https://opcconnect.opcfoundation.org/?p=3956)
- **Time-Sensitive Networking (TSN):** IEEE 802.1 standards that add time synchronization, scheduled traffic, and frame preemption to standard Ethernet, so real-time and IT traffic can share a network. Profile and product maturity vary. [Unverified: current product availability.]

### Technology Comparison

The tables are summaries for orientation. Values are typical and not guarantees.

#### Process-Oriented Technologies

| Technology | Medium and speed | Topology | Bus power | Hazardous-area use | Typical strengths | Typical limitations |
| --- | --- | --- | --- | --- | --- | --- |
| HART | FSK over 4–20 mA, 1200 bit/s | Point-to-point, multidrop | Loop powered | Yes, with standard IS practice | Very large installed base, keeps the analog signal, simple retrofit | Slow, limited data volume, one master at a time per loop |
| WirelessHART | IEEE 802.15.4 radio (2.4 GHz mesh) | Mesh | Battery or harvesting | Device-dependent | Retrofit without cabling | Update times of seconds, battery management, radio planning |
| FOUNDATION Fieldbus H1 | 31.25 kbit/s, IEC 61158-2 | Trunk and spur, tree | Yes | Yes (FISCO) | Function blocks and control in the field, rich data | Scheduling and linking complexity, few devices per IS segment |
| PROFIBUS PA | 31.25 kbit/s via segment coupler to DP | Trunk and spur | Yes | Yes (FISCO) | PA profile for process devices, integration with PROFIBUS DP | Coupler dependence, low speed |
| Ethernet-APL (with PROFINET, EtherNet/IP, HART-IP, OPC UA) | 10 Mbit/s single-pair Ethernet | Trunk and spur | Yes | Yes, intrinsic safety integrated | High bandwidth, IP-native, long reach | Newer infrastructure and device portfolio |
| Modbus RTU | RS-485, typically up to 115.2 kbit/s | Multidrop | No | Limited | Simple, widely supported | No standard device description, polling master, minimal diagnostics |

#### Factory and Machine-Oriented Technologies

| Technology | Medium and speed | Topology | Real-time class | Safety option | Typical strengths | Typical limitations |
| --- | --- | --- | --- | --- | --- | --- |
| PROFIBUS DP | RS-485, up to 12 Mbit/s | Line | Cyclic master-slave | PROFIsafe | Large installed base, robust | Legacy, limited diagnostics versus Ethernet |
| PROFINET | Ethernet 100 Mbit/s and higher | Line, star, ring | RT and IRT | PROFIsafe | Rich diagnostics, topology detection, broad portfolio | Configuration depth for IRT |
| EtherNet/IP (CIP) | Ethernet | Star, line, DLR ring | Producer-consumer, CIP Sync/Motion | CIP Safety | Object model, wide device range | Determinism depends on switch configuration and implementation |
| EtherCAT | Ethernet with on-the-fly processing | Line, branch, ring | Very short cycles | FSoE | High efficiency, tight synchronization | Special master requirements, topology planning |
| Modbus TCP | Ethernet | Star | Not deterministic | None standardized | Simple, easy integration | No real-time guarantee |
| POWERLINK | Ethernet | Line, star, ring options | Cycle-based scheduling | openSAFETY | Open implementation, deterministic | Smaller ecosystem [Unverified] |
| SERCOS III | Ethernet | Ring, line | Motion-oriented, 31.25 µs and up | CIP Safety on SERCOS | Motion synchronization | Specialized to drives |
| CC-Link IE Field | Gigabit Ethernet | Ring, star, line | Cyclic | CC-Link IE Safety | High bandwidth | Regional and vendor concentration [Unverified] |
| CANopen / DeviceNet | CAN, up to 1 Mbit/s | Trunk and drop | Event or cyclic | CANopen Safety, CIP Safety | Compact, robust | Speed and distance trade-off |
| IO-Link | 3-wire, 4.8 / 38.4 / 230.4 kbit/s | Point-to-point | Cyclic and acyclic data via master | IO-Link Safety | Parameter transfer to simple sensors, cost-effective | 20 m limit, needs a master |
| AS-Interface | Two-wire flat cable | Free topology | Cyclic master-slave | ASIsafe | Simple installation, power and data on one cable | Limited data per slave, short cycle limit |

### Decision Method: Knockout Criteria and Weighted Scoring

1. **Knockout (must-have) criteria:** Remove candidates that fail an absolute requirement, such as intrinsic safety, a maximum update time, required distance, a mandated standard, or a missing safety protocol.
2. **Weighted scoring:** Score the remaining candidates on each criterion on a common scale (for example 1 to 5), and weight the criteria by importance.
3. **Sensitivity check:** Vary the weights and scores of the critical criteria to see whether the ranking is stable.
4. **Pilot:** Test the leading candidate with real devices and measured timing.

With weights $w_i$ that sum to one and scores $s_{ij}$ of candidate $j$ on criterion $i$, the total score is:

$$S_j = \sum_{i} w_i\,s_{ij}, \qquad \sum_i w_i = 1$$

**Example**

The following Python script is illustrative. The weights and scores are invented for a packaging line whose existing PLC platform natively supports PROFINET. Different platforms, environments, or priorities change the result.

```python
weights = {
    "performance": 0.25,
    "ecosystem":   0.25,   # native platform and device support
    "diagnostics": 0.15,
    "safety":      0.10,
    "cost":        0.15,
    "openness":    0.10,
}
assert abs(sum(weights.values()) - 1.0) < 1e-9

scores = {   # 1 (poor) to 5 (excellent), illustrative
    "PROFINET":    {"performance": 4, "ecosystem": 5, "diagnostics": 5, "safety": 4, "cost": 4, "openness": 4},
    "EtherNet/IP": {"performance": 3, "ecosystem": 2, "diagnostics": 4, "safety": 4, "cost": 3, "openness": 4},
    "EtherCAT":    {"performance": 5, "ecosystem": 2, "diagnostics": 4, "safety": 4, "cost": 4, "openness": 4},
}

totals = {
    name: sum(weights[c] * s for c, s in crit.items())
    for name, crit in scores.items()
}

for name, total in sorted(totals.items(), key=lambda kv: kv[1], reverse=True):
    print(f"{name:<12} {total:.2f}")
```

**Output**

```plaintext
PROFINET     4.40
EtherCAT     3.75
EtherNet/IP  3.10
```

The ranking is driven largely by the ecosystem weight. Lowering that weight to zero (and renormalizing the rest) would favor the highest-performance candidate, which illustrates why a sensitivity check is part of the method.

### Scenario-Based Guidance

```mermaid
flowchart TD
    A["Start: define application domain and constraints"] --> B{"Hazardous areas with intrinsic safety needed?"}
    B -->|"Yes"| C{"New installation?"}
    C -->|"Yes"| D["Evaluate Ethernet-APL with PROFINET, EtherNet/IP or HART-IP, versus PROFIBUS PA or FOUNDATION Fieldbus H1, based on host support"]
    C -->|"No"| E["Keep installed HART, PA or FF segments and add gateways, remote I/O or HART-IP"]
    B -->|"No"| F{"Sub-millisecond synchronization or motion control?"}
    F -->|"Yes"| G["Evaluate EtherCAT, PROFINET IRT, SERCOS III, POWERLINK or TSN-based options"]
    F -->|"No"| H{"Does the controller platform dictate a protocol?"}
    H -->|"Yes"| I["Use the platform's native Industrial Ethernet and verify gaps"]
    H -->|"No"| J["Run weighted scoring across open candidates"]
    D --> K["Pilot, document decision, define migration path"]
    E --> K
    G --> K
    I --> K
    J --> K
```

| Scenario | Common starting points | Main reasons |
| --- | --- | --- |
| New chemical or oil and gas plant with Ex areas | Ethernet-APL-based devices where available, or PROFIBUS PA / FF H1 with established host support, plus HART for instruments | Intrinsic safety, long distances, bus power, asset management |
| Brownfield process plant with many HART devices | Keep HART, add HART-IP or multiplexers and remote I/O for digital access | Preserves wiring and loops, low migration risk |
| Packaging or assembly line | PROFINET or EtherNet/IP matching the PLC platform, plus IO-Link for sensors | Platform integration, diagnostics, device availability |
| Multi-axis motion machine | EtherCAT, PROFINET IRT, SERCOS III, or a TSN-based option | Synchronization and short cycle times |
| Simple machine with many binary sensors | AS-Interface or IO-Link on a master | Low wiring cost and simple installation |
| Mixed legacy plant | Gateways, proxies, or OPC UA at the supervisory level | Gradual migration without a full replacement |

### Migration and Coexistence

Plants rarely replace all field communication at once. Common coexistence methods:

- **Gateways and proxies:** Translate between technologies, for example PROFIBUS-to-PROFINET proxies, HART-to-Ethernet gateways, and Modbus gateways. They add latency and an extra configuration point.
- **Remote I/O with HART pass-through:** Brings HART device data to the control system without rewiring.
- **Layered architecture:** Use a process fieldbus or sensor network at the device level, Industrial Ethernet at the control level, and OPC UA toward higher-level systems.
- **Staged replacement:** Replace segments during planned shutdowns, and validate each stage with the same acceptance tests.

### Common Selection Mistakes

| Mistake | Effect | Prevention |
| --- | --- | --- |
| Choosing on cycle time alone | Overlooks diagnostics, tools, cost, and ecosystem | Use a multi-criteria matrix with knockout criteria |
| Ignoring device availability | Required devices do not exist for the chosen technology | Check the device list early |
| Underestimating engineering effort | Cost and schedule overruns | Pilot the engineering workflow, including device replacement |
| Skipping hazardous-area checks | Redesign late in the project | Include Ex and power limits as knockout criteria |
| Mixing too many technologies | Higher spares, training, and integration cost | Limit technologies per layer and justify each |
| Assuming gateways are transparent | Latency, data-model mismatches, extra faults | Test timing and function through the gateway |
| Neglecting security architecture | Flat networks and exposed services | Plan zones and conduits and restrict management protocols |
| Not documenting the decision | The rationale is lost at the next upgrade | Keep a decision record |

### Decision Record Template

```plaintext
Title:            Fieldbus selection for <area / project>
Date / Owner:     <date>, <name or role>
Context:          <application, plant area, constraints>
Requirements:     <performance, Ex zones, distances, safety level, availability>
Knockout limits:  <must-have criteria and their values>
Candidates:       <technologies evaluated>
Weights / scores: <table or reference to the matrix>
Sensitivity:      <criteria varied and effect on the ranking>
Pilot results:    <measured timing, interoperability, engineering effort>
Decision:         <selected technology and architecture>
Risks:            <known gaps and mitigations>
Migration plan:   <coexistence and future steps>
Review trigger:   <events or dates that reopen the decision>
```

**Conclusion**

Fieldbus selection works best as a staged, documented process. Define requirements across performance, physical layer, hazardous-area and power needs, safety, redundancy, security, ecosystem, and cost. Apply the must-have criteria first, and then rank the remaining candidates with a weighted matrix and a sensitivity check. Quantitative checks (reaction-time budget, network load, power budget, and total cost of ownership) make the comparison concrete, and a pilot with real devices confirms the paper assessment. Emerging developments such as Ethernet-APL, OPC UA FX, and TSN extend the options, but their product maturity should be verified for each project. The best choice is usually the technology that satisfies the hard constraints and best fits the plant's controller platform, devices, skills, and lifecycle plans.

**Related Topics**

- Fieldbus standards families: IEC 61158 and IEC 61784 communication profiles
- Process fieldbus physical layer: IEC 61158-2, FISCO, and segment design
- Ethernet-APL design: trunk and spur rules, power classes, and 2-WISE intrinsic safety
- Industrial Ethernet performance engineering: RT, IRT, TSN, and switch configuration
- Network redundancy protocols: MRP, DLR, PRP, HSR, and RSTP
- Functional safety communication: black channel principle and IEC 61784-3 profiles
- Device description and integration technologies: GSD/GSDML, EDS, ESI, IODD, EDD, FDT/DTM, FDI
- Network security for industrial systems: IEC 62443 zones, conduits, and protocol security features
- OPC UA information modeling, PubSub, and OPC UA FX
- Gateway and proxy design for mixed-protocol plants
- Total cost of ownership modeling for automation networks
- Commissioning, acceptance testing, and conformance testing of fieldbus installations