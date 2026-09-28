## Integrating Building Automation with IT Networks


### Overview

Modern building automation systems (BAS) increasingly share physical network infrastructure with corporate IT systems, driven by BACnet/IP, KNXnet/IP, Modbus TCP, and other Ethernet-based OT protocols riding on the same structured cabling, switches, and increasingly the same VLANs as office IT traffic. This convergence introduces both operational benefits (centralized network management, remote access, integration with enterprise analytics/energy platforms) and significant security and reliability considerations that differ substantially from the historically air-gapped, dedicated-cabling BAS deployments of earlier building generations.

### Why Convergence Happened

**Key Points**

- Historically, BAS field networks (RS-485 MS/TP, LonWorks TP/FT-10, KNX TP) used entirely separate, dedicated cabling from IT infrastructure, physically isolating building control traffic from corporate data traffic by default
- The shift toward BACnet/IP, KNXnet/IP, and other Ethernet/IP-based BAS protocols means building control traffic can now traverse the same physical switches, and in poorly segmented designs the same logical network, as email, web browsing, and enterprise applications
- [Inference] This convergence is generally driven by cost efficiency (reusing existing structured cabling and switch infrastructure rather than running parallel dedicated BAS cabling), the operational convenience of centralized IT-managed network infrastructure, and the growing appetite for remote/cloud-connected building analytics, energy management, and predictive maintenance platforms that require IP connectivity back to the BAS

### Network Segmentation as the Foundational Control

```mermaid
flowchart TB
    subgraph Corp["Corporate IT VLAN"]
        PC[Office Workstations]
        Email[Email/File Servers]
    end
    subgraph OTVLAN["OT/BAS VLAN"]
        BACnetDev[BACnet/IP Devices]
        Sup[BAS Supervisory Controller]
    end
    FW[Firewall/Layer 3 Switch with ACLs]
    Corp --- FW
    OTVLAN --- FW
    FW -->|Tightly Filtered Rules| DMZ[DMZ: BAS Head-End/Historian]
    DMZ --- Corp
```

**Key Points**

- **VLAN segmentation** separating BAS/OT traffic from general corporate IT traffic is the foundational control recommended across virtually all current building automation cybersecurity guidance, preventing broadcast traffic, general network scanning, and lateral movement from an compromised office workstation from directly reaching BAS field devices
- A **firewall or Layer 3 switch with access control lists (ACLs)** between the OT VLAN and corporate IT VLAN should enforce a default-deny posture, permitting only the specific, documented traffic flows actually required (e.g., a BAS head-end server needing to reach a specific enterprise energy-reporting database on a defined port) rather than broad, unrestricted routing between segments
- A **DMZ (demilitarized zone)** architecture, placing the BAS head-end/historian/reporting server in an intermediate zone reachable from both the OT and IT sides under tightly filtered rules, is a common pattern mirroring standard IT/OT segmentation practice from industrial control system security more broadly (echoing Purdue Model-style zone separation used in industrial contexts)
- [Inference] Many building automation cybersecurity incidents and vulnerabilities publicly documented in industry sources trace back to inadequate segmentation — BAS devices directly reachable from the general corporate network or, in more severe cases, the public internet — making segmentation widely regarded as the single highest-leverage control in this domain

### Common Anti-Patterns and Their Risks

**Key Points**

- **Flat networks**: BAS devices and IT devices sharing the same broadcast domain/VLAN without segmentation, allowing any compromised device on either side unrestricted network-layer reach to the other — a frequently cited legacy design mistake, often originating from a BAS installer simply plugging devices into whatever available IT switch ports existed at commissioning time without coordinated network design
- **Direct internet exposure**: BAS devices or gateways with public-facing IP addresses or port-forwarded remote access configured for vendor convenience (allowing an integrator to remotely service equipment) without a VPN or equivalent access control layer, a pattern that has been the entry point for numerous documented building-system compromises found via internet-wide scanning services
- **Default credentials and unmanaged legacy protocols**: many BAS devices, particularly older Modbus, BACnet, and proprietary protocol implementations, ship with weak or default authentication (or, for protocols like base BACnet/IP and Modbus, no authentication at all in the base specification), meaning network-layer segmentation is often the primary practical security control available rather than relying on the device/protocol's own authentication
- **Uncoordinated IT-driven network changes**: IT-initiated changes to switch configuration, firmware updates, or network address ranges, made without BAS-team awareness, are a commonly cited operational risk distinct from cybersecurity per se — a routine IT network change can inadvertently disrupt BAS communication if the two teams do not coordinate on shared infrastructure changes

### Remote Access Architecture

```mermaid
flowchart LR
    Vendor[Remote Vendor/Integrator] -->|VPN with MFA| VPNGW[VPN Gateway]
    VPNGW -->|Restricted Access, logged| Jump[Jump Host/Bastion]
    Jump -->|Least-privilege access| BASNet[BAS Network]
```

**Key Points**

- Vendor/integrator remote access for maintenance and troubleshooting should route through a properly configured **VPN with multi-factor authentication (MFA)**, rather than direct port-forwarded access to individual BAS devices, and access should be time-bounded or explicitly enabled/disabled around scheduled maintenance windows where feasible rather than left permanently open
- A **jump host/bastion** architecture, requiring remote sessions to pass through a monitored, access-controlled intermediary before reaching BAS devices, provides both an additional access-control checkpoint and a logging point for audit purposes, consistent with broader IT/OT remote access best practice
- [Inference] Given that many BAS cybersecurity incidents documented in industry post-mortems trace back to compromised or overly permissive remote vendor access arrangements, remote access architecture is frequently highlighted, alongside network segmentation, as a top-priority control area in current building automation cybersecurity guidance

### Time Synchronization and Shared Services Considerations

**Key Points**

- BAS devices commonly rely on **NTP (Network Time Protocol)** for accurate scheduling, trend logging, and alarm timestamping; when sharing IT infrastructure, BAS devices are frequently pointed at the same enterprise NTP infrastructure used by IT systems, requiring the OT/IT segmentation rules to explicitly permit this specific, narrow traffic flow rather than blocking it entirely under a blanket-deny policy
- **DNS and DHCP services**, if shared with the general IT environment rather than dedicated to the BAS VLAN, introduce a dependency where an IT-side DNS/DHCP outage or misconfiguration could disrupt BAS device network functionality; some BAS architectures intentionally use static IP addressing or dedicated DHCP scopes specifically to reduce this cross-dependency
- Active Directory or other centralized IT authentication systems are sometimes integrated with BAS head-end software for operator login management, which can improve credential governance (centralized password policy, deprovisioning when staff leave) but also means an IT-side authentication outage could impact BAS operator access if not architected with appropriate fallback considerations

### Network Monitoring and Asset Visibility

**Key Points**

- **OT-aware network monitoring and asset discovery tools** (increasingly available from both traditional IT security vendors expanding into OT and specialized building/industrial security vendors) can passively identify BAS devices, their protocols, and communication patterns on a converged network, addressing the common problem of incomplete or outdated BAS device inventories that hampers effective segmentation and incident response
- Baseline traffic pattern establishment (what normal BAS communication looks like on the network) supports anomaly detection — a BACnet device suddenly attempting connections to an external IP address, for example, is a strong indicator of compromise given BAS devices' normally narrow, predictable communication patterns compared to general-purpose IT endpoints
- [Unverified] The maturity and market availability of dedicated building-automation-aware network monitoring tools continues to evolve, and organizations evaluating tooling for this purpose should assess current vendor offerings against their specific protocol mix (BACnet/IP, KNXnet/IP, Modbus TCP, proprietary protocols) rather than assuming universal support across all BAS protocols in any given monitoring product

### Governance: IT and Facilities Team Coordination

**Key Points**

- [Inference] Because BAS networks converging onto IT infrastructure sit at the intersection of facilities/building engineering expertise and IT/network security expertise, organizations commonly establish some form of joint governance (a documented network change control process, shared network diagrams, defined escalation paths) to ensure neither team makes unilateral changes affecting the other's systems without coordination — a structural/organizational consideration as important as the technical controls themselves in practice
- Documented, current network architecture diagrams covering both the OT/BAS segment and its integration points with IT infrastructure are commonly cited as a foundational artifact supporting both day-to-day troubleshooting and incident response, particularly given how BAS network documentation has historically been less rigorously maintained than core IT network documentation in many organizations
- Regulatory and insurance considerations are increasingly relevant in some sectors and jurisdictions (particularly for critical infrastructure-adjacent facilities such as hospitals, data centers, and certain industrial sites), where building automation cybersecurity posture may fall under broader compliance frameworks; [Unverified] specific applicable regulatory requirements vary significantly by industry, facility type, and jurisdiction and should be verified against current, applicable regulatory guidance for the specific facility in question

### Example: Layered Segmentation Reference Model



```
Layer 0: Field devices (sensors, actuators) - MS/TP, KNX TP, DALI (dedicated field wiring, not IP-routable)
Layer 1: BAS Field Controller Network (BACnet/IP, KNXnet/IP) - dedicated OT VLAN
Layer 2: BAS Supervisory/Head-End - OT VLAN, restricted DMZ access point
Layer 3: DMZ - BAS historian, reporting server, restricted bidirectional access
Layer 4: Corporate IT Network - general office/enterprise systems
Layer 5: External/Internet - accessed only via VPN with MFA through Layer 3/4 boundary
```

**Key Points**

- This layered model, echoing industrial control system segmentation principles (such as the Purdue Enterprise Reference Architecture applied to a building context) rather than a BAS-specific standard per se, provides a widely applicable conceptual framework for structuring BAS/IT network integration regardless of the specific building automation protocols in use
- [Inference] The specific number of layers and exact segmentation boundaries implemented in any given facility will vary based on facility size, criticality, and available budget/resources, with the core underlying principle — progressively restricted access moving from field devices toward external/internet-facing systems — being more broadly applicable than any single fixed layer count

**Next Steps**

- ISA/IEC 62443 Industrial Cybersecurity Standards Applied to Building Automation
- BACnet/SC and KNX Secure as Protocol-Level Security Enhancements
- OT Asset Discovery and Network Monitoring Tool Evaluation
- VPN and Zero Trust Remote Access Architecture for Facility Systems
- Building Automation Incident Response Planning
- Cloud-Connected BAS Analytics and Data Governance Considerations