## Managed Services and Hosting Providers


### Definition and Scope

Managed services and hosting providers refer to third-party organizations that operate, maintain, and support an ERP/MRP system's infrastructure and/or application layer on behalf of the customer, distinct from both the software vendor itself and the customer's own internal IT organization. This introduces a third party into the deployment relationship beyond the simple customer-vendor dyad implied by the SaaS/PaaS/IaaS service models discussed earlier in this chapter — a Managed Service Provider (MSP) sits between the customer and the underlying infrastructure or software, taking on operational responsibility that the customer would otherwise bear directly.

This is a distinct dimension from deployment model (on-premises/cloud) and service model (IaaS/PaaS/SaaS): a system can be deployed on public cloud IaaS while being operated day-to-day by an MSP rather than the customer's own staff, or hosted on-premises with a managed hosting provider handling the physical infrastructure and operations.

### Types of Managed Service Arrangements

| Arrangement | What the Provider Manages | Customer Retains |
| --- | --- | --- |
| **Managed Hosting** | Physical/virtual infrastructure, network, backup, patching of infrastructure layer | Application configuration, business logic, data governance |
| **Managed Application Services (Application Management, AMS)** | Ongoing application support, incident resolution, minor enhancements, monitoring of the ERP application itself | Strategic direction, major customization decisions, business process ownership |
| **Managed Database Services** | Database engine operation, backup/recovery, performance tuning, patching | Schema design, query optimization at the application level, data governance |
| **Full Outsourced IT Operations** | End-to-end infrastructure and application operations, help desk, incident management | Business ownership and strategic IT decisions only |
| **Vendor-Delivered Managed Services** | The ERP vendor itself (or a vendor-certified partner) providing operational support alongside the licensed software | Configuration and business process decisions |

### Reference Architecture: MSP-Operated Custom ERP/MRP System

```mermaid
flowchart TB
    subgraph Customer["Customer Organization (LGU)"]
        Biz[Business Stakeholders /<br/>Process Owners]
        InternalIT[Internal IT —<br/>Strategic Oversight,<br/>Vendor Management]
    end

    subgraph MSP["Managed Service Provider"]
        Ops[24/7 Infrastructure<br/>Monitoring & Operations]
        AppSupport[Application Support &<br/>Incident Resolution]
        Patching[Patching, Backup,<br/>DR Execution]
    end

    subgraph Infra["Underlying Infrastructure"]
        Cloud[(Public/Private Cloud<br/>or On-Premises Hardware)]
    end

    Biz -->|process requirements| InternalIT
    InternalIT -->|SLA-governed contract| MSP
    Ops --> Infra
    Patching --> Infra
    AppSupport -->|incident escalation| InternalIT
    MSP -->|SLA reporting| InternalIT
```

### Why Organizations Engage Managed Service Providers

**1. Filling Internal Capability Gaps**: Particularly relevant to organizations — such as a government LGU — where in-house capacity for 24/7 infrastructure monitoring, specialized database administration, or deep ERP-specific operational expertise is limited or not cost-effective to build internally for a single system's scale.

**2. Predictable Operational Cost**: MSP contracts are typically structured around defined service levels for a fixed or predictable recurring fee, similar in budgeting character to the subscription economics discussed earlier in this chapter — relevant for organizations operating under fixed annual budget appropriations.

**3. Focus of Internal IT on Strategic Work**: Offloading routine operational burden (patching, monitoring, first-line incident response) to an MSP allows a small internal IT team to focus on business-facing priorities (process improvement, vendor relationship management, strategic planning) rather than operational firefighting.

**4. Specialized Expertise for Complex Systems**: For systems with specific technical depth (e.g., a particular database engine, a specific ERP platform's operational quirks), an MSP specializing in that technology can offer expertise depth difficult to replicate with a small generalist internal team.

### Service Level Agreements (SLAs): The Core Governance Instrument

The SLA is the primary mechanism defining and enforcing the managed service relationship. Key SLA components relevant to ERP/MRP managed services:

**Availability/Uptime Commitments**: Typically expressed as a percentage (e.g., 99.9%) over a defined measurement period, with financial or contractual remedies for failure to meet the commitment. Higher availability commitments generally carry higher cost, and the appropriate target should reflect actual business tolerance for downtime rather than being set arbitrarily high without cost justification.

$$\text{Allowed Downtime per Month} = (1 - \text{Availability \%}) \times \text{Total Minutes in Month}$$

For example, a 99.9% monthly availability commitment allows approximately 43 minutes of downtime per month, whereas 99.99% allows only about 4 minutes — the cost and operational rigor required to move between these tiers typically increases substantially, not linearly, as the target tightens.

**Incident Response and Resolution Time**: Defined response time (how quickly the provider acknowledges an incident) and resolution time (how quickly it is fixed), often tiered by incident severity (e.g., a full system outage vs. a minor cosmetic defect warrant different response commitments).

**Backup and Recovery Objectives**: Recovery Point Objective (RPO — maximum acceptable data loss, measured in time) and Recovery Time Objective (RTO — maximum acceptable time to restore service) should be explicitly defined in the SLA and validated as technically achievable by the provider's actual backup/DR architecture, not merely stated as a target.

**Patching and Maintenance Windows**: Defined schedule and advance-notice requirements for planned maintenance, ideally aligned with the customer's own operational calendar (avoiding period-end close, peak operational periods) — directly analogous to the change-calendar alignment challenge discussed under Vendor Managed Upgrades and Release Cadence, but here negotiated contractually with the MSP rather than accepted as a fixed vendor policy.

**Escalation Path and Communication Protocol**: Clear definition of how incidents are escalated, who is notified, and what status reporting cadence applies during an active incident — particularly important for a public-sector system where an extended outage may have public-facing service delivery consequences requiring coordinated communication.

### Evaluating and Selecting a Managed Service Provider

**Technical fit assessment**: Verifying the provider's actual demonstrated expertise with the specific technology stack in use (e.g., PostgreSQL operational expertise, the specific cloud platform, or the specific ERP product if applicable) rather than accepting generic "we manage IT infrastructure" claims without technology-specific verification.

**Security and compliance posture**: Since an MSP typically gains privileged operational access to the customer's systems and data, the MSP's own security practices become part of the customer's effective security posture (an extension of the shared responsibility model discussed earlier in this chapter, now with a third party inserted into the chain) — relevant considerations include the MSP's own access control practices, staff vetting, and any relevant compliance certifications, particularly important for a government system handling citizen data where the sovereignty considerations discussed earlier in this chapter also extend to which personnel (and in which jurisdiction) have operational access.

**Reference checks with comparable customers**: Similar to the vendor customization reference-checking practice discussed for cloud ERP selection, verifying an MSP's actual service delivery track record with organizations of similar scale, sector (particularly other public-sector clients, who may share procurement and compliance context), and technical stack.

**Exit and transition planning**: Evaluating, at selection time rather than at contract end, what a transition away from the MSP (to another provider or back to internal management) would require — data portability, documentation handover requirements, and any technical lock-in the MSP relationship might introduce.

### Managed Services vs. Fully Internal Operations: Trade-off Summary

| Factor | Managed Service Provider | Fully Internal IT Operations |
| --- | --- | --- |
| Upfront capability requirement | Lower — provider brings existing expertise | Higher — must build/hire specialized capability |
| Cost structure | Predictable recurring contract fee | Variable — salary, training, tooling costs |
| Institutional knowledge retention | Risk — knowledge resides partly with an external party | Retained internally, but dependent on staff retention |
| Response speed for novel/unusual issues | Governed by contracted SLA terms | Potentially faster for issues internal staff has deep system familiarity with, slower where internal expertise is genuinely lacking |
| Strategic alignment with organizational priorities | Requires deliberate governance to maintain alignment | Naturally embedded in organizational priorities |
| Flexibility to change scope quickly | Bound by contract terms | Fully flexible, bound only by internal capacity |

### Hybrid Model: Co-Managed Services

A common middle-ground pattern is co-managed services, where routine operational tasks (patching, monitoring, first-line support) are delegated to the MSP while the customer's internal IT retains direct involvement in strategic decisions, architecture changes, and business-critical incident escalations — preserving institutional knowledge and strategic control while still offloading routine operational burden. This is often a pragmatic fit for organizations (such as an LGU with a small but capable internal development team, as in a scenario where the organization has built its own custom system) that want to retain deep application-level ownership while offloading infrastructure-level operational burden to a specialized provider.

### Common Anti-Patterns

- **Vague or unmeasurable SLA terms**: Contracting for "high availability" or "prompt response" without specific, measurable definitions and defined remedies for non-compliance, leaving the customer with no effective enforcement mechanism when service falls short.
- **No verification of MSP security practices**: Granting an MSP privileged operational access without evaluating their security posture as carefully as the customer would evaluate their own — the MSP effectively becomes part of the system's attack surface and compliance boundary.
- **Total abdication of internal technical understanding**: Fully outsourcing operations without retaining sufficient internal technical literacy to evaluate whether the MSP's work is actually sound, creating a dependency where the customer cannot meaningfully assess service quality or plan a transition if needed.
- **No exit/transition plan established at contract start**: Discovering at contract renewal or termination that data export, documentation handover, or knowledge transfer was not adequately provisioned for in the original agreement, creating costly transition friction.
- **Choosing an MSP based on generic capability claims rather than stack-specific expertise**: Selecting a provider without verifying genuine, demonstrated experience with the specific database engine, cloud platform, or ERP product actually in use, discovering the expertise gap only when a non-routine technical issue arises.

**Related Topics**

- Service Level Agreement (SLA) Design and Enforcement Mechanisms
- Recovery Point Objective (RPO) and Recovery Time Objective (RTO) Planning
- Vendor and Third-Party Risk Management for Privileged Access
- Co-Managed IT Operating Models and Governance Structures
- Exit Strategy and Vendor Transition Planning for Outsourced Operations
- Public-Sector IT Outsourcing Procurement and Compliance Considerations