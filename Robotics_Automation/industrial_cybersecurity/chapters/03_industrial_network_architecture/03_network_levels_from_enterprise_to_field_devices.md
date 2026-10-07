## Network Levels from Enterprise to Field Devices


### Overview

Industrial networks are structured as a series of distinct layers, each with different technical characteristics, performance requirements, and security postures, spanning from the enterprise business network down to the individual sensors and actuators at the physical process. While the Purdue Model provides the conceptual security-oriented hierarchy for this structure, examining the actual network characteristics — protocols, latency requirements, topology patterns, and typical hardware — at each level provides a complementary, more technically granular view essential for designing and securing real industrial network infrastructure.

### Enterprise Network Layer

**Key Points**

- **Function**: Hosts corporate business applications, email, general-purpose computing, and internet connectivity, serving the organization's administrative and business functions rather than production operations.
- **Typical Protocols and Technology**: Standard enterprise IT networking — TCP/IP over Ethernet, WiFi, VPN infrastructure for remote access, and standard enterprise security tooling (firewalls, endpoint detection, email security).
- **Performance Characteristics**: Latency and jitter tolerances are relatively relaxed compared to lower levels; network design prioritizes throughput, availability for business continuity, and standard enterprise security postures.
- **Security Posture**: Governed by conventional IT security practices — the CIA triad in its traditional ordering (Confidentiality, Integrity, Availability), regular patch cycles, and typical enterprise identity and access management.

### Site Business and Manufacturing Operations Layer

**Key Points**

- **Function**: Hosts site-level business planning (ERP components, scheduling, logistics) and manufacturing operations management (MES, production tracking, quality and inventory operations) as formalized by the ISA-95 model's Level 4 and Level 3 respectively.
- **Typical Protocols and Technology**: Standard IP networking, often with structured data exchange conforming to ISA-95/B2MML schemas for the interface with Level 4 business systems, and increasingly OPC UA for interfacing downward toward the control layer.
- **Performance Characteristics**: Moderate latency tolerance; this layer aggregates and processes data on a scale of seconds to minutes rather than the millisecond-level determinism required at the control layer.
- **Security Posture**: A transitional zone in security terms — Level 3 begins to reflect OT-influenced priorities (availability, integrity of production data) while Level 4 remains closer to conventional IT priorities, making this the layer where the Industrial DMZ (Level 3.5) is positioned to broker the transition.

### Industrial DMZ Layer

**Key Points**

- **Function**: A dedicated buffer network segment containing brokered services (mirrored historians, patch management proxies, jump servers) that mediate all necessary data exchange between OT and IT domains without permitting direct network paths between them.
- **Typical Protocols and Technology**: Firewall rule sets with narrowly scoped, explicitly defined permitted traffic; unidirectional gateways (data diodes) in higher-security implementations where two-way communication is not operationally required.
- **Performance Characteristics**: Not typically latency-sensitive itself, since it handles brokered/batched data exchange rather than real-time control traffic.
- **Security Posture**: The most heavily scrutinized network segment from a security architecture perspective, since it is the intentional, controlled chokepoint through which all IT/OT interaction is meant to flow.

### Area Supervisory Control Layer

**Key Points**

- **Function**: Hosts HMIs, local alarm management, and supervisory workstations providing operator visibility and control over a specific process area, aggregating data from the underlying basic control layer.
- **Typical Protocols and Technology**: OPC UA, vendor-proprietary supervisory protocols, and industrial Ethernet variants connecting HMIs to the controllers below them.
- **Performance Characteristics**: Latency requirements are more demanding than business layers but generally less stringent than the basic control layer directly below — human operator response times (seconds) rather than closed-loop control timing (milliseconds) govern acceptable performance.
- **Security Posture**: Fully within the OT security paradigm — availability and safety-oriented priorities, passive monitoring preference, and change-controlled patching aligned with maintenance windows.

### Basic Control Layer

**Key Points**

- **Function**: Hosts the PLCs, RTUs, and DCS controllers executing the actual control logic that directly reads sensor inputs and commands actuator outputs.
- **Typical Protocols and Technology**: Industrial Ethernet protocols specifically designed for real-time determinism — EtherNet/IP (Common Industrial Protocol), Profinet, Modbus TCP — or, in legacy and some current installations, serial fieldbus protocols (Modbus RTU, Profibus).
- **Performance Characteristics**: Strict, often sub-100-millisecond latency and jitter requirements are common for closed-loop control, since the control algorithm's stability depends on receiving sensor data and issuing actuator commands within a consistent, predictable timeframe. [Inference: exact acceptable latency thresholds vary considerably by specific control application, process dynamics, and controller tuning, and should not be treated as a universal fixed figure.]
- **Security Posture**: The layer where active network scanning is most likely to cause operational disruption due to limited network stack robustness in many controllers, strongly favoring passive, protocol-aware monitoring; network segmentation here typically isolates individual production lines or process areas from one another as well as from higher levels.

### Field Device Layer

**Key Points**

- **Function**: The sensors and actuators directly interfacing with the physical process — Purdue Model Level 0 — converting physical phenomena into signals and control signals into physical action.
- **Typical Protocols and Technology**: Traditional 4-20mA analog signaling, HART for smart device communication over the analog signal, and fully digital fieldbus protocols such as Foundation Fieldbus, Profibus PA, or increasingly, wireless variants like WirelessHART.
- **Performance Characteristics**: The most latency-sensitive layer in terms of raw signal transmission, though this is generally handled through simple, direct point-to-point wiring or straightforward fieldbus polling rather than complex routed networking.
- **Security Posture**: Historically minimal, relying primarily on physical access barriers rather than network-layer security controls, an assumption increasingly challenged by smart and wireless field device adoption.

```mermaid
graph TD
    Enterprise[Enterprise Network: Business IT, Email, Internet] --> SiteBiz[Site Business Planning: ERP, Scheduling]
    SiteBiz --> MOM[Manufacturing Operations: MES, Historian]
    MOM --> IDMZ[Industrial DMZ: Brokered Services, Firewalls, Data Diodes]
    IDMZ --> Supervisory[Area Supervisory Control: HMI, Alarm Management]
    Supervisory --> BasicControl[Basic Control: PLC, RTU, DCS Controller]
    BasicControl --> FieldDevice[Field Devices: Sensors and Actuators]
```

### Network Segmentation Considerations Across Layers

**Key Points**

- **Latency-driven protocol selection**: The progression from standard TCP/IP at the enterprise layer to deterministic industrial Ethernet at the basic control layer reflects a genuine engineering requirement, not merely security preference — control loop stability depends on network performance characteristics that general-purpose IT networking does not guarantee by default.
- **Segmentation granularity increases at lower layers**: While enterprise and business layers are often segmented primarily by function or business unit, the basic control and field device layers are typically segmented much more granularly — by individual production line, process cell, or even individual machine — reflecting both the safety implications of cross-contamination between process areas and the desire to limit the blast radius of any single point of compromise or failure.
- **Monitoring approach shifts by layer**: Active scanning and conventional IT security tooling are generally appropriate and effective at the enterprise and business layers; OT-aware passive monitoring becomes progressively more necessary moving down through supervisory and basic control layers, reflecting the differing robustness and security-control maturity of the underlying devices.
- **Vertical protocol translation points**: Because different layers often use different native protocols (e.g., business-layer B2MML/XML versus control-layer EtherNet/IP versus field-layer HART), the gateways and translation points between layers represent natural points where protocol-aware security monitoring and access control can be applied without needing to inspect every layer's native protocol uniformly.

### Conclusion

Viewing industrial networks as a series of layers — each with distinct protocols, latency requirements, and security postures — provides a practical complement to the more security-architecture-focused Purdue Model, grounding the abstract levels in the concrete technical realities that drive network design decisions at each tier. Security professionals working across this full span must adapt their approach layer by layer: conventional IT security practices remain largely appropriate at the enterprise and business layers, while the increasingly real-time, availability-critical, and less inherently secure characteristics of the supervisory, control, and field layers demand the OT-specific practices — passive monitoring, change-controlled patching, and granular segmentation — that have been discussed throughout this curriculum's component-level material.

**Related Topics**

- Industrial Ethernet protocol comparison: EtherNet/IP, Profinet, and Modbus TCP
- Latency and determinism requirements in closed-loop control networks
- Network segmentation granularity strategies for production line isolation
- Protocol translation and gateway security at layer boundaries
- OPC UA as a cross-layer communication and security standard
- Passive vs. active monitoring strategy selection by network layer