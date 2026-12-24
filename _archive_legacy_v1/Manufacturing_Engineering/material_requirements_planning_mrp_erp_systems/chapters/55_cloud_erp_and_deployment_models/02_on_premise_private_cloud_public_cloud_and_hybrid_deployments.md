## On Premise, Private Cloud, Public Cloud, and Hybrid Deployments


### Definition and Scope

Deployment models classify *where* ERP infrastructure physically and organizationally resides, and *who* owns/controls the underlying hardware and data center — a distinct axis from the service models (IaaS/PaaS/SaaS) covered separately, which classify *how much of the stack* a provider manages. A system can, for example, be deployed as custom application code (an IaaS/PaaS service model choice) running entirely within a private cloud (a deployment model choice) — the two dimensions combine rather than substitute for each other.

The four canonical deployment models are on-premises, private cloud, public cloud, and hybrid, distinguished primarily by physical location, ownership of infrastructure, and tenancy isolation.

### The Four Models Defined

**On-Premises**: Infrastructure is physically located in facilities owned or leased directly by the organization (a server room, a data center the organization contracts for physical space in). The organization owns the hardware and bears full responsibility for procurement, maintenance, power, cooling, and physical security.

**Private Cloud**: Cloud-style virtualized infrastructure (self-service provisioning, elastic scaling, virtualization) dedicated to a single organization, either hosted on-premises using cloud-management software (e.g., OpenStack, VMware vSphere/vCloud) or hosted by a third party but not shared with other tenants at the infrastructure level. Combines cloud operational characteristics with dedicated (non-multi-tenant) infrastructure.

**Public Cloud**: Infrastructure owned and operated by a third-party provider (AWS, Azure, Google Cloud) and shared across many customers via virtualization and logical isolation, with the customer consuming compute/storage/network as a metered service. This is the substrate on which most IaaS/PaaS/SaaS offerings run.

**Hybrid Cloud**: A deliberate combination of on-premises/private infrastructure and public cloud, with workloads, data, or components distributed across both based on specific requirements (e.g., sensitive data retained on-premises, burst compute capacity drawn from public cloud).

### Comparison Table

| Dimension | On-Premises | Private Cloud | Public Cloud | Hybrid |
| --- | --- | --- | --- | --- |
| Infrastructure ownership | Organization | Organization or dedicated third party | Third-party provider | Mixed |
| Tenancy | Single (implicit) | Single (dedicated) | Multi-tenant (shared) | Mixed |
| Capital expenditure | High (hardware purchase) | High-to-moderate | Low (pay-as-you-go) | Moderate |
| Elasticity/scaling speed | Slow (procurement lead time) | Moderate | Fast (near-instant) | Varies by workload |
| Data residency control | Full, direct | Full, direct | Dependent on provider region options | Full for on-prem portion |
| Physical security responsibility | Organization | Organization or hosting partner | Provider | Split |
| Disaster recovery complexity | Organization builds and maintains | Organization builds and maintains | Provider offers managed DR services | Requires cross-environment coordination |
| Typical driver | Regulatory/sovereignty requirement, existing sunk investment | Compliance + cloud agility desired together | Cost efficiency, speed, elasticity | Specific workload segmentation needs |

### Architectural Pattern: Hybrid Deployment for Regulated/Public-Sector Systems

```mermaid
flowchart TB
    subgraph OnPrem["On-Premises / Private Cloud (LGU Data Center)"]
        DB[(Primary Database<br/>Citizen & Document Records)]
        App1[Core Application<br/>Sensitive Workflows]
        Archive[(Document Archive<br/>Compliance-Retained)]
    end

    subgraph Public["Public Cloud"]
        CDN[CDN / Static Assets]
        Backup[(Encrypted Off-site Backup)]
        Analytics[Analytics / BI Workloads]
        Burst[Burst Compute<br/>Report Generation]
    end

    subgraph Connectivity["Secure Connectivity"]
        VPN[Site-to-Site VPN /<br/>Dedicated Interconnect]
    end

    DB -->|encrypted replication| VPN
    VPN -->|nightly sync| Backup
    App1 -->|serves| CDN
    DB -.->|extract, anonymized where required| Analytics
    App1 -->|offload peak load| Burst
```

This pattern reflects a common rationale for public-sector systems: retain the system of record and sensitive data on-premises or in a private cloud to satisfy data sovereignty and compliance requirements, while using public cloud selectively for workloads with lower sensitivity or higher elasticity needs (backup storage, analytics, CDN-served static content, burst compute for report generation).

### Key Decision Factors

**1. Regulatory and Data Sovereignty Requirements**

For government/public-sector systems (such as an LGU document management system), data residency requirements are often the dominant factor. Some jurisdictions mandate that certain categories of government or citizen data remain within national borders or within government-controlled infrastructure, which can rule out public cloud entirely for specific data classes even when public cloud would otherwise be more cost-effective. [Unverified] Specific data sovereignty requirements vary significantly by jurisdiction and data classification and should be verified against the applicable national/local regulations governing the specific LGU or agency, since this document does not have visibility into the specific regulatory framework in effect.

**2. Capital vs. Operating Expenditure**

On-premises deployment requires large upfront capital expenditure (hardware, facility) with a multi-year depreciation horizon, whereas public cloud shifts spend to an operating expense model (pay for consumption). For public-sector organizations, budget cycles and procurement processes are often structured around one model or the other (capital budget approval vs. recurring operational budget line), which can itself be a deciding factor independent of the pure technical/cost comparison.

**3. Existing Infrastructure Investment**

Organizations with recent, underutilized capital investment in on-premises hardware face a different calculus than those making a greenfield decision — sunk cost should not drive the decision, but remaining useful hardware life and existing IT staff expertise are legitimate inputs to total cost of ownership.

**4. Elasticity Requirements**

MRP/ERP systems generally have predictable, relatively flat compute demand (unlike, e.g., a consumer e-commerce platform with large seasonal spikes), which reduces the pure elasticity advantage of public cloud relative to workloads with volatile demand. Report generation, batch analytics jobs, or period-end processing (month-end close, annual inventory reconciliation) are the more likely sources of burst demand within an ERP context, and are good candidates for hybrid burst-to-cloud patterns even when the core system remains on-premises.

**5. Disaster Recovery and Business Continuity**

Public cloud providers offer mature, managed disaster recovery and multi-region redundancy services that are expensive and operationally complex to replicate on-premises. A hybrid pattern using public cloud specifically as a DR/backup target for an on-premises primary system is a common way to gain this benefit without moving the primary system itself off-premises.

### Private Cloud as a Middle Ground

Private cloud specifically addresses organizations that want cloud operational characteristics (self-service provisioning, virtualization, potentially elastic scaling within owned capacity) without multi-tenant infrastructure sharing. This is relevant where:

- Compliance requires dedicated (non-shared) infrastructure but the organization wants to avoid the operational rigidity of traditional on-premises server management.
- The organization has existing data center investment and wants to modernize operations (via virtualization/orchestration software) without a full migration to public cloud.

Technologies enabling private cloud include VMware vSphere/vCloud Suite, OpenStack, and Proxmox VE (increasingly common in cost-constrained public-sector/SME contexts as an open-source alternative to commercial virtualization licensing).

### Network Architecture Considerations for Hybrid Deployments

Hybrid deployments require secure, reliable connectivity between environments, typically via:

- **Site-to-site VPN**: Encrypted tunnel over the public internet between on-premises network and public cloud VPC — lower cost, but subject to public internet latency/reliability variability.
- **Dedicated interconnect** (AWS Direct Connect, Azure ExpressRoute, Google Cloud Interconnect): Private, dedicated network link bypassing the public internet — higher cost and setup complexity, but more predictable latency and bandwidth, relevant if the hybrid architecture depends on synchronous replication or latency-sensitive cross-environment calls.

Architecturally, hybrid systems should be designed to degrade gracefully if the interconnect between environments is temporarily unavailable — e.g., the on-premises core application should remain fully functional for its primary workflows even if the public-cloud analytics/backup link is down, rather than introducing a hard dependency that turns a connectivity issue into a core system outage.

### Common Anti-Patterns

- **Treating "hybrid" as a default without a specific workload rationale**: Hybrid architectures add cross-environment operational complexity (networking, identity federation, data synchronization); this is justified only when specific workloads have genuinely different requirements (sensitivity, elasticity, latency) that a single environment cannot satisfy — not adopted reflexively as a "best of both worlds" default.
- **Underestimating on-premises operational burden**: Organizations moving to or retaining on-premises deployment sometimes underestimate the ongoing cost of hardware refresh cycles, redundant power/cooling, and specialized IT staffing relative to the visible line-item cost of public cloud consumption.
- **Public cloud migration without data classification**: Migrating an entire system to public cloud without first classifying which data categories have residency/compliance constraints risks either non-compliance or a costly, disruptive partial-migration correction later.
- **No tested failback/DR plan for hybrid links**: Building a hybrid architecture with an implicit assumption that the interconnect between environments is always available, without testing the failure/degraded-mode behavior.

**Related Topics**

- Data Sovereignty and Residency Requirements in Government IT Systems
- Site-to-Site VPN vs. Dedicated Cloud Interconnect Architecture
- Private Cloud Implementation with OpenStack and Proxmox VE
- Disaster Recovery Architecture: RPO/RTO Design for Hybrid Systems
- Capital Expenditure vs. Operating Expenditure Models in Public-Sector IT Procurement
- Identity Federation Across On-Premises and Cloud Environments