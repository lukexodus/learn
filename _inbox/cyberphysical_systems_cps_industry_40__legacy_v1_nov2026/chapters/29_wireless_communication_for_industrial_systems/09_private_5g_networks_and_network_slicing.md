## Private 5G Networks and Network Slicing


### Introduction

A **private 5G network** is a 5G system (radio access network plus 5G core) deployed to serve a single enterprise, campus, or industrial site. The enterprise controls its coverage, capacity, security, and quality of service. In 3GPP terminology this is a **Non-Public Network (NPN)**.

**Network slicing** partitions a shared physical infrastructure into multiple logical networks. Each slice has its own service characteristics, such as latency, throughput, reliability, and isolation. In a factory, slicing lets robot control, machine-vision video, bulk sensor telemetry, and guest or IT traffic coexist on one radio and core infrastructure with different guarantees.

In Cyber-Physical Systems (CPS) and Industry 4.0, these technologies address a recurring problem: moving wired-grade, deterministic communication to mobile, reconfigurable, wireless assets such as AGVs, AMRs, handheld tools, and flexible production cells.

**Key Points**

- Private 5G provides licensed or shared-spectrum, scheduled (non-contention) wireless access with native mobility.
- Slicing is an end-to-end concept spanning devices, RAN, transport, core, and edge. It is not just a core feature.
- Success depends on radio planning, time synchronization, OT integration, and lifecycle operations, not only on the 5G feature list.

### Industrial Connectivity Requirements

Industrial traffic classes differ sharply in what they need from a network.

| Class | Examples | Latency Need | Reliability Need | Traffic Profile |
| --- | --- | --- | --- | --- |
| Motion control | Servo drives, robot arms, printing machines | Sub-ms to a few ms cycle times | Very high, with bounded survival time | Small, periodic, deterministic |
| Mobile robots | AGV/AMR fleet control, collision avoidance | Roughly 10–50 ms | High | Small control packets plus map and video bursts |
| Machine vision | Inline inspection cameras | Tens of ms, uplink-heavy | Medium to high | Tens to hundreds of Mbps uplink |
| Process monitoring | Temperature, vibration, pressure sensors | Seconds | Medium | Tiny periodic reports, high device density |
| AR / remote assistance | Headsets, tablets | Roughly 20–50 ms | Medium | High bidirectional throughput |
| Functional safety | E-stop, light curtains | Application-defined, with survival time | Very high | Tiny, cyclic, with a safety protocol on top |

[Inference] The latency figures are order-of-magnitude design guidance. Actual requirements are application-specific. 3GPP TS 22.104 enumerates cyber-physical control use cases with cycle times, survival times, and availability targets.

Functional-safety traffic typically uses a "black channel" safety protocol (for example PROFIsafe) on top of the transport. The wireless network does not itself become a certified safety component by supporting low latency.

### Wireless Technology Comparison

| Attribute | Wi-Fi (6/6E/7) | Private LTE | Private 5G NR | Wired Industrial Ethernet with TSN |
| --- | --- | --- | --- | --- |
| Spectrum | Unlicensed | Licensed or shared | Licensed, shared, or unlicensed (NR-U) | Not applicable |
| Medium access | Contention-based, with scheduling improvements (OFDMA, TWT) | Scheduled | Scheduled, with URLLC mechanisms | Scheduled (IEEE 802.1Qbv) |
| Mobility | Roaming, behavior varies by vendor | Native handover | Native handover | None |
| QoS model | WMM/EDCA access categories | QCI bearers | 5QI QoS flows plus slices | VLAN priority, TSN streams |
| Determinism | Best effort, improving | Moderate | High with tuning | Highest |
| Device ecosystem | Very large | Mature | Growing, with industrial modules and RedCap | Very mature |

### 5G System Architecture Refresher

A 5G system has two main parts.

- **NG-RAN** consists of gNodeBs (gNBs) that terminate the NR air interface. A gNB may be split into a Radio Unit (RU), Distributed Unit (DU), and Centralized Unit (CU, further split into CU-CP and CU-UP).
- **5G Core (5GC)** uses a Service-Based Architecture (SBA) in which network functions (NFs) expose services over HTTP/2 REST APIs.

Core NFs relevant to private networks:

| NF | Role |
| --- | --- |
| AMF | Access and Mobility Management: registration, connection and mobility management, slice-aware NAS signaling |
| SMF | Session Management: PDU session setup, UPF selection, QoS rule derivation |
| UPF | User Plane Function: packet forwarding, QoS enforcement, N6 interface to the data network, local breakout |
| UDM / UDR | Subscriber data, including subscribed S-NSSAIs and per-slice DNN configuration |
| AUSF | Authentication Server Function |
| PCF | Policy Control, including QoS and UE Route Selection Policy (URSP) |
| NRF | NF repository and discovery |
| NSSF | Network Slice Selection Function |
| NEF | Network Exposure Function for external APIs |
| NWDAF | Network Data Analytics Function |

Key reference points: **N1** (UE to AMF, NAS), **N2** (gNB to AMF, NGAP), **N3** (gNB to UPF, GTP-U), **N4** (SMF to UPF, PFCP), **N6** (UPF to data network).

The three 5G service categories defined by ITU-R IMT-2020 map onto industrial needs:

- **eMBB** (enhanced Mobile Broadband): high throughput, such as video and AR.
- **URLLC** (Ultra-Reliable Low-Latency Communication): the IMT-2020 target is 1 ms user-plane latency with 99.999% reliability for small packets. 3GPP TR 38.913 sets a 0.5 ms one-way target for each direction.
- **mMTC** (massive Machine-Type Communication): dense low-power devices.

### 3GPP Release Evolution for Industry

| Release (approx. freeze) | Industrial Relevance |
| --- | --- |
| Rel-15 (2018–2019) | NR, 5GC, SBA, basic slicing, URLLC foundations (mini-slots, configured grant, PDCP duplication, low-BLER CQI/MCS tables) |
| Rel-16 (2020) | NPN (SNPN and PNI-NPN), TSN integration, 5G time synchronization, URLLC and IIoT enhancements, NR-U, positioning, slice-specific authentication (NSSAA) |
| Rel-17 (2022) | RedCap (reduced-capability devices), SNPN onboarding and enhancements, further IIoT/URLLC and time-sensitive communication improvements, positioning improvements |
| Rel-18 and later (2024 onward) | 5G-Advanced: enhanced RedCap, further NPN and time-critical enhancements, AI/ML in the RAN, slicing enhancements |

Feature availability in products lags the specifications, often by years. Always verify the exact feature set against the vendor's supported release.

### Private 5G Networks

#### NPN Types

3GPP TS 23.501 defines two NPN types.

- **SNPN (Stand-alone NPN)** is operated by an NPN operator without reliance on a public network's functions. It is identified by a PLMN ID plus a Network Identifier (NID). The device selects it as a distinct network.
- **PNI-NPN (Public Network Integrated NPN)** is deployed with the help of a public land mobile network (PLMN). Access is typically restricted using **Closed Access Groups (CAGs)** and/or dedicated slices and DNNs.

#### Deployment Models

| Model | RAN | Core | Control | Typical Use |
| --- | --- | --- | --- | --- |
| A. Fully standalone SNPN | Dedicated, on-site | Dedicated, on-premises | Highest | Data-sovereignty-critical or survivability-critical factories |
| B. PNI-NPN with shared RAN and on-site core user plane | Operator RAN | Operator control plane, on-site UPF | Medium | Campus within operator coverage, local breakout of OT traffic |
| C. PNI-NPN as a public-network slice | Operator RAN | Operator core | Lowest, bound by operator SLA | Distributed sites with moderate requirements |
| D. Private RAN with hosted core | On-site | Cloud or operator-hosted | Medium, WAN-dependent | Cost-optimized, multi-site fleets |

Model D carries an availability risk. If the WAN link to the hosted core fails, devices cannot register or establish new sessions. Mitigations include local core survivability modes or running a local standby core, depending on vendor support.

#### Spectrum

Spectrum availability depends on the national regulator. Verify current rules before planning, because allocations change.

| Region | Example Allocations for Private Use (verify current rules) |
| --- | --- |
| United States | CBRS 3.55–3.7 GHz (band n48) with a Spectrum Access System and three tiers: incumbent, Priority Access License, General Authorized Access |
| Germany | Local licenses at 3.7–3.8 GHz and 24.25–27.5 GHz |
| United Kingdom | Shared Access licenses in 1.8 GHz, 2.3 GHz, 3.8–4.2 GHz, and 26 GHz |
| Japan | Local 5G at 4.6–4.9 GHz and 28.2–29.1 GHz |
| Unlicensed | NR-U in 5 GHz and 6 GHz bands, subject to coexistence rules |

Operators of neighboring TDD networks should align their TDD frame structure and synchronization. Misaligned uplink/downlink patterns create cross-link interference between adjacent systems.

#### Core and RAN Options

| Layer | Open Source | Commercial |
| --- | --- | --- |
| 5G Core | Open5GS, free5GC, OpenAirInterface 5G Core | Vendor-supplied cores, operator-managed private core services |
| gNB | srsRAN Project, OpenAirInterface RAN | Integrated small cells, O-RAN-based multi-vendor RU/DU/CU |
| Test and simulation | UERANSIM (gNB and UE simulator) | Vendor test sets |

Open-source stacks suit labs, education, and prototyping. For production, evaluate high availability, lifecycle support, feature completeness (TSN, slicing, URSP), device certification, and security maintenance. Software-defined radio front ends (such as USRP devices) are lab tools, not industrial radios.

**O-RAN** adds open interfaces. The open fronthaul (split 7.2x, eCPRI) separates RU from DU, and the RAN Intelligent Controller (near-RT and non-RT RIC) hosts xApps/rApps for slice-aware RAN optimization over the E2 and A1 interfaces.

#### Identity, SIM Provisioning, and Security

- **Identifiers**: Private networks commonly use shared or test PLMN IDs. MCC 999 is reserved for internal use, and MCC 315 / MNC 010 is commonly used for CBRS private networks in the United States. Confirm the right choice with the regulator and vendor.
- **Authentication**: 5G-AKA or EAP-AKA' with SUCI concealment of the permanent identity (ECIES profiles A and B). SNPNs can also support EAP-based credentials from a separate credentials holder, including certificate-based EAP-TLS.
- **SIM lifecycle**: Physical SIM, eSIM, and (from Rel-17) SNPN onboarding and remote provisioning of credentials. Plan for key management and SIM inventory, revocation, and replacement.
- **Air-interface protection**: NAS and AS ciphering and integrity protection, user-plane integrity protection where supported. Avoid null algorithms in production.
- **Core and transport**: TLS and OAuth 2.0 between SBA NFs (NRF-issued tokens), IPsec or equivalent for N2/N3 over untrusted transport (per TS 33.501).
- **IT/OT boundary**: Treat the UPF-to-N6 interface as an IEC 62443 conduit between zones. Place firewalls and monitoring there, and map slices and DNNs to separate VLANs/VRFs.
- **Slice-level authentication**: NSSAA (Rel-16) allows per-slice authentication with an external AAA server using EAP.

#### Edge Computing and OT Integration

- **Local breakout**: The SMF selects a UPF close to the devices so that OT traffic never leaves the site.
- **MEC (Multi-access Edge Computing)**: Kubernetes-based edge platforms host latency-sensitive applications such as vision inference, fleet managers, and digital-twin gateways, attached to the UPF N6 interface.
- **PDU session types**: IPv4, IPv6, IPv4v6, Ethernet, and Unstructured. The **Ethernet PDU session type** carries Layer-2 frames, which suits Layer-2 industrial protocols such as PROFINET. Support depends on device and core capability.
- **TSN integration (Rel-16)**: The 5G system can act as a logical IEEE 802.1 TSN bridge. Translators at the device side (DS-TT) and the network side (NW-TT, typically at the UPF) connect to a TSN configuration domain. The 5G system exposes bridge capabilities to a Centralized Network Configuration (CNC) function per IEEE 802.1Qcc, and supports scheduled traffic (802.1Qbv) and time synchronization (802.1AS/gPTP).
- **Time synchronization**: The 5G system can distribute a reference time to UEs via the radio interface, and 3GPP targets accuracy on the order of 1 µs for industrial time-sensitive communication. Achievable accuracy depends on the RAN implementation and device support.
- **Protocol fit**: Very fast cyclic fieldbus traffic (cycle times near 100 µs, for example some EtherCAT configurations) is generally outside what a radio link should be asked to carry. PROFINET RT and OPC UA PubSub with millisecond-level cycle times are more realistic targets. [Inference] Always verify against the device vendor's wireless support statements.

#### Radio Planning for Indoor Factories

3GPP TR 38.901 defines **Indoor Factory (InF)** channel scenarios: InF-SL (sparse clutter, low base station), InF-DL (dense clutter, low), InF-SH (sparse clutter, high), InF-DH (dense clutter, high). These models capture the metal-rich, obstructed propagation of production floors.

Free-space path loss, a lower bound for planning, is:

$$FSPL_{dB} = 20\log_{10}(d_{km}) + 20\log_{10}(f_{MHz}) + 32.44$$

**Example**: at $f = 3700$ MHz and $d = 0.05$ km (50 m), $FSPL \approx -26.02 + 71.36 + 32.44 = 77.78$ dB. Real factory links add shadowing, clutter, and penetration losses, so free space only sets a floor.

Planning checklist:

1. Measure or model coverage with site surveys and 3D models.
2. Choose indoor small cells or distributed radio dots. Mount heights and antenna patterns matter for line of sight to mobile assets.
3. Select a TDD frame pattern that matches traffic. Uplink-heavy sites (cameras, sensors) need more uplink slots than the typical downlink-heavy public pattern.
4. Plan synchronization (PTP over the fronthaul/midhaul, optionally SyncE, with a grandmaster). Indoor sites often cannot rely on GNSS reception at every cell.
5. Plan for interference from neighboring TDD networks.

**TDD pattern and uplink latency.** For a pattern with one uplink opportunity per TDD period $T_p$ (for example DDDSU at 30 kHz subcarrier spacing, where slots are 0.5 ms and $T_p = 2.5$ ms), the worst-case wait for the next uplink opportunity is approximately:

$$W_{UL,max} \approx T_p - T_{UL}$$

For DDDSU this is roughly 2.0 ms. [Inference] This estimate ignores uplink symbols in the special slot, processing time, and grant handshakes. Configured grants remove the scheduling-request-and-grant exchange for periodic traffic.

### Reference Architecture

The diagram shows devices, RAN, on-premises core with slice-specific user planes, edge computing, and OT/IT networks.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 440" width="100%" role="img" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Private 5G Industrial Reference Architecture (svg_diagram)</title>
<rect width="920" height="440" fill="#ffffff" />
<text x="460" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Private 5G Industrial Reference Architecture (svg_diagram)</text>
<text x="100" y="58" text-anchor="middle" font-weight="bold" fill="#111111">Industrial Devices</text>
<rect x="20" y="70" width="160" height="50" rx="6" fill="#fde2e2" stroke="#c0392b" />
<text x="100" y="92" text-anchor="middle" fill="#111111">AGV / AMR (5G UE)</text>
<text x="100" y="108" text-anchor="middle" font-size="11" fill="#444444">URLLC slice</text>
<rect x="20" y="135" width="160" height="50" rx="6" fill="#fde2e2" stroke="#c0392b" />
<text x="100" y="157" text-anchor="middle" fill="#111111">PLC 5G gateway (DS-TT)</text>
<text x="100" y="173" text-anchor="middle" font-size="11" fill="#444444">URLLC slice</text>
<rect x="20" y="200" width="160" height="50" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="100" y="222" text-anchor="middle" fill="#111111">Vision camera (5G UE)</text>
<text x="100" y="238" text-anchor="middle" font-size="11" fill="#444444">eMBB slice</text>
<rect x="20" y="265" width="160" height="50" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="100" y="287" text-anchor="middle" fill="#111111">Sensor gateway (RedCap)</text>
<text x="100" y="303" text-anchor="middle" font-size="11" fill="#444444">MIoT slice</text>
<rect x="20" y="330" width="160" height="40" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="100" y="347" text-anchor="middle" fill="#111111">AR headset / tablet</text>
<text x="100" y="362" text-anchor="middle" font-size="11" fill="#444444">eMBB slice</text>
<line x1="180" y1="95" x2="258" y2="145" stroke="#666666" stroke-dasharray="4 3" marker-end="url(#arr)" />
<line x1="180" y1="160" x2="258" y2="150" stroke="#666666" stroke-dasharray="4 3" marker-end="url(#arr)" />
<line x1="180" y1="225" x2="258" y2="155" stroke="#666666" stroke-dasharray="4 3" marker-end="url(#arr)" />
<line x1="180" y1="290" x2="258" y2="160" stroke="#666666" stroke-dasharray="4 3" marker-end="url(#arr)" />
<line x1="180" y1="350" x2="258" y2="165" stroke="#666666" stroke-dasharray="4 3" marker-end="url(#arr)" />
<text x="330" y="58" text-anchor="middle" font-weight="bold" fill="#111111">RAN</text>
<rect x="260" y="120" width="140" height="60" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="330" y="144" text-anchor="middle" fill="#111111">Radio Unit (RU)</text>
<text x="330" y="162" text-anchor="middle" font-size="11" fill="#444444">indoor small cell</text>
<line x1="330" y1="180" x2="330" y2="228" stroke="#444444" marker-end="url(#arr)" />
<text x="338" y="208" font-size="11" fill="#444444">fronthaul</text>
<rect x="260" y="230" width="140" height="70" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="330" y="254" text-anchor="middle" fill="#111111">DU + CU</text>
<text x="330" y="271" text-anchor="middle" font-size="11" fill="#444444">slice-aware scheduler</text>
<text x="330" y="286" text-anchor="middle" font-size="11" fill="#444444">(RRM policy ratios)</text>
<line x1="400" y1="265" x2="438" y2="265" stroke="#444444" marker-end="url(#arr)" />
<text x="402" y="258" font-size="10" fill="#444444">N2/N3</text>
<rect x="440" y="45" width="270" height="300" rx="8" fill="#f8fafc" stroke="#64748b" stroke-dasharray="6 4" />
<text x="575" y="63" text-anchor="middle" font-weight="bold" fill="#111111">On-Premises 5G Core and Edge</text>
<rect x="455" y="75" width="115" height="34" rx="5" fill="#ffffff" stroke="#475569" />
<text x="512" y="97" text-anchor="middle" fill="#111111">AMF</text>
<rect x="580" y="75" width="115" height="34" rx="5" fill="#ffffff" stroke="#475569" />
<text x="637" y="97" text-anchor="middle" fill="#111111">SMF</text>
<rect x="455" y="120" width="240" height="34" rx="5" fill="#ffffff" stroke="#475569" />
<text x="575" y="141" text-anchor="middle" font-size="11" fill="#111111">NSSF · NRF · UDM · PCF · AUSF</text>
<rect x="455" y="168" width="115" height="44" rx="5" fill="#fde2e2" stroke="#c0392b" />
<text x="512" y="187" text-anchor="middle" fill="#111111">UPF-A</text>
<text x="512" y="202" text-anchor="middle" font-size="10" fill="#444444">URLLC / DNN urllc</text>
<rect x="580" y="168" width="115" height="44" rx="5" fill="#dbeafe" stroke="#2563eb" />
<text x="637" y="187" text-anchor="middle" fill="#111111">UPF-B</text>
<text x="637" y="202" text-anchor="middle" font-size="10" fill="#444444">eMBB / DNN vision</text>
<rect x="455" y="224" width="240" height="44" rx="5" fill="#ffffff" stroke="#475569" />
<text x="575" y="243" text-anchor="middle" fill="#111111">MEC: edge apps (Kubernetes)</text>
<text x="575" y="258" text-anchor="middle" font-size="10" fill="#444444">vision AI, fleet manager</text>
<rect x="455" y="280" width="240" height="44" rx="5" fill="#ffffff" stroke="#475569" />
<text x="575" y="299" text-anchor="middle" fill="#111111">OAM + Slice Orchestrator (NSMF)</text>
<text x="575" y="314" text-anchor="middle" font-size="10" fill="#444444">SMO, PM/FM, NWDAF</text>
<text x="830" y="58" text-anchor="middle" font-weight="bold" fill="#111111">OT / IT Networks</text>
<rect x="750" y="75" width="160" height="56" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="830" y="98" text-anchor="middle" fill="#111111">OT zone (VLAN 110)</text>
<text x="830" y="115" text-anchor="middle" font-size="11" fill="#444444">PLC · SCADA · MES</text>
<rect x="750" y="150" width="160" height="56" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="830" y="173" text-anchor="middle" fill="#111111">IT zone (VLAN 120)</text>
<text x="830" y="190" text-anchor="middle" font-size="11" fill="#444444">Historian · Cloud gateway</text>
<rect x="750" y="225" width="160" height="56" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="830" y="248" text-anchor="middle" fill="#111111">Remote access</text>
<text x="830" y="265" text-anchor="middle" font-size="11" fill="#444444">via firewall + VPN</text>
<line x1="710" y1="190" x2="748" y2="105" stroke="#444444" marker-end="url(#arr)" />
<line x1="710" y1="190" x2="748" y2="178" stroke="#444444" marker-end="url(#arr)" />
<line x1="710" y1="190" x2="748" y2="250" stroke="#444444" marker-end="url(#arr)" />
<text x="716" y="146" font-size="10" fill="#444444">N6</text>
<rect x="20" y="392" width="14" height="14" fill="#fde2e2" stroke="#c0392b" />
<text x="40" y="404" fill="#111111">URLLC slice (SST 2)</text>
<rect x="190" y="392" width="14" height="14" fill="#dbeafe" stroke="#2563eb" />
<text x="210" y="404" fill="#111111">eMBB slice (SST 1)</text>
<rect x="350" y="392" width="14" height="14" fill="#dcfce7" stroke="#16a34a" />
<text x="370" y="404" fill="#111111">MIoT slice (SST 3)</text>
<line x1="510" y1="399" x2="545" y2="399" stroke="#666666" stroke-dasharray="4 3" />
<text x="552" y="404" fill="#111111">NR air interface</text>
<text x="20" y="428" font-size="11" fill="#444444">Slices map end to end: S-NSSAI, DNN, UPF instance, and N6 VLAN.</text>
</svg>

### Network Slicing

#### Concepts and Identifiers

A **network slice** is a logical network that provides specific capabilities and characteristics. A **Network Slice Instance (NSI)** is a deployed set of NF instances and resources forming that slice, and a **Network Slice Subnet Instance (NSSI)** is the part of it within one domain such as RAN, transport, or core.

A slice is identified by the **S-NSSAI (Single Network Slice Selection Assistance Information)**:

- **SST (Slice/Service Type)**: 8 bits.
- **SD (Slice Differentiator)**: optional 24 bits that distinguishes slices of the same SST. The value `FFFFFF` means no SD.

Standardized SST values include 1 (eMBB), 2 (URLLC), 3 (MIoT), 4 (V2X), and 5 (HMTC). Later releases add more, so check the current TS 23.501 table. Operators and enterprises can also define non-standard SST values.

An **NSSAI** is a collection of up to 8 S-NSSAIs. The variants are:

| NSSAI | Meaning |
| --- | --- |
| Configured NSSAI | Slices provisioned in the UE for a PLMN |
| Subscribed S-NSSAIs | Slices in the subscriber's data in UDM |
| Requested NSSAI | Slices the UE asks for at registration |
| Allowed NSSAI | Slices the network permits for this registration |
| Rejected NSSAI | Slices the network refused, with a cause |

A UE can be served by up to 8 slices simultaneously, with each PDU session belonging to exactly one S-NSSAI.

#### Slice Selection Procedure

At registration the UE sends its Requested NSSAI. The AMF retrieves the subscribed S-NSSAIs from UDM, optionally consults the NSSF, and returns the Allowed NSSAI. The UE then establishes PDU sessions per slice and DNN.

```mermaid
sequenceDiagram
    participant UE
    participant gNB
    participant AMF
    participant UDM
    participant NSSF
    participant SMF
    participant UPF
    UE->>gNB: RRC Setup Complete with Requested NSSAI
    gNB->>AMF: NGAP Initial UE Message
    AMF->>UDM: Get subscribed S-NSSAIs
    UDM-->>AMF: Subscribed NSSAI and DNN data
    AMF->>NSSF: NS Selection with requested and subscribed NSSAI
    NSSF-->>AMF: Allowed NSSAI and NSI information
    AMF-->>UE: Registration Accept with Allowed NSSAI
    UE->>AMF: PDU Session Establishment with S-NSSAI and DNN
    AMF->>SMF: Create SM context for the selected slice
    SMF->>UPF: PFCP Session Establishment on slice UPF
    SMF-->>AMF: N2 resource setup information
    AMF-->>gNB: PDU Session Resource Setup
    gNB-->>UE: RRC Reconfiguration with QoS flows
```

Behavior can vary by vendor and release. For example, small lab cores may omit the NSSF and rely on subscription data alone.

**UE Route Selection Policy (URSP)**: The PCF can provision URSP rules in the UE. A rule maps a traffic descriptor (application ID, destination, DNN, IP 3-tuple) to route-selection components (S-NSSAI, DNN, SSC mode, access type). This is how a device with several applications steers each to the right slice. Dedicated single-purpose gateways often bind a fixed PDU session per S-NSSAI instead.

#### Slice Templates

The GSMA **Generic Slice Template (GST)**, specified in NG.116, defines a standard list of slice attributes. A **NEST (Network Slice Type)** is a GST instance with values filled in. A NEST for a factory motion-control slice might look like this (illustrative values to be validated per site):

```yaml
nest:
  name: agv-control
  s_nssai: { sst: 2, sd: "000002" }
  dnn: urllc.factory
  service_profile:
    guaranteed_bitrate_ul_mbps: 2
    guaranteed_bitrate_dl_mbps: 2
    e2e_latency_ms: 10
    packet_error_rate: 1e-5
    availability: 0.99999
    jitter_ms: 2
    max_ues: 60
    mobility: nomadic_within_campus
    coverage_area: tracking-area-list-1
  isolation:
    ran: dedicated_prb_quota
    transport: vlan_110_with_priority
    core: dedicated_upf
  qos:
    five_qi: 82
    arp_priority: 1
    preemption_capability: may_preempt
```

A typical factory slice catalog:

| Slice | SST | Profile | QoS Emphasis |
| --- | --- | --- | --- |
| Motion and AGV control | 2 | Small packets, strict latency, high reliability | GBR, low packet delay budget, robust MCS, configured grant |
| Machine-vision uplink | 1 | High uplink throughput | GBR or high-priority non-GBR, uplink-heavy TDD |
| Sensor telemetry | 3 | Massive device count, tiny payloads | Non-GBR, RedCap/IoT devices |
| AR and remote assistance | 1 | Balanced throughput, moderate latency | Low-latency non-GBR |
| IT and guest | 1 | Best effort | Default QoS, capped quota |

**QoS flows**: Within a slice, traffic is carried in QoS flows identified by a 5QI. Representative standardized values (TS 23.501 Table 5.7.4-1; verify the current release):

| 5QI | Resource Type | Packet Delay Budget | Packet Error Rate | Example |
| --- | --- | --- | --- | --- |
| 82, 83 | Delay-critical GBR | 10 ms | 10^-4 | Discrete automation |
| 80 | Non-GBR | 10 ms | 10^-6 | Low-latency eMBB, AR |
| 9 | Non-GBR | 300 ms | 10^-6 | Default best effort |

#### End-to-End Isolation

| Domain | Mechanisms | Isolation Strength |
| --- | --- | --- |
| Device | URSP rules, per-slice PDU sessions, separate SIM profiles | Policy-based |
| RAN | RRM policy ratios (dedicated, prioritized, and shared PRB pools with minimum and maximum ratios), per-slice scheduler weights, slice-aware admission and handover, separate carriers, cells, or bandwidth parts for hard isolation | Soft to hard |
| Transport (fronthaul, midhaul, backhaul) | VLAN/VRF, DSCP/PCP marking, segment routing (SR-MPLS, SRv6), FlexE, TSN on midhaul | Soft to hard |
| Core control plane | Slice-aware AMF/SMF selection through NRF, shared AMF with per-slice SMF | Logical |
| Core user plane | Dedicated UPF instances with CPU pinning, SR-IOV or DPDK, per-slice N6 VLAN | Logical to physical |
| Edge | Kubernetes namespaces and dedicated node pools, resource quotas | Logical to physical |

3GPP TS 28.541 models RAN slice resource control through the **RRMPolicyRatio** object with minimum, maximum, and dedicated ratio attributes. Scheduler behavior beyond those attributes is vendor-specific, so verify how a given RAN enforces guarantees under overload.

Slicing involves a trade-off. Hard isolation (dedicated carriers or UPFs) gives predictable behavior at the cost of statistical multiplexing gain. Too many slices fragment the radio resources and can lower overall utilization.

#### Slice Management and Orchestration

3GPP TS 28.530 and TS 28.531 define a management layering:

- **CSMF (Communication Service Management Function)** translates a business-level service request into slice requirements.
- **NSMF (Network Slice Management Function)** manages the end-to-end NSI.
- **NSSMF (Network Slice Subnet Management Function)** manages per-domain subnets (RAN, transport, core).

Implementation stacks typically combine ETSI NFV MANO components (NFVO, VNFM, VIM), Kubernetes with Helm or operators, GitOps tooling, and the O-RAN Service Management and Orchestration (SMO) framework with the non-RT RIC for slice SLA assurance via A1 policies. TS 28.312 specifies intent-driven management, where an operator expresses desired outcomes and the management system derives the configuration.

```mermaid
flowchart LR
    P[Preparation: design NEST, verify resources] --> C[Commissioning: instantiate NSI]
    C --> O[Operation]
    O --> D[Decommissioning: release resources]
    subgraph Operation phase
        A[Activation] --> M[Modification]
        M --> S[Supervision and Reporting]
        S --> X[Deactivation]
    end
    O --> A
```

### Performance Engineering

#### Radio Resource Dimensioning

The simplified per-PRB throughput model used for slice sizing is:

$$T_{PRB} = N_{RE}\cdot Q_m\cdot R_c\cdot v\cdot(1-OH)\cdot f_{slot}\cdot\delta$$

where:

- $N_{RE} = 12 \times 14 = 168$ resource elements per PRB per slot,
- $Q_m$ is the modulation order (2 for QPSK, 4 for 16QAM, 6 for 64QAM),
- $R_c$ is the code rate,
- $v$ is the number of layers,
- $OH$ is the overhead fraction (reference signals, control; 0.14 is used here as a typical FR1 downlink value),
- $f_{slot}$ is the slot rate (2000 slots/s for 30 kHz subcarrier spacing),
- $\delta$ is the duty cycle, the fraction of slots available in the considered direction.

The PRBs needed for a demand $D$ (in Mbps) with headroom factor $h$ are:

$$N_{PRB} = \left\lceil \frac{D\cdot h}{T_{PRB}} \right\rceil$$

A 100 MHz carrier at 30 kHz subcarrier spacing provides 273 PRBs.

The formal UE peak-rate formula is in 3GPP TS 38.306. The model above is a planning simplification and does not capture scheduling, interference, or MCS adaptation.

#### Latency Budget

$$L_{e2e} = L_{UL,wait} + L_{tx} + L_{UE} + L_{gNB} + L_{N3} + L_{UPF} + L_{N6}$$

**Example** (illustrative design values, not measurements): $1.0 + 0.5 + 0.3 + 0.3 + 0.1 + 0.05 + 0.1 = 2.35$ ms one way, in ms, for the terms in the order above. [Inference] Real values depend on the TDD pattern, scheduling mode, processing implementation, and transport. Measure them in the target environment.

#### Reliability

URLLC reliability relies on several mechanisms:

- **Robust link adaptation**: CQI and MCS tables targeting a block error rate (BLER) of $10^{-5}$ rather than $10^{-1}$.
- **HARQ retransmissions**: If each transmission fails independently with probability $p$, the residual error after $k$ attempts is approximately $p^k$. For $p = 10^{-1}$ and $k = 3$, this is $10^{-3}$. Retransmissions add latency, so $k$ is bounded by the delay budget.
- **PDCP duplication**: Sending copies over $n$ independent legs (carrier aggregation or dual connectivity) with per-leg success probability $r$ yields:

$$R_n = 1-(1-r)^n$$

For $r = 0.999$ and $n = 2$, $R_2 = 0.999999$. Correlated fading, shared blockage, or a common failing component reduces this gain, so the independence assumption is optimistic.

#### Slice Queuing Bound

For a slice served as an M/M/1 queue with service rate $\mu$ and arrival rate $\lambda$ (packets per second), the mean sojourn time is:

$$W = \frac{1}{\mu-\lambda}$$

For $\mu = 2000$ and $\lambda = 1500$, utilization is $\rho = 0.75$ and $W = 1/500$ s $= 2$ ms. Industrial traffic is usually periodic rather than Poisson, so treat this as a rough bound and validate by measurement.

#### Statistical Validation of Reliability

Demonstrating a loss probability below $p$ with about 95% confidence after observing zero losses requires approximately:

$$n \approx \frac{3}{p}$$

samples (the "rule of three"). For $p = 10^{-5}$, that is about $3\times 10^{5}$ loss-free packets. Reliability claims need long test runs and percentile reporting, not short pings.

### Hands-On: Slice-Aware Lab with Open5GS and UERANSIM

This lab builds a two-slice core and a simulated gNB and UE. Configuration keys and file layouts vary between Open5GS and UERANSIM releases, so confirm them against the installed versions. Use the credentials below only in an isolated lab.

**Example**

Install the core on Ubuntu and enable forwarding and NAT:

```bash
sudo add-apt-repository ppa:open5gs/latest
sudo apt update
sudo apt install open5gs

sudo sysctl -w net.ipv4.ip_forward=1
sudo iptables -t nat -A POSTROUTING -s 10.45.0.0/24 ! -o ogstun -j MASQUERADE
sudo iptables -t nat -A POSTROUTING -s 10.46.0.0/24 ! -o ogstun2 -j MASQUERADE
```

Advertise two slices in `amf.yaml` (other fields omitted):

```yaml
amf:
  guami:
    - plmn_id: { mcc: 999, mnc: 70 }
      amf_id: { region: 2, set: 1 }
  tai:
    - plmn_id: { mcc: 999, mnc: 70 }
      tac: 1
  plmn_support:
    - plmn_id: { mcc: 999, mnc: 70 }
      s_nssai:
        - sst: 1
          sd: 000001
        - sst: 2
          sd: 000002
```

Define per-slice DNNs and address pools in `smf.yaml` and `upf.yaml` (version-dependent; fields omitted):

```yaml
# smf.yaml (excerpt)
smf:
  info:
    - s_nssai:
        - sst: 1
          sd: 000001
          dnn: [vision.factory]
        - sst: 2
          sd: 000002
          dnn: [urllc.factory]
  session:
    - subnet: 10.45.0.0/24
      gateway: 10.45.0.1
      dnn: vision.factory
    - subnet: 10.46.0.0/24
      gateway: 10.46.0.1
      dnn: urllc.factory

# upf.yaml (excerpt)
upf:
  session:
    - subnet: 10.45.0.0/24
      gateway: 10.45.0.1
      dnn: vision.factory
      dev: ogstun
    - subnet: 10.46.0.0/24
      gateway: 10.46.0.1
      dnn: urllc.factory
      dev: ogstun2
```

Add a subscriber bound to the URLLC slice (verify arguments with `open5gs-dbctl --help`):

```bash
open5gs-dbctl add_ue_with_slice 999700000000001 465B5CE8B199B49FAA5F0A2EE238A6BC E8ED289DEBA952E4283B54E88E6183CA urllc.factory 2 000002
```

Configure the simulated gNB (`gnb.yaml`, excerpt):

```yaml
mcc: '999'
mnc: '70'
nci: '0x000000010'
idLength: 32
tac: 1
linkIp: 127.0.0.1
ngapIp: 127.0.0.1
gtpIp: 127.0.0.1
amfConfigs:
  - address: 127.0.0.5
    port: 38412
slices:
  - sst: 1
    sd: 0x000001
  - sst: 2
    sd: 0x000002
ignoreStreamIds: true
```

Configure the simulated UE (`ue.yaml`, excerpt; other default fields omitted):

```yaml
supi: 'imsi-999700000000001'
mcc: '999'
mnc: '70'
key: '465B5CE8B199B49FAA5F0A2EE238A6BC'
op: 'E8ED289DEBA952E4283B54E88E6183CA'
opType: 'OPC'
amf: '8000'
gnbSearchList:
  - 127.0.0.1
configured-nssai:
  - sst: 2
    sd: 0x000002
default-nssai:
  - sst: 2
    sd: 0x000002
sessions:
  - type: 'IPv4'
    apn: 'urllc.factory'
    slice:
      sst: 2
      sd: 0x000002
```

Start the simulators and test the slice session:

```bash
nr-gnb -c gnb.yaml
sudo nr-ue -c ue.yaml

ip addr show uesimtun0
sudo ping -I uesimtun0 -i 0.01 -c 1000 10.46.0.1
```

**Output**

After successful registration and PDU session establishment, UERANSIM creates a tunnel interface (named `uesimtun0` by default) with an address from the URLLC pool (`10.46.0.0/24`). The exact log text differs across versions. A registration that fails with an "SNSSAI not allowed" type of cause usually indicates a mismatch between the UE's Requested NSSAI, the AMF `plmn_support` list, and the subscriber's provisioned slice and DNN.

Validate isolation by confirming that traffic from the URLLC session exits through `ogstun2` and the URLLC VLAN, and that an eMBB session does not share its address pool.

### Hands-On: Slice Admission Control Model

A slice admission controller decides whether a new slice request fits the remaining radio resources. The following script applies the PRB dimensioning model above.

**Example**

```python
import math
from dataclasses import dataclass

TOTAL_PRB = 273          # 100 MHz, 30 kHz SCS (FR1)
RE_PER_PRB_SLOT = 12 * 14
SLOTS_PER_SEC = 2000     # mu = 1 -> 0.5 ms slots
OVERHEAD = 0.14

@dataclass
class Slice:
    name: str
    sst: int
    demand_mbps: float
    qm: int
    code_rate: float
    layers: int
    duty: float
    headroom: float

def mbps_per_prb(s):
    bits = RE_PER_PRB_SLOT * s.qm * s.code_rate * s.layers * (1 - OVERHEAD)
    return bits * SLOTS_PER_SEC * s.duty / 1e6

def prbs_needed(s):
    return math.ceil(s.demand_mbps * s.headroom / mbps_per_prb(s))

requests = [
    Slice("urllc-agv",        2,  2.0, 2, 0.5, 1, 0.3, 2.0),
    Slice("embb-vision-ul",   1, 25.0, 4, 0.6, 1, 0.3, 1.3),
    Slice("miot-sensors",     3,  1.0, 2, 0.5, 1, 0.3, 1.5),
    Slice("embb-ar-support",  1, 20.0, 4, 0.6, 1, 0.3, 1.3),
]

free = TOTAL_PRB
for s in requests:
    need = prbs_needed(s)
    ok = need <= free
    if ok:
        free -= need
    print(f"{s.name:<18} SST={s.sst} per-PRB={mbps_per_prb(s):.4f} Mbps need={need:>3} PRB "
          f"-> {'ADMIT ' if ok else 'REJECT'} (free after: {free})")
```

**Output**



```
urllc-agv          SST=2 per-PRB=0.0867 Mbps need= 47 PRB -> ADMIT  (free after: 226)
embb-vision-ul     SST=1 per-PRB=0.2081 Mbps need=157 PRB -> ADMIT  (free after: 69)
miot-sensors       SST=3 per-PRB=0.0867 Mbps need= 18 PRB -> ADMIT  (free after: 51)
embb-ar-support    SST=1 per-PRB=0.2081 Mbps need=125 PRB -> REJECT (free after: 51)
```

The robust QPSK configuration for the URLLC slice yields only 0.0867 Mbps per PRB, so reliability costs spectral efficiency. The fourth slice needs 125 PRBs but only 51 remain, so it is rejected. A real controller would respond by lowering headroom, using a higher MCS where the link allows it, adding a carrier, or preempting a lower-priority slice according to ARP rules.

This model is a static estimate. It ignores interference, MCS adaptation, mobility, downlink/uplink asymmetry, and scheduler inefficiency, so treat the result as a first-pass feasibility check.

### Validation and SLA Assurance

**Key Performance Indicators**

- Latency distribution (p50, p99, p99.999), jitter, packet loss, and throughput per slice.
- Registration and PDU session setup success rate, handover interruption time, and availability.
- Radio quality distribution (RSRP, SINR), PRB utilization per slice, and uplink/downlink slot utilization.
- Per-slice counters from 3GPP performance measurements (TS 28.552), plus NWDAF analytics where available.

**Measurement practice**

- Use hardware-timestamped captures and PTP-synchronized endpoints (for example `linuxptp` with `ptp4l` and `phc2sys`) for one-way latency. Round-trip pings hide asymmetry between uplink and downlink.
- Generate representative traffic with `iperf3` in UDP mode, using small packets to emulate control traffic:

```bash
iperf3 -s
iperf3 -c 10.46.0.1 -B 10.46.0.2 -u -b 2M -l 256 -t 60
```

- Test under load. Start background eMBB traffic and verify that URLLC latency and loss stay within the NEST profile. This is the real isolation test.
- Test failure modes: link loss to the core, UPF restart, gNB handover storms, and TDD synchronization loss.

**Common Pitfalls**

- Assuming URLLC works with a default public-network TDD pattern and no configured grant.
- Over-slicing, which fragments radio resources.
- Neglecting synchronization design and holdover for indoor sites.
- Ignoring device support: confirm band support (n77/n78/n48/n79), module certification, and RedCap availability before committing to a design.
- Treating the UPF-to-N6 boundary as trusted. Segment it and monitor it.
- Skipping lifecycle planning for SIM management, upgrades with maintenance windows, backups, and core high availability.

### Standards and References

| Reference | Subject |
| --- | --- |
| 3GPP TS 23.501, TS 23.502, TS 23.503 | 5G system architecture, procedures, policy and charging framework |
| 3GPP TS 22.104, TS 22.261 | Service requirements for cyber-physical control and the 5G system |
| 3GPP TS 33.501 | 5G security architecture |
| 3GPP TS 38.300, TS 38.306, TS 38.913 | NR overall description, UE radio access capabilities, scenarios and requirements |
| 3GPP TS 28.530, TS 28.531, TS 28.541, TS 28.312 | Slice management concepts, provisioning, network resource model, intent-driven management |
| 3GPP TR 38.901 | Channel model, including Indoor Factory scenarios |
| GSMA NG.116 | Generic Network Slice Template |
| IEEE 802.1Qbv, 802.1AS, 802.1Qcc | TSN scheduled traffic, time synchronization, stream configuration |
| IEC 62443 | Industrial automation and control system security |
| 5G-ACIA white papers | Industrial 5G requirements and NPN deployment guidance |

**Conclusion**

Private 5G gives industrial CPS a managed, scheduled wireless network with native mobility, and network slicing lets one infrastructure serve very different traffic classes with different guarantees. Meeting industrial requirements depends on end-to-end design: spectrum and radio planning, TDD configuration, synchronization, slice-aware RAN and user-plane isolation, careful OT integration, and measurement-based validation. Both the specifications and the products keep evolving, so verify feature support and regulatory conditions for each deployment.

**Related Topics**

- Time-Sensitive Networking (TSN) integration with 5G (DS-TT, NW-TT, CNC)
- 5G time synchronization and PTP profiles
- URLLC radio mechanisms (configured grant, mini-slots, preemption, PDCP duplication)
- RedCap and IoT device selection for industrial endpoints
- O-RAN architecture and RIC-based slice assurance (xApps and rApps)
- Multi-access edge computing and UPF placement
- IEC 62443 zone and conduit design for IT/OT segmentation
- Intent-based slice orchestration and closed-loop automation
- Spectrum licensing, coexistence, and TDD synchronization planning
- 5G positioning for indoor asset tracking