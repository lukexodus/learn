## Shared Services Center Design Decisions


### Overview

Shared Services Center Design Decisions address an internal alternative within the make-or-buy spectrum: rather than choosing purely between fully decentralized in-house functions and fully external outsourcing, an organization can consolidate common support functions (finance, HR, IT support, procurement) from across multiple business units or geographies into a single internal shared services center that serves the entire organization. This represents a distinct architectural choice — centralization without externalization — that captures some efficiency benefits associated with outsourcing (economies of scale, standardization) while retaining functions as directly employed internal capability.

### Positioning Shared Services in the Make-or-Buy Framework

Shared services centers occupy a specific position relative to the broader sourcing spectrum:

- **Versus fully decentralized in-house**: Consolidates redundant function capacity spread across business units into a single, standardized, higher-scale internal operation, capturing efficiency gains without losing direct employment control
- **Versus full outsourcing**: Retains functions as internal capability and institutional knowledge, avoiding third-party dependency, while still pursuing standardization and scale efficiency benefits
- **Often paired with selective outsourcing**: Many organizations combine a shared services center for retained functions with outsourcing for specific components within those functions (e.g., a shared finance services center that itself outsources specialized tax preparation)

```mermaid
flowchart TD
    A["Multiple Business Units
with Redundant Support
Functions"] --> B{"Consolidation
opportunity identified?"}
    B -- Yes --> C{"Retain as internal
capability or
externalize?"}
    C -- "Retain internal" --> D["Shared Services
Center (SSC)"]
    C -- "Externalize" --> E["Business Process
Outsourcing (BPO)"]
    D --> F{"Any sub-functions
better suited to
external specialists?"}
    F -- Yes --> G["Hybrid: SSC core +
Selective Outsourcing
for Specific Components"]
    F -- No --> H["Fully Consolidated
Internal SSC"]
```

### Key Design Decisions for Shared Services Centers

**Scope Definition**

- Which functions to consolidate (finance, HR, IT support, procurement, or a subset) and at what depth (fully transactional processing only, versus including some judgment-based or advisory work)
- Whether to pursue a single multi-functional shared services center or separate centers per function

**Location Strategy**

- Whether the shared services center is located domestically, in a lower-cost region (a captive offshore/nearshore center, distinct from third-party outsourcing since the staff remain organizational employees), or distributed across multiple locations
- Trade-offs mirror those in offshore/nearshore outsourcing decisions (cost, time zone alignment, talent availability) but with the added consideration that staff remain direct organizational employees rather than a third-party vendor's workforce

**Governance Structure**

- Reporting relationships between the shared services center and the business units it serves, balancing standardization goals against business-unit-specific needs
- Service level agreements (SLAs) between the shared services center and internal "customers" (business units), even though both are part of the same organization
- Funding model: whether the shared services center operates as a cost center absorbed centrally, or charges back costs to business units based on usage (a chargeback model)

**Technology and Process Standardization**

- Degree to which the shared services center imposes standardized processes and systems across previously distinct business unit practices, which drives efficiency gains but may require change management investment to overcome business unit resistance

### TCO Modeling: Shared Services Center vs Decentralized vs Outsourced

$$TCO_{decentralized} = \sum_{i=1}^{k} \left(C_{staff,i} + C_{systems,i} + C_{redundant\_process\_inefficiency,i}\right)$$



$$TCO_{SSC} = C_{consolidation\_transition} + \sum_{t=1}^{n}\left(C_{SSC\_staff,t} + C_{standardized\_systems,t} + C_{governance\_overhead,t}\right)$$



$$TCO_{outsourced} = \sum_{t=1}^{n} C_{BPO\_fees,t} + C_{internal\_oversight,t} + C_{knowledge\_externalization\_risk}$$

- $C_{redundant\_process\_inefficiency,i}$ in the decentralized model, summed across $k$ business units, captures the inefficiency of maintaining separate, non-standardized processes, systems, and staffing for the same underlying function across multiple units — this is the primary cost driver that shared services consolidation targets.
- $C_{consolidation\_transition}$ in the SSC model reflects the one-time cost of migrating processes, retraining staff, and standardizing systems during the consolidation effort, which can be substantial and should be weighed against the projected ongoing efficiency gains.
- $C_{knowledge\_externalization\_risk}$ in the outsourced comparison reflects that full outsourcing, unlike an SSC, moves institutional knowledge outside the organization entirely — a distinction relevant when comparing SSC and outsourcing as alternative paths to achieving similar scale efficiencies.
- [Inference] Shared services centers often capture a substantial portion of the efficiency benefits associated with outsourcing (standardization, scale, reduced redundant headcount) while avoiding the institutional knowledge externalization and vendor dependency risks of full outsourcing, making SSCs an attractive middle path for organizations wanting efficiency gains without full externalization, though realizing these benefits depends heavily on execution quality during the consolidation transition and the organization's change management capability.

### Worked Example: Multi-Business-Unit Finance Function Consolidation

An organization with five semi-autonomous business units, each maintaining separate finance/accounting staff and processes, evaluates consolidation into a shared services center.

1. **Decentralized baseline**: Each business unit maintains its own accounts payable, accounts receivable, and financial reporting staff, using different systems and processes, resulting in redundant headcount and inconsistent reporting standards across units, estimated combined cost of ~$4.2 million/year across all five units.
2. **Shared Services Center option**: Consolidating transactional finance functions (accounts payable, accounts receivable, routine reporting) into a single shared services center serving all five business units, with standardized systems and processes, estimated at ~$2.9 million/year post-transition (after a one-time transition investment of ~$600,000), while each business unit retains a smaller finance business partner function for unit-specific strategic financial analysis.

**Key Points**

- Consolidating redundant transactional functions across business units into a shared services center frequently captures significant efficiency gains through reduced headcount redundancy, standardized systems, and process consistency.
- Retaining a smaller finance business partner function within each business unit helps preserve unit-specific strategic financial support that a fully centralized, standardized shared services model may not adequately address.
- [Unverified] The specific cost figures are illustrative estimates for demonstrating the framework, not benchmarked outcomes, and actual consolidation savings vary substantially by the degree of pre-existing process fragmentation and execution quality during transition.

### Governance and Change Management Considerations

- **Internal SLA design**: Even though both parties are internal to the organization, establishing clear service level expectations between the shared services center and the business units it serves helps maintain accountability and service quality similar to an external vendor relationship
- **Change management for standardization**: Business units accustomed to their own processes may resist standardization; structured change management, clear communication of benefits, and phased transition approaches help manage this resistance
- **Chargeback model design**: If adopting a chargeback funding model, the allocation methodology (e.g., per-transaction, per-headcount, flat allocation) should be transparent and perceived as fair by business units to avoid ongoing governance friction
- **Career pathing for shared services staff**: Consolidated shared services roles can sometimes be perceived as less strategically visible than embedded business unit roles; deliberate career development pathways help with talent retention within the shared services function

### Risk Considerations

- **Standardization versus business unit needs tension**: Aggressive standardization efficiency gains can come at the cost of reduced responsiveness to legitimate business-unit-specific needs, requiring careful scope boundaries on what remains standardized versus what retains flexibility
- **Transition execution risk**: Shared services consolidations involve significant organizational change, system migration, and process redesign; poor execution can result in service disruptions, reduced quality, or failure to realize projected efficiency gains during the transition period
- **Talent retention during consolidation**: Business unit staff facing role consolidation or relocation to a shared services center may experience morale or retention challenges, requiring proactive workforce transition planning
- **Governance ambiguity risk**: Without clear internal SLAs and escalation processes, shared services arrangements can suffer from ambiguous accountability when service quality issues arise, since both parties are internal and may lack the contractual clarity that governs external vendor relationships
- [Inference] Organizations with highly fragmented, inconsistent pre-existing processes across business units tend to realize the largest efficiency gains from shared services consolidation, while organizations with already reasonably standardized and efficient decentralized operations may find the transition cost and change management burden outweigh the incremental efficiency benefit, though this depends heavily on the specific starting conditions of each organization.

**Next Steps**

- Finance and Accounting Outsourcing
- Human Resources and Payroll Outsourcing
- Offshore and Nearshore Development Teams
- Total Cost of Ownership (TCO) Modeling for Business Support Functions
- Change Management Strategies for Organizational Consolidation
- Service Level Agreement (SLA) Design for Internal Service Relationships