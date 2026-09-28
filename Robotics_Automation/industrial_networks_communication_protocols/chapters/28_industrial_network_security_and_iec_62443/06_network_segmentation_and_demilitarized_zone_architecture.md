## Network Segmentation and Demilitarized Zone Architecture


### Overview

Network segmentation is the practice of dividing a network into distinct, controlled segments to limit the scope of a potential compromise and enforce differentiated security requirements across zones of varying criticality. In industrial environments, segmentation is most commonly organized around the Purdue Enterprise Reference Architecture (Purdue Model), with an Industrial Demilitarized Zone (IDMZ) serving as the critical boundary layer between the enterprise IT network and the operational technology (OT) environment. This architecture is the practical network implementation of the zones and conduits methodology defined in IEC 62443, translating risk-based security requirements into actual VLANs, firewalls, and controlled data paths.

### The Purdue Model as a Segmentation Framework

**Key Points**

The Purdue Enterprise Reference Architecture organizes industrial systems into hierarchical levels, each representing a distinct functional layer with different security and connectivity characteristics:

| Level | Description | Typical Assets |
| --- | --- | --- |
| Level 5 | Enterprise network | ERP, corporate email, business applications |
| Level 4 | Site business/IT | Site-level IT services, business planning systems |
| Level 3.5 | Industrial DMZ | Historian replicas, patch servers, jump hosts |
| Level 3 | Site operations | MES, SCADA servers, engineering workstations |
| Level 2 | Area/supervisory control | HMIs, supervisory control systems |
| Level 1 | Basic control | PLCs, RTUs, controllers |
| Level 0 | Process | Sensors, actuators, field instrumentation |

```mermaid
flowchart TD
    L5[Level 5 - Enterprise Network]
    L4[Level 4 - Site Business/IT]
    L35[Level 3.5 - Industrial DMZ]
    L3[Level 3 - Site Operations]
    L2[Level 2 - Area Supervisory Control]
    L1[Level 1 - Basic Control]
    L0[Level 0 - Process]
    L5 --- L4
    L4 --- L35
    L35 --- L3
    L3 --- L2
    L2 --- L1
    L1 --- L0
```

### The Industrial DMZ (IDMZ)

**Key Points**

- The IDMZ, sitting at Purdue Level 3.5, is a dedicated network segment interposed between the enterprise IT network (Level 4/5) and the site operations/OT network (Level 3 and below), designed so that no direct network path exists connecting IT directly to OT.
- **Core principle**: any data or service that needs to move between IT and OT (production data for business reporting, patch distribution, remote access) is staged through servers residing within the IDMZ itself, rather than allowing direct connections to reach into either the enterprise network or the OT network from the other side.
- Typical IDMZ-hosted services include: a **historian replica** (a copy of process data pushed from OT into the DMZ, which IT/business systems then read from, rather than reaching into OT directly), **patch and antivirus distribution servers** (staged updates pulled from the internet by IT-side servers, then made available to OT for controlled distribution), and **remote access jump hosts** (a single, monitored point through which authorized remote sessions into OT are brokered, rather than direct VPN termination into the OT network itself).

```mermaid
flowchart LR
    subgraph Enterprise [Enterprise IT - Level 4/5]
        BIZ[Business Systems]
    end
    subgraph IDMZ [Industrial DMZ - Level 3.5]
        HISTREP[Historian Replica]
        JUMP[Remote Access Jump Host]
        PATCH[Patch Distribution Server]
    end
    subgraph OT [Site Operations - Level 3 and below]
        HIST[Primary Historian]
        SCADA[SCADA/Engineering Workstations]
    end
    BIZ -->|Reads Only| HISTREP
    HIST -->|Pushes Data| HISTREP
    BIZ -.->|No Direct Path| SCADA
    JUMP <--> SCADA
```

### Dual-Firewall IDMZ Design

**Key Points**

- A common and widely recommended IDMZ implementation uses **two separate firewalls**—one between the enterprise network and the IDMZ, and a second, independent firewall between the IDMZ and the OT network—rather than a single firewall with multiple interfaces.
- This dual-firewall approach ensures that a single firewall misconfiguration or compromise does not create a direct path spanning both boundaries; an attacker compromising the IT-facing firewall still faces the second, independent OT-facing firewall before reaching the control network.
- Best practice generally recommends the two firewalls be from different vendors or at minimum have independently managed rule sets, reducing the risk that a single vulnerability or misconfiguration methodology compromises both boundaries simultaneously. [Inference] The degree of benefit from vendor diversity versus the added operational complexity of managing two different platforms is a tradeoff assessed differently across organizations.

### Segmentation Within the OT Environment Itself

**Key Points**

- Segmentation does not stop at the IT/OT boundary; effective architecture further divides the OT environment itself into distinct zones reflecting the zones and conduits methodology—separate VLANs or physical segments for different process areas, production lines, or functional groups (e.g., isolating a safety instrumented system zone from general process control).
- **Cell/Area zones**: within Purdue Levels 1–2, individual production cells or areas are commonly segmented from one another, limiting the blast radius of a compromise or fault to a single production line or area rather than the entire site's control network.
- **VLAN-based logical segmentation**: within a shared physical switching infrastructure, VLANs provide logical separation between zones without requiring entirely separate physical cabling, though VLANs alone (without inter-VLAN firewalling) provide traffic separation but not the access control a true security boundary requires.

### Firewall and Conduit Rule Design Principles

**Key Points**

- **Default-deny posture**: conduit firewall rules should permit only explicitly required traffic (specific protocols, specific source/destination pairs, specific ports) and deny everything else by default, rather than a permissive default-allow approach with exceptions.
- **Protocol-aware filtering**: where feasible, firewalls or dedicated industrial protocol filters should inspect and restrict specific function codes or commands within an industrial protocol (e.g., permitting Modbus read operations while blocking write/configuration commands across a particular conduit), providing more granular control than simple port-based filtering alone.
- **Unidirectional gateways/data diodes**: for the highest-security conduits (e.g., from a safety system zone outward), some architectures employ hardware-enforced unidirectional communication devices that physically permit data flow in only one direction, providing a stronger guarantee than a firewall rule alone that no inbound traffic can reach the protected zone.
- **Rule documentation and justification**: as with general network documentation practices, every conduit firewall rule should have a documented business justification, reviewed periodically to confirm it remains necessary and hasn't become obsolete.

### Remote Access Architecture Within Segmentation Design

**Key Points**

- Remote access (vendor support, remote engineering) should be architected to terminate within the IDMZ (via a jump host or similar broker) rather than allowing a VPN or remote desktop connection to tunnel directly into the OT network, preserving the IDMZ's role as the sole path between external access and the control environment.
- Multi-factor authentication, session recording, and time-limited/on-demand access provisioning (rather than persistently enabled remote access) are commonly layered onto the IDMZ-based remote access architecture to reduce the risk this pathway represents.

### Common Pitfalls

- Implementing a single-firewall IDMZ (or worse, a simple router ACL) rather than a genuine dual-firewall architecture, leaving a single point of failure at the IT/OT boundary despite the appearance of a DMZ being present.
- Allowing exceptions to the "no direct IT-to-OT" principle for perceived convenience (e.g., a single business application permitted to query an OT database directly), which undermines the entire IDMZ architecture's core protective assumption.
- Treating VLAN segmentation alone as equivalent to true security segmentation, when VLANs without properly configured inter-VLAN firewalling provide logical traffic separation but not actual access control enforcement.
- Neglecting segmentation within the OT environment itself, leaving a flat OT network behind the IDMZ where a single compromised device has unrestricted lateral movement across the entire site's control systems.
- Allowing remote access connections to bypass the IDMZ and connect directly into the OT network, creating an uncontrolled path that circumvents the segmentation architecture entirely.

**Related Topics**

- Zones, Conduits, and Security Level Vectors
- IEC 62443 Series Structure and Scope
- Remote Access Security for Industrial Control Systems
- Firewall Rule Design for OT/ICS Conduits
- Intrusion Detection and Security Monitoring for OT Networks
- Safety Instrumented System Network Isolation Requirements