## Firms Appearing at Multiple Tiers


### Definition and Scope

A firm appearing at multiple tiers refers to a single legal entity (or corporate group) occupying more than one tier position simultaneously within the same supply chain, relative to a single focal firm. This departs from the simplified strictly-layered model where each tier is assumed to contain distinct, non-overlapping entities.

**Key Points**

- Multi-tier presence occurs when one entity supplies both a Tier 1 supplier directly *and* supplies the focal firm directly, or supplies at two or more different upstream distances through separate paths
- This is a structural property of the underlying supply chain graph, not an anomaly — in sufficiently interconnected industrial ecosystems it is common rather than exceptional [Inference]
- Multi-tier presence complicates any model that treats tier as a fixed, mutually exclusive classification of entities

```mermaid
flowchart TD
    FF["Focal Firm"] -->|Direct purchase| X["Entity X<br/>(as Tier 1)"]
    FF -->|Direct purchase| T1["Tier 1 Supplier"]
    T1 -->|Purchases from| X2["Entity X<br/>(same entity, as Tier 2)"]

    style X fill:#e76f51,color:#fff
    style X2 fill:#e76f51,color:#fff
```

In this diagram, "Entity X" and its duplicate node represent the *same* legal entity appearing simultaneously as a Tier 1 supplier (direct sale to focal firm) and a Tier 2 supplier (indirect, via sale to another Tier 1 supplier).

### Mechanisms That Produce Multi-Tier Presence

**Diversified Product Lines**

A large supplier conglomerate may sell a finished component directly to the focal firm (Tier 1) for one product line, while simultaneously selling a raw or semi-processed material to a different Tier 1 supplier for a different product line (making it Tier 2 relative to that path).

**Vertical Integration by a Supplier**

A supplier that vertically integrates backward (acquiring or operating its own raw material processing) can end up supplying both a finished component (Tier 1) and the raw material feeding a competitor's Tier 1 product (Tier 2), depending on which path is traced.

**Common Sub-Supplier Convergence**

The most frequent real-world case: many different Tier 1 suppliers independently source from the same small pool of large upstream commodity producers (e.g., steel mills, chemical producers, semiconductor foundries). This same producer appears at Tier 2 through every Tier 1 path that uses it, and may *also* have a direct Tier 1 relationship with the focal firm for a different product category.

**Distributor/Manufacturer Dual Role**

An entity can simultaneously manufacture a component (making it a Tier 1 or Tier 2 upstream node) and operate as a downstream distributor of the focal firm's finished product — occupying both an upstream and downstream tier position relative to the same focal firm.

```mermaid
flowchart LR
    Y["Entity Y"] -->|Supplies raw material<br/>(Upstream Tier 2)| FF["Focal Firm"]
    FF -->|Sells finished product to| Y

    style Y fill:#e76f51,color:#fff
    style FF fill:#1b4332,color:#fff
```

### Structural Implications

**Key Points**

- **Graph cycles/reconvergence**: When modeled as a directed graph, multi-tier presence produces *reconvergent* paths — multiple distinct paths from the focal firm reaching the same node at different depths — rather than a strict tree structure
- **Risk concentration**: A disruption at a multi-tier entity has amplified impact, since it simultaneously affects multiple points in the chain rather than a single isolated node — a risk factor that a naive single-tier risk model would undercount [Inference]
- **Double-counting in aggregate metrics**: Sustainability and spend-analysis metrics that sum "Tier 1 supplier count" and "Tier 2 supplier count" independently will double-count a multi-tier entity's contribution unless explicitly deduplicated at the entity level

```mermaid
flowchart TD
    FF["Focal Firm"] --> T1a["Tier 1: Supplier A"]
    FF --> T1b["Tier 1: Supplier B"]
    FF --> T1c["Tier 1: Supplier C<br/>= Entity Z"]
    T1a --> Z1["Tier 2: Entity Z"]
    T1b --> Z2["Tier 2: Entity Z"]

    style T1c fill:#d00000,color:#fff
    style Z1 fill:#d00000,color:#fff
    style Z2 fill:#d00000,color:#fff
```

In this diagram, Entity Z appears three times: once as a direct Tier 1 supplier, and twice more as an indirect Tier 2 supplier feeding two separate Tier 1 suppliers. A supply chain risk assessment that fails to recognize these as the same legal entity would understate concentration risk substantially.

### Risk Concentration Analysis

[Inference] Multi-tier presence is one of the more consequential blind spots in conventional single-tier risk management, because a firm auditing only its direct (Tier 1) relationships would see three separate, seemingly diversified suppliers in the example above — when in reality all three paths share a single point of failure at Entity Z.

This pattern has historically been highlighted in post-disruption analyses (e.g., after regional natural disasters affecting semiconductor or chemical hubs), where firms discovered that dozens of apparently distinct Tier 1 and Tier 2 relationships traced back to the same physically concentrated set of upstream facilities.

**Key Points**

- True supplier diversification requires verifying *underlying* entity uniqueness at each tier, not just counting distinct named contractual counterparties
- Common sub-tier convergence is most pronounced in industries with a small number of large commodity processors feeding many downstream product categories (semiconductors, specialty chemicals, base metals)
- Entity resolution (identifying that "Supplier Co. Ltd.," "Supplier Company Limited," and a regional subsidiary are the same underlying corporate entity) is a prerequisite for detecting multi-tier presence in practice, and is a nontrivial data-matching problem in its own right

### Detection Methodology

| Method | Approach | Limitation |
| --- | --- | --- |
| Legal entity identifier matching | Match by tax ID, D-U-N-S number, LEI (Legal Entity Identifier) | Requires standardized identifiers to be collected consistently across tiers |
| Beneficial ownership tracing | Identify shared parent/ultimate beneficial owner across nominally distinct subsidiaries | Ownership structures can be deliberately opaque (shell entities, joint ventures) |
| Facility/address matching | Cross-reference physical facility addresses across supplier disclosures | Multiple legal entities can legitimately share a facility (co-located operations) |
| Supplier self-disclosure | Require suppliers to disclose their own upstream relationships during onboarding | Relies on supplier cooperation and accuracy; weakest at deeper tiers |
| Industry consortium data pooling | Shared databases (e.g., RBA's Responsible Minerals Assurance Process smelter lists) | Coverage limited to participating firms and covered material categories |

### Worked Example: Semiconductor Foundry Convergence

```mermaid
flowchart TD
    OEM["Electronics OEM<br/>(Focal Firm)"] --> T1a["Tier 1: Module<br/>Supplier A"]
    OEM --> T1b["Tier 1: Module<br/>Supplier B"]
    OEM -->|Direct nominated<br/>agreement| Foundry["Foundry X<br/>(Tier 1 AND Tier 2)"]
    T1a --> Foundry
    T1b --> Foundry

    style Foundry fill:#d00000,color:#fff
```

A single semiconductor foundry supplies chips to two independent Tier 1 module suppliers *and* has a direct nominated relationship with the OEM itself (see Direct Versus Indirect Relationships). The OEM's actual exposure to this foundry is the sum of all three paths — a fact invisible to any risk model that treats "Tier 1 spend" and "Tier 2 spend" as independent, non-overlapping categories.

### Data Modeling Considerations

Multi-tier presence requires modeling entities and tier positions as distinct concepts rather than conflating them — an entity is a single node in the graph, but it can be reached via multiple paths of different lengths from the focal firm.



```
entity(id, legal_name, tax_id, duns_number, parent_entity_id)
custody_edge(from_entity_id, to_entity_id, product_category, transaction_type)

-- Tier position is path-specific, not entity-specific
path_tier(entity_id, path_id) = path_length(focal_firm, entity_id, via path_id)

-- Aggregate exposure requires deduplication at entity_id, not at path_tier
total_exposure(entity_id) = SUM(spend) GROUP BY entity_id  -- not GROUP BY (entity_id, tier)
```

$$\text{Concentration}(e) = \sum_{p \in \text{Paths}(FF \to e)} \text{Weight}(p)$$

Where the concentration score for entity $e$ sums exposure across *all* distinct paths $p$ connecting the focal firm to it, rather than treating each path's tier position as a separate, unrelated risk. This directly generalizes the tier-depth formula introduced under Tier N and Raw Material Origin ($\text{Tier}(e) = \min_p |p|$), by additionally retaining the full path set rather than collapsing to only the shortest one.

### Common Pitfalls

**Key Points**

- Assuming distinct contractual counterparty names imply distinct underlying entities or facilities — a critical failure mode in supplier diversification assessments
- Double-counting spend or emissions when aggregating "by tier" without first deduplicating by underlying legal entity across all paths
- Treating multi-tier presence as rare or exceptional rather than a common, expected feature of interconnected industrial supply chains, particularly around commodity processing bottlenecks
- Failing to apply entity resolution during supplier onboarding, which makes multi-tier presence effectively undetectable regardless of downstream analytics sophistication

### Related Topics

- Tier N and Raw Material Origin
- Direct Versus Indirect Relationships
- Tier Counting Conventions Across Industries
- Supplier Diversification and Concentration Risk Analysis
- Entity Resolution and Beneficial Ownership Tracing
- Supply Chain Graph Data Modeling Patterns