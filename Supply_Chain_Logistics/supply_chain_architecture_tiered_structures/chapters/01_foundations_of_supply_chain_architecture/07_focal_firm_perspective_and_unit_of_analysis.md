## Focal Firm Perspective and Unit of Analysis

### Overview

The **focal firm perspective** is a foundational analytical convention in supply chain architecture: any supply network analysis must be anchored to a specific reference firm (the "focal firm") whose position defines what counts as "upstream," "downstream," "tier-1," and "tier-N." Without a designated focal firm, terms like "upstream" and "downstream" are meaningless, because a supply network has no inherent center — the same physical network looks entirely different depending on which node is treated as the reference point.

This concept is paired with the **unit of analysis** problem: deciding whether the object being studied/designed/managed is a single firm, a dyad (two-firm relationship), a supply chain (linear sequence), or a supply network (the full multi-tier web).

### The Focal Firm Concept

A focal firm is the firm from whose vantage point the supply chain is mapped, analyzed, and managed. It is typically:

- The firm commissioning the analysis or design (e.g., an OEM designing its supplier network)
- The firm with the greatest structural power/centrality in the network (often, but not always, the same firm)
- The firm that owns or controls the end customer relationship (in consumer-facing chains)

**Key implication**: The same physical network of firms can be described with entirely different topologies depending on which firm is designated focal. A component supplier is "upstream" from an OEM's perspective, but that same supplier, viewed from its own perspective as *its* focal firm, has its own upstream (raw material suppliers) and downstream (multiple OEM customers, not just one).

```mermaid
flowchart LR
    subgraph "View A: OEM as Focal Firm (svg_diagram equivalent - mermaid)"
        direction LR
        T2A[Tier-2 Supplier] --> T1A[Tier-1 Supplier]
        T1A --> OEMA[OEM - FOCAL FIRM]
        OEMA --> DistA[Distributor]
        DistA --> CustA[Customer]
    end
```

```mermaid
flowchart LR
    subgraph "View B: Tier-1 Supplier as Focal Firm"
        direction LR
        RawB[Raw Material Supplier] --> T1B[Tier-1 Supplier - FOCAL FIRM]
        T1B --> OEM_B1[OEM Customer 1]
        T1B --> OEM_B2[OEM Customer 2]
        T1B --> OEM_B3[OEM Customer 3]
    end
```

The same Tier-1 Supplier node appears as a subordinate upstream actor in View A and as the central, multi-customer node in View B. Neither view is "more correct" — they are both valid, but only meaningful relative to their declared focal firm.

### Formal Definition (Supply Chain Management Literature)

Following the widely cited Lambert & Cooper (2000) framework and Mentzer et al. (2001) definitions:

> A **supply chain** is the set of three or more entities directly involved in the upstream and downstream flows of products, services, finances, and/or information from a source to a customer.

The **focal company** (or focal firm) is the entity that:

1. Controls or has significant influence over the supply chain structure
2. Manages relationships with both suppliers and customers
3. Serves as the reference point for defining tier structure (Tier-1, Tier-2, ... Tier-N upstream; Tier-1, Tier-2 downstream to end customer)

### Unit of Analysis: The Four Levels

Supply chain architecture problems must specify which unit of analysis is being used, because design principles, metrics, and governance mechanisms differ substantially across levels.

| Unit of Analysis | Scope | Typical Focus | Example Decision |
| --- | --- | --- | --- |
| **Dyad** | Two adjacent firms (buyer-supplier pair) | Contract design, relationship governance, power/dependence | Negotiating payment terms with a single Tier-1 supplier |
| **Chain** | Linear sequence of firms from raw material to end customer | End-to-end lead time, cost-to-serve, chain-wide inventory | Mapping total lead time from ore extraction to finished good |
| **Network** | Full multi-tier, multi-branch web of interconnected firms | Systemic risk, network resilience, multi-tier visibility | Assessing risk exposure from a tier-3 sole-source component |
| **Firm** (internal) | A single organization's internal supply chain function | Internal process design, S&OP, procurement organization | Designing the focal firm's own procurement department structure |

[Inference] In practice, most published supply chain frameworks default to the **network** unit of analysis as the theoretically complete model, because real supply chains are rarely linear — a single OEM typically sources from dozens of Tier-1 suppliers, each of which serves multiple OEMs, producing a web rather than a chain. The "chain" terminology persists for historical and communicative simplicity even when the underlying structure is a network.

### Why the Focal Firm Choice Matters Architecturally

**1. Tier numbering is relative, not absolute**

"Tier-1" only has meaning relative to a stated focal firm. A firm can simultaneously be:

- Tier-1 supplier to Company A
- Tier-2 supplier to Company B (if it supplies a Tier-1 supplier of Company B)
- The focal firm of its own supply network

**2. Metrics and KPIs shift with the focal point**

A metric like "supply chain cost" computed from an OEM's focal perspective (cost to the OEM of procuring and processing) differs from the same metric computed from a Tier-1 supplier's focal perspective (their own cost structure, which is opaque to the OEM without cost transparency agreements).

**3. Risk exposure is asymmetric by focal position**

A single-source Tier-3 supplier disruption is catastrophic from the OEM's focal perspective (no visibility, no direct relationship, no contractual leverage) but may be a routine, manageable event from that Tier-3 supplier's own focal perspective (they may have alternate customers).

**4. Governance and power asymmetry**

Firms with high structural centrality (e.g., large OEMs, dominant retailers like Walmart) often act as the de facto focal firm for an entire industry network, even for participants who did not choose that designation — this reflects **channel power** dynamics.

### Determining the Appropriate Focal Firm

When beginning a supply chain architecture engagement, the analyst/architect should explicitly establish:

1. **Whose objective function is being optimized?** (Cost minimization for the OEM vs. profit maximization for a Tier-1 supplier are different, sometimes conflicting, objectives.)
2. **Whose data and visibility boundary defines the analysis?** (The focal firm typically has full visibility into its own tier-1 relationships but declining visibility into tier-2+.)
3. **Who commissioned or owns the design decision?** (Consulting engagements and internal SCM functions are almost always scoped to a specific focal firm's interest.)

### Worked Example

A beverage company (the OEM) wants to redesign its packaging supply chain. Three different focal-firm framings of the "same" project:

- **OEM as focal firm**: Objective = minimize total landed cost of packaging while ensuring 99% fill rate. Tier-1 = bottle manufacturer, Tier-2 = resin supplier, Tier-3 = petrochemical refinery.
- **Bottle manufacturer as focal firm**: Objective = maximize capacity utilization across all OEM customers (the beverage company is just one of several downstream customers). Tier-1 upstream = resin supplier; Tier-1 downstream = multiple beverage OEMs.
- **Resin supplier as focal firm**: Objective = balance allocation across multiple bottle manufacturer customers during a resin shortage; the original beverage OEM may be two tiers removed and invisible in day-to-day decisions.

All three are legitimate analyses of overlapping physical infrastructure — but they produce different priorities, different tier maps, and different risk assessments.

### Common Pitfalls

- **Implicit focal firm assumption**: Analysts sometimes fail to state the focal firm explicitly, leading to ambiguous tier references (e.g., calling a firm "Tier-2" without clarifying "Tier-2 to whom").
- **Conflating chain and network units of analysis**: Treating a network (with branching, multi-customer suppliers) as if it were a simple linear chain understates true systemic risk exposure.
- **Assuming focal firm = most powerful firm**: While often correlated, the focal firm is defined by *analytical reference point*, not necessarily by *market power* — a small firm commissioning its own supply chain redesign is still the valid focal firm for that analysis, even if a downstream retailer has more channel power.

### Related Topics

- Tier Structure Nomenclature (Tier-1 through Tier-N, Sub-Tier Mapping)
- Supply Network vs. Supply Chain: Structural Distinctions
- Channel Power and Structural Centrality in Supply Networks
- Buyer-Supplier Dyad Governance Models
- Multi-Tier Visibility and Sub-Tier Risk Mapping
- Lambert & Cooper Supply Chain Management Framework
- Extended Enterprise and Virtual Integration Concepts