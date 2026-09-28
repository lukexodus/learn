## Drug Shortage Root Causes and Mitigation


### Overview

Drug shortages arise when supply cannot meet demand for a given product, disrupting patient access to necessary medications. Unlike shortages in most consumer goods markets, pharmaceutical shortages are structurally difficult to resolve quickly because manufacturing capacity cannot be rapidly added (regulatory approval is required for new sites or process changes) and substitution is constrained by clinical equivalence requirements. Understanding shortage root causes requires examining the structural characteristics of the supply chain tiers discussed elsewhere in this chapter, since shortages typically originate from vulnerabilities at specific points in that structure rather than from a single universal cause.

### Root Cause Categories

```mermaid
flowchart TD
    SHORTAGE[Drug Shortage] --> MFG[Manufacturing
Quality Issues]
    SHORTAGE --> CAP[Capacity
Constraints]
    SHORTAGE --> RAW[Raw Material/API
Supply Disruption]
    SHORTAGE --> ECON[Economic/Market
Factors]
    SHORTAGE --> REG[Regulatory
Actions]
    SHORTAGE --> DEMAND[Unanticipated
Demand Surge]

    MFG --> M1[Facility Shutdown
for Remediation]
    CAP --> C1[Limited Manufacturer
Count for Product]
    RAW --> R1[Single-Source API
Disruption]
    ECON --> E1[Low Margin Deters
Capacity Investment]
    REG --> R2[Import Alert/
Warning Letter]
    DEMAND --> D1[Public Health
Event Driven Spike]
```

### Manufacturing Quality Issues

**Key Points**

- Facility-level GMP deficiencies identified during regulatory inspection can result in production shutdowns, remediation periods, or import alerts that halt supply from that site while corrective action is underway.
- [Inference] Because a single facility often supplies a substantial share of the market for a given product — particularly for older, lower-margin generic products with few manufacturers — a quality issue at one site can have outsized market impact relative to the size of that single facility's output.
- Remediation timelines for facility-level GMP issues are often measured in months to years, since corrective action must be verified through follow-up inspection before production can fully resume, creating an extended shortage window even after the underlying issue is identified and addressed.

### Capacity Constraints and Market Structure

**Example**

A generic sterile injectable drug manufactured by only two or three companies industry-wide is structurally more vulnerable to shortage than a widely-manufactured oral tablet, because a single manufacturer's production disruption removes a much larger proportion of total market supply — this reflects the same market concentration dynamic discussed in generic supply chain structures, where thin margins on older generic products discourage the redundant manufacturing capacity investment that would otherwise buffer against single-site disruptions.

**Key Points**

- Low-margin generic sterile injectables are disproportionately represented in shortage statistics [Inference] likely because the economics of maintaining redundant manufacturing capacity are least favorable for these products relative to their price point, discouraging the multi-sourcing that provides natural resilience in higher-margin categories.
- Complex manufacturing processes (sterile fill-finish, biologics) have fewer capable manufacturers globally than simpler oral solid dosage forms, narrowing the pool of alternate suppliers available during a disruption.

### Raw Material and API Supply Disruption

**Key Points**

- As discussed in the API, intermediate, and excipient tiers, upstream disruptions propagate downstream — an API manufacturing disruption can simultaneously affect multiple finished drug product manufacturers sourcing from that same API supplier.
- Geographic concentration of API manufacturing in a limited number of regions globally means that regional disruptions (natural disasters, geopolitical events, environmental regulatory actions) can have supply chain effects disproportionate to the apparent redundancy suggested by the number of finished-dose manufacturers.
- [Unverified] The degree of geographic concentration in global API manufacturing for specific therapeutic categories varies and is subject to change as manufacturing capacity shifts geographically over time; current concentration levels for a specific API should be verified against up-to-date industry or regulatory sourcing data rather than assumed from historical patterns.

### Regulatory Action as a Shortage Trigger

```mermaid
flowchart LR
    INSPECT[Regulatory
Inspection] --> FINDING{Significant
Deficiency Found?}
    FINDING -->|Yes| ACTION[Warning Letter /
Import Alert /
Consent Decree]
    FINDING -->|No| CONTINUE[Continued
Production]
    ACTION --> HALT[Production Halted
or Restricted]
    HALT --> REMEDIATE[Remediation Period]
    REMEDIATE --> REINSPECT[Follow-up
Inspection]
    REINSPECT -->|Passed| RESUME[Production Resumes]
    REINSPECT -->|Failed| REMEDIATE
```

This is the same change-control and site-locking structure discussed in regulatory site locking and change control filings, viewed from its disruptive rather than planned-change angle: a regulatory finding effectively forces an unplanned site status change, and the same prior-approval logic that governs planned changes also governs the conditions under which production may resume.

### Economic and Market Factors

**Key Points**

- Reimbursement and procurement models that emphasize lowest-price contracting can create market dynamics where manufacturers exit low-margin product lines rather than invest in facility upgrades or redundant capacity, [Inference] though the extent to which pricing policy directly causes shortages versus correlating with other structural vulnerabilities (e.g., older manufacturing technology, generic market concentration) is debated among health policy researchers and not established with the same certainty as the manufacturing and API-related causes above.
- Group Purchasing Organization contracting structures, discussed in wholesaler and pharmacy distribution tiers, can concentrate purchasing volume with a small number of "winning" suppliers, which [Inference] may reduce the number of active manufacturers a health system has ready access to if that winning supplier experiences a disruption, though this trade-off exists alongside the cost-savings benefit such contracting is intended to provide.

### Mitigation Strategies by Supply Chain Tier

| Tier | Mitigation Approach |
| --- | --- |
| API/Raw Material | Dual or multi-sourcing qualification; safety stock sized to qualification lead time |
| Manufacturing/CDMO | Redundant site qualification; comparability protocols to speed future site additions (see regulatory site locking and change control filings) |
| Finished Product | Strategic stockpiling for critical/essential medicines; demand signal sharing with distributors |
| Distribution | Allocation protocols during constrained supply; transparent communication to dispensers |
| Regulatory | Expedited review pathways for shortage-mitigating supplements; flexibility provisions during declared shortages |

### Regulatory and Policy Mitigation Mechanisms

**Key Points**

- Regulatory agencies maintain formal drug shortage reporting requirements, obligating manufacturers to notify the agency of anticipated supply disruptions in advance where possible, enabling proactive mitigation (e.g., facilitating alternate supplier review, permitting temporary importation from other approved markets).
- Expedited review of supplements related to shortage mitigation (e.g., a Prior Approval Supplement to qualify an additional manufacturing site) can be prioritized ahead of routine review queues during an active or anticipated shortage.
- Temporary importation policies allow drug products approved in another jurisdiction, but not the affected market, to be imported to address a critical shortage, subject to case-by-case regulatory authorization.
- [Inference] These mechanisms address shortage response speed but do not resolve the underlying structural vulnerabilities (market concentration, thin margins on affected product categories) that make certain products shortage-prone in the first place, meaning recurrent shortages of the same product categories over time remain a documented pattern despite these tools.

### Manufacturer-Level Resilience Strategies

1. **Dual-sourcing critical inputs**: qualifying a second API or intermediate supplier proactively rather than only after a disruption, accepting the qualification cost as insurance against continuity risk
2. **Geographic site diversification**: distributing manufacturing across multiple regions to reduce exposure to a single regulatory jurisdiction's or region's disruption
3. **Safety stock policies calibrated to qualification lead time**: sizing buffer inventory not to average demand variability alone, but to the time realistically required to qualify and bring an alternate source online
4. **Comparability protocols and pre-negotiated change pathways**: reducing the regulatory lead time needed to activate an alternate site or supplier when a primary source is disrupted

### Common Structural Pitfalls

- Treating shortage mitigation as solely a regulatory or policy problem, when much of the underlying vulnerability originates in commercial sourcing decisions made well before any shortage event
- Underestimating how GPO/PBM contracting concentration (see wholesaler and pharmacy distribution tiers) can inadvertently narrow effective supplier diversity even when multiple manufacturers technically exist for a product
- Assuming temporary importation or expedited review mechanisms can resolve a shortage as quickly as the regulatory process allows, without accounting for the additional lead time required for the alternate supplier's product to actually reach distribution
- Failing to distinguish between shortage causes that are addressable through supply chain design (dual-sourcing, safety stock) versus those rooted in market economics (margin structure discouraging capacity investment), which require different types of intervention

**Related Topics**

- API and intermediate multi-sourcing qualification timelines
- Prior Approval Supplement expedited review pathways during shortages
- Temporary importation policy mechanisms for critical shortages
- Generic drug market concentration and margin structure analysis
- Strategic national stockpile design for essential medicines
- GPO contracting structures and supplier diversity trade-offs