## The IEC/IEEE 60802 TSN Profile for Industrial Automation

### Overview

IEC/IEEE 60802 is a **joint IEC/IEEE standard**, titled "Time-Sensitive Networking Profile for Industrial Automation," developed collaboratively by IEC SC65C/WG9 (renumbered/organized as PT 60802) and the IEEE 802.1 Working Group's TSN Task Group. It defines a profile that selects features, options, configurations, defaults, protocols, and procedures of bridges, end stations, and LANs to build industrial automation networks, addressing the fact that IEEE 802 standards address a very wide range of networking scenarios and that users and vendors of interoperable bridged time-sensitive networks for industrial automation need guidance on which of those broad IEEE 802 options to select and how to use them. The published document also specifies YANG data modules for the digital data sheet and for remote procedure calls, with the profile meeting the industrial automation market's objective of converging Operations Technology and Information Technology networks by defining a common, standardized network infrastructure. [Ieee802](https://1.ieee802.org/tsn/iec-ieee-60802/)[Iteh](https://cdn.standards.iteh.ai/samples/iec/iec-ieee-60802-2026/e378e5567801440cb48a70998b71cb18/iecieee60802-ed1-0-en.pdf)

Rather than defining new TSN mechanisms from scratch, IEC/IEEE 60802 functions as a **profile document**: it selects, constrains, and specifies defaults among the broader TSN toolbox (802.1AS, 802.1Qbv, 802.1Qbu/802.3br, 802.1CB, 802.1Qcc, and related standards) specifically for the industrial automation domain, so that products from different vendors implementing the profile can interoperate without each needing to independently resolve the very large configuration space the base TSN standards otherwise leave open.

### Key Points

- **Dual-logo joint standard**: This is a joint project of IEC SC65C/WG18 (formerly WG9) and IEEE 802, producing a jointly developed standard that is both an IEC and an IEEE standard. [Ieee802](https://1.ieee802.org/tsn/iec-ieee-60802/)
- **Publication status**: The standard was published as **IEC/IEEE 60802:2026**, with edition 1.0 dated June 2026 — this falls after this reference material's reliable knowledge cutoff, so details here reflect publicly available summary information rather than a full first-hand reading of the final published text.
- **Profile, not a new protocol**: It constrains and selects among existing IEEE 802.1 TSN standards rather than defining new wire-level mechanisms.
- **OT/IT convergence objective**: The profile's stated market objective is converging Operations Technology and Information Technology networks via a common, standardized network infrastructure. [Iteh](https://cdn.standards.iteh.ai/samples/iec/iec-ieee-60802-2026/e378e5567801440cb48a70998b71cb18/iecieee60802-ed1-0-en.pdf)
- **Broad reference scope**: Related standards organizations recommend considering it alongside IEEE 802.1Q (VLANs and bridging, foundational to TSN), IEC 61850 (power utility automation communication), and IEC 62443 (industrial communication network security) when building on this profile. [iTech](https://standards.iteh.ai/catalog/standards/iec/1f287023-03fe-463c-8bff-8ee355742635/iec-ieee-60802-2026)

### Position within the TSN Standards Landscape

```mermaid
flowchart TD
    A["IEEE 802.1 TSN Toolbox (802.1AS, Qbv, Qbu, CB, Qcc, etc.)"] --> B["IEC/IEEE 60802 Profile"]
    B --> C["Selected feature subset"]
    B --> D["Configuration defaults"]
    B --> E["Conformance test requirements"]
    C --> F["Industrial Automation Network Implementations"]
    D --> F
    E --> F
    F --> G["PROFINET over TSN"]
    F --> H["CC-Link IE TSN"]
    F --> I["OPC UA FLC"]
    F --> J["Other industrial protocol TSN profiles"]
```

The relationship is layered: the base IEEE 802.1 TSN standards define the general-purpose mechanisms (time sync, scheduling, preemption, redundancy, configuration), IEC/IEEE 60802 narrows that general toolbox into a coherent, industrial-automation-specific profile with defined defaults and required feature sets, and individual industrial communication protocols (PROFINET over TSN, CC-Link IE TSN, OPC UA FLC, and others) are expected to build on top of that common profile rather than each independently reinventing profile-level decisions.

### Scope of Profiling Work

Based on the project's stated scope and available summary documentation, the profile addresses several categories of decision that the base TSN standards leave open for implementers to select:

**1. Traffic Type Classification**

The published document includes a summary of industrial automation traffic types, reflecting the profile's work to categorize the different kinds of traffic an industrial automation network must carry (cyclic real-time control data, alarms/events, configuration/diagnostic traffic, and best-effort IT traffic) and define how each should be treated within the TSN mechanisms selected. [Iteh](https://cdn.standards.iteh.ai/samples/iec/iec-ieee-60802-2026/e378e5567801440cb48a70998b71cb18/iecieee60802-ed1-0-en.pdf)

**2. Time Synchronization Profile**

Selection and constraint of IEEE 802.1AS (gPTP) parameters and behavior appropriate for industrial automation's synchronization accuracy and redundancy needs, building on the general gPTP mechanism described under time synchronization topics in this domain.

**3. Scheduling and Shaping Selection**

Guidance on which combination of 802.1Qbv scheduled traffic, credit-based shaping, and related mechanisms should be used for different industrial traffic classes, along with associated configuration defaults.

**4. Network Configuration Model**

Specification of YANG modules supporting a digital data sheet and remote procedure calls, indicating the profile addresses standardized device description and centralized/programmatic network configuration approaches, consistent with the centralized configuration models available under IEEE 802.1Qcc. [Iteh](https://cdn.standards.iteh.ai/samples/iec/iec-ieee-60802-2026/e378e5567801440cb48a70998b71cb18/iecieee60802-ed1-0-en.pdf)

**5. Device Identification and Interoperability Data**

The document defines elements such as a "60802 device info TLV," suggesting standardized mechanisms for devices to advertise profile-relevant capability and identification information to facilitate interoperable network configuration and diagnostics. [Iteh](https://cdn.standards.iteh.ai/samples/iec/iec-ieee-60802-2026/e378e5567801440cb48a70998b71cb18/iecieee60802-ed1-0-en.pdf)

[Inference] The specific technical depth of each of these areas in the final published text is not confirmed in the summary sources available; a complete technical breakdown would require direct review of the published IEC/IEEE 60802:2026 document itself, which post-dates this reference material's training data.

### Relationship to Industrial Protocol TSN Profiles

Many of the TSN specifications that the IEC/IEEE 60802 profile references, based on early drafts, were already complete and mature (for example, IEEE 802.1Qdj) ahead of the profile's publication. A dedicated multi-organization collaboration, referred to in available sources as **TIACC**, has formed specifically around conformance testing: TIACC is a collaboration between organizations whose members implement the IEC/IEEE 60802 profile of TSN for Industrial Automation in their products, and the output of the collaboration is intended to be a single, shared test plan against which participating organizations can test their products for conformance with the IEC/IEEE 60802 profile. [TIACC](https://www.tiacc.net/faq)[TIACC](https://www.tiacc.net/faq)

This shared-conformance-testing model is significant for industrial automation network architects because it addresses a historically fragmented aspect of TSN adoption: for TSN features and capabilities to be useful, industrial automation protocols and applications need to be written to take advantage of them, and a common profile with shared conformance testing reduces the risk of vendor-specific TSN configuration choices that would otherwise undermine multi-vendor interoperability even among devices that individually claim TSN compliance. [TIACC](https://www.tiacc.net/faq)

```mermaid
flowchart LR
    A["IEC/IEEE 60802 Profile"] --> B["TIACC Shared Conformance Test Plan"]
    B --> C["Vendor A Device"]
    B --> D["Vendor B Device"]
    B --> E["Vendor C Device"]
    C --> F["Interoperable Industrial TSN Network"]
    D --> F
    E --> F
```

### Significance for Protocol Convergence

Prior to a common industrial profile, individual protocol communities (PROFINET, CC-Link IE, OPC UA Field Level Communication, and others) each faced the task of independently selecting and configuring the underlying TSN toolbox for their own real-time needs, creating a risk of divergent, mutually incompatible TSN configuration choices across the industrial Ethernet ecosystem even though all were nominally built on the same IEEE 802.1 TSN base standards. IEC/IEEE 60802's role as a **shared foundational profile** is intended to reduce this fragmentation by giving all industrial TSN protocol implementations a common baseline of feature selection, defaults, and conformance expectations to build upon, which [Inference] is generally expected within the industry to ease multi-vendor, multi-protocol coexistence on converged OT/IT networks, though the actual degree of cross-protocol interoperability achieved in practice will depend on how thoroughly individual protocol communities align their own profiles with the 60802 baseline going forward.

### Timeline Context

| Milestone | Status |
| --- | --- |
| Joint IEC/IEEE project established (PT 60802) | Long-running joint development effort, active since at least the early 2020s |
| Draft development and TSN dependency maturation | Progressed alongside maturation of underlying IEEE 802.1 standards (e.g., 802.1Qdj) |
| Formal publication | Published as IEC/IEEE 60802:2026, Edition 1.0, dated June 2026 |
| Conformance testing ecosystem | Coordinated via the TIACC collaboration and its shared test plan |

[Unverified] The precise final scope, structure, and any last-stage technical changes made during the standard's finalization in 2026 are not fully verifiable from the summary-level sources available here; readers requiring implementation-level detail should consult the published IEC/IEEE 60802:2026 text directly, available through IEC and IEEE standards distribution channels.

### Conclusion

IEC/IEEE 60802 is the jointly developed IEC/IEEE profile standard that selects, constrains, and standardizes the broad IEEE 802.1 TSN toolbox specifically for industrial automation use, published as IEC/IEEE 60802:2026 in June 2026. By defining common traffic type classifications, configuration defaults, device identification mechanisms, and supporting a shared multi-vendor conformance test plan through the TIACC collaboration, it aims to provide the common technical foundation that individual industrial communication protocols — including PROFINET over TSN, CC-Link IE TSN, and OPC UA Field Level Communication — can build upon to achieve genuine multi-vendor OT/IT network convergence, rather than each protocol community independently and potentially incompatibly profiling the underlying TSN standards.

**Related Topics**

- IEEE 802.1AS time synchronization as profiled for industrial automation
- IEEE 802.1Qbv scheduled traffic configuration defaults under 60802
- TIACC conformance testing collaboration and shared test plan methodology
- YANG-based network configuration and digital data sheets for TSN devices
- PROFINET over TSN and CC-Link IE TSN alignment with the 60802 baseline
- OPC UA Field Level Communication (FLC) relationship to the 60802 profile