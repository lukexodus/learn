## Multi Tier Risk Heat Map Construction

### Purpose and Scope

A multi-tier risk heat map is the visualization and reporting layer that sits atop the scored tier map produced by concentration and criticality assessment. Where the concentration-criticality matrix scores individual nodes and edges analytically, the heat map's purpose is **communication and decision support**: rendering the full multi-tier network so that executives, risk committees, and category managers can visually identify risk clusters, chokepoints, and coverage gaps at a glance, across tiers simultaneously, rather than reading tabular scorecards.

Multi-tier heat maps are distinct from single-tier risk dashboards (which typically only show Tier 1 supplier scorecards) in that they explicitly render Tier 2, Tier 3, and beyond, and encode risk propagation paths — since a Tier 3 disruption's visual salience is otherwise lost in Tier 1-only reporting even though its consequence can be equally or more severe.

### Core Design Components

#### 1. Structural Layer (the Graph)

The underlying graph from tier map construction — nodes (suppliers/facilities) and edges (relationships/shipping lanes) — organized spatially by tier, typically as concentric rings or left-to-right columns (Tier n on the far side, Tier 0/focal firm as the anchor).

#### 2. Risk Encoding Layer (the "Heat")

Each node and/or edge is color-coded (and optionally sized) according to one or more risk dimensions established in the prior scoring exercise:

| Encoding Channel | Typical Mapping |
| --- | --- |
| Node fill color | Composite or single-dimension risk score (e.g., green/yellow/orange/red bands) |
| Node size | Financial weight or revenue exposure |
| Node border style | Data confidence/visibility boundary (solid = verified, dashed = inferred/unconfirmed) |
| Edge thickness | Volume or dependency weight |
| Edge color | Lead time or logistics risk |
| Icon/badge overlay | Discrete flags (single-sourced, sanctions-flagged, financial distress) |

**Key Points**

- Using more than 2–3 simultaneous encoding channels on one view degrades readability; multi-dimensional heat maps typically ship as a small-multiples set (one map per risk dimension) rather than a single overloaded view. [Inference — this is a general data-visualization best practice, not a supply-chain-specific standard]
- Color scales should be colorblind-safe (e.g., avoid red-green-only gradients; use a perceptually uniform scale such as viridis or an orange-to-blue diverging scale) since risk heat maps are frequently reviewed in group/executive settings.

#### 3. Aggregation Layer

Because full n-tier maps can contain thousands of nodes, heat maps typically support **drill-down aggregation**: Tier 2+ nodes are initially clustered (by category, geography, or parent Tier 1 relationship) into summary blocks colored by aggregated risk, expandable into individual nodes on interaction or in an appendix view.

### Construction Procedure

```mermaid
flowchart TD
    A[Scored Tier Map: Concentration + Criticality outputs] --> B[Select risk dimension(s) to encode]
    B --> C[Define color/size scale and thresholds]
    C --> D[Determine aggregation level per tier]
    D --> E[Lay out nodes by tier - radial or columnar]
    E --> F[Apply encoding to nodes and edges]
    F --> G[Overlay discrete risk flags/badges]
    G --> H[Validate against source data for misleading aggregation]
    H --> I[Publish as static report or interactive dashboard]
```

#### Step 1: Select Risk Dimension(s)

Common choices, often produced as separate small-multiple maps rather than one composite:

- Concentration risk (HHI-based)
- Financial/criticality risk
- Geographic/geopolitical exposure
- Compliance/ESG risk (conflict minerals, forced labor, environmental violations)
- Composite/weighted risk index (used cautiously — see pitfalls)

#### 2. Layout Selection

**Radial/concentric layout:** Focal firm at center, tiers as concentric rings outward. Intuitively communicates "distance" from the focal firm; well-suited to executive-facing views. Can become visually cluttered with high node counts.

**Columnar/left-to-right layout:** Tiers as vertical columns (Tier n at left, focal firm at right), edges flowing left-to-right. Better supports precise reading of individual paths and is more common in analytical/working views used by risk analysts.

```mermaid
flowchart LR
    subgraph Tier3["Tier 3 - High Risk Cluster"]
        T3A[Refiner A - Red]
        T3B[Refiner B - Orange]
    end
    subgraph Tier2["Tier 2"]
        T2A[Sub-material Mfr - Red]
        T2B[Sub-material Mfr - Green]
    end
    subgraph Tier1["Tier 1"]
        T1A[Component Mfr - Orange]
    end
    Focal["Focal Firm"]

    T3A --> T2A
    T3B --> T2A
    T2A --> T1A
    T2B --> T1A
    T1A --> Focal
```

This layout example illustrates a common heat map pattern: a single high-risk Tier 3 node (Refiner A) feeding into a Tier 2 node that is itself flagged red due to upstream concentration, propagating visible risk forward toward the focal firm despite Tier 1 appearing only moderately (orange) risky in isolation — the propagation view is precisely what a Tier-1-only dashboard would miss.

#### Step 3: Threshold and Banding Definition

Risk scores from the concentration-criticality exercise (continuous 0–1 or percentile-based) must be discretized into a small number of visually distinct bands (typically 3–5: e.g., Low/Medium/High/Critical) for color encoding. Threshold placement should be documented and version-controlled, since shifting thresholds between reporting periods without disclosure can misleadingly change the visual risk profile without any underlying change in the supply base.

#### Step 4: Aggregation and Drill-Down Design

For Tier 2+ layers with high node counts, standard aggregation approaches:

- **By category:** Group Tier 2 nodes by material/component type, color by worst-case or weighted-average score within the group.
- **By parent Tier 1 relationship:** Group all upstream nodes feeding a given Tier 1 supplier, useful for supplier-specific deep dives.
- **By geography:** Group by country/region, aligning with geopolitical and hazard-based risk reporting.

**Example**

An aggregated Tier 3 "Cobalt Refining — DRC-sourced" block colored red communicates the same actionable signal as listing eight individual refiners, while remaining legible on an executive slide; the underlying eight-node detail remains available in a drill-down or appendix table for the analyst audience.

### Output: Example Heat Map Legend Specification

| Band | Score Range | Color | Action Threshold |
| --- | --- | --- | --- |
| Low | 0.00–0.25 | Green | Routine monitoring |
| Medium | 0.26–0.50 | Yellow | Quarterly review |
| High | 0.51–0.75 | Orange | Active mitigation plan required |
| Critical | 0.76–1.00 | Red | Executive escalation + immediate action |

### Common Pitfalls

- **Collapsing multiple risk dimensions into a single composite color without disclosing the weighting**, obscuring which specific factor (concentration vs. financial distress vs. geopolitical) is driving a node's color and misleading viewers about the appropriate mitigation response.
- **Aggregating away individual high-risk nodes inside a "safe-looking" average-colored cluster** — a single red node blended into a green/yellow group average can visually disappear; worst-case (not average) coloring is generally preferred for aggregated blocks specifically because it preserves outlier visibility. [Inference — worst-case-vs-average aggregation choice is a documented visualization trade-off; the "generally preferred" framing reflects common risk-reporting practice rather than a universal rule]
- **Static, point-in-time heat maps presented as current** without a visible "as-of" date and refresh cadence, especially problematic given how quickly concentration and financial-health scores can shift.
- **Applying identical color thresholds across dissimilar industries/categories** without normalization, making cross-category comparison on the same map misleading (e.g., a 0.25 HHI may be genuinely diversified in one category and concentrated in another depending on typical market structure).
- **Omitting the visibility-boundary/data-confidence encoding**, presenting inferred or unconfirmed Tier 3+ data with the same visual certainty as verified Tier 1 data.

**Related Topics**

- Concentration and Criticality Assessment Exercise (scoring inputs to this heat map)
- Data Visualization Standards for Risk Reporting (color theory, small multiples)
- Executive Risk Committee Reporting Cadence and Governance
- Interactive Supply Chain Risk Dashboard Architecture
- Scenario Planning for Priority 1 Node Failure Events