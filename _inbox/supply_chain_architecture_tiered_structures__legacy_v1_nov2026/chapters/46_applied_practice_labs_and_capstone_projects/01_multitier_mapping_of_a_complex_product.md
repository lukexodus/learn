## Multitier Mapping of a Complex Product


**Multitier mapping** (also called n-tier supply chain mapping) is the practice of building a structured, queryable model of every component, material, supplier, and facility that contributes to a finished product, from the focal firm's direct suppliers (Tier 1) down to raw-material extraction. A single **bill of materials (BOM)** shows what a product contains. A multitier map joins the BOM to the supplier network, so the organization can see who makes each item, where, and what that supplier in turn depends on. This lab builds such a map for a representative complex product, analyzes it for single points of failure and hidden dependencies, and packages the result as a maintained capstone deliverable.

**Key Points**

- Tier numbers are relative to the focal firm (the OEM). A supplier that appears on several branches can hold several tier positions, so the map must keep all relationships and report the minimum tier.
- The BOM describes product structure and the supplier network describes organizational structure. The map is the many-to-many join of the two.
- Mapping depth should be proportional to criticality and risk, not uniform. Deep mapping of everything is rarely feasible; deep mapping of chokepoints is.
- Apparent dual sourcing at one tier can collapse onto a single upstream node several tiers down. Detecting these **hidden common dependencies** is one of the most valuable outputs of the exercise.
- Every edge needs a source, a confidence value, and an as-of date. A map without provenance cannot be trusted or maintained.

### Lab Overview

| Item | Description |
| --- | --- |
| Scenario | Map the supply network of an electric kick-scooter (a synthetic product with fictional firms) |
| Duration | About 10–14 hours of lab time, or a multi-week capstone when real data is used |
| Prerequisites | Basic Python, familiarity with BOMs and purchase data, and graph concepts (nodes and edges) |
| Tools | Python (pure standard library for the examples), a spreadsheet or CSV workflow, optionally a graph database such as Neo4j |
| Deliverables | Scoped plan, multi-level BOM, Tier-1 table, supplier data request, resolved entity list, graph dataset, analysis report, maintenance plan |

**Learning objectives**

1. Decompose a complex product into a multi-level BOM and prioritize items for deeper mapping.
2. Design a data model that separates parts, legal entities, sites, and sourcing relationships.
3. Collect and reconcile multi-source data with confidence scoring.
4. Compute tiers, completeness, single points of failure, and hidden common dependencies.
5. Present findings and a governance plan for keeping the map current.

### Core Concepts

- **Tier.** The supplier-to-OEM distance along sourcing relationships. Tier 1 sells directly to the OEM, Tier 2 sells to Tier 1, and so on.
- **Multi-level BOM.** A hierarchical parts list where each assembly lists its child components, down to raw materials.
- **Sourcing edge.** A directed relationship stating that a supplier site provides an item to a buyer, with attributes such as share of the buyer's need, contract type, and evidence source.
- **Legal entity versus site.** A company (legal entity) may operate many facilities (sites). Risk, geography, and capacity attach to sites, while ownership and contracts attach to legal entities.
- **Tier ambiguity.** A supplier can be Tier 1 on one branch and Tier 2 on another. The lab convention is to store every edge and compute tier as the shortest path to the OEM.
- **Frontier.** The set of terminal nodes where mapping stops. A terminal node that is a genuine raw-material source is a *resolved* end point. A terminal that is still an intermediate processor is an *unmapped frontier*.
- **Shared node.** A node that feeds more than one branch of the product. Shared nodes are the source of correlated failure.

**Purposes the map serves**

- Resilience: find single points of failure and concentration.
- Compliance: trace regulated inputs and screen for forced-labor, conflict, or sanctions exposure.
- Quality and recall: trace a defective lot back to its origin.
- Sustainability reporting: attribute emissions and material provenance.
- Procurement strategy: support dual sourcing and long-term agreements.

### Data Model

| Entity | Key Attributes |
| --- | --- |
| Product / Component | Part number, description, BOM level, quantity per parent, commodity or HS code |
| Material | Material code, grade, hazard or regulatory flags |
| Company (legal entity) | Legal name, registry or LEI identifier, parent company, country of incorporation |
| Site | Site ID, address, coordinates, country, capabilities, capacity |
| Supply edge | Supplier site, buyer site, item supplied, share of buyer's need, lead time, sole-source flag, source, confidence, as-of date |
| Ownership link | Parent, subsidiary, percentage stake |

```mermaid
erDiagram
    COMPANY ||--o{ SITE : operates
    COMPANY ||--o{ OWNERSHIP : "owner in"
    COMPONENT ||--o{ BOM_LINE : "parent in"
    COMPONENT ||--o{ BOM_LINE : "child in"
    SITE ||--o{ SUPPLY_EDGE : "supplier site"
    SITE ||--o{ SUPPLY_EDGE : "buyer site"
    COMPONENT ||--o{ SUPPLY_EDGE : "item supplied"
    SUPPLY_EDGE {
        string supplier_site_id
        string buyer_site_id
        string item_id
        float share
        string source
        float confidence
        date as_of
    }
```

**Identifiers.** Use stable keys to avoid duplicate entities: a Legal Entity Identifier (LEI, ISO 17442), a commercial registry number or D-U-N-S number for companies, a Global Location Number (GLN) for sites, ISO 3166 country codes, and Harmonized System (HS) codes for traded goods. Where no identifier exists, create an internal ID and record how it was derived.

### Mapping Workflow

```mermaid
flowchart TD
    A["1. Scope: product, purpose, criticality"] --> B["2. Decompose: multi-level BOM"]
    B --> C["3. Tier 1 from ERP and purchase data"]
    C --> D["4. Supplier cascade: declared sub-suppliers"]
    D --> E["5. Enrich: trade, registry, ownership, geography"]
    E --> F["6. Resolve entities and normalize"]
    F --> G["7. Build graph and score confidence"]
    G --> H["8. Analyze: SPOFs, shared nodes, geography, TTR and TTS"]
    H --> I["9. Report and plan mitigation"]
    I --> J["10. Maintain: triggers and refresh cadence"]
    J --> D
```

**Step 1: Scope.** Define the product, the question the map must answer (resilience, compliance, or both), the materials or regions of special interest, and the target depth.

**Step 2: Decompose.** Build the multi-level BOM and rank items for deeper mapping using a transparent score. A simple illustrative heuristic is $P_c = w_v V_c + w_k K_c + w_g G_c$, where $V_c$ is spend or value share, $K_c$ is criticality (stoppage impact and lack of substitutes), $G_c$ is geopolitical or regulatory exposure, and the weights $w$ are set by the team [Inference: weights are a judgment call, not a standard].

**Step 3: Tier 1.** Extract from the ERP system the approved vendor list, purchase orders, and contracts. Resolve each vendor to a legal entity and each shipping origin to a site.

**Step 4: Supplier cascade.** Ask each Tier 1 supplier to declare its own suppliers for the prioritized items (see the data request below). This is the main route to Tier 2.

**Step 5: Enrichment.** Add third-party data such as shipment records, corporate registries and ownership data, industry or certification directories, and geospatial data. Treat each source as an evidence type with its own reliability.

**Step 6: Entity resolution.** Merge duplicate and variant names into canonical entities (see the section below).

**Step 7: Graph build.** Load nodes and edges with provenance and compute confidence.

**Step 8: Analysis.** Compute tiers, completeness, single points of failure, shared nodes, geographic exposure, and revenue at risk.

**Step 9: Reporting.** Present findings with a prioritized mitigation list.

**Step 10: Maintenance.** Assign ownership, set refresh cadence, and define event triggers (supplier change, plant fire, sanction list update).

### Data Sources and Visibility Strategy by Tier

| Tier | Typical Sources | Method | Typical Gap |
| --- | --- | --- | --- |
| Tier 1 | ERP, approved vendor list, purchase orders, contracts | Direct extraction | Site-level detail and parent-company links missing |
| Tier 2 | Supplier cascade questionnaires, BOM-level declarations | Structured request with evidence | Low response rate, partial disclosure, confidentiality concerns |
| Tier 3 | Continued cascade, shipment (trade) data, industry directories | Triangulation across sources | Inferred links, multiple possible suppliers per shipment |
| Tier 4+ | Material-specific lists (smelters, refiners, mines), certification schemes, registries | Materials-first and chokepoint mapping | Raw-material origin rarely documented; blending of sources |

**Adaptive depth rule.** Map deeper where criticality, concentration, and regulatory exposure are high, and stop at the supplier of a commodity input where substitutes are plentiful.

### Supplier Cascade Data Request

A well-designed request is specific, short, and evidence-oriented. Provide a template with these fields:

```csv
tier1_supplier,component_id,subsupplier_legal_name,subsupplier_site_address,country,item_supplied,share_of_volume_pct,sole_source_flag,evidence_type,as_of_date
PackMakers,PACK-100,Example Cell Co Ltd,"Industrial Zone, Example City",CN,CELL,70,N,contract_extract,2026-09-30
```

**Design rules**

- Ask only for the prioritized components, not the whole BOM.
- Request site addresses and identifiers, not only names.
- Request share of volume and sole-source status; these drive resilience analysis.
- Provide a confidentiality statement and state how the data will be used, stored, and aggregated.
- Offer a secure submission channel and a fixed response date; follow up on non-responders.
- Record the evidence type (contract extract, invoice, self-declaration, audit report), because it feeds confidence scoring.

### Entity Resolution

The same supplier appears under variant names ("Shenzhen CellTech Co., Ltd." and "CellTech (Shenzhen) Co Ltd"). Entity resolution merges variants and separates look-alikes.

1. **Normalize:** lowercase, strip punctuation, remove legal suffixes, and sort tokens.
2. **Block:** compare only candidates sharing a country or postal region to limit comparisons.
3. **Score:** compute a string similarity (for example, a sequence-matching ratio or a token-based measure) and combine it with matching identifiers and addresses.
4. **Decide:** auto-merge above a high threshold when an identifier or address also agrees, send the middle band for human review, and reject low scores.
5. **Record:** keep the original raw names as aliases of the canonical entity.

In the lab code below, "Shenzhen CellTech Co., Ltd." versus "CellTech (Shenzhen) Co Ltd" scores 1.00, versus "Shenzhen Celltek Energy Ltd" scores 0.75, and versus an unrelated firm scores 0.17. A reasonable (illustrative) policy is auto-merge at or above 0.90 with a corroborating field, review between 0.60 and 0.90, and reject below 0.60 [Inference: thresholds should be calibrated on labeled examples].

### Confidence Scoring and Coverage Metrics

**Edge confidence.** Combine source reliability $r$ with recency decay, using a half-life $T_{1/2}$ in months:

$$c = r \cdot 2^{-\Delta t / T_{1/2}}$$

Illustrative source reliabilities: ERP or purchase record 1.0, supplier declaration with evidence 0.8, declaration without evidence 0.6, trade-data observation 0.6, commercial database entry 0.5, analyst inference 0.3 [Inference: values are lab conventions].

**Example**

A supplier declaration with evidence ($r=0.8$) that is 12 months old, with $T_{1/2}=24$ months:

$$c = 0.8 \cdot 2^{-12/24} \approx 0.566$$

**Completeness.** Let $T$ be the set of terminal nodes (nodes with no mapped suppliers) and $T_{raw}$ those that are genuine raw-material sources:

$$Q = \frac{|T_{raw}|}{|T|}$$

A value of 1.0 means every branch is traced to extraction. In the worked example, $Q = 4/7 \approx 0.57$.

**Other coverage metrics.** Depth per branch, share of BOM value mapped to each tier, share of edges with evidence-backed sources, and share of edges refreshed within the policy window.

### Worked Example: Electric Scooter

The focal firm is ScootCo. The product has four Tier-1 assemblies: battery pack, hub motor, controller, and frame. The dataset contains 24 supplier nodes across 5 tiers, with fictional company names and real country codes.

| Tier | Count | Nodes |
| --- | --- | --- |
| 1 | 4 | CircuitHub, FrameForge, MotorWorks, PackMakers |
| 2 | 7 | CellCo, CellCo2, ChipCo, ExtrudeCo, LaminateCo, MagnetCo, WireCo |
| 3 | 6 | CathodeCo, CathodeCo2, CuSmelter, FoundryX, NdRefiner, SmelterCo |
| 4 | 5 | BauxiteMine, CoRefiner, CoRefiner2, REMine, WaferCo |
| 5 | 2 | CoMine, CoMine2 |

Two features make the dataset instructive. First, CircuitHub supplies the controller directly to ScootCo and also supplies the battery management board to PackMakers, which illustrates tier ambiguity. Second, the cell branch looks dual-sourced but is not, as the diagram shows.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 380" width="960" height="380" role="img" aria-labelledby="svgmt">
<title id="svgmt">Hidden Common Dependency in the Battery Branch (svg_diagram)</title>
<rect width="960" height="380" fill="#ffffff" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Hidden Common Dependency in the Battery Branch (svg_diagram)</text>

<text x="75" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#374151`">Tier 0 (OEM)</text>

<text x="235" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#374151`">Tier 1</text>

<text x="395" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#374151`">Tier 2</text>

<text x="555" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#374151`">Tier 3</text>

<text x="715" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#374151`">Tier 4</text>

<text x="875" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#374151`">Tier 5</text>

<line x1="180" y1="190" x2="132" y2="190" stroke="#374151" stroke-width="1.5" marker-end="url(#arrm)" />
<line x1="340" y1="100" x2="292" y2="186" stroke="#374151" stroke-width="1.5" marker-end="url(#arrm)" />
<line x1="340" y1="280" x2="292" y2="194" stroke="#374151" stroke-width="1.5" marker-end="url(#arrm)" />
<line x1="500" y1="100" x2="452" y2="100" stroke="#374151" stroke-width="1.5" marker-end="url(#arrm)" />
<line x1="500" y1="100" x2="452" y2="276" stroke="#374151" stroke-width="1.5" marker-end="url(#arrm)" />
<line x1="500" y1="280" x2="452" y2="280" stroke="#374151" stroke-width="1.5" marker-end="url(#arrm)" />
<line x1="660" y1="100" x2="612" y2="100" stroke="#b91c1c" stroke-width="2" marker-end="url(#arrm)" />
<line x1="660" y1="100" x2="612" y2="276" stroke="#b91c1c" stroke-width="2" marker-end="url(#arrm)" />
<line x1="660" y1="280" x2="612" y2="280" stroke="#374151" stroke-width="1.5" marker-end="url(#arrm)" />
<line x1="820" y1="100" x2="772" y2="100" stroke="#b91c1c" stroke-width="2" marker-end="url(#arrm)" />
<line x1="820" y1="280" x2="772" y2="280" stroke="#374151" stroke-width="1.5" marker-end="url(#arrm)" />
<rect x="20" y="168" width="110" height="44" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="75" y="187" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">ScootCo</text>
<text x="75" y="203" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1f2937">OEM</text>
<rect x="180" y="168" width="110" height="44" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="235" y="187" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">PackMakers</text>
<text x="235" y="203" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1f2937">VN</text>
<rect x="340" y="78" width="110" height="44" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="395" y="97" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">CellCo</text>
<text x="395" y="113" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1f2937">CN</text>
<rect x="340" y="258" width="110" height="44" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="395" y="277" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">CellCo2</text>
<text x="395" y="293" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1f2937">KR</text>
<rect x="500" y="78" width="110" height="44" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="555" y="97" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">CathodeCo</text>
<text x="555" y="113" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1f2937">CN</text>
<rect x="500" y="258" width="110" height="44" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="555" y="277" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">CathodeCo2</text>
<text x="555" y="293" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1f2937">KR</text>
<rect x="660" y="78" width="110" height="44" rx="6" fill="#f3e8ff" stroke="#b91c1c" stroke-width="2.5" stroke-dasharray="6 4" />
<text x="715" y="97" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">CoRefiner</text>
<text x="715" y="113" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1f2937">CN</text>
<rect x="660" y="258" width="110" height="44" rx="6" fill="#f3e8ff" stroke="#7e22ce" stroke-width="1.5" />
<text x="715" y="277" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">CoRefiner2</text>
<text x="715" y="293" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1f2937">ID</text>
<rect x="820" y="78" width="110" height="44" rx="6" fill="#e0f2fe" stroke="#b91c1c" stroke-width="2.5" stroke-dasharray="6 4" />
<text x="875" y="97" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">CoMine</text>
<text x="875" y="113" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1f2937">CD</text>
<rect x="820" y="258" width="110" height="44" rx="6" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="875" y="277" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">CoMine2</text>
<text x="875" y="293" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1f2937">ID</text>
<g font-family="sans-serif" font-size="10" fill="#111827" paint-order="stroke" stroke="#ffffff" stroke-width="3">
<text x="298" y="135">70%</text>
<text x="298" y="255">30%</text>
<text x="466" y="94">100%</text>
<text x="478" y="205">60%</text>
<text x="466" y="274">40%</text>
<text x="626" y="94">100%</text>
<text x="638" y="205">50%</text>
<text x="626" y="274">50%</text>
<text x="786" y="94">100%</text>
<text x="786" y="274">100%</text>
</g>

<text x="20" y="338" font-family="sans-serif" font-size="12" fill="`#b91c1c`" font-weight="bold">Red: shared upstream dependency (CoRefiner and CoMine)</text>

<text x="20" y="356" font-family="sans-serif" font-size="12" fill="`#1f2937`">CellCo and CellCo2 look like dual sourcing at Tier 2, but both cathode paths lead mostly to one Tier 4 refiner.</text>

</svg>

**Availability propagation model.** To quantify the effect of losing a node, define the availability $a(n)$ of node $n$ as the fraction of its normal output it can still deliver. A node needs every one of its input items (an AND), but each item can be supplied by several suppliers in proportion to their shares (a weighted OR):

$$a(n) = \min_{i \in I(n)} \sum_{s \in S(n,i)} w_{s,n,i} \, a(s)$$

Here $I(n)$ is the set of items node $n$ requires, $S(n,i)$ the suppliers of item $i$ to $n$, and $w$ the supplier's share. A removed node has $a(n)=0$, and a terminal node has $a(n)=1$. The product's availability is $a$ of the OEM. This is a screening model that assumes output scales with the scarcest input and ignores inventory, substitution, rerouting, and recovery time, so treat it as a first-pass indicator [Inference: simplification].

**Time-to-Recover (TTR)** is the time a node needs to return to full function after a disruption, and **Time-to-Survive (TTS)** is how long the downstream chain can keep operating from inventory and backup supply. Revenue at risk for a node removal combines them with weekly revenue $R_w$:

$$\text{RaR}_n = (1 - a_{-n}) \cdot R_w \cdot \max(0, TTR_n - TTS_n)$$

where $a_{-n}$ is the product availability with node $n$ removed.

**Findings (from the code below)**

| Removed Node | Tier | Product Availability |
| --- | --- | --- |
| Any of 16 single-path nodes (all four Tier-1 nodes, ChipCo, ExtrudeCo, LaminateCo, MagnetCo, WireCo, CuSmelter, FoundryX, NdRefiner, SmelterCo, BauxiteMine, REMine, WaferCo) | 1–4 | 0.00 |
| CoRefiner | 4 | 0.06 |
| CoMine | 5 | 0.06 |
| CathodeCo | 3 | 0.12 |
| CellCo | 2 | 0.30 |
| CellCo2 | 2 | 0.70 |
| CathodeCo2 | 3 | 0.88 |
| CoRefiner2 | 4 | 0.94 |
| CoMine2 | 5 | 0.94 |

**Interpretation**

- 16 of the 24 supplier nodes are single points of failure: removing any one of them drops product availability to zero.
- Losing CellCo removes 70% of cell supply, which matches its share. The more important finding is that losing CoRefiner, three tiers deeper, removes 94% of cell supply, because both cathode makers draw from it. The visible Tier-2 dual sourcing hides a Tier 4 dependency.
- Removing all Chinese nodes or all Taiwanese nodes reduces availability to 0.00 in this dataset, so geographic exposure is a distinct failure mode from supplier exposure.
- Under illustrative assumptions (weekly revenue of $1,000,000 and the TTR/TTS pairs in the code), revenue at risk is about $20.0 million for FoundryX, $16.9 million for CoRefiner, $7.0 million for CellCo, and $1.1 million for CoRefiner2. A Tier 3 foundry carries the largest exposure, which shows why depth must follow risk and not tier number.
- The completeness value is 0.57 (4 of 7 terminal nodes are raw-material sources). LaminateCo, CuSmelter, and WaferCo are unresolved frontier nodes that need further mapping.

### Practical Implementation

The following pure-Python script computes tiers, completeness, node-removal availability, country scenarios, revenue at risk, name matching, and confidence. Numeric output can vary slightly by Python version, and sample data is synthetic.

```python
from collections import defaultdict, deque
from difflib import SequenceMatcher
import re

OEM = "ScootCo"

# (supplier, buyer, item, share of the buyer's need for that item)
EDGES = [
    ("PackMakers", "ScootCo", "PACK", 1.0),
    ("MotorWorks", "ScootCo", "MOTOR", 1.0),
    ("CircuitHub", "ScootCo", "CONTROLLER", 1.0),
    ("FrameForge", "ScootCo", "FRAME", 1.0),
    ("CellCo", "PackMakers", "CELL", 0.7),
    ("CellCo2", "PackMakers", "CELL", 0.3),
    ("CircuitHub", "PackMakers", "BMS", 1.0),
    ("MagnetCo", "MotorWorks", "MAGNET", 1.0),
    ("WireCo", "MotorWorks", "WIRE", 1.0),
    ("ChipCo", "CircuitHub", "MCU", 1.0),
    ("LaminateCo", "CircuitHub", "PCB", 1.0),
    ("ExtrudeCo", "FrameForge", "EXTRUSION", 1.0),
    ("CathodeCo", "CellCo", "CATHODE", 1.0),
    ("CathodeCo", "CellCo2", "CATHODE", 0.6),
    ("CathodeCo2", "CellCo2", "CATHODE", 0.4),
    ("NdRefiner", "MagnetCo", "ND_OXIDE", 1.0),
    ("FoundryX", "ChipCo", "WAFER_FAB", 1.0),
    ("SmelterCo", "ExtrudeCo", "AL_BILLET", 1.0),
    ("CuSmelter", "WireCo", "CU_ROD", 1.0),
    ("CoRefiner", "CathodeCo", "CO_SULFATE", 1.0),
    ("CoRefiner", "CathodeCo2", "CO_SULFATE", 0.5),
    ("CoRefiner2", "CathodeCo2", "CO_SULFATE", 0.5),
    ("CoMine", "CoRefiner", "CO_HYDROXIDE", 1.0),
    ("CoMine2", "CoRefiner2", "CO_HYDROXIDE", 1.0),
    ("REMine", "NdRefiner", "RE_ORE", 1.0),
    ("WaferCo", "FoundryX", "SI_WAFER", 1.0),
    ("BauxiteMine", "SmelterCo", "BAUXITE", 1.0),
]
COUNTRY = {
    "PackMakers": "VN", "MotorWorks": "CN", "CircuitHub": "MY", "FrameForge": "PL",
    "CellCo": "CN", "CellCo2": "KR", "MagnetCo": "CN", "WireCo": "IN",
    "ChipCo": "US", "LaminateCo": "TW", "ExtrudeCo": "DE", "CathodeCo": "CN",
    "CathodeCo2": "KR", "NdRefiner": "CN", "FoundryX": "TW", "SmelterCo": "AE",
    "CuSmelter": "CL", "CoRefiner": "CN", "CoRefiner2": "ID", "CoMine": "CD",
    "CoMine2": "ID", "REMine": "MM", "WaferCo": "JP", "BauxiteMine": "GN",
}
RAW_SOURCES = {"CoMine", "CoMine2", "REMine", "BauxiteMine"}

suppliers_of = defaultdict(list)   # buyer -> [(supplier, item, share)]
for s, b, i, w in EDGES:
    suppliers_of[b].append((s, i, w))

# 1) Tier = shortest supplier-to-OEM distance
tier = {OEM: 0}
q = deque([OEM])
while q:
    n = q.popleft()
    for s, _, _ in suppliers_of[n]:
        if s not in tier:
            tier[s] = tier[n] + 1
            q.append(s)
by_tier = defaultdict(list)
for n, t in tier.items():
    if n != OEM:
        by_tier[t].append(n)
for t in sorted(by_tier):
    print(f"Tier {t}: {len(by_tier[t])} nodes -> {sorted(by_tier[t])}")

# 2) Mapping completeness: terminal nodes that are true raw-material sources
terminals = [n for n in tier if n != OEM and not suppliers_of[n]]
raw = [n for n in terminals if n in RAW_SOURCES]
print("terminals:", sorted(terminals))
print(f"completeness: {len(raw)}/{len(terminals)} = {len(raw)/len(terminals):.2f}")


# 3) Weighted-OR / min-AND availability propagation
def availability(node, removed, memo=None):
    memo = {} if memo is None else memo
    if node in memo:
        return memo[node]
    if node in removed:
        memo[node] = 0.0
        return 0.0
    needs = defaultdict(float)
    for s, item, w in suppliers_of[node]:
        needs[item] += w * availability(s, removed, memo)
    memo[node] = 1.0 if not needs else min(needs.values())
    return memo[node]


print("\nnode          avail_if_removed")
results = {}
for n in sorted(tier, key=lambda x: (tier[x], x)):
    if n == OEM:
        continue
    results[n] = availability(OEM, {n})
for n, a in sorted(results.items(), key=lambda kv: (kv[1], tier[kv[0]], kv[0])):
    if a < 1.0:
        print(f"{n:12s} T{tier[n]}  {a:5.2f}")

spof = [n for n, a in results.items() if a == 0.0]
print("single points of failure:", len(spof), "of", len(results))

# 4) Country scenario
for c in ("CN", "TW"):
    out = {n for n, k in COUNTRY.items() if k == c}
    print(f"remove {c}: availability = {availability(OEM, out):.2f}")

# 5) Revenue at risk from TTR/TTS gap
weekly_rev = 1_000_000
ttr_tts = {"CoRefiner": (26, 8), "CoRefiner2": (26, 8), "CellCo": (16, 6), "FoundryX": (30, 10)}
print()
for n, (ttr, tts) in ttr_tts.items():
    loss = 1 - results[n]
    print(f"{n:11s} loss={loss:4.2f} gap={max(0, ttr - tts):2d}w  "
          f"at_risk={loss * weekly_rev * max(0, ttr - tts):12,.0f}")

# 6) Name matching for entity resolution
SUFFIX = r"\b(co|ltd|limited|inc|corp|corporation|gmbh|llc|sa)\b"


def norm(name):
    s = re.sub(r"[^\w\s]", " ", name.lower())
    s = re.sub(SUFFIX, " ", s)
    return " ".join(sorted(s.split()))


pairs = [("Shenzhen CellTech Co., Ltd.", "CellTech (Shenzhen) Co Ltd"),
         ("Shenzhen CellTech Co., Ltd.", "Shenzhen Celltek Energy Ltd"),
         ("Shenzhen CellTech Co., Ltd.", "Hanoi PackWorks JSC")]
print()
for a, b in pairs:
    print(f"{SequenceMatcher(None, norm(a), norm(b)).ratio():.2f}  {a} | {b}")

# 7) Confidence with recency decay
r, months, half_life = 0.8, 12, 24
print("confidence:", round(r * 2 ** (-months / half_life), 3))
```

**Output**

```text
Tier 1: 4 nodes -> ['CircuitHub', 'FrameForge', 'MotorWorks', 'PackMakers']
Tier 2: 7 nodes -> ['CellCo', 'CellCo2', 'ChipCo', 'ExtrudeCo', 'LaminateCo', 'MagnetCo', 'WireCo']
Tier 3: 6 nodes -> ['CathodeCo', 'CathodeCo2', 'CuSmelter', 'FoundryX', 'NdRefiner', 'SmelterCo']
Tier 4: 5 nodes -> ['BauxiteMine', 'CoRefiner', 'CoRefiner2', 'REMine', 'WaferCo']
Tier 5: 2 nodes -> ['CoMine', 'CoMine2']
terminals: ['BauxiteMine', 'CoMine', 'CoMine2', 'CuSmelter', 'LaminateCo', 'REMine', 'WaferCo']
completeness: 4/7 = 0.57

node          avail_if_removed
CircuitHub   T1   0.00
FrameForge   T1   0.00
MotorWorks   T1   0.00
PackMakers   T1   0.00
ChipCo       T2   0.00
ExtrudeCo    T2   0.00
LaminateCo   T2   0.00
MagnetCo     T2   0.00
WireCo       T2   0.00
CuSmelter    T3   0.00
FoundryX     T3   0.00
NdRefiner    T3   0.00
SmelterCo    T3   0.00
BauxiteMine  T4   0.00
REMine       T4   0.00
WaferCo      T4   0.00
CoRefiner    T4   0.06
CoMine       T5   0.06
CathodeCo    T3   0.12
CellCo       T2   0.30
CellCo2      T2   0.70
CathodeCo2   T3   0.88
CoRefiner2   T4   0.94
CoMine2      T5   0.94
single points of failure: 16 of 24
remove CN: availability = 0.00
remove TW: availability = 0.00

CoRefiner   loss=0.94 gap=18w  at_risk=  16,920,000
CoRefiner2  loss=0.06 gap=18w  at_risk=   1,080,000
CellCo      loss=0.70 gap=10w  at_risk=   7,000,000
FoundryX    loss=1.00 gap=20w  at_risk=  20,000,000

1.00  Shenzhen CellTech Co., Ltd. | CellTech (Shenzhen) Co Ltd
0.75  Shenzhen CellTech Co., Ltd. | Shenzhen Celltek Energy Ltd
0.17  Shenzhen CellTech Co., Ltd. | Hanoi PackWorks JSC

confidence: 0.566
```

### Graph Database Queries

A graph database makes traversal queries concise. The following Cypher examples assume nodes labeled `Company` and relationships `SUPPLIES` from supplier to buyer. Syntax and performance can vary by database version.

```cypher
// Tier of every upstream supplier (shortest path to the OEM)
MATCH p = (s:Company)-[:SUPPLIES*1..6]->(oem:Company {name: 'ScootCo'})
RETURN s.name AS supplier, min(length(p)) AS tier
ORDER BY tier, supplier;

// Shared nodes: suppliers that feed more than one Tier-1 branch
MATCH (t1:Company)-[:SUPPLIES]->(:Company {name: 'ScootCo'})
MATCH (s:Company)-[:SUPPLIES*1..5]->(t1)
WITH s, collect(DISTINCT t1.name) AS branches
WHERE size(branches) > 1
RETURN s.name AS shared_node, branches
ORDER BY size(branches) DESC;
```

Note that the second query will report CircuitHub only if it is also reachable through another Tier-1 branch. In the example data it supplies ScootCo directly and PackMakers, so it appears as a Tier-1 node with a second route.

### Analysis Playbook

1. **Single points of failure.** Run node-removal availability (above) and list nodes where availability drops below a threshold such as 0.5.
2. **Hidden common dependencies.** Find nodes shared across ostensibly independent suppliers, including shared parent companies. Use the ownership table to collapse subsidiaries to their parents before testing independence.
3. **Geographic concentration.** Aggregate nodes and weighted flows by country or region per tier. The Herfindahl–Hirschman Index (HHI), the sum of squared market shares expressed in percent, summarizes concentration, with values above 2,500 conventionally treated as high in competition analysis [Inference: threshold borrowed from antitrust practice].
4. **Criticality ranking.** Rank nodes by revenue at risk using TTR and TTS, and by lead time and substitutability.
5. **Regulatory screen.** Flag nodes in regions or sectors subject to import restrictions, sanctions, or due diligence rules.
6. **Frontier review.** List unresolved terminal nodes and decide whether to map further, accept the risk, or require supplier attestations.

### Reporting and Governance

**Deliverables**

- A one-page summary showing tier counts, completeness, and top five risks.
- The map dataset (nodes, edges, provenance) in an agreed format, with a data dictionary.
- A prioritized mitigation register (dual-qualify a supplier, add buffer stock, renegotiate contract, map deeper).

**Maintenance**

- **Ownership.** Assign a data steward per product family and an executive sponsor.
- **Cadence.** Refresh Tier 1 continuously from ERP, and deeper tiers on a risk-based schedule (for example, annually for critical items).
- **Triggers.** Supplier change, new product revision, site incident, ownership change, or sanctions-list update should trigger a targeted refresh.
- **Quality control.** Sample edges for verification through audits or supplier confirmation.

| KPI | Definition | Purpose |
| --- | --- | --- |
| Completeness $Q$ | Raw-material terminals divided by all terminals | Depth quality |
| Mapped spend share | BOM value mapped to each tier | Coverage |
| Evidence-backed edge share | Edges with documentary or observed evidence | Reliability |
| Average edge confidence | Mean of $c$ across edges | Freshness and trust |
| Shared-node count | Nodes feeding multiple branches | Hidden dependency |
| SPOF count | Nodes whose loss drops availability below threshold | Resilience |
| Refresh compliance | Edges updated within policy window | Governance |

### Regulatory and Ethical Considerations

- **Regulatory drivers.** Several regimes push firms to trace inputs below Tier 1, including the US Uyghur Forced Labor Prevention Act (rebuttable presumption on certain goods), the EU Forced Labour Regulation, EU due diligence obligations for batteries, the EU Corporate Sustainability Due Diligence Directive, and national supply chain due diligence laws such as Germany's [Unverified: dates, thresholds, and scope for several of these regimes have been revised or postponed; verify against current legal texts].
- **Confidentiality and competition law.** Supplier data is commercially sensitive. Use non-disclosure agreements, limit access by role, and aggregate where possible. Avoid collecting or circulating competitively sensitive details (such as prices or volumes) in ways that could facilitate collusion; involve legal counsel for cross-company data sharing. This is not legal advice.
- **Data protection.** Contact details of supplier staff may be personal data under privacy law; minimize collection and set retention limits.
- **Supplier burden.** Requests should be proportionate. Reuse standard formats and avoid duplicate questionnaires across customers.
- **Fair use of results.** Treat risk flags as prompts for dialogue and remediation, not as automatic grounds for abrupt termination, which can harm workers and push risk into less visible channels.

### Common Pitfalls

- Treating the supply chain as a linear chain instead of a network with shared nodes.
- Mixing legal entities and sites, which hides geographic and capacity risk.
- Counting nodes instead of weighting by flow share and criticality.
- Trusting declared dual sourcing without checking upstream overlap.
- Ignoring non-material inputs such as logistics hubs, energy, software, and process reagents.
- Ignoring ownership, so two "independent" suppliers with the same parent are counted twice.
- Building a one-time snapshot with no refresh process.
- Mapping everything to the same depth instead of following risk.

### Capstone Deliverables and Rubric

| Component | Weight | Evidence of Mastery |
| --- | --- | --- |
| Scope and BOM decomposition | 15% | Clear purpose, multi-level BOM, transparent prioritization |
| Data model and sourcing | 20% | Entity separation, identifiers, documented sources, supplier request design |
| Entity resolution and confidence | 15% | Normalization method, thresholds, provenance fields |
| Graph analysis | 25% | Correct tiers, SPOFs, hidden dependencies, geography, revenue at risk |
| Reporting and mitigation | 15% | Actionable register, clear communication of uncertainty |
| Governance plan | 10% | Ownership, cadence, triggers, KPIs |

**Stretch extensions.** Add logistics nodes and ports, ownership edges, inventory buffers and substitution options, probabilistic failure rates, and a time-expanded model that includes recovery time.

### Limitations

- The availability model is static and ignores inventory, substitution, and rerouting, so it screens for risk and does not forecast outcomes.
- Declared data can be incomplete or inaccurate, and inferred links from trade data can be wrong.
- Raw-material origin is often blended and cannot always be traced to a specific site.
- Map accuracy decays as the network changes, so maintenance is part of the deliverable.
- The synthetic example uses fictional firms, so numeric results illustrate method and not real-world exposure.

**Conclusion**

A multitier map turns a list of suppliers into a model of dependency. The practical value comes from a few disciplined choices: separating parts, entities, and sites; recording provenance and confidence on every edge; mapping deeper where risk is concentrated; and testing the network for single points of failure and hidden common dependencies. The scooter example shows why this matters, because a visibly dual-sourced battery branch depended on one refiner three tiers below the nearest supplier. A map that is owned, refreshed, and linked to mitigation decisions becomes a standing capability rather than a one-off report.

**Related Topics**

- Multi-level bills of materials and where-used analysis
- Entity resolution and master data management for suppliers
- Supply chain risk scoring and Time-to-Recover and Time-to-Survive analysis
- Graph databases and network analysis for supply chains
- Supplier cascade programs and questionnaire design
- Trade-data analytics and shipment-record mining
- Responsible sourcing due diligence and chain-of-custody models
- Digital product passports and product traceability standards
- Supply chain digital twins and scenario simulation
- Mitigation strategies: dual sourcing, buffer stock, and long-term agreements