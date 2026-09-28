## 5G Architecture and Network Slicing for Industrial Use Cases


### Overview

5G represents a substantial architectural departure from 4G LTE, designed from the outset around three distinct usage scenarios rather than a single general-purpose mobile broadband service. This multi-scenario design, combined with 5G's **network slicing** capability, is what makes it architecturally suited to industrial applications with fundamentally different — and often simultaneously required — connectivity profiles, from massive numbers of low-power sensors to ultra-reliable, millisecond-latency closed-loop control.

### The Three 5G Usage Scenarios

3GPP defines 5G around three core usage categories, each with a distinct performance optimization target:

- **eMBB (Enhanced Mobile Broadband)** — high data rates and capacity, optimized for bandwidth-intensive applications such as high-resolution video streaming and augmented/virtual reality; in an industrial context, relevant to applications like remote video inspection or AR-assisted maintenance.
- **URLLC (Ultra-Reliable Low-Latency Communications)** — extremely low latency and high reliability, targeted at mission-critical applications including industrial automation, with latencies as low as approximately 1 millisecond achievable when combined with mobile edge computing (MEC) for the most demanding scenarios.
- **mMTC (Massive Machine-Type Communications)** — support for a very large number of connected devices with typically sporadic, low-data-volume transmissions, suited to large-scale industrial IoT sensor deployments.

```mermaid
graph TD
    5G[5G Usage Scenarios]
    5G --> EMBB["eMBB: high bandwidth - video, AR/VR"]
    5G --> URLLC["URLLC: ultra-low latency, high reliability - industrial automation"]
    5G --> MMTC["mMTC: massive device density - IoT sensors"]
```

**Key Points**

- For industrial IoT (IIoT) applications specifically, URLLC is generally the primary area of interest, since high reliability is essential to avoid costly downtime and low latency is critical for applications such as production-line automation or coordinated movement of autonomous vehicles and robots in a distribution environment.
- Simultaneously satisfying these diverse connectivity requirements within a single network is inherently challenging, since a network cannot be optimized uniformly for every service type at once — this tension is the fundamental problem network slicing is designed to solve.
- A fourth category, **RedCap (Reduced Capability)**, introduced in 3GPP Release 17, targets a middle ground of low-power, mid-tier IoT devices that need moderate bandwidth without the full complexity of eMBB, the device density of mMTC, or the ultra-low latency of URLLC — well suited to industrial sensors, wearables, and logistics tracking applications that don't fit neatly into the three original categories.

### 5G Service-Based Architecture (SBA)

The 5G core network architecture is built on a **Service-Based Architecture (SBA)**, in which network functions are exposed as discrete services accessible to other functions through well-defined APIs, rather than the more monolithic, appliance-based core network model of earlier cellular generations. This service-oriented design, combined with Network Function Virtualization (NFV), is what makes flexible, dynamically configurable network slicing architecturally practical.

```mermaid
graph TD
    UE2[User Equipment / Industrial Device]
    RAN[Radio Access Network]
    subgraph "5G Core - Service-Based Architecture"
        AMF[Access & Mobility Management Function]
        SMF[Session Management Function]
        UPF[User Plane Function]
        NSSF[Network Slice Selection Function]
    end
    MEC2[Multi-Access Edge Computing]
    UE2 --> RAN --> AMF
    AMF --> NSSF
    NSSF --> SMF
    SMF --> UPF
    UPF --> MEC2
    UPF --> DN[Data Network / Enterprise Network]
```

### Network Slicing: Core Concept

**Network slicing** is a key architectural concept in 5G enabling the creation of multiple virtualized, independent logical networks — slices — within a single shared physical infrastructure, each tailored to the specific performance requirements of a different use case, service, or industry vertical. Rather than deploying entirely separate physical networks for different applications, a single physical 5G deployment can support several logically isolated slices simultaneously, each behaving as if it were its own dedicated network.

```mermaid
graph TD
    PHYS[Shared Physical 5G Infrastructure: RAN, Transport, Core]
    PHYS --> SLICE1["Slice 1 - URLLC: production-line control robots"]
    PHYS --> SLICE2["Slice 2 - mMTC: plant-wide sensor network"]
    PHYS --> SLICE3["Slice 3 - eMBB: video inspection / AR maintenance"]
```

**Key Points**

- Each slice is logically isolated from the others, providing dedicated network resources and preventing traffic or performance issues in one slice from affecting another — a property of particular importance in industrial settings combining safety-critical control traffic with less critical general IoT telemetry on the same physical infrastructure.
- Isolation between slices also carries a security benefit, preventing interference between or breaches across different traffic types sharing the same physical network.
- Network slicing allows an industrial operator to guarantee differentiated Service Level Agreements (SLAs) — for example, a specific latency ceiling and an availability target — per slice, rather than applying a single uniform network configuration across every type of traffic on the site.

### Standardized Slice/Service Types (SST)

3GPP TS 23.501 defines standardized Slice/Service Types corresponding to the usage scenarios above, plus additional categories for specific verticals:

| SST Value | Slice Type | Typical Use |
| --- | --- | --- |
| 1 | eMBB | High-bandwidth applications |
| 2 | URLLC | Mission-critical, low-latency applications (including industrial automation) |
| 3 | MIoT (mMTC) | Massive IoT device connectivity |
| 4 | V2X | Vehicle-to-Everything communication |
| 5 | HMTC | High-Performance Machine-Type Communications |

Slice types beyond these standardized values can also be defined for specific needs not covered by the standard set.

### PDU Sessions and Slice Association

A key technical mechanism governing how a device actually uses network slices: a particular **PDU (Protocol Data Unit) session** is associated with exactly one specific network slice. If a user equipment (UE) needs to connect to more than one slice simultaneously, it must establish a separate PDU session for each slice it wishes to use. A network slice can support multiple PDU sessions across multiple UEs, and a single UE can support up to 16 concurrent PDU sessions.

```mermaid
graph TD
    UE3[Industrial UE]
    UE3 -->|PDU Session 1| SLICEA["Slice A - URLLC: TSN-based control traffic"]
    UE3 -->|PDU Session 2| SLICEB["Slice B - eMBB: edge cloud services"]
```

**Example**

A representative (illustrative) dual-slice scenario for a single industrial device: a UE connected to a single network slice that supports edge-cloud-based services would establish one PDU session with associated Quality-of-Service flows for that traffic. If that same UE also needed to exchange data over a slice supporting Time-Sensitive Networking (TSN) services, it would request a second, separate PDU session specifically for that slice — allowing the device to simultaneously maintain differently-optimized connections for different traffic types rather than forcing all its traffic through a single, uniformly configured connection.

### Three-Layer Network Slicing Model

A commonly described layered framework for understanding industrial network slicing architecture separates concerns across three layers:

```mermaid
graph TD
    SERVICE["Service Layer: defines SLA requirements - e.g. latency under 5ms, 99.999% uptime"]
    NETFUNC["Network Function Layer: combines network functions into end-to-end slice instances"]
    INFRA["Infrastructure Layer: shared physical resources - RAN hardware, transport links, core network"]
    ORCH[Network Slice Controller / Orchestrator]
    SERVICE --> NETFUNC --> INFRA
    ORCH -.monitors & adjusts.-> SERVICE
    ORCH -.monitors & adjusts.-> NETFUNC
    ORCH -.monitors & adjusts.-> INFRA
```

A **Network Slice Controller** (or Orchestrator) oversees these layers, monitoring performance and dynamically adjusting slice configuration when SLA requirements change; in private 5G deployments specifically, an end-to-end orchestrator coordinates with controllers across the RAN, core, and transport domains to automate slice creation and maintain smooth operation across the full network stack.

### Private 5G for Industrial Deployment

Similar in concept to private LTE, a **private 5G network** is deployed and operated for a single organization's exclusive use, typically within a defined facility or campus, giving the operator direct control over slice configuration, security policy, and prioritization tailored to that facility's specific mix of industrial applications.

**Key Points**

- Private 5G is frequently positioned as particularly well-suited to manufacturing and IIoT scenarios precisely because of network slicing's ability to simultaneously serve production-line URLLC traffic, mMTC-based plant-wide sensor networks, and eMBB-based video/AR applications on a single physical infrastructure — removing the need for separate dedicated networks for each traffic type and thereby saving infrastructure resources.
- RedCap devices, supported from 3GPP Release 17 onward, can reduce the cost and power consumption of connected devices at a base station, supporting the large numbers of moderate-throughput sensor devices common in industrial deployments without requiring full eMBB-grade device capability.
- 3GPP Release 17 added specific enhancements for both non-terrestrial networks (NTN, i.e., satellite integration) and for URLLC specifically targeted at industrial IoT applications, with Release 18 continuing to add further factory- and connected-IoT-focused enablers — reflecting the continuing evolution of 5G standards specifically toward industrial use cases. [Inference] Not all commercially available devices support every feature introduced in a given 3GPP release, so verifying actual device and infrastructure support for specific release-level features remains an important practical consideration for any deployment relying on recent 3GPP enhancements.

### Multi-Access Edge Computing (MEC) and URLLC

Achieving URLLC's most demanding latency targets (on the order of 1 millisecond for mission-critical tasks) typically requires **Multi-Access Edge Computing (MEC)** — processing data physically close to the radio access network rather than routing it to a distant centralized data center — since the round-trip transmission time to a remote data center would itself often exceed the latency budget URLLC applications require. This positions MEC as an architecturally integral companion to URLLC network slicing in industrial deployments, rather than an optional add-on.

```mermaid
graph LR
    DEVICE[Industrial Device / Robot] -->|URLLC slice| RAN2[RAN]
    RAN2 --> MEC3[MEC - Local Edge Compute]
    MEC3 -->|low-latency processing/response| DEVICE
    MEC3 -.non-time-critical data.-> CLOUD2[Centralized Cloud]
```

### 5G's Position Relative to Deterministic Industrial Networking

**Key Points**

- 5G URLLC's latency and reliability targets bring it into a comparable performance category to OPC UA over TSN for certain industrial control applications, though the two are architecturally distinct approaches (wide-area cellular versus wired/local deterministic Ethernet) that may be complementary rather than strictly competing, particularly in scenarios involving mobile assets (AGVs, mobile robots) where a wired TSN connection is impractical.
- [Inference] The specific choice between 5G URLLC, OPC UA over TSN, or a hybrid approach for a given industrial control application depends on the application's mobility requirements, latency budget, and existing infrastructure, and should be evaluated against current 3GPP and industrial networking standards documentation rather than treated as a settled, one-size-fits-all decision, given both technologies' continuing evolution.

### Conclusion

5G's architecture, built around a Service-Based Core and the three foundational usage scenarios of eMBB, URLLC, and mMTC (extended by RedCap for moderate-capability IoT devices), enables network slicing — the creation of multiple logically isolated virtual networks on shared physical infrastructure, each tailored to a distinct SLA. This capability directly addresses industrial connectivity's characteristic challenge of simultaneously needing ultra-reliable low-latency control traffic, massive sensor device density, and high-bandwidth video/AR applications, without requiring separate dedicated physical networks for each. Private 5G deployments, combined with Multi-Access Edge Computing for URLLC's most demanding latency targets, position 5G as an increasingly significant architectural option for large-scale, multi-application industrial connectivity, complementing rather than uniformly replacing existing deterministic wired networking approaches such as OPC UA over TSN.

**Related Topics**

- 4G LTE for Industrial Connectivity
- OPC UA over TSN for Deterministic Field Communication
- Private Cellular Networks and CBRS Spectrum for Industry
- Multi-Access Edge Computing (MEC) Architectures for Industrial Latency Reduction
- 3GPP Release Evolution for Industrial IoT (Release 17/18 Enhancements)
- Time-Sensitive Networking (TSN) Fundamentals for Industrial Control