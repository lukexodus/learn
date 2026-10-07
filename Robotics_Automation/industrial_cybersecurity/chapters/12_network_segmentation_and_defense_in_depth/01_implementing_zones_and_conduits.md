## Implementing Zones and Conduits

### Overview

Implementing zones and conduits translates the risk-driven architectural model defined conceptually under IEC 62443-3-2 into concrete network, physical, and organizational structures within an operational industrial environment. Where 62443-3-2 establishes *what* the zone/conduit model should be (based on consequence and risk analysis), this implementation activity addresses *how* that model is realized practically — network segmentation technology, boundary enforcement devices, physical infrastructure changes, and the operational processes needed to maintain zone integrity over time.

### From Model to Implementation

**Key Points**

- Implementation begins with the Cybersecurity Requirements Specification (CRS) output from IEC 62443-3-2 — the documented zone/conduit map and assigned SL-Targets — which defines *what* must be built, not merely a technical exercise performed in isolation from the risk assessment process
- Real-world implementation must reconcile the theoretically clean zone/conduit model against existing legacy network topology, which is frequently flat, undocumented, and resistant to segmentation without significant re-architecture effort or planned outage windows
- Implementation is rarely a single project — mature programs implement incrementally, often starting with the highest-risk zones (safety systems, basic process control) and extending segmentation outward over multiple phases

### The Purdue Model as an Implementation Reference

While IEC 62443-3-2 defines zones based on risk analysis rather than a fixed template, the **Purdue Enterprise Reference Architecture** remains the most widely used practical reference for how zones typically map onto physical/logical network layers in industrial environments:

```mermaid
flowchart TD
    L5["Level 5 (svg_diagram)<br/>Enterprise Network / Internet"]
    L4["Level 4<br/>Business Systems (ERP, Email)"]
    DMZ["Industrial DMZ<br/>(Level 3.5)<br/>Historian replicas, patch servers"]
    L3["Level 3<br/>Site Operations<br/>(MES, batch management)"]
    L2["Level 2<br/>Supervisory Control<br/>(HMI, SCADA servers)"]
    L1["Level 1<br/>Basic Control<br/>(PLC, DCS, RTU)"]
    L0["Level 0<br/>Physical Process<br/>(Sensors, Actuators)"]

    L5 <-->|Conduit: Firewall,<br/>strict filtering| L4
    L4 <-->|Conduit: DMZ boundary,<br/>no direct L4-L1 traffic| DMZ
    DMZ <-->|Conduit: OT-side<br/>firewall| L3
    L3 <-->|Conduit: Segmented<br/>VLAN/firewall| L2
    L2 <-->|Conduit: Industrial<br/>protocol filtering| L1
    L1 <-->|Conduit: Direct<br/>I/O, hardwired where critical| L0
```

- Each Purdue level (or, for safety-critical zones, an explicit sub-zone) is treated as a candidate zone boundary, with the **Industrial DMZ (Level 3.5)** serving as the critical buffer preventing any direct conduit between enterprise IT (Level 4/5) and the control network (Level 3 and below)
- The **fundamental architectural principle** the DMZ enforces: no data flow should traverse directly between the enterprise network and the control network — all data (historian replication, patch distribution, remote access) is brokered through the DMZ, with separate, independently-controlled conduits on each side of it rather than a single pass-through connection

### Technical Building Blocks for Zone Boundaries

**Key Points**

#### Firewalls (IT and Industrial)

- **Industrial firewalls** differ from standard IT firewalls in supporting **deep packet inspection of industrial protocols** (Modbus, DNP3, EtherNet/IP, PROFINET, IEC 61850/60870-5-104) — allowing rule enforcement not just at IP/port level but at the application/function-code level (e.g., permitting Modbus "read register" commands across a conduit while blocking "write register" commands)
- Positioned at every defined conduit boundary — between the DMZ and Level 3, between Level 3 and Level 2, and, for the highest-criticality zones, between Level 2/1 process control and any safety system zone

#### VLANs and Physical Network Segmentation

- **VLAN segmentation** provides logical separation within shared physical infrastructure, a common first step in environments where full physical network separation is cost-prohibitive
- **Physical segmentation** (separate switching infrastructure, distinct cabling) provides stronger isolation guarantees than VLANs alone, particularly valued for the highest-criticality zones where the residual risk of VLAN misconfiguration or hopping is considered unacceptable

#### Unidirectional Gateways (Data Diodes)

- Hardware-enforced one-way data flow devices, physically incapable of transmitting data in the reverse direction — commonly deployed between the most critical control zones and the historian/DMZ tier, allowing process data to flow outward for reporting/analytics while making inbound data flow (and therefore inbound attack) physically impossible
- Particularly favored for safety-critical zones and nuclear/high-hazard process industries where the residual risk tolerance for any bidirectional conduit is extremely low

```mermaid
flowchart LR
    CTRL["Control Zone (svg_diagram)"]
    DIODE["Unidirectional<br/>Gateway"]
    HIST["Historian / DMZ"]

    CTRL -->|Data flows out only| DIODE
    DIODE -->|Data flows out only| HIST
    HIST -.-x|Physically blocked<br/>no return path| DIODE
```

#### Remote Access Gateways / Jump Hosts

- Conduits carrying remote access traffic (vendor maintenance, engineer remote work) route through a monitored, hardened intermediate system rather than a direct tunnel into the control network — directly implementing the remote access requirements established under IEC 62443-2-4 for service providers

### Physical Security as Zone Boundary Reinforcement

- Zone boundaries are not purely logical/network constructs — physical access controls (locked control rooms, restricted cabinet access, badge systems) reinforce the same criticality-based partitioning at the physical layer, ensuring an attacker with physical site access cannot simply bypass network-layer zone controls by directly connecting to a device
- This dual reinforcement (logical + physical) reflects the defense-in-depth principle underlying the entire zone/conduit model — no single control layer is assumed sufficient on its own

### Implementation Sequencing

```mermaid
flowchart TD
    S1["1. Validate Zone/Conduit (svg_diagram)<br/>Model Against Current Network"]
    S2["2. Prioritize Implementation Order<br/>by Risk (highest SL-Target first)"]
    S3["3. Establish Industrial DMZ<br/>(foundational boundary)"]
    S4["4. Implement Boundary<br/>Enforcement per Conduit"]
    S5["5. Validate Segmentation<br/>(traffic analysis, penetration test)"]
    S6["6. Document & Establish<br/>Change Control for Zone Integrity"]

    S1 --> S2 --> S3 --> S4 --> S5 --> S6
```

#### 1. Validate the Model Against Current Reality

Before implementing, confirm the zone/conduit model from 62443-3-2 still accurately reflects the current network — asset inventories and network topology often drift from what was documented during the original risk assessment, particularly in environments where the assessment predates the implementation project by any significant time.

#### 2. Prioritize by Risk

Implement segmentation for the highest-consequence, highest-SL-Target zones first — safety systems and core process control typically take priority over lower-criticality zones like a plant historian, ensuring limited implementation resources address the most significant residual risk first.

#### 3. Establish the Industrial DMZ

Given its role as the foundational barrier between enterprise IT and OT, the DMZ is frequently the first major infrastructure investment in a segmentation project — closing the most common and highest-consequence historical attack pathway (direct IT-to-OT traversal) before refining internal OT segmentation further.

#### 4. Implement Boundary Enforcement per Conduit

Deploy the specific technology (industrial firewall, unidirectional gateway, VLAN + ACL) appropriate to each conduit's required SL-Target and risk profile, rather than applying uniform technology across every boundary regardless of differing criticality.

#### 5. Validate Segmentation

Confirm implemented segmentation actually achieves the intended isolation — via traffic analysis (confirming no unexpected cross-zone communication persists) and, where appropriate, penetration testing conducted carefully within OT operational constraints (scheduled windows, non-disruptive techniques) to verify boundaries cannot be trivially bypassed.

#### 6. Document and Establish Change Control

Zone/conduit integrity degrades over time without disciplined change control — an engineer adding a "temporary" cross-zone connection for troubleshooting, left in place indefinitely, is a common real-world source of segmentation erosion; implementation must be paired with governance ensuring any future network change is evaluated against zone/conduit integrity before approval.

### Practical Example

**Example**

A phased segmentation implementation for a mid-sized manufacturing facility with an initially flat network:

| Phase | Scope | Technology Deployed |
| --- | --- | --- |
| Phase 1 | Establish Industrial DMZ; eliminate direct IT-OT traffic | DMZ firewall pair, historian replica server |
| Phase 2 | Segment Basic Process Control from Supervisory Control | Industrial firewall with protocol-aware filtering (Modbus/EtherNet-IP) |
| Phase 3 | Isolate Safety Instrumented System zone | Dedicated VLAN + firewall; unidirectional gateway for SIS-to-historian reporting |
| Phase 4 | Harden remote access conduits | Vendor/engineer jump host with MFA, session recording |
| Phase 5 | Validate and formalize change control | Traffic baseline analysis, updated network diagrams, change management policy update |

### Common Implementation Pitfalls

- Treating VLAN segmentation alone as equivalent to true zone isolation — VLANs provide logical separation but do not inherently enforce the protocol-aware filtering or monitoring that many conduits require to meet their assigned SL-Target
- Allowing "temporary" troubleshooting connections across zone boundaries to persist indefinitely without formal change control review
- Implementing network segmentation without corresponding physical security reinforcement, leaving an attacker with physical access able to bypass carefully designed logical boundaries
- Under-resourcing the validation phase — assuming a firewall rule change or VLAN reconfiguration achieved the intended isolation without empirically confirming it through traffic analysis
- Applying uniform boundary technology across all conduits regardless of differing risk, over-engineering low-criticality boundaries while potentially under-protecting the highest-consequence ones if budget is exhausted before reaching them

### Conclusion

Implementing zones and conduits is the practical, technically demanding realization of the risk-driven architectural model established under IEC 62443-3-2, requiring careful reconciliation between theoretical zone boundaries and the often-flat, legacy reality of existing OT networks. Success depends on prioritizing implementation by actual risk, establishing the industrial DMZ as the foundational IT/OT boundary, selecting boundary enforcement technology (industrial firewalls, unidirectional gateways, physical segmentation) appropriate to each conduit's criticality, and — critically — pairing initial implementation with disciplined ongoing change control, since zone/conduit integrity achieved through a one-time project will erode over time without sustained governance.

**Related Topics**

- IEC 62443-3-2 Risk Assessment and Zone/Conduit Model Derivation
- Purdue Enterprise Reference Architecture in Depth
- Industrial Protocol-Aware Firewall Configuration (Modbus, DNP3, EtherNet/IP)
- Unidirectional Gateway (Data Diode) Architecture and Use Cases
- Change Management Processes for Preserving Network Segmentation Integrity
- Remote Access Jump Host Design per IEC 62443-2-4
- Traffic Baseline Analysis and Segmentation Validation Techniques