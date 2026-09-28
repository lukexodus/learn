## Cross Tier and Tier Skipping Relationships


### Definition and Scope

Cross-tier and tier-skipping relationships describe transactional or informational connections that bypass the conventional sequential tier structure — where an entity engages directly with a partner two or more tiers away rather than routing exclusively through the intermediate tier. This is distinct from, but related to, the nominated supplier and multi-tier presence patterns covered elsewhere in this chapter.

**Key Points**

- **Tier skipping**: A focal firm (or any entity) establishes a direct engagement — contractual, informational, or logistical — with an entity two or more tiers removed, without that engagement passing through the intervening tier
- **Cross-tier relationship**: A broader category including tier skipping but also encompassing lateral connections between entities *within* the same tier, or engagements that don't fit the strict sequential fan-out/fan-in model at all
- Both patterns violate the simplified assumption that supply chain information and control can only propagate one tier at a time

```mermaid
flowchart TD
    FF["Focal Firm"] -->|Standard chain| T1["Tier 1"]
    T1 -->|Standard chain| T2["Tier 2"]
    T2 -->|Standard chain| T3["Tier 3"]
    FF -.->|"Tier-skipping<br/>(direct engagement)"| T2
    FF -.->|"Tier-skipping<br/>(direct engagement)"| T3

    style FF fill:#1b4332,color:#fff
    style T2 fill:#e76f51,color:#fff
    style T3 fill:#e76f51,color:#fff
```

### Forms of Tier Skipping

**Contractual Tier Skipping (Nominated Supplier Pattern)**

Covered in depth under Direct Versus Indirect Relationships — a focal firm negotiates direct commercial terms with a Tier 2+ entity while the intervening Tier 1 still handles physical logistics. This is the most formalized and common version of tier skipping.

**Informational Tier Skipping**

A focal firm collects data (audit results, certifications, ESG disclosures, capacity data) directly from a Tier 2+ entity without requiring that data to be relayed through Tier 1. Increasingly common with the growth of supplier-network platforms and shared audit databases (e.g., Sedex, EcoVadis, RBA) where a Tier 2 supplier's disclosure is visible to multiple downstream focal firms simultaneously, regardless of which Tier 1 intermediary connects them.

**Logistical Tier Skipping (Drop-Shipping / Direct Fulfillment)**

Physical goods move directly from an upstream tier to a downstream point, bypassing an intermediate tier's physical handling even though that intermediate tier retains a commercial/invoicing role.

```mermaid
flowchart LR
    Mfg["Manufacturer<br/>(Tier 1 upstream)"] -.->|"Physical goods<br/>(direct shipment)"| EC["End Consumer"]
    Mfg -->|Invoice/commercial<br/>transaction| Ret["Retailer<br/>(Tier 2 downstream)"]
    Ret -->|Invoice/commercial<br/>transaction| EC

    style Mfg fill:#40916c,color:#fff
```

[Confirmed] Drop-shipping is a well-established e-commerce fulfillment model in which the physical flow of goods and the commercial/contractual flow diverge — the retailer never physically handles inventory, while still appearing as the transacting party to the end consumer.

**Emergency/Crisis Tier Skipping**

During acute supply disruptions, focal firms sometimes establish ad hoc direct engagement with deep-tier suppliers to resolve bottlenecks that the standard tiered escalation process is too slow to address — for example, a focal firm's crisis-response team contacting a Tier 3 raw material supplier directly during a shortage, bypassing the normal Tier 1/Tier 2 procurement channel entirely for the duration of the crisis.

### Lateral Cross-Tier Relationships

Beyond vertical tier-skipping, cross-tier relationships also include lateral connections that don't fit the strict upstream/downstream fan structure:

```mermaid
flowchart TD
    FF["Focal Firm"] --> T1a["Tier 1: Supplier A"]
    FF --> T1b["Tier 1: Supplier B"]
    T1a <-->|Lateral relationship:<br/>joint venture, shared<br/>facility, co-development| T1b

    style T1a fill:#a8dadc,color:#000
    style T1b fill:#a8dadc,color:#000
```

**Key Points**

- Two Tier 1 suppliers may co-develop a component, share a manufacturing facility, or operate a joint venture — a relationship the focal firm may not directly control or even fully see
- Lateral relationships can create correlated risk between nominally independent suppliers (both suppliers affected by the same disruption despite occupying "separate" tier positions), similar in effect to the multi-tier concentration risk discussed elsewhere in this chapter but arising from horizontal rather than vertical connection

### Why Tier Skipping Occurs

| Driver | Example |
| --- | --- |
| Risk mitigation / supply assurance | Direct nomination of a critical Tier 2 semiconductor fab to secure allocation |
| Cost/margin capture | DTC logistical bypass of a distribution tier |
| Compliance/audit efficiency | Shared industry audit platforms reaching Tier 2+ directly rather than relying on Tier 1 to relay compliance data |
| Innovation/co-development | Direct engineering collaboration with a specialized Tier 2 materials supplier |
| Crisis response | Emergency direct sourcing during shortage events |
| Cost reduction via disintermediation | Removing an intermediary tier's margin entirely (e.g., manufacturer selling directly, bypassing distributor) |

[Inference] Tier skipping is generally driven by a mismatch between the standard tiered structure's efficiency for routine transactions and its comparative inefficiency for situations requiring speed, precision control, or specialized technical collaboration — the sequential tier model optimizes for scale and administrative simplicity, not for these edge cases.

### Structural and Governance Implications

**Key Points**

- **Intermediate tier disintermediation risk**: Frequent tier skipping can undermine the commercial viability or motivation of the bypassed intermediate tier, since it may retain contractual/logistical responsibility without corresponding pricing power or margin capture
- **Governance ambiguity**: When a focal firm engages a Tier 2 entity directly, questions arise over who holds quality/compliance responsibility if a defect or violation is traced to that entity — the nominally responsible Tier 1, or the focal firm that directly engaged the source
- **Data consistency risk**: Informational tier skipping (e.g., a focal firm receiving audit data directly from Tier 3) can create discrepancies with what Tier 1/Tier 2 report through the standard chain, requiring reconciliation logic in any supply chain data system

```mermaid
flowchart TD
    FF["Focal Firm"] -->|Direct audit data<br/>received| T3["Tier 3 Entity"]
    FF -->|Standard chain<br/>audit data| T1["Tier 1"]
    T1 -->|Relayed audit data<br/>(may differ)| T3Report["Tier 3 status,<br/>as reported by Tier 1"]

    style T3 fill:#e76f51,color:#fff
    style T3Report fill:#f4a261,color:#000
```

[Inference] When the two reporting paths disagree — direct disclosure from Tier 3 versus Tier 1's relayed account of the same entity — reconciling the discrepancy generally requires treating the direct-source data as higher-confidence, since it removes an intermediary's potential for delay, error, or selective reporting; however, this is a general data-quality inference rather than a fixed rule.

### Worked Example: Pharmaceutical API Sourcing

```mermaid
flowchart TD
    Pharma["Pharma Company<br/>(Focal Firm)"] -->|Standard contract| CDMO["Tier 1:<br/>Contract Manufacturer"]
    Pharma -->|"Direct qualification<br/>audit (tier-skip)"| API["Tier 2:<br/>API Manufacturer"]
    CDMO -->|Standard purchase| API
    API -.->|"Indirect, no direct<br/>engagement"| Precursor["Tier 3:<br/>Chemical Precursor Supplier"]

    style API fill:#e76f51,color:#fff
```

Pharmaceutical companies frequently conduct direct regulatory-quality audits of Active Pharmaceutical Ingredient (API) manufacturers (Tier 2) even when the commercial purchase relationship runs through a Contract Development and Manufacturing Organization (CDMO, Tier 1) — [Inference] driven by the regulatory reality that drug safety approval processes (FDA, EMA) generally require documented qualification of the actual API source facility, not merely the assembling CDMO, making direct Tier 2 engagement a practical necessity rather than optional efficiency-seeking.

### Data Modeling Considerations

Tier-skipping relationships require a graph model that permits edges between non-adjacent tier levels, rather than a schema that only allows edges between consecutive tiers:



```
entity(id, name, ...)
relationship(from_entity_id, to_entity_id, relationship_type, tier_gap)
  -- relationship_type: STANDARD | TIER_SKIP_CONTRACTUAL | TIER_SKIP_INFORMATIONAL |
  --                     TIER_SKIP_LOGISTICAL | LATERAL

-- tier_gap flags relationships that skip intermediate tiers
tier_gap(rel) = |GraphDepth(to_entity) - GraphDepth(from_entity)| - 1
-- tier_gap = 0 for standard adjacent-tier relationships
-- tier_gap > 0 indicates skipped intermediate tier(s)
```

$$\text{SkipDegree}(e) = \sum_{r \in \text{Relationships}(e)} \mathbb{1}[\text{tier\_gap}(r) > 0]$$

A high skip-degree for a given entity signals a node with unusually dense direct cross-tier engagement — useful as a structural indicator of either critical/strategic importance (frequently nominated) or governance complexity (frequently a point of reporting discrepancy).

### Common Pitfalls

**Key Points**

- Modeling supply chain graphs as strictly layered (edges only between adjacent tiers), which silently discards legitimate and often risk-relevant tier-skipping relationships
- Failing to reconcile discrepancies between directly-sourced and relayed data for the same deep-tier entity, leading to inconsistent risk or compliance reporting
- Overlooking disintermediation risk to bypassed intermediate tiers, which can create unexpected relationship strain or service-quality degradation from that tier if skipping becomes frequent
- Treating lateral (same-tier) relationships as irrelevant to risk concentration, when shared facilities or joint ventures between nominally independent suppliers can produce correlated failure modes

### Related Topics

- Direct Versus Indirect Relationships
- Firms Appearing at Multiple Tiers
- Tier Counting Conventions Across Industries
- Nominated/Directed Supplier Program Design
- Supply Chain Graph Data Modeling Patterns
- Drop-Shipping and Direct Fulfillment Architecture