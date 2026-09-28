## Software as a Service vs Self-Hosted


### Overview

Software as a Service (SaaS) versus Self-Hosted is a deployment-model decision within the broader make-or-buy analysis: given that a software capability will be acquired (bought) or built, should it run on vendor-managed cloud infrastructure accessed as a subscription service, or should the organization deploy and operate the software on infrastructure it controls (on-premises data center or organization-managed cloud instances)? This decision applies to both COTS products and custom-built applications, since even custom software can be self-hosted or deployed to managed cloud platforms.

### Defining the Two Models

**Software as a Service (SaaS)**

- Vendor hosts, operates, patches, and scales the application; the customer accesses it via browser or API
- Pricing typically subscription-based (per-seat, per-usage, or tiered)
- Vendor controls infrastructure, uptime, and release cadence
- Multi-tenant architecture is common, meaning the customer shares underlying infrastructure with other tenants (with logical data isolation)

**Self-Hosted**

- The organization deploys the software on its own infrastructure — physical data centers, private cloud, or customer-managed cloud accounts (IaaS)
- The organization is responsible for provisioning, scaling, patching, backup, and disaster recovery
- Single-tenant by nature; the organization owns the deployment environment entirely
- May apply to COTS software (vendor licenses the software but the customer runs it) or custom-built software

### Comparative Analysis

| Dimension | SaaS | Self-Hosted |
| --- | --- | --- |
| Infrastructure responsibility | Vendor-managed | Organization-managed |
| Upfront capital expense | Low to none | Potentially high (hardware, data center, licenses) |
| Cost structure | Operating expense (OpEx), recurring subscription | Mix of CapEx and OpEx depending on infrastructure choice |
| Scalability | Vendor-managed elasticity | Organization must provision and manage scaling |
| Patching and updates | Automatic, vendor-controlled cadence | Organization-scheduled, full control over timing |
| Data residency and sovereignty | Constrained by vendor's data center locations and jurisdiction | Fully controllable by the organization |
| Customization depth | Limited to vendor-exposed configuration/APIs | Full control (especially if also custom-built) |
| Uptime/reliability ownership | Vendor SLA-backed | Organization's own operational maturity determines reliability |
| Security responsibility | Shared responsibility model — vendor secures infrastructure, customer secures access/config | Organization bears full security responsibility |
| Internet dependency | Requires reliable connectivity to vendor endpoints | Can operate on isolated/air-gapped networks if required |
| Compliance fit | Depends on vendor certifications (SOC 2, ISO 27001, FedRAMP, HIPAA, etc.) | Can be purpose-built to exact regulatory requirements |

```mermaid
flowchart TD
    A["Software Capability Selected
(Build or Buy)"] --> B{"Regulatory or data
sovereignty constraints?"}
    B -- Strict --> C["Self-Hosted likely required"]
    B -- Flexible --> D{"Internal infrastructure
team capacity available?"}
    D -- Limited --> E["Favor SaaS"]
    D -- Available --> F{"Is deep customization
or integration control needed?"}
    F -- Yes --> G["Favor Self-Hosted"]
    F -- No --> H["SaaS likely lower TCO"]
```

### TCO Modeling: SaaS vs Self-Hosted

$$TCO_{SaaS} = C_{subscription} \cdot n_{years} + C_{implementation} + C_{integration} + C_{data\_egress\_exit}$$



$$TCO_{self-hosted} = C_{infrastructure} + C_{licenses} + C_{ops\_staff} + C_{patching\_security} + C_{disaster\_recovery} + C_{depreciation}$$

- $C_{subscription}$ in SaaS models frequently scales with usage (seats, API calls, storage), which can produce cost growth that outpaces headcount or usage growth assumptions made at initial contract signing.
- $C_{ops\_staff}$ in self-hosted models includes systems administration, database administration, and on-call incident response — costs that exist regardless of software license type but are absorbed by the vendor under SaaS.
- $C_{disaster\_recovery}$ under self-hosting requires the organization to build and test its own backup, failover, and business-continuity capability, whereas SaaS vendors typically bundle this into the base service.
- [Inference] Self-hosted deployments often show a lower long-run TCO at very large scale (where per-unit infrastructure cost falls below vendor subscription pricing), but the breakeven point depends heavily on organizational scale, operational maturity, and negotiated vendor pricing, and should be modeled per case.

### Worked Example: Email and Collaboration Platform

An organization with 2,000 employees evaluates email/collaboration infrastructure.

1. **SaaS option**: Cloud-hosted productivity suite at $12/user/month ($288,000/year), including vendor-managed security, uptime SLA, and automatic feature updates.
2. **Self-hosted option**: On-premises mail server software with perpetual licensing (~$400,000 initial) plus a dedicated infrastructure team (2 FTE, ~$260,000/year fully loaded) for patching, backup, and uptime management, plus hardware refresh every 4–5 years (~$150,000 per cycle).

**Key Points**

- SaaS shifts capital expenditure into predictable operating expenditure, which is often preferred for budgeting predictability and reduces the need for specialized infrastructure staff.
- Self-hosting becomes more attractive when data sovereignty regulations mandate on-premises storage, or when the organization already maintains substantial infrastructure capability that would otherwise sit underutilized.
- [Unverified] The specific cost figures are illustrative estimates for demonstrating the framework, not benchmarked market pricing.

### Hybrid and Intermediate Models

- **Private cloud / managed hosting**: The organization deploys software on dedicated cloud infrastructure (its own IaaS account) rather than a shared multi-tenant SaaS environment, retaining more control while avoiding physical data center ownership
- **Bring Your Own Cloud (BYOC)**: Some vendors allow customers to run vendor software inside the customer's own cloud account, combining SaaS-like operational simplicity with self-hosted-style data residency control
- **On-premises SaaS-equivalent**: Vendor-provided software packaged for self-hosted deployment (e.g., containerized/Kubernetes-based distributions) intended to replicate SaaS convenience within customer-controlled infrastructure

### Risk Considerations

- **Vendor outage dependency**: SaaS availability is entirely dependent on the vendor's infrastructure reliability and incident response; the organization has no direct remediation capability during a vendor-side outage
- **Data portability and exit cost**: SaaS contracts should be evaluated for data export capabilities and format compatibility to avoid vendor lock-in; this exit cost should be explicitly included in TCO comparisons as $C_{data\_egress\_exit}$
- **Shared responsibility gaps**: In SaaS's shared responsibility security model, misconfiguration on the customer side (e.g., access controls, single sign-on integration) remains the customer's liability even though the vendor secures the underlying infrastructure
- **Self-hosted staffing risk**: Self-hosted deployments concentrate operational knowledge in internal staff; turnover in a small infrastructure team can create continuity risk comparable to key-person risk in custom software development

**Next Steps**

- Total Cost of Ownership (TCO) Modeling for Cloud vs On-Premises Infrastructure
- Data Sovereignty and Regulatory Compliance in Cloud Deployment
- Shared Responsibility Model for Cloud Security
- Vendor SLA (Service Level Agreement) Evaluation
- Disaster Recovery and Business Continuity Planning
- Commercial Off-the-Shelf vs Custom Development
- Vendor Lock-In and Data Portability Risk Assessment