## Supply Chain Mapping Methodologies


### Overview and Scope

**Supply chain mapping** is the structured process of discovering, recording, validating, and maintaining a model of the organizations, sites, parts, flows, and dependencies that make up a supply chain. A **map** is the resulting artifact: a representation (diagram, table, database, or graph) that lets people answer questions such as "who supplies this part?", "where is it made?", and "what is exposed if this site fails?"

In a **tiered supply chain**, Tier-3 raw material processors feed Tier-2 component makers, who feed Tier-1 module suppliers, who feed OEMs, distribution networks, and customers. Most organizations know their Tier-1 suppliers well and know little about deeper tiers. Mapping methodologies exist to close that gap in a systematic, repeatable, and economical way.

No single method produces a complete and accurate multitier map. Practical programs combine methods, assign a confidence level to each recorded relationship, and refresh the map over time.

| Mapping purpose | Typical question | Preferred map type |
| --- | --- | --- |
| Risk and resilience | Which sites or sources are single points of failure? | Network map with geolocated sites |
| Compliance and due diligence | Where do minerals or materials originate? | Provenance (chain-of-custody) map |
| Quality and recall | Which lots contain a suspect input? | Traceability map at lot or serial level |
| Process improvement | Where are delays and waste in the flow? | Process (value stream) map |
| Sustainability | Where are emissions concentrated? | Flow map with emission factors |
| Strategic sourcing | How concentrated is spend by supplier or region? | Spend and dependency map |

### Map Types and Levels of Representation

| Map type | What it shows | Granularity | Typical form |
| --- | --- | --- | --- |
| **Structural (relationship) map** | Who supplies whom, by tier | Organization level | Tree, directed graph |
| **Site (geographic) map** | Where facilities, ports, and lanes are located | Facility with coordinates | GIS layer |
| **Bill-of-materials (BOM) map** | Which parts compose a product and which supplier provides each | Part level | Multi-level BOM linked to sources |
| **Process / value stream map** | Steps, times, inventory, and information flows | Process step | Flow diagram with timings |
| **Flow (material) map** | Volumes and values moving between nodes | Shipment or aggregate flow | Weighted graph, Sankey |
| **Chain-of-custody map** | Custody transfers of a material from origin to product | Lot or batch | Event log |
| **Risk overlay map** | Hazards and exposure laid over the network | Site and lane | Network plus hazard layers |
| **Information and financial flow map** | Orders, forecasts, payments, and data exchange | System or transaction | Interface and payment diagram |

Maps are built in layers. A common layering is: (1) entity layer (organizations), (2) site layer (facilities with locations), (3) part layer (what is supplied), (4) relationship layer (supplier-to-buyer links with volumes and dates), and (5) risk and attribute layer (hazards, certifications, financial health).

### Scoping and Planning a Mapping Program

#### Scoping Decisions

1. **Product or part scope:** start with products that carry the highest revenue, safety, or regulatory exposure.
2. **Depth:** the target tier depth per part (for example, Tier-2 for all critical parts, Tier-3 for single-source parts).
3. **Attribute set:** the minimum data required per node and link.
4. **Confidence requirement:** what level of verification is needed for each use (a regulatory claim needs stronger evidence than a screening analysis).
5. **Refresh cadence:** how often each part of the map is revalidated.
6. **Ownership:** who maintains the map and who may use it.

#### Prioritization

Mapping every part to every tier is rarely economical. A common ranking scores parts by impact, supply risk, and current visibility gap:

$$\text{Priority}(p)=\text{Impact}(p)\times\text{Supply risk}(p)\times\bigl(1-\text{Visibility}(p)\bigr)$$

Each factor is scored on a common scale such as 0 to 1. Parts with the highest priority are mapped first and deepest.

**Example: Choosing mapping depth**

| Part | Impact | Supply risk | Visibility | Priority | Target depth |
| --- | --- | --- | --- | --- | --- |
| Specialty resin (single source) | 0.90 | 0.80 | 0.20 | 0.576 | Tier-3 and raw material origin |
| Control chip (two sources) | 0.95 | 0.60 | 0.50 | 0.285 | Tier-2, plus foundry and substrate sites |
| Standard fastener | 0.30 | 0.20 | 0.70 | 0.018 | Tier-1 only |

The cut-offs that map a priority score to a target depth are organizational choices and should be documented.

#### Effort Estimation

For $n_1$ direct suppliers with an average of $b$ sub-suppliers per supplier per tier, the nominal number of relationships at tier $k$ is:

$$N_k\approx n_1\,b^{\,k-1}$$

**Example:** With $n_1=150$ and $b=4$: Tier-2 has about 600 nominal relationships and Tier-3 about 2,400. Shared suppliers reduce the count of distinct firms, but the effort of collecting, matching, and validating data grows roughly in proportion to the nominal count. This is why a full manual census beyond Tier-2 is seldom feasible, and why prioritization and automation matter.

### Core Mapping Methodologies

#### Methodology 1: Supplier Disclosure Cascade (Direct Engagement)

Each Tier-1 supplier is asked to identify its own suppliers for specified parts. Those suppliers are then asked to do the same, and the request cascades upstream.

**Procedure:**

1. Select in-scope parts and Tier-1 suppliers.
2. Issue a structured request (questionnaire or portal form) specifying data fields, definitions, and a deadline.
3. Collect responses, normalize identifiers, and match entities.
4. Identify new sub-tier suppliers and issue the next-level request through the supplier or directly (depending on contract rights).
5. Repeat until the target depth or until the raw material origin is reached.
6. Validate a sample through evidence or audit.

**Strengths:** relationships are declared by the parties themselves; builds supplier engagement; can reach non-public information.

**Limitations:** slow; response rates and quality vary; suppliers may resist disclosing sources for commercial reasons; each hop adds delay; data may be incomplete or inconsistent.

**Example: Cascade yield**

If 85% of suppliers respond at each hop and each responding supplier reports 90% of its true sub-tier suppliers, the share of true Tier-3 relationships captured is approximately:

$$0.85\times0.90\times0.85\times0.90\approx0.585$$

About 59% of true Tier-3 links would be captured, even with fairly good response behavior. This is an approximation assuming independence between hops, and it shows why declared data alone rarely gives full coverage [Inference].

#### Methodology 2: BOM-Driven Mapping

Start from the product's multi-level bill of materials and attach each part to its qualified sources.

**Procedure:**

1. Export the multi-level BOM for the product.
2. For each part, record the approved manufacturer list (AML) and supplier of record.
3. Link each part-supplier pair to sites and, where known, to the supplier's own sources of critical sub-components.
4. Flag parts with a single source or with sources sharing a site or region.

**Strengths:** ties the map directly to product risk; naturally supports AND/OR availability logic (a product needs all parts, and each part needs at least one working source).

**Limitations:** BOMs usually stop at the purchased part and do not show what is inside it; supplier-of-record data is often outdated.

#### Methodology 3: Spend- and Transaction-Data Mapping

Use accounts payable, purchase orders, customs declarations, or invoices to identify suppliers and flows.

**Procedure:**

1. Extract supplier, part category, location, and amounts from ERP and payment systems.
2. Standardize names and classify by commodity code.
3. Aggregate to produce Tier-1 spend by supplier, category, and region.

**Strengths:** quantitative, covers the entire direct supplier base, available without supplier effort.

**Limitations:** only reveals direct relationships; categories can be coarse; indirect spend and intermediaries obscure origin.

#### Methodology 4: Third-Party Data and Inference

Commercial and public data (customs and bill-of-lading records, corporate filings, ownership registries, certification databases, news, patents, and satellite or geospatial data) are mined to infer relationships and locate sites.

**Typical techniques:**

- **Trade-record linking:** matching shipper and consignee records to infer supplier-buyer links.
- **Ownership resolution:** following parent and subsidiary relationships to group entities.
- **Geolocation:** assigning coordinates to facilities from addresses or registry data.
- **Text mining:** extracting relationships ("X supplies Y") from documents and news.
- **Network inference:** predicting missing links using graph features (shared neighbors, similarity).

**Strengths:** wide coverage with little supplier effort; useful for filling gaps and cross-checking declarations.

**Limitations:** records are incomplete and delayed; many links are inferred and carry error; trade data often omit domestic flows; names are ambiguous. Inferred links should be stored with a probability or confidence value and not treated as fact.

For a link inferred from a similarity score $s$ with an empirical precision curve $\text{prec}(s)$, the expected number of true links among $n$ accepted candidates is:

$$\mathbb{E}[\text{true links}]=\sum_{i=1}^{n}\text{prec}(s_i)$$

**Example:** If 200 inferred links were accepted with an average estimated precision of 0.70, about 140 are expected to be correct and about 60 incorrect. A sample audit should estimate precision before the inferred links drive decisions.

#### Methodology 5: Platform and Network-Based Mapping

Suppliers join a shared digital platform and connect to their own partners, so the map builds through network effects.

**Strengths:** scalable once critical mass is reached; supports continuous updates; supplier-maintained.

**Limitations:** requires incentives and participation; platform data quality depends on supplier input; interoperability between platforms can be limited; confidentiality settings affect what the buyer can see.

#### Methodology 6: Site-Level and Geospatial Mapping

Identify and geolocate facilities, then overlay hazard data (flood, earthquake, storm, wildfire, political risk) and infrastructure (ports, rail, airports).

**Procedure:**

1. Compile the list of facilities with addresses.
2. Geocode to coordinates and verify (for example, with satellite imagery or registry data).
3. Overlay hazard layers and compute exposure for each site and lane.
4. Cluster sites to identify geographic concentration.

**Strengths:** supports regional-risk analysis even when relationships are unknown.

**Limitations:** does not show who supplies whom; geocoding errors (a headquarters address in place of the plant) are common.

A simple concentration measure is the Herfindahl–Hirschman Index (HHI) over regions $r$:

$$\text{HHI}=\sum_r s_r^2$$

where $s_r$ is the share of supply (or spend) from region $r$. Values near $1$ indicate heavy concentration. **Example:** Region shares of $0.60$, $0.30$, and $0.10$ give $\text{HHI}=0.36+0.09+0.01=0.46$.

#### Methodology 7: Value Stream and Process Mapping

Value stream mapping (VSM) documents the steps, cycle times, wait times, inventory, and information flows for a product family from supplier to customer. It is a process-oriented methodology and complements structural mapping.

**Key quantities:**

$$\text{Lead time}=\sum_i\bigl(\text{process time}_i+\text{wait time}_i\bigr),\qquad \text{Value-added ratio}=\frac{\sum_i\text{process time}_i}{\text{Lead time}}$$

**Example:** A part with 3 hours of total processing and 45 hours of total wait time through three tiers has lead time $48$ hours and a value-added ratio of $3/48=6.25\%$. Maps like this reveal where inventory and delays accumulate between tiers.

#### Methodology 8: Traceability and Chain-of-Custody Mapping

Record discrete events (receive, transform, ship, aggregate) tied to lots or serial numbers, so that origin and destination can be reconstructed.

**Event structure (what, where, when, why):**

| Element | Example |
| --- | --- |
| What | Lot ID, product ID, quantity |
| Where | Location identifier (site, dock) |
| When | Timestamp |
| Why | Business step (receiving, shipping, transformation) |

Traceability supports both **tracing back** (from a finished product to inputs and origins) and **tracking forward** (from an input lot to all finished goods that contain it). Key models include the **mass balance** approach (volumes in equal volumes out, used where physical segregation is impractical), **segregation** (certified material kept separate), and **identity preservation** (each unit's origin maintained).

**Example: Mass balance check**

A smelter receives 1,000 kg of certified material and 3,000 kg of uncertified material in a period. Under mass balance, it may sell at most 1,000 kg as certified. A claim of 1,500 kg certified output exceeds the balance and flags a discrepancy.

#### Methodology 9: Physical Audits, Site Visits, and Evidence Verification

On-site audits, document reviews (contracts, invoices, certificates), and independent verification confirm that declared or inferred links are real.

**Strengths:** highest confidence for the links examined.

**Limitations:** costly and sample-limited; audits are snapshots and may miss subcontracting.

#### Methodology 10: Hybrid Triangulation

Combine several methods and compare results. Where independent sources agree, confidence rises. Where they conflict, flag the link for review.

If two independent sources each assert a link with probability of being correct $p_1$ and $p_2$ (assuming independence of errors), a simple combined estimate that the link is real, given that both assert it and with prior $\pi$, can be computed with Bayes' rule using likelihood ratios $LR_i=\dfrac{p_i}{1-p_i}$ against a neutral baseline:

$$\text{odds}_{posterior}=\text{odds}_{prior}\times LR_1\times LR_2$$

**Example:** Prior odds of 1 (50%), a declared link with $p_1=0.8$ ($LR=4$) and an independent customs record with $p_2=0.7$ ($LR=2.33$):

$$\text{odds}_{posterior}=1\times4\times2.33=9.33\quad\Rightarrow\quad P\approx\frac{9.33}{10.33}\approx0.90$$

The independence assumption is often violated in practice (sources may copy each other), so this estimate is an upper-bound heuristic [Inference].

### Method Comparison

| Method | Depth reach | Coverage | Accuracy | Speed | Cost | Typical role |
| --- | --- | --- | --- | --- | --- | --- |
| Disclosure cascade | Medium to deep | Medium | Medium to high (declared) | Slow | Medium | Core for critical parts |
| BOM-driven | Part to Tier-1/2 | High for the BOM | Medium | Fast | Low | Anchor to product risk |
| Spend/transaction | Tier-1 | High | High for direct links | Fast | Low | Baseline of direct suppliers |
| Third-party inference | Deep | Broad | Variable | Fast | Medium | Gap filling and cross-check |
| Platform/network | Medium to deep | Depends on participation | Medium | Medium | Medium to high | Continuous update |
| Geospatial / site | Site level | Broad | Medium (geocoding) | Fast | Low to medium | Regional risk exposure |
| Value stream | Process | Narrow (product family) | High (observed) | Slow | Medium | Process improvement |
| Traceability / custody | Lot level | Narrow to medium | High (if data at source is sound) | Slow | High | Compliance and recall |
| Audit and verification | Targeted | Narrow | Highest | Slow | High | Validation sample |
| Hybrid triangulation | Deep | Broad | Highest overall | Medium | Medium to high | Recommended practice |

### Data Model for Mapping

#### Core Entities and Relationships

| Entity | Key attributes |
| --- | --- |
| Organization | Canonical ID, legal name, aliases, parent, identifiers (LEI, DUNS), country |
| Site | Site ID, address, latitude and longitude, geocode quality, capacity, processes |
| Part / material | Part number, description, commodity code, criticality, country of origin |
| Supply relationship | Supplier site, buyer site, part, volume share, start date, end date, last-confirmed date |
| Source evidence | Evidence type, source, date, reliability, reference |
| Confidence record | Status class, probability, method, reviewer |

#### Confidence Classes

Every relationship should carry a status that records how it is known:

| Status | Meaning | Typical use |
| --- | --- | --- |
| **Verified** | Confirmed by documentation, audit, or two independent sources | Compliance claims, high-stakes decisions |
| **Declared** | Stated by the supplier but not independently checked | Screening, exposure estimates |
| **Inferred** | Derived from third-party data or models | Hypotheses to be confirmed |
| **Unknown** | Known to exist (a gap) but not identified | Gap tracking and prioritization |

```mermaid
erDiagram
    ORGANIZATION ||--o{ SITE : operates
    SITE ||--o{ RELATIONSHIP : supplier_end
    SITE ||--o{ RELATIONSHIP : buyer_end
    PART ||--o{ RELATIONSHIP : supplied_in
    RELATIONSHIP ||--o{ EVIDENCE : supported_by
    RELATIONSHIP ||--|| CONFIDENCE : has
    ORGANIZATION ||--o{ ORGANIZATION : parent_of
    PART ||--o{ PART : component_of
```

#### Property-Graph Representation

A map is naturally a directed graph $G=(V,E)$ with sites or organizations as nodes and supply relationships as edges. In Cypher, a relationship with provenance and time:

```cypher
MERGE (s:Site {id: $supplierSite})
MERGE (b:Site {id: $buyerSite})
MERGE (s)-[r:SUPPLIES {part: $part}]->(b)
  ON CREATE SET r.status = $status,
                r.confidence = $confidence,
                r.source = $source,
                r.validFrom = date($validFrom),
                r.lastConfirmed = date($lastConfirmed);
```

Graph models make tasks such as "list every upstream source of Part X to any depth" and "find nodes shared by several Tier-2 suppliers" straightforward traversals. Syntax and features differ across database products and versions.

### Entity Resolution and Data Quality

A map is only as good as its identity layer. The same supplier appears under different names, addresses, and IDs across ERP, questionnaires, trade records, and registries.

**Workflow:**

1. **Standardize:** clean names (case, punctuation, legal suffixes), addresses, and country codes.
2. **Block:** group candidate pairs by cheap keys (country, first letters, postal prefix) to avoid comparing all $O(N^2)$ pairs.
3. **Score:** compute similarity from name (for example, Jaro–Winkler or token overlap), address, identifiers, and ownership.
4. **Decide:** accept above a high threshold, reject below a low threshold, and send the middle band to human review.
5. **Cluster and assign canonical IDs:** keep a crosswalk from each source ID to the canonical ID.
6. **Record provenance:** note which sources contributed to each merge.

**Error types:**

- **False merge:** two distinct firms combined, which can overstate concentration.
- **False split:** one firm treated as two, which hides concentration.

**Example: Matching quality**

On a labeled sample of 500 candidate pairs, a matcher accepts 220 as matches, of which 198 are true. There are 40 true matches it missed.

$$\text{Precision}=\frac{198}{220}=0.90,\qquad \text{Recall}=\frac{198}{198+40}=0.832,\qquad F_1=\frac{2\times0.90\times0.832}{0.90+0.832}\approx0.865$$

Thresholds should be tuned to the cost of each error type for the use case.

**Data quality dimensions to track:**

| Dimension | Metric |
| --- | --- |
| Completeness | Share of required fields populated |
| Accuracy | Share correct in a verified sample |
| Consistency | Share of records without cross-source conflicts |
| Timeliness | Age since last confirmation |
| Uniqueness | Duplicate rate after resolution |
| Geocode quality | Share of sites located at facility level (not headquarters or city centroid) |

### End-to-End Mapping Workflow

```mermaid
flowchart TD
    A[Define purpose, scope, and target depth] --> B[Prioritize parts and suppliers]
    B --> C[Extract internal data: ERP, BOM, AP, quality records]
    C --> D[Build Tier-1 baseline map]
    D --> E[Run disclosure cascade to sub-tier suppliers]
    D --> F[Enrich with third-party and geospatial data]
    E --> G[Entity resolution and canonical IDs]
    F --> G
    G --> H[Assign status and confidence to each link]
    H --> I[Load into graph or map repository]
    I --> J[Validate: supplier confirmation, audits, trace drills]
    J --> K{Meets target coverage and confidence?}
    K -->|No| B
    K -->|Yes| L[Analyze: concentration, single points of failure, exposure]
    L --> M[Operationalize: monitoring, alerts, playbooks]
    M --> N[Scheduled and event-triggered refresh]
    N --> B
```

#### Stage Detail

| Stage | Activities | Outputs |
| --- | --- | --- |
| 1. Scope | Define products, risk questions, depth, attributes | Mapping charter |
| 2. Prioritize | Score parts, choose method per part | Priority list, method plan |
| 3. Internal baseline | Extract ERP, BOM, AP, quality, logistics data | Tier-1 map, BOM-to-supplier links |
| 4. Outreach | Supplier engagement, questionnaires, portal onboarding | Declared sub-tier data |
| 5. Enrichment | Third-party data, geocoding, ownership, hazard layers | Inferred links, site coordinates |
| 6. Resolution | Standardize, match, assign canonical IDs | Clean entity and site tables |
| 7. Confidence | Label status, assign probabilities | Evidence-linked relationship records |
| 8. Validation | Confirm samples, audits, mock traces and drills | Verified links, precision estimates |
| 9. Analysis | Compute metrics and run scenarios | Risk and concentration findings |
| 10. Maintenance | Refresh, event updates, change control | Living map |

### Supplier Outreach Design

Response quality depends heavily on how the request is designed.

- **Be specific:** limit the request to in-scope parts and the minimum fields needed, with definitions and examples.
- **Use a standard template:** the same fields and codes across suppliers enable automated ingestion.
- **State the purpose and data handling:** explain what the data will be used for, who will see it, and how it is protected.
- **Offer reciprocity:** share benchmarks, demand signals, or capacity-planning support.
- **Support small suppliers:** provide lightweight forms, mobile access, and translation.
- **Cascade rights:** include flow-down clauses in contracts so that Tier-1 suppliers must request data from their own suppliers.
- **Follow up:** track response status and escalate to named owners.

**Minimum data set for a sub-tier relationship (example):**

| Field | Example |
| --- | --- |
| Supplier legal name and identifier | Legal entity name, LEI or DUNS |
| Site name, address, coordinates | Plant-level, not headquarters |
| Part or material supplied | Part number or commodity code |
| Approximate share of buyer's volume | Percent band |
| Alternate sources available | Yes, no, or count |
| Country of origin of the material | ISO code |
| Last confirmation date | Date |

### Confidence, Coverage, and Quality Metrics

| Metric | Definition | Formula |
| --- | --- | --- |
| Tier coverage ratio | Share of spend or critical parts mapped at tier $k$ | $\dfrac{\text{mapped at tier }k}{\text{total in scope}}$ |
| Verified share | Share of links in status "verified" | $\dfrac{\text{verified links}}{\text{total links}}$ |
| Declared-to-verified conversion | Share of declared links later verified | $\dfrac{\text{declared links verified}}{\text{declared links reviewed}}$ |
| Inference precision | Share of sampled inferred links confirmed | $\dfrac{\text{confirmed inferred}}{\text{sampled inferred}}$ |
| Unknown-link rate | Share of nodes with unresolved upstream sources | $\dfrac{\text{nodes with unknown upstream}}{\text{nodes}}$ |
| Staleness | Share of links not confirmed within the refresh window | $\dfrac{\text{stale links}}{\text{total links}}$ |
| Response rate | Share of suppliers answering requests | $\dfrac{\text{responses}}{\text{requests}}$ |
| Time to map exposure | Time to list affected parts after an event | measured per incident |

**Example: Quality summary**

A map holds 1,200 links: 300 verified, 540 declared, 300 inferred, 60 unknown. A sample of 50 inferred links found 33 confirmed.

- Verified share $=300/1200=25\%$
- Inference precision $=33/50=66\%$
- Expected true inferred links $\approx0.66\times300=198$

The statistical uncertainty on a sample of 50 is large (roughly plus or minus 13 percentage points at 95% confidence for a proportion near 0.66), so a larger sample should be taken before relying on the precision estimate.

### Analyzing the Map

Once built, the map supports quantitative analysis.

#### Single Points of Failure and Concentration

- **Single-source parts:** parts with exactly one qualified supplier edge.
- **Articulation points:** nodes whose removal disconnects part of the network.
- **Shared sub-tier nodes:** a Tier-3 source feeding several Tier-2 suppliers.
- **Regional concentration:** HHI by region for each part family.

**Example: Hidden concentration**

Two Tier-2 suppliers each supply 50% of a component. Both depend on the same Tier-3 refinery for the key material. The apparent diversification (two sources) is not real at the Tier-3 level, and the refinery is a single point of failure for 100% of the component. A Tier-1-only map misses this.

#### Exposure and Impact Assessment

For a hazard event with footprint $\mathcal{R}$, the exposed share of a part's supply is:

$$\text{Exposure}(p)=\sum_{i\in\text{sites}(p)}s_{ip}\cdot\mathbf{1}\bigl[\text{site } i\in\mathcal{R}\bigr]$$

where $s_{ip}$ is site $i$'s share of supply for part $p$. With BOM logic, a product is at risk when any of its required parts has no remaining operating source.

**Example:** A part has three sites with shares $0.5$, $0.3$, and $0.2$. A flood footprint covers the first two sites, so exposure $=0.8$. If inventory covers 30 days and the recovery estimate is 60 days, a shortfall is likely absent mitigation. Recovery time estimates are uncertain and should be treated as scenarios.

#### Time-to-Survive

$$\text{TTS}=\frac{\text{inventory on hand}}{\text{daily consumption rate}}$$

**Example:** 6,000 units on hand with consumption of 200 per day gives TTS $=30$ days. Comparing TTS with estimated time-to-recover (TTR) at each exposed node identifies where the map should trigger action.

### Python Implementation Examples

#### Building and Analyzing a Multitier Map with NetworkX

```python
import networkx as nx

edges = [
    # (supplier, buyer, part, status, confidence)
    ("Ref_A",  "Cell_1", "lithium",  "verified", 0.95),
    ("Ref_A",  "Cell_2", "lithium",  "inferred", 0.60),
    ("Mine_B", "Ref_A",  "ore",      "declared", 0.80),
    ("Cell_1", "Pack_X", "cells",    "verified", 0.95),
    ("Cell_2", "Pack_X", "cells",    "declared", 0.80),
    ("Pack_X", "OEM",    "pack",     "verified", 0.99),
]
tier = {"OEM": 0, "Pack_X": 1, "Cell_1": 2, "Cell_2": 2, "Ref_A": 3, "Mine_B": 4}

G = nx.DiGraph()
for s, b, part, status, conf in edges:
    G.add_edge(s, b, part=part, status=status, confidence=conf)
nx.set_node_attributes(G, tier, "tier")

# 1. All upstream sources of the OEM, with tier depth
for n in sorted(nx.ancestors(G, "OEM"), key=lambda x: G.nodes[x]["tier"]):
    print(f"{n:8s} tier={G.nodes[n]['tier']}")

# 2. Shared sub-tier nodes: nodes that feed more than one Tier-2 supplier
for n in G.nodes:
    downstream_t2 = [m for m in G.successors(n) if G.nodes[m]["tier"] == 2]
    if len(downstream_t2) > 1:
        print("Shared source:", n, "->", downstream_t2)

# 3. Verified share
total = G.number_of_edges()
verified = sum(1 for _, _, d in G.edges(data=True) if d["status"] == "verified")
print(f"Verified share = {verified}/{total} = {verified/total:.2f}")

# 4. Weakest-link path confidence from Mine_B to OEM
def path_conf(path):
    c = 1.0
    for u, v in zip(path[:-1], path[1:]):
        c *= G[u][v]["confidence"]
    return c

for p in nx.all_simple_paths(G, "Mine_B", "OEM"):
    print(" -> ".join(p), f"| path confidence ~ {path_conf(p):.3f}")
```

**Output**



```
Mine_B   tier=4
Ref_A    tier=3
Cell_1   tier=2
Cell_2   tier=2
Pack_X   tier=1
Shared source: Ref_A -> ['Cell_1', 'Cell_2']
Verified share = 3/6 = 0.50
Mine_B -> Ref_A -> Cell_1 -> Pack_X -> OEM | path confidence ~ 0.716
Mine_B -> Ref_A -> Cell_2 -> Pack_X -> OEM | path confidence ~ 0.451
```

The multiplication of edge confidences assumes independence and is a screening heuristic, not a calibrated probability. The order of nodes with equal tier values may vary by library version.

#### Entity Resolution Sketch

```python
import re
from difflib import SequenceMatcher

SUFFIX = re.compile(r"\b(ltd|limited|inc|corp|co|gmbh|llc|sa)\b\.?", re.I)

def norm(name):
    s = SUFFIX.sub("", name.lower())
    return re.sub(r"[^a-z0-9 ]", "", s).strip()

def sim(a, b):
    return SequenceMatcher(None, norm(a), norm(b)).ratio()

records = [
    ("R1", "Acme Metals Ltd",       "HK"),
    ("R2", "ACME Metal Limited",    "HK"),
    ("R3", "Acme Metals (HK)",      "HK"),
    ("R4", "Apex Metals Co.",       "HK"),
]

pairs = []
for i in range(len(records)):
    for j in range(i + 1, len(records)):
        a, b = records[i], records[j]
        if a[2] == b[2]:                       # blocking key: country
            pairs.append((a[0], b[0], round(sim(a[1], b[1]), 3)))

for a, b, s in sorted(pairs, key=lambda x: -x[2]):
    label = "match" if s >= 0.90 else "review" if s >= 0.75 else "no match"
    print(a, b, s, label)
```

**Output**

Similarity values depend on the string-matching implementation. For this sample, the three "Acme" records should score close to each other and well above the "Apex" pairs, and the middle-band pairs would go to human review. Thresholds must be tuned on labeled data, and string similarity alone is not enough for production resolution (add addresses, identifiers, and ownership).

### Maintaining the Map

A map decays as relationships change. Maintenance practices:

- **Validity dates:** each link has a start date and a last-confirmed date, and unconfirmed links age into "stale" status.
- **Scheduled refresh:** cadence set by criticality (for example, quarterly for critical parts, annually for others).
- **Event-triggered updates:** mergers, plant closures, new qualifications, audit findings, and incident reports trigger immediate review.
- **Change control:** record who changed what and why, and keep prior versions for point-in-time queries.
- **Drills:** periodically run a mock event ("a named Tier-3 site is down") and measure the time to produce the exposure list. Failures reveal gaps in the map and in the process.
- **Ownership and funding:** a named owner and a recurring budget, since mapping is a continuous capability and not a one-off project.

```mermaid
flowchart LR
    A[Link created<br/>status: inferred or declared] --> B[Confirmation and evidence]
    B --> C[Status: verified<br/>date stamped]
    C --> D{Confirmation window expired?}
    D -->|No| C
    D -->|Yes| E[Status: stale]
    E --> F[Re-confirm or retire]
    F -->|Re-confirmed| C
    F -->|No longer valid| G[Link end-dated]
    H[Trigger event<br/>M&A, closure, incident] --> E
```

### Governance, Confidentiality, and Legal Considerations

- **Data-sharing agreements:** specify purpose, permitted users, retention, and security obligations.
- **Confidentiality of sub-tier relationships:** use masking, aggregation, or a trusted third party so a supplier can disclose its sources without exposing them to its customer's competitors.
- **Competition law:** information exchange between competitors can raise antitrust concerns, so involve legal counsel when designing shared platforms or industry-level mapping [Unverified: applicability depends on jurisdiction and facts].
- **Data protection:** ownership and contact records may contain personal data, which should be minimized and protected.
- **Export controls and sanctions:** maps can support screening, and the data they hold may itself be sensitive.
- **Provenance of every record:** keep the source and method for each relationship so that conclusions can be audited and challenged.
- **Use limits:** state clearly what the map may and may not be used for (for example, risk management and compliance, not automatic supplier termination without review).

### Common Pitfalls

- **Boiling the ocean:** attempting uniform deep mapping across all spend. Prioritize by impact, risk, and visibility gap.
- **Treating the map as an event, not a capability:** no owner or refresh process leads to rapid decay.
- **Mixing declared, inferred, and verified data without labels:** hides uncertainty and leads to over-confident analysis.
- **Poor entity resolution:** false merges and false splits distort concentration metrics.
- **Headquarters geocoding:** placing a supplier at its corporate office instead of its plant corrupts regional-risk analysis.
- **Ignoring shared sub-tier nodes:** a tree view hides hidden concentration, and a graph view is needed.
- **Skipping validation:** unvalidated maps cannot support compliance claims or high-stakes decisions.
- **Questionnaire fatigue:** repeated, long, uncoordinated requests reduce response quality. Consolidate requests across business units.
- **Over-reliance on a single data source:** each source has systematic blind spots (trade data omit domestic flows, declarations omit sensitive sources).
- **Confusing a supplier of record with the actual manufacturing site:** contract entities and producing plants often differ.
- **Ignoring non-material flows:** logistics providers, energy, utilities, and software dependencies can be critical nodes.
- **Excluding the human review loop:** automated matching and inference need review for ambiguous cases.
- **Behavior may vary:** coverage, response rates, accuracy, and cost depend on industry, partner capability, region, and data availability.

### Key Points

- Mapping methodologies discover, record, validate, and maintain a model of the multitier network, and no single method is sufficient.
- Map types (structural, site, BOM, process, flow, custody, risk overlay) serve different purposes, and a map is best built in layers.
- Scope and prioritize by impact, supply risk, and visibility gap, because node counts grow roughly as $n_1 b^{k-1}$ with tier depth.
- Core methods include disclosure cascade, BOM-driven mapping, spend and transaction data, third-party inference, platform-based mapping, geospatial mapping, value stream mapping, traceability, and audit verification.
- Hybrid triangulation across methods gives the best combination of coverage and confidence, and conflicting sources should be flagged for review.
- Every relationship should carry a status (verified, declared, inferred, unknown), a confidence value, evidence, and validity dates.
- Entity resolution quality determines the accuracy of concentration and exposure analysis.
- A graph representation supports multi-hop analysis, shared-source detection, and exposure calculations.
- Mapping is a continuous capability that needs refresh cycles, event triggers, drills, ownership, and governance.

### Conclusion

Supply chain mapping methodologies give supply chain architects a disciplined way to move from knowing only direct suppliers to understanding the multitier structure behind critical products. Effective programs scope narrowly where risk is highest, combine disclosure, internal data, third-party inference, geospatial analysis, and verification, and record how each relationship is known so that analysis reflects real uncertainty. Entity resolution, a graph-based data model, and a maintenance process keep the map accurate enough to support exposure assessment, compliance evidence, and rapid response. The value of the map is realized when it is connected to monitoring, playbooks, and decisions, and when it is funded and governed as an ongoing capability.

### Related Topics

- Multitier visibility maturity and capability assessment
- Entity resolution and master data management for supplier networks
- Graph databases and knowledge graphs for supply networks
- Traceability standards and event-based data models
- Supplier questionnaires, onboarding, and collaboration platforms
- Geospatial risk analytics and hazard overlays
- Value stream mapping and lean supply chain analysis
- Supply chain risk assessment and exposure modeling
- Provenance and chain-of-custody models for responsible sourcing
- Data-sharing agreements and confidentiality-preserving analytics