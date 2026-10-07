## Private LTE and 5G for Industry


### Overview

A **private cellular network** (also called a private wireless network or non-public network, NPN) is a 3GPP-based LTE or 5G system deployed for the exclusive use of one organization, typically on a plant, port, mine, campus, or warehouse. It uses the same standards as public mobile networks (3GPP Release 8 and later for LTE, Release 15 and later for 5G New Radio) but is owned, operated, or controlled by, or on behalf of, the enterprise.

Industrial users adopt it because it offers:

- **Licensed or managed spectrum** with controlled interference, unlike unlicensed 2.4/5 GHz bands shared with Wi-Fi and Bluetooth
- **Wide-area coverage** with seamless mobility (handover) for moving assets such as AGVs, cranes, and vehicles
- **Deterministic quality of service (QoS)** through QoS flows, scheduling, and, in 5G, URLLC features
- **SIM-based authentication** and per-device identity
- **Data sovereignty**, since traffic can stay on-premises when the core network is local
- **A single converged network** for video, telemetry, voice, and control

Capabilities and availability depend on 3GPP release, vendor implementation, and local spectrum regulation. Verify design-critical parameters against current specifications and vendor documentation.

### Fundamental Concepts

#### Service Categories (5G)

| Category | Full Name | Industrial Examples | Key Targets |
| --- | --- | --- | --- |
| **eMBB** | Enhanced Mobile Broadband | Machine vision, AR/VR maintenance, HD video, digital twins | High throughput |
| **URLLC** | Ultra-Reliable Low-Latency Communication | Motion control, closed-loop control, safety-adjacent signaling | Low latency, very high reliability |
| **mMTC** | Massive Machine-Type Communication | Dense sensor networks, asset tracking | Device density, battery life |
| **RedCap** | Reduced Capability NR (Release 17) | Wearables, industrial sensors, video-surveillance cameras | Lower cost and complexity than full NR |

The 3GPP service requirements for URLLC cite end-to-end latency as low as about 1 ms and reliability around 99.999% for some use cases. [Inference] Field deployments commonly achieve single-digit to tens of milliseconds, depending on configuration, radio conditions, and the application path.

#### Non-Public Network (NPN) Types in 5G

3GPP defines two NPN deployment types:

| Type | Description | Typical Use |
| --- | --- | --- |
| **SNPN** (Stand-alone NPN) | The network operates independently of any public land mobile network (PLMN). It is identified by a PLMN ID plus a Network Identifier (NID) and has its own core. | Fully isolated factory network |
| **PNI-NPN** (Public Network Integrated NPN) | The NPN is delivered with the help of a public network (shared RAN, dedicated slice, or dedicated DNN), optionally using **Closed Access Groups (CAGs)** to restrict which devices may access a cell. | Operator-hosted or hybrid deployments |

### Spectrum Options

Spectrum rules differ by country and change over time. [Unverified] The examples below are illustrative, so confirm the current regime with the national regulator.

| Region | Approach | Indicative Bands |
| --- | --- | --- |
| **United States** | CBRS: three-tier shared access managed by a Spectrum Access System (SAS) with incumbent, Priority Access License (PAL), and General Authorized Access (GAA) tiers | 3.55-3.7 GHz (LTE Band 48 / NR n48) |
| **Germany** | Local industrial licenses | 3.7-3.8 GHz, parts of 24.25-27.5 GHz |
| **Japan** | Local 5G licenses | 4.6-4.9 GHz, 28 GHz range |
| **United Kingdom** | Shared access licenses | Several bands, including 3.8-4.2 GHz and 26 GHz |
| **Other** | Operator-leased spectrum, network slicing, or dedicated licensed blocks | Varies |

#### Path Loss Considerations

Free-space path loss (FSPL), with distance $d$ in km and frequency $f$ in MHz, is:

$$FSPL(dB)=20\log_{10}(d)+20\log_{10}(f)+32.44$$

For $d = 0.2$ km, FSPL is about 86.1 dB at 2.4 GHz, 89.8 dB at 3.7 GHz, and 107.4 dB at 28 GHz. Higher bands deliver more bandwidth but need denser cell placement, and they are more sensitive to blockage. Indoor industrial environments with metal and machinery add shadowing and multipath beyond FSPL.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" role="img">
<title>Private 5G Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="720" height="400" fill="#ffffff" />
<text x="360" y="24" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">Private 5G Reference Architecture (svg_diagram)</text>
<rect x="20" y="60" width="130" height="280" fill="#dbeafe" stroke="#1e3a8a" />
<text x="85" y="82" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle">Devices (UE)</text>
<text x="85" y="120" font-family="sans-serif" font-size="12" text-anchor="middle">AGV / AMR</text>
<text x="85" y="150" font-family="sans-serif" font-size="12" text-anchor="middle">PLC 5G gateway</text>
<text x="85" y="180" font-family="sans-serif" font-size="12" text-anchor="middle">Cameras</text>
<text x="85" y="210" font-family="sans-serif" font-size="12" text-anchor="middle">Sensors (RedCap)</text>
<text x="85" y="240" font-family="sans-serif" font-size="12" text-anchor="middle">Handhelds / AR</text>
<text x="85" y="300" font-family="sans-serif" font-size="11" text-anchor="middle">SIM / eSIM</text>
<rect x="200" y="60" width="130" height="280" fill="#dcfce7" stroke="#166534" />
<text x="265" y="82" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle">RAN</text>
<text x="265" y="130" font-family="sans-serif" font-size="12" text-anchor="middle">Radio Units</text>
<text x="265" y="170" font-family="sans-serif" font-size="12" text-anchor="middle">DU / gNB-DU</text>
<text x="265" y="210" font-family="sans-serif" font-size="12" text-anchor="middle">CU / gNB-CU</text>
<text x="265" y="300" font-family="sans-serif" font-size="11" text-anchor="middle">Licensed / shared spectrum</text>
<rect x="380" y="60" width="150" height="280" fill="#fef9c3" stroke="#854d0e" />
<text x="455" y="82" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle">Core + Edge</text>
<text x="455" y="120" font-family="sans-serif" font-size="12" text-anchor="middle">AMF / SMF</text>
<text x="455" y="150" font-family="sans-serif" font-size="12" text-anchor="middle">UPF (local breakout)</text>
<text x="455" y="180" font-family="sans-serif" font-size="12" text-anchor="middle">UDM / AUSF / PCF</text>
<text x="455" y="210" font-family="sans-serif" font-size="12" text-anchor="middle">NRF / NSSF</text>
<text x="455" y="250" font-family="sans-serif" font-size="12" text-anchor="middle">MEC applications</text>
<text x="455" y="300" font-family="sans-serif" font-size="11" text-anchor="middle">On-premises or hosted</text>
<rect x="580" y="60" width="120" height="280" fill="#f3e8ff" stroke="#6b21a8" />
<text x="640" y="82" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle">Enterprise</text>
<text x="640" y="120" font-family="sans-serif" font-size="12" text-anchor="middle">SCADA / DCS</text>
<text x="640" y="150" font-family="sans-serif" font-size="12" text-anchor="middle">MES / ERP</text>
<text x="640" y="180" font-family="sans-serif" font-size="12" text-anchor="middle">OPC UA servers</text>
<text x="640" y="210" font-family="sans-serif" font-size="12" text-anchor="middle">Historian</text>
<text x="640" y="240" font-family="sans-serif" font-size="12" text-anchor="middle">Cloud (optional)</text>
<line x1="150" y1="200" x2="198" y2="200" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="330" y1="200" x2="378" y2="200" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="530" y1="200" x2="578" y2="200" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<text x="174" y="192" font-family="sans-serif" font-size="10" text-anchor="middle">Uu</text>
<text x="354" y="192" font-family="sans-serif" font-size="10" text-anchor="middle">N2/N3</text>
<text x="554" y="192" font-family="sans-serif" font-size="10" text-anchor="middle">N6</text>
<text x="360" y="372" font-family="sans-serif" font-size="12" text-anchor="middle">Uu = air interface, N2 = control plane to AMF, N3 = user plane to UPF, N6 = data network</text>
</svg>

#### Core Network Functions (5G Core)

| Function | Role |
| --- | --- |
| **AMF** | Access and Mobility Management Function: registration, connection and mobility, NAS termination |
| **SMF** | Session Management Function: PDU session setup, IP/Ethernet address allocation, UPF selection |
| **UPF** | User Plane Function: packet routing and forwarding, QoS enforcement, local breakout toward OT networks |
| **UDM / UDR** | Unified Data Management and Repository: subscription data and credentials |
| **AUSF** | Authentication Server Function: runs authentication procedures |
| **PCF** | Policy Control Function: QoS and session policies |
| **NRF** | Network Repository Function: service discovery between network functions |
| **NSSF** | Network Slice Selection Function: slice selection |
| **NEF** | Network Exposure Function: exposes capabilities to applications |

For LTE, the corresponding Evolved Packet Core (EPC) uses MME, SGW, PGW, HSS, and PCRF. In many compact private networks, core functions run as a single software instance on one on-premises server or a small cluster.

#### RAN Elements

- **Radio Unit (RU):** RF and antenna processing, often a small cell or integrated access point.
- **Distributed Unit (DU) and Centralized Unit (CU):** baseband processing split into real-time (DU) and non-real-time (CU) functions. Integrated gNB products combine them.
- **Open RAN (O-RAN):** open interfaces (such as the O-RAN fronthaul) that allow multi-vendor RAN. Maturity and interoperability vary. [Inference] Validate multi-vendor combinations in testing.

### Deployment Models

```mermaid
flowchart TD
    A[Private Cellular Deployment] --> B[Fully Standalone SNPN]
    A --> C[Hybrid / Shared]
    A --> D[Operator-Managed]
    B --> B1[Own RAN]
    B --> B2[Own on-prem core]
    B --> B3[Own or licensed spectrum]
    C --> C1[Own RAN]
    C --> C2[Operator or cloud core]
    C --> C3[Local UPF on site]
    D --> D1[Operator RAN, dedicated slice or DNN]
    D --> D2[Operator core]
    D --> D3[CAG-restricted access]
```

| Model | Control | Data Locality | Complexity | Notes |
| --- | --- | --- | --- | --- |
| **Standalone (SNPN)** | Highest | Fully on-prem | Highest | Enterprise or integrator operates everything |
| **Hybrid** | Shared | Local UPF keeps user traffic on site | Medium | Control plane may be hosted off-site |
| **Operator-managed (PNI-NPN)** | Lowest | Depends on local breakout | Lowest | Quick start, relies on operator coverage and SLAs |

#### LTE to 5G Migration Paths

- **Private LTE:** mature and widely deployed. Suits coverage-driven use cases, voice and data, and LTE-M and NB-IoT sensor connectivity. Often used where 5G devices or modules are not yet available.
- **5G Non-Standalone (NSA, Option 3x):** 5G NR radio anchored to an LTE EPC. It is a transitional step that does not enable the full 5G core feature set.
- **5G Standalone (SA, Option 2):** NR with the 5G Core. It is required for network slicing, native URLLC features, and TSN integration.

### 5G NR Radio Fundamentals for Industry

#### Numerology and Frame Structure

NR defines flexible subcarrier spacing (SCS) $\Delta f = 15\times 2^{\mu}$ kHz, where $\mu$ is the numerology index.

| $\mu$ | SCS | Slot Duration | Typical Band |
| --- | --- | --- | --- |
| 0 | 15 kHz | 1 ms | Sub-3 GHz |
| 1 | 30 kHz | 0.5 ms | 3.5-4.x GHz (mid-band) |
| 2 | 60 kHz | 0.25 ms | Mid-band and FR2 |
| 3 | 120 kHz | 0.125 ms | FR2 (mmWave) |

Slot duration is $T_{slot}=\dfrac{1\text{ ms}}{2^{\mu}}$, and each slot holds 14 OFDM symbols with normal cyclic prefix. Shorter slots reduce scheduling granularity delay.

#### TDD Configuration and Its Effect

Most private mid-band deployments use TDD, with a repeating pattern of downlink (D), special (S), and uplink (U) slots. A common pattern with 30 kHz SCS is **DDDSU** (a 2.5 ms period). Industrial uplink-heavy traffic (cameras, sensor streams) may call for a pattern with more uplink slots, such as DDSUU, at the expense of downlink capacity. Pattern choice trades uplink capacity and latency against downlink throughput. If multiple networks operate in nearby spectrum, their patterns must be synchronized to avoid cross-link interference. [Inference] Confirm local rules and neighbor-network synchronization requirements.

#### Peak Throughput Estimation

The 3GPP approximate peak data rate for a carrier (TS 38.306 style) is:

$$R \approx 10^{-6}\cdot v\cdot Q_m\cdot f\cdot R_{max}\cdot\frac{N_{PRB}\cdot 12}{T_s^{\mu}}\cdot(1-OH)\ \text{Mbps}$$

where $v$ is the number of MIMO layers, $Q_m$ the modulation order, $f$ a scaling factor, $R_{max}=948/1024$, $N_{PRB}$ the number of resource blocks, $T_s^{\mu}=\dfrac{10^{-3}}{14\cdot 2^{\mu}}$ the average OFDM symbol duration, and $OH$ the overhead fraction (about 0.14 for DL in FR1). Real-world throughput is substantially lower because of radio conditions, device capability, and scheduling overhead.

### URLLC and Time-Sensitive Features

Industrial control needs bounded latency and high reliability. The following 5G mechanisms (mostly Release 15 and 16) address it:

- **Mini-slots and flexible scheduling:** transmissions shorter than a full slot.
- **Configured grant (grant-free uplink):** the device transmits in pre-allocated resources without a scheduling request and grant exchange, which removes a latency component.
- **Pre-emption:** urgent URLLC traffic can interrupt ongoing lower-priority transmissions.
- **Robust MCS and low-BLER targets:** lower code rates, with block error rates as low as about $10^{-5}$ for URLLC traffic.
- **PDCP duplication:** the same packet is sent over two radio legs, such as dual connectivity or carrier aggregation, to raise reliability.

If two independent legs each fail with probability $p$, the combined failure probability is:

$$P_{fail}=p^{2}$$

For $p=10^{-3}$, $P_{fail}=10^{-6}$. Real legs are correlated by shared blockage and interference, so this model is optimistic. [Inference]

#### QoS Model

5G uses **QoS flows** identified by a **5G QoS Identifier (5QI)**. Selected standardized 5QI values relevant to industry (verify the current table in 3GPP TS 23.501):

| 5QI | Resource Type | Packet Delay Budget | Packet Error Rate | Example |
| --- | --- | --- | --- | --- |
| 9 | Non-GBR | 300 ms | $10^{-6}$ | Default best-effort data |
| 82 | Delay-critical GBR | 10 ms | $10^{-4}$ | Discrete automation (small packets) |
| 83 | Delay-critical GBR | 10 ms | $10^{-4}$ | Discrete automation (larger packets) |
| 84 | Delay-critical GBR | 30 ms | $10^{-5}$ | Intelligent transport systems |
| 85 | Delay-critical GBR | 5 ms | $10^{-5}$ | High-voltage electricity distribution |

[Unverified] Exact values can differ between releases, so confirm them against the specification version in use.

### Integration with Industrial Networks

#### Time-Sensitive Networking (TSN)

**Time-Sensitive Networking (TSN)** is a set of IEEE 802.1 standards that provide deterministic, time-synchronized Ethernet. From Release 16, the 5G system can act as a **virtual TSN bridge**:

- **DS-TT** (Device-Side TSN Translator) and **NW-TT** (Network-side TSN Translator) adapt TSN functions at the edges of the 5G system.
- A **TSN Application Function (AF)** interacts with the TSN centralized network configuration (CNC) to align scheduling.
- The 5G system can carry or distribute time synchronization (for example, IEEE 802.1AS / gPTP) between TSN domains.
- **Ethernet PDU sessions** carry layer-2 traffic natively, so fieldbus-over-Ethernet protocols can cross the wireless link.

Achievable synchronization accuracy and determinism depend on configuration and equipment. [Unverified] Validate against the application's timing requirements.

#### Industrial Protocol Connectivity

| Protocol | Typical Integration Approach |
| --- | --- |
| **PROFINET / EtherNet/IP / Modbus TCP** | Ethernet or IP PDU sessions through a 5G industrial gateway or router, with attention to cycle time and jitter |
| **OPC UA (including pub/sub)** | Runs over IP, a natural fit for 5G; it may use dedicated QoS flows |
| **MQTT** | Lightweight telemetry over IP |
| **Legacy serial fieldbuses** | Tunneled through protocol gateways |

Many standard industrial Ethernet protocols assume wired determinism. Wireless transport can add jitter, so cycle times, watchdog settings, and safety layers need validation. Safety functions typically use certified safety protocols and are not assumed to be covered by the radio network's own guarantees.

#### Network Slicing

A **network slice** is a logical network with dedicated or isolated resources and policies, identified by an **S-NSSAI** (Single Network Slice Selection Assistance Information). Industrial use includes separating control traffic from video and guest access. A device can request slices during registration, and the NSSF selects the appropriate one.

### Security

- **Subscriber authentication:** SIM/eSIM credentials with **5G-AKA** or **EAP-based** methods (EAP-AKA' or, in SNPN, certificate-based options such as EAP-TLS). The exact options depend on release and vendor support.
- **Privacy:** the permanent identifier is concealed as a **SUCI** (Subscription Concealed Identifier) using public-key encryption.
- **Radio encryption and integrity:** NEA/NIA algorithm families protect user plane and control plane (for example, AES-based and SNOW-based options).
- **Segmentation:** slices, DNNs, VLANs, and firewalls separate OT from IT.
- **Operational security:** protect SIM provisioning data and core credentials, restrict management-plane access, and keep software patched.
- **Edge exposure:** local UPF breakout moves the security boundary into the plant, so firewalls and monitoring at the N6 interface matter.

```mermaid
sequenceDiagram
    participant UE as Device (UE)
    participant G as gNB
    participant A as AMF
    participant U as AUSF/UDM
    participant S as SMF
    participant P as UPF
    UE->>G: RRC setup and Registration Request (SUCI)
    G->>A: Initial UE message
    A->>U: Authentication request
    U-->>A: Authentication vector
    A->>UE: Authentication challenge
    UE-->>A: Authentication response
    A-->>UE: Security mode command and Registration Accept
    UE->>A: PDU Session Establishment Request
    A->>S: Create session context
    S->>P: Configure user plane and QoS rules
    S-->>A: Session accepted
    A-->>UE: PDU Session Establishment Accept
    UE->>P: User data over N3 to N6
```

### Comparison with Other Industrial Wireless Technologies

| Aspect | Private LTE/5G | Wi-Fi 6/6E/7 | WirelessHART / ISA100.11a |
| --- | --- | --- | --- |
| Spectrum | Licensed or managed shared | Unlicensed | Unlicensed 2.4 GHz |
| Mobility | Native handover | Roaming (varies) | Limited (fixed devices) |
| Throughput | High | High | Low (tens to hundreds of kbps) |
| Latency/determinism | Good to excellent (5G SA with URLLC) | Variable, improving with newer standards | Bounded, slow |
| Coverage per node | Wide | Moderate | Short, mesh |
| Device power | Moderate (RedCap and LTE-M lower) | Moderate | Very low |
| Typical use | Mobile assets, video, control, broad coverage | Broadband access, general IT | Process monitoring sensors |

The technologies are often complementary rather than exclusive.

### Planning and Deployment Workflow

1. **Define use cases:** list devices, data rates, latency, reliability, mobility, and coverage areas.
2. **Select spectrum:** local license, shared access, or operator-provided.
3. **Choose architecture:** standalone, hybrid, or operator-managed, plus LTE vs. 5G SA.
4. **RF planning:** site survey, propagation modeling, and measurement in representative conditions. Metallic structures and moving machinery matter.
5. **Capacity sizing:** estimate aggregate uplink and downlink demand per cell, including peak simultaneous load.
6. **Core and edge placement:** decide where the UPF and MEC applications run so latency-critical traffic stays local.
7. **Device readiness:** verify module or gateway support for bands, release features (RedCap, URLLC), and SIM provisioning.
8. **Integration:** connect the UPF to OT networks, define IP plans and firewall zones, and map industrial protocol requirements.
9. **Testing:** measure latency, jitter, and reliability end-to-end under load and interference.
10. **Operations:** monitoring, lifecycle management, and software updates.

#### Example Core Configuration (Lab Scale)

The following is an illustrative snippet for an open-source 5G core in a lab (test PLMN `001/01`). Syntax and field names vary by project version.

```yaml
# Example: AMF configuration excerpt (open-source core, lab use only)
amf:
  ngap:
    - addr: 192.168.10.10        # N2 interface toward gNB
  guami:
    - plmn_id:
        mcc: 001
        mnc: 01
      amf_id:
        region: 2
        set: 1
  tai:
    - plmn_id:
        mcc: 001
        mnc: 01
      tac: 1
  plmn_support:
    - plmn_id:
        mcc: 001
        mnc: 01
      s_nssai:
        - sst: 1                 # Slice/Service Type (1 = eMBB-like)
```

```yaml
# Example: UPF configuration excerpt
upf:
  pfcp:
    - addr: 192.168.10.11        # N4 toward SMF
  gtpu:
    - addr: 192.168.10.12        # N3 toward gNB
  session:
    - subnet: 10.45.0.0/16       # UE address pool
      gateway: 10.45.0.1
      dnn: factory.local
```

#### Example Calculation Script

```python
import math

def nr_peak_mbps(layers, qm, nprb, mu, overhead, rmax=948/1024, f=1.0):
    ts = 1e-3 / (14 * 2**mu)
    return 1e-6 * layers * qm * f * rmax * (nprb * 12 / ts) * (1 - overhead)

def fspl_db(d_km, f_mhz):
    return 20 * math.log10(d_km) + 20 * math.log10(f_mhz) + 32.44

def uplink_latency_ms(align, tx, proc, transport):
    return align + tx + proc + transport

full_dl = nr_peak_mbps(layers=4, qm=8, nprb=273, mu=1, overhead=0.14)
dl_share = (3 * 14 + 10) / (5 * 14)   # DDDSU with ~10 DL symbols in S slot

print(f"Full-DL peak (100 MHz, 30 kHz SCS): {full_dl:.1f} Mbps")
print(f"DDDSU-weighted DL peak: {full_dl * dl_share:.1f} Mbps")
for f in (2400, 3700, 28000):
    print(f"FSPL at 0.2 km, {f} MHz: {fspl_db(0.2, f):.2f} dB")
print(f"Illustrative UL one-way latency: {uplink_latency_ms(1.25, 0.5, 0.5, 0.3):.2f} ms")
```

**Output**

```text
Full-DL peak (100 MHz, 30 kHz SCS): 2337.0 Mbps
DDDSU-weighted DL peak: 1736.1 Mbps
FSPL at 0.2 km, 2400 MHz: 86.06 dB
FSPL at 0.2 km, 3700 MHz: 89.82 dB
FSPL at 0.2 km, 28000 MHz: 107.40 dB
Illustrative UL one-way latency: 2.55 ms
```

The latency figure is a simplified example. It assumes an average 1.25 ms wait for an uplink slot in a 2.5 ms TDD period, a 0.5 ms slot transmission, and assumed processing and transport delays. Real values depend on configuration, configured-grant usage, and implementation. The peak rates are theoretical upper bounds.

### Typical Industrial Use Cases

- **Mobile robotics (AGV/AMR):** fleet control, localization data, and seamless handover across a large facility.
- **Machine vision and quality inspection:** high-bandwidth uplink from cameras to edge analytics.
- **Remote operation and teleoperation:** cranes, mining equipment, and vehicles over low-latency video and control.
- **Wireless I/O and PLC connectivity:** replacing cables where flexibility or rotation prevents wiring.
- **Augmented reality maintenance:** low-latency video and overlay streaming.
- **Massive sensing and asset tracking:** RedCap, LTE-M, and NB-IoT devices.
- **Mission-critical voice and push-to-talk:** converged communications on the same network.
- **Ports, mining, oil and gas, and large campuses:** wide-area coverage with licensed spectrum.

### Challenges and Considerations

- **Device ecosystem:** industrial 5G modules and gateways with the needed bands and features are still maturing. [Inference] Check availability early.
- **Feature availability:** URLLC, TSN integration, and RedCap depend on release, vendor, and device support, and not every product supports all of them.
- **Uplink capacity:** industrial traffic is often uplink-dominant, and standard TDD patterns favor the downlink.
- **Skills and operations:** cellular expertise (RF planning, core operations, SIM management) differs from traditional OT and IT skills.
- **Regulation and spectrum:** licensing models and costs vary and may change.
- **Resilience:** the core and management systems are critical dependencies, so redundancy and a failure mode plan are required.
- **Cost:** capital and operating costs depend on scale, coverage area, and whether the network is self-operated or managed.
- **Safety:** safety-rated functions need certified safety protocols and a separate assessment of the wireless link's contribution.

**Key Points**

- A private cellular network is a 3GPP LTE or 5G system dedicated to an enterprise, offering licensed or managed spectrum, mobility, and SIM-based security.
- 5G defines SNPN (stand-alone) and PNI-NPN (operator-integrated, often with CAGs) as its two NPN types.
- 5G Standalone with a 5G Core is required for network slicing, URLLC features, and TSN integration.
- TDD pattern, numerology, configured grants, and PDCP duplication strongly influence latency, reliability, and uplink capacity.
- 5QI-based QoS flows, slicing, and local UPF breakout let operators prioritize and localize industrial traffic.
- Integration with PROFINET, OPC UA, and TSN requires validating cycle time, jitter, and safety assumptions.
- Realistic deployment depends on spectrum rules, RF surveys, device readiness, and operational expertise.

**Conclusion**

Private LTE and 5G give industrial sites wide-area, mobile, secure, and increasingly deterministic wireless connectivity under the operator's own control. LTE remains a pragmatic choice for coverage-driven and sensor use cases, while 5G Standalone adds slicing, URLLC, and TSN integration for demanding applications. Success depends on matching the architecture and spectrum strategy to measured application requirements, and on validating latency, reliability, and device support in the actual plant environment.

**Related Topics**

- 3GPP releases for industry: Release 15, 16, 17, and 5G-Advanced (Release 18 and later)
- 5G NR physical layer, numerology, and TDD frame configuration
- URLLC mechanisms: configured grant, pre-emption, PDCP duplication
- TSN (IEEE 802.1) and 5G-TSN integration
- Network slicing and 5G QoS (5QI, S-NSSAI)
- Multi-access Edge Computing (MEC) for industrial applications
- Open RAN and open-source core and RAN stacks
- CBRS and local spectrum licensing frameworks
- 5G security architecture: 5G-AKA, SUCI, and SNPN authentication
- OPC UA, PROFINET, and fieldbus integration over wireless
- RF site survey and propagation modeling for industrial environments
- 5G-ACIA and industrial 5G use-case requirements