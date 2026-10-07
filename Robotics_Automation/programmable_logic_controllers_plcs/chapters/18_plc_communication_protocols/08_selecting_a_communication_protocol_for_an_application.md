## Selecting a Communication Protocol for an Application


### Overview

Selecting a communication protocol for a PLC-based application is a structured engineering decision that balances performance requirements (speed, determinism, payload size), physical constraints (distance, topology, environment, hazardous areas), ecosystem constraints (PLC vendor, installed base, device availability), functional requirements (safety, motion, redundancy, diagnostics), and lifecycle factors (cost, skills, long-term support, cybersecurity). No single protocol is optimal for every case; the goal is to choose the protocol, or combination of protocols, that meets the requirements with the least total cost and risk.

The protocols most commonly evaluated for PLC applications are:

| Category | Protocols |
| --- | --- |
| **Serial / legacy** | Modbus RTU (RS-485), RS-232 ASCII, PPI/MPI (vendor-specific) |
| **Classical fieldbus** | PROFIBUS DP/PA, DeviceNet, ControlNet, CANopen, CC-Link, INTERBUS, FOUNDATION Fieldbus H1 |
| **Industrial Ethernet** | PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, POWERLINK, CC-Link IE, SERCOS III |
| **Information / IT-OT** | OPC UA, MQTT, REST/HTTP, SNMP |
| **Point-to-point device level** | IO-Link, AS-Interface (AS-i), 4–20 mA / HART |

**Key Points**

- Start from requirements, not from a favorite protocol.
- The PLC vendor's native protocol frequently dominates the decision because it minimizes integration effort.
- Separate the **control/real-time layer** (PLC to I/O, drives) from the **information layer** (PLC to SCADA, MES, cloud); different protocols often serve each.
- Gateways make mixed-protocol architectures possible but add cost, latency, and failure points.
- Document the decision with weighted criteria so it can be reviewed and defended.

### Decision Framework

```mermaid
flowchart TD
    A[Define application requirements] --> B[Classify communication layer]
    B --> C1[Device level: sensors and actuators]
    B --> C2[Control level: PLC to I/O and drives]
    B --> C3[Controller to controller]
    B --> C4[Supervisory / IT-OT: SCADA, MES, cloud]
    C1 --> D1[IO-Link, AS-i, or fieldbus/Ethernet I/O]
    C2 --> D2[PROFINET, EtherNet/IP, EtherCAT, PROFIBUS, CANopen]
    C3 --> D3[Native peer protocol, OPC UA, Modbus TCP]
    C4 --> D4[OPC UA, MQTT, Modbus TCP, REST]
    D1 --> E[Screen by constraints: vendor, timing, safety, environment, cost]
    D2 --> E
    D3 --> E
    D4 --> E
    E --> F[Score candidates with weighted matrix]
    F --> G[Prototype / verify and document decision]
```

**Recommended process:**

1. **Capture requirements** (functional, timing, environmental, safety, security, lifecycle).
2. **Identify the communication layers** the system needs.
3. **Screen out** protocols that fail hard constraints (for example, the PLC does not support them, or timing cannot be met).
4. **Score** the remaining candidates using a weighted decision matrix.
5. **Validate** with calculations (cycle time, bandwidth, power budget) and, when risk is high, a pilot test.
6. **Document** assumptions, the chosen protocol, and the fallback option.

### Requirements to Capture

#### Performance and Timing

| Parameter | Question to Answer | Typical Ranges |
| --- | --- | --- |
| **Update/cycle time** | How fast must data reach the consumer? | Motion: 31.25 µs–1 ms; discrete I/O: 1–10 ms; process: 100 ms–1 s; supervisory: 1 s or slower |
| **Jitter** | How much variation in timing is tolerable? | Coordinated motion needs sub-microsecond; general I/O tolerates ms-level |
| **Determinism** | Is guaranteed delivery time required or is best-effort acceptable? | Hard real-time vs soft real-time vs non-real-time |
| **Payload per node** | How many bytes of process data per device? | Bits (sensors) to hundreds of bytes (drives, gateways) |
| **Node count** | How many devices per network? | Tens to thousands |
| **Data type** | Cyclic process data, acyclic parameters, diagnostics, large files? | Mixed |

A first-pass cycle time check for a polled network can be estimated as:

$$T_{cycle} \approx \sum_{i=1}^{n} \left( T_{tx,i} + T_{rx,i} + T_{proc,i} \right) + T_{overhead}$$

where $n$ is the number of nodes, $T_{tx,i}$ and $T_{rx,i}$ are the frame transmission times to and from node $i$, $T_{proc,i}$ is the device processing time, and $T_{overhead}$ is protocol and controller overhead. This is a rough approximation; vendor sizing tools give authoritative values.

Frame transmission time follows from the frame length and bit rate:

$$T_{frame} = \frac{N_{bits}}{R_{bit}}$$

For example, a 100-byte Ethernet frame (plus preamble and interframe gap, roughly 120 bytes on the wire) at 100 Mbit/s takes about $\frac{960}{100 \times 10^{6}} = 9.6\ \mu s$.

#### Physical and Environmental

| Parameter | Considerations |
| --- | --- |
| **Distance** | Copper Ethernet is limited to 100 m per segment; RS-485 up to 1200 m at low speed; fiber for kilometers; wireless with limitations |
| **Topology** | Line, star, ring, tree; in-machine daisy chain vs plant-wide star |
| **EMC environment** | Drives, welders, and high-voltage cabling favor shielded cable or fiber |
| **Hazardous areas** | Intrinsic safety needs PROFIBUS PA, FOUNDATION Fieldbus, Ethernet-APL, HART, or barriers/isolators |
| **Power over the bus** | Bus-powered devices are provided by DeviceNet, PROFIBUS PA, IO-Link, AS-i, APL |
| **Mobility** | Rotating or moving parts may need slip rings, wireless, or flexible cable rated for continuous flexing |
| **Ingress protection** | IP20 in cabinets versus IP65/67 (M12) for field mounting |

#### Functional Requirements

- **Functional safety:** PROFIsafe (PROFINET/PROFIBUS), CIP Safety (EtherNet/IP/DeviceNet), FSoE (EtherCAT), openSAFETY (POWERLINK), CANopen Safety, and CC-Link IE Safety allow safety data over the standard network using the black-channel principle, which reduces separate safety wiring.
- **Motion control:** Requires synchronization and low jitter, so options include EtherCAT, PROFINET IRT, SERCOS III, POWERLINK, CIP Motion, and CANopen (CiA 402) at moderate performance.
- **Redundancy:** Ring topologies (MRP, DLR, HSR, PRP), redundant controllers, and dual networks.
- **Diagnostics and asset management:** Acyclic parameter access, standardized diagnostics, and remote device configuration.
- **Device replacement:** Automatic replacement via topology detection (LLDP on PROFINET) reduces downtime.
- **Analog and process instrumentation:** HART (superimposed on 4–20 mA), PROFIBUS PA, FOUNDATION Fieldbus, and Ethernet-APL.

#### Security and Lifecycle

- **Security features:** CIP Security, PROFINET Security, OPC UA security (certificates, encryption), and TLS-enabled MQTT. Serial and legacy Modbus have no native authentication or encryption.
- **Lifecycle status:** Consider whether the protocol is growing, stable, or declining (for example, DeviceNet, ControlNet, and PROFIBUS are mature, and new projects lean towards Ethernet-based alternatives). [Inference] Long-term availability of certain legacy components may decrease, so check vendor lifecycle notices.
- **Skills and tooling:** Maintenance staff experience, availability of diagnostic tools, and vendor support.
- **Openness:** Multi-vendor availability versus single-vendor dependence.

### Protocol Characteristics at a Glance

| Protocol | Physical / Speed | Real-Time Capability | Topology | Device Description | Safety Option | Typical Strength |
| --- | --- | --- | --- | --- | --- | --- |
| **Modbus RTU** | RS-485, up to about 115 kbit/s (typical) | Master/slave polling, soft | Multidrop bus | None (register map) | None | Simplicity, universal support |
| **Modbus TCP** | Ethernet | Best effort | Star | None | None | Easy integration, SCADA links |
| **PROFIBUS DP** | RS-485, up to 12 Mbit/s | Cyclic, deterministic | Line | GSD | PROFIsafe | Large installed base |
| **PROFIBUS PA** | MBP, 31.25 kbit/s | Cyclic | Line/tree with couplers | GSD + PA profile | Limited | Process, intrinsic safety |
| **PROFINET (RT/IRT)** | Ethernet, 100 Mbit/s–1 Gbit/s | RT ~1 ms, IRT below 1 ms | Line, star, ring | GSDML | PROFIsafe | Broad, motion-capable |
| **EtherNet/IP** | Ethernet | Producer/consumer; ms-level | Star, ring (DLR) | EDS | CIP Safety | IT-friendly, CIP object model |
| **EtherCAT** | Ethernet (100 Mbit/s) | On-the-fly processing; ~100 µs cycles | Line, tree, ring | ESI | FSoE | Very fast, low jitter |
| **DeviceNet** | CAN, 125–500 kbit/s | Priority-based | Trunk/drop | EDS | CIP Safety | Bus-powered devices |
| **ControlNet** | 5 Mbit/s coax/fiber | Time-scheduled | Bus/tap | EDS | CIP Safety | Deterministic, redundant media |
| **CANopen** | CAN, up to 1 Mbit/s | Priority-based; SYNC | Line | EDS/DCF | CANopen Safety | Embedded, mobile machinery |
| **IO-Link** | Point-to-point, 4.8–230 kbit/s | Cyclic | Star (master with ports) | IODD | IO-Link Safety | Smart sensors, parameter management |
| **AS-Interface** | 2-wire flat cable | Cyclic, ~5 ms typical | Free (bus, tree) | Profiles | ASIsafe | Low-cost binary I/O |
| **OPC UA** | TCP/IP; pub/sub optional over UDP or TSN | Not hard real-time (unless over TSN) | Any IP network | Information models | Not applicable | Vendor-neutral data exchange |
| **MQTT** | TCP/IP | Not real-time | Broker-based | None (topic conventions) | None | Cloud and IIoT |

Figures are typical and vary by vendor, configuration, and network load.

### Selection Criteria by Layer

#### Device Level (Sensors and Actuators)

| Requirement | Suitable Choices |
| --- | --- |
| Binary sensors and actuators at minimal cost | AS-Interface, discrete I/O on a fieldbus/Ethernet node |
| Smart sensors needing parameter management and diagnostics | IO-Link |
| Legacy analog instruments | 4–20 mA with HART |
| Bus-powered field devices in hazardous areas | PROFIBUS PA, FOUNDATION Fieldbus, Ethernet-APL |

IO-Link is typically used as a sub-network beneath a fieldbus/Ethernet master (an IO-Link master module presents its ports as I/O data to the PLC network).

#### Control Level (PLC to Remote I/O and Drives)

| Requirement | Suitable Choices |
| --- | --- |
| Siemens-centric plant | PROFINET (PROFIBUS for legacy) |
| Rockwell-centric plant | EtherNet/IP (DeviceNet/ControlNet for legacy) |
| Beckhoff or high-speed multi-axis machine | EtherCAT |
| Mitsubishi-centric plant | CC-Link IE |
| Mobile machines or embedded devices | CANopen (or J1939 where applicable) |
| Multi-vendor mixed control system | Whichever open standard the majority of devices and the primary PLC support, plus gateways for the rest |
| CODESYS-based controllers | EtherCAT, PROFINET, EtherNet/IP, CANopen, depending on runtime licenses |

#### Controller-to-Controller

- **Native peer mechanisms:** produced/consumed tags (EtherNet/IP), controller-to-controller I-Device or PUT/GET (PROFINET/S7), and vendor-specific data exchange.
- **OPC UA client/server or PubSub** for cross-vendor exchange.
- **Modbus TCP** as a simple lowest-common-denominator option (data types and structure must be agreed on manually).

#### Supervisory and IT-OT Integration

| Requirement | Suitable Choices |
| --- | --- |
| Standardized, semantic, secure data model | OPC UA (with companion specifications such as PackML, Euromap, and others as applicable) |
| Lightweight publish/subscribe to cloud and edge | MQTT (frequently with Sparkplug B for payload and state conventions) |
| Simple register-based SCADA polling | Modbus TCP |
| Network health monitoring | SNMP |
| Web-based configuration and reporting | HTTP/HTTPS, REST (device-dependent) |

### Weighted Decision Matrix

A weighted matrix makes the trade-offs explicit.

**Procedure:**

1. List the criteria (for example, PLC compatibility, timing, safety, cost, skills, security, lifecycle).
2. Assign a weight $w_j$ to each criterion (weights sum to 1).
3. Score each candidate protocol $s_{ij}$ per criterion (for example, 1–5).
4. Compute the total score:

$$S_i = \sum_{j=1}^{m} w_j \cdot s_{ij}$$

5. Rank candidates; treat hard constraints (pass/fail) as filters before scoring.

**Example: Packaging machine with a Siemens controller, 12 servo axes, and safety**

| Criterion | Weight | PROFINET IRT | EtherNet/IP | EtherCAT | Modbus TCP |
| --- | --- | --- | --- | --- | --- |
| Native PLC support | 0.25 | 5 | 2 | 3 | 3 |
| Motion sync capability | 0.25 | 5 | 3 | 5 | 1 |
| Integrated safety | 0.15 | 5 | 3 | 4 | 1 |
| Device availability (drives, I/O) | 0.15 | 5 | 4 | 4 | 3 |
| Team skills | 0.10 | 5 | 2 | 3 | 4 |
| Cost | 0.10 | 4 | 4 | 4 | 5 |

Calculating the PROFINET IRT total:

$$S = 0.25(5) + 0.25(5) + 0.15(5) + 0.15(5) + 0.10(5) + 0.10(4) = 1.25 + 1.25 + 0.75 + 0.75 + 0.50 + 0.40 = 4.90$$

The others come to about $S_{EtherNet/IP} = 0.50 + 0.75 + 0.45 + 0.60 + 0.20 + 0.40 = 2.90$, $S_{EtherCAT} = 0.75 + 1.25 + 0.60 + 0.60 + 0.30 + 0.40 = 3.90$, and $S_{Modbus\ TCP} = 0.75 + 0.25 + 0.15 + 0.45 + 0.40 + 0.50 = 2.50$.

The scores in this example are illustrative and reflect a stated assumption (Siemens controller, PROFINET-capable drives available); a different ecosystem would change the ranking.

### Worked Selection Scenarios

#### Scenario 1: Water Treatment Plant Expansion

**Requirements:** Distributed pump stations and instruments over 2 km, process values updated every 1 s, existing Rockwell controllers, some instruments in a classified area, remote SCADA.

**Analysis:**

- Timing is relaxed, so real-time Ethernet is not driven by speed.
- Distance suggests fiber backbone with switches or radio/cellular for remote sites.
- Existing Rockwell PLCs favor EtherNet/IP for I/O and drives.
- Classified-area instruments can use HART or intrinsically safe fieldbus (or Ethernet-APL if devices are available).
- SCADA integration via OPC UA or the SCADA vendor's native driver.

**Result:** EtherNet/IP over a fiber ring (DLR or RSTP) for controllers and I/O; HART for legacy analog instruments in the hazardous area; OPC UA to the SCADA/historian.

#### Scenario 2: High-Speed Printing Machine

**Requirements:** 16 servo axes, cycle of 250 µs or below with sub-microsecond jitter, integrated safety, single-vendor drives.

**Analysis:**

- Motion synchronization is the dominant requirement.
- Candidates: EtherCAT, PROFINET IRT, SERCOS III, or POWERLINK, chosen by controller and drive vendor support.
- Safety over the same network (FSoE or PROFIsafe) reduces wiring.

**Result:** EtherCAT (with FSoE) or PROFINET IRT (with PROFIsafe), depending on the PLC/drive ecosystem. Verify achievable cycle time with the vendor's configuration tool.

#### Scenario 3: Mobile Machinery Controller

**Requirements:** Ruggedized, low-cost, vibration-tolerant, small payloads, controllers and sensors from several suppliers.

**Analysis:**

- CAN-based protocols suit embedded and mobile designs.
- CANopen (or J1939 in engine/vehicle contexts) is broadly supported.
- Wiring is simple and robust, and bandwidth needs are modest.

**Result:** CANopen with CiA 401/402 profiles; use a CAN-to-Ethernet gateway for telematics.

#### Scenario 4: Brownfield Retrofit With Legacy PROFIBUS

**Requirements:** Replace an obsolete PLC while keeping 200 PROFIBUS DP field devices, then gradually modernize.

**Analysis:**

- Rewiring everything is costly and risky.
- A new PLC with PROFINET can reach PROFIBUS devices through a PROFINET-to-PROFIBUS gateway (proxy).
- The migration can proceed cabinet by cabinet.

**Result:** PROFINET as the new backbone, gateways for PROFIBUS segments, and a phased device replacement plan.

#### Scenario 5: Smart Factory Data Collection

**Requirements:** Collect machine data from mixed-vendor PLCs into an MES and cloud analytics.

**Analysis:**

- Cyclic control traffic should remain isolated on the control network.
- A vendor-neutral, secure information model is valuable.

**Result:** OPC UA server on each PLC (or an edge gateway), MQTT (possibly with Sparkplug B) to the cloud broker, and network segmentation through an industrial DMZ.

### Interoperability and Gateways

When protocols must be mixed, choose the integration approach deliberately.

| Approach | Description | Pros | Cons |
| --- | --- | --- | --- |
| **Native controller support** | PLC directly supports multiple protocols via communication modules | Tight integration, common engineering | Extra licenses and modules |
| **Protocol gateway** | Device translates between two protocols | Retains legacy devices | Added latency, mapping effort, single point of failure |
| **Proxy device** | Presents devices of one network as native devices of another (for example, PROFIBUS slaves as PROFINET devices) | Simple engineering | Vendor-dependent |
| **Edge/IIoT gateway** | Collects data from many protocols and publishes it via OPC UA/MQTT | Decouples the IT layer | Not for closed-loop control |
| **Software (soft PLC/CODESYS)** | Runtime with multiple protocol stacks | Flexibility | Licensing, real-time performance dependent on platform |

**Design guidelines for gateways:**

- Document the data mapping (address, type, byte order, scaling).
- Consider added latency and update rate limits; a gateway can become the slowest element in the chain.
- Provide redundancy where the gateway is critical.
- Ensure diagnostics propagate (for example, bad-quality flags and communication faults).
- Watch byte and word order differences (endianness), a frequent source of Modbus integration errors.

### Network Design Verification

After a candidate is selected, verify the design with calculations and checks.

**Bandwidth check (Ethernet):**

$$U = \frac{\sum_{i} \frac{(P_i + O) \times 8}{T_{update,i}}}{R_{link}} \times 100\%$$

where $P_i$ is the payload of connection $i$ in bytes, $O$ is the per-frame overhead (Ethernet, IP/UDP, and protocol headers), $T_{update,i}$ is the update interval in seconds, and $R_{link}$ is the link rate in bit/s. A commonly used guideline is to keep sustained utilization well below saturation, for example under 30–50 percent on a shared link, leaving margin for bursts [Inference: the exact threshold depends on the protocol and switch architecture].

**Example: 100 devices, each 32 bytes of payload at a 10 ms update interval, 60 bytes of overhead**

$$U = \frac{100 \times \frac{(32+60) \times 8}{0.010}}{100 \times 10^{6}} \times 100\% = \frac{100 \times 73{,}600}{10^{8}} \times 100\% = 7.36\%$$

**Checklist:**

- Verify that the controller's maximum number of connections/devices and I/O size limits are not exceeded.
- Confirm the minimum update times supported by every device against the intended cycle.
- Calculate the bus/segment power budget for bus-powered networks (voltage drop and current).
- Check cable lengths, stub limits, and termination rules for serial buses and CAN.
- Verify topology limits, such as maximum line depth for daisy-chained Ethernet devices and ring sizes.
- Plan IP addressing, VLANs, and multicast handling (for example, IGMP snooping for EtherNet/IP).
- Confirm the switches support required features (QoS, LLDP, MRP/DLR, IGMP, SNMP).
- Test worst-case failure scenarios, including cable break, power loss, and controller failover.

### Cost and Lifecycle Considerations

| Cost Element | Considerations |
| --- | --- |
| **Hardware** | Interface modules, licensed protocol stacks, managed switches, connectors, cabling |
| **Engineering** | Tooling, configuration effort, device description files, gateway mapping |
| **Installation** | Cable type, connectorization, distance, labor; bus-based systems may need fewer cable runs |
| **Commissioning** | Diagnostics quality, device auto-naming, standardized profiles |
| **Maintenance** | Spare parts, staff training, diagnostic tools, availability of replacement devices |
| **Certification and testing** | Conformance testing may be required for device makers; system owners should prefer certified components |
| **End of life** | Vendor roadmaps, obsolescence, migration strategy |

Total cost of ownership over the plant's life usually outweighs the initial hardware price.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Choosing the protocol from marketing claims alone | Real performance below expectations | Check vendor timing data and run a pilot |
| Ignoring the PLC vendor ecosystem | Costly gateways, limited support | Weight native support strongly |
| Mixing unmanaged switches into real-time networks | Multicast flooding, jitter | Use managed industrial switches |
| Overlooking cybersecurity | Exposure to unauthorized access | Segment networks; apply IEC 62443 principles; enable protocol security features where supported |
| Not planning for future expansion | Node, bandwidth, or address limits reached | Reserve capacity (for example, 20–30 percent) |
| Underestimating gateway latency | Control loop instability | Keep closed-loop control on the native network |
| Neglecting cable and installation quality | Intermittent faults | Follow protocol installation guidelines; use certified cable |
| Selecting a declining technology for new projects | Future migration cost | Consider lifecycle stage and vendor roadmap |
| Treating OPC UA or MQTT as a fieldbus replacement | Insufficient determinism for control | Use them for information exchange unless a real-time extension (for example, OPC UA over TSN) is supported and verified |

### Emerging Trends to Consider

- **Time-Sensitive Networking (TSN):** IEEE 802.1 standards for deterministic Ethernet, being adopted by PROFINET, OPC UA PubSub, and CIP. [Inference] Broad multi-vendor availability is still growing, so verify product support.
- **Ethernet-APL:** Two-wire, intrinsically safe Ethernet for process instruments (10BASE-T1L), supporting PROFINET, EtherNet/IP, HART-IP, and OPC UA in process plants.
- **Single Pair Ethernet (SPE):** Reduces cabling for field devices and sensors.
- **OPC UA FX (Field eXchange):** A specification for controller-to-controller and controller-to-device communication over OPC UA with TSN. [Unverified] Maturity and product availability should be checked with vendors.
- **MQTT/Sparkplug** and edge gateways for IIoT.
- **5G and private wireless** for mobile assets, where latency and reliability need to be validated per use case.

### Decision Checklist

Use this list to confirm the selection is complete.

1. Have the required cycle times, jitter tolerances, and data volumes been quantified?
2. Does the chosen PLC natively support the protocol, and with how many nodes and connections?
3. Are all the required field devices available with the chosen protocol (or through a gateway)?
4. Are safety, motion, and redundancy needs covered on the same network, or through a separate approach?
5. Are distance, topology, environment, and hazardous-area requirements satisfied?
6. Has network capacity been calculated with margin?
7. Are security features and segmentation defined?
8. Are skills, tools, and support available?
9. Has the lifecycle position and long-term supply of components been checked?
10. Is the decision documented with the weighted matrix, assumptions, and a fallback?

### Conclusion

Selecting a communication protocol is an engineering trade-off across timing, physical, functional, ecosystem, security, and lifecycle dimensions. A repeatable process, in which requirements are captured, hard constraints are filtered, candidates are scored, the design is verified with calculations, and the decision is documented, produces defensible outcomes. In practice, the PLC vendor ecosystem, motion and safety needs, and the need to separate real-time control from IT-OT information exchange are the dominant factors, and mixed architectures with carefully designed gateways are common. Behavior and limits vary by vendor, firmware, and installation, so confirm all figures with manufacturer documentation and protocol specifications before finalizing a design.

**Related Topics**

- Weighted decision matrices and requirements engineering for automation projects
- Industrial network architecture and segmentation (Purdue model, IEC 62443 zones and conduits)
- Time-Sensitive Networking (TSN) and OPC UA FX
- Ethernet-APL and process automation networks
- Functional safety communication (PROFIsafe, CIP Safety, FSoE)
- Protocol gateways, proxies, and data mapping practices
- Migration strategies from legacy fieldbuses to Industrial Ethernet
- Network bandwidth, latency, and cycle time calculation
- IO-Link and AS-Interface for device-level connectivity
- OPC UA and MQTT for IT-OT integration