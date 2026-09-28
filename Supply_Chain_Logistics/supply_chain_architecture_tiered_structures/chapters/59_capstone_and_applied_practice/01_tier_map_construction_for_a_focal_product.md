## Tier Map Construction for a Focal Product

### Definition and Purpose

A tier map is a structured, visual and data-backed representation of all entities involved in producing, transforming, and delivering a focal product, organized by their relative distance ("tier") from the focal firm. Tier mapping is the foundational analytical exercise in supply chain architecture: without a validated map of who supplies whom, at what tier, with what materials or services, no downstream risk, resilience, or optimization analysis (single-source risk scoring, node criticality, disruption propagation modeling) has a valid substrate to operate on.

The focal product is the anchor artifact — a specific SKU, product family, or finished good — around which the entire tiered structure is constructed. Tier assignment is always relative to this focal product and the focal firm producing it, not an absolute property of a supplier.

### Tier Definitions (Refresher)

- **Focal Firm (Tier 0):** The company that owns the tier map and sells the focal product.
- **Tier 1:** Suppliers with a direct contractual and shipping relationship with the focal firm for components, sub-assemblies, or services that go directly into the focal product.
- **Tier 2:** Suppliers to the Tier 1 suppliers — the focal firm typically has no direct contract or shipping relationship with these entities.
- **Tier-n:** Generalization outward; n increases with each additional hop upstream. Raw material extraction (mining, agriculture, petrochemical feedstock) usually sits at the highest observed tier.
- **Tier 1 customer / downstream tiers:** Symmetric concept on the demand side (distributors, retailers, end consumers), included when the map is bidirectional.

### Core Construction Methodology

#### Step 1: Bill of Materials (BOM) Decomposition

Start from the focal product's engineering or manufacturing BOM. Each BOM line item is a candidate node. A BOM is inherently tiered: top-level assemblies point to sub-assemblies, which point to components, which point to raw materials — this structure directly seeds Tier 1, Tier 2, etc. assignment.

**Key Points**

- Multi-level BOMs (indented/tree-structured) map more directly to tiers than flat BOMs, which require reconstruction of parent-child relationships.
- A single component can appear in multiple sub-assemblies (shared parts), requiring node deduplication with aggregated demand volume.
- Service inputs (logistics, testing, certification) are often omitted from engineering BOMs but must be added manually since they carry real tiered supplier relationships.

#### Step 2: Supplier Identification per BOM Node

For each BOM line, identify the actual producing entity, not just the immediate contracted vendor. This distinction matters because:

- A Tier 1 vendor may be a distributor or contract manufacturer, not the true origin of the component.
- Procurement/ERP systems record the *contracted* party; the tier map requires the *producing* party, which may differ.

Data sources typically triangulated:

- ERP/procurement records (purchase orders, vendor master data)
- Supplier self-disclosure questionnaires (RFI/RFP responses, supplier onboarding forms)
- Certificates of origin and customs/trade data (import/export records tied to HS codes)
- Direct supplier audits and site visits
- Fourth-party mapping services and industry consortia data (e.g., shared mapping platforms in automotive and electronics sectors)

#### Step 3: Recursive Upstream Traversal

Once Tier 1 is identified, each Tier 1 supplier is queried (directly or via inference) for *its* suppliers, producing Tier 2. This recurses until:

- Raw material or natural resource extraction is reached, or
- Visibility is lost (supplier refuses disclosure, or traceability data doesn't exist), marking a **map boundary** rather than assuming absence of further tiers.

**Example**

For a focal product = lithium-ion battery pack:

- Tier 1: Battery cell manufacturer
- Tier 2: Cathode material producer, anode material producer, separator film manufacturer
- Tier 3: Lithium compound refiner, cobalt/nickel refiner
- Tier 4: Mining operations (spodumene, cobalt ore extraction)

Traversal depth is a design decision, not a fixed rule — see "Depth vs. Effort Trade-off" below.

#### Step 4: Node and Edge Attribution

Each node (supplier) and edge (relationship) in the map should carry structured metadata to make the map analytically useful rather than a static diagram:

| Attribute Type | Node-Level Examples | Edge-Level Examples |
| --- | --- | --- |
| Identity | Legal entity name, site/facility ID, geolocation | Contract ID, PO reference |
| Capacity | Production volume, capacity utilization % | Allocated volume to focal firm |
| Risk | Financial health score, single-vs-multi-sourced flag | Lead time, transport mode, transit risk |
| Compliance | Certifications (ISO, conflict minerals), audit status | Country-of-origin, tariff classification |
| Dependency | % revenue from focal firm, criticality rating | Substitutability score |

#### Step 5: Validation and Ground-Truthing

Maps built purely from top-down declarative data (supplier surveys) tend to have gaps and inaccuracies. Validation techniques:

- Cross-referencing shipment/customs data against declared supplier relationships
- Reconciling multiple Tier 1 suppliers' disclosures for shared Tier 2 nodes (consistency checks)
- On-site audits for critical or high-risk nodes only (cost-prioritized, not exhaustive)

**Conclusion:** A tier map is only as reliable as its weakest data source; validation is not optional for any node classified as critical or single-sourced.

### Depth vs. Effort Trade-off

Full n-tier mapping to raw material extraction is resource-intensive and rarely justified for every component. Standard practice segments mapping depth by criticality:

```mermaid
flowchart TD
    A[Focal Product BOM] --> B{Component Criticality Assessment}
    B -->|High criticality / high spend / single-source risk| C[Map to Tier 3-5+ / raw material]
    B -->|Medium criticality| D[Map to Tier 2]
    B -->|Low criticality / commodity / multi-sourced| E[Map to Tier 1 only]
    C --> F[Full Tier Map]
    D --> F
    E --> F
```

This prioritization approach is often called **criticality-weighted mapping** [Inference — terminology varies by organization; the underlying prioritization practice is well-documented in supply chain risk literature even where the exact label differs].

### Visual Tier Map Representation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420">
<title>Tier Map Construction for a Focal Product (svg_diagram)</title>
\<style\>
text { font-family: sans-serif; font-size: 12px; fill: #222; }
.tier-label { font-size: 11px; fill: #666; font-style: italic; }
rect { stroke: #333; stroke-width: 1; rx: 6; }
\</style\>

<text x="20" y="20" class="tier-label">Tier 3</text>

<rect x="20" y="30" width="120" height="40" fill="`#f4d7d7`" />

<text x="35" y="54">Raw Material Ext.</text>

<rect x="20" y="110" width="120" height="40" fill="#f4d7d7" />
<text x="45" y="134">Refiner</text>

<text x="200" y="20" class="tier-label">Tier 2</text>

<rect x="200" y="70" width="120" height="40" fill="`#f7e6c4`" />

<text x="215" y="94">Sub-material Mfr</text>

<text x="380" y="20" class="tier-label">Tier 1</text>

<rect x="380" y="70" width="120" height="40" fill="`#d8ecd4`" />

<text x="400" y="94">Component Mfr</text>

<text x="560" y="20" class="tier-label">Tier 0</text>

<rect x="560" y="70" width="140" height="40" fill="`#c9dcf5`" />

<text x="585" y="94">Focal Firm</text>

<rect x="560" y="150" width="140" height="40" fill="#e0d4f2" />
<text x="580" y="174">Distributor (T1-D)</text>
<rect x="560" y="230" width="140" height="40" fill="#e0d4f2" />
<text x="590" y="254">End Customer</text>
<line x1="80" y1="70" x2="80" y2="110" stroke="#555" marker-end="url(#arrow)" />
<line x1="140" y1="90" x2="200" y2="90" stroke="#555" marker-end="url(#arrow)" />
<line x1="320" y1="90" x2="380" y2="90" stroke="#555" marker-end="url(#arrow)" />
<line x1="500" y1="90" x2="560" y2="90" stroke="#555" marker-end="url(#arrow)" />
<line x1="630" y1="110" x2="630" y2="150" stroke="#555" marker-end="url(#arrow)" />
<line x1="630" y1="190" x2="630" y2="230" stroke="#555" marker-end="url(#arrow)" />
</svg>

### Common Construction Pitfalls

- **Static single-snapshot maps:** Supplier relationships and allocations shift; a tier map without a refresh cadence degrades quickly. [Inference — degradation rate is context-dependent on industry volatility]
- **Conflating contracted party with producing party**, especially with distributors, trading companies, and contract manufacturers acting as intermediaries.
- **Ignoring service and logistics nodes** (freight forwarders, 3PLs, customs brokers) that materially affect lead time and risk but don't appear in engineering BOMs.
- **Assuming linear chains** — real tier structures are directed graphs with shared nodes (a Tier 2 supplier feeding multiple Tier 1 suppliers), not trees; using tree-only data structures under-represents concentration risk.
- **Uniform mapping depth** regardless of component criticality, wasting effort on low-risk commodity inputs while under-investing in single-source critical paths.

### Output: Minimal Structured Tier Map Record (example schema)

```plaintext
{
  "focal_product_id": "SKU-4471-BATTPACK",
  "nodes": [
    {"id": "N0", "tier": 0, "name": "Focal Firm", "role": "OEM"},
    {"id": "N1", "tier": 1, "name": "Cell Manufacturer Co.", "role": "component_mfr"},
    {"id": "N2", "tier": 2, "name": "Cathode Materials Ltd.", "role": "sub_material_mfr"},
    {"id": "N3", "tier": 3, "name": "Lithium Refining Corp.", "role": "refiner"}
  ],
  "edges": [
    {"source": "N1", "target": "N0", "lead_time_days": 21, "single_sourced": false},
    {"source": "N2", "target": "N1", "lead_time_days": 35, "single_sourced": true},
    {"source": "N3", "target": "N2", "lead_time_days": 60, "single_sourced": true}
  ]
}
```

**Next Steps**

- Node Criticality Scoring for Mapped Suppliers
- Single-Source and Concentration Risk Identification within a Tier Map
- Multi-Tier Visibility Platforms and Data Standards (e.g., shared mapping consortia)
- Disruption Propagation Modeling Using a Constructed Tier Map
- Refresh Cadence and Change Management for Living Tier Maps