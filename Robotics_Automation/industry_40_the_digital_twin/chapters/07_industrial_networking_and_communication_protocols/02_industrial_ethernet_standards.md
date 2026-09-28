## Industrial Ethernet Standards


### Overview

Industrial Ethernet refers to the family of communication protocols that adapt standard Ethernet (IEEE 802.3) physical and data-link layers for real-time, deterministic, and rugged industrial use. Unlike office Ethernet, Industrial Ethernet standards must guarantee bounded latency, jitter control, and mechanical/environmental robustness suitable for factory floors, making them the backbone of Industry 4.0 connectivity between PLCs, sensors, actuators, and higher-level MES/ERP systems.

### Why Standard Ethernet Is Insufficient

**Key Points**

- Standard Ethernet uses CSMA/CD (Carrier Sense Multiple Access with Collision Detection), which introduces non-deterministic delays under network contention.
- Industrial control loops (motion control, safety systems) often require cycle times of 1 ms or less with jitter under 1 microsecond — unachievable with best-effort Ethernet.
- Office-grade connectors (RJ45) and cabling lack resistance to vibration, dust, moisture, and electromagnetic interference (EMI) common in industrial environments.
- Industrial Ethernet standards solve this through techniques such as time-division scheduling, modified MAC layers, or dedicated hardware ASICs.

### Classification of Industrial Ethernet Standards

Industrial Ethernet protocols are typically grouped by how they achieve determinism:

#### Class A: Software-Based (Non-Real-Time / Soft Real-Time)

Runs standard TCP/IP stack with real-time behavior implemented in software/application layer. Suitable for cycle times >10 ms.

- **Modbus TCP** — Modbus RTU encapsulated over standard TCP/IP.
- **EtherNet/IP** (standard mode) — Uses CIP (Common Industrial Protocol) over unmodified Ethernet.

#### Class B: Modified Standard Ethernet (Hybrid)

Coexists with standard Ethernet frames but reserves bandwidth or uses time slicing at the switch level.

- **PROFINET RT** (Real-Time) — Prioritizes CIP-like frames via VLAN tagging (IEEE 802.1Q) and optimized frame processing.

#### Class C: Modified Hardware (Hard Real-Time)

Requires special ASIC/FPGA-based network interface cards and switches; standard Ethernet traffic is often tunneled or time-sliced.

- **PROFINET IRT** (Isochronous Real-Time) — Uses precisely synchronized time slots.
- **EtherCAT** — Frames are processed "on the fly" by each slave device's ASIC without store-and-forward delay.
- **SERCOS III** — Ring topology with strict time-division for motion control.
- **Powerlink** — Uses Slot Communication Network Management (SCNM) over standard Ethernet hardware.

### Major Industrial Ethernet Protocols — Comparative Detail

#### EtherNet/IP

- Developed by ODVA (Open DeviceNet Vendors Association), based on CIP (also shared with DeviceNet and ControlNet).
- Uses standard, unmodified Ethernet hardware — plain IEEE 802.3 frames carrying CIP messages over UDP (implicit/real-time I/O) and TCP (explicit/configuration messages).
- Common in North American automation ecosystems, especially Rockwell Automation/Allen-Bradley systems.
- Typical cycle time: 1–10 ms (varies with network load and switch configuration).
- Determinism is improved using QoS (802.1p priority tagging) and dedicated/isolated network segments rather than protocol-level time slicing.

#### PROFINET

Developed by PROFIBUS & PROFINET International (PI), PROFINET has three conformance classes:

| Class | Name | Mechanism | Typical Cycle Time |
| --- | --- | --- | --- |
| CC-A | RT (Real-Time) | Standard NIC, prioritized frames (VLAN priority tag) | 1–10 ms |
| CC-B | RT with topology diagnostics | Adds LLDP-based neighbor detection | 1–10 ms |
| CC-C | IRT (Isochronous Real-Time) | Special ASIC hardware, TDMA-style scheduled time slots | <1 ms, jitter <1 µs |

- PROFINET IRT reserves a synchronized "red phase" (deterministic slot) and a "green phase" (standard TCP/IP traffic) within each cycle, requiring PROFINET-certified switches (not standard/generic switches) for the IRT class.
- Widely used with Siemens automation systems and common in European manufacturing.

#### EtherCAT

Developed by Beckhoff Automation, managed by the EtherCAT Technology Group (ETG).

- Uses a unique "processing on the fly" architecture: a single Ethernet frame is sent by the master and passes through each slave device sequentially; each slave reads/writes its data segment within the frame as it passes, without buffering the entire frame first.
- This eliminates per-node store-and-forward latency, which is the main source of delay in conventional switched networks.
- Achieves cycle times as low as 100 µs for hundreds of nodes with sub-microsecond jitter, making it one of the fastest industrial Ethernet standards.
- Topology: line, tree, star, or daisy-chain; the "frame" physically travels the ring and returns to the master (logical ring, physical line often used).
- Requires EtherCAT slave controller (ESC) ASICs/FPGAs in each device — standard NICs cannot implement true EtherCAT slave behavior.

**Example (EtherCAT frame flow)**

```mermaid
sequenceDiagram
    participant M as Master
    participant S1 as Slave 1 (ESC)
    participant S2 as Slave 2 (ESC)
    participant S3 as Slave 3 (ESC)
    M->>S1: Ethernet frame (telegram) sent
    S1->>S1: Read/write assigned datagram on the fly
    S1->>S2: Forward frame (no buffering delay)
    S2->>S2: Read/write assigned datagram on the fly
    S2->>S3: Forward frame
    S3->>S3: Read/write assigned datagram on the fly
    S3->>M: Frame returns to master (logical ring)
```

#### SERCOS III

- Originally a fiber-optic ring protocol (SERCOS I/II), migrated to Ethernet physical layer in SERCOS III while retaining ring topology and strict TDMA scheduling.
- Divides each communication cycle into an MST (Master Synchronization Telegram) phase, an AT/MDT (drive telegram) phase, and an open phase for standard Ethernet/IP traffic.
- Primarily used for high-performance motion control (CNC, robotics) requiring cycle times down to 31.25 µs.

#### Ethernet Powerlink

- Developed by B&R (now part of ABB), managed by the Ethernet POWERLINK Standardization Group (EPSG).
- Uses Slot Communication Network Management (SCNM): a Managing Node polls each Controlled Node in a fixed time slot, avoiding collisions without requiring special hardware.
- Runs on standard, unmodified Ethernet NICs and switches (a Class B/C protocol depending on implementation), which lowers hardware cost compared to EtherCAT or SERCOS III.

### IEEE Time-Sensitive Networking (TSN)

**Key Points**

- TSN is a set of IEEE 802.1 sub-standards (not a single protocol) designed to bring deterministic, bounded-latency behavior to *standard, unmodified* Ethernet — intended to eventually converge fragmented industrial protocols onto a common physical/data-link layer.
- Key sub-standards:
  - **IEEE 802.1AS** — Time synchronization (profile of PTP, IEEE 1588).
  - **IEEE 802.1Qbv** — Time-Aware Shaper, schedules gated transmission windows per traffic class.
  - **IEEE 802.1Qbu / 802.3br** — Frame preemption, allows high-priority frames to interrupt lower-priority frame transmission.
  - **IEEE 802.1CB** — Frame Replication and Elimination for Reliability (FRER), for redundancy.
- Vendors are increasingly layering existing protocols (PROFINET, EtherNet/IP via CIP Sync/CIP Motion) on top of TSN as a converged physical layer. [Inference] Full multi-vendor interoperability across TSN-based industrial networks is still maturing as of the last verified information and should be confirmed against current vendor roadmaps.

### Physical Layer and Environmental Considerations

- **Connectors**: M12 (circular, IP67-rated) is standard for industrial Ethernet in harsh environments, replacing RJ45.
- **Cabling**: Often shielded twisted pair (STP) rated for higher EMI immunity; fiber optic used for long runs or high-EMI zones (e.g., near welding equipment, VFDs).
- **Ingress Protection**: IP65/IP67-rated enclosures for switches and connectors are standard in factory-floor deployments.
- **Switches**: Managed, industrial-rated switches supporting features like port mirroring, redundancy protocols (e.g., Media Redundancy Protocol — MRP, Rapid Spanning Tree — RSTP), and often DIN-rail mounting with extended temperature tolerance (-40°C to 75°C typical).

### Protocol Selection Considerations

| Factor | Favors |
| --- | --- |
| Ultra-low cycle time (<1 ms), motion control | EtherCAT, SERCOS III |
| Existing Rockwell/Allen-Bradley ecosystem | EtherNet/IP |
| Existing Siemens ecosystem | PROFINET |
| Lower hardware cost, moderate determinism | Powerlink, EtherNet/IP |
| Future-proofing / multi-vendor convergence | TSN-based implementations |
| Simple integration with existing IT infrastructure | EtherNet/IP, PROFINET RT (Class A/B) |

[Inference] The "best" protocol choice is heavily dependent on existing vendor ecosystem lock-in and specific application timing requirements; the table above reflects general industry tendencies rather than a universal ranking.

### Network Topology Comparison (svg_diagram)

<ns0:svg xmlns:ns0="[http://www.w3.org/2000/svg" viewBox="0 0 760 320">](http://www.w3.org/2000/svg%22%3E)

<ns0:title>Industrial Ethernet Topologies (svg_diagram)</ns0:title>
<ns0:style>
.lbl{font-family:sans-serif;font-size:13px;fill:#222;}
.title{font-family:sans-serif;font-size:14px;font-weight:bold;fill:#111;}
.node{fill:#4a7ab5;stroke:#2c4d75;stroke-width:1.5;}
.line{stroke:#555;stroke-width:2;fill:none;}
</ns0:style>

<ns0:text x="90" y="20" class="title">Line/Ring (EtherCAT, SERCOS III)</ns0:text>

<ns0:circle cx="60" cy="60" r="12" class="node" /><ns0:text x="45" y="90" class="lbl">Master</ns0:text>

<ns0:circle cx="130" cy="60" r="10" class="node" /><ns0:text x="115" y="90" class="lbl">S1</ns0:text>

<ns0:circle cx="200" cy="60" r="10" class="node" /><ns0:text x="185" y="90" class="lbl">S2</ns0:text>

<ns0:circle cx="270" cy="60" r="10" class="node" /><ns0:text x="255" y="90" class="lbl">S3</ns0:text>

<ns0:path d="M60,60 L130,60 L200,60 L270,60" class="line" />

<ns0:path d="M270,60 Q270,140 60,140 Q60,140 60,72" class="line" stroke-dasharray="4,3" />

<ns0:text x="90" y="155" class="lbl">return path (logical ring)</ns0:text>

<ns0:text x="420" y="20" class="title">Star (PROFINET, EtherNet/IP)</ns0:text>

<ns0:rect x="500" y="55" width="30" height="20" class="node" /><ns0:text x="470" y="95" class="lbl">Switch</ns0:text>

<ns0:circle cx="440" cy="140" r="10" class="node" /><ns0:text x="420" y="160" class="lbl">Node</ns0:text>

<ns0:circle cx="515" cy="150" r="10" class="node" /><ns0:text x="505" y="170" class="lbl">Node</ns0:text>

<ns0:circle cx="600" cy="140" r="10" class="node" /><ns0:text x="580" y="160" class="lbl">Node</ns0:text>

<ns0:path d="M515,65 L440,140" class="line" />

<ns0:path d="M515,75 L515,150" class="line" />

<ns0:path d="M515,65 L600,140" class="line" />

<ns0:text x="90" y="220" class="title">Time-Slotted Cycle (PROFINET IRT / SERCOS III)</ns0:text>

<ns0:rect x="40" y="240" width="80" height="30" fill="`#c0392b`" stroke="`#7a1f13`" />

<ns0:text x="55" y="290" class="lbl">RT/Sync slot</ns0:text>

<ns0:rect x="120" y="240" width="140" height="30" fill="`#27ae60`" stroke="`#166a37`" />

<ns0:text x="150" y="290" class="lbl">Open/TCP-IP slot</ns0:text>

<ns0:rect x="260" y="240" width="80" height="30" fill="`#c0392b`" stroke="`#7a1f13`" />

<ns0:text x="270" y="290" class="lbl">Next cycle</ns0:text>

<ns0:path d="M40,285 L340,285" class="line" marker-end="url(#arrow)" />

<ns0:defs><ns0:marker id="arrow" markerWidth="10" markerHeight="10" refX="8" refY="3" orient="auto"><ns0:path d="M0,0 L8,3 L0,6 Z" fill="#555" /></ns0:marker></ns0:defs>

</ns0:svg>

### Related Topics

- OSI Model mapping for industrial protocols (Layer 2 vs Layer 3 determinism)
- IEEE 1588 Precision Time Protocol (PTP) as the synchronization backbone for TSN and PROFINET IRT
- OPC UA over TSN as a converged Industry 4.0 information/transport model
- Fieldbus-to-Ethernet migration strategies (PROFIBUS → PROFINET, DeviceNet → EtherNet/IP)
- Network redundancy protocols: MRP, RSTP, and Parallel Redundancy Protocol (PRP)
- Industrial cybersecurity for Ethernet networks (IEC 62443 zone/conduit segmentation)