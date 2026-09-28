## Cosourcing and Multisourcing


### Overview

Cosourcing and multisourcing are hybrid sourcing models that sit between full internal execution and full outsourcing to a single external provider. Both models are responses to the limitations of a pure binary make-or-buy decision: cosourcing blends internal and external resources within the same function simultaneously, while multisourcing distributes the same function or product across multiple independent external providers.

### Cosourcing

#### Definition

**Cosourcing** is an arrangement in which internal staff and external provider staff jointly execute a function, sharing responsibility, tooling, and often physical or virtual workspace, rather than the function being wholly transferred or wholly retained.

**Key Points**

- Distinct from staff augmentation: cosourcing implies shared accountability for outcomes, not simply the external party supplying headcount under internal management direction.
- Distinct from full outsourcing: the organization retains direct operational involvement and decision-making authority rather than governing purely through contract/SLA.
- Commonly used for functions requiring both **deep institutional knowledge** (retained internally) and **specialized technical capability or surge capacity** (supplied externally) — internal audit, IT operations, and specialized engineering functions are frequent examples.

#### When Cosourcing Is Favored

- The function requires knowledge that is expensive or slow to transfer externally (regulatory nuance, proprietary systems knowledge) but also requires specialized skills the organization cannot economically maintain at full-time internal headcount (e.g., niche cybersecurity expertise, specialized tax jurisdictions in internal audit).
- Demand for the function is **volatile or seasonal**, making a pure internal headcount model inefficient, while a pure outsourced model would lose institutional continuity.
- The organization wants a **capability transfer or training effect** — external specialists work alongside internal staff, progressively building internal capability (sometimes an explicit contractual objective, called a **knowledge transfer clause**).

#### Cosourcing Governance Considerations

- Requires clearly defined **task-level decision rights** (which specific decisions internal staff retain versus which the external party can make independently), distinct from the broader **Sourcing Committees and Decision Rights** framework, which governs the initial arrangement rather than day-to-day task execution.
- Data access and IP boundaries must be explicit, since cosourced staff often have deep system access — this is a common audit and compliance focus area.
- TCO modeling for cosourcing must separately account for **coordination overhead** (dual reporting lines, joint planning cycles) as its own cost category, since blended teams typically carry higher per-unit coordination cost than either a fully internal or fully external team.

### Multisourcing

#### Definition

**Multisourcing** is the deliberate use of two or more independent external providers to supply the same or substitutable goods/services, rather than consolidating all volume with a single vendor.

**Key Points**

- Primary driver is **risk diversification**: eliminating single-source dependency for supply continuity, negotiating leverage, and geographic/geopolitical risk spreading.
- Distinct from **dual-sourcing** used narrowly for component supply risk — multisourcing is the broader category that also applies to services (e.g., using multiple IT service providers, multiple logistics carriers, multiple BPO firms for different process segments or geographies).
- Requires more sophisticated **vendor management infrastructure** than single-sourcing: comparative performance scorecards, standardized SLAs across providers, and volume-allocation mechanisms.

#### Multisourcing Allocation Models

| Allocation Model | Description | Typical Use Case |
| --- | --- | --- |
| Fixed split | Predetermined percentage allocated to each provider regardless of performance | Regulatory requirement for supplier diversity, or geographic mandate |
| Performance-based | Volume allocation shifts toward better-performing provider each period | Competitive tension to drive continuous improvement |
| Primary-secondary | One provider takes majority volume; secondary retained for surge/backup capacity only | Cost optimization with risk backstop |
| Geographic segmentation | Each provider serves a defined region | Logistics cost optimization, tariff/trade zone management |
| Category segmentation | Different providers assigned to different sub-categories within the same function | Specialization advantages (e.g., different IT service providers for infrastructure vs. application support) |

#### When Multisourcing Is Favored

- Single-source dependency risk is deemed unacceptable given the criticality of the good/service (see financial and supply risk triggers under **Post Decision Review Triggers**).
- The organization has sufficient volume to split without losing volume-discount economics — multisourcing below a critical volume threshold can result in losing tier pricing with both providers, a common implementation pitfall.
- Competitive tension between providers is used as an ongoing cost-control and performance-management lever.

### Illustrative Structure Comparison

```mermaid
flowchart TD
    A[Function or component to be sourced] --> B{Single provider sufficient risk profile?}
    B -->|Yes, single source acceptable| C[Single-source full or selective outsourcing]
    B -->|No, diversification required| D[Multisourcing: allocate across 2+ providers]
    A --> E{Internal knowledge retention required alongside external capability?}
    E -->|Yes| F[Cosourcing: blended internal/external team]
    E -->|No| B
    D --> G[Define allocation model: fixed, performance-based, primary-secondary, or geographic]
    F --> H[Define task-level decision rights and knowledge transfer terms]
```

### Cost and Risk Trade-offs

| Dimension | Cosourcing | Multisourcing |
| --- | --- | --- |
| Primary objective | Blend knowledge retention with specialized/surge capability | Diversify supply/execution risk across providers |
| Coordination overhead | High — joint execution requires continuous alignment | Moderate — parallel independent execution, less joint task-level coordination |
| Volume discount impact | Not typically applicable (not a volume-splitting model) | Can erode per-provider volume discounts if allocation is too fragmented |
| Vendor management complexity | Moderate — single relationship, blended team management | High — multiple contracts, multiple SLAs, comparative scorecarding |
| Typical risk mitigated | Institutional knowledge loss, skills gap | Supply continuity, negotiation leverage, geopolitical concentration |

**[Inference]** Combining both models — a cosourced core team supplemented by a multisourced pool of specialized external providers for surge work — is increasingly common in IT and professional services functions, though this compounds coordination complexity and requires mature vendor governance to execute well.

### Example

**Example**

A financial services firm cosources its internal audit function: internal auditors retain institutional knowledge of the firm's control environment and regulatory history, while a specialized external audit firm's staff work alongside them on technical areas (e.g., emerging fintech regulatory compliance) where internal expertise would be costly to maintain full-time. Separately, the same firm multisources its data center operations across two independent providers in different geographic regions, allocating 70% of workload to the primary provider and maintaining 30% with a secondary provider explicitly to preserve failover capability and negotiating leverage — two distinct hybrid sourcing decisions serving different risk objectives within the same organization.

### Related Topics

- Knowledge transfer clause design in cosourcing contracts
- Vendor scorecard design for performance-based multisourcing allocation
- Dual-sourcing and second-source qualification triggers
- Coordination cost quantification in blended TCO models
- Vendor concentration risk scoring