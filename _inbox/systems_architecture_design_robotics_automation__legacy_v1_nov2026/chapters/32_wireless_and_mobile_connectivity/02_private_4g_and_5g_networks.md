## Private 4G and 5G Networks


### Scope and Definitions

A **private cellular network** (also called a non-public network, NPN, in 3GPP terminology) is a 4G LTE or 5G system deployed for the exclusive use of one organization, typically on a factory floor, in a warehouse, port, mine, or campus. It offers licensed or locally licensed spectrum, SIM-based authentication, and scheduled radio access, which together give more predictable behavior than contention-based Wi-Fi for mobile robots, AGV/AMR fleets, remote-controlled machines, and wireless sensors.

| Term | Meaning |
| --- | --- |
| **UE** | User Equipment, any cellular device (a robot's modem, a gateway, a handheld) |
| **RAN** | Radio Access Network: the base stations and radio units |
| **eNB / gNB** | LTE base station and 5G NR base station |
| **EPC / 5GC** | Evolved Packet Core (4G) and 5G Core |
| **CU / DU / RU** | Centralized Unit, Distributed Unit, and Radio Unit, the split of a 5G gNB |
| **NPN** | Non-Public Network, a 3GPP term covering standalone and public-network-integrated variants |
| **SNPN / PNI-NPN** | Standalone NPN (own PLMN/NID, fully separate) and Public Network Integrated NPN (uses a public operator's infrastructure with isolation) |
| **PLMN** | Public Land Mobile Network identifier (MCC + MNC) |
| **UPF** | User Plane Function, the 5G data-plane anchor |
| **SIM / eSIM** | Subscriber identity credential holding the permanent identity and keys |
| **TDD** | Time Division Duplex, uplink and downlink sharing one frequency in time slots |
| **URLLC / eMBB / mMTC** | 5G service categories: ultra-reliable low-latency, enhanced mobile broadband, massive machine-type communication |
| **QoS Flow / 5QI** | The 5G unit of QoS differentiation and its standardized QoS identifier |
| **Network slice** | A logically isolated end-to-end network with its own resources and policy, identified by S-NSSAI |

**Key Points**

- A private network is **a full mobile network**, with RAN, core, subscriber management, and operations, owned or contracted by the enterprise. Its value is control over coverage, capacity, security, and QoS.
- Cellular is **scheduled**, not contention-based. The base station assigns radio resources, which allows predictable latency and graceful behavior under load, and supports seamless mobility (handover) without client-side roaming decisions.
- Cellular does not remove all limits. Uplink capacity in TDD, device ecosystem maturity, and integration cost are real constraints. Safety functions still require certified, dedicated channels.

### Why Cellular for Industrial Mobility

| Aspect | Cellular (private LTE/5G) | Wi-Fi (typical industrial) |
| --- | --- | --- |
| **Medium access** | Scheduled by the base station | Contention (CSMA/CA) with backoff |
| **Mobility** | Network-controlled handover, designed for vehicles | Client-driven roaming, behavior varies by NIC |
| **Spectrum** | Licensed or locally licensed, planned interference | Unlicensed, shared with all other users |
| **Coverage per node** | Larger cells, fewer sites outdoors and in large halls | Smaller cells, more APs |
| **Authentication** | SIM-based (USIM, 5G-AKA, EAP) by design | WPA2/WPA3, certificates or PSK |
| **QoS** | Per-flow guaranteed or prioritized bearers, slices | EDCA categories, best effort in practice |
| **Device ecosystem** | Narrower, certified modules, higher unit cost | Very broad, low-cost |
| **Deployment effort** | Higher (spectrum, core, SIM management) | Lower |

Cellular is not automatically better. Dense indoor deployments with modest requirements are often well served by Wi-Fi 6/6E. Private 5G tends to win for outdoor or large-area mobility, many mobile devices needing consistent latency, long-range coverage, or strict spectrum protection.

### Evolution: LTE to 5G

| Release | Approx. timing | Notable capabilities for private networks |
| --- | --- | --- |
| **Rel-8/9** | 2008–2010 | LTE and EPC foundation |
| **Rel-13** | 2016 | LTE-M and NB-IoT for low-power IoT |
| **Rel-15** | 2018 | First 5G NR specification, 5GC, Non-Standalone and Standalone modes, network slicing basics |
| **Rel-16** | 2020 | URLLC enhancements, 5G Industrial IoT, TSN integration, NPN (SNPN and PNI-NPN), 5G positioning, unlicensed NR-U |
| **Rel-17** | 2022 | RedCap (reduced-capability devices), enhanced NPN, further URLLC and positioning improvements |
| **Rel-18 (5G-Advanced)** | 2024 | Further industrial and mobility enhancements, ambient IoT groundwork [Unverified: feature availability in commercial products lags the specification] |

Private LTE remains widely deployed because the ecosystem is mature and many industrial devices still use it. 5G brings lower air-interface latency, flexible numerology, slicing, and TSN integration, but commercial support for specific Release-16 and 17 features varies by vendor [Unverified: verify each feature against the product release notes].

### Architecture

A private 5G system consists of three planes of functionality: the radio access network, the core, and the management/orchestration layer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" role="img" aria-labelledby="pa1">
<title id="pa1">Private 5G Standalone Architecture (svg_diagram)</title>
<rect x="1" y="1" width="898" height="358" fill="#ffffff" stroke="#999999" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Private 5G Standalone Architecture (svg_diagram)</text>
<rect x="20" y="50" width="170" height="270" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="105" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Devices</text>
<rect x="35" y="95" width="140" height="44" rx="5" fill="#ffffff" stroke="#2b6cb0" />
<text x="105" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">AMR with 5G modem</text>
<rect x="35" y="155" width="140" height="44" rx="5" fill="#ffffff" stroke="#2b6cb0" />
<text x="105" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">5G industrial gateway</text>
<rect x="35" y="215" width="140" height="44" rx="5" fill="#ffffff" stroke="#2b6cb0" />
<text x="105" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Sensors via RedCap</text>
<rect x="250" y="50" width="190" height="270" rx="8" fill="#eaf7ea" stroke="#2f855a" />
<text x="345" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">RAN</text>
<rect x="265" y="95" width="160" height="44" rx="5" fill="#ffffff" stroke="#2f855a" />
<text x="345" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Radio Units (RU)</text>
<rect x="265" y="155" width="160" height="44" rx="5" fill="#ffffff" stroke="#2f855a" />
<text x="345" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Distributed Unit (DU)</text>
<rect x="265" y="215" width="160" height="44" rx="5" fill="#ffffff" stroke="#2f855a" />
<text x="345" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Centralized Unit (CU)</text>
<rect x="500" y="50" width="190" height="270" rx="8" fill="#fff5c2" stroke="#b7791f" />
<text x="595" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">5G Core (on-premises)</text>
<rect x="515" y="95" width="160" height="44" rx="5" fill="#ffffff" stroke="#b7791f" />
<text x="595" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">AMF / SMF (control)</text>
<rect x="515" y="155" width="160" height="44" rx="5" fill="#ffffff" stroke="#b7791f" />
<text x="595" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">UPF (user plane)</text>
<rect x="515" y="215" width="160" height="44" rx="5" fill="#ffffff" stroke="#b7791f" />
<text x="595" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">UDM / AUSF (subscribers)</text>
<rect x="750" y="50" width="130" height="270" rx="8" fill="#fdf1e3" stroke="#c05621" />
<text x="815" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Enterprise</text>
<rect x="760" y="95" width="110" height="44" rx="5" fill="#ffffff" stroke="#c05621" />
<text x="815" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Edge compute</text>
<rect x="760" y="155" width="110" height="44" rx="5" fill="#ffffff" stroke="#c05621" />
<text x="815" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Fleet manager</text>
<rect x="760" y="215" width="110" height="44" rx="5" fill="#ffffff" stroke="#c05621" />
<text x="815" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Plant network</text>
<line x1="190" y1="185" x2="250" y2="185" stroke="#333333" stroke-width="2" />
<line x1="440" y1="185" x2="500" y2="185" stroke="#333333" stroke-width="2" />
<line x1="690" y1="185" x2="750" y2="185" stroke="#333333" stroke-width="2" />
<text x="220" y="178" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Uu</text>
<text x="470" y="178" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">N2 / N3</text>
<text x="720" y="178" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">N6</text>
<text x="450" y="344" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444444">Local UPF keeps user data on site. Control plane may be on site or hosted.</text>
</svg>

#### Radio Access Network

- **Radio Unit (RU):** antennas and RF front end. Indoor small cells combine RU and DU in one box. Outdoor sites use macro or mid-power radios.
- **Distributed Unit (DU):** real-time scheduling, MAC, and high-PHY. Latency-sensitive, so it sits close to the RU (the fronthaul has strict latency and jitter limits).
- **Centralized Unit (CU):** PDCP and RRC, the less time-critical radio protocol layers. Can be co-located with the DU on a small site.
- **Open RAN (O-RAN):** specifications for open interfaces between the RU, DU, and CU (for example, the O-RAN 7.2x split fronthaul), which enable multi-vendor RANs. Interoperability maturity varies [Unverified: verify integration claims in a lab before committing].

#### 5G Core

The 5G Core is a service-based architecture of network functions that communicate over HTTP/2 APIs:

| Function | Role |
| --- | --- |
| **AMF** | Access and Mobility Management: registration, connection, mobility, N2 signaling |
| **SMF** | Session Management: PDU session setup, UE IP allocation, UPF selection |
| **UPF** | User Plane Function: packet routing, QoS enforcement, traffic steering, local breakout |
| **UDM / UDR** | Subscriber data and authentication credential storage |
| **AUSF** | Authentication Server Function: runs 5G-AKA or EAP-AKA' |
| **PCF** | Policy Control Function: QoS and slice policy |
| **NSSF** | Network Slice Selection Function |
| **NRF** | Network Repository Function: service registration and discovery |

For latency and data sovereignty, an enterprise typically places at least the **UPF** on site, so that production data never leaves the plant. The control plane (AMF, SMF, UDM) can be on site, in a private data center, or hosted by a vendor or operator, depending on resilience and operational preferences.

#### LTE Equivalents

In private LTE, the eNB connects to an EPC consisting of the MME (mobility), SGW and PGW (user plane gateways), and HSS (subscribers). Many private LTE deployments use a compact, co-located "all-in-one" core.

### Deployment Models

| Model | Description | Control | Typical fit |
| --- | --- | --- | --- |
| **Standalone, enterprise-owned** (SNPN) | Own RAN, own core, own spectrum or local license | Highest | Large sites, data sovereignty, custom operation |
| **Operator-managed on-premises** | Operator or integrator deploys and runs dedicated RAN and core at the customer site | High, shared operations | Enterprises that want performance without operating a network |
| **Network slice of a public network** (PNI-NPN, slice-based) | Dedicated slice on the operator's macro network, optionally with local breakout | Lower | Wide-area use, small footprints, moderate isolation needs |
| **Hybrid** | Private RAN with on-site UPF, control plane hosted by the operator | Medium | Balance of local data and managed operations |
| **Neutral host / shared** | Third party operates a network used by multiple tenants | Varies | Ports, campuses, shared industrial parks |

**Key Points**

- A slice on a public network offers *logical* isolation, while a private standalone network offers *physical* and operational isolation. Choose by what the risk analysis requires.
- Ownership and operations responsibility (who patches, monitors, and responds to incidents) is as important a decision as the technology.

### Non-Public Network Modes in 3GPP

| Mode | Identity | Isolation | Notes |
| --- | --- | --- | --- |
| **SNPN** | PLMN ID plus Network Identifier (NID), self-contained | Complete, no dependency on a public network | Device must support SNPN selection and credentials onboarding [Unverified: device support is still uneven] |
| **PNI-NPN (CAG-based)** | Public PLMN, access restricted with a Closed Access Group | Logical, shares public RAN and core resources | Uses CAG IDs and slice policies to restrict access |
| **PNI-NPN (slice-based)** | Public PLMN, dedicated S-NSSAI | Logical | Operator allocates dedicated slice resources |

In deployments using private LTE or 5G NSA, a locally assigned PLMN ID (for example, the shared test network code MCC 001 / MNC 01) works for labs but is not appropriate for production roaming-capable networks. Production networks require proper identifiers allocated per national rules [Unverified: allocation procedures vary by country].

### Spectrum

Spectrum determines capacity, range, and legal operation.

| Option | Examples | Characteristics |
| --- | --- | --- |
| **Local or enterprise licenses** | Germany: 3.7–3.8 GHz (n78 subset), Japan: local 5G in 4.6–4.9 GHz and 28 GHz, UK: shared access licenses, France and others with local schemes [Unverified: bands, fees, and terms change, check the national regulator] | Exclusive local use, planned interference |
| **Shared / tiered access** | US CBRS (3.55–3.70 GHz, band 48 for LTE, n48 for NR) under a Spectrum Access System | Moderate-cost, tiered priority (Incumbent, Priority Access, General Authorized Access) |
| **Operator spectrum** | Leased by an operator, used for slices or operator-managed private networks | Operator performance, operator terms |
| **Unlicensed** | 2.4 / 5 / 6 GHz with NR-U, MulteFire [Unverified: ecosystem is limited] | Contention-based, rules similar to Wi-Fi |

#### Band Characteristics

Lower frequencies propagate farther and penetrate better, while higher frequencies offer more bandwidth.

| Range | Example bands | Typical bandwidth | Coverage | Industrial use |
| --- | --- | --- | --- | --- |
| **Low-band** | n28 (700 MHz), n8 (900 MHz) | 5–20 MHz | Largest | Wide-area outdoor, deep indoor, sensors |
| **Mid-band** | n78 / n77 (3.3–4.2 GHz), n48 (CBRS), n40 (2.3 GHz) | 20–100 MHz (up to ~100 MHz per carrier in many local licenses) | Medium | Main private-network band |
| **mmWave** | n257 / n258 / n260 / n261 (24–40 GHz) | 100–400+ MHz | Short, line-of-sight | High-capacity hot spots |

#### Duplexing and the TDD Frame

Mid-band private networks usually use TDD, so one carrier is divided between downlink (DL) and uplink (UL) slots. A DL-heavy pattern suits consumer traffic, but industrial robots often generate **uplink-heavy** traffic (cameras, lidar, telemetry). Configure the TDD pattern deliberately.

A common 5G NR pattern uses a 10 ms frame with 30 kHz subcarrier spacing (0.5 ms slots). The 7:2 pattern DDDDDDDSUU gives about 70 percent downlink and 20 percent uplink (the S special slot is partly both), while a 2:1 style or custom pattern shifts capacity to the uplink [Unverified: the available patterns depend on the vendor and the regulator's synchronization rules].

All TDD networks sharing a band with adjacent operators must be **synchronized** and use compatible frame structures to prevent cross-link interference. This is a regulatory and planning constraint, not just a configuration choice.

### Radio Fundamentals

#### Numerology and Slot Duration

5G NR uses scalable subcarrier spacing (SCS):

$$\Delta f = 15 \cdot 2^{\mu}\ \text{kHz}, \qquad T_{\text{slot}} = \frac{1}{2^{\mu}}\ \text{ms}$$

| $\mu$ | SCS | Slot duration | Typical use |
| --- | --- | --- | --- |
| 0 | 15 kHz | 1 ms | Low-band, wide coverage |
| 1 | 30 kHz | 0.5 ms | Mid-band (most private deployments) |
| 2 | 60 kHz | 0.25 ms | Mid-band and mmWave, URLLC |
| 3 | 120 kHz | 0.125 ms | mmWave |

Shorter slots reduce scheduling latency. Mini-slots (as short as 2 symbols) allow transmissions to start before the end of a slot, which helps URLLC traffic.

#### Peak Throughput Estimate

A first-order estimate of the maximum NR data rate on one carrier (from 3GPP TS 38.306 style calculation) is:

$$R \approx 10^{-6}\cdot \nu \cdot Q_m \cdot f \cdot R_{\max} \cdot \frac{N_{PRB}\cdot 12}{T_s^{\mu}}\cdot\left(1-OH\right)$$

where $\nu$ is the number of MIMO layers, $Q_m$ the modulation order, $f$ a scaling factor (about 1), $R_{\max} = 948/1024$, $N_{PRB}$ the number of resource blocks, $T_s^{\mu} = 10^{-3}/(14\cdot 2^{\mu})$ the average OFDM symbol duration, and $OH$ the overhead.

**Example**

A 100 MHz carrier at 30 kHz SCS has $N_{PRB} = 273$. With 4 layers, 256-QAM ($Q_m = 8$), $\mu = 1$ (so $T_s \approx 35.7\ \mu s$), and $OH = 0.14$ (a typical FR1 downlink figure):

$$R \approx 10^{-6}\cdot 4 \cdot 8 \cdot 1 \cdot 0.926 \cdot \frac{273\cdot 12}{35.7\times10^{-6}} \cdot 0.86 \approx 2.3\ \text{Gbps}$$

This is a theoretical peak at full downlink time for one carrier. In practice, with TDD slot sharing (for example, 70 percent downlink time), limited layers on typical devices, and non-ideal SNR, realized downlink throughput is a fraction of that, and uplink with 1 or 2 layers is much lower. Plan with measured, not peak, figures.

#### Capacity Planning

Required aggregate uplink capacity for a fleet:

$$C_{UL} \ge \frac{\sum_{i=1}^{N} R_i}{\eta_{UL}}$$

where $R_i$ is device $i$'s uplink load and $\eta_{UL} \in (0,1)$ is the planning utilization.

**Example**

40 AMRs each upload 8 Mbps (compressed camera plus telemetry) and the cell should stay below 60 percent utilization:

$$\text{required UL capacity} = \frac{40\times 8}{0.6} \approx 533\ \text{Mbps}$$

A single 100 MHz TDD carrier with a standard downlink-heavy pattern may realize only on the order of 100 to 200 Mbps of uplink in practice [Inference: depends on pattern, SNR, UE layers, and vendor implementation]. This fleet would need an uplink-oriented TDD pattern, multiple cells, additional spectrum, or less data per robot (on-robot processing, event-triggered upload).

#### Link Budget and Coverage

The cell edge is set by maximum allowed path loss:

$$PL_{\max} = P_{\text{tx,EIRP}} - S_{\text{min}} + G_{\text{rx}} - M$$

where $S_{\min}$ is the receiver sensitivity at the target data rate and $M$ the fade margin. For the uplink, the limiting factor is typically the UE: a power class 3 device is limited to 23 dBm (about 200 mW), so the uplink usually limits coverage rather than the downlink. Receiver sensitivity follows from the thermal noise floor:

$$S_{\min} = -174 + 10\log_{10}(B_{Hz}) + NF + SNR_{\text{req}}$$

For a 20 MHz allocation with NF = 3 dB (base station) and a required SNR of 5 dB: $-174 + 73 + 3 + 5 = -93$ dBm.

Indoor industrial path loss is higher than free space, and a log-distance model with exponent $n$ of 2.5 to 4 is often used [Inference: calibrate with measurements]. Because the cells are larger than Wi-Fi cells, fewer radios cover a site, but metallic clutter still causes shadowing and multipath. Indoor small cells or distributed antenna systems are common in dense manufacturing halls.

### Latency and Reliability

#### Latency Components

$$L_{\text{e2e}} = L_{\text{device}} + L_{\text{air}} + L_{\text{RAN}} + L_{\text{transport}} + L_{\text{UPF}} + L_{\text{app}}$$

- **Air interface** delay includes scheduling request, grant, transmission, and HARQ retransmission time. In a TDD system the wait for the next uplink slot adds delay that depends on the frame pattern.
- **Configured grants** (grant-free or semi-persistent uplink scheduling) skip the scheduling request and grant exchange for periodic traffic, reducing uplink latency.
- **Transport and UPF** components shrink when the user plane is on site.

Typical achievable one-way user-plane latency in a well-configured private 5G SA network is in the range of a few to roughly ten milliseconds, with URLLC-optimized configurations targeting lower values [Unverified: vendor and configuration dependent, measure on the target equipment]. Private LTE is typically higher (tens of milliseconds).

#### Reliability Mechanisms

- **HARQ** (hybrid automatic repeat request): fast physical-layer retransmission with soft combining.
- **RLC and PDCP** retransmission and reordering.
- **Robust MCS and low-rate coding** for URLLC traffic, trading throughput for reliability.
- **PDCP duplication** over two carriers or two cells, improving reliability by sending the same packet over independent paths.
- **Redundant paths** at the transport or application level (for example, a PRP-like pattern across two independent networks) for the highest availability [Inference].

If each independent transmission path fails with probability $p$ and failures are independent, duplication over $k$ paths gives:

$$P_{\text{fail}} = p^{k}$$

For example, $p = 10^{-3}$ over two independent paths yields $10^{-6}$. Real failures are correlated (shared interference, shared core), so the result is an optimistic bound.

#### Deterministic Networking Integration

Release 16 specifies the 5G system as a **logical TSN bridge**. A TSN Translator at the edge of the 5G system lets it appear as a bridge in a Time-Sensitive Networking domain, with 5G time synchronization distributed to devices (via the 5G clock and gPTP translation) and scheduled traffic mapped onto QoS flows [Unverified: full TSN-over-5G features in commercial products remain limited, validate each capability].

**Key Points**

- Treat "ultra-reliable low-latency" as a **configuration and engineering outcome** requiring dedicated spectrum, an on-site UPF, uplink-aware TDD design, and tested devices, not as a default property of 5G.
- Quote latency as a distribution (p50, p99, p99.99), with the exact traffic pattern and device.

### Quality of Service and Network Slicing

5G QoS is organized as **QoS Flows** within a **PDU session**. Each flow carries a 5QI identifying standardized characteristics.

| 5QI example | Resource type | Typical packet delay budget | Typical use |
| --- | --- | --- | --- |
| 1 | Guaranteed bit rate (GBR) | 100 ms | Conversational voice |
| 2 | GBR | 150 ms | Conversational video |
| 9 | Non-GBR | 300 ms | Default best effort |
| 80 | Non-GBR | 10 ms | Low-latency eMBB, augmented reality |
| 82 | Delay-critical GBR | 10 ms | Discrete automation |
| 83 | Delay-critical GBR | 10 ms | Discrete automation, V2X |
| 84 | Delay-critical GBR | 30 ms | Intelligent transport systems |
| 85 | Delay-critical GBR | 5 ms | Electricity distribution |

The 5QI delay budgets above are standard defaults from 3GPP TS 23.501 and actual user-plane delay depends on implementation [Unverified: confirm values for the specification release in use].

A **network slice** bundles an S-NSSAI (slice type plus an optional differentiator) with resource isolation and policy. A robot-control slice with guaranteed uplink resources and a bulk-data slice for video and software updates can share one radio network without the bulk traffic harming control traffic. Slicing in the RAN requires scheduler support for resource partitioning, whose maturity differs between vendors [Unverified].

### Authentication, Security, and Identity

Cellular security is built around the **SIM credential** and mutual authentication.

- **5G-AKA** (or EAP-AKA') authenticates the device and the network to each other and derives encryption and integrity keys.
- The permanent identifier (SUPI) is never sent in clear text. The UE sends a **SUCI**, an identifier encrypted with the home network's public key.
- User plane and control plane can be integrity-protected and encrypted between the UE and the gNB (NEA/NIA algorithms).
- **Subscriber management** is the enterprise's responsibility in a private network: SIM or eSIM provisioning, key storage (the Ki, or its 5G equivalent, in the UDM/UDR or an HSM-backed system), and lifecycle (loss, revocation, rotation).
- **Secondary authentication** (EAP-TLS via the SMF to an external AAA server) can bind a PDU session to enterprise identity beyond the SIM [Unverified: supported by 5GC products with varying completeness].

Defense in depth for a private cellular network:

1. Physically protect the RAN and core (base stations are unattended radios on walls).
2. Segment management, user, and signaling traffic. Do not expose the N2/N3/S1 interfaces or O&M ports to the plant network.
3. Terminate the user plane in an enterprise **DMZ** with firewalling between the UPF (N6) and the OT network (an IEC 62443 conduit between zones).
4. Use IPsec for backhaul and transport where the transport network is not trusted.
5. Keep core and RAN software patched under a defined vulnerability process, since the core is a large attack surface.
6. Monitor signaling for anomalies and rogue base stations.

**Safety note:** the private network can carry data for non-safety control and supervision. A safety function (a wireless e-stop, for example) requires a certified safety protocol with a black-channel design, running with its own monitored timeout, regardless of the cellular QoS.

### Mobility and Handover

Handover is **network-controlled**. The UE measures neighboring cells and reports them, and the network decides and executes the move.

- **Measurement events** (for example, A3: a neighbor becomes better than the serving cell by an offset) trigger a report. A hysteresis and a time-to-trigger parameter prevent ping-pong.
- **Make-before-break** style handover options in 5G (such as Dual Active Protocol Stack handover, DAPS) allow near-zero interruption by keeping the source link active until the target is established [Unverified: availability varies by RAN and UE].
- Handover interruption time is typically tens of milliseconds, much less than a full Wi-Fi re-association without fast roaming, and without client-side algorithm differences [Unverified: measure on the target hardware].
- Because the core anchors the UE's IP address at the UPF, **handover between cells does not change the IP address**. Layer 3 mobility is solved by architecture, unlike Wi-Fi where a subnet change can break sessions.

```mermaid
sequenceDiagram
    participant U as Robot UE
    participant S as Source gNB
    participant T as Target gNB
    participant A as AMF
    participant P as UPF
    U->>S: Measurement Report (neighbor stronger than serving)
    S->>T: Handover Request (Xn interface)
    T-->>S: Handover Request Acknowledge
    S->>U: RRC Reconfiguration (handover command)
    S->>T: SN Status Transfer, buffered data forwarded
    U->>T: Random access, RRC Reconfiguration Complete
    T->>A: Path Switch Request
    A->>P: Update downlink path to Target gNB
    P-->>T: Data now flows via Target gNB
    T->>S: UE Context Release
    Note over U,P: UE keeps its IP address and PDU session throughout
```

### Edge Computing and Data Path

A key reason to deploy a private 5G network is to shorten and control the data path. The **UPF** is placed in the plant, with **Multi-access Edge Computing (MEC)** servers on its N6 side hosting latency-sensitive applications (fleet orchestration, perception offload, digital twins).

$$L_{\text{e2e}} \approx L_{\text{air}} + L_{\text{backhaul}} + L_{\text{UPF}} + L_{\text{edge}}$$

Moving the UPF and application from a distant public cloud to the plant removes tens of milliseconds of transport latency and keeps data on premises.

```mermaid
flowchart LR
    subgraph SITE["Plant site"]
        R["Robot with 5G modem"] --> RU["Radio Unit"]
        RU --> DU["DU and CU"]
        DU --> UPF["On-site UPF"]
        UPF --> MEC["Edge compute: fleet manager, perception"]
        UPF --> FW["Firewall and DMZ"]
        FW --> OT["OT network"]
    end
    subgraph HOSTED["Hosted or private data center"]
        CP["Core control plane: AMF, SMF, UDM"]
        OAM["Management and orchestration"]
    end
    DU -. N2 signaling .-> CP
    UPF -. N4 .-> CP
    OAM -.-> DU
    OAM -.-> UPF
    FW --> CLOUD["Enterprise cloud"]
```

### Device and Application Integration

#### Device Types

| Device | Notes |
| --- | --- |
| **5G modules** (M.2, PCIe, USB) | Embedded in robots. Verify band support (for example n78, n48), SA support, and RedCap or URLLC features against the target network |
| **Industrial gateways / CPE** | Ethernet-to-cellular bridge for PLCs, cameras, and legacy equipment, often with TSN or VLAN pass-through |
| **RedCap devices** (Rel-17) | Reduced bandwidth and antennas, lower cost and power for sensors, wearables, and cameras |
| **LTE-M / NB-IoT** | Low-power, low-rate telemetry |

Certification matters. Modules and gateways need **device conformance** and often **carrier or regional certification** (PTCRB, GCF, regulatory type approval) and must support the **private network's bands and SA/NSA mode**. A device may be certified for public networks yet lack support for a local-license band or the SNPN mode. Confirm this before procurement.

#### IP and Layer 2 Integration

The 5G system offers PDU session types: **IPv4, IPv6, IPv4v6, Ethernet, and Unstructured**. The Ethernet PDU type lets 5G carry layer 2 frames, which supports legacy industrial protocols and TSN integration [Unverified: product support varies]. A common pattern is a **5G gateway** that bridges the robot's wired Ethernet into a PDU session, with the UPF connecting to the plant network over a routed or bridged N6.

#### Middleware Considerations (ROS 2 / DDS)

ROS 2 commonly uses DDS (Data Distribution Service), a data-centric publish/subscribe middleware whose participants discover each other by multicast by default. Cellular networks generally do not forward multicast between UEs, and the radio link is a unicast resource scheduled by the base station. Mitigations include:

- Unicast discovery through a **Discovery Server** or static peer lists.
- A routed fabric such as Zenoh, which handles WAN-style connectivity.
- Placing the DDS Discovery Server or router on the edge compute node behind the UPF.

```bash
# Verify the cellular data session and addressing on a Linux gateway (ModemManager)
mmcli -L
mmcli -m 0
mmcli -b 0                           # bearer: IP, APN/DNN, MTU

# Check path MTU and latency toward the edge server (cellular MTU is often below 1500)
ip link show wwan0
ping -c 20 -M do -s 1372 <edge-server-ip>
```

Cellular links often have an MTU below 1500, so large UDP messages fragment sooner than on Ethernet. Set the MTU and the middleware's maximum message size consistently, or use a transport with its own fragmentation. Command names and device paths vary by modem and distribution [Unverified].

### Operations, Lifecycle, and Cost

A private network is an operated service and its lifecycle costs often exceed the hardware.

| Area | Activities |
| --- | --- |
| **Planning** | Spectrum acquisition, RF design, site survey, capacity and latency modeling |
| **Deployment** | Radio installation, fronthaul and backhaul, core installation, time synchronization (GNSS or PTP), integration with the plant network |
| **Commissioning** | Acceptance testing: coverage, throughput, latency, handover, failover |
| **Subscriber management** | SIM ordering and provisioning, QoS profiles per device group, revocation |
| **Monitoring** | RAN and core KPIs, alarms, logs, device-level metrics, integration with plant observability |
| **Maintenance** | Software patching, hardware lifecycle, spare parts, vendor support contracts |
| **Resilience** | Redundant core, redundant transport, graceful degradation |

**Time synchronization.** TDD networks require precise phase and frequency alignment (microsecond-level phase accuracy between neighboring cells is typical). Use GNSS or PTP with a holdover capability. Loss of synchronization can shut down radios, so plan for GNSS outage (antenna siting indoors is a common failure source).

**Resilience metrics.** Availability for a series chain is the product of the component availabilities:

$$A_{\text{sys}} = \prod_{i} A_i$$

For example, a RAN (0.9995), a transport link (0.999), and a core (0.9995) in series give $0.9995 \times 0.999 \times 0.9995 \approx 0.998$, which is about 17.5 hours of downtime per year. Redundant (parallel) elements improve this: two independent cores of availability 0.9995 give $1-(1-0.9995)^2 \approx 0.99999975$ for that block, provided failover works and failures are independent.

**Cost drivers.** Capital costs include radios, core software and licenses, spectrum, edge hardware, and installation. Operating costs include support contracts, SIM management, power, and staffing or a managed-service fee. A coverage-driven comparison against Wi-Fi should count access-point count, cabling, controller licenses, and roaming-related operational effort as well [Inference: the break-even point depends strongly on site area, device count, and requirements].

### Validation and Testing

1. **RF survey and coverage validation** with a scanner and a representative UE at robot height along real routes: RSRP, SINR, and the serving cell.
2. **Throughput and latency testing** per direction and per slice, using test servers on the edge. Report percentiles, not just averages.
3. **Mobility testing:** drive the robot through every cell boundary repeatedly, measure interruption time, failures, and ping-pong.
4. **Load testing** with the expected number of devices and the real traffic mix.
5. **Failure testing:** radio failure, backhaul loss, core restart, and GNSS loss. Confirm the robot's safe behavior.
6. **Security testing:** penetration tests of the core, management plane, and N6 DMZ.

```bash
# Latency distribution of a periodic stream (iperf3 with a fixed rate; UDP, 1 ms-class interval)
iperf3 -c <edge-server-ip> -u -b 2M -l 200 -t 600 --get-server-output

# Basic percentile extraction from a ping log
ping -c 5000 -i 0.01 <edge-server-ip> > ping.log
awk -F'time=' '/time=/{split($2,a," "); print a[1]}' ping.log | sort -n | \
  awk '{v[NR]=$1} END{printf "p50=%.2f p99=%.2f p99.9=%.2f ms\n", v[int(NR*0.5)], v[int(NR*0.99)], v[int(NR*0.999)]}'
```

The `ping -i 0.01` interval below 0.2 seconds typically requires root privileges. Tool flags and permissions vary by operating system [Unverified].

Application-level measurements (a timestamped message stream between robot software and the edge server, with synchronized clocks) give the figure that matters. Network-layer ping measures ICMP, which may take a different path or priority than the application's traffic.

#### Application Resilience

As with any wireless link, the robot must remain safe and useful when the link degrades:

- **Local autonomy** for navigation and obstacle avoidance.
- **Watchdogs** whose timeout exceeds the measured p99 handover and interruption time.
- **Message lifespans and small queue depths** so stale commands are never replayed.
- **Store-and-forward** for telemetry, with backoff and jitter on reconnection.

$$T_{\text{watchdog}} \ge T_{\text{interrupt},\,p99} + T_{\text{margin}}$$

### Private 5G vs. Private LTE vs. Wi-Fi: Selection Guide

```mermaid
flowchart TD
    A["Define requirements: latency, uplink, device count, area, mobility"] --> B{"Outdoor or very large area, or high mobility?"}
    B -- Yes --> C{"Need URLLC, slicing, or TSN integration?"}
    B -- No --> D{"Dense indoor with relaxed latency tail?"}
    C -- Yes --> E["Private 5G standalone with on-site UPF"]
    C -- No --> F{"Device ecosystem favors LTE?"}
    F -- Yes --> G["Private LTE"]
    F -- No --> E
    D -- Yes --> H["Wi-Fi 6/6E with fast roaming"]
    D -- No --> I{"Spectrum and operations skills available?"}
    I -- Yes --> E
    I -- No --> J["Operator-managed private network or slice"]
```

| Criterion | Private 5G | Private LTE | Wi-Fi 6/6E/7 |
| --- | --- | --- | --- |
| Tail latency control | Best (scheduled, URLLC options) | Good | Variable (contention) |
| Mobility and handover | Network-controlled, seamless | Network-controlled | Client-driven, needs FT tuning |
| Device availability and cost | Growing, higher cost | Mature, moderate | Broad, lowest |
| Spectrum | Licensed or shared | Licensed or shared | Unlicensed |
| Deployment complexity | High | Medium to high | Low to medium |
| TSN and deterministic integration | Specified (Rel-16), maturing | Limited | Limited |
| Best fit | Large sites, many mobile robots, strict QoS, data sovereignty | Existing LTE devices, stable requirements | Indoor, cost-sensitive, standard devices |

These are general tendencies and the best choice depends on measured requirements and constraints. Many plants combine technologies: Wi-Fi for general connectivity, private 5G for critical mobile flows, and wired links for fixed machinery.

### Common Pitfalls

- **Assuming 5G equals low latency by default:** latency depends on SA mode, on-site UPF, TDD pattern, scheduling configuration, and the device.
- **Ignoring uplink:** the default downlink-heavy TDD pattern starves camera and lidar uploads from robots. Plan uplink capacity explicitly.
- **Buying devices without checking bands, SA, and SNPN support:** a module that works on a public network may not attach to a private one.
- **Under-planning time synchronization:** GNSS holdover and PTP design are frequent causes of radio shutdowns.
- **Flat network integration:** connecting the UPF directly into the OT network without a DMZ and segmentation.
- **Multicast-dependent middleware:** DDS discovery that assumes multicast fails over cellular. Use unicast discovery.
- **Neglecting the operations model:** unclear ownership of patching, monitoring, and SIM lifecycle leaves the network fragile.
- **Single points of failure in the core or backhaul:** without redundancy, one failure disconnects the whole fleet.
- **Trusting peak figures:** vendor datasheet throughput and latency are best-case. Validate on the real configuration.
- **Using cellular for safety functions without a certified safety protocol:** the cellular QoS guarantees do not substitute for safety certification.
- **Regulatory surprises:** license terms, power limits, and synchronization rules vary by country and can change.

**Conclusion**

Private 4G and 5G networks give industrial and robotic systems a scheduled, SIM-authenticated, network-managed radio with licensed or controlled spectrum, seamless mobility, and an architecture that can keep data on site. They shine for large areas, high mobility, and demanding QoS, at the price of higher deployment and operational effort and a narrower device ecosystem than Wi-Fi. Success depends on engineering the whole chain: spectrum and TDD configuration, RAN and core placement, on-site UPF and edge compute, device compatibility, security segmentation, time synchronization, and an operations model. Application software must still treat connectivity loss as a normal event, and safety functions must remain on certified channels.

**Next Steps**

- Capture quantified requirements (uplink per device, latency percentiles, device count, area, mobility) and compare Wi-Fi, private LTE, and private 5G against them.
- Verify national spectrum options and licensing, and shortlist modules and gateways that support the target bands and SA/SNPN mode.
- Build a lab or pilot cell with an on-site UPF and edge server, and measure uplink capacity, latency percentiles, and handover interruption on the real robots.
- Define the operating model: ownership, SIM lifecycle, patching, monitoring, and incident response.

**Related Topics**

- Wi-Fi 6/6E/7 and fast roaming for industrial mobility
- Time-Sensitive Networking and 5G logical TSN bridge integration
- Network slicing orchestration and 5QI policy design
- Open RAN interfaces and multi-vendor integration
- Multi-access Edge Computing platforms and workload placement
- SIM, eSIM, and credential lifecycle management
- DDS Discovery Server and Zenoh over cellular links
- IEC 62443 zones and conduits for wireless and cellular access
- 5G positioning and indoor localization for robot navigation
- Satellite and non-terrestrial network backup links for remote sites