## Industrial Firewalls, VPNs, and Unidirectional Gateways


### Overview

Industrial firewalls, VPNs, and unidirectional gateways are the three principal technologies used to control and secure network conduits between zones in an industrial network. Each represents a different point on a spectrum from flexible bidirectional filtering to absolute physical enforcement of one-way data flow. Selecting among them—or combining them—depends on the specific conduit's risk profile, the criticality of the zone being protected, and the operational need for bidirectional versus one-way data exchange.

### Industrial Firewalls

**Key Points**

- Industrial firewalls perform the same fundamental function as their IT counterparts—stateful packet inspection, access control based on source/destination/port, and logging—but are ruggedized for plant-floor deployment (DIN-rail mounting, extended temperature range, DC power input) and often include awareness of industrial protocols that standard IT firewalls lack.
- **Deep Packet Inspection (DPI) for industrial protocols**: many industrial firewalls can parse specific OT protocols (Modbus, DNP3, EtherNet/IP, PROFINET, OPC UA) at the application layer, enabling function-code-level filtering—for example, permitting Modbus read operations (function codes 3, 4) across a conduit while blocking write operations (function codes 6, 16), rather than simply allowing or blocking all Modbus TCP traffic on port 502.
- **Placement in the architecture**: industrial firewalls are typically deployed at conduit boundaries as defined by the zones and conduits methodology—between the IDMZ and OT, between individual process cells/areas, and around especially sensitive zones such as a safety instrumented system.
- **Transparent/bridge mode operation**: some industrial firewalls can operate in a Layer 2 transparent (bridge) mode, inserting filtering capability into an existing network segment without requiring IP address changes or re-architecting the network—valuable when retrofitting security into a brownfield installation where re-addressing devices is impractical.

**Firewall Rule Design Principles**

- **Default-deny**: permit only explicitly required traffic; deny everything else by default rather than starting from a permissive baseline.
- **Least privilege per conduit**: rules should be as specific as possible (specific source, destination, protocol, and where supported, specific function codes), avoiding broad "any-any" rules that undermine the segmentation the firewall is meant to enforce.
- **Logging and alerting**: firewall logs at conduit boundaries are a primary data source for security monitoring, since traffic denied or flagged at a conduit often represents either misconfiguration or genuine malicious activity worth investigating.

```mermaid
flowchart LR
    ZoneA[Zone A - SCADA] -->|Modbus Read Only<br/>FC 3,4 permitted| FW[Industrial Firewall<br/>with DPI]
    FW -->|FC 6,16 Blocked| ZoneB[Zone B - Process Control]
```

### VPNs (Virtual Private Networks)

**Key Points**

- VPNs provide encrypted, authenticated tunnels across untrusted networks (the public internet, a cellular WAN, or even an internal enterprise network) to securely connect remote sites, remote users, or vendor support connections to an authorized point within the industrial network architecture.
- **IPsec**: a widely deployed protocol suite for site-to-site VPN tunnels, commonly used to connect a remote plant, skid, or pumping station back to a central control room via an industrial router's built-in VPN capability.
- **SSL/TLS VPN**: commonly used for individual remote user access (vendor support personnel, remote engineers), often providing more granular per-user or per-application access control compared to a site-to-site IPsec tunnel that grants broader network-level connectivity.
- **Termination point matters**: consistent with IDMZ architecture principles, remote access VPNs should terminate at a jump host or broker within the IDMZ, rather than tunneling directly into the OT network itself, preserving the segmentation boundary even for legitimately authorized remote connections.
- **Multi-factor authentication and session controls**: given that a VPN represents a path from an untrusted external network into (or toward) the OT environment, layering MFA, time-limited access provisioning, and session recording onto VPN access significantly reduces the risk this pathway represents compared to a bare username/password VPN left persistently available.

```mermaid
flowchart LR
    VENDOR[Remote Vendor] -->|SSL/TLS VPN + MFA| JUMP[Jump Host in IDMZ]
    JUMP -->|Monitored/Recorded Session| OT[OT Network Device]
```

### Unidirectional Gateways (Data Diodes)

**Key Points**

- A unidirectional gateway, commonly called a **data diode**, is a hardware-enforced device that physically permits data to flow in only one direction, typically implemented using separate transmit-only and receive-only optical components such that no physical path exists for a signal to travel the reverse direction—this is an enforcement mechanism at the physical layer, not merely a software/firmware-configured restriction.
- **Use case**: unidirectional gateways are deployed where a zone needs to send data outward (e.g., a safety instrumented system or a highly sensitive process control zone pushing data to a historian or monitoring system) but must have an absolute guarantee that no data, command, or malicious traffic can ever flow back into that protected zone from the receiving side.
- **Contrast with firewalls**: a firewall's unidirectional-only rule is a configuration setting enforced in software/firmware, which—while a strong control—remains theoretically subject to misconfiguration, firmware vulnerability, or bypass; a true hardware data diode provides a physical guarantee that does not depend on correct software behavior to maintain the one-way property.
- **Operational tradeoff**: because data diodes are physically one-way, they cannot support protocols requiring bidirectional handshakes or acknowledgments in their native form; deployments typically employ a proxy/replication mechanism on each side of the diode (a sending-side application that packages data for one-way transmission, and a receiving-side application that reconstructs a usable data stream or protocol session) rather than passing arbitrary bidirectional industrial protocols through directly. [Inference] Implementation specifics vary by vendor and by the protocol being one-way-enabled.

```mermaid
flowchart LR
    SIS[Safety Instrumented System Zone] -->|One-Way Only<br/>Data Diode - svg_diagram| MON[Monitoring/Historian Zone]
    MON -.->|Physically Impossible| SIS
```

### Comparison: Firewall vs. VPN vs. Unidirectional Gateway

| Technology | Primary Function | Directionality | Typical Use Case |
| --- | --- | --- | --- |
| Industrial Firewall | Filter/inspect traffic based on rules | Bidirectional (configurable) | General conduit control, IDMZ boundaries |
| VPN | Encrypt/authenticate remote connections | Bidirectional (tunnel) | Remote site connectivity, vendor/remote user access |
| Unidirectional Gateway | Physically enforce one-way data flow | Strictly one-way (hardware) | Highest-security conduits (safety systems, critical process zones) |

### Combining Technologies in Practice

**Key Points**

- These technologies are frequently layered rather than used in isolation: a remote vendor connection might use a VPN with MFA terminating at an IDMZ jump host, which then connects through an industrial firewall with protocol-aware filtering into the OT network, with a data diode further protecting the most critical safety zone from any possibility of inbound traffic regardless of what occurs elsewhere in the architecture.
- The choice of which technology to apply at a given conduit should follow from the zones and conduits risk assessment: conduits connecting to zones with the highest consequence of compromise (safety systems, critical infrastructure control) warrant consideration of unidirectional gateways where operationally feasible, while conduits requiring genuine bidirectional operational data flow rely on well-configured, protocol-aware firewalls instead.

### Common Pitfalls

- Deploying a standard IT firewall without industrial protocol awareness at an OT conduit, resulting in filtering granularity limited to IP/port level rather than meaningful function-code-level control over what commands can actually cross the boundary.
- Allowing VPN connections to terminate directly within the OT network rather than at an IDMZ jump host, undermining the segmentation architecture even when the VPN itself is properly encrypted and authenticated.
- Assuming a firewall configured for "outbound only" rules provides the same guarantee as a hardware data diode, when a firewall's unidirectional behavior remains dependent on correct configuration and software integrity rather than a physical enforcement mechanism.
- Attempting to pass bidirectional, handshake-dependent industrial protocols through a data diode without an appropriate proxy/replication mechanism on each side, resulting in broken or non-functional communication.
- Leaving VPN remote access persistently enabled rather than provisioned on-demand, extending the window of exposure for this pathway beyond what operational need actually requires.

**Related Topics**

- Network Segmentation and Demilitarized Zone Architecture
- Zones, Conduits, and Security Level Vectors
- Remote Access Security for Industrial Control Systems
- Intrusion Detection and Security Monitoring for OT Networks
- Safety Instrumented System Network Isolation Requirements
- Industrial Routers, Gateways, and Protocol Converters