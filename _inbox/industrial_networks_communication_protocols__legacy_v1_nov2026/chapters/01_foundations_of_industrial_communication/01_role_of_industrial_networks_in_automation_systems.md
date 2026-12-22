## Role of Industrial Networks in Automation Systems

### Introduction

An **industrial network** is a communication infrastructure that connects the sensors, actuators, drives, controllers, operator interfaces, and enterprise systems of an automation system. It exchanges process data, commands, diagnostics, and configuration information among them. An **automation system** measures a physical process, executes control logic, and drives actuators to keep the process within desired limits. Industrial networks are the transport layer that turns these separate devices into a coordinated, observable, and maintainable system.

Before networking became common, each field device was wired individually to a central controller (point-to-point, "home-run" wiring). Industrial networks replaced this with shared or switched digital communication. This change reduced wiring, added diagnostics, and enabled integration with information systems.

### The Automation Hierarchy

Automation architectures are commonly described in functional levels. This model is derived from the Purdue Enterprise Reference Architecture and standardized in ISA-95 (IEC 62264). Each level has different communication demands.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" role="img" aria-label="Automation network hierarchy">
<rect x="0" y="0" width="800" height="420" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Automation Network Hierarchy (svg_diagram)</text>
<rect x="150" y="50" width="500" height="70" rx="6" fill="#dbe8fb" stroke="#2b5797" stroke-width="1.5" />
<text x="400" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Enterprise / Business (Levels 4-5)</text>
<text x="400" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ERP, MES, cloud analytics</text>
<text x="400" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">IT Ethernet, TCP/IP, HTTPS, MQTT</text>
<rect x="150" y="135" width="500" height="70" rx="6" fill="#e2f0d9" stroke="#548235" stroke-width="1.5" />
<text x="400" y="161" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Supervisory (Levels 2-3)</text>
<text x="400" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SCADA, HMI, historian, engineering workstation</text>
<text x="400" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">OPC UA, Modbus TCP, DNP3, vendor Ethernet</text>
<rect x="150" y="220" width="500" height="70" rx="6" fill="#fff2cc" stroke="#bf9000" stroke-width="1.5" />
<text x="400" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Control (Level 1)</text>
<text x="400" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC, DCS controller, motion controller, safety controller</text>
<text x="400" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">PROFINET, EtherNet/IP, EtherCAT, CC-Link IE</text>
<rect x="150" y="305" width="500" height="70" rx="6" fill="#fce4d6" stroke="#c55a11" stroke-width="1.5" />
<text x="400" y="331" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Field (Level 0)</text>
<text x="400" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Sensors, actuators, remote I/O, drives, valves</text>
<text x="400" y="367" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">IO-Link, AS-Interface, HART, PROFIBUS, 4-20 mA</text>
<line x1="90" y1="360" x2="90" y2="70" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="80" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111" transform="rotate(-90 80 215)">Data volume and cycle time increase</text>
<line x1="710" y1="70" x2="710" y2="360" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="730" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111" transform="rotate(90 730 215)">Determinism and speed requirements increase</text>
</svg>

| Level | Function | Typical Time Scale | Dominant Requirement |
| --- | --- | --- | --- |
| 0 - Field | Sensing and actuation | µs to ms | Determinism, low cost per node |
| 1 - Control | Real-time control logic | 1 ms to 100 ms | Deterministic cyclic exchange |
| 2 - Supervisory | Visualization, alarming, setpoints | 100 ms to seconds | Reliability, data consistency |
| 3 - Operations | Batch, scheduling, historians | seconds to minutes | Throughput, data integrity |
| 4/5 - Enterprise | Planning, logistics, analytics | minutes to days | Interoperability, security |

### Why Industrial Networks Are Used

#### Replacing Point-to-Point Wiring

In a conventional architecture, each sensor or actuator needs its own pair of conductors to the controller I/O cabinet. A network lets many devices share a medium or connect through short links to nearby switches or I/O blocks. The benefits are:

- Less cable, fewer terminations, and fewer cabinet and cable-tray resources.
- Shorter commissioning time, because there are fewer wires to check ("ring out").
- Easier expansion, since a new device attaches to the network rather than to a new home-run cable.
- Transmission of digital values, which avoids the drift and noise sensitivity of analog signals over long runs.

#### Core Functional Roles

| Role | Description | Example |
| --- | --- | --- |
| Process data exchange | Cyclic transfer of inputs and outputs between controller and field devices | PLC reads limit switches and writes valve commands every 2 ms |
| Parameterization and configuration | Acyclic reading and writing of device parameters | Changing a drive's ramp time from an engineering tool |
| Diagnostics and condition monitoring | Reporting device health, wire breaks, and maintenance needs | A pressure transmitter reports sensor drift |
| Controller-to-controller exchange | Coordinating multiple PLCs or DCS nodes | A line controller sends recipe data to a packaging controller |
| Supervisory and HMI access | Providing operator visualization, alarms, and setpoints | SCADA polls tank levels |
| Motion synchronization | Distributing a common time base to coordinate axes | Servo drives following a master encoder |
| Functional safety communication | Transporting safety-related data with defined integrity | Emergency stop status over a safety protocol |
| Vertical integration | Passing production data to MES, ERP, and cloud systems | OEE and batch data sent to a historian |
| Asset management | Remote device identification, firmware, and inventory | Reading device serial numbers from the network |

### Communication Concepts in Automation

#### Cyclic and Acyclic Traffic

**Cyclic** (periodic) traffic carries process data at a fixed update interval, usually with deterministic timing. **Acyclic** (event-driven or on-demand) traffic carries configuration, diagnostics, and alarms and must not disturb the cyclic data. Most industrial protocols reserve bandwidth or priority for cyclic data and let acyclic data use the remaining capacity.

#### Communication Models

| Model | Principle | Typical Use |
| --- | --- | --- |
| Master/slave (controller/device) | One master polls or addresses subordinate nodes | PROFIBUS DP, Modbus RTU, IO-Link |
| Client/server | A client requests, a server responds | Modbus TCP, OPC UA reads |
| Producer/consumer | A producer sends data identified by a tag, and any authorized consumer accepts it | CIP (EtherNet/IP) implicit messaging |
| Publish/subscribe | Publishers send to a broker or multicast group, and subscribers receive by topic | MQTT, OPC UA PubSub |
| Provider/consumer with summation frame | One frame passes through all nodes, and each node reads and writes its slice on the fly | EtherCAT |

#### Key Performance Metrics

- **Cycle time** ($T_{cycle}$): the interval at which cyclic data is refreshed.
- **Latency**: the delay from the data source to the destination.
- **Jitter**: the variation of latency or cycle start time from cycle to cycle.
- **Throughput**: the amount of data transferred per unit time.
- **Determinism**: the ability to bound latency and jitter predictably.
- **Availability and reliability**: the fraction of time the network functions correctly, and the probability of failure-free operation.

Network utilization for cyclic traffic can be estimated as:

$$U = \frac{N_{frames} \cdot S_{wire}}{T_{cycle} \cdot R}$$

where $N_{frames}$ is the number of frames per cycle, $S_{wire}$ is the frame size on the wire in bits (including preamble and interframe gap), $T_{cycle}$ is the cycle time in seconds, and $R$ is the link rate in bit/s.

A simplified worst-case response time from a field input change to the resulting output action is:

$$T_{resp} \approx T_{in} + T_{net,in} + 2\,T_{scan} + T_{net,out} + T_{out}$$

where $T_{in}$ is input filtering and sampling, $T_{net,in}$ and $T_{net,out}$ are the network update times for inputs and outputs, $T_{scan}$ is the controller scan time (the factor of 2 reflects an event arriving just after the input image is read), and $T_{out}$ is the output module and actuator delay. Actual behavior varies by controller, protocol, and configuration.

### Industrial Networks Compared with Related Approaches

| Characteristic | Hardwired I/O | Fieldbus (serial) | Industrial Ethernet | Office/IT Ethernet |
| --- | --- | --- | --- | --- |
| Wiring effort | Very high | Low | Low | Low |
| Typical speed | n/a | 9.6 kbit/s to 12 Mbit/s | 100 Mbit/s to 1 Gbit/s and up | 1 to 100 Gbit/s |
| Determinism | Inherent | Good (polled) | Good to excellent (with real-time extensions) | Not guaranteed (best effort) |
| Diagnostics | Minimal | Moderate | Rich | Rich (not process-aware) |
| Environmental rating | Device dependent | Industrial | Industrial (extended temperature, vibration, EMC) | Commercial |
| IT integration | Poor | Needs gateways | Native | Native |
| Lifecycle expectation | 20+ years | 15 to 25 years | 15 to 25 years | 3 to 7 years |

### Network Topologies and Availability

Common topologies include:

- **Line (daisy chain)**: minimal cabling, with devices having built-in switches.
- **Star**: central switch, easy troubleshooting, and a single point of failure at the switch.
- **Ring**: provides media redundancy through protocols such as MRP (Media Redundancy Protocol), RSTP, PRP, and HSR (the last two for zero-recovery-time redundancy).
- **Tree**: hierarchical combination of star segments.

Redundancy raises availability. For a series system, availability is the product of component availabilities:

$$A_{series} = \prod_{i=1}^{n} A_i$$

For two redundant parallel paths:

$$A_{parallel} = 1 - (1-A_1)(1-A_2)$$

### Real-Time Classes

Industrial networks are often grouped by how strictly they bound timing. The ranges below are typical and vary by technology and configuration.

| Class | Typical Cycle | Typical Jitter | Typical Applications |
| --- | --- | --- | --- |
| Non-real-time (best effort) | 100 ms and above | Not bounded | Configuration, MES, web access |
| Soft real-time | 10 to 100 ms | Tens of ms | Process monitoring, HMI updates |
| Hard real-time | 1 to 10 ms | Hundreds of µs | Discrete machine control |
| Isochronous real-time | Below 1 ms (often 31.25 µs to 1 ms) | Below 1 µs | Multi-axis motion, robotics |

Time-Sensitive Networking (TSN, IEEE 802.1 standards) extends standard Ethernet with time synchronization (IEEE 802.1AS), scheduled traffic (IEEE 802.1Qbv), frame preemption (IEEE 802.1Qbu and 802.3br), and redundancy (IEEE 802.1CB), so real-time and standard traffic can share one infrastructure.

### Safety and Security Roles

#### Functional Safety Communication

Safety functions such as emergency stop and light curtains can use the same physical network as standard control data through the **black channel** principle. The safety protocol layer assumes the underlying channel is untrusted and adds its own detection of corruption, repetition, loss, insertion, wrong sequence, wrong addressing, and excessive delay. Examples include PROFIsafe, CIP Safety, and Fail Safe over EtherCAT (FSoE). Safety integrity levels are defined in IEC 61508 and IEC 62061, and safety communication profiles are defined in IEC 61784-3.

#### Network Security

Connecting formerly isolated devices exposes them to cyber threats. IEC 62443 provides a framework for **zones** (groups of assets with common security requirements) and **conduits** (controlled communication paths between zones). Typical measures include network segmentation, industrial firewalls, demilitarized zones between OT and IT, role-based access, and secure protocols such as OPC UA with signing and encryption.

### Data Flow Through an Automation Network

```mermaid
flowchart TD
    S[Sensors and Actuators] -->|Process data, cyclic| IO[Remote I/O and Drives]
    IO -->|Industrial Ethernet or Fieldbus| PLC[PLC / DCS Controller]
    PLC -->|Setpoints, status via OPC UA| SCADA[SCADA / HMI]
    SCADA -->|Historical data| HIST[Historian / MES]
    HIST -->|Business data via MQTT or REST| ERP[ERP / Cloud Analytics]
    ENG[Engineering Station] -.->|Acyclic: configuration and diagnostics| PLC
    ENG -.->|Parameterization| IO
    SAFE[Safety Controller] <-->|Safety protocol over black channel| IO
    FW{{Industrial Firewall / DMZ}} --- SCADA
    FW --- HIST
```

### Worked Example

A packaging line has 100 field nodes (remote I/O blocks and drives), each exchanging 16 bytes of input and 16 bytes of output per cycle with a controller. The network is switched Ethernet at 100 Mbit/s with a 4 ms cyclic update. A sensor-to-actuator response requirement is below 20 ms, and the line needs a reduction in cabling compared with hardwired I/O.

**Example**

*Step 1: Estimate cyclic bandwidth.* Each cyclic payload is shorter than the 46-byte minimum Ethernet payload, so frames are padded. A minimum frame occupies 64 bytes, plus 8 bytes of preamble and 12 bytes of interframe gap, giving 84 bytes or 672 bits on the wire. Each node sends one input frame and receives one output frame per cycle:

$$S_{wire} = 84 \times 8 = 672\ \text{bit}$$



$$N_{frames} = 100 \times 2 = 200$$



$$U = \frac{200 \times 672}{0.004 \times 100\times10^{6}} = \frac{134400}{400000} = 0.336$$

*Step 2: Estimate response time.* Assume $T_{in}=1$ ms, $T_{net,in}=4$ ms, $T_{scan}=5$ ms, $T_{net,out}=4$ ms, and $T_{out}=1$ ms:

$$T_{resp} \approx 1 + 4 + 2(5) + 4 + 1 = 20\ \text{ms}$$

*Step 3: Compare wiring.* Hardwired I/O: 120 I/O points, each with a 2-conductor run averaging 40 m to a central cabinet, gives $120 \times 2 \times 40 = 9600$ m of conductor. Networked: 8 remote I/O stations daisy-chained with 15 m of Ethernet cable per hop ($8 \times 15 = 120$ m), plus local sensor wiring averaging 3 m per conductor ($120 \times 2 \times 3 = 720$ m), gives 840 m.

**Output**

| Metric | Result |
| --- | --- |
| Link utilization (cyclic only, 100 Mbit/s) | 33.6% |
| Worst-case response time (simplified model) | 20 ms (at the limit, so the cycle time or scan time must be reduced) |
| Conductor length, hardwired | 9600 m |
| Conductor length, networked | 840 m (about 91% less) |

The utilization leaves headroom for acyclic traffic, but a 20 ms response time exactly meets the requirement with no margin. Reducing $T_{cycle}$ to 2 ms and $T_{scan}$ to 3 ms would lower the estimate to $1+2+6+2+1=12$ ms. Note that at a 2 ms cycle the cyclic utilization doubles to 67.2%, which approaches common planning limits. The cable lengths, timing figures, and utilization are illustrative estimates, and actual values depend on protocol overhead, switch latency, topology, and device implementation.

### Design Considerations

1. **Match the network to the level.** Use deterministic protocols at the control level and standard IT protocols at the enterprise level, connected through gateways or OPC UA.
2. **Budget the latency end to end.** Include sensor filtering, network cycles, controller scan, and actuator response.
3. **Plan bandwidth with margin.** Industrial practice often keeps cyclic utilization well below link capacity so acyclic traffic and bursts do not disturb control [Inference: common planning guidance, not a universal standard].
4. **Segment and secure.** Apply zones and conduits, and place firewalls or DMZs between OT and IT.
5. **Design for availability.** Add ring redundancy or parallel paths where downtime is costly, and confirm recovery time meets the process tolerance.
6. **Use industrial-grade hardware.** Select components rated for temperature, vibration, electromagnetic interference, and ingress protection.
7. **Document and manage addresses.** Maintain IP plans, device names, and topology drawings for maintenance.
8. **Plan for lifecycle.** Automation assets often remain in service for decades, so consider long-term protocol support and migration paths.

### Common Pitfalls

- Using unmanaged office switches in control networks, which can lack priority handling and industrial ratings.
- Mixing large, bursty IT traffic (video, backups) with real-time control traffic without segmentation or traffic shaping.
- Ignoring cable and shielding practices, which can cause intermittent faults.
- Underestimating cybersecurity exposure once devices become network-accessible.
- Assuming advertised protocol cycle times equal system response times without accounting for controller scan and device processing.

**Key Points**

- Industrial networks connect field devices, controllers, supervisory systems, and enterprise applications, replacing point-to-point wiring.
- Their roles include process data exchange, configuration, diagnostics, motion synchronization, safety communication, vertical integration, and asset management.
- Requirements differ by level of the automation hierarchy: the lower levels demand determinism and short cycles, while the upper levels demand interoperability and throughput.
- Cyclic and acyclic traffic, communication models, and metrics such as cycle time, latency, and jitter define network behavior.
- Safety (black channel) and security (IEC 62443 zones and conduits) are integral network functions, not add-ons.
- Behavior and performance figures vary by protocol, vendor implementation, and configuration, so design should be validated by calculation and testing.

**Conclusion**

Industrial networks are the backbone of modern automation systems. They carry control data deterministically, expose diagnostics, coordinate motion, protect people through safety communication, and bring production data to business systems. A sound design starts from the automation hierarchy, matches protocols to each level's timing and reliability needs, budgets latency and bandwidth explicitly, and builds in redundancy and security from the start.

**Related Topics**

- Automation pyramid and ISA-95 / Purdue model in detail
- Fieldbus technologies (PROFIBUS, Modbus, CANopen, DeviceNet, Foundation Fieldbus)
- Industrial Ethernet protocols (PROFINET, EtherNet/IP, EtherCAT, POWERLINK, CC-Link IE)
- OSI model mapping for industrial protocols
- Real-time communication and determinism
- Time-Sensitive Networking (TSN)
- OPC UA and OT/IT convergence
- IO-Link and sensor-level communication
- Network topologies and media redundancy (MRP, RSTP, PRP, HSR)
- Functional safety communication (PROFIsafe, CIP Safety, FSoE)
- Industrial cybersecurity and IEC 62443
- Industrial wireless (WirelessHART, ISA100.11a, 5G private networks)
- Network design, commissioning, and troubleshooting