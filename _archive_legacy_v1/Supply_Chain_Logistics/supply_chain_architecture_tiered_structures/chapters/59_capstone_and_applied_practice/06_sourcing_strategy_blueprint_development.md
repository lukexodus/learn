## Sourcing Strategy Blueprint Development


### Purpose and Scope

A sourcing strategy blueprint is the category-level or component-level decision document that translates upstream analytical outputs — tier map structure, supplier classification/segmentation, concentration-criticality scores, and network design constraints — into an actionable, time-phased sourcing plan: which suppliers to use, in what proportion, under what commercial terms, and with what contingency provisions. Where network design determines the *physical* footprint (facilities and flows), the sourcing strategy blueprint determines the *commercial and relational* footprint (which supplier entities occupy which nodes in that footprint, and how that supplier base should evolve).

This is typically the terminal, decision-ready artifact of the capstone sequence: it is the document presented to category management and executive sourcing committees for approval and execution, consolidating every prior analytical exercise into a specific set of sourcing actions.

### Core Blueprint Components

**Key Points**

- **Category/component scope definition** — precise boundary of what the blueprint governs (a single component, a component family, or a full sourcing category)
- **Current-state summary** — condensed tier map, classification, and concentration/criticality findings for the in-scope category
- **Target sourcing structure** — desired number of suppliers, geographic distribution, and tier configuration
- **Segmentation-driven engagement model** — differentiated commercial approach by Kraljic quadrant (strategic/bottleneck/leverage/non-critical)
- **Transition roadmap** — phased plan and timeline to move from current-state to target-state
- **Contingency and exit provisions** — dual-source activation triggers, safety stock policy, contract exit/renewal terms
- **Governance and review cadence** — ownership, KPIs, and re-evaluation triggers

### Strategy Archetypes by Segment

The Kraljic segmentation established during supplier classification directly drives the default sourcing strategy archetype selected for each category in the blueprint:

```mermaid
flowchart TD
    A[Kraljic Segment from Classification] --> B{Strategic}
    A --> C{Bottleneck}
    A --> D{Leverage}
    A --> E{Non-critical}
    B --> B1[Partnership / Joint Development<br/>Long-term contracts, shared roadmaps]
    C --> C1[Supply Assurance<br/>Buffer stock, dual-source qualification, long lead-time contracts]
    D --> D1[Competitive Leverage<br/>Periodic re-bidding, spend consolidation]
    E --> E1[Process Efficiency<br/>Catalog/PO automation, minimal management overhead]
```

- **Strategic suppliers:** Blueprint calls for multi-year agreements, joint technology roadmaps, and often equity-adjacent or co-investment arrangements; sourcing risk here is managed through relationship depth rather than pure diversification, since alternatives may not exist or take years to qualify.
- **Bottleneck suppliers:** Blueprint prioritizes supply assurance over cost — increased buffer stock, pre-qualified backup suppliers even at cost premium, and long-term capacity reservation contracts.
- **Leverage suppliers:** Blueprint uses the firm's buying power — competitive bidding cycles, volume consolidation across business units, and standard commercial terms.
- **Non-critical suppliers:** Blueprint minimizes transaction overhead — procurement card usage, catalog ordering, vendor-managed inventory where feasible.

### Target Sourcing Structure Design

#### 1. Supplier Count and Diversification Targets

Directly informed by the concentration metrics (HHI) and criticality scores from the earlier assessment: the blueprint sets explicit numeric targets rather than a general "diversify" statement.

**Example**

For a Priority-1 node identified in the concentration-criticality exercise (HHI 0.71, single-region geographic cluster), a blueprint target might specify: *"Reduce component-level HHI to below 0.35 within 18 months via qualification of a second supplier in a distinct geographic region; interim safety stock increased to 45 days of supply during transition."* This converts an abstract risk score into a measurable, time-bound commercial target.

#### 2. Geographic Distribution Targets

Building on network design's regionalization scenarios, the blueprint specifies target geographic mix (e.g., "no single country to exceed 50% of category spend") to directly counter the geographic concentration risk identified upstream.

#### 3. Tier Configuration Decisions

Whether to source certain inputs at Tier 1 directly (disintermediating a distributor) or continue via an intermediary, based on the tier-type findings from supplier classification (producer vs. pass-through intermediary nodes).

### Transition Roadmap Construction

```mermaid
flowchart LR
    A[Current State<br/>Single-source, HHI 0.71] --> B[Phase 1: Qualify Alt Supplier<br/>0-6 months]
    B --> C[Phase 2: Dual-Run Volume Split<br/>6-12 months]
    C --> D[Phase 3: Target State Steady Run<br/>12-18 months]
    D --> E[Ongoing: Quarterly Concentration Review]
```

Each phase in the roadmap typically specifies:

- Volume allocation percentage by phase
- Qualification/certification milestones and gate criteria
- Cost impact during transition (dual-qualification costs, potential premium pricing during ramp-up)
- Risk exposure during transition (a mid-transition state can be temporarily riskier than either the fully current or fully target state, and should be explicitly flagged rather than assumed monotonically improving)

### Contingency and Governance Provisions

#### 1. Trigger-Based Contingency Activation

Rather than static contracts, blueprints for strategic/bottleneck categories typically define explicit trigger conditions for activating pre-qualified backup suppliers or increasing buffer stock — tied to the same signals used in classification re-review triggers (financial distress indicators, geopolitical events, natural hazard alerts for geographically clustered suppliers).

#### 2. KPI and Review Cadence

| Metric | Target | Review Frequency |
| --- | --- | --- |
| Category HHI | < 0.35 | Quarterly |
| Single-source component count | 0 for Strategic/Bottleneck segments | Quarterly |
| Supplier financial health flags | 0 unresolved "distressed" flags | Monthly |
| Buffer stock coverage (Bottleneck) | ≥ target days-of-supply | Monthly |
| Geographic concentration (max single-region %) | Per network design target | Semi-annual |

### Output: Blueprint Summary Template

| Section | Content |
| --- | --- |
| Category/Component | Cathode materials (linked to Focal Product SKU-4471) |
| Current Segment | Bottleneck (high risk, moderate spend) |
| Current HHI / Priority | 0.71 / Priority 1 |
| Target Structure | 2 qualified suppliers, distinct regions, max 60/40 split |
| Strategy Archetype | Supply Assurance |
| Transition Timeline | 18 months, 3 phases |
| Contingency Trigger | Activate backup supplier if primary financial health score drops below threshold, or regional hazard alert issued |
| Owner | Category Manager, Materials Sourcing |
| Next Review | Quarterly HHI recheck; full blueprint refresh annually |

### Common Pitfalls

- **Applying a uniform sourcing strategy archetype across all categories** rather than letting Kraljic segmentation drive differentiated approaches — treating a bottleneck item with a leverage (competitive-bidding-only) strategy undermines supply assurance where it is most needed.
- **Setting diversification targets without funding the transition cost** (dual-qualification, temporary premium pricing), producing a blueprint that is directionally correct but unfunded and therefore unexecuted.
- **Treating the blueprint as a one-time document** rather than a living plan with the governance cadence to catch drift as supplier financial health, geography, or concentration shifts after publication.
- **Omitting transition-period risk from the roadmap**, presenting the path from current to target state as risk-free when dual-sourcing ramp-up periods often carry their own temporary quality and coordination risk.
- **Disconnecting the blueprint from network design outputs**, setting geographic diversification targets that are inconsistent with the facility/flow configuration already committed to in the network design exercise.

**Related Topics**

- Supplier Classification Workshop and Tier Assignment (segmentation basis for strategy archetypes)
- Concentration and Criticality Assessment Exercise (quantitative targets basis)
- Network Design Case Exercise (physical footprint constraints)
- Contract Structuring for Strategic and Bottleneck Suppliers
- Category Management KPI Design and Governance Cadence