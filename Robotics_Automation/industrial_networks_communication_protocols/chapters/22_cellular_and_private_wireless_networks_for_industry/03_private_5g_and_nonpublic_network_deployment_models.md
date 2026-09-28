## Private 5G and Non-Public Network Deployment Models


### Overview

3GPP formalizes private 5G under the term **Non-Public Network (NPN)**: a 5G System deployed for the sole use of a private entity such as a factory, campus, or enterprise, rather than offering mobile network services to the general public. A Non-Public Network enables deployment of a 5G System for private use, and non-public networks are intended for the sole use of a private entity — a college or an enterprise, for example — and may be deployed on that entity's defined premises, such as a campus or a factory, to provide coverage within a specific geographic area. NPN is the standardized 3GPP framework underlying what is commonly marketed as "private 5G," and understanding its two formally defined deployment models is essential to evaluating private 5G options for a given industrial site.

### Why Industrial Verticals Want Non-Public Networks

3GPP and industry analysis (notably from 5G-ACIA, the 5G Alliance for Connected Industries and Automation) identify several specific motivations driving industrial adoption of NPNs rather than reliance on public mobile network service:

- **High quality-of-service requirements** — industrial applications often need guarantees a shared public network cannot commit to for a single customer
- **High security requirements**, met through dedicated security credentials specific to the private deployment
- **Isolation from other networks**, protecting against malfunctions in the public mobile network and providing benefits for performance, security, privacy, and safety
- **Accountability** — a non-public network makes it easier to clearly identify responsibility for availability, maintenance, and operation, compared to relying on a third-party public carrier's shared infrastructure

```mermaid
graph TD
    MOTIV[Industrial NPN Motivations]
    MOTIV --> QOS["Guaranteed QoS: dedicated capacity, not shared with public traffic"]
    MOTIV --> SEC["Dedicated Security Credentials"]
    MOTIV --> ISO["Isolation: protection from public network issues"]
    MOTIV --> ACCT["Accountability: clear operational responsibility"]
```

### Two Deployment Models Defined by 3GPP

3GPP defines two major categories of NPN deployment, first specified in Release 16 and refined in subsequent releases:

```mermaid
graph TD
    NPN[Non-Public Network]
    NPN --> SNPN["Standalone Non-Public Network - SNPN"]
    NPN --> PNINPN["Public Network Integrated NPN - PNI-NPN"]
    SNPN --> SNPNDESC["Own independent core, not relying on a PLMN"]
    PNINPN --> PNIDESC["Deployed with the support of a PLMN, private access via CAG"]
```

**Standalone Non-Public Network (SNPN)**

An SNPN is operated by an NPN operator and does not rely on network functions provided by a Public Land Mobile Network (PLMN) — i.e., a traditional mobile network operator. An SNPN is, broadly speaking, functionally and characteristically similar to a regular public 5G network, but deployed and operated entirely independently, with its own dedicated core network. SNPN deployed in isolation corresponds most directly to the general concept of a "private network," and represents the deployment option requiring the greatest investment and operational commitment from the owning organization, since the organization is responsible for the complete network stack rather than leveraging any existing carrier infrastructure.

An SNPN is identified by the combination of a PLMN ID and a **Network Identifier (NID)**; the SNPN's radio access network broadcasts both the PLMN ID and NID in its system broadcast, enabling network (re-)selection, overload control, and access control/barring based on that identifier combination.

**Public Network Integrated NPN (PNI-NPN)**

A PNI-NPN is a non-public network deployed with the support of a PLMN — meaning it is made available through an existing public mobile network operator's infrastructure, for example via a dedicated Data Network Name (DNN) or one or more network slice instances specifically allocated for the private deployment. Access restriction in a PNI-NPN is achieved using a **Closed Access Group (CAG)**, which controls which specific subscribers/devices may access the relevant cells, rather than the network being open to any subscriber of the underlying public network.

```mermaid
graph TD
    subgraph SNPN
        SCORE[Independent Core Network]
        SRAN[Dedicated RAN]
        SCORE --> SRAN
    end
    subgraph PNI-NPN
        PCORE["Public Carrier's Shared Core"]
        PSLICE["Dedicated Network Slice or DNN"]
        PCAG["Closed Access Group - restricts device access"]
        PCORE --> PSLICE --> PCAG
    end
```

### Comparative Summary

| Aspect | SNPN | PNI-NPN |
| --- | --- | --- |
| Core network | Independent, owned/operated by the private entity | Shared with (part of) a public carrier's core |
| Reliance on PLMN | None | Deployed with PLMN support |
| Access control mechanism | PLMN ID + Network Identifier (NID) | Closed Access Group (CAG) |
| Investment/commitment level | Higher — full network stack owned | Lower — leverages existing carrier infrastructure |
| Isolation from public network | Complete | Partial — shares underlying carrier infrastructure, logically separated |

**Key Points**

- The choice between SNPN and PNI-NPN is fundamentally a trade-off between maximum control/isolation (SNPN) and reduced deployment complexity/cost by leveraging existing carrier infrastructure (PNI-NPN) — neither model is universally superior, and the appropriate choice depends on the specific organization's security requirements, budget, and appetite for operating its own network infrastructure.
- Both models can, depending on spectrum availability and local regulatory approval, be deployed using licensed spectrum via arrangement with a network operator, or as fully standalone networks using either licensed or unlicensed spectrum. [Inference] Specific spectrum access arrangements and their regulatory approval requirements vary significantly by country and should be verified against current national regulatory guidance for the specific deployment jurisdiction.

### Roles in an NPN Deployment

3GPP defines distinct roles relevant to NPN operation and accountability:

- **NPN operator** — designs, builds, and operates an NPN, providing all required network services and resources
- **NPN service provider** — provides non-public communication services using the NPN (which may or may not be the same organization as the NPN operator, depending on the deployment arrangement)

[Inference] In a PNI-NPN deployment specifically, these roles can be split between the enterprise and the public network operator supporting the deployment, whereas in an SNPN deployment the operating organization more typically holds both roles directly; the precise division of responsibility in any given deployment depends on the specific commercial and technical arrangement in place.

### Evolution Across 3GPP Releases

| Release | NPN-Relevant Enhancements |
| --- | --- |
| Release 15 | Supported only a subset of NPN technology, focused on the basic private-network concept; an NPN based on Release 15 would be deployed as a standalone network without interaction with a public network |
| Release 16 | Baseline formal NPN specification — introduced both the SNPN and PNI-NPN deployment models, the NID for SNPN identification, and the CAG mechanism for PNI-NPN access restriction |
| Release 17 | SNPN enhancements, including Credentials Holder support (allowing security credentials to be owned by a separate 3GPP or non-3GPP entity such as an AAA server, decoupling identity/credential management from the SNPN operator itself), UE onboarding and remote provisioning capabilities, and equivalent-SNPN handling |
| Release 18 (ongoing) | Phase 2 NPN enhancements (eNPN_Ph2) investigating fuller UE onboarding support (including many-to-many device/network relationships), possible charging scenarios, end-to-end network management spanning both SNPN and PNI-NPN, and security implications of supporting localized services |

```mermaid
graph LR
    R15["Release 15: basic standalone private network concept"] --> R16["Release 16: formal SNPN + PNI-NPN, NID, CAG"]
    R16 --> R17["Release 17: Credentials Holder, UE onboarding, remote provisioning"]
    R17 --> R18["Release 18: onboarding Ph2, charging, E2E management - ongoing"]
```

**Key Points**

- The Release 17 Credentials Holder capability is architecturally significant for industrial deployments because it allows an enterprise to manage device identity and credentials through its own existing enterprise identity infrastructure (an AAA server, for example) rather than requiring credentials to be issued and managed solely by the SNPN operator itself, potentially simplifying integration with existing enterprise IT identity systems.
- Because NPN capability continues to evolve across 3GPP releases, [Inference] a given commercial private 5G product's actual feature support should be verified against the specific 3GPP release it implements, since not all deployed infrastructure or devices support the newest release-level enhancements even where the underlying 3GPP specification defines them.

### Relationship to Network Slicing

Non-Public Networks and network slicing are related but distinct concepts: a PNI-NPN commonly uses one or more dedicated network slice instances allocated specifically for the private deployment as its mechanism for logical separation from the broader public network's traffic — meaning network slicing (covered in detail elsewhere in this curriculum) is frequently the specific technical tool by which a PNI-NPN achieves its isolation from other public network traffic sharing the same underlying physical infrastructure. An SNPN, by contrast, achieves isolation through owning an entirely separate core network rather than relying on slicing within a shared core.

```mermaid
graph TD
    ISOMETHOD[Isolation Mechanism]
    ISOMETHOD --> SNPNISO["SNPN: separate, independently owned core"]
    ISOMETHOD --> PNIISO["PNI-NPN: network slicing or dedicated DNN within shared carrier core"]
```

### Practical Deployment Considerations for Industrial Sites

**Key Points**

- SNPN deployment is generally more attractive to organizations with the resources and desire for maximum control over their network — including full data sovereignty (all network traffic remaining entirely within organization-owned infrastructure) — which can be a decisive factor for facilities with strict regulatory or security requirements around data leaving the premises.
- PNI-NPN deployment can offer a faster path to private 5G capability for organizations preferring to leverage an existing carrier's spectrum access, RAN infrastructure, and operational expertise rather than building and operating a complete independent network stack themselves.
- [Inference] The practical choice for a specific industrial facility depends on factors including available capital budget, in-house network operations expertise, data sovereignty and regulatory requirements, existing relationships with mobile network operators, and local spectrum licensing options — a decision best made in consultation with current vendor and regulatory guidance specific to the deployment's jurisdiction and industry, rather than a generic recommendation applicable to every facility.

### Conclusion

3GPP's Non-Public Network (NPN) framework formalizes private 5G into two standardized deployment models: the Standalone Non-Public Network (SNPN), offering maximum isolation and control through an entirely independent core network at the cost of greater investment and operational responsibility, and the Public Network Integrated NPN (PNI-NPN), which achieves private, access-controlled connectivity by leveraging an existing public carrier's infrastructure through mechanisms such as dedicated network slices, DNNs, and Closed Access Groups. Both models address the high quality-of-service, security, isolation, and accountability requirements that drive industrial interest in private cellular connectivity, with the specific choice between them depending on an organization's resources, control requirements, and existing carrier relationships — a decision landscape that continues to evolve as successive 3GPP releases (16 through the ongoing Release 18) add further onboarding, credential management, and network management capabilities specifically targeting industrial and enterprise NPN use cases.

**Related Topics**

- 5G Architecture and Network Slicing for Industrial Use Cases
- 4G LTE for Industrial Connectivity
- CBRS and Shared Spectrum Frameworks for Private Cellular Networks
- 3GPP Release Evolution for Industrial IoT (Release 17/18 Enhancements)
- Network Security Architecture for Standalone Non-Public Networks
- Multi-Access Edge Computing (MEC) Architectures for Industrial Latency Reduction