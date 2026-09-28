## Cloud Migration TCO Case Study


### Overview

This case study examines a Total Cost of Ownership (TCO) analysis for a mid-sized company evaluating migration of its on-premise data center infrastructure to a public cloud provider. Cloud migration is one of the most common contemporary applications of formal TCO/Make-or-Buy methodology in IT contexts, since it directly parallels the traditional Make-or-Buy question — "Make" (continue operating owned infrastructure) versus "Buy" (consume infrastructure as a service) — while introducing IT-specific cost categories (licensing models, egress fees, elasticity value) not present in traditional manufacturing Make-or-Buy decisions.

### Case Background

**Company profile**: A mid-sized software company operates 40 physical servers across two on-premise data centers, supporting its core SaaS application and internal systems.

**Decision trigger**: The company's primary data center lease is expiring in 14 months, and the server hardware refresh cycle (5-year replacement schedule) is due within the same window — creating a natural decision point to evaluate cloud migration rather than renewing the lease and refreshing hardware.

**Candidate approach**: Migration to a public cloud Infrastructure-as-a-Service (IaaS) provider, with a phased application-by-application migration over 12 months.

### Step 1: Establish the On-Premise Baseline TCO

| Cost Element | Annual On-Premise Cost | Notes |
| --- | --- | --- |
| Hardware depreciation (amortized) | $310,000 | 40 servers plus networking/storage, 5-year depreciation schedule |
| Data center lease and facilities (power, cooling, physical security) | $425,000 | Two facilities |
| IT operations staff (infrastructure team, allocated) | $540,000 | 4 FTE fully loaded |
| Software licensing (OS, virtualization, monitoring) | $95,000 | Perpetual and annual license mix |
| Maintenance and support contracts | $120,000 | Hardware vendor support agreements |
| Disaster recovery (secondary site costs) | $180,000 | Partial redundancy, not full DR |
| Network connectivity (dedicated circuits) | $65,000 |  |
| **Total Annual On-Premise TCO** | **$1,735,000** |  |

**Upcoming capital requirement**: Hardware refresh due within 14 months, estimated at $1.55M for equivalent-capacity replacement, plus lease renewal negotiation for continued facility use.

### Step 2: Model Cloud TCO Components

Cloud TCO introduces cost categories that don't map directly onto on-premise line items, requiring careful mapping to avoid both under- and over-counting:

| Cost Element | Annual Estimated Cloud Cost | Notes |
| --- | --- | --- |
| Compute (reserved + on-demand instance mix) | $480,000 | Reserved instances for baseline load, on-demand for peak |
| Storage (block, object, backup) | $95,000 |  |
| Data egress fees | $42,000 | Frequently underestimated cost category; scales with external data transfer volume |
| Managed database services | $110,000 | Replaces portion of on-premise database licensing and DBA labor |
| Networking (VPC, load balancers, CDN) | $58,000 |  |
| Cloud-native monitoring and security tooling | $65,000 |  |
| Reduced IT operations staff (allocated) | $310,000 | 2 FTE fully loaded — role shifts from hardware ops toward cloud architecture/FinOps |
| Migration/transition cost (one-time, amortized over 3 years) | $95,000/year equivalent | $285,000 total migration cost |
| Training and cloud certification for retained staff | $18,000 |  |
| **Total Annual Cloud TCO (steady state)** | **$1,273,000** |  |

Data egress fees deserve particular attention: many cloud TCO analyses are criticized in industry practice for underestimating this cost category, since egress pricing structures can create unexpectedly high costs for data-intensive or multi-cloud architectures — a pattern independent of any single provider's specific published pricing. [Inference — this is a commonly cited pattern in cloud economics literature rather than a claim about any specific provider's current rates, which should be verified directly against current published pricing at analysis time]

### Step 3: Incorporate Capital Avoidance and the Elasticity Value

```mermaid
flowchart TD
    A[Cloud Migration TCO Decision] --> B[On-Premise Path: Renew Lease and Refresh Hardware]
    A --> C[Cloud Path: Migrate to IaaS]
    B --> D[Requires 1.55M Capital Refresh Plus Lease Renewal]
    C --> E[Requires 285K One-Time Migration Cost]
    D --> F[5-Year TCO Comparison]
    E --> F
    F --> G{Capital Avoidance and Elasticity Value Included?}
    G -- Yes --> H[Cloud TCO Advantage Increases]
    G -- No --> I[Comparison Understates Cloud Value]
```

Two dimensions require explicit modeling beyond the steady-state annual comparison:

- **Capital avoidance**: The on-premise path requires a $1.55M hardware refresh investment that the cloud path avoids entirely, converting a large upfront capital expenditure into predictable operating expenditure — a factor that must be captured in the discounted multi-year comparison, not just the annual run-rate comparison.
- **Elasticity/scalability value**: The on-premise baseline is provisioned for peak capacity year-round, while cloud's on-demand/elastic model allows paying only for actual peak usage during demand spikes. For this company's seasonal SaaS usage pattern (approximately 30% higher demand during a known quarterly peak), this elasticity has quantifiable value beyond the direct compute cost line, though the case team treats this conservatively as already reflected in the blended reserved/on-demand instance cost estimate above rather than double-counting it as a separate benefit line. [Inference — treatment of elasticity value varies by analytical convention; some TCO frameworks model it as a separate risk-avoidance benefit rather than folding it into blended unit cost]

### Step 4: Five-Year Discounted TCO Comparison

$$TCO_{OnPrem} = C_{capex,refresh} + \sum_{t=1}^{5} \frac{C_{annual,onprem}}{(1+r)^t}$$



$$TCO_{Cloud} = C_{migration} + \sum_{t=1}^{5} \frac{C_{annual,cloud}}{(1+r)^t}$$

Using an 8% discount rate:

$$TCO_{OnPrem} = \$1{,}550{,}000 + \sum_{t=1}^{5} \frac{\$1{,}735{,}000}{(1.08)^t} \approx \$1{,}550{,}000 + \$6{,}928{,}000 \approx \$8{,}478{,}000$$



$$TCO_{Cloud} = \$285{,}000 + \sum_{t=1}^{5} \frac{\$1{,}273{,}000}{(1.08)^t} \approx \$285{,}000 + \$5{,}083{,}000 \approx \$5{,}368{,}000$$

Under this constructed 5-year comparison, cloud migration shows a substantial TCO advantage, driven primarily by capital avoidance and the reduced infrastructure operations headcount requirement. [Inference — illustrative figures for this case study; actual comparative outcomes are highly sensitive to workload characteristics, egress volume, instance-type selection, and negotiated reserved-instance discounts, all of which must be independently modeled and validated against current provider pricing for any real analysis]

### Step 5: Risk and Non-Financial Considerations

- **Vendor lock-in risk**: Migrating to a single cloud provider's managed services (particularly proprietary managed database and platform services) can create switching costs analogous to the vendor lock-in concern explicitly flagged in UK government TCO guidance — mitigated in this case by favoring more portable, open-standard service configurations where feasible, at a modest cost premium over the most proprietary-optimized configuration.
- **Data sovereignty and compliance**: If the company serves customers in jurisdictions with data localization requirements, cloud region selection and potential multi-region architecture must be factored into both cost and compliance risk assessment.
- **Skills transition risk**: The reduction from 4 to 2 infrastructure FTEs assumes successful retraining/transition of retained staff toward cloud architecture and FinOps skills; failure to execute this transition well could result in either understaffing risk or unplanned external consulting costs.
- **Security and shared responsibility model**: Cloud migration shifts certain security responsibilities to the provider under a shared-responsibility model, requiring the retained team to build new competency in cloud-specific security configuration rather than traditional physical/network security.

### Outcome

Based on the favorable multi-year TCO comparison, avoided capital expenditure, and manageable risk profile (subject to the mitigations above), the company proceeds with a phased 12-month migration, application-by-application, timed to complete migration of the highest-priority workloads before the data center lease expiration deadline, with the final legacy on-premise decommissioning completed shortly after lease expiration to avoid double-running costs beyond the minimum necessary transition overlap.

### Key Lessons from This Case

- **Cloud TCO requires cost-category remapping, not direct line-item substitution**: On-premise and cloud cost structures don't correspond one-to-one; categories like data egress fees have no clean on-premise analog and are easily omitted if the analysis simply tries to match existing budget line items.
- **Capital avoidance is frequently the deciding factor**: As in other TCO comparisons in this curriculum, converting a large capital refresh requirement into avoided capital expenditure is often the single most influential number in the multi-year comparison.
- **A hardware refresh cycle or lease expiration is a natural decision-forcing event**: This case illustrates how cloud migration business cases are frequently triggered by an approaching capital or contractual decision point rather than initiated speculatively.
- **Vendor lock-in and skills-transition risk deserve explicit treatment**: These are qualitative but material risk factors that a purely financial TCO comparison can understate if not deliberately incorporated into the decision narrative.

### Related Topics

- Vendor Lock-In and Exit/Transition Cost Planning
- FinOps and Cloud Cost Management Practices
- Data Egress Fee Structures and Multi-Cloud Cost Modeling
- Capital Avoidance Analysis in Make-or-Buy Capacity Decisions
- Data Sovereignty and Localization Requirements in Cloud Architecture
- Shared Responsibility Model for Cloud Security
- IT Workforce Skills Transition Planning