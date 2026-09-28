## Network and Connectivity Costs

### Overview

Network and connectivity costs cover the infrastructure, bandwidth, and services required to move data between users, systems, and locations — encompassing wide area network (WAN) links, internet connectivity, local area network (LAN) equipment, and the security/management overlays required to operate them reliably. Within IT Total Cost of Ownership (TCO) frameworks, network cost is a foundational infrastructure layer that every other system (on-premises or cloud) depends on, yet it is frequently modeled as a fixed, unchanging overhead rather than a cost that scales with system architecture choices — an assumption that breaks down when comparing on-premises versus cloud-hosted deployment options.

### Network Cost Components

**Key Points**

- Network cost spans physical/logical infrastructure, ongoing service fees, and the labor required to operate and secure it, each contributing a distinct cost profile.

| Component | Type | Examples |
| --- | --- | --- |
| WAN/internet connectivity | Recurring | ISP circuits, dedicated leased lines, MPLS, SD-WAN service fees |
| LAN equipment | Capital + Recurring | Switches, routers, wireless access points, cabling |
| Network security appliances | Capital + Recurring | Firewalls, intrusion detection/prevention systems (IDS/IPS), VPN concentrators |
| Bandwidth/data transfer | Recurring, often variable | Metered data transfer, especially for cloud egress traffic |
| Network management/monitoring | Recurring | Network operations center (NOC) staff, monitoring tooling licenses |
| Redundancy/failover links | Recurring | Backup circuits, secondary ISP connections for high availability |

### Bandwidth Cost Scaling

**Key Points**

- Bandwidth cost is influenced by both committed capacity (a fixed monthly cost for a guaranteed connection speed) and, for cloud-connected architectures, variable data transfer/egress fees that scale directly with actual usage — this variable component is often the more difficult one to forecast accurately.
- [Inference] Applications with high data transfer volumes (large file uploads/downloads, frequent synchronization, video/media content) generally incur substantially higher variable bandwidth cost than transactional applications with small payloads, meaning network cost should be estimated based on the specific application's data transfer profile rather than a generic per-user bandwidth assumption.

$$C_{network,annual} = C_{committed\ capacity} + (Volume_{transfer} \times Rate_{per\ GB}) + C_{equipment\ amortized} + C_{management\ labor}$$

**Example**

A document management system with significant document upload/download activity, connecting on-premises infrastructure to a cloud-hosted component:

| Cost Element | Annual Cost |
| --- | --- |
| Committed internet/WAN capacity | $18,000 |
| Cloud data egress (est. 8 TB/year at $0.09/GB) | $737 |
| Firewall/security appliance (amortized over 5 years) | $3,200 |
| Network monitoring/management labor (partial FTE allocation) | $14,000 |
| Redundant failover connection | $6,500 |
| **Total Annual Network Cost** | **$42,437** |

Note that even a relatively modest 8 TB/year of cloud egress traffic contributes a comparatively small direct cost in this example, but [Inference] this cost term scales linearly with document volume and could become a materially larger line item if the system's usage grows substantially or if a higher-cost cloud provider egress pricing tier applies — meaning it should be re-estimated periodically as actual usage data becomes available rather than treated as a fixed assumption.

### Network Architecture Choices and Cost Trade-offs

**Key Points**

- **MPLS (Multiprotocol Label Switching)**: traditionally offers predictable performance and reliability for connecting multiple sites, but at a comparatively high fixed cost per circuit, and with less flexibility to scale bandwidth quickly.
- **SD-WAN (Software-Defined WAN)**: aggregates multiple lower-cost connections (broadband, LTE/5G) with intelligent traffic routing, often reducing total connectivity cost relative to MPLS while adding centralized management capability, though it shifts some cost into the SD-WAN platform/licensing itself.
- **Direct cloud connectivity services** (dedicated private links to a cloud provider, offered under various vendor-specific names) reduce latency and can offer more predictable data transfer pricing compared to routing cloud traffic over general internet connections, at the cost of a dedicated circuit fee.
- [Inference] The choice among these architectures involves a trade-off between fixed circuit cost, variable/scalable bandwith cost, and management complexity, and the economically optimal choice depends on the specific traffic patterns (number of sites, cloud dependency, latency sensitivity) rather than being universally determined by one architecture being categorically cheaper.

### Network Cost Scaling with Architecture (Diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400">
<title>Network Architecture Cost Comparison (svg_diagram)</title>
<rect x="0" y="0" width="700" height="400" fill="#ffffff" />
<line x1="60" y1="340" x2="660" y2="340" stroke="#333" stroke-width="2" />
<line x1="60" y1="340" x2="60" y2="30" stroke="#333" stroke-width="2" />
<text x="360" y="375" font-size="13" text-anchor="middle">Number of Connected Sites</text>
<text x="20" y="185" font-size="13" text-anchor="middle" transform="rotate(-90 20,185)">Annual Network Cost ($)</text>
<line x1="80" y1="280" x2="640" y2="60" stroke="#b2182b" stroke-width="2.5" />
<text x="500" y="90" font-size="11" fill="#b2182b">MPLS (high per-site cost)</text>
<path d="M 80,300 C 250,280 400,240 640,180" fill="none" stroke="#238b45" stroke-width="2.5" />
<text x="480" y="200" font-size="11" fill="#238b45">SD-WAN (lower per-site marginal cost)</text>
</svg>

### Network Security and Compliance Cost

**Key Points**

- Network security infrastructure (firewalls, IDS/IPS, VPN, network segmentation) represents both a capital/licensing cost and an ongoing operational cost (rule management, threat monitoring, incident response) that scales with network complexity and the sensitivity of data being protected.
- For a government system handling sensitive records, network security requirements are often driven by compliance mandates (data protection regulations, government security standards) rather than discretionary risk tolerance alone — this can set a cost floor for network security investment regardless of what a purely risk-based cost-benefit analysis might otherwise recommend.
- [Inference] Network segmentation (isolating sensitive systems onto separate network zones) adds architectural and management complexity cost but is a commonly recommended practice for reducing the blast radius of a security incident — the specific cost-benefit of segmentation depends on the sensitivity of the data involved and the organization's existing network architecture.

### On-Premises vs. Cloud Network Cost Shift

**Key Points**

- On-premises deployments concentrate network cost in LAN infrastructure and internal data transfer, which is typically low-cost since it stays within owned infrastructure, while cloud deployments shift meaningful cost to WAN/internet connectivity and cloud provider data egress fees, since data must traverse the internet or a dedicated link to reach the cloud provider's infrastructure.
- [Inference] This shift means that a naive TCO comparison of on-premises versus cloud hosting that omits network/bandwidth cost changes will tend to understate the true cost of the cloud option, particularly for data-transfer-intensive applications — network cost should be modeled explicitly and comparably across both deployment scenarios rather than treated as a constant "network overhead" line item unaffected by the hosting decision.

### Network Cost Planning Flow

```mermaid
flowchart TD
    A[Characterize Application Traffic Profile: volume, latency sensitivity, sites] --> B[Estimate Committed Bandwidth Requirement]
    B --> C{Deployment Model}
    C -->|On-Premises| D[Model LAN Infrastructure and Internal Transfer Cost]
    C -->|Cloud-Hosted| E[Model WAN/Internet Connectivity and Egress Fee Cost]
    C -->|Hybrid| F[Model Both: On-Prem LAN plus Cloud Egress]
    D --> G[Add Network Security and Compliance Cost]
    E --> G
    F --> G
    G --> H[Add Network Management and Monitoring Labor]
    H --> I[Select Architecture: MPLS, SD-WAN, or Direct Cloud Connect]
    I --> J[Finalize Annual Network Cost Estimate]
```

### Redundancy and Availability Cost Trade-off

**Key Points**

- Network redundancy (backup circuits, multiple ISP connections, failover routing) adds direct recurring cost but reduces the probability and duration of network-caused downtime — this follows the same expected-cost framing used in software maintenance and support cost analysis for support tier selection: redundancy investment is justified when its cost is less than the expected downtime cost it prevents.
- [Inference] The appropriate level of network redundancy investment depends on the criticality of the systems depending on that network connectivity — a system where an outage causes significant service disruption or compliance impact justifies higher redundancy investment than a lower-criticality system, mirroring the support-tier selection logic applied to network infrastructure specifically.

### Integration with TCO and Make-or-Buy

**Key Physical Points**

- Network and connectivity cost should be modeled explicitly as part of any IT TCO comparison, particularly for on-premises-versus-cloud hosting decisions, since the cost structure shifts substantially (from internal LAN cost to WAN/egress fees) between the two deployment models in ways that are easy to overlook if network cost is treated as a fixed background assumption.
- In a build-vs-buy decision, a "buy" (SaaS/cloud-hosted) option's network cost is often partially embedded in the vendor's subscription pricing (reducing the buyer's own network infrastructure burden) while still requiring the buyer's own internet/WAN connectivity to reach the service — this split of responsibility should be clarified explicitly when comparing a SaaS "buy" option's all-in cost against an on-premises "make"/self-hosted alternative's separately itemized network cost.
- For a government document management system with potential data residency or on-premises hosting requirements, network architecture decisions may be constrained by where the system is permitted to be hosted, which in turn determines whether network cost is dominated by internal LAN infrastructure or external WAN/cloud connectivity cost.

**Conclusion**

Network and connectivity costs span WAN/internet circuits, LAN equipment, security infrastructure, bandwidth/data transfer fees, and the management labor to operate them — and this cost structure shifts substantially depending on deployment architecture, particularly between on-premises and cloud-hosted models. Because cloud deployments introduce data egress and WAN connectivity costs that on-premises deployments largely avoid, network cost should be modeled explicitly and comparably across every hosting option under TCO evaluation, rather than treated as a fixed overhead unaffected by the deployment decision. Redundancy and security investment levels should be set using the same expected-cost-versus-investment-cost framework applied elsewhere in IT TCO analysis, calibrated to the criticality of the systems the network supports.

**Related Topics**

- Cloud vs On-Premises TCO Modeling
- IT TCO Frameworks and Models
- Software Maintenance and Support Costs (SLA/redundancy cost parallel)
- Data Security and Compliance Cost in IT Disposal
- Integration and Interoperability Costs
- Disaster Recovery and Business Continuity Cost Planning
- Hardware Ownership Costs