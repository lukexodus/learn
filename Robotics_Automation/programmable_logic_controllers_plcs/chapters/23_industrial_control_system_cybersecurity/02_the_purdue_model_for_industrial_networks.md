## The Purdue Model


### Overview

The **Purdue Enterprise Reference Architecture (PERA)**, commonly called the **Purdue Model**, is a hierarchical reference model developed at Purdue University in the 1990s (Theodore Williams and the Purdue Applied Control Laboratory) to describe how enterprise, operations, and control functions of an industrial plant relate to each other. It was later adopted by **ISA-95** (enterprise-control system integration) and became the conceptual basis for network segmentation in **ISA/IEC 62443** and **NIST SP 800-82**. In industrial networking, it is used as a **functional and logical layering model**: it places each class of device (sensors, PLCs, HMIs, historians, ERP) at a defined level and prescribes which levels may communicate directly.

A **Programmable Logic Controller (PLC)** is a ruggedized real-time controller executing a cyclic scan (read inputs, execute logic, write outputs). In the Purdue Model, PLCs sit at Level 1 and depend on the levels above for supervision and the levels below for physical I/O.

**Key Points**

- The model separates **business (IT) functions** from **control (OT) functions** and defines a controlled boundary between them (the Industrial Demilitarized Zone, IDMZ, at Level 3.5).
- Lower levels are more time-critical, deterministic, and safety-relevant; higher levels are more data-centric and latency tolerant.
- Communication should flow between **adjacent levels**; skipping levels (for example, an enterprise server talking directly to a PLC) is treated as a design violation.
- The model is a **conceptual guide**, not a mandatory standard. Modern architectures (IIoT, cloud analytics, wireless, edge computing) blur its boundaries, so real deployments adapt it. Details vary by vendor, industry, and site.

### Levels of the Model

| Level | Name | Typical Assets | Typical Protocols / Traffic | Time Sensitivity |
| --- | --- | --- | --- | --- |
| 5 | Enterprise Network | Corporate IT, cloud services, headquarters systems | HTTPS, SMB, email, SQL | Seconds to hours |
| 4 | Site Business Planning and Logistics | ERP, scheduling, inventory, site email, file servers | HTTPS, SQL, web services | Seconds to hours |
| 3.5 | Industrial DMZ (IDMZ) | Jump servers, patch relay, historian replica, remote access gateways, AV/update mirrors | RDP/SSH via broker, HTTPS, brokered database replication | Seconds |
| 3 | Site Operations and Control | MES, production historian, engineering workstations, OT domain controllers, asset management | OPC UA/DA, SQL, RDP, engineering protocols | Seconds |
| 2 | Area Supervisory Control | HMIs, SCADA clients, operator stations, alarm servers | OPC, vendor SCADA protocols, EtherNet/IP, PROFINET, Modbus/TCP | 100 ms to seconds |
| 1 | Basic Control | PLCs, RTUs, DCS controllers, safety controllers, drive controllers | EtherNet/IP (CIP), PROFINET, Modbus, S7comm, DNP3, IEC 61850, fieldbus | Milliseconds |
| 0 | Process | Sensors, actuators, valves, motors, drives, instruments | 4-20 mA, HART, IO-Link, PROFIBUS, fieldbus, hardwired I/O | Real time |

Level 3.5 is not part of the original Purdue definition; it was added by ISA/IEC 62443 practice and vendor reference architectures (for example Cisco/Rockwell and other Converged Plantwide Ethernet designs) to formalize the IT/OT boundary.

### Diagram

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 520" width="780" height="520" font-family="monospace" font-size="12">
<title>(svg_diagram) Purdue Model Levels and Traffic Flow</title>
<rect x="0" y="0" width="780" height="520" fill="#ffffff" stroke="#999999" />
<text x="390" y="22" text-anchor="middle" font-weight="bold">(svg_diagram) Purdue Model Levels and Traffic Flow</text>
<rect x="30" y="40" width="560" height="42" fill="#e8f0ff" stroke="#000000" />
<text x="45" y="66">Level 5: Enterprise Network</text>
<rect x="30" y="88" width="560" height="42" fill="#e8f0ff" stroke="#000000" />
<text x="45" y="114">Level 4: Site Business Planning (ERP)</text>
<rect x="30" y="140" width="560" height="52" fill="#fff3cd" stroke="#000000" stroke-dasharray="6,3" />
<text x="45" y="162">Level 3.5: Industrial DMZ</text>
<text x="45" y="180">Jump host, patch relay, historian replica</text>
<rect x="30" y="202" width="560" height="42" fill="#e6f4ea" stroke="#000000" />
<text x="45" y="228">Level 3: Site Operations (MES, historian, EWS)</text>
<rect x="30" y="250" width="560" height="42" fill="#e6f4ea" stroke="#000000" />
<text x="45" y="276">Level 2: Area Supervisory (HMI, SCADA)</text>
<rect x="30" y="298" width="560" height="42" fill="#e6f4ea" stroke="#000000" />
<text x="45" y="324">Level 1: Basic Control (PLC, RTU, safety controller)</text>
<rect x="30" y="346" width="560" height="42" fill="#f3e8ff" stroke="#000000" />
<text x="45" y="372">Level 0: Process (sensors, actuators, drives)</text>
<rect x="610" y="40" width="140" height="90" fill="#eef2ff" stroke="#000000" />
<text x="680" y="70" text-anchor="middle">IT domain</text>
<text x="680" y="88" text-anchor="middle">Levels 4-5</text>
<rect x="610" y="140" width="140" height="52" fill="#fff8e1" stroke="#000000" />
<text x="680" y="170" text-anchor="middle">Boundary</text>
<rect x="610" y="202" width="140" height="186" fill="#eaf7ee" stroke="#000000" />
<text x="680" y="290" text-anchor="middle">OT domain</text>
<text x="680" y="308" text-anchor="middle">Levels 0-3</text>
<line x1="300" y1="130" x2="300" y2="140" stroke="#c00000" stroke-width="2" />
<line x1="300" y1="192" x2="300" y2="202" stroke="#c00000" stroke-width="2" />
<text x="312" y="137" fill="#c00000">firewall</text>
<text x="312" y="199" fill="#c00000">firewall</text>

<text x="390" y="420" text-anchor="middle">Permitted: adjacent-level flows, brokered through the IDMZ</text>

<text x="390" y="440" text-anchor="middle">Prohibited: direct Level 4/5 to Level 0-2 sessions</text>

</svg>

### Safety Systems and the Model

**Safety Instrumented Systems (SIS)** and safety PLCs are functionally independent of the basic process control system (BPCS) but are usually drawn at Level 1 (with sensors and final elements at Level 0). Because a compromise of safety logic can cause physical harm (as in the TRITON/TRISIS incident), safety controllers are commonly placed in a **dedicated zone** with tightly restricted conduits, and their engineering access is controlled separately. IEC 61511 requires security risk assessment for SIS, and IEC 62443 supplies the technical framework.

### Traffic Flow Rules

**Design principles**

- **No direct sessions across the IT/OT boundary.** Connections from Level 4/5 terminate in the IDMZ; a separate session continues from the IDMZ into Level 3.
- **Data is replicated, not reached through.** A historian replica in the IDMZ lets business users read process data without touching the Level 3 historian or any controller.
- **Initiate inward connections sparingly.** Prefer OT-initiated (outbound) connections to IDMZ services; where inbound is necessary, use a broker or jump host with authentication and recording.
- **Restrict by protocol and function.** A conduit between Level 3 and Level 1 allows specific engineering protocols from specific hosts, not general routing.
- **Lower levels never depend on higher levels to operate safely.** A loss of Level 3-5 connectivity must not halt basic control (Level 1) or safety functions; the process keeps running autonomously.

**Example flow: production data to ERP**

```mermaid
flowchart LR
    PLC[PLC, Level 1] --> HMI[SCADA server, Level 2]
    HMI --> HIST[Production historian, Level 3]
    HIST -->|Replication, outbound initiated| REP[Historian replica, IDMZ 3.5]
    REP -->|HTTPS or SQL, firewall-restricted| ERP[ERP, Level 4]
    ERP -. no direct path .-x PLC
```

### Zones and Conduits Mapping (ISA/IEC 62443)

The Purdue levels map naturally to **zones** (groups of assets with common security requirements) and **conduits** (controlled communication paths):

| Zone | Typical Purdue Levels | Example Target Security Level (SL-T) |
| --- | --- | --- |
| Enterprise zone | 4-5 | Set per corporate policy |
| IDMZ zone | 3.5 | Often SL 2-3 |
| Site operations zone | 3 | Often SL 2 |
| Control zone (per area or cell) | 1-2 | SL 2-3 depending on consequence |
| Safety zone | 1 (SIS) | SL 3 or higher, depending on risk assessment |

Security levels range from SL 1 (protection against casual violation) to SL 4 (protection against sophisticated attacks with extended resources). The values above are illustrative; the assigned SL-T comes from the risk assessment. [Inference]

Zones are frequently **subdivided per production cell or line** so a compromise in one cell does not spread to others (micro-segmentation), even though the original model treats each level as a single band.

### Implementation Example

**Example**

A bottling plant has three lines, each with a PLC, two HMIs, and drives, plus a plant historian and an MES.

*Design:*

1. **Level 1-2, per line:** Each line has its own VLAN and industrial switch; PLC, HMIs, and drives sit in the same cell zone. An industrial firewall or Layer 3 switch with ACLs connects each cell to the plant operations network.
2. **Level 3:** The historian, MES, engineering workstation, and OT domain controller sit in the site operations VLAN.
3. **Level 3.5:** A firewall pair creates the IDMZ hosting a jump server, patch relay (WSUS or equivalent mirror), and a historian replica.
4. **Level 4-5:** The corporate firewall permits only HTTPS from ERP to the historian replica and RDP/SSH from approved administrators to the jump server (with MFA).

*Example conduit rules (illustrative):*

```plaintext
Cell-Line1 (L1-2)  ->  Site Ops (L3)
  ALLOW  HMI-L1-01      -> Historian       TCP/4840 (OPC UA, signed and encrypted)
  ALLOW  EWS-01         -> PLC-L1          TCP/44818 (EtherNet/IP), time-restricted, logged
  DENY   ANY            -> PLC-L1          all other, log and alert

Site Ops (L3)  ->  IDMZ (3.5)
  ALLOW  Historian      -> Historian-Replica   TCP/1433 or vendor replication port, OT-initiated
  DENY   ANY            -> ANY                 all other

Enterprise (L4-5)  ->  IDMZ (3.5)
  ALLOW  ERP-Server     -> Historian-Replica   TCP/443
  ALLOW  Admin-Group    -> Jump-Server         TCP/3389 or TCP/22 with MFA
  DENY   ANY            -> L3, L2, L1, L0      direct access
```

Port numbers are common defaults (OPC UA 4840, EtherNet/IP 44818, Modbus/TCP 502, S7comm 102) and depend on configuration.

*Result:*

**Output**

- A ransomware infection on an office PC cannot reach a PLC directly; the firewall logs blocked attempts toward the IDMZ.
- If the corporate link fails, the lines keep running because control does not depend on Levels 4-5.

### Monitoring at Each Level

- **Level 4-5:** Standard IT security tooling (EDR, SIEM, email security).
- **Level 3.5:** Firewall and jump host logs, session recording, integrity monitoring of relay servers.
- **Level 3:** Host logs, application allowlisting alerts, engineering workstation activity, backup verification.
- **Levels 1-2:** **Passive** network monitoring via SPAN ports or network TAPs feeding an OT-aware IDS/asset discovery platform; baselines of normal communication; alerts on new hosts, unexpected function codes (for example a CPU stop or program download), or firmware changes.
- **Level 0:** Mostly physical and process-based detection (out-of-range values, sensor inconsistencies); limited network visibility.

Active scanning on Levels 0-2 should be avoided or coordinated, since some older controllers may fault under unexpected traffic. [Inference] Behavior varies by device and firmware.

### Strengths of the Model

- Simple, widely understood vocabulary shared by IT, OT, and vendors.
- Provides a clear starting point for segmentation and firewall placement.
- Aligns with ISA-95 functional hierarchy and ISA/IEC 62443 zones and conduits.
- Reinforces the principle that safety and basic control must operate independently of business systems.

### Limitations and Modern Challenges

| Challenge | Impact on the Model |
| --- | --- |
| Industrial IoT and smart sensors | Devices at Level 0-1 connect directly to cloud or edge platforms, bypassing hierarchical flow |
| Cloud analytics and remote monitoring | Need for outbound connections from OT to external services |
| Edge computing | Compute at Levels 1-2 with IT-like software stacks |
| Wireless and cellular links | Paths that circumvent firewalls and the IDMZ |
| Flat legacy networks | Real plants often lack clean level separation |
| Remote vendor support | Persistent inbound paths to Levels 1-3 |
| Converged protocols (OPC UA, MQTT) | Northbound data flows spanning multiple levels in one session |
| Vertical-only view | Attackers move laterally within a level, so horizontal segmentation is also needed |

Responses include the **Unified Namespace / publish-subscribe** designs (MQTT brokers in the IDMZ), **data diodes** (unidirectional gateways) for high-consequence sites, zero-trust access to OT, and approaches such as the **ISA/IEC 62443 zone-and-conduit model** and **CISA/NCSC guidance on OT connectivity** that treat the Purdue Model as one input rather than a rigid template.

### Common Mistakes

- Treating the Purdue Model as a compliance checklist instead of a design aid.
- Permitting direct routes from corporate IT to Level 1-2 for convenience.
- Building an IDMZ with a single flat firewall rule set ("allow any") that provides no real inspection.
- Placing engineering workstations with permanent internet or email access in Level 3.
- Ignoring cellular modems, vendor VPN appliances, and USB media that bypass the model entirely.
- Segmenting only vertically and leaving each level a flat network with unrestricted lateral movement.
- Assuming the model's "air gap" is intact without verifying all connections.
- Placing the safety system on the same open network as the basic control system without dedicated conduits.
- Failing to keep Level 1 operating autonomously if upper levels are lost or shut down for incident response.

### Practical Design Checklist

1. Inventory all assets and assign each to a level and zone.
2. Document all communication paths (conduits) with source, destination, protocol, and purpose.
3. Deploy the IDMZ with firewall pairs, jump hosts, and replicated data services.
4. Segment OT into cells with VLANs and firewall or ACL enforcement.
5. Enforce MFA and session recording for all remote access via the IDMZ.
6. Deploy passive monitoring at Levels 1-3 and log centrally.
7. Isolate safety controllers in a dedicated zone.
8. Verify that Level 1 operation and safe shutdown do not depend on Levels 3-5.
9. Test incident scenarios, including disconnecting IT from OT while the process keeps running.
10. Review the architecture whenever new connectivity (cloud, IIoT, vendor access) is introduced.

**Conclusion**

The Purdue Model gives industrial networks a layered vocabulary: physical process (Level 0), basic control (Level 1), supervisory control (Level 2), site operations (Level 3), the IDMZ (Level 3.5), and business systems (Levels 4-5). Its main security contribution is the insistence on controlled, adjacent-level communication, with the IDMZ as the single mediated boundary between IT and OT and with lower levels able to operate independently. Modern connectivity strains the strict hierarchy, so practical designs combine the model with zone-and-conduit segmentation, horizontal micro-segmentation, controlled remote access, and passive monitoring under ISA/IEC 62443 and NIST SP 800-82. Specifics vary by vendor, industry, and jurisdiction, so validate designs against product documentation and site safety requirements.

**Related Topics**

- ISA/IEC 62443 zones, conduits, and security levels in detail
- Industrial DMZ design and firewall rule engineering
- Micro-segmentation and cell/area zone design
- Data diodes and unidirectional gateways
- Secure remote access for vendors and engineers
- Unified Namespace, MQTT, and OPC UA in segmented architectures
- IIoT, edge, and cloud connectivity for OT
- Passive OT network monitoring and anomaly detection
- Cybersecurity for Safety Instrumented Systems
- Converged Plantwide Ethernet (CPwE) reference architectures