## Cloud and Hybrid Deployment Models


### Definition and Conceptual Foundation

Cloud and Hybrid Deployment Models describe the range of architectural approaches for hosting supply chain and enterprise software systems across public cloud, private cloud, on-premises infrastructure, and combinations thereof. The deployment model selection determines fundamental trade-offs across cost structure, scalability, control, latency, and regulatory compliance — decisions that materially constrain which supply chain architectures (multi-enterprise networks, control towers, planning systems) are feasible to operate and how they integrate with one another.

The core distinction driving this domain is not merely "where servers physically sit" but who bears responsibility for which layer of the technology stack, formalized through the shared responsibility model, and how workloads are distributed across environments to balance elasticity, control, and data locality requirements.

### Deployment Model Taxonomy

**Key Points**

| Model | Description | Control Level | Typical Use Case |
| --- | --- | --- | --- |
| Public Cloud | Infrastructure owned/operated by third-party provider, shared multi-tenant resources | Lower infrastructure control, higher elasticity | Variable-demand workloads, rapid scaling needs |
| Private Cloud | Dedicated infrastructure, either on-premises or hosted, single-tenant | Higher control, lower elasticity | Regulatory/data-residency-sensitive workloads |
| Hybrid Cloud | Combination of public and private cloud with workload portability/orchestration between them | Mixed, workload-dependent | Sensitive data on-premises, burst compute to public cloud |
| Multi-Cloud | Use of multiple public cloud providers concurrently, typically for different workloads or redundancy | Distributed across providers | Avoiding vendor lock-in, best-of-breed service selection |
| On-Premises | Traditional data center infrastructure owned and operated entirely by the organization | Full control | Legacy systems, extreme latency/compliance requirements |

### Service Model Layers (IaaS/PaaS/SaaS) and the Shared Responsibility Model

```mermaid
graph TB
    subgraph OnPrem["On-Premises"]
        O1[Application]
        O2[Data]
        O3[Runtime]
        O4[Middleware]
        O5[OS]
        O6[Virtualization]
        O7[Servers]
        O8[Storage]
        O9[Networking]
    end

    subgraph IaaS["IaaS - Infrastructure as a Service"]
        I1[Application - Customer]
        I2[Data - Customer]
        I3[Runtime - Customer]
        I4[Middleware - Customer]
        I5[OS - Customer]
        I6[Virtualization - Provider]
        I7[Servers - Provider]
        I8[Storage - Provider]
        I9[Networking - Provider]
    end

    subgraph PaaS["PaaS - Platform as a Service"]
        P1[Application - Customer]
        P2[Data - Customer]
        P3[Runtime - Provider]
        P4[Middleware - Provider]
        P5[OS - Provider]
        P6[Below OS - Provider]
    end

    subgraph SaaS["SaaS - Software as a Service"]
        S1[Everything - Provider]
        S2[Configuration/Data Entry - Customer]
    end
```

The shared responsibility model formalizes exactly which stack layer the cloud provider secures/maintains versus which layer the customer organization remains accountable for:

1. **IaaS (Infrastructure as a Service)**: Provider manages physical hardware, virtualization, and networking; customer manages operating system, runtime, middleware, application, and data — the customer retains the most operational responsibility of the three cloud service models.
2. **PaaS (Platform as a Service)**: Provider additionally manages the operating system and runtime environment; customer focuses on application code and data, deploying without managing underlying infrastructure or OS patching.
3. **SaaS (Software as a Service)**: Provider manages the entire stack including the application itself; customer responsibility is generally limited to configuration, data entry, and user access management.

A common architectural and security failure mode is misunderstanding this boundary — for example, assuming a cloud provider's infrastructure security responsibility extends to customer-configured access controls or data encryption settings, which typically remain the customer's responsibility under standard shared-responsibility terms regardless of service model. [Inference — specific responsibility boundaries vary somewhat by individual provider contract terms; the general layering principle described here is consistent across major providers, but exact delineation should be verified against the specific provider's published shared responsibility documentation.]

### Hybrid Architecture Patterns

**Key Points**

1. **Cloud Bursting**: Baseline workload runs on private infrastructure; during demand spikes (e.g., peak season order processing), workload automatically extends to public cloud capacity, then scales back down — optimizing for the common case (steady baseline) while retaining elasticity for exceptional demand.
2. **Data Residency Splitting**: Sensitive or regulated data (e.g., data subject to data-localization laws) remains on-premises or in a private/sovereign cloud region, while less sensitive workloads (analytics, reporting, non-regulated processing) run in public cloud, connected via secure network links.
3. **Legacy Integration Pattern**: Core legacy systems (often mainframe-based ERP or manufacturing execution systems with high migration risk/cost) remain on-premises indefinitely, while new capabilities (analytics, AI/ML, customer-facing applications) are built cloud-native and integrated back to the legacy core via APIs or middleware.
4. **Disaster Recovery/Business Continuity Pattern**: Primary workload runs in one environment (on-premises or a primary cloud region) with a standby replica maintained in a separate cloud environment, providing failover capability without duplicating full production infrastructure continuously.

```mermaid
graph LR
    subgraph OnPremEnv["On-Premises / Private Cloud"]
        LEGACY[Legacy ERP/MES]
        SENSITIVE[Regulated Data Store]
    end

    subgraph PublicEnv["Public Cloud"]
        ANALYTICS[Analytics/BI Platform]
        ML[ML/AI Workloads]
        BURST[Burst Compute Capacity]
        DR[Disaster Recovery Replica]
    end

    subgraph Connectivity["Secure Connectivity Layer"]
        VPN[VPN/Direct Connect]
        API[API Gateway]
    end

    LEGACY <--> API
    API <--> ANALYTICS
    API <--> ML
    SENSITIVE <--> VPN
    VPN <--> DR
    LEGACY -.overflow.-> BURST
```

### Network Connectivity Architecture for Hybrid Environments

Hybrid deployments require dedicated connectivity mechanisms bridging on-premises and cloud environments with defined latency, bandwidth, and security characteristics:

- **Site-to-Site VPN**: Encrypted tunnel over public internet connecting on-premises network to cloud virtual network; lower cost, but subject to public internet latency variability and bandwidth constraints.
- **Dedicated Direct Connections** (e.g., AWS Direct Connect, Azure ExpressRoute, Google Cloud Interconnect): Private, dedicated network links bypassing the public internet, providing more predictable latency and higher bandwidth, at higher cost and with longer provisioning lead time.
- **Software-Defined Wide Area Network (SD-WAN)**: Software-based network management layer that dynamically routes traffic across multiple underlying connections (VPN, direct connect, broadband) based on real-time performance and policy, commonly used to manage connectivity across many distributed sites (e.g., multiple warehouses or plants) to a hybrid cloud core.

### Multi-Cloud Considerations Specific to Supply Chain Systems

**Example**

A supply chain organization might adopt a multi-cloud strategy for reasons directly tied to the network topologies discussed in Multi Enterprise Business Networks:



```
Scenario: A shipper's control tower integrates with:
- Carrier A's tracking API, hosted on Cloud Provider X
- Carrier B's tracking API, hosted on Cloud Provider Y
- Internal ERP, hosted on-premises
- Internal control tower analytics platform, hosted on Cloud Provider Z (chosen for
  specific ML/analytics service capabilities not available equivalently elsewhere)
```

In this scenario, "multi-cloud" is often not a deliberate architectural strategy but an emergent consequence of integrating with external trading partners who have made independent infrastructure choices — a materially different driver than an organization deliberately selecting multiple providers for redundancy or best-of-breed service selection. [Inference — this distinction between deliberate multi-cloud strategy and emergent multi-cloud exposure through partner integration is a practically important but less frequently discussed framing relative to vendor-driven multi-cloud strategy discourse.]

### Data Latency and Locality Trade-offs

Deployment model selection directly affects the data latency tiers relevant to control tower and visibility platform architectures: a control tower correlating real-time IoT telemetry benefits from processing infrastructure located close to the data source (edge computing or regional cloud presence) to minimize round-trip latency, while batch analytical workloads are latency-tolerant and can run in a centralized, potentially geographically distant cloud region without operational impact. This creates an architectural pattern of **tiered geographic deployment**:

- **Edge tier**: Compute co-located with physical operations (warehouse, plant, port) for latency-sensitive processing (e.g., real-time equipment monitoring, immediate exception detection).
- **Regional tier**: Cloud regions positioned near major operational hubs for near-real-time aggregation and regional data residency compliance.
- **Global/central tier**: Centralized cloud infrastructure for cross-regional analytics, long-term storage, and batch processing where latency is not operationally critical.

### Cost Model Implications

**Key Points**

- **Public cloud**: Operating expenditure (OpEx) model with consumption-based, variable pricing; favors workloads with unpredictable or highly variable demand where the cost of over-provisioning fixed infrastructure would exceed elastic consumption costs.
- **On-premises/private cloud**: Capital expenditure (CapEx) model with upfront infrastructure investment and comparatively lower marginal cost per unit of steady-state usage; favors predictable, high-utilization steady-state workloads where consumption-based pricing over a long time horizon would exceed the amortized cost of owned infrastructure.
- **Hybrid**: Combines both cost models, requiring more sophisticated financial planning to correctly attribute total cost of ownership across the split environment, and to correctly evaluate whether workload placement decisions are cost-optimal over time as usage patterns evolve. [Inference — the specific breakeven point between CapEx and OpEx models is highly workload- and organization-specific, dependent on utilization patterns, existing infrastructure investment, and negotiated cloud pricing; no universal threshold applies across all cases.]

### Illustrative Tiered Geographic Deployment Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Tiered Geographic Deployment Architecture (svg_diagram)</text>
<rect x="40" y="240" width="150" height="60" rx="8" fill="#eaf6ea" stroke="#2e7d32" stroke-width="2" />
<text x="115" y="265" text-anchor="middle" font-size="11" font-weight="bold">Edge Tier</text>
<text x="115" y="282" text-anchor="middle" font-size="10">Warehouse/Plant</text>
<rect x="245" y="150" width="150" height="60" rx="8" fill="#fdf0e3" stroke="#a05a1e" stroke-width="2" />
<text x="320" y="175" text-anchor="middle" font-size="11" font-weight="bold">Regional Tier</text>
<text x="320" y="192" text-anchor="middle" font-size="10">Regional Cloud</text>
<rect x="450" y="60" width="150" height="60" rx="8" fill="#e8eef7" stroke="#2a4d7a" stroke-width="2" />
<text x="525" y="85" text-anchor="middle" font-size="11" font-weight="bold">Global Tier</text>
<text x="525" y="102" text-anchor="middle" font-size="10">Central Cloud</text>
<line x1="190" y1="260" x2="245" y2="200" stroke="#555" stroke-width="1.5" />
<line x1="395" y1="170" x2="450" y2="110" stroke="#555" stroke-width="1.5" />

<text x="180" y="230" text-anchor="middle" font-size="9" fill="#666">Real-time</text>

<text x="390" y="140" text-anchor="middle" font-size="9" fill="#666">Aggregation</text>

<text x="320" y="320" text-anchor="middle" font-size="10" fill="#666">Latency-sensitive processing at edge; batch/analytical processing centralized</text>

</svg>

### Implementation Considerations

**Next Steps**

1. **Classify workloads by latency sensitivity and data residency requirement before architecture selection**: Not all supply chain workloads warrant the same deployment tier; edge-appropriate real-time processing should be architecturally separated from latency-tolerant batch analytics early in design.
2. **Map shared responsibility boundaries explicitly per service model in use**: Document precisely which security and operational responsibilities remain with the organization versus the provider for each specific service consumed, since responsibility gaps are a common source of security misconfiguration.
3. **Evaluate connectivity requirements before committing to a hybrid pattern**: Determine whether VPN-level latency/bandwidth is sufficient or whether dedicated direct connections are warranted, factoring in the longer provisioning lead time of dedicated links.
4. **Recognize emergent multi-cloud exposure from partner integrations**: When integrating with multiple external trading partners as part of a Multi Enterprise Business Network, account for the reality that partner infrastructure choices create de facto multi-cloud dependencies regardless of internal cloud strategy.
5. **Model total cost of ownership across the full hybrid environment, not per-environment in isolation**: Evaluate workload placement cost-effectiveness holistically, since siloed cost analysis of on-premises versus cloud environments separately can obscure suboptimal overall placement decisions.

**Related Topics**

- Edge Computing Architectures for Real-Time Supply Chain Processing
- Data Lakes, Data Mesh, and Cross-Environment Data Governance
- Supply Chain Control Towers and Latency-Tiered Data Ingestion
- Network Security and Zero Trust Architecture in Hybrid Environments
- Disaster Recovery and Business Continuity Planning for Supply Chain Systems
- Multi Enterprise Business Networks and Partner Infrastructure Dependencies
- Total Cost of Ownership Modeling for Cloud Infrastructure