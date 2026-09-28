## Case Studies and Capstone Network Design Projects


### Overview

A capstone network design project synthesizes the full curriculum — protocol selection, segmentation, redundancy, security, and lifecycle planning — into a single end-to-end deliverable: a complete industrial network architecture for a defined facility or process, defensible against both operational and security requirements. This item is procedural rather than purely technical: it establishes the deliverable structure, evaluation criteria, and a worked case study pattern that an engineer or student uses as a template for original design work.

### Key Points

- **Integration over introduction**: unlike earlier chapters that introduce individual protocols or concepts in isolation, a capstone project requires justifying tradeoffs *between* competing valid choices (e.g., PROFINET vs. EtherNet/IP, ring vs. star topology) for a specific stated scenario.
- **Constraints drive design**: a capstone brief should always specify physical, process, and organizational constraints (facility layout, safety requirements, budget, existing installed base) — the design is only defensible relative to stated constraints, not in the abstract.
- **Deliverable completeness**: a professional-grade design package includes topology diagrams, protocol/device selection with justification, IP addressing and VLAN scheme, redundancy strategy, security zone/conduit model, and a commissioning/testing plan — not just a topology drawing.
- **Evaluation against standards**: designs should be explicitly checked against relevant standards (IEC 62443 for security zones, ISA-95/Purdue Model for architectural layering, relevant fieldbus/Ethernet standards for the chosen protocol) rather than evaluated purely on functional correctness.

### Capstone Deliverable Structure

A complete capstone submission should contain the following sections, each traceable back to a stated project requirement:

1. **Project Scope and Constraints** — facility description, process overview, explicit constraints (budget, existing infrastructure, hazardous-area classifications, uptime requirements).
2. **Requirements Traceability Matrix** — each design decision mapped to the requirement it satisfies (e.g., "Ring topology with MRP, <200ms recovery" → "Requirement: line stoppage must not exceed 1 motor-control cycle on single link failure").
3. **Logical and Physical Topology Diagrams** — Purdue Model / ISA-95 layered view plus physical cable/device layout.
4. **Protocol and Device Selection** — justified choice of fieldbus/industrial Ethernet protocol(s), with rationale referencing determinism, vendor ecosystem, and existing installed base.
5. **Addressing and Segmentation Plan** — IP addressing scheme, VLAN structure, and justification for segmentation boundaries.
6. **Redundancy and Resilience Design** — ring/redundancy protocol selection with calculated or estimated recovery time against process tolerance.
7. **Security Architecture** — IEC 62443 zone and conduit model, DMZ placement for any IT/OT boundary, remote access strategy.
8. **Commissioning and Test Plan** — validation steps (including any simulation/digital twin pre-validation) before go-live.
9. **Lifecycle and Maintenance Plan** — patching cadence, spare-parts strategy, monitoring/alerting approach.

### Worked Case Study Pattern: Bottling Line Retrofit

**Scenario constraints (example)**: An existing beverage bottling line runs legacy Modbus RTU field devices on a serial multidrop network. The facility wants to add real-time production monitoring to MES without disrupting the existing control logic, and wants redundancy on the line's critical fill-station controllers.

**Design walkthrough**:

- **Requirement → Decision**: "Add MES visibility without disrupting existing serial control" → insert a protocol gateway (Modbus RTU-to-TCP) at the cell level rather than replacing field devices, preserving the existing control investment while exposing data upward.
- **Requirement → Decision**: "Redundancy on fill-station controllers" → introduce a ring topology with a redundancy protocol (e.g., MRP) at the new Ethernet layer connecting the gateways and any new Ethernet-native controllers, evaluated against the line's maximum tolerable stoppage time.
- **Requirement → Decision**: "No disruption to existing control logic" → validate the gateway insertion in a simulated/digital-twin environment before physical cutover, scheduling the physical change during a planned maintenance window.
- **Requirement → Decision**: "MES visibility" → define the DMZ conduit through which aggregated production data passes from the OT historian to the MES, rather than allowing direct MES-to-PLC connectivity.

```mermaid
flowchart TB
    subgraph Legacy OT - Cell Level
        RTU[Modbus RTU Field Devices]
        GW[Modbus RTU-to-TCP Gateway]
    end
    subgraph New Ethernet Ring - Line Level
        SW1[Switch A]
        SW2[Switch B]
        SW3[Switch C]
        FILL[Fill Station Controller - Redundant]
    end
    subgraph DMZ
        HIST[Historian Replica]
    end
    subgraph Enterprise
        MES[MES]
    end
    RTU --> GW
    GW --> SW1
    SW1 --- SW2
    SW2 --- SW3
    SW3 --- SW1
    SW1 --> FILL
    SW2 --> FILL
    SW1 --> HIST
    HIST --> MES
```

### Evaluation Rubric (Representative Criteria)

| Criterion | What It Assesses |
| --- | --- |
| Requirements traceability | Every design decision maps to a stated requirement; no unjustified additions |
| Standards alignment | Correct application of Purdue/ISA-95 layering and IEC 62443 zone/conduit model |
| Technical correctness | Protocol behavior, redundancy recovery-time claims, and addressing scheme are technically sound |
| Constraint realism | Design respects stated budget, existing infrastructure, and physical constraints rather than assuming an unconstrained greenfield |
| Security posture | Explicit treatment of IT/OT boundary, remote access, and segmentation — not an afterthought |
| Commissioning rigor | Test/validation plan is concrete and sequenced, ideally including pre-cutover simulation |

### Common Capstone Design Pitfalls

- **Protocol selection without justification**: choosing a fieldbus/Ethernet protocol because it is familiar rather than because it is justified against the stated determinism, distance, or vendor-ecosystem requirements of the scenario.
- **Security as an afterthought**: adding a firewall or DMZ diagram at the end without it having shaped the topology and conduit design from the start.
- **Ignoring existing infrastructure constraints**: designing a greenfield-quality network for a brownfield retrofit scenario, ignoring the stated legacy equipment constraint.
- **Missing redundancy justification**: specifying a ring/redundancy protocol without calculating or citing an expected recovery time against the stated process tolerance.
- **No commissioning plan**: presenting only the end-state design with no description of how the cutover from existing to new infrastructure is safely sequenced.

### Suggested Capstone Project Themes

- Greenfield automotive assembly plant network design (as introduced in the Automotive chapter content)
- Brownfield retrofit of a legacy serial fieldbus installation to industrial Ethernet
- Multi-site aerospace/defense manufacturing network with heightened security zone requirements
- Private 5G-enabled mobile robotics deployment within an existing wired plant network
- Predictive-maintenance-enabled network redesign incorporating AI-driven monitoring and a digital twin validation stage

### Related Topics

- IEC 62443 zones, conduits, and security architecture
- Purdue Model / ISA-95 layered network architecture
- Digital Twins and Network Simulation for pre-cutover validation
- Network redundancy protocols (MRP, HSR/PRP, RSTP) and recovery-time calculation
- Convergence Trends: IT/OT, 5G, and Cloud-Native Automation as applied to brownfield retrofits