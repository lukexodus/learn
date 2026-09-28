## 5G and Private Wireless Networks in Industry


### Overview

Private wireless networks — most notably private 5G, but also private LTE — are dedicated cellular networks deployed within a single facility or campus, operated by (or on behalf of) the industrial owner rather than a public telecom carrier. They provide an alternative to Wi-Fi and wired Industrial Ethernet for connecting mobile robots, AGVs/AMRs, wireless sensors, and high-bandwidth video/vision systems, offering deterministic-adjacent performance with wide-area coverage and superior mobility handling.

### Why Private Wireless Over Wi-Fi

**Key Points**

- **Handover performance**: Cellular handover between cells is standardized and optimized for continuous mobility (originally designed for moving vehicles), whereas Wi-Fi roaming between access points can cause noticeable packet loss/reconnection delay — problematic for AGVs and mobile robots in motion.
- **Spectrum control**: Private cellular typically operates on licensed, lightly-licensed, or shared spectrum with guaranteed exclusive access, avoiding the interference and congestion common in the unlicensed 2.4/5 GHz bands used by Wi-Fi, Bluetooth, and other ISM-band devices in a crowded plant.
- **Deterministic QoS**: 5G's architecture supports network slicing and guaranteed bit-rate bearers, allowing critical traffic (e.g., safety signals) to be isolated from best-effort traffic (e.g., video streaming) on the same physical network.
- **Security boundary**: A private network's SIM/identity-based authentication (via a local core) keeps traffic within a defined trust boundary, distinct from carrier-shared infrastructure.

### 5G Architecture Fundamentals Relevant to Industry

#### Key Components

- **RAN (Radio Access Network)**: The base stations (gNodeBs) providing radio coverage across the facility.
- **Core Network**: Handles authentication, session management, and routing. For private deployments, this is typically a **local/on-premises core** (or a carrier-hosted dedicated slice) rather than the public carrier's core, keeping data traffic from leaving the site.
- **UE (User Equipment)**: In industrial contexts, this is often not a phone but a 5G-enabled industrial gateway/router/module embedded into a robot, sensor, or PLC.
- **UPF (User Plane Function)**: In 5G's disaggregated core, the UPF can be deployed at the network edge (on-site), minimizing latency by avoiding round-trips to a distant data center.

#### 5G Service Categories (3GPP)

| Category | Full Name | Industrial Relevance |
| --- | --- | --- |
| **eMBB** | Enhanced Mobile Broadband | High-bandwidth needs: AR/VR for maintenance, HD machine vision, video surveillance |
| **URLLC** | Ultra-Reliable Low-Latency Communication | Closed-loop control, safety-critical signaling, motion control over wireless |
| **mMTC** | Massive Machine-Type Communication | Dense sensor deployments (thousands of low-power IoT endpoints per cell) |

[Inference] URLLC's theoretical latency targets (as low as 1 ms air-interface latency, per 3GPP specifications) represent radio-layer performance under specific configurations; achieved end-to-end latency in a deployed industrial network depends heavily on core network placement, backhaul, and application-layer processing, and should not be assumed without site-specific validation.

### Spectrum Models for Private Networks

- **Licensed spectrum (carrier-leased)**: The enterprise leases or partners with a mobile network operator (MNO) for dedicated or sliced spectrum use.
- **Locally licensed spectrum**: Regulatory frameworks in some countries allow enterprises to obtain their own local license directly from the regulator, bypassing MNOs entirely. Examples include Germany's 3.7–3.8 GHz industrial band (allocated by the Bundesnetzagentur) and similar frameworks in other jurisdictions.
- **Shared/lightly-licensed spectrum**: The U.S. **CBRS (Citizens Broadband Radio Service)** band (3.55–3.7 GHz) uses a dynamic Spectrum Access System (SAS) to share spectrum tiers between incumbents, Priority Access License holders, and General Authorized Access users — a widely used model for U.S. private LTE/5G deployments due to lower barrier to entry than fully licensed spectrum.

[Unverified] Specific frequency allocations and regulatory frameworks vary significantly by country and are subject to ongoing regulatory changes; current allocations for a target deployment region should be verified against the relevant national spectrum regulator.

### Private 5G vs. Private LTE vs. Wi-Fi 6/6E — Comparison

| Factor | Wi-Fi 6/6E | Private LTE | Private 5G (URLLC-capable) |
| --- | --- | --- | --- |
| Typical latency | 10–50+ ms (variable) | ~10–30 ms | Sub-10 ms achievable, down to ~1 ms air interface |
| Mobility/handover | Weaker, roaming-dependent | Strong (cellular handover) | Strong, improved over LTE |
| Spectrum | Unlicensed (contention-prone) | Licensed/shared | Licensed/shared/local-licensed |
| Device density | Moderate | High | Very high (mMTC) |
| Deployment cost | Lower, mature ecosystem | Moderate | Higher, maturing ecosystem |
| Typical use case | Office IT, light OT | Wide-area OT, logistics yards | Closed-loop control, AMR fleets, vision systems |

### Network Slicing for OT/IT Convergence

**Key Points**

- Network slicing partitions a single physical 5G network into multiple logical, isolated virtual networks, each with tailored QoS parameters.
- In an industrial context, this allows one slice dedicated to time-critical control traffic (URLLC characteristics), another to video/vision (eMBB), and another to general IT traffic (e.g., inventory scanners) — all sharing the same physical radio and core infrastructure without cross-interference.
- This directly supports IT/OT convergence strategies central to Industry 4.0, where previously air-gapped OT networks are selectively bridged to IT/cloud systems under controlled, segmented conditions.

**Example (Slice Architecture)**

```mermaid
graph TD
    RAN[Shared RAN - gNodeB] --> Core[Local 5G Core]
    Core --> S1[Slice 1: URLLC]
    Core --> S2[Slice 2: eMBB]
    Core --> S3[Slice 3: mMTC]
    S1 --> AGV[AMR Fleet Control]
    S1 --> Safety[Safety Interlocks]
    S2 --> Vision[Machine Vision / AR Maintenance]
    S3 --> Sensors[Distributed IoT Sensors]
```

### Deployment Topology

**Key Points**

- **On-premises private core**: All UPF and core functions hosted on-site (often on edge compute hardware in the plant's server room), ensuring data never leaves the facility — favored where data sovereignty or air-gap requirements exist.
- **Hybrid (carrier-hosted slice)**: The MNO's public core is used, but a dedicated network slice is contractually and technically isolated for the enterprise, with an on-site UPF for local breakout of latency-sensitive traffic while non-critical traffic can route through the carrier's wide-area network.
- Coverage design uses distributed antenna systems (DAS) or multiple small-cell gNodeBs to handle RF propagation challenges from metal structures, machinery, and high-bay warehouse geometries common in industrial environments.

### Integration with OT Systems

- 5G industrial modules/routers typically bridge to existing fieldbus or Industrial Ethernet protocols (PROFINET, EtherNet/IP, Modbus TCP) at the edge, acting as a wireless "last-hop" extension rather than replacing wired backbone infrastructure outright.
- Time-Sensitive Networking (TSN) integration with 5G — standardized via 3GPP's work on 5G as a TSN bridge — allows a 5G segment to be treated as a single TSN-compliant link within a larger deterministic Ethernet network, synchronizing 5G's internal timing with IEEE 802.1AS.
- Digital Twin platforms consume 5G-connected sensor and AMR telemetry as real-time data feeds, with the network's guaranteed QoS characteristics helping maintain twin synchronization fidelity for mobile assets that would otherwise be difficult to track reliably over Wi-Fi.

### Deployment Architecture Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380">
<title>Private 5G Industrial Deployment (svg_diagram)</title>
\<style\>
.lbl{font-family:sans-serif;font-size:12px;fill:#222;}
.title{font-family:sans-serif;font-size:14px;font-weight:bold;fill:#111;}
.box{fill:#eef3fb;stroke:#4a7ab5;stroke-width:1.5;}
.core{fill:#4a7ab5;stroke:#2c4d75;stroke-width:1.5;}
.line{stroke:#555;stroke-width:1.8;fill:none;}
.dash{stroke:#888;stroke-width:1.5;fill:none;stroke-dasharray:4,3;}
\</style\>
<rect x="20" y="20" width="720" height="340" fill="none" stroke="#aaa" stroke-dasharray="6,4" />
<text x="30" y="15" class="lbl">Plant Boundary (Site Perimeter)</text>
<rect x="300" y="40" width="160" height="50" class="core" />
<text x="330" y="70" fill="#fff" font-family="sans-serif" font-size="13">Local 5G Core (UPF)</text>
<circle cx="130" cy="130" r="20" class="box" />
<text x="90" y="165" class="lbl">gNodeB (Cell A)</text>
<circle cx="630" cy="130" r="20" class="box" />
<text x="590" y="165" class="lbl">gNodeB (Cell B)</text>
<path d="M300,65 L150,120" class="line" />
<path d="M460,65 L610,120" class="line" />
<rect x="60" y="220" width="70" height="40" class="box" />
<text x="65" y="245" class="lbl">AMR Fleet</text>
<rect x="180" y="240" width="70" height="40" class="box" />
<text x="185" y="265" class="lbl">Vision Cam</text>
<rect x="600" y="220" width="70" height="40" class="box" />
<text x="605" y="245" class="lbl">IoT Sensors</text>
<rect x="480" y="240" width="80" height="40" class="box" />
<text x="485" y="265" class="lbl">PLC Gateway</text>
<path d="M130,150 L95,220" class="dash" />
<path d="M130,150 L215,240" class="dash" />
<path d="M630,150 L635,220" class="dash" />
<path d="M630,150 L520,240" class="dash" />
<rect x="300" y="300" width="160" height="40" fill="#27ae60" stroke="#166a37" />
<text x="315" y="325" fill="#fff" font-family="sans-serif" font-size="12">Edge Compute / MES Bridge</text>
<path d="M380,90 L380,300" class="line" />
</svg>

### Challenges and Considerations

- **RF propagation**: Metal racking, machinery, and reinforced concrete cause multipath and attenuation, requiring careful site surveys distinct from those used for typical Wi-Fi/cellular planning.
- **Device ecosystem maturity**: Industrial-grade 5G modules/routers with URLLC support are a comparatively newer market segment compared to established Wi-Fi/Ethernet industrial hardware, which can affect vendor selection and cost. [Inference] The breadth and cost-competitiveness of this device ecosystem is evolving rapidly and should be assessed against current vendor catalogs at time of deployment planning.
- **Skills gap**: Deploying and maintaining a private cellular network requires telecom/RF expertise not traditionally present in OT/IT teams, often necessitating managed-service partnerships with MNOs or system integrators.
- **Interoperability**: Standards for bridging 5G URLLC guarantees into existing TSN/OT protocol stacks are still maturing relative to well-established wired Industrial Ethernet standards.

### Related Topics

- Time-Sensitive Networking (TSN) as a converged industrial backbone
- Edge computing architectures for latency-sensitive Industry 4.0 workloads
- CBRS spectrum sharing and Spectrum Access System (SAS) operation
- Digital Twin data ingestion from mobile/wireless assets
- Industrial cybersecurity for wireless OT networks (IEC 62443 wireless considerations)
- 3GPP Release roadmap for URLLC and TSN-5G bridging