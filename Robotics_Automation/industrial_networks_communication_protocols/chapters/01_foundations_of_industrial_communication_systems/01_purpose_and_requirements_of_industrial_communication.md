## Purpose and Requirements of Industrial Communication


### Definition and Scope

Industrial communication refers to the exchange of data between sensors, actuators, controllers, human-machine interfaces (HMIs), and enterprise systems within manufacturing, process, and infrastructure environments. Unlike general-purpose IT networking, industrial communication is designed to satisfy real-time, deterministic, and safety-critical requirements imposed by physical processes.

The domain spans multiple layers of the automation hierarchy, commonly modeled by the **Purdue Enterprise Reference Architecture (PERA)**:

- **Level 0**: Physical process (sensors, actuators)
- **Level 1**: Basic control (PLCs, DCS controllers)
- **Level 2**: Supervisory control (SCADA, HMI)
- **Level 3**: Manufacturing operations management (MES)
- **Level 4/5**: Enterprise business systems (ERP)

### Why Industrial Communication Differs from IT Networking

**Key Points**

- **Determinism**: Many control loops require bounded, predictable latency (often sub-millisecond to a few milliseconds) rather than best-effort delivery.
- **Real-time constraints**: Cycle times for motion control or safety interlocks are frequently in the 1–10 ms range, whereas typical IT applications tolerate hundreds of milliseconds.
- **Environmental robustness**: Industrial networks must tolerate electromagnetic interference (EMI), vibration, temperature extremes, and moisture — conditions rarely encountered in office IT.
- **Longevity**: Industrial equipment lifecycles span 15–25 years, compared to 3–5 years typical in IT, requiring long-term protocol stability and backward compatibility.
- **Availability**: Downtime in a production line has direct financial and safety consequences, so networks are often designed with redundancy (ring topologies, redundant media).

### Core Functional Requirements

#### 1. Determinism and Latency Bounds

Control applications are classified by their tolerance for jitter and delay:

| Application Class | Typical Cycle Time | Jitter Tolerance |
| --- | --- | --- |
| Motion control / servo drives | 250 µs – 1 ms | < 1 µs |
| Closed-loop process control | 1 – 10 ms | < 100 µs |
| Discrete I/O (PLC scan) | 10 – 50 ms | < 1 ms |
| Supervisory/SCADA polling | 100 ms – 1 s | Seconds tolerable |
| Enterprise reporting | Seconds – minutes | Not critical |

$$\text{Jitter} = \max(t_i) - \min(t_i) \quad \text{for cycle times } t_i \text{ over } N \text{ samples}$$

#### 2. Reliability and Fault Tolerance

Industrial networks commonly implement:

- **Redundant topologies** (ring, dual-homing) with fast reconvergence protocols such as Media Redundancy Protocol (MRP), typically targeting reconvergence times under 200 ms.
- **Error detection** via CRC checks at the data-link layer, often supplemented by application-layer watchdogs.
- **Graceful degradation**, where a network fault triggers a safe state (e.g., outputs de-energized) rather than undefined behavior.

#### 3. Safety Integration

Functional safety communication (e.g., safety-rated I/O signals) is layered on top of standard industrial protocols using a "black channel" principle: the safety protocol assumes the underlying network is unreliable and adds its own sequence numbers, timeouts, and CRCs, allowing safety-rated data to travel over standard, non-safety-certified infrastructure. This approach underlies safety extensions such as PROFIsafe and CIP Safety.

#### 4. Interoperability

Because industrial plants integrate equipment from many vendors, communication standards must support:

- Common data models (e.g., IEC 61131-3 data types)
- Standardized device description files (GSD, EDS) that describe a device's capabilities to configuration tools
- Gateway/protocol translation where native interoperability is absent

#### 5. Security

Industrial control systems (ICS) were historically designed assuming physical isolation ("air-gapping"), but increasing IT/OT convergence has exposed them to cyber risk. Requirements now commonly include:

- Network segmentation via the **Purdue Model** and demilitarized zones (DMZs) between IT and OT
- Authentication and encryption at the application layer, since many legacy fieldbus protocols lack native security
- Defense-in-depth frameworks such as **IEC 62443**, which defines security levels (SL 0–4) for zones and conduits

### Data Characteristics in Industrial Systems

Industrial traffic differs from typical IT traffic in payload size and pattern:

- **Small, frequent payloads**: A typical I/O update might carry only a few bytes (e.g., a single sensor reading) but repeats every few milliseconds.
- **Mixed traffic classes**: Cyclic real-time data (I/O updates) coexists with acyclic traffic (configuration, diagnostics, alarms) on the same network, requiring traffic prioritization mechanisms such as IEEE 802.1Q VLAN tagging or Time-Sensitive Networking (TSN) traffic classes.
- **Time synchronization**: Coordinated multi-axis motion or distributed measurement requires clock synchronization, commonly achieved via IEEE 1588 Precision Time Protocol (PTP), which can achieve sub-microsecond accuracy across a local network.

### Illustration: Communication Requirements Across the Automation Pyramid (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Automation Pyramid — Communication Requirements (svg_diagram)</text>
<polygon points="320,50 480,140 160,140" fill="#dbe9ff" stroke="#2b5797" stroke-width="1.5" />
<text x="320" y="100" text-anchor="middle" font-size="12">Enterprise (ERP)</text>
<text x="320" y="118" text-anchor="middle" font-size="10">Seconds–minutes latency</text>
<polygon points="160,140 480,140 500,200 140,200" fill="#cfe3ff" stroke="#2b5797" stroke-width="1.5" />
<text x="320" y="165" text-anchor="middle" font-size="12">MES / Operations</text>
<text x="320" y="183" text-anchor="middle" font-size="10">Sub-second to seconds</text>
<polygon points="140,200 500,200 520,270 120,270" fill="#b9d6ff" stroke="#2b5797" stroke-width="1.5" />
<text x="320" y="230" text-anchor="middle" font-size="12">SCADA / HMI Supervisory</text>
<text x="320" y="248" text-anchor="middle" font-size="10">100 ms – 1 s</text>
<polygon points="120,270 520,270 545,340 95,340" fill="#a2c9ff" stroke="#2b5797" stroke-width="1.5" />
<text x="320" y="300" text-anchor="middle" font-size="12">Basic Control (PLC / DCS)</text>
<text x="320" y="318" text-anchor="middle" font-size="10">1 – 50 ms, deterministic</text>
<polygon points="95,340 545,340 570,410 70,410" fill="#8bbcff" stroke="#2b5797" stroke-width="1.5" />
<text x="320" y="370" text-anchor="middle" font-size="12">Field Level (Sensors / Actuators)</text>
<text x="320" y="388" text-anchor="middle" font-size="10">&lt; 1 ms, hard real-time</text>
</svg>

### Requirements Mapping to Protocol Design Choices

```mermaid
flowchart TD
    A[Requirement: Determinism] --> B[Fixed time-slot scheduling]
    A --> C[TSN traffic shaping]
    D[Requirement: Reliability] --> E[Ring redundancy - MRP]
    D --> F[Dual-homed switches]
    G[Requirement: Safety] --> H[Black channel principle]
    H --> I[Sequence numbers, CRC, timeout]
    J[Requirement: Interoperability] --> K[Standardized device description files]
    L[Requirement: Security] --> M[Purdue Model segmentation]
    L --> N[IEC 62443 zones and conduits]
```

### Practical Example: Deriving Bandwidth Requirements

Consider a bottling line with 200 discrete I/O points, each polled every 10 ms, with each I/O update carrying 2 bytes of payload plus 20 bytes of protocol overhead (headers, CRC):

$$\text{Data per cycle} = 200 \times (2 + 20)\ \text{bytes} = 4400\ \text{bytes}$$



$$\text{Required throughput} = \frac{4400\ \text{bytes} \times 8\ \text{bits/byte}}{10\ \text{ms}} = 3.52\ \text{Mbps}$$

This is comfortably within standard 100 Mbps industrial Ethernet capacity, but the calculation illustrates why cycle time — not raw payload size — typically dominates capacity planning in industrial networks, since protocol overhead can exceed 90% of frame size for small I/O payloads. [Inference: the specific overhead ratio depends on the protocol and frame structure chosen; the general principle that overhead dominates for small cyclic payloads is well established.]

### Common Pitfalls

- Assuming standard Ethernet/TCP-IP behavior (e.g., collision backoff, variable-length queuing delay) is acceptable for hard real-time control without additional mechanisms such as TSN or dedicated fieldbus scheduling.
- Treating security as unnecessary due to physical isolation assumptions, despite increasing IT/OT connectivity via remote access and cloud reporting.
- Underestimating diagnostic/acyclic traffic bandwidth, which can spike during commissioning or fault conditions and starve cyclic control traffic if not prioritized.

**Related Topics**

- OSI Model Applied to Industrial Networks
- Fieldbus vs. Industrial Ethernet Architectures
- Time-Sensitive Networking (TSN) Fundamentals
- IEC 62443 Security Zones and Conduits
- Functional Safety Communication (PROFIsafe, CIP Safety)
- Purdue Enterprise Reference Architecture (PERA) in Depth
- Network Redundancy Protocols (MRP, PRP, HSR)