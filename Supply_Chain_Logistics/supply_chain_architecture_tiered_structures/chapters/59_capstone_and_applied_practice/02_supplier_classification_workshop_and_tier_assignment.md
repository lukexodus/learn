## Supplier Classification Workshop and Tier Assignment

### Purpose and Scope

A supplier classification workshop is a structured, cross-functional exercise that converts raw supplier data (contracts, shipment records, self-disclosures) into a governed taxonomy of supplier categories and validated tier assignments. Where tier map construction produces the graph structure of nodes and edges, this workshop produces the **labeling logic** applied to each node — resolving ambiguous cases (distributors, agents, joint ventures) that a purely mechanical BOM traversal cannot classify correctly on its own.

This is typically run as a facilitated session involving procurement, supply chain risk, legal/compliance, and category management stakeholders, because tier and classification assignment has downstream consequences for risk scoring, regulatory reporting (e.g., conflict minerals, forced labor due diligence), and contractual obligations.

### Classification Dimensions

Supplier classification operates across multiple independent dimensions simultaneously; a supplier's tier assignment is only one of these dimensions, not a substitute for the others.

#### 1. Tier Assignment (Structural Dimension)

Tier is relative to the focal product and focal firm, established via the BOM/relationship traversal. Ambiguous cases requiring workshop adjudication:

- **Distributors and trading companies:** Contractually "Tier 1" (direct invoice relationship) but structurally a pass-through; the workshop must decide whether to tag them as `Tier 1 (intermediary)` and separately record the true producing entity, or treat the distributor as the terminal node when the producer is undisclosed.
- **Contract manufacturers (CMs) / Original Design Manufacturers (ODMs):** May sit at Tier 1 for assembly but their own sub-supplier base (Tier 2 from the focal firm's perspective) is often opaque, requiring a documented "visibility boundary" flag rather than an assumed tier.
- **Shared/multi-tier nodes:** A single legal entity supplying at both Tier 1 (direct) and Tier 2 (via another Tier 1 supplier) for the same or different components — requires dual-tier tagging rather than forcing a single tier label.

#### 2. Role/Category Classification (Functional Dimension)

**Key Points**

- Component/material supplier — provides physical inputs incorporated into the product
- Service provider — logistics, testing, calibration, certification (often under-mapped)
- Contract manufacturer / co-packer — performs manufacturing steps on the focal firm's behalf
- Original Equipment Manufacturer (OEM) input — supplies a sub-branded finished module
- Raw material producer / extractor — origin-tier entities (mining, agriculture, chemical feedstock)

#### 3. Strategic Segmentation (Commercial Dimension)

The Kraljic Matrix is the standard reference framework applied during classification workshops, segmenting suppliers along two axes: **profit impact / spend** and **supply risk**.

```mermaid
quadrantChart
    title Kraljic-style Supplier Segmentation
    x-axis Low Supply Risk --> High Supply Risk
    y-axis Low Profit Impact --> High Profit Impact
    quadrant-1 Strategic
    quadrant-2 Bottleneck
    quadrant-3 Non-critical
    quadrant-4 Leverage
```

- **Strategic (high risk, high impact):** Sole-source critical components; managed with partnership-level engagement.
- **Bottleneck (high risk, low impact):** Low spend but hard to substitute (specialized chemicals, single-tooling parts); managed via supply assurance contracts and buffer stock.
- **Leverage (low risk, high impact):** High spend, many alternative sources; managed via competitive bidding.
- **Non-critical (low risk, low impact):** Commodity items; managed via process efficiency (e.g., procurement cards, catalog buying).

#### 4. Risk and Compliance Classification

- Single-source vs. multi-source flag
- Financial health tier (e.g., investment-grade, watch-list, distressed) — sourced from credit rating agencies or D&B-style scores
- Geopolitical/geographic risk exposure (country risk indices, sanctions screening status)
- Regulatory flags: conflict minerals (3TG) reporting status, forced labor due diligence status, REACH/RoHS compliance

### Workshop Structure and Procedure

#### Step 1: Pre-Workshop Data Consolidation

Assemble a single working dataset merging:

- ERP vendor master records
- Procurement contract/PO data
- Prior tier map traversal outputs (nodes without confirmed classification)
- Any existing supplier risk scores or audit history

Flag every node with **incomplete or conflicting** classification data before the session — the workshop's primary value is resolving these flagged ambiguous cases, not re-confirming already-clear ones.

#### Step 2: Facilitated Adjudication Session

For each flagged node, the cross-functional group applies a decision sequence:

```mermaid
flowchart TD
    A[Ambiguous Supplier Node] --> B{Direct contractual relationship with focal firm?}
    B -->|Yes| C{Does entity physically produce the input, or pass through?}
    B -->|No| D[Assign Tier n+1 relative to known parent node]
    C -->|Produces| E[Tier 1 - Producer]
    C -->|Pass-through| F[Tier 1 - Intermediary; flag true producer as separate node if known]
    E --> G[Apply Role/Category tag]
    F --> G
    D --> G
    G --> H[Apply Kraljic Segment]
    H --> I[Apply Risk/Compliance flags]
    I --> J[Record in governed classification registry]
```

#### Step 3: Consensus Recording and Dissent Handling

Where stakeholders disagree (e.g., procurement views a supplier as "leverage" based on spend while risk management views it as "bottleneck" due to a hidden single-tooling dependency), the standard practice is to record the **more conservative (higher-risk) classification** pending further investigation, rather than averaging or defaulting to the commercial view. [Inference — this conservative-default convention is common risk-management practice; some organizations instead escalate unresolved disagreements to a named owner rather than auto-defaulting]

#### Step 4: Registry Update and Versioning

Output is committed to a classification registry (often a dedicated module within SRM/GRC software, or a governed spreadsheet/database for smaller organizations) with:

- Effective date of classification
- Reviewer/approver identity (audit trail)
- Re-review trigger conditions (e.g., annual review, or event-triggered on financial distress signal, geopolitical event, or contract renewal)

### Output: Example Classification Record

| Field | Example Value |
| --- | --- |
| Supplier ID | SUP-00231 |
| Legal Entity Name | Cathode Materials Ltd. |
| Tier (relative to Focal Product SKU-4471) | 2 |
| Tier Type | Producer |
| Role/Category | Component/material supplier |
| Kraljic Segment | Bottleneck |
| Single-Sourced | Yes |
| Compliance Flags | 3TG reporting: current; Sanctions screening: clear |
| Review Trigger | Annual + financial distress signal |
| Last Reviewed | Workshop session date |

### Common Pitfalls

- **Treating tier and strategic segment as correlated when they are independent** — a Tier 3 raw material node can be more strategically critical (bottleneck/strategic quadrant) than a Tier 1 commodity assembler.
- **Static classification with no re-review trigger**, allowing a supplier's risk profile to drift silently after a merger, plant closure, or financial distress event.
- **Letting commercial stakeholders unilaterally downgrade a risk classification** to avoid contract renegotiation friction — mitigated by requiring risk/compliance sign-off as a separate approval gate.
- **Under-classifying service providers and logistics nodes**, since classification workshops are often BOM-centric and skip non-material inputs entirely.

**Related Topics**

- Kraljic Matrix and Strategic Sourcing Segmentation (deep dive)
- Single-Source and Concentration Risk Identification within a Tier Map
- Supplier Risk Scoring Models and Financial Health Indicators
- Conflict Minerals and Forced Labor Due Diligence Reporting Requirements
- Classification Registry Governance and Re-Review Trigger Design