## Secure Remote Access and VPN


### Introduction and Motivation

Remote access is among the most valuable and most abused connectivity paths in Cyber-Physical Systems (CPS) and Industry 4.0 environments. Control engineers troubleshoot from home, system integrators and equipment vendors support machines across continents, analysts pull data from plants, and unmanned sites such as pump stations, substations, and wind farms are reached only over wide-area links. Each of these paths crosses a trust boundary between a network the plant does not control and Operational Technology (OT), where a wrong command can damage equipment, harm people, or stop production.

OT remote access is harder to secure than enterprise remote access:

- **Consequence:** A remote session that can change a setpoint, download PLC logic, or stop a CPU can cause physical effects.
- **Weak endpoints:** Many controllers lack authentication and encryption in their native protocols (classic Modbus/TCP, S7comm, DNP3 without Secure Authentication, classic EtherNet/IP), so the access path must supply the controls.
- **Third parties:** Vendors need access to systems the plant owner does not fully administer, often through the vendor's own tools and networks.
- **Long lifecycles:** Embedded devices and engineering software run for decades, so modern authentication cannot be pushed to every endpoint.
- **Availability and safety:** Remote access must never be required to operate the plant safely, and it must never become a way to bypass safety functions.
- **Shadow access:** Cellular routers, vendor-installed modems, and commercial remote-desktop tools are frequently added without security review.

A **Virtual Private Network (VPN)** provides an encrypted, authenticated tunnel across an untrusted network. A VPN alone does not make remote access secure, because it protects the transport and says nothing about who may do what once inside. Secure remote access therefore combines a tunnel or secure gateway, strong identity, narrow authorization, session control, monitoring, and a network architecture that terminates remote sessions before they reach controllers.

This topic covers threat models, architecture patterns, VPN technologies and cryptography, tunnel engineering, identity and authorization, brokered session design, vendor access, gateway hardening, monitoring, resilience, sizing, and operations.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Remote access** | Interactive or machine-to-machine access to systems from outside the network or site where they reside. |
| **VPN** | A cryptographically protected tunnel across an untrusted network, providing confidentiality, integrity, and peer authentication of the transport. |
| **Remote-access VPN** | A VPN where individual users or devices connect to a gateway. |
| **Site-to-site VPN** | A persistent tunnel between two gateways that connects networks, such as a remote site to a central site. |
| **IPsec** | A suite of IETF protocols providing network-layer security. IKEv2 negotiates and authenticates, and ESP (Encapsulating Security Payload) encrypts and authenticates data. |
| **IKEv2** | Internet Key Exchange version 2, the protocol that authenticates peers and establishes IPsec Security Associations (SAs). |
| **WireGuard** | A modern, minimal VPN protocol using fixed cryptographic primitives (Curve25519, ChaCha20-Poly1305, BLAKE2s) and static public-key peer identity. |
| **TLS VPN (SSL VPN)** | A VPN carried over TLS, either full-tunnel with a client or clientless through a browser portal. |
| **ZTNA** | Zero Trust Network Access: identity-aware brokering of access to specific applications instead of network-wide reach. |
| **Jump host (bastion)** | A hardened intermediary host. The user connects to it, and a separate session is opened from it to the target. |
| **Privileged Access Management (PAM)** | Controls for privileged accounts, including credential vaulting, approval workflows, session brokering, and recording. |
| **Access broker** | A gateway that authenticates the user, evaluates policy, and proxies the session to an approved target. |
| **Just-in-time (JIT) access** | Access granted only for an approved, bounded time window and revoked automatically. |
| **Purdue Model** | A hierarchical reference architecture arranging systems from the physical process (Level 0) through basic control (Level 1), area supervisory control (Level 2), site operations (Level 3), and business systems (Levels 4 and 5). |
| **Industrial DMZ (IDMZ)** | A buffer network, commonly Purdue Level 3.5, where IT/OT data exchange is brokered so that no session passes directly between IT and OT. |
| **Zone / Conduit (IEC 62443)** | A zone is a grouping of assets with common security requirements. A conduit is a defined communication path between zones, with its own security controls. |
| **Engineering workstation (EWS)** | A host running vendor programming and configuration software for controllers, which holds project files and often controller credentials. |
| **Split tunneling** | A VPN client configuration in which only some traffic goes through the tunnel and the rest goes directly to the Internet. |
| **Perfect Forward Secrecy (PFS)** | A property by which compromise of long-term keys does not reveal past session keys. |
| **Break-glass** | A pre-approved emergency access procedure with heavy logging and after-the-fact review. |
| **Local enable (operator gate)** | A control at the site that must be activated by on-site personnel before a remote session can connect. |

### Standards and Guidance

| Source | Relevance |
| --- | --- |
| **IEC 62443-3-3** | System security requirements, including SR 1.13 (access via untrusted networks), SR 2.6 (remote session termination), SR 5.1 (network segmentation), and SR 5.2 (zone boundary protection). |
| **IEC 62443-3-2** | Zone and conduit risk assessment, which determines the security level target for the remote access conduit. |
| **IEC 62443-2-4** | Security program requirements for IACS service providers, relevant to integrators and maintenance vendors who use remote access. |
| **IEC 62443-4-2** | Technical security requirements for components, a basis for evaluating gateways and VPN devices. |
| **NIST SP 800-82 Rev. 3** | Guide to OT security, covering remote access architecture and DMZ placement. |
| **NIST SP 800-77 Rev. 1** | Guide to IPsec VPNs. |
| **NIST SP 800-52 Rev. 2** | Guidelines for TLS implementations. |
| **NIST SP 800-57** | Key management recommendations. |
| **NIST SP 800-207** | Zero Trust Architecture, relevant to identity-aware, per-session access decisions. |
| **NSA/CISA remote-access VPN guidance** | Joint guidance on selecting and hardening remote access VPN solutions [Unverified: confirm the current title and revision before citing]. |
| **Joint government guidance on secure OT connectivity** | Principles such as limiting exposure, centralizing and standardizing connectivity, and favoring brokered, outbound-initiated connections [Unverified: titles and dates change, so consult current publications]. |
| **NERC CIP-005** | For applicable power-sector entities, requires Interactive Remote Access to pass through an intermediate system, use encryption that terminates at that system, and use multi-factor authentication. Later revisions add requirements for vendor remote access [Unverified: confirm the effective revision]. |

**Selected IEC 62443-3-3 requirement mapping:**

| Requirement | Remote Access Control |
| --- | --- |
| SR 1.1 Human user identification and authentication | Per-person accounts, MFA |
| SR 1.2 Software process and device identification and authentication | Device certificates, mutual TLS, IKEv2 certificate authentication |
| SR 1.13 Access via untrusted networks (including enhancement for explicit access request approval) | Brokered access, approval workflow tied to work orders |
| SR 2.1 Authorization enforcement | Per-target, per-protocol, per-role policy at the broker and firewall |
| SR 2.6 Remote session termination | Idle and absolute session timeouts, operator kill switch |
| SR 2.8 Auditable events | Session logs, recordings, authentication logs |
| SR 3.1 Communication integrity and SR 4.1 Information confidentiality | Tunnel encryption and integrity protection |
| SR 4.3 Use of cryptography | Approved algorithms, key lifecycle management |
| SR 5.1 / 5.2 Segmentation and zone boundary protection | IDMZ termination, default-deny firewalls |

### Use Cases and Threat Model

#### Remote Access Use Cases

| Use Case | Typical Actors | Interactivity | Preferred Pattern |
| --- | --- | --- | --- |
| Vendor troubleshooting and maintenance | Equipment vendors, integrators | Interactive, high risk | Brokered session with JIT approval, recording, and local enable |
| Engineer on-call support | Employees | Interactive | Brokered session with MFA, jump host or VDI |
| Remote monitoring | Operators, managers, analysts | Mostly read-only | Replicas and portals in the IDMZ, no live control path |
| Remote site connectivity | Gateways at unmanned sites | Machine-to-machine | Site-to-site tunnel terminating in the IDMZ, outbound-initiated |
| Telemetry to cloud or IT | Edge gateways | Machine-to-machine | Outbound-only publish to a broker |
| Remote programming and firmware update | Controls engineers, vendors | Interactive, highest risk | Dedicated EWS behind the broker, change-window gating, two-person approval |
| Emergency access | Authorized staff | Interactive | Break-glass with alerting and review |

#### Threat Scenarios

| Threat | Mechanism | Primary Controls |
| --- | --- | --- |
| Stolen or phished credentials | Attacker authenticates as a legitimate user | Phishing-resistant MFA, device certificates, JIT access, anomaly detection |
| Exploited VPN or gateway vulnerability | Internet-facing appliance is compromised, giving a foothold or credential theft | Rapid patching, minimal exposed features, management isolation, no direct OT reach from the gateway |
| Compromised vendor network or endpoint | Vendor laptop or tools carry malware into the plant | Brokered virtual desktop, file staging and scanning, no drive or clipboard redirection |
| Shared or standing accounts | No attribution, credentials never rotate, ex-employees retain access | Per-user identity, account disabled by default, automatic expiry |
| Shadow remote access | Cellular modem, vendor VPN box, or commercial remote-desktop tool bypasses controls | Discovery, port control, procurement policy, monitoring for outbound tunnels |
| Lateral movement from remote entry | A flat VPN pool network gives reach to many hosts | Per-session target allow-lists, default-deny firewalls, microsegmentation |
| Malicious or mistaken action by an authorized user | Wrong setpoint, wrong logic download | Two-person approval, command filtering, recording, change-window gating |
| Man-in-the-middle on weak endpoints | Cleartext industrial protocols over untrusted links | Tunnels, protocol-native security, termination close to the endpoint |
| Cloud broker compromise | A remote-access provider is breached, exposing all customer sites | Supplier assurance, tenant isolation, local policy enforcement, outbound-only connectivity with local enable |

A VPN addresses the interception and spoofing of traffic in transit. Most of the threats above target identity, endpoints, appliance software, or authorization, which a tunnel does not address.

### Architecture Patterns

#### Pattern Comparison

| Pattern | Description | Security Posture | Notes |
| --- | --- | --- | --- |
| **A. VPN directly into OT** | The remote user's tunnel terminates inside an OT network | Weak | A compromised remote endpoint or gateway inherits OT reach. Avoid. |
| **B. VPN to enterprise, then routed to OT** | User connects to a corporate VPN and routes through firewalls into OT | Weak to moderate | Creates direct IT-to-OT sessions. Depends on firewall rules alone. |
| **C. Brokered access in the IDMZ** | User authenticates to a gateway, then a broker or jump host in the IDMZ opens a separate session to a named OT target | Strong | Two terminated sessions, with a protocol break and per-session policy. Recommended default. |
| **D. Virtual desktop (VDI) in the IDMZ** | The user works in a hosted desktop and never touches their own endpoint's file system | Strong | Prevents file and clipboard leakage, and tools stay inside the plant. |
| **E. ZTNA / clientless gateway** | Identity-aware proxy exposes specific applications through a browser or agent | Strong when it terminates in the IDMZ | Reduces network-level reach. Gateway software still needs hardening. |
| **F. Outbound-initiated tunnel to a broker** | A site or edge device opens an outbound tunnel (IPsec, WireGuard, or TLS) to a concentrator or relay | Strong | No inbound ports at the site. Works behind NAT and carrier-grade NAT. |
| **G. Vendor-managed remote access appliance** | A vendor or provider supplies an appliance and cloud relay | Variable | Convenient, but introduces a third-party control plane and a high-value target. |
| **H. Out-of-band cellular modem** | A modem in a cabinet gives direct access to a device | Very weak when unmanaged | Bypasses all boundaries. Allow only if managed, authenticated, and monitored. |

The recommended default combines C or D with F: interactive users terminate on a broker or virtual desktop in the IDMZ, and remote sites connect through outbound-initiated tunnels that also terminate in the IDMZ.

#### Illustration: Secure Remote Access Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" role="img">
<title>Secure Remote Access Reference Architecture (svg_diagram)</title>
<rect width="760" height="520" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Secure Remote Access Reference Architecture (svg_diagram)</text>
<rect x="20" y="44" width="720" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="380" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Untrusted networks: Internet, vendor networks, cellular carriers</text>
<text x="380" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Remote engineers, vendors, remote sites, mobile staff</text>
<rect x="20" y="102" width="720" height="22" rx="4" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="380" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Perimeter: VPN or ZTNA gateway (MFA, TLS or IPsec termination, no direct OT reach)</text>
<rect x="20" y="132" width="720" height="84" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="380" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Level 3.5 Industrial DMZ: every remote session terminates here</text>
<rect x="30" y="162" width="170" height="44" rx="4" fill="#ffffff" stroke="#b45309" />
<text x="115" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Access broker / PAM</text>
<text x="115" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">approval, JIT, vault</text>
<rect x="205" y="162" width="170" height="44" rx="4" fill="#ffffff" stroke="#b45309" />
<text x="290" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Jump host / VDI</text>
<text x="290" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">RDP/SSH protocol break</text>
<rect x="380" y="162" width="170" height="44" rx="4" fill="#ffffff" stroke="#b45309" />
<text x="465" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">File staging</text>
<text x="465" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">AV scan, hash check</text>
<rect x="555" y="162" width="170" height="44" rx="4" fill="#ffffff" stroke="#b45309" />
<text x="640" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Recording and logs</text>
<text x="640" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">video, commands, SIEM</text>
<rect x="20" y="224" width="720" height="34" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" stroke-dasharray="6 4" />
<text x="380" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Control inputs: identity provider with MFA | approved work orders | PKI | device posture</text>
<rect x="20" y="266" width="720" height="22" rx="4" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="380" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">OT firewall (default deny: broker to named targets only)</text>
<rect x="20" y="296" width="720" height="44" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="380" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 3: Site Operations</text>
<text x="380" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Engineering workstations and historian: remote sessions land on these hosts, not on controllers</text>
<rect x="20" y="348" width="230" height="52" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="135" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cell A: Levels 0 to 2</text>
<text x="135" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLCs, HMI, reached via EWS</text>
<rect x="265" y="348" width="230" height="52" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="380" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cell B: Levels 0 to 2</text>
<text x="380" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">legacy PLC behind appliance</text>
<rect x="510" y="348" width="230" height="52" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" stroke-dasharray="6 4" />
<text x="625" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Safety zone</text>
<text x="625" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">no remote path by design</text>
<rect x="20" y="410" width="720" height="52" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" stroke-dasharray="6 4" />
<text x="380" y="432" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Remote site or substation</text>
<text x="380" y="450" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Edge firewall initiates an outbound IPsec or WireGuard tunnel to the IDMZ concentrator, no inbound ports</text>
<text x="380" y="486" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Two separate sessions: user to broker, then broker to target. No session passes directly from the Internet to OT.</text>
<text x="380" y="504" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Placement and controls vary by site risk assessment, product capability, and regulatory context.</text>
</svg>

#### Illustration: Choosing a Pattern

```mermaid
flowchart TD
    A["Remote access need"] --> B{"Who and why?"}
    B -- "Interactive vendor or employee support" --> C["Brokered session in IDMZ: PAM, jump host, or VDI"]
    B -- "Remote site connectivity" --> D{"Can the site initiate outbound?"}
    B -- "Telemetry to IT or cloud" --> E["Outbound-only publish to a broker, no inbound path"]
    B -- "Read-only monitoring by many users" --> F["Replica or web portal in IDMZ, no live control path"]
    C --> G{"High-consequence zone?"}
    G -- "Yes" --> H["Add local enable, two-person approval, recording, command filtering"]
    G -- "No" --> I["MFA, JIT window, recording"]
    D -- "Yes" --> J["Outbound IPsec or WireGuard to IDMZ concentrator, restrict routes and firewall"]
    D -- "No, carrier blocks or CGNAT" --> K["Private APN or relay over outbound TLS to IDMZ"]
```

### VPN Technologies

#### Comparison

| Technology | Layer / Transport | Authentication | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| **IPsec with IKEv2** | L3. IKE on UDP 500 and 4500, ESP as IP protocol 50 (or UDP 4500 with NAT-T) | Certificates, EAP, or pre-shared keys | Mature, standardized, hardware acceleration, broad interoperability, widespread in site-to-site | Complex configuration, NAT and MTU pitfalls, interoperability quirks |
| **WireGuard** | L3 over UDP (default port 51820) | Static public keys per peer | Small code base, fast, simple configuration, good for machine-to-machine and site tunnels | No built-in user authentication, MFA, certificates, or per-session expiry. Key management is external. Fixed cipher suite, so no negotiation. |
| **OpenVPN or other TLS VPN** | L3 or L2 over UDP or TCP (commonly 1194 or 443) | Certificates, username and password, plugins | Flexible, passes through restrictive firewalls on TCP 443, mature client ecosystem | Configuration complexity, TCP-over-TCP performance issues when TCP transport is used |
| **Clientless SSL VPN / HTML5 gateway** | Application layer over TLS 443 | Portal login, SAML, OIDC | No client install, per-application exposure (for example, a browser-based RDP or SSH gateway such as Apache Guacamole) | Gateway software is a high-value target. Feature depth varies. |
| **SSH tunneling** | TCP 22 | Keys, certificates | Ubiquitous, simple for single-service access | Poor scalability, hard to audit without a broker, forwarding rights need tight limits |
| **L2TP/IPsec, GRE, VXLAN over IPsec** | L2 or L3 encapsulation | Per underlying IPsec | Can carry non-IP or broadcast traffic | Extending Layer 2 across a WAN enlarges the broadcast domain and failure domain. Avoid for OT unless required and tightly engineered. |
| **MACsec (IEEE 802.1AE)** | L2, hop-by-hop on Ethernet links | Pre-shared or 802.1X-derived keys | Line-rate link encryption between adjacent devices | Not a remote access technology. Terminates at each hop. |

#### Cryptographic Guidance

The following reflects widely accepted practice (see NIST SP 800-77 Rev. 1 and NIST SP 800-52 Rev. 2). Required algorithms vary with regulation and procurement, so confirm against current policy.

- **Protocol versions:** IKEv2 for IPsec (retire IKEv1, and never use IKEv1 aggressive mode with pre-shared keys). TLS 1.3, or TLS 1.2 with restricted cipher suites.
- **Encryption and integrity:** AES-GCM (128 or 256 bit) or ChaCha20-Poly1305 as authenticated encryption. Avoid CBC modes without separate integrity, and avoid 3DES, RC4, and MD5.
- **Key exchange:** Elliptic-curve Diffie-Hellman (for example, P-256, P-384, or Curve25519) or sufficiently large finite-field groups. Enable PFS on every rekey.
- **Authentication:** X.509 certificates with strong keys (for example, ECDSA P-256 or P-384, or RSA 3072 or larger) in preference to pre-shared keys. If pre-shared keys are unavoidable, make them long, random, unique per peer, and rotated.
- **Certificate lifecycle:** Use a plant-appropriate PKI with documented issuance, short validity for user and vendor certificates, revocation through CRL or OCSP (with a plan for gateways that cannot reach revocation services), and private keys in hardware (TPM or smart card) where possible.
- **FIPS and regional requirements:** Where required, use validated cryptographic modules. Availability and validation scope vary by product and firmware.
- **Cryptographic agility and post-quantum planning:** Standardization of quantum-resistant algorithms has progressed (for example, ML-KEM in NIST FIPS 203), and IKEv2 has a mechanism for multiple key exchanges (RFC 9370). Data with long confidentiality lifetimes, such as process recipes and engineering projects, is exposed to "harvest now, decrypt later" collection. Product support for hybrid key exchange varies [Unverified: confirm support in the gateway products you plan to deploy]. WireGuard offers an optional pre-shared symmetric key that adds a layer beyond Curve25519 [Inference: this gives some resistance to future quantum attack on the key exchange, but treat it as a mitigation and not a guarantee].

#### How IPsec Works (Refresher)

IPsec peers first establish an **IKE SA**, authenticating each other (for example, with certificates) and agreeing on keys. They then create one or more **Child SAs** carrying ESP traffic for the **traffic selectors** (the source and destination subnets) that the tunnel protects. In **tunnel mode** the entire original IP packet is encrypted and wrapped in a new IP header, which is the normal choice for gateway-to-gateway links. **Route-based** designs attach the tunnel to a virtual interface and use routing to decide what enters it, which makes firewalling and dynamic routing easier than **policy-based** designs that match on selectors. When a NAT device sits in the path, **NAT-T** wraps ESP in UDP port 4500.

Firewalls on the path need to allow UDP 500 and 4500, and IP protocol 50 (ESP) when NAT-T is not used. WireGuard needs only its configured UDP port.

### Tunnel Engineering

#### MTU and MSS

Tunneling adds headers, which reduces the payload that fits in the underlying link MTU. If the reduced MTU is not accounted for, large packets fragment or are dropped, and remote sessions stall or behave erratically. The inner MTU is:

$$MTU_{inner} = MTU_{link} - O_{tunnel}$$

and the TCP maximum segment size for IPv4 inside the tunnel is:

$$MSS = MTU_{inner} - 40$$

where 40 bytes covers the inner IPv4 and TCP headers (no options).

| Tunnel (IPv4 underlay, 1500-byte link) | Approximate Overhead $O_{tunnel}$ | Inner MTU | TCP MSS |
| --- | --- | --- | --- |
| WireGuard | 60 bytes (20 IP + 8 UDP + 32 WireGuard header and tag) | 1440 | 1400 |
| IPsec ESP tunnel mode, AES-GCM-16 | about 54 to 57 bytes (20 IP + 8 ESP header + 8 IV + 16 ICV + 2 trailer + 0 to 3 pad) | about 1443 to 1446 | about 1403 to 1406 |
| IPsec ESP with NAT-T | about 62 to 65 bytes (adds 8 UDP) | about 1435 to 1438 | about 1395 to 1398 |

These figures vary with cipher, IV size, padding, and options. Verify against the actual device. WireGuard implementations commonly default to an MTU of 1420, which is safe over both IPv4 and IPv6 underlays. Clamp TCP MSS on the tunnel interface, and consider disabling or testing Path MTU Discovery reliance, because filtered ICMP can break discovery.

#### Redundancy and Failover

- **Dual paths:** Provide primary and backup uplinks (for example, fiber and cellular) with independent tunnels, and prefer routing that fails over without manual action.
- **Dead Peer Detection (DPD) and keepalives:** Tune detection so that failed tunnels are replaced quickly without causing flaps on noisy links. Measure the real failover time under load.
- **Gateway high availability:** Active/standby or active/active pairs with state synchronization, validated through failure testing.
- **Established-session behavior:** Decide whether in-progress sessions survive failover. For interactive remote sessions, reconnection is usually acceptable. For machine-to-machine telemetry, buffer at the edge and resume.

#### Addressing, NAT, and Routing

- **Overlapping address space:** Remote sites and machine skids often reuse private ranges such as 192.168.1.0/24. Use 1:1 NAT at the site gateway or terminate each site in its own routing context, because overlapping ranges cannot be routed directly.
- **Route filtering:** Advertise and accept only the prefixes each tunnel needs. A single mistaken route advertisement over a tunnel can expose a segment unintentionally.
- **Dynamic routing over tunnels:** If BGP or OSPF is used, authenticate the sessions and apply prefix filters. Static routes are often adequate and safer for small sites.
- **Hub-and-spoke versus mesh:** Hub-and-spoke through the IDMZ keeps all inter-site traffic visible and policy-controlled. Full mesh multiplies trust relationships.
- **Firewall behind the tunnel:** Traffic arriving through a tunnel is not trusted. Apply a default-deny policy between the tunnel interface and each internal zone.

#### Remote Session Experience

Interactive graphical protocols tolerate moderate latency, and the added cost of encryption is usually small compared with the underlying WAN delay. Cellular and satellite links add variable latency and jitter, which affects interactive responsiveness [Inference: interactive remote desktop sessions generally remain usable at round-trip times of up to roughly 150 ms and degrade noticeably beyond that, but this depends on the protocol and the work being done]. A broker or VDI located near the plant reduces the effect on control-adjacent protocols, because only the display stream crosses the long-distance link.

### Identity, Authentication, and Authorization

#### Authentication

- **Per-person identity:** Every human has an individual account. Shared vendor logins and shared "service" accounts are removed.
- **MFA:** Require multi-factor authentication for every remote interactive path. Prefer phishing-resistant factors (FIDO2/WebAuthn security keys, or certificate-based authentication with hardware-bound keys) over SMS or one-time codes, which can be phished or intercepted.
- **Device identity:** Combine user authentication with a device certificate or posture check so that a stolen password alone is insufficient.
- **Federation:** Use SAML or OIDC through a central identity provider where possible. For the plant, consider an identity domain that does not depend on enterprise availability, so that OT operations survive loss of the enterprise directory [Inference: the right trust design depends on the plant's availability requirements and the organization's directory architecture].
- **Service identity:** Machine tunnels and gateways use certificates or unique keys, never shared secrets across sites.
- **Brute-force protection:** Rate-limit and lock out repeated failures, and alert on password spraying patterns.
- **Credential hygiene on targets:** Where possible, the broker injects target credentials from a vault so the remote user never sees them.

#### Authorization

Authorization answers what an authenticated user may reach and do. Controls should include:

- **Target allow-list:** The user may reach only named hosts (for example, a specific engineering workstation), not subnets.
- **Protocol restriction:** Only the protocol needed (for example, RDP or SSH), with unneeded channels disabled (drive mapping, clipboard, printers, USB redirection, port forwarding).
- **Role and task scope:** Different roles (read-only observer, operator, controls engineer, vendor engineer) have different entitlements.
- **Time bound (JIT):** Accounts and firewall rules are enabled for an approved window and disabled afterward.
- **Approval:** Access is tied to an approved work order. High-risk actions require approval from more than one person.
- **Action-level control:** Where the protocol and tooling allow it, restrict dangerous actions (for example, PLC program download or firmware update) to approved sessions.

The reduction in exposure from JIT access is easy to quantify. Let $T_{open}$ be the hours per year during which remote access is enabled and $T_{total} = 8760$ hours:

$$E = \frac{T_{open}}{T_{total}}$$

A vendor account that is always enabled has $E = 1$. If the same vendor needs 300 sessions per year of 2 hours each, JIT gives $T_{open} = 600$ hours and:

$$E = \frac{600}{8760} \approx 0.068$$

so the credential is usable for about 6.8% of the year. The attacker's usable window shrinks proportionally, although a window that is open still carries full risk.

#### Policy as Code: JIT Access Evaluation

The following Python sketch shows how an access broker might evaluate a request against an approved work order. It omits authentication transport, signing, and persistent storage. A production implementation must authenticate the caller before evaluating policy, and log every decision.

**Example**

```python
from datetime import datetime, timezone

UTC = timezone.utc

WORK_ORDERS = {
    "WO-48213": {
        "user": "vendorA.eng1",
        "targets": {("192.168.30.31", "rdp")},
        "start": datetime(2026, 10, 6, 8, 0, tzinfo=UTC),
        "end":   datetime(2026, 10, 6, 10, 0, tzinfo=UTC),
        "approvals": {"plant.ops", "controls.lead"},
        "risk": "high",
    },
    "WO-48260": {
        "user": "vendorB.eng2",
        "targets": {("192.168.30.20", "https")},
        "start": datetime(2026, 10, 6, 8, 0, tzinfo=UTC),
        "end":   datetime(2026, 10, 6, 12, 0, tzinfo=UTC),
        "approvals": {"plant.ops"},
        "risk": "low",
    },
}
REQUIRED_APPROVALS = {"low": 1, "high": 2}


def evaluate(req):
    wo = WORK_ORDERS.get(req["work_order"])
    if wo is None:
        return "DENY", "no such work order"
    if not req["mfa"]:
        return "DENY", "MFA not satisfied"
    if req["user"] != wo["user"]:
        return "DENY", "user not named on work order"
    if (req["target"], req["proto"]) not in wo["targets"]:
        return "DENY", "target or protocol not approved"
    if not (wo["start"] <= req["now"] < wo["end"]):
        return "DENY", "outside approved window"
    if len(wo["approvals"]) < REQUIRED_APPROVALS[wo["risk"]]:
        return "DENY", "insufficient approvals"
    if not req["managed_device"]:
        return "RESTRICT", "unmanaged device: virtual desktop only"
    return "ALLOW", f"until {wo['end'].strftime('%H:%MZ')}, recording required"


def t(hour, minute=0):
    return datetime(2026, 10, 6, hour, minute, tzinfo=UTC)

REQUESTS = [
    {"name": "Planned PLC maintenance", "work_order": "WO-48213", "user": "vendorA.eng1",
     "target": "192.168.30.31", "proto": "rdp", "mfa": True, "managed_device": True, "now": t(8, 30)},
    {"name": "No MFA", "work_order": "WO-48213", "user": "vendorA.eng1",
     "target": "192.168.30.31", "proto": "rdp", "mfa": False, "managed_device": True, "now": t(8, 30)},
    {"name": "Unapproved target", "work_order": "WO-48213", "user": "vendorA.eng1",
     "target": "192.168.10.11", "proto": "rdp", "mfa": True, "managed_device": True, "now": t(8, 30)},
    {"name": "Expired window", "work_order": "WO-48260", "user": "vendorB.eng2",
     "target": "192.168.30.20", "proto": "https", "mfa": True, "managed_device": True, "now": t(13, 0)},
    {"name": "Wrong user", "work_order": "WO-48213", "user": "vendorC.eng3",
     "target": "192.168.30.31", "proto": "rdp", "mfa": True, "managed_device": True, "now": t(8, 30)},
    {"name": "Unmanaged laptop", "work_order": "WO-48260", "user": "vendorB.eng2",
     "target": "192.168.30.20", "proto": "https", "mfa": True, "managed_device": False, "now": t(9, 0)},
    {"name": "Unknown work order", "work_order": "WO-99999", "user": "vendorA.eng1",
     "target": "192.168.30.31", "proto": "rdp", "mfa": True, "managed_device": True, "now": t(8, 30)},
]

for r in REQUESTS:
    verdict, reason = evaluate(r)
    print(f"{r['name']:24} | {verdict:8} | {reason}")
```

**Output**

```text
Planned PLC maintenance  | ALLOW    | until 10:00Z, recording required
No MFA                   | DENY     | MFA not satisfied
Unapproved target        | DENY     | target or protocol not approved
Expired window           | DENY     | outside approved window
Wrong user               | DENY     | user not named on work order
Unmanaged laptop         | RESTRICT | unmanaged device: virtual desktop only
Unknown work order       | DENY     | no such work order
```

### Brokered Session Design

#### Session Sequence with Local Enable

The following sequence shows a high-consequence maintenance session. Two independent sessions exist (user to broker, broker to target), and the plant operator holds a local gate that must be armed before the session can connect.

```mermaid
sequenceDiagram
    participant V as Vendor Engineer
    participant GW as VPN or ZTNA Gateway
    participant IdP as Identity Provider
    participant B as Access Broker and PAM
    participant CM as Change Management
    participant OP as Plant Operator
    participant OFW as OT Firewall
    participant EWS as Engineering Workstation
    V->>GW: Connect over TLS or IPsec
    GW->>IdP: Authenticate with phishing-resistant MFA
    IdP-->>GW: Identity assertion and roles
    GW->>B: Forward authenticated user to broker
    B->>CM: Check approved work order and active window
    CM-->>B: Approved, window active, two approvals
    B->>OP: Request local enable for this session
    OP-->>B: Arm gate for named target
    B->>OFW: Open rule: broker to EWS, RDP only, expires at window end
    B->>EWS: Open proxied session with vaulted credentials
    EWS-->>B: Session established
    B-->>V: Recorded, proxied session
    Note over V,EWS: Two separate sessions. Credentials and rule expire automatically.
    OP->>B: Kill session if conditions change
    B->>OFW: Remove rule and terminate session
```

#### Session Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Requested
    Requested --> Approved: work order and approvals valid
    Requested --> Denied: policy or MFA failure
    Approved --> Armed: operator enables local gate
    Armed --> Active: user authenticates and connects
    Active --> Terminated: user logs off
    Active --> Expired: window ends
    Active --> Revoked: anomaly or operator kill
    Denied --> [*]
    Terminated --> [*]
    Expired --> [*]
    Revoked --> [*]
```

#### Session Controls

| Control | Purpose | Notes |
| --- | --- | --- |
| **Protocol break** | Terminate the user's session at the broker and open a separate session to the target | Prevents direct tunneling of malware or exploit traffic from the remote endpoint to the target |
| **Credential vaulting and injection** | The user never learns target account passwords | Reduces credential reuse and theft. Rotate after each use for high-risk accounts. |
| **Channel restriction** | Disable clipboard, drive mapping, printer, audio, USB, and arbitrary port forwarding unless explicitly approved | Closes the common paths for file and malware transfer |
| **Controlled file transfer** | Move files through a staging area with malware scanning and hash checks | Replaces direct file copy and removable media |
| **Session recording** | Video capture of graphical sessions, keystroke or command logging for text sessions | Supports review and investigation. Protect recordings, which may contain sensitive data. |
| **Live monitoring and kill switch** | Allow plant staff to observe or terminate a session | Supports SR 2.6 (remote session termination) |
| **Timeouts** | Idle timeout and absolute session limit | Reduces risk from abandoned sessions |
| **Concurrent session limits** | One session per user per target unless approved | Limits credential sharing |
| **Two-person approval** | A second person approves high-risk work | For program download, firmware update, or safety-adjacent work |
| **Local enable (operator gate)** | A switch, relay, or approval at the site that arms remote access | For unmanned or high-consequence sites. A physical enable on the uplink is the strongest form. |
| **Command and action filtering** | Block or require approval for dangerous controller actions | Needs protocol-aware enforcement at the OT firewall or a protocol gateway |

#### Remote Engineering Practices

- Land remote engineers on an **EWS inside OT**, and run vendor programming software there. Avoid exposing controller programming ports directly through the tunnel.
- Keep controller **mode switches or equivalent write-protect settings** in a protected position (for example, RUN) outside approved change windows. Hardware key switches provide a physical interlock that remote users cannot override [Inference: the availability of such switches and their exact semantics depend on the controller family].
- Compare controller **logic and configuration hashes** before and after the session against approved baselines.
- Provide a separate, tightly controlled engineering path for safety systems. Remote bypass of safety functions must not be possible.
- Treat commercial remote-desktop or "support" applications on OT hosts as unmanaged remote access unless they are approved, centrally managed, and monitored.

### Example Configurations

The following examples are illustrative. Option names and defaults vary by product and version, so verify against the documentation of the installed release and test before production use.

#### IPsec Site-to-Site with strongSwan (Remote Site to IDMZ)

**Example:** swanctl.conf on the remote-site gateway, using certificate authentication, authenticated encryption, and an explicit pair of traffic selectors.

```text
connections {
    site07-to-idmz {
        version = 2
        proposals = aes256gcm16-prfsha384-ecp384
        local_addrs  = 203.0.113.10
        remote_addrs = 198.51.100.20
        dpd_delay = 30s
        rekey_time = 8h

        local {
            auth = pubkey
            certs = site07-gw.pem
            id = "CN=site07-gw, O=Plant"
        }
        remote {
            auth = pubkey
            cacerts = plant-ca.pem
            id = "CN=idmz-gw, O=Plant"
        }
        children {
            site07-ot {
                local_ts  = 192.168.70.0/24
                remote_ts = 172.16.30.0/24
                esp_proposals = aes256gcm16-ecp384
                mode = tunnel
                rekey_time = 1h
                start_action = start
                dpd_action = restart
            }
        }
    }
}
```

The remote traffic selector is the IDMZ service subnet only, not the whole plant. The gateway still applies a default-deny firewall between the tunnel and the site's OT networks.

#### WireGuard Outbound Tunnel for an Edge Gateway

**Example:** The edge device initiates the tunnel to a concentrator in the IDMZ. Because the edge device is the initiator, no inbound port is opened at the site, and `PersistentKeepalive` keeps NAT mappings alive.

```text
# /etc/wireguard/wg_idmz.conf (edge gateway at the remote site)
[Interface]
PrivateKey = <edge-private-key>
Address    = 10.200.7.2/32

[Peer]
PublicKey  = <idmz-concentrator-public-key>
Endpoint   = broker.plant.example:51820
AllowedIPs = 10.200.0.1/32, 172.16.30.0/24
PersistentKeepalive = 25
```

```text
# /etc/wireguard/wg_idmz.conf (IDMZ concentrator, peer entry for this site)
[Peer]
PublicKey  = <edge-public-key>
AllowedIPs = 10.200.7.2/32, 192.168.70.0/24
```

In WireGuard, `AllowedIPs` acts both as a routing table and as a source-address filter for each peer, so keep it as narrow as the design allows. WireGuard authenticates peers by static key and has no built-in user identity, MFA, or per-session expiry. Use it for machine-to-machine and site tunnels, and place an identity-aware broker above it for human sessions. Revocation means removing the peer entry and rotating keys, so maintain an inventory of keys and owners.

#### Firewall on the Remote-Access Concentrator (nftables)

**Example:** Remote users, after authentication, can reach only the access broker over HTTPS. The tunnel interface name and addresses are illustrative.

```text
table inet ra_fw {

    set broker { type ipv4_addr; elements = { 172.16.30.20 } }

    chain input {
        type filter hook input priority 0; policy drop;
        iifname "lo" accept
        ct state established,related accept
        # Tunnel endpoints, from known peers only
        iifname "eth_wan" udp dport { 500, 4500, 51820 } accept
        # Management only from the dedicated management network
        iifname "eth_mgmt" ip saddr 10.99.0.0/24 tcp dport 22 accept
    }

    chain forward {
        type filter hook forward priority 0; policy drop;
        ct state established,related accept
        ct state invalid drop

        # Anti-spoofing: tunnel clients may only use their assigned pool
        iifname "wg_vendor" ip saddr != 10.200.50.0/24 drop

        # Vendor tunnel clients -> access broker only
        iifname "wg_vendor" oifname "eth_dmz" ip saddr 10.200.50.0/24 ip daddr @broker tcp dport 443 accept comment "vendor-to-broker"

        # Rate-limited logging of everything else, then drop
        limit rate 5/minute log prefix "ra-deny: "
        counter drop
    }
}
```

In production, restrict `eth_wan` access to the tunnel ports from expected peer addresses where the peers have fixed addresses.

#### Hardened SSH Jump Host with Short-Lived Certificates

**Example:** Users authenticate with SSH certificates issued by an internal CA for the duration of the work order. Passwords and agent forwarding are disabled, and forwarding is limited to a named target.

```text
# /etc/ssh/sshd_config (jump host in the IDMZ)
PasswordAuthentication no
KbdInteractiveAuthentication no
PubkeyAuthentication yes
TrustedUserCAKeys /etc/ssh/user_ca.pub
AuthorizedPrincipalsFile /etc/ssh/principals/%u
PermitRootLogin no
AllowAgentForwarding no
X11Forwarding no
PermitTunnel no
AllowTcpForwarding no
LoginGraceTime 30
MaxAuthTries 3
ClientAliveInterval 60
ClientAliveCountMax 3

Match Group vendor-eng
    AllowTcpForwarding yes
    PermitOpen 192.168.30.31:22
```

```text
# Issue a certificate valid for 2 hours, bound to a work-order identity
ssh-keygen -s /secure/user_ca -I "WO-48213-vendorA.eng1" \
           -n vendorA-eng -V +2h -z 48213 vendorA_ed25519.pub

# Client connects through the jump host to the approved target
ssh -J vendor@jump.plant.example eng@192.168.30.31
```

OpenSSH itself does not record sessions in a tamper-resistant way. For auditable access, front the jump host with a PAM or broker that records sessions, or log via a session-recording facility that the user cannot disable.

### Third-Party and Vendor Access

Vendor access combines high privilege with limited visibility into the vendor's own security. Recommended practices:

- **Contract and assurance:** Require security obligations aligned with IEC 62443-2-4, breach notification, personnel controls, and the right to audit or obtain assurance evidence.
- **Named individuals:** Each vendor engineer has a unique identity. Shared vendor logins are prohibited.
- **Disabled by default:** Vendor accounts and firewall rules are enabled per approved work order and expire automatically.
- **Controlled endpoints:** Vendors connect through a brokered virtual desktop or from a plant-issued, managed endpoint. They do not connect their own laptops into OT networks.
- **Scoped targets:** Access is limited to the equipment under that vendor's support contract.
- **Observed work:** Plant staff can watch or join the session, and recordings are retained.
- **Software and file integrity:** Vendor-supplied software, firmware, and tools pass through staging with scanning, hash or signature verification, and, where possible, installation by plant staff.
- **No embedded side channels:** Equipment delivered with its own modem, remote-support appliance, or "phone home" feature is inventoried, assessed, and either disabled or brought into the managed remote access architecture.
- **Offboarding:** Contract end or personnel change triggers account removal, certificate revocation, and key rotation.

Cloud-brokered remote access services reduce the need for inbound firewall holes and simplify vendor onboarding, but they introduce a third-party control plane. Assess the provider's tenant isolation, authentication options, logging, data location, incident history, and recovery model, and keep local policy enforcement and a local enable so that a provider-side compromise cannot silently open a session into the plant. Whether a given service meets a site's requirements depends on the product and the contract.

### Gateway Hardening and Appliance Risk

Internet-facing VPN and remote-access appliances are high-value targets and have repeatedly been exploited through software vulnerabilities. Treat them as hostile-edge infrastructure.

- **Minimize exposed features:** Disable unused portals, legacy protocols, and management interfaces on the public side.
- **Management isolation:** Administer from a dedicated management network with MFA, never from the Internet-facing interface.
- **Patch discipline:** Subscribe to vendor advisories, define emergency patching timelines for edge appliances, and plan maintenance windows with redundant pairs. Retire end-of-support appliances.
- **No privileged reach:** A compromise of the gateway should yield nothing beyond the gateway. Place it in a DMZ segment, with default-deny rules toward internal networks and a narrowly privileged directory bind account.
- **Strong protocol settings:** TLS 1.2 or later, IKEv2, certificate authentication, no static pre-shared keys across many peers.
- **No split tunneling for remote clients that touch OT services,** so a compromised Internet-side process cannot reach the tunnel's destination through the client.
- **Posture checks:** Verify device certificate, operating system patch level, and endpoint protection before granting a broker session. Posture signals are indicators, not proof.
- **Logging:** Send authentication, tunnel, and administrative logs to a collector in the IDMZ or IT SIEM. Alert on administrative changes and configuration drift.
- **Configuration integrity:** Back up configurations, version them, and compare running configuration against the approved baseline.
- **Assume compromise in planning:** Keep a playbook to rotate secrets and certificates that the appliance held, and to rebuild it from a known-good image.
- **Attack-surface checks:** Periodically verify from outside the network which services are reachable, to catch unintended exposure.

### Monitoring, Logging, and Response

#### What to Monitor

| Signal | Source | Detection Value |
| --- | --- | --- |
| Failed and successful authentications, MFA outcomes | Gateway, IdP | Credential attacks, anomalous logins |
| Session start, end, target, user, source address | Broker, jump host | Attribution, out-of-window use |
| Session recordings and command logs | Broker | Investigation, review of high-risk work |
| Tunnel state changes, handshake times, key negotiations | VPN gateways | Unexpected peers, flapping, rogue sites |
| Firewall allow and deny events at the IDMZ and OT boundaries | Firewalls | Bypass attempts, policy violations |
| Controller changes (logic downloads, mode changes) | OT-aware passive monitoring | Detect changes occurring during or outside sessions |
| New outbound tunnels or unknown external connections from OT | Passive monitoring, firewall logs | Shadow remote access |
| Work order state | Change management | Correlate access with approved work |

Useful correlations include a remote session without a matching work order, a controller program change with no active session, a tunnel from an unfamiliar source address, access outside the approved window, and a session from a user who also authenticated from a distant location within an implausible time.

#### Response Playbook

1. **Contain:** Terminate the session, disable the account or certificate, and remove the firewall rule or tunnel.
2. **Preserve evidence:** Retain recordings, logs, and packet captures with integrity protection.
3. **Assess process impact:** Engage control engineers to compare controller logic and configuration with baselines before returning to normal operation.
4. **Eradicate:** Rotate credentials, keys, and certificates reachable from the compromised path, and rebuild affected gateways.
5. **Recover:** Re-enable access in a staged way, with additional monitoring.
6. **Learn:** Update policy, approvals, and detections.

Pre-stage disabled "remote access isolation" rule sets and tested runbooks so that all remote paths can be shut within minutes. Practice the isolation without disrupting production, and confirm that the plant operates normally with all remote access disabled.

### Resilience and Safety Considerations

- **Independence of operation:** The plant must run safely and continue production when remote access is unavailable. Remote access is an operations and maintenance convenience, not a dependency of control.
- **Safety systems:** Safety Instrumented Systems have no remote write path by design. Remote engineering of safety logic, if allowed at all, uses a separate, physically controlled, formally approved process under functional safety management of change.
- **Fail behavior:** New remote sessions fail closed when the broker, identity provider, or policy service is unavailable. Established control sessions and telemetry are handled according to documented fallback rules, and edge gateways buffer data during outages.
- **Break-glass:** Pre-define an emergency path for critical situations, vault its credentials, alert on every use, and review afterward.
- **Latency and jitter:** Do not route time-critical control traffic over remote access tunnels. Keep cyclic control inside the cell, and carry only supervisory, diagnostic, and engineering traffic remotely.
- **Bandwidth protection:** Apply quality of service so that remote sessions and file transfers cannot starve operational traffic on shared site links.

### Capacity and Availability Calculations

#### Concurrent Sessions

Using Little's law, the average number of concurrent sessions equals the arrival rate times the mean session duration:

$$N = \lambda \times W$$

If a plant sees 12 vendor sessions per day spread over an 8-hour support window, then $\lambda = 12 / 8 = 1.5$ sessions per hour. With $W = 2$ hours:

$$N = 1.5 \times 2 = 3$$

Average concurrency is 3. Peaks are higher, so apply headroom (for example, 3 times the average) and size broker licenses, jump hosts, and recording storage for the peak.

#### Recording Storage

Storage for a recording at an average rate $r$ bits per second over duration $t$ seconds:

$$V = \frac{r \times t}{8}$$

For $r = 1$ Mbit/s and a 2-hour session ($t = 7200$ s):

$$V = \frac{10^6 \times 7200}{8} = 9 \times 10^8 \text{ bytes} \approx 900 \text{ MB}$$

For 100 such sessions per month, about 90 GB per month before retention multipliers. The bitrate is an assumption. Actual rates depend on the recording method (video, text, or command logs), screen activity, and compression, and text-based command logs are much smaller. Measure with your tooling.

#### Gateway Availability

For a redundant pair of independent gateways each with availability $a$, the pair availability is:

$$A_{pair} = 1 - (1 - a)^2$$

For $a = 0.99$:

$$A_{pair} = 1 - 0.01^2 = 0.9999$$

This assumes independent failures. Shared power, shared software defects, a shared upstream link, or a common management plane reduce the real figure, so treat the result as an optimistic bound.

### Deployment and Migration Roadmap

1. **Discover existing remote access:** Inventory VPN concentrators, vendor appliances, cellular modems, remote-desktop tools, and firewall rules that permit inbound access. Use passive monitoring to find outbound tunnels and unexpected external sessions.
2. **Define requirements per use case:** Classify access by consequence, actor, and frequency, and assign target security levels to each remote access conduit.
3. **Design the target architecture:** Establish the IDMZ broker or virtual desktop, the perimeter gateway, the identity and approval flow, and site tunnel termination.
4. **Build identity and PKI foundations:** Per-person accounts, MFA, certificate issuance, and revocation processes.
5. **Pilot in a lab or low-risk site:** Test performance, MTU, failover, session recording, and operator workflows. Validate that production continues when the remote path is down.
6. **Migrate by risk:** Move vendor and engineering access first, then remote sites, then convenience access. Decommission legacy paths as each is replaced.
7. **Enforce:** Remove direct VPN-to-OT routes and unmanaged modems, and add monitoring that alerts on any new inbound path.
8. **Operate and review:** Recertify accounts and rules on a schedule, test isolation playbooks, review recordings for high-risk sessions, and track metrics.

| Metric | Definition | Use |
| --- | --- | --- |
| Remote paths inventoried | Known remote access paths divided by paths estimated from monitoring | Tracks discovery of shadow access |
| Standing privilege count | Remote-capable accounts that are enabled outside approved windows | Should approach zero |
| MFA coverage | Share of remote sessions authenticated with phishing-resistant MFA | Tracks identity hardening |
| Sessions with matching work order | Sessions linked to an approved work order divided by total sessions | Tracks change-management integration |
| Time to revoke | Time from decision to effective loss of access | Measures kill-switch effectiveness |
| Appliance patch latency | Days from advisory publication to remediation on edge devices | Tracks gateway exposure |
| Recording coverage | Share of high-risk sessions recorded and retained | Supports audit and investigation |
| Isolation drill result | Date and outcome of the last test of full remote access shutdown | Tracks resilience |

### Common Pitfalls

- **Treating a VPN as the whole solution,** with no identity, authorization, or session control behind it.
- **Terminating remote users directly in OT networks,** giving a compromised endpoint or gateway wide reach.
- **Shared or standing vendor accounts** that are never rotated or disabled.
- **Exposed management interfaces and unpatched edge appliances,** which are common initial-access routes.
- **Pre-shared keys reused across many sites** or never changed.
- **Ignoring MTU and MSS,** causing intermittent stalls that are misdiagnosed as application faults.
- **Extending Layer 2 over the WAN,** enlarging broadcast and failure domains.
- **Overlapping address ranges** at remote sites, causing misrouting or unplanned NAT.
- **Overly broad tunnel routes and traffic selectors,** exposing entire subnets instead of named services.
- **Split tunneling on clients** that connect to OT-adjacent services.
- **Unmanaged cellular modems and vendor "phone-home" boxes** that bypass the architecture.
- **Allowing clipboard, drive, and USB redirection** by default, giving malware a path into OT.
- **No session recording or review** for high-consequence work.
- **Remote access that the plant depends on to operate,** so a link failure becomes a process risk.
- **Remote paths to safety systems** without formal functional safety review.
- **Revocation that does not work offline,** such as certificate revocation checks that fail open when the gateway cannot reach its revocation service.
- **Trusting posture checks as proof of device health,** when they are only indicators.
- **No tested shutdown procedure,** so isolating remote access during an incident is slow and improvised.

**Key Points**

- Remote access is a primary path for intrusions into OT, and a VPN secures only the transport. Identity, authorization, session control, and architecture determine actual risk.
- Terminate remote sessions in the Industrial DMZ with a broker, jump host, or virtual desktop, so that two separate sessions exist and none passes directly from the Internet or IT to OT.
- Use IPsec (IKEv2) or WireGuard for site and machine tunnels, and put an identity-aware broker or ZTNA layer above them for human sessions. WireGuard has no built-in user authentication or per-session expiry.
- Prefer outbound-initiated tunnels from sites and edge devices, which require no inbound ports and work behind NAT.
- Require per-person identity, phishing-resistant MFA, device identity, and JIT access tied to approved work orders, with two-person approval and a local enable for high-consequence work.
- Restrict targets and protocols, vault and inject credentials, disable clipboard and drive redirection, control file transfer, and record sessions.
- Engineer tunnels deliberately: account for MTU and MSS overhead, avoid Layer 2 extension, filter routes, handle overlapping addresses, and measure failover.
- Treat VPN and remote access appliances as high-risk edge infrastructure with isolated management, rapid patching, minimal features, and no privileged reach into OT.
- Manage vendors contractually and technically: named individuals, scoped targets, controlled endpoints, observed sessions, and automatic expiry. Find and remove shadow remote access.
- The plant must run safely without remote access. Safety systems have no remote write path, and a tested isolation playbook must be able to shut all remote paths quickly.
- Product behavior, defaults, and supported options vary by vendor and version, so validate designs in a representative lab before production deployment.

**Conclusion**

Secure remote access in industrial environments is an architecture and operating discipline, not just a tunnel. The strongest designs terminate every remote session in the Industrial DMZ, combine VPN or ZTNA transport with strong identity and per-session authorization, break the protocol path so that no remote endpoint talks directly to a controller, and bind access to approved work, bounded time, and observable, recorded activity. Site and edge connectivity uses outbound-initiated, narrowly scoped tunnels, vendors are treated as managed and time-limited access with their own assurance requirements, and the gateways themselves are hardened and patched as the exposed targets they are. Because the plant must stay safe and productive when remote access is down or compromised, designs include local enable gates, fail-closed behavior for new sessions, safety-zone isolation, and tested shutdown procedures. Sustained value comes from continuous discovery of unmanaged paths, disciplined lifecycle management of identities, keys, and rules, and validation in representative conditions before enforcement.

**Related Topics**

- IEC 62443 zone and conduit design and security level assignment for remote access conduits
- Industrial DMZ architecture and brokered data exchange patterns
- Privileged access management and session recording for OT
- Zero Trust Network Access and software-defined perimeters for industrial environments
- PKI design and certificate lifecycle management for industrial devices and users
- IPsec and IKEv2 design: route-based VPNs, dynamic routing, and high availability
- WireGuard key management and automation for site and edge connectivity
- Secure vendor and third-party risk management under IEC 62443-2-4
- Cellular and private 5G connectivity for remote industrial sites
- OT passive monitoring for detecting shadow remote access and unauthorized tunnels
- Incident response and isolation playbooks for OT remote access compromise
- Functional safety management of change for remote engineering activities