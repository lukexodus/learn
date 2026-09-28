## Automotive Ethernet and Backbone Architectures


### Overview

Automotive Ethernet adapts standard Ethernet physical layers and, increasingly, Time-Sensitive Networking (TSN) extensions to meet the bandwidth, weight, cost, and determinism requirements of in-vehicle networking. Driven primarily by the explosive growth of ADAS sensor data (cameras, radar, lidar), high-resolution infotainment, and the industry-wide shift toward centralized/zonal E/E (electrical/electronic) architectures, automotive Ethernet has become the backbone technology connecting domain and zonal controllers, largely displacing older point-to-point video links and supplementing CAN/FlexRay/LIN at the vehicle's core.

### Physical Layer Standards

**Key Points**

- **100BASE-T1** (IEEE 802.3bw): 100 Mbps over a single unshielded twisted pair, the first widely adopted automotive-specific Ethernet PHY, replacing earlier proprietary or four-pair 100BASE-TX approaches with a lighter, cheaper single-pair cable
- **1000BASE-T1** (IEEE 802.3bp): 1 Gbps over a single twisted pair, targeting higher-bandwidth backbone links and camera/sensor aggregation
- **Multi-Gig automotive PHYs (2.5G/5G/10GBASE-T1)** (IEEE 802.3ch): emerging higher-bandwidth single-pair standards addressing growing sensor fusion and centralized compute data volumes in newer zonal/centralized architectures
- Single-pair operation (versus standard four-pair Ethernet) significantly reduces cable mass and connector size/cost — a first-order design consideration in automotive contexts where wiring harness weight and routing complexity are major cost and vehicle-mass drivers

### Why Ethernet Displaced Point-to-Point Links for Video/Sensor Data

**Key Points**

- Legacy ADAS/camera architectures commonly used dedicated point-to-point serial links (e.g., LVDS-based or proprietary SerDes links) from each camera/sensor directly to a processing ECU, which does not scale efficiently as sensor count grows across increasingly ADAS-dense vehicles
- Ethernet's switched, packet-based architecture allows many sensors and ECUs to share a common backbone with standard addressing (IP-based) and routing, reducing the proliferation of dedicated point-to-point cable runs as sensor count increases
- [Inference] This scalability advantage is a primary driver behind the industry-wide shift toward Ethernet backbones in ADAS-heavy and centralized-compute vehicle architectures, though dedicated high-bandwidth SerDes links (e.g., proprietary GMSL-type links) remain common for the final camera-to-first-hop connection in many current designs due to their lower per-link latency and simpler PHY requirements at very short distances

### Zonal and Domain Architecture Context

```mermaid
flowchart TB
    subgraph Zone1["Zone Controller: Front"]
        Z1CAM[Front Camera]
        Z1RAD[Front Radar]
    end
    subgraph Zone2["Zone Controller: Rear"]
        Z2CAM[Rear Camera]
        Z2SENS[Rear Sensors]
    end
    subgraph Central["Central Compute / HPC"]
        HPC[High-Performance Compute Unit]
    end
    Zone1 -->|Ethernet Backbone| Switch[Central Ethernet Switch]
    Zone2 -->|Ethernet Backbone| Switch
    Switch --> HPC
    HPC --> Switch
    Switch -->|CAN/LIN Gateway| Legacy[Legacy CAN/LIN Subnetworks]
```

**Key Points**

- **Zonal architecture** groups ECUs and sensors by physical vehicle location (front, rear, left, right) rather than by function, with each zone controller aggregating local sensor/actuator traffic and relaying it over a shared Ethernet backbone to central compute — reducing overall wiring harness length and complexity compared to function-based domain wiring that requires long point-to-point runs across the vehicle
- **Domain architecture** (an earlier and still-common pattern) groups ECUs by function (powertrain domain, chassis domain, infotainment domain, ADAS domain), each with its own domain controller, with Ethernet increasingly used as the backbone interconnecting domain controllers and central gateways
- Central High-Performance Compute (HPC) units, increasingly common in software-defined vehicle architectures, rely on Ethernet backbone bandwidth to aggregate sensor data from across zones for centralized ADAS/autonomy processing, a workload pattern that would be impractical over CAN's bandwidth ceiling
- Legacy CAN, LIN, and FlexRay subnetworks persist within zones or domains for cost-sensitive, low-bandwidth, or highly deterministic local functions, bridged into the Ethernet backbone via gateway ECUs — reflecting a hybrid rather than a full Ethernet-only network transition in current vehicle designs

### Automotive Ethernet Protocol Stack

**Key Points**

- **AVB/TSN (Audio Video Bridging / Time-Sensitive Networking)**: a set of IEEE 802.1 standards adapted for automotive use to provide bounded latency and synchronized delivery over standard switched Ethernet, addressing Ethernet's native best-effort delivery model, which alone is insufficient for many real-time automotive control and streaming applications
  - **IEEE 802.1AS**: generalized Precision Time Protocol (gPTP) for network-wide time synchronization, a foundational requirement for any time-triggered or synchronized-stream behavior over Ethernet
  - **IEEE 802.1Qav/802.1Qbv**: traffic shaping and time-aware scheduling, allowing designated high-priority traffic (e.g., safety-relevant control data) to be transmitted in scheduled, protected time windows, analogous in spirit to FlexRay's static segment concept but implemented over switched Ethernet infrastructure
  - **IEEE 802.1CB**: Frame Replication and Elimination for Reliability (FRER), providing redundant path transmission and duplicate elimination, an Ethernet-native analog to FlexRay's dual-channel redundancy concept
- **SOME/IP (Scalable service-Oriented MiddlewarE over IP)**: a widely adopted automotive middleware and serialization protocol for service-oriented communication over Ethernet/IP, supporting both RPC-style request/response and publish/subscribe patterns, commonly used for infotainment, diagnostics, and increasingly control-adjacent applications
- **DoIP (Diagnostics over Internet Protocol, ISO 13400)**: the Ethernet-based successor/complement to ISO 15765 CAN diagnostics, used for high-throughput diagnostic and reprogramming sessions (e.g., ECU flashing) where CAN's bandwidth would make large data transfers impractically slow

### Time Synchronization and Determinism over Ethernet

**Key Points**

- Standard switched Ethernet is inherently best-effort with variable queuing delay at each switch hop, making raw Ethernet unsuitable for hard-real-time control without additional TSN mechanisms
- gPTP (802.1AS) establishes a shared time base across all TSN-capable nodes and switches, a prerequisite for the scheduled-gate mechanisms in 802.1Qbv to function correctly across multiple hops
- Time-aware shaping (802.1Qbv) reserves specific, synchronized time windows at each switch egress port for designated critical traffic classes, conceptually mirroring FlexRay's static-segment determinism but operating over a switched, higher-bandwidth Ethernet fabric rather than FlexRay's fixed bus/star topology
- [Inference] Achieving FlexRay-comparable jitter and latency guarantees over a multi-hop switched Ethernet topology generally requires careful end-to-end TSN configuration (synchronized clocks, consistent gate scheduling across every switch in the path, and bounded queuing behavior), and design maturity/tooling for full end-to-end automotive TSN validation continues to develop as adoption scales

### Example: SOME/IP Service Discovery Pattern

```mermaid
sequenceDiagram
    participant Client as Client ECU
    participant Server as Server ECU (Service Provider)
    Server->>Server: Offer Service (multicast, periodic)
    Client->>Server: Find Service (multicast request)
    Server->>Client: Offer Service (unicast response)
    Client->>Server: Subscribe Eventgroup
    Server->>Client: Subscribe Acknowledge
    Server->>Client: Notification Events (as data changes)
```

**Key Points**

- SOME/IP Service Discovery (SOME/IP-SD) allows ECUs to dynamically discover available services and subscribe to relevant event groups over the Ethernet/IP network, providing a flexible service-oriented alternative to the fixed, statically-configured signal-broadcast model typical of CAN and FlexRay
- This dynamic discovery model aligns with software-defined vehicle architectures where ECU software/services may be updated or reconfigured post-production, in contrast to the largely fixed-at-design-time signal layouts of CAN/LIN/FlexRay

### Security Considerations

**Key Points**

- IP-based automotive Ethernet networks inherit a broader and more familiar attack surface from general IT/networking (IP spoofing, ARP-based attacks, standard network reconnaissance techniques) compared to the more constrained CAN/LIN/FlexRay bus environments, necessitating automotive-specific hardening: VLAN segmentation between safety-critical and infotainment/external-facing traffic, MACsec (IEEE 802.1AE) for link-layer encryption/authentication, and firewall/gateway enforcement at zone or domain boundaries
- DoIP's IP-based diagnostic access, while enabling faster reprogramming, also expands the diagnostic attack surface relative to CAN-based diagnostics, making authentication and access control at the diagnostic gateway a heightened design priority
- [Inference] As centralized/zonal Ethernet architectures increase the blast radius of a single compromised node (given shared backbone connectivity to central compute and potentially external interfaces such as telematics/OTA), defense-in-depth practices — network segmentation, intrusion detection tailored to automotive Ethernet traffic patterns, and secure boot/authenticated software on ECUs — are increasingly emphasized in current automotive cybersecurity guidance (e.g., ISO/SAE 21434)

### Migration Considerations from Legacy Buses

- Gateway ECUs bridging CAN/LIN/FlexRay to Ethernet must handle protocol translation, including mapping fixed CAN/LIN signal layouts to SOME/IP service representations or tunneling raw frames for diagnostic/development purposes
- Bandwidth planning must account for both steady-state sensor/service traffic and the periodic large-payload events (OTA software updates, ADAS map/model downloads) that Ethernet backbones increasingly carry, which have no real analog in legacy fieldbus network sizing
- Backward compatibility strategies (dual-stack gateways, phased zonal rollout) are common during architecture transitions, since full-vehicle redesigns onto pure Ethernet architectures represent significant engineering and validation investment relative to incremental domain-by-domain migration

**Next Steps**

- IEEE 802.1 TSN Standards Deep Dive (802.1AS, Qbv, CB) for Automotive Use
- SOME/IP Middleware and Service-Oriented Architecture Design
- Zonal E/E Architecture Design Patterns and Central Compute Integration
- DoIP and Ethernet-Based ECU Reprogramming Workflows
- ISO/SAE 21434 Automotive Cybersecurity Engineering
- Software-Defined Vehicle Architectures and Over-the-Air (OTA) Update Delivery