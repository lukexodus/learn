## Micro-Segmentation in OT Networks

### Overview

Micro-segmentation extends the zone/conduit segmentation model to a substantially finer granularity than traditional Purdue-level boundaries, isolating individual devices or small device groups from one another even *within* a shared zone. Where conventional zone/conduit architecture segments broadly (e.g., separating Level 2 Supervisory Control from Level 1 Basic Control), micro-segmentation asks whether two PLCs sitting in the same zone genuinely need to communicate with each other at all, and if not, prevents that lateral communication regardless of shared zone membership — directly addressing the lateral movement risk that broad zone-level segmentation alone leaves unaddressed.

### The Gap Micro-Segmentation Addresses

**Key Points**

- Standard zone/conduit segmentation (implemented via VLANs, firewalls, and physical separation) effectively controls traffic **between** zones, but within a single zone, devices are frequently able to communicate freely with every other device in that same zone — a flat internal topology even within an otherwise well-segmented architecture
- This matters because a large share of real-world ICS attack progression, once initial access is achieved anywhere within a zone, depends on **lateral movement** — pivoting from an initially compromised, lower-value device to reach a higher-value target still nominally "protected" by the same zone boundary
- Micro-segmentation directly counters this by enforcing that even devices within the same broad zone can only communicate with the specific other devices/systems they genuinely need to interact with — effectively treating each device or small functional group as its own minimal zone

```mermaid
flowchart TD
    subgraph ZONE["Basic Process Control Zone (svg_diagram)<br/>(Traditional Flat Internal Topology)"]
        PLC1["PLC 1"]
        PLC2["PLC 2"]
        PLC3["PLC 3"]
        HMI["HMI"]
    end
    PLC1 <--> PLC2
    PLC1 <--> PLC3
    PLC1 <--> HMI
    PLC2 <--> PLC3
    PLC2 <--> HMI
    PLC3 <--> HMI
```

```mermaid
flowchart TD
    subgraph MZONE["Basic Process Control Zone (svg_diagram)<br/>(Micro-Segmented)"]
        PLC1M["PLC 1"]
        PLC2M["PLC 2"]
        PLC3M["PLC 3"]
        HMIM["HMI"]
    end
    HMIM -->|permitted: monitoring/control| PLC1M
    HMIM -->|permitted: monitoring/control| PLC2M
    HMIM -->|permitted: monitoring/control| PLC3M
```

The second diagram illustrates the core objective: only the traffic flows genuinely required (HMI to each PLC for legitimate monitoring/control) are permitted, while PLC-to-PLC lateral communication that serves no operational purpose is eliminated, even though all four devices remain within the same broadly-defined zone.

### Technical Implementation Approaches

#### Host-Based / Endpoint Micro-Segmentation

- Software agents or host-based firewall rules deployed on individual devices (where the device platform supports it — typically Windows-based engineering workstations, HMI servers, and historians rather than resource-constrained embedded PLCs) enforce which specific hosts a given endpoint may communicate with
- Limited applicability to embedded/legacy OT devices that lack the computing resources or software flexibility to run host-based agents — this constrains host-based micro-segmentation primarily to the more IT-like tier of the OT environment (servers, workstations)

#### Network-Based Micro-Segmentation (Switch/Firewall Enforced)

- Implemented via granular access control lists on managed industrial switches, or via internal segmentation firewalls placed within what would traditionally be considered a single flat zone
- More broadly applicable across device types (including embedded PLCs/RTUs) since enforcement occurs at the network infrastructure layer rather than requiring software capability on the endpoint device itself
- Increasingly implemented using **software-defined networking (SDN)** approaches in more modern OT network deployments, allowing centrally-managed, policy-driven micro-segmentation rules rather than manually configured switch ACLs at each device port

```mermaid
flowchart LR
    CTRL["Centralized Policy (svg_diagram)<br/>Controller (SDN)"]
    SW1["Managed Switch<br/>Port ACLs"]
    SW2["Managed Switch<br/>Port ACLs"]

    CTRL -->|pushes micro-segmentation<br/>policy| SW1
    CTRL -->|pushes micro-segmentation<br/>policy| SW2
```

#### Software-Defined Perimeter and Identity-Based Approaches

- [Inference] Some more recent OT security architectures apply identity-based micro-segmentation concepts (verifying device or communication identity before permitting any traffic, rather than relying purely on network location/IP) — an approach conceptually related to zero-trust architecture principles, though full zero-trust adoption in OT remains constrained by the practical reality that many legacy devices cannot support modern authentication/identity mechanisms natively.

### Deriving Micro-Segmentation Policy: The Baseline-and-Allowlist Approach

**Key Points**

Given that manually enumerating every legitimate device-to-device communication need in a complex OT environment is impractical, micro-segmentation implementation commonly follows a data-driven approach:

```mermaid
flowchart TD
    S1["1. Passive Traffic (svg_diagram)<br/>Baseline Collection"]
    S2["2. Identify Legitimate<br/>Communication Patterns"]
    S3["3. Engineering Validation<br/>of Baseline"]
    S4["4. Convert Baseline to<br/>Allowlist Policy"]
    S5["5. Enforce in Monitor-Only<br/>Mode First"]
    S6["6. Transition to<br/>Active Enforcement"]

    S1 --> S2 --> S3 --> S4 --> S5 --> S6
```

1. **Passive baseline collection:** using the same passive discovery techniques applied to asset inventory, observe actual device-to-device communication over a representative operational period (including any periodic/cyclical activities like batch changeovers or seasonal operations that might not appear in a short observation window)
2. **Identify legitimate patterns:** distinguish genuine operational necessity (HMI polling a PLC, a PLC communicating with its designated I/O devices) from incidental or unnecessary traffic
3. **Engineering validation:** confirm the observed baseline with process engineers, since passive observation alone cannot distinguish "this traffic is necessary" from "this traffic happens to occur but reflects an unnecessary or even erroneous configuration"
4. **Convert to allowlist policy:** translate the validated baseline into specific enforced rules (host-based or network-based) permitting only the confirmed necessary flows
5. **Monitor-only enforcement first:** deploy the new policy in a logging/alerting-only mode initially, surfacing any traffic that would be blocked without actually blocking it — catching baseline gaps before they cause operational disruption
6. **Active enforcement:** after validating the monitor-only period shows no unexpected legitimate traffic being flagged, transition to actual blocking enforcement

### Benefits Specific to OT Micro-Segmentation

- **Containing ransomware and worm-style propagation:** malware that spreads via lateral network scanning/exploitation (a documented pattern in several major ICS-adjacent incidents) is substantially constrained when individual devices cannot reach arbitrary peers within the same zone
- **Limiting blast radius of a single compromised device:** if one PLC or HMI is compromised, micro-segmentation confines the attacker's direct network reach to only the specific systems that device was ever intended to communicate with, rather than the entire zone
- **Supporting incident response scoping:** during an active incident, a well-implemented micro-segmentation baseline gives responders a clear reference for what traffic is "normal" versus anomalous at a much finer granularity than zone-level analysis alone would provide

### Challenges and Limitations Specific to OT

**Key Points**

- **Legacy device constraints:** many embedded OT devices cannot run host-based agents and depend entirely on network-layer enforcement, and even network-layer enforcement requires infrastructure (managed switches with sufficient ACL capacity) that may not exist in older network deployments without a hardware refresh
- **Operational complexity and risk of over-restriction:** overly aggressive or poorly-baselined micro-segmentation risks blocking legitimate but infrequent traffic (e.g., an annual maintenance procedure, an unusual but valid operational mode) that wasn't captured during the baseline observation period — a risk that must be weighed against the security benefit, particularly for availability-critical zones
- **Baseline maintenance burden:** unlike zone-level segmentation, which changes relatively infrequently, micro-segmentation policy at the individual-device level is more sensitive to routine engineering changes (adding a new I/O point, replacing a device) requiring more frequent policy review and update
- [Speculation] Given this maintenance burden, micro-segmentation is generally applied selectively to the highest-value zones (safety systems, critical process control) rather than uniformly across an entire facility, since the operational overhead of maintaining fine-grained policy across every zone may exceed the incremental security benefit for lower-criticality areas.

### Practical Example

**Example**

A micro-segmentation policy excerpt for a Basic Process Control zone, derived from passive baseline observation:

| Source | Destination | Traffic Type | Policy |
| --- | --- | --- | --- |
| HMI | PLC-101 | Modbus polling (read) | Permit |
| HMI | PLC-102 | Modbus polling (read) | Permit |
| Engineering Workstation | PLC-101 | EtherNet/IP configuration | Permit (scheduled maintenance windows only) |
| PLC-101 | PLC-102 | (No observed legitimate traffic) | Deny |
| PLC-101 | Historian | Modbus (read, outbound only) | Permit |

The explicit denial between PLC-101 and PLC-102, despite both residing in the same zone, exemplifies the core micro-segmentation principle — same-zone membership does not imply unrestricted mutual communication.

### Relationship to Broader Standards and Architecture

- **IEC 62443-3-2/3-3:** micro-segmentation can be understood as recursively applying the zone/conduit model at finer granularity — each device or small functional group effectively becomes its own micro-zone with its own explicitly-defined conduits, consistent with the standard's allowance for nested zones
- **Zero Trust Architecture (NIST SP 800-207):** micro-segmentation is one of the foundational technical building blocks of zero-trust principles ("never trust, always verify," least-privilege network access) as those concepts are increasingly adapted (with modification for legacy device constraints) into OT security architecture
- **IEC 62443-3-3 FR2 (Use Control) and FR5 (Restricted Data Flow):** micro-segmentation directly extends both — Use Control by constraining which systems/processes may interact with a given device beyond simple user authentication, and Restricted Data Flow by extending flow restriction to intra-zone granularity

### Conclusion

Micro-segmentation addresses a genuine gap left by conventional Purdue-level zone/conduit architecture — the frequently flat, unrestricted internal topology within a nominally "segmented" zone — by enforcing that even devices sharing a zone can only communicate along explicitly validated, legitimate paths. Its implementation, whether host-based, network-infrastructure-based, or increasingly SDN-driven, depends critically on rigorous passive baselining and engineering validation to avoid disrupting legitimate but infrequent operational traffic, and its higher policy-maintenance burden relative to zone-level segmentation generally makes it most practically applied selectively to an organization's highest-value, highest-consequence zones rather than uniformly across an entire facility.

**Related Topics**

- Implementing Zones and Conduits (Broader Segmentation Architecture Context)
- Asset Inventory and Discovery Methodologies (Baselining Prerequisite)
- Software-Defined Networking (SDN) Applications in OT Environments
- Zero Trust Architecture Adaptation for Legacy Industrial Devices
- IEC 62443-3-3 FR2 (Use Control) and FR5 (Restricted Data Flow) Extensions
- Ransomware Lateral Movement Patterns in ICS Environments
- Passive Baseline Validation Techniques for Segmentation Policy Derivation