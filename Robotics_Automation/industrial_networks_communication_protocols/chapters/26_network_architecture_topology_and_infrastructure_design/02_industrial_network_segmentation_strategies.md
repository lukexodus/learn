## Industrial Network Segmentation Strategies


### Overview

Network segmentation divides an industrial network into smaller, isolated or controlled-access segments to limit the blast radius of a fault or compromise, enforce traffic flow policies aligned with a Purdue Model or zone-and-conduit architecture, and reduce broadcast/traffic congestion in large flat networks. While the Purdue Model provides the conceptual framework for what should be separated from what, segmentation strategies address the practical mechanisms — VLANs, firewalls, physical isolation, and access control — used to actually implement that separation on real infrastructure.

### VLAN-Based Segmentation

```mermaid
flowchart TB
    subgraph Switch["Managed Industrial Switch"]
        P1[Port 1: VLAN 10 - Control]
        P2[Port 2: VLAN 10 - Control]
        P3[Port 3: VLAN 20 - Supervisory]
        P4[Port 4: VLAN 30 - Safety]
    end
    P1 --- PLC1[PLC]
    P2 --- PLC2[PLC]
    P3 --- HMI[HMI/SCADA]
    P4 --- SIS[Safety Controller]
```

**Key Points**

- **VLANs (Virtual LANs)** logically partition a single physical switch fabric into multiple isolated broadcast domains, allowing different traffic classes (basic control, supervisory, safety, engineering workstation access) to share physical switching infrastructure while remaining logically separated at Layer 2
- Trunked links between switches carry multiple VLANs' traffic tagged per IEEE 802.1Q, while access ports connect end devices to a single VLAN, and correct port-to-VLAN assignment (along with disabling unused ports) is a foundational, low-cost segmentation control applicable even on modest industrial switch hardware
- **Inter-VLAN routing**, where required, should be performed through a Layer 3 switch or firewall applying explicit access control rules rather than unrestricted routing, since VLANs alone only provide logical separation — actual traffic control between VLANs requires an enforcing device with defined policy
- [Inference] VLAN segmentation alone, without corresponding firewall/ACL enforcement at inter-VLAN boundaries, is a commonly cited incomplete implementation: separating traffic into VLANs but then allowing unrestricted routing between all of them provides organizational clarity but little actual security benefit, since a compromised device on one VLAN could still reach devices on another without meaningful restriction

### Physical (Air-Gapped) Segmentation

**Key Points**

- **True air-gapping** — maintaining a network with no physical or logical connection whatsoever to any other network, including the internet — represents the strongest possible segmentation but is increasingly rare in modern industrial environments given the operational value of remote monitoring, centralized historians, and vendor remote support that most facilities now rely upon
- Where genuine air-gapping is maintained (certain highest-criticality safety systems, some defense/nuclear-adjacent facilities), strict physical media control procedures (controlling USB drive use, dedicated engineering workstations that never connect to any other network) become essential compensating practices, since the absence of network connectivity does not eliminate all attack vectors — removable media remains a well-documented historical infection vector even for genuinely air-gapped systems
- [Inference] Given the rarity of true air-gapping in current practice, many systems described colloquially as "air-gapped" are more accurately understood as very strictly firewalled or unidirectionally-gated network segments rather than having literally zero connectivity, and precise terminology matters when assessing an actual system's real isolation posture rather than relying on the "air-gapped" label alone

### Unidirectional Gateways (Data Diodes)

```mermaid
flowchart LR
    OT[OT Network - Historian, Process Data] -->|Physical one-way hardware| Diode[Data Diode]
    Diode -->|Data flows one direction only| IT[IT Network - Business Reporting]
```

**Key Points**

- A **data diode/unidirectional gateway** is a hardware device physically constructed (using, for example, a fiber-optic transmit-only and receive-only pairing) such that data can only flow in one direction, making it physically impossible — not merely policy-restricted — for any traffic to flow the reverse direction, regardless of firmware or configuration compromise
- Most commonly deployed to allow OT-to-IT data flow (historian data, production metrics feeding business intelligence systems) while making it physically impossible for any inbound traffic, including a potential attack, to reach the OT side through that specific path
- [Inference] Data diodes are generally reserved for the highest-criticality segmentation boundaries given their cost and the operational inflexibility of a genuinely one-way path (any legitimate need for occasional reverse-direction communication, such as a software update, requires an entirely separate, carefully controlled mechanism), making them a less commonly deployed but higher-assurance alternative to firewall-based unidirectional policy enforcement at less critical boundaries

### Micro-Segmentation

**Key Points**

- **Micro-segmentation** extends segmentation granularity below the traditional zone/VLAN level, applying host-level or device-pair-level access control (sometimes via host-based firewalls, software-defined networking policies, or next-generation firewalls with deep packet inspection) so that even devices within the same nominal zone cannot communicate with each other beyond their specifically required interactions
- [Inference] This finer-grained approach is increasingly discussed in the context of limiting lateral movement within a single Purdue level or zone — for example, ensuring that a compromised HMI cannot directly initiate connections to every other HMI or engineering workstation within the same supervisory-level VLAN, even though they nominally share the same zone — though implementation complexity and potential impact on legitimate peer-to-peer industrial protocol traffic (such as GOOSE messaging, which relies on direct multicast between IEDs) requires careful protocol-aware policy design rather than a blanket lockdown approach
- [Unverified] The practical maturity and vendor tooling support for true micro-segmentation specifically tailored to industrial protocol traffic patterns (as opposed to general IT micro-segmentation platforms) continues to evolve, and current product capability should be evaluated against the specific industrial protocols and traffic patterns present in a given facility

### Segmentation by Function versus by Criticality

**Key Points**

- **Functional segmentation** groups devices by their role in the process (a specific production line, a specific utility system such as compressed air or cooling water), aligning naturally with how a facility is operationally organized and troubleshot
- **Criticality-based segmentation** instead groups devices by their consequence-of-failure or security sensitivity (safety instrumented systems as their own zone regardless of which production line they protect, for example), which may cut across functional boundaries
- [Inference] Many mature industrial network designs combine both approaches — using functional zones as the primary organizing principle for day-to-day operational network design, while carving out specific criticality-based sub-zones (safety systems, engineering workstations with broad write-access capability) that warrant distinct, typically stricter, security treatment regardless of which functional area they otherwise belong to

### Network Access Control and Port Security

**Key Points**

- **802.1X port-based authentication** requires a device to authenticate before being granted network access on a given switch port, providing protection against unauthorized device connection (a rogue laptop plugged into an accessible network jack, for example) at the physical access layer, though [Inference] deployment in industrial settings requires care given that many legacy industrial devices do not support 802.1X supplicant functionality, sometimes necessitating exception handling (MAC-based bypass with compensating monitoring) for such devices
- **Port security features** (limiting the number of MAC addresses learned per port, disabling unused switch ports entirely, sticky MAC address binding) provide a lighter-weight, broadly compatible alternative or complement to full 802.1X deployment, particularly suited to environments with substantial legacy device populations lacking modern authentication support
- Physical security of network infrastructure itself (locked switch cabinets, controlled access to wiring closets and patch panels) is a foundational, frequently underemphasized complement to logical access control, since an attacker with physical access to unsecured network equipment can often bypass logical controls entirely

### Segmentation for Wireless and Remote Access Integration

**Key Points**

- As discussed in the context of hybrid wired-wireless industrial architectures, wireless access points and private cellular small cells introduce segmentation considerations distinct from purely wired designs — each wireless entry point should be treated as its own zone boundary requiring explicit traffic policy, rather than assumed to inherit the trust level of whatever wired segment it happens to be physically connected to
- Remote access paths (VPN concentrators, jump hosts for vendor support) represent a segmentation boundary of particular importance precisely because they are explicitly designed to allow external entities controlled entry into otherwise isolated segments, making the specific access control, logging, and session-scoping applied at this boundary a high-priority design and audit focus area

### Documentation and Ongoing Maintenance

**Key Points**

- [Inference] A segmentation architecture's effectiveness depends heavily on accurate, current network documentation (asset inventories, data flow diagrams, firewall rule justifications) — a segmentation scheme designed correctly at initial implementation can degrade over time as ad-hoc changes, new device additions, or temporary troubleshooting exceptions accumulate without corresponding documentation updates or rule cleanup, a commonly cited real-world gap between designed and actual network security posture
- Periodic segmentation validation (network traffic analysis confirming actual observed flows match the documented, intended policy, and firewall rule review to identify and remove overly permissive or stale rules) is a recommended ongoing practice rather than a one-time implementation project, particularly given how industrial networks tend to have very long operational lifespans between major redesigns compared to typical enterprise IT network refresh cycles

### Related Topics

- Purdue Model Levels and Zone-Based Network Design (foundational conceptual framework)
- ISA/IEC 62443 Zone and Conduit Security Requirements
- 802.1X and Network Access Control for Industrial Environments
- Firewall Rule Design and Least-Privilege Traffic Policy for OT Networks
- Data Diode and Unidirectional Gateway Technology in Depth
- Network Traffic Baselining and Anomaly Detection for OT Segmentation Validation