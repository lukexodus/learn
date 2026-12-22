## Sub Tier Discovery Techniques


### Overview

**Sub-tier discovery** is the set of methods used to identify, characterize, and verify the suppliers that sit beyond a focal company's direct (Tier 1) relationships. These are the Tier 2, Tier 3, and deeper suppliers that the focal firm has no contract with. The output is a **multi-tier supply network graph** in which each supplier, facility, and supply relationship carries a **confidence score** and a **source trail**.

Discovery matters because most disruption, compliance, and sustainability exposure originates below Tier 1. Examples include a single sole-source semiconductor foundry, a mine with forced-labor exposure, and a smelter on a sanctions list.

Discovery is a probabilistic inference problem, not a one-time survey. No single technique reaches every tier with high confidence, so mature programs combine several techniques and fuse the evidence.

### Why Sub-Tiers Are Hidden

#### Structural Causes

- **Contractual privity:** The focal firm contracts only with Tier 1, which controls what it discloses about its own suppliers.
- **Commercial confidentiality:** Suppliers treat their sourcing as competitive intelligence.
- **Fan-out:** The number of entities grows geometrically with depth.
- **Intermediaries:** Distributors, traders, and brokers mask the true origin of a part or material.
- **Dynamic networks:** Suppliers switch sub-suppliers faster than most mapping exercises refresh.
- **Identifier fragmentation:** The same legal entity appears under different names, addresses, and IDs across systems.

#### Fan-Out Model

A simple model estimates the number of entities at tier $k$ before de-duplication:

$$N_k = N_1 \cdot b^{k-1}$$

Here $N_1$ is the number of Tier 1 suppliers and $b$ is the average number of distinct suppliers each supplier uses. For an illustrative $N_1=200$ and $b=4$, the model gives $N_2=800$, $N_3=3200$, and $N_4=12800$. Real networks have heavy overlap (shared refineries, foundries, resin makers), so the true unique counts grow more slowly. This overlap is why deep tiers often **converge on a small number of chokepoints**, and why finding them has outsized value.

#### Visibility Decay

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" role="img">
<title>Sub-Tier Visibility Decay (svg_diagram)</title>
<rect width="800" height="340" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Sub-Tier Visibility Decay (svg_diagram)</text>
<text x="10" y="65" font-family="Arial, sans-serif" font-size="12" fill="#333333">OEM</text>
<text x="10" y="125" font-family="Arial, sans-serif" font-size="12" fill="#333333">Tier 1</text>
<text x="10" y="185" font-family="Arial, sans-serif" font-size="12" fill="#333333">Tier 2</text>
<text x="10" y="245" font-family="Arial, sans-serif" font-size="12" fill="#333333">Tier 3</text>
<text x="10" y="305" font-family="Arial, sans-serif" font-size="12" fill="#333333">Tier 4+</text>
<rect x="200" y="45" width="100" height="30" rx="4" fill="#1f4e79" fill-opacity="1.0" />
<rect x="110" y="105" width="80" height="30" rx="4" fill="#1f4e79" fill-opacity="0.85" />
<rect x="210" y="105" width="80" height="30" rx="4" fill="#1f4e79" fill-opacity="0.85" />
<rect x="310" y="105" width="80" height="30" rx="4" fill="#1f4e79" fill-opacity="0.85" />
<rect x="105" y="165" width="40" height="30" rx="3" fill="#1f4e79" fill-opacity="0.6" />
<rect x="155" y="165" width="40" height="30" rx="3" fill="#1f4e79" fill-opacity="0.6" />
<rect x="205" y="165" width="40" height="30" rx="3" fill="#1f4e79" fill-opacity="0.6" />
<rect x="255" y="165" width="40" height="30" rx="3" fill="#1f4e79" fill-opacity="0.6" />
<rect x="305" y="165" width="40" height="30" rx="3" fill="#1f4e79" fill-opacity="0.6" />
<rect x="355" y="165" width="40" height="30" rx="3" fill="#1f4e79" fill-opacity="0.6" />
<rect x="103" y="225" width="20" height="30" rx="2" fill="#1f4e79" fill-opacity="0.35" />
<rect x="128" y="225" width="20" height="30" rx="2" fill="#1f4e79" fill-opacity="0.35" />
<rect x="153" y="225" width="20" height="30" rx="2" fill="#1f4e79" fill-opacity="0.35" />
<rect x="178" y="225" width="20" height="30" rx="2" fill="#1f4e79" fill-opacity="0.35" />
<rect x="203" y="225" width="20" height="30" rx="2" fill="#1f4e79" fill-opacity="0.35" />
<rect x="228" y="225" width="20" height="30" rx="2" fill="#1f4e79" fill-opacity="0.35" />
<rect x="253" y="225" width="20" height="30" rx="2" fill="#1f4e79" fill-opacity="0.35" />
<rect x="278" y="225" width="20" height="30" rx="2" fill="#1f4e79" fill-opacity="0.35" />
<rect x="303" y="225" width="20" height="30" rx="2" fill="#1f4e79" fill-opacity="0.35" />
<rect x="328" y="225" width="20" height="30" rx="2" fill="#1f4e79" fill-opacity="0.35" />
<rect x="353" y="225" width="20" height="30" rx="2" fill="#1f4e79" fill-opacity="0.35" />
<rect x="378" y="225" width="20" height="30" rx="2" fill="#1f4e79" fill-opacity="0.35" />
<rect x="100" y="285" width="300" height="30" rx="3" fill="none" stroke="#1f4e79" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="250" y="305" font-family="Arial, sans-serif" font-size="14" fill="#1f4e79" text-anchor="middle">? ? ? ? ? ?</text>
<text x="430" y="65" font-family="Arial, sans-serif" font-size="12" fill="#333333">Known: ERP, contracts</text>
<text x="430" y="125" font-family="Arial, sans-serif" font-size="12" fill="#333333">Contracts, approved vendor list, spend data</text>
<text x="430" y="185" font-family="Arial, sans-serif" font-size="12" fill="#333333">Questionnaires, BOM explosion, customs data</text>
<text x="430" y="245" font-family="Arial, sans-serif" font-size="12" fill="#333333">Trade data, NLP, smelter and refiner lists</text>
<text x="430" y="305" font-family="Arial, sans-serif" font-size="12" fill="#333333">Geospatial, forensic testing, inference</text>
<text x="430" y="330" font-family="Arial, sans-serif" font-size="11" fill="#777777">Entity count grows with depth while evidence confidence falls</text>
</svg>

### Foundational Concepts

#### Tier Is Relative and Path-Dependent

A supplier's tier is defined **relative to a focal buyer and a specific product flow**. The same entity can be Tier 1 for one product line and Tier 3 for another. It can also appear at several depths within the same product, for example a chemical company that sells directly to the OEM and also through a component maker. Discovery systems therefore store **edges (relationships)**, not tier labels, and compute tiers on demand by graph traversal.

#### Three Levels of Granularity

| Level | Entity | Typical identifier | Why it matters |
| --- | --- | --- | --- |
| Legal entity | Company / subsidiary | LEI (ISO 17442), D-U-N-S, tax ID | Ownership, sanctions screening, financial risk |
| Facility | Plant, mine, farm, port | GLN (GS1), lat/long, permit ID | Geographic and physical risk, labor audits |
| Item / material | Part, commodity, HS code | MPN, GTIN, HS code | Criticality, substitutability, regulatory scope |

A company-level map says who. A facility-level map says where. An item-level map says what flows. Most regulations and resilience analyses ultimately need all three.

#### Forward and Reverse Tracing

- **Forward (top-down) discovery** starts from the finished product and asks "who supplies the inputs?" at each level.
- **Reverse (bottom-up) discovery** starts from a high-risk raw material, site, or entity (a smelter, a plantation) and asks "who buys from here, and where does it go?"

Reverse tracing is efficient when the risk is known and concentrated. Forward tracing is better for general visibility.

### Discovery Technique Taxonomy

The illustrative confidence priors below are **[Inference]**. Calibrate them against your own validation results.

| Technique | Primary evidence | Typical tier reach | Strengths | Limitations | Illustrative prior |
| --- | --- | --- | --- | --- | --- |
| Supplier-led cascade | Questionnaires, portals | 2–3 | Authoritative if honest, covers parts | Low response, self-reporting bias, confidentiality | 0.6–0.9 |
| BOM explosion | Multi-level BOM, AVL/AML | 2–4 (parts) | Part-level precision, internal data | Stops at manufacturer name, rarely shows the supplier's suppliers | 0.7–0.95 |
| Trade and customs data | Bills of lading, import/export records | 1–3 (physical goods) | Observed transactions, scalable | Forwarder or consignee ambiguity, coarse HS codes, partial coverage by country | 0.5–0.8 |
| Transactional data | Invoices, ASNs, payments, AP data | 1–2 | Hard evidence of a relationship | Only covers your own transactions | 0.9–1.0 |
| Public document mining (NLP) | Filings, sustainability reports, press, patents | 2–4 | Cheap, wide, finds unknown names | Noisy, outdated, entity ambiguity | 0.3–0.6 |
| Third-party network data | Commercial supply graphs | 2–4 | Fast baseline | Opaque methodology, uneven freshness | 0.4–0.7 |
| Industry lists | Smelter and refiner lists, facility registries | 3–5 | Standardized, audited in part | Limited to specific commodities | 0.7–0.9 |
| Geospatial and vessel data | Satellite imagery, AIS | Facility level | Independent of supplier statements | Interpretation effort, no commercial link | 0.3–0.6 |
| Forensic and physical testing | Isotopic, elemental, DNA tagging | Origin of material | Hard to falsify | Costly, sampling-limited | 0.8–0.95 |
| Audits and site visits | On-site verification | 1–3 | High-quality ground truth | Expensive, point-in-time | 0.85–0.99 |
| Statistical and ML inference | Link prediction on the graph | Any | Fills gaps, ranks hypotheses | Produces hypotheses, not facts | 0.2–0.5 |

#### Supplier-Led Cascade Mapping

Ask each Tier 1 supplier to disclose its critical suppliers and to cascade the same request to them. Common vehicles are:

- **Structured templates:** Part number, sub-supplier legal name, facility address, country, and share of supply.
- **Standardized industry templates:** The Conflict Minerals Reporting Template (CMRT) from the Responsible Minerals Initiative is widely used for 3TG (tin, tantalum, tungsten, gold) and cobalt reporting through the supply chain.
- **Supplier portals:** These enforce data validation (required IDs, address formats) at entry.

**Design tips:**

- Request facility-level data, not just company names.
- Ask for a bounded set (for example, the top 10 suppliers by criticality) to raise completion rates.
- Provide a confidentiality mechanism (see the engagement section).

#### BOM Explosion and Where-Used Analysis

A multi-level bill of materials decomposes a product into assemblies, sub-assemblies, and components. Joining it to the approved vendor/manufacturer list shows which supplier provides which part.

- **Explosion:** Product → components → manufacturers.
- **Where-used:** Part or supplier → all products affected, which supports impact analysis.

BOMs reveal the *parts* a supplier makes but usually not *that supplier's* inputs. They anchor the part-to-supplier mapping, and other techniques then extend it downward.

#### Trade and Customs Data Analysis

Shipment records often list shipper, consignee, product description, HS code, weight, ports, and dates. Analysts search for shipments where a known supplier is the consignee (inbound inputs) or the shipper (outbound outputs). This surfaces suppliers of suppliers and their raw-material origins.

**Caveats (coverage and fields vary by country and provider):**

- Freight forwarders and customs brokers may appear instead of the true counterparty.
- HS codes are harmonized internationally only to 6 digits.
- Some jurisdictions publish little or no transaction-level data.

#### Public Document Mining

Natural language processing extracts supplier and customer mentions from:

- Annual and regulatory filings, sustainability and human-rights reports
- Supplier lists published by brands (for example, factory lists in the Open Supply Hub registry for apparel and other sectors)
- Press releases, news, patents, and certification databases

The pipeline is typically: document retrieval → named-entity recognition → relation extraction ("X supplies Y") → entity resolution → evidence record with a source URL and date. Extracted relations are weak evidence until corroborated.

#### Third-Party Data Providers

Commercial providers sell pre-built supply network graphs, risk-intelligence feeds, and entity data (corporate hierarchies, locations, financials). Treat them as a **baseline hypothesis set**: ingest with provenance, score their edges like any other evidence source, and verify the edges that drive material risk.

#### Physical and Forensic Techniques

When documents cannot be trusted, material properties can verify origin. Examples include isotopic and trace-element fingerprinting of minerals, and DNA or chemical tagging of agricultural fibers. These methods answer "did this material really come from the claimed place?" but not "who handled it." Pair them with documentary tracing.

#### Geospatial and Vessel Tracking

Satellite imagery can confirm that a facility exists, estimate activity and capacity, and show land-use change (relevant for deforestation due diligence). Vessel position data (AIS) can reveal port calls and transshipment patterns. The Regulation (EU) 2023/1115 on deforestation-free products requires geolocation of production plots for covered commodities; application dates have been revised, so verify the current schedule.

#### Statistical and ML Inference

Graph-based **link prediction** estimates the probability that an unobserved edge exists, using features such as shared neighbors, co-location, industry codes, and trade-flow similarity. Useful applications include:

- Ranking which suppliers to ask about
- Finding "missing" shared sub-suppliers
- Flagging suspicious gaps (a part with no plausible upstream)

Predicted edges must be stored as **hypotheses** with low confidence until validated.

### Data Model for Discovered Networks

Store the network as a property graph (a graph database or relational edge tables both work).

| Element | Key attributes |
| --- | --- |
| `LegalEntity` node | lei, duns, registered_name, aliases, country, parent_id |
| `Facility` node | gln, lat, lon, process_type, capacity_est, operator_id |
| `Item` node | mpn or gtin, hs_code, commodity, criticality |
| `SUPPLIES` edge | from_id, to_id, item_id, share_pct, confidence, first_seen, last_verified |
| `Evidence` record | edge_id, source_type, source_ref, observed_date, evidence_confidence |

**Key design rules:**

- Keep **raw evidence separate from the fused edge** so that confidence can be recomputed when scoring rules change.
- Store **time** (first seen, last verified) on every edge.
- Do not store a tier number on a node. Derive it from the focal buyer and product.
- Preserve **aliases and merge history** so entity-resolution decisions can be audited and reversed.

### Entity Resolution

Resolving "who is this, really?" is a prerequisite for every technique above. Without it, one supplier appears as several nodes, which understates concentration and breaks risk roll-ups.

**Typical pipeline:**

1. **Normalize:** Case-fold, strip punctuation and legal suffixes, and transliterate.
2. **Block:** Group candidates by country, postcode, or a name token to avoid comparing all pairs.
3. **Compare:** Score name, address, and identifier similarity (for example edit-distance or Jaro-Winkler measures).
4. **Classify:** Apply thresholds or a probabilistic model (Fellegi-Sunter style) to decide match, non-match, or review.
5. **Link hierarchy:** Attach subsidiaries to ultimate parents for concentration analysis.

**Example:** A minimal normalization function.

```python
import re
import unicodedata

SUFFIXES = {"inc", "incorporated", "ltd", "limited", "llc", "gmbh",
            "co", "corp", "corporation", "sa", "pte", "bv", "ag", "plc", "kk"}

def normalize(name: str) -> str:
    name = unicodedata.normalize("NFKD", name).encode("ascii", "ignore").decode()
    name = re.sub(r"[^a-z0-9 ]", " ", name.lower())
    tokens = [t for t in name.split() if t not in SUFFIXES]
    return " ".join(tokens)

print(normalize("Acme Cathodes Co., Ltd."))
print(normalize("ACME-Cathodes Corporation"))
```

**Output:**

```text
acme cathodes
acme cathodes
```

Both variants collapse to the same key. Normalization alone is insufficient for production use, because distinct companies can share a normalized name, so always combine it with address or identifier evidence.

### Evidence Fusion and Confidence Scoring

Because evidence is uncertain and comes from multiple sources, each edge needs a combined confidence.

#### Combining Independent Evidence

Assuming the evidence items $c_1, \dots, c_n$ are independent, the **noisy-OR** combination gives the confidence that an edge $e$ exists:

$$C_e = 1 - \prod_{i=1}^{n}(1 - c_i)$$

For example, a questionnaire ($0.9$) and a customs record ($0.7$) give $C_e = 1 - (0.1)(0.3) = 0.97$.

#### Path Confidence

The confidence that an entire chain of relationships exists is the product along the path $p$:

$$C_p = \prod_{e \in p} C_e$$

Confidence therefore **declines multiplicatively with depth**, which formalizes why deeper tiers are less certain. For a node reachable by several paths, use the maximum path confidence (conservative), or noisy-OR across truly independent paths.

#### Temporal Decay

Evidence ages. With a half-life $h$ (in months) and age $t$:

$$c(t) = c_0 \cdot 2^{-t/h}$$

For $c_0 = 0.9$, $h = 18$, and $t = 12$, the result is $c \approx 0.567$. Choosing $h$ per source type and commodity is a judgment call **[Inference]**. Fast-moving categories warrant shorter half-lives.

**Caveat:** The independence assumption is often violated. Two data providers may derive from the same underlying filing, which inflates noisy-OR scores. Track source lineage and discount correlated evidence.

### Estimating Completeness

To estimate how many suppliers remain undiscovered, use **capture–recapture** with two reasonably independent discovery sources. The Lincoln–Petersen estimator is:

$$\hat{N} = \frac{n_1 \, n_2}{m}$$

Here $n_1$ and $n_2$ are the suppliers found by each source and $m$ is the number found by both.

**Example:** Questionnaires found $n_1 = 120$ suppliers and customs analysis found $n_2 = 90$, with $m = 60$ in common.

- Estimated population: $\hat{N} = \frac{120 \times 90}{60} = 180$
- Discovered so far (union): $120 + 90 - 60 = 150$
- Estimated coverage: $150/180 \approx 83\%$, leaving roughly 30 undiscovered

Positive correlation between sources (both miss the same obscure suppliers) typically makes this estimate too low, so treat it as a lower bound on the undiscovered count **[Inference]**.

### Prioritizing Where to Dig

Exhaustive mapping is rarely feasible. Direct effort where **impact is high and knowledge is weak**:

$$P_j = I_j \cdot (1 - C_j)$$

Here $I_j$ is the impact score of node $j$ (criticality, spend, single-source status, regulatory exposure) and $C_j$ is its current path confidence.

| Node | Impact $I$ (assumed, 1–10) | Confidence $C$ | Priority $P$ |
| --- | --- | --- | --- |
| MineA | 9 | 0.310 | 6.21 |
| MineB | 9 | 0.621 | 3.41 |
| ResinCo | 6 | 0.540 | 2.76 |
| RefineryX | 9 | 0.776 | 2.02 |

MineA ranks first despite being deep, because it combines high impact with weak evidence.

### End-to-End Discovery Workflow

```mermaid
flowchart TD
    A["1. Scope: products, critical parts, target tier depth"] --> B["2. Seed graph: Tier 1 from ERP, contracts, AVL"]
    B --> C["3. Collect evidence: cascade, BOM, trade data, public docs, third-party data"]
    C --> D["4. Entity resolution: LEI, DUNS, GLN, fuzzy match"]
    D --> E["5. Fuse evidence and score confidence"]
    E --> F{"Confidence above threshold?"}
    F -- "No" --> G["6a. Targeted validation: supplier outreach, audit, testing"]
    G --> C
    F -- "Yes" --> H["6b. Promote edge to validated graph"]
    H --> I["7. Risk overlay and prioritization"]
    I --> J["8. Monitor, refresh, decay confidence"]
    J --> C
```

### Worked Example

A hypothetical EV maker, `AcmeEV`, maps its battery supply chain. Evidence records come from contracts, questionnaires, customs records, smelter lists, and NLP over public reports. The script fuses evidence per edge with noisy-OR, traverses tiers breadth-first, and computes path confidence.

```python
from collections import defaultdict, deque
from math import prod

OEM = "AcmeEV"

# (supplier, customer, source, evidence_confidence)
evidence = [
    ("CellCo", "AcmeEV", "contract", 1.0),
    ("HousingCo", "AcmeEV", "contract", 1.0),
    ("CathodeCorp", "CellCo", "questionnaire", 0.9),
    ("CathodeCorp", "CellCo", "customs_record", 0.7),
    ("SeparatorInc", "CellCo", "questionnaire", 0.9),
    ("AluSmelter", "HousingCo", "smelter_list", 0.8),
    ("RefineryX", "CathodeCorp", "bill_of_lading", 0.8),
    ("ResinCo", "SeparatorInc", "nlp_report", 0.6),
    ("MineA", "RefineryX", "nlp_report", 0.4),
    ("MineB", "RefineryX", "smelter_list", 0.8),
]

def noisy_or(confidences):
    return 1 - prod(1 - c for c in confidences)

# Fuse evidence per (supplier, customer) edge
by_edge = defaultdict(list)
for supplier, customer, _source, conf in evidence:
    by_edge[(supplier, customer)].append(conf)
edge_conf = {edge: noisy_or(v) for edge, v in by_edge.items()}

# Index suppliers by customer
suppliers_of = defaultdict(list)
for (supplier, customer), conf in edge_conf.items():
    suppliers_of[customer].append((supplier, conf))

# Breadth-first traversal: tier = shortest depth, path confidence = best path
tier = {OEM: 0}
path_conf = {OEM: 1.0}
queue = deque([OEM])
while queue:
    node = queue.popleft()
    for supplier, conf in suppliers_of[node]:
        candidate = path_conf[node] * conf
        if supplier not in tier:
            tier[supplier] = tier[node] + 1
            path_conf[supplier] = candidate
            queue.append(supplier)
        elif tier[supplier] == tier[node] + 1 and candidate > path_conf[supplier]:
            path_conf[supplier] = candidate

# Summarize by tier
by_tier = defaultdict(list)
for name, t in tier.items():
    if t > 0:
        by_tier[t].append(name)

for t in sorted(by_tier):
    vals = [path_conf[n] for n in by_tier[t]]
    print(f"Tier {t}: {len(vals)} suppliers, mean path confidence {sum(vals)/len(vals):.3f}")

weak = [(n, path_conf[n]) for n in tier if n != OEM and path_conf[n] < 0.5]
for name, conf in sorted(weak, key=lambda x: x[1]):
    print(f"Verify next: {name} (path confidence {conf:.3f})")
```

**Output:**

```text
Tier 1: 2 suppliers, mean path confidence 1.000
Tier 2: 3 suppliers, mean path confidence 0.890
Tier 3: 2 suppliers, mean path confidence 0.658
Tier 4: 2 suppliers, mean path confidence 0.466
Verify next: MineA (path confidence 0.310)
```

Mean confidence falls from 1.000 at Tier 1 to 0.466 at Tier 4, which shows the multiplicative decay in practice. The flagged node (`MineA`) becomes the target for validation, such as a supplier query to `RefineryX` or an audit request. Floating-point formatting may differ slightly across environments.

### Supplier Engagement and Contract Mechanisms

Discovery depends on cooperation, which must be designed for.

- **Flow-down clauses:** Require Tier 1 to disclose sub-tier suppliers for specified items, to flow the same obligation to their suppliers, and to notify the buyer of changes or new subcontractors.
- **Subcontracting approval:** Require prior approval for subcontracting critical processes, which prevents unauthorized hidden tiers.
- **Audit and verification rights:** Include rights to verify disclosed data, which gives self-reporting credibility.
- **Confidentiality safeguards:** Use NDAs, anonymized or aggregated reporting, or a **trusted third party / clean team** that sees raw sub-tier data and returns only risk findings to the buyer.
- **Incentives and capacity building:** Offer shared tooling, training, or preferred-supplier status. Penalties alone tend to produce low-quality answers **[Inference]**.
- **Pooled industry mapping:** Consortia share mapping costs and reduce questionnaire fatigue for common sub-suppliers.

### Validation and Triangulation

Never promote an edge on a single weak source. Validation approaches include:

- **Triangulation:** Confirm each critical edge with at least two independent source types (for example, a self-declaration plus a transaction record).
- **Reverse verification:** Ask the claimed sub-supplier to confirm the relationship. A mismatch signals a stale or false claim.
- **Consistency checks:** Compare declared capacity against implied volume, and check that the claimed material origin is consistent with the facility's location and processes.
- **Spot audits and sampling:** Audit a random subset of validated edges to estimate the false-positive rate and recalibrate the confidence priors.
- **Red-flag screening:** Screen discovered entities against sanctions, forced-labor, and enforcement lists.

### Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Tier coverage | Mapped entities / estimated entities at tier $k$ | Depth progress |
| Spend-weighted coverage | Spend with mapped suppliers / total spend | Business relevance |
| Part-to-facility coverage | Critical parts mapped to a named facility / critical parts | Precision of mapping |
| Mean path confidence | Average $C_p$ by tier | Quality of knowledge |
| Evidence freshness | Median age of last verification | Staleness |
| Response rate | Responses / requests, by tier | Engagement health |
| Validated-edge ratio | Edges meeting the confidence threshold / total edges | Rigor |
| Concentration | Share of volume through the top-$n$ sub-tier entities | Chokepoint exposure |

### Regulatory Drivers

Regulations increasingly require visibility beyond Tier 1. The details below summarize widely known requirements; **verify current text, scope, and application dates**, since several are being amended or phased in.

- **Germany's Supply Chain Due Diligence Act (LkSG):** Requires risk analysis of direct suppliers, with obligations extending to indirect suppliers when the company has substantiated knowledge of possible violations.
- **EU Corporate Sustainability Due Diligence Directive (Directive (EU) 2024/1760):** Introduces value-chain due diligence duties; scope and timing have been under active revision.
- **US Uyghur Forced Labor Prevention Act (UFLPA):** Creates a rebuttable presumption that goods made wholly or partly in the Xinjiang region are produced with forced labor, so importers need traceability evidence down to raw materials.
- **Conflict minerals rules:** Section 1502 of the Dodd-Frank Act (US) and Regulation (EU) 2017/821 drive smelter and refiner identification for 3TG.
- **EU Deforestation Regulation (Regulation (EU) 2023/1115):** Requires geolocation of production plots for covered commodities.
- **EU Battery Regulation (Regulation (EU) 2023/1542):** Includes supply chain due diligence and digital battery passport requirements that phase in over time.

### Common Pitfalls

- **Treating the survey as the map:** Self-reported data is a hypothesis, not ground truth.
- **Stopping at company names:** Without facility-level data, location-based risk analysis is impossible.
- **Ignoring intermediaries:** Traders, distributors, and forwarders hide true origin and counterparties.
- **Unresolved duplicates:** Failed entity resolution hides concentration and double-counts suppliers.
- **Static snapshots:** The network changes continuously, and old maps give false confidence.
- **Correlated evidence treated as independent:** This inflates confidence.
- **Over-mapping low-risk tiers:** Effort spread evenly wastes resources, so use the priority score.
- **Unauthorized subcontracting:** A Tier 1 supplier moving production to an undisclosed site invalidates the mapped network.
- **Confusing "no evidence" with "no relationship":** Absence of evidence reflects coverage, not truth.

### Maintenance and Governance

- **Event-driven refresh:** Re-verify when triggers occur, such as mergers and acquisitions, sanctions changes, incidents, supplier changes, or new product launches.
- **Scheduled refresh:** Reverify critical edges on a cadence tied to the evidence half-life.
- **Data stewardship:** Assign owners for entity data, evidence sources, and scoring rules.
- **Audit trail:** Keep full provenance so that every claim in a compliance report can be traced to its sources.
- **Privacy and legal review:** Check data-protection, antitrust, and confidentiality implications before collecting or sharing sub-tier data. Rules vary by jurisdiction.

**Key Points**

- Sub-tier discovery combines several techniques, because no single method reaches deep tiers with high confidence.
- Model the network as a graph of **edges with evidence and confidence**. Tier is derived, not stored.
- Entity resolution is foundational, and facility-level granularity is required for most risk and compliance uses.
- Confidence decays multiplicatively with depth and additively with evidence age. Noisy-OR fusion and temporal decay quantify both.
- Capture–recapture estimates how much remains undiscovered.
- Prioritize with impact × uncertainty ($P_j = I_j \cdot (1 - C_j)$) rather than mapping uniformly.
- Cooperation depends on contract design, confidentiality protection, and incentives.

**Conclusion**

Sub-tier discovery turns an opaque, multi-layered network into a living, evidence-backed graph. The most effective programs treat discovery as continuous probabilistic inference, not a one-time survey. They collect from complementary sources, resolve entities rigorously, quantify confidence, and focus validation effort where exposure is highest and knowledge is weakest. Reported behavior of tools, data sources, and regulations may vary by provider, jurisdiction, and version.

**Related Topics**

- Supply chain mapping data models and graph databases
- Entity resolution and master data management for suppliers
- Traceability standards (GS1 EPCIS, GLN, LEI) and digital product passports
- Multi-tier risk scoring and chokepoint (single point of failure) analysis
- Supplier collaboration platforms and clean-team data sharing
- Forced-labor, conflict-minerals, and deforestation due diligence
- Link prediction and graph machine learning for supply networks
- Supplier monitoring, event detection, and network resilience simulation