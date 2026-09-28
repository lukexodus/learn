## OPC UA over TSN for Deterministic Field Communication


### The Determinism Problem

Base OPC UA client/server communication runs over TCP/IP, which provides reliable but best-effort delivery — packets can be delayed, reordered at the application layer relative to real time, or subjected to variable latency from network congestion, switch buffering, and competing traffic. This is acceptable for supervisory-level operations (reading historical trends, browsing an address space) but is unsuitable for closed-loop control, motion synchronization, and safety-critical interlocking, all of which require bounded, predictable latency and minimal jitter (delay variation) between cycles.

Time-Sensitive Networking (TSN) is a set of IEEE 802.1 standards that extend standard Ethernet with mechanisms for deterministic, bounded-latency delivery, effectively allowing time-critical and best-effort traffic to coexist on a single converged physical network. OPC UA over TSN refers to the combination of OPC UA's PubSub communication model with TSN's Layer 2 scheduling and synchronization mechanisms to achieve field-level determinism without abandoning OPC UA's information modeling and security framework.

### Why PubSub, Not Client/Server, for Deterministic Traffic

The technological use case for OPC UA over TSN is the shift from client-server best-effort communication to a continuous stream of data, because real-time industrial use cases require end-to-end determinism that conventional TCP/IP over standard Ethernet does not provide. This has a direct architectural consequence: **OPC UA PubSub**, not Client/Server, is the communication model used for the deterministic path.

A dual-protocol shop-floor architecture is typically required: one protocol path for data collection (Client/Server, used for engineering access, diagnostics, and non-time-critical reads/writes) and one for control (PubSub, used for the cyclic exchange of process values under TSN scheduling). OPC UA PubSub is deliberately designed to also support cloud-based data exchange, so the same publish/subscribe abstraction can, in principle, span from a TSN-scheduled field link up through an MQTT- or AMQP-based cloud pipeline.

```mermaid
graph TD
    subgraph "Deterministic Path"
        PS[OPC UA PubSub]
        TSN[TSN Layer 2 Scheduling]
        PS --> TSN
    end
    subgraph "Best-Effort Path"
        CS[OPC UA Client/Server]
        TCP[TCP/IP]
        CS --> TCP
    end
    TSN --> ETH[Converged TSN-Capable Ethernet Network]
    TCP --> ETH
    ETH --> DEV[Field Devices / Controllers]
```

**Key Points**

- TSN's role is to isolate time-critical PubSub streams from best-effort Client/Server traffic and make the time-critical path deterministic, not to replace Client/Server communication entirely.
- A single converged Ethernet infrastructure carries both traffic classes simultaneously — hard real-time, soft real-time, and best-effort — while preserving each class's required properties.
- Because OPC UA's basic services, information models, semantic self-description, and security mechanisms remain unchanged, existing OPC UA toolkits and conventional (non-TSN) OPC UA devices can still be integrated into a TSN-enabled network.

### Layer 2 vs. Layer 3 Mapping

OPC UA over TSN defines two distinct mapping options depending on application requirements:

- **Direct Layer 2 mapping** — OPC UA PubSub messages are mapped directly onto Ethernet frames, without an IP/UDP header, for applications demanding the highest real-time performance and protocol efficiency (minimal per-message overhead, tightest achievable cycle times).
- **Layer 3 mapping via UDP** — OPC UA PubSub messages are carried over UDP/IP, offering more flexibility (routability, coexistence with standard IP infrastructure) at the cost of somewhat higher overhead, suited to process industry and less time-critical factory automation scenarios.

```mermaid
graph LR
    APP[OPC UA PubSub Application Layer]
    L2["Layer 2 Mapping: direct Ethernet frame, no IP/UDP - highest determinism"]
    L3["Layer 3 Mapping: UDP/IP - flexible, routable"]
    APP --> L2
    APP --> L3
    L2 --> TSNHW[TSN-capable Ethernet Hardware]
    L3 --> TSNHW
```

### IEC/IEEE 60802: The TSN Profile for Industrial Automation

Because TSN itself is a broad toolbox of IEEE 802.1 mechanisms (time synchronization, traffic shaping, frame preemption, redundancy, and stream reservation, among others), different industries have each defined a **profile** — a specific, constrained selection and configuration of TSN features suited to that domain's requirements — to ensure interoperability among multiple vendors' equipment. The 802.1DG profile targets automotive, the Milan specification targets professional audio/video, and the IEC/IEEE 60802 working group was formed specifically for industrial communication, compiling and selecting the TSN protocols to be supported as the **TSN Profile for Industrial Automation (TSN-IA-Profile)**.

The OPC Foundation's Field Level Communications initiative made an explicit commitment to align closely with IEC/IEEE 60802, so that a single, converged TSN network approach is maintained, allowing OPC UA to share one common multi-vendor TSN network infrastructure together with other industrial protocols rather than requiring a dedicated, OPC UA-only physical network.

**Key Points**

- IEC/IEEE 60802 does not define a new protocol; it selects and constrains existing TSN standards (time sync, scheduling, shaping) into a single interoperable industrial profile.
- Alignment with 60802 is what allows OPC UA over TSN to coexist on the same physical network fabric as other industrial protocols also adopting the same TSN profile.
- [Inference] Because 60802 was still finalizing during much of the OPC UA FX specification development, some interoperability details between UAFX networking (Part 82) and the final ratified 60802 profile may have required alignment work occurring after the initial UAFX release; readers should verify the current status of both specifications' harmonization against current OPC Foundation and IEC/IEEE documentation.

### Relationship to OPC UA FX Networking (Part 82)

Within the OPC UA FX specification family, TSN support is addressed architecturally at the networking layer. OPC UA FX extends the core OPC UA functionality for field-level communications, and adds definitions for network services and component models for End Stations and Bridges, with the specific TSN-related networking services a given implementation supports declared through the Profile mechanism defined in Part 84.

```mermaid
graph TB
    UAFXINFO["UAFX Information Model: AutomationComponent, FunctionalEntity - Part 81"]
    UAFXNET["UAFX Networking: End Stations, Bridges, Topology Discovery - Part 82"]
    PROF["UAFX Profiles: declares which TSN services are supported - Part 84"]
    TSNSTD["IEEE 802.1 TSN Standards: time sync, scheduling, shaping"]
    IA["IEC/IEEE 60802 TSN-IA-Profile"]

    UAFXINFO --> UAFXNET
    UAFXNET --> PROF
    PROF --> IA
    IA --> TSNSTD
```

### Application Profiles Requiring Determinism

The broader OPC UA over TSN initiative — launched via a dedicated set of working groups closely aligned with the FLC Initiative — targets harmonization of application profiles across multiple domains that each have distinct real-time requirements:

| Application Domain | Determinism Driver |
| --- | --- |
| I/O (discrete and process) | Cyclic scan-time consistency for control loops |
| Motion control | Sub-millisecond synchronization across multiple axes |
| Functional safety | Bounded worst-case latency for safety-reaction time budgets |
| System redundancy | Fast failover without control-loop disruption |

Working groups aligned with this initiative address harmonization and standardization of these application profiles, standardization of OPC UA information models for field-level devices (both offline device description and online diagnostics), mapping of OPC UA application profiles onto real-time Ethernet operations including TSN, and definition of certification procedures — the last of which is essential to ensuring that vendor claims of TSN conformance are independently verifiable rather than self-asserted.

### Example: Conceptual Cycle-Time Budget

A commonly cited pattern in OPC UA over TSN deployments (illustrative, not drawn from a specific normative source) allocates a fixed communication cycle into scheduled and best-effort windows:

```plaintext
Cycle Time: e.g. 1 ms (application-dependent)
├─ Scheduled Window (TSN Time-Aware Shaper)
│    └─ OPC UA PubSub deterministic DataSet(s): fixed, bounded latency
├─ Best-Effort Window
│    └─ OPC UA Client/Server traffic, diagnostics, engineering access
└─ Guard Band: prevents best-effort frame from overrunning into scheduled window
```

[Inference] Exact cycle-time figures and guard-band sizing are implementation- and profile-specific, governed by the applicable TSN-IA-Profile configuration and the specific application's real-time requirements; no single fixed value applies universally across OPC UA over TSN deployments.

### Benefits of the Converged Approach

- **Single physical network** — hard real-time control traffic, soft real-time diagnostics, and best-effort IT traffic (e.g., firmware updates, historian polling) coexist on one Ethernet infrastructure rather than requiring segregated networks per traffic class.
- **Vendor independence** — because the underlying transport is standardized (TSN) and the application-layer semantics are standardized (OPC UA information modeling), multi-vendor interoperability is achievable without proprietary gateways.
- **Backward compatibility** — conventional (non-TSN) OPC UA devices remain integrable into the network because OPC UA's basic services and security mechanisms are unchanged; TSN capability is additive rather than a breaking change to the OPC UA stack.
- **Security continuity** — OPC UA's existing security model (message signing/encryption, certificate-based authentication) is preserved across the TSN-enabled deterministic path, avoiding the creation of a separate, less-secure real-time network segment.

### Conclusion

OPC UA over TSN combines OPC UA's PubSub communication model with IEEE 802.1 Time-Sensitive Networking to deliver bounded-latency, low-jitter data exchange suitable for closed-loop control, motion synchronization, and safety applications at the field level, while preserving OPC UA's semantic modeling, self-description, and security mechanisms unchanged. It supports both a direct Layer 2 mapping for maximum determinism and a Layer 3 UDP mapping for greater flexibility, and its industrial interoperability depends heavily on alignment with the IEC/IEEE 60802 TSN Profile for Industrial Automation, which defines the common, vendor-neutral TSN configuration multiple industrial protocols — including OPC UA FX — are expected to share on a single converged network.

**Related Topics**

- OPC UA PubSub Communication Model (Part 14)
- OPC UA FX Networking: End Stations, Bridges, and Topology Discovery (Part 82)
- IEC/IEEE 60802 TSN Profile for Industrial Automation
- IEEE 802.1Qbv Time-Aware Shaper and Scheduled Traffic
- OPC UA Safety over PubSub (Part 15)
- Controller-to-Controller Communication with OPC UA FX
- OPC UA over 5G for Deterministic Wireless Field Communication