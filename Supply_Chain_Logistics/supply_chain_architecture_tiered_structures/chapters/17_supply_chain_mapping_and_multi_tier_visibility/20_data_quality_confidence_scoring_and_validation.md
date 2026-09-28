## Data Quality, Confidence Scoring, and Validation


### Overview

Every capability described in this chapter (multi-tier discovery, ownership mapping, site-level mapping, origin tracing, link prediction, chain-of-custody, dependency visualization) rests on data that is **incomplete, inconsistent, stale, self-reported, and sometimes deliberately misleading**. A supply chain map is not a photograph of reality; it is a **layered set of claims from sources of very different reliability**, assembled by processes that make errors (entity resolution, geocoding, extraction, inference). Data quality management, confidence scoring, and validation are the disciplines that keep such a map honest.

The three terms address different things:

| Discipline | Core Question | Output |
| --- | --- | --- |
| **Data quality** | Is the data fit for the purpose it is being used for? | Measured quality dimensions, defect rates, remediation actions |
| **Confidence scoring** | How much should we believe *this specific claim* (an edge, an attribute, an origin)? | A score, band, or probability attached to individual facts |
| **Validation** | Is the claim actually true, and does the data conform to rules and reality? | Pass/fail results, verified status, evidence, corrected records |

**Key Points**

- Quality is **fitness for purpose**, not perfection. A supplier address adequate for a sanctions screen may be inadequate for a hazard overlay that needs rooftop-accurate coordinates.
- A supply chain graph should carry **per-fact metadata** (source, date, method, confidence, verification status), because a single "supplier record" mixes facts of very different reliability.
- **Confidence is not the same as accuracy.** Confidence is an estimate made before or without ground truth; accuracy is measured after validation. Good programs check that the first predicts the second (calibration).
- **Validation is layered**: automated rule checks, cross-source corroboration, statistical plausibility, physical or documentary verification, and human review each catch different error types.
- Errors propagate. A wrong parent link corrupts concentration analysis, sanctions screening, and disclosure claims downstream, so quality controls belong at ingestion, not only at reporting.

### Why Supply Chain Data Is Hard

| Root Cause | Effect on Quality |
| --- | --- |
| **Self-reported and unverified inputs** | Suppliers omit sub-tiers, round numbers, or misstate ownership. |
| **Fragmented sources** | ERP, registries, vendors, questionnaires, and trade data disagree on names, IDs, and relationships. |
| **No universal identifiers** | Entities and especially sites lack a single global key, so matching is probabilistic. |
| **Multilingual and multi-script data** | Transliteration variants and local-language names cause duplicates and missed matches. |
| **Temporal volatility** | Ownership, sites, and relationships change; today's correct record is next quarter's stale one. |
| **Deliberate opacity** | Shell structures, nominees, and relabeling designed to obscure the truth. |
| **Inference layered on observation** | Predicted links and probabilistic matches are mixed with confirmed facts. |
| **Heterogeneous granularity** | Country-level origin, site-level coordinates, and lot-level custody all coexist. |
| **Coverage bias** | Well-documented regions and large firms are over-represented, so gaps concentrate where risk is highest. |
| **Manual processes** | Spreadsheets, email attachments, and re-keying introduce transcription errors. |

### Data Quality Dimensions

Data quality is assessed along dimensions, each tied to specific measurable indicators. The list below adapts widely used frameworks (for example, the dimensions in ISO 8000 and DAMA-style taxonomies) to supply chain mapping.

| Dimension | Definition | Supply Chain Example | Example Metric |
| --- | --- | --- | --- |
| **Completeness** | Required data is present | Share of sites with coordinates; share of Tier-2 suppliers with an identified parent | % non-null of required fields |
| **Accuracy** | Data matches reality | Coordinates land on the actual facility; ownership percentage matches the registry | % correct in an audited sample |
| **Validity** | Data conforms to defined formats and domains | Country codes are valid ISO codes; percentages lie in [0, 1]; LEIs pass checksum | % passing rule checks |
| **Consistency** | Data does not contradict itself or other sources | Same entity has the same parent across systems; ownership shares sum to at most 100% | Contradiction count |
| **Uniqueness** | No unwanted duplicates | One golden record per legal entity and per site | Duplicate rate |
| **Timeliness / currency** | Data is up to date | Ownership refreshed within policy window; audit status not expired | Median record age |
| **Integrity / referential integrity** | Relationships are well-formed | Every edge references existing nodes; every site links to an operator | Orphan edge count |
| **Provenance / lineage** | Origin and history of the data are documented | Every edge has source, date, and method | % facts with provenance |
| **Precision / granularity** | Level of detail matches need | Rooftop vs city-centroid geocode; plot polygon vs country of origin | Distribution of accuracy classes |
| **Coverage / representativeness** | Data covers the intended scope without bias | Share of spend mapped by tier; share of critical materials with origin known | Spend-weighted tier coverage |
| **Reliability of source** | Trustworthiness of the origin | Registry extract vs unverified web scrape | Source-tier weighting |
| **Interpretability / semantic clarity** | Meaning is unambiguous | "Owner" defined as legal, beneficial, or controlling | Data dictionary coverage |

```mermaid
flowchart TD
    A[Data Quality] --> B[Intrinsic: accuracy, validity, uniqueness]
    A --> C[Contextual: completeness, timeliness, coverage, granularity]
    A --> D[Representational: consistency, interpretability, integrity]
    A --> E[Trust: provenance, source reliability, verification status]
    B --> F[Fitness for Purpose]
    C --> F
    D --> F
    E --> F
```

**Key Points**

- Assign a **target level per dimension per use case**. Sanctions screening prioritizes uniqueness, accuracy of ownership, and timeliness; physical-risk analytics prioritizes geocode precision; forced-labor tracing prioritizes provenance and origin granularity.
- Some dimensions trade off: increasing **completeness** by adding inferred data can reduce **accuracy** and **provenance** unless inferred facts are labeled.
- Measure dimensions **per source and per segment** (region, tier, entity type), because aggregate scores hide the parts of the network where quality is worst.

### Data Quality Measurement

#### Field-Level and Record-Level Metrics

**Example** (Python: profiling completeness, validity, and uniqueness for a supplier table)

```python
import pandas as pd
import re

df = pd.DataFrame({
    "entity_id": ["E1", "E2", "E3", "E4", "E5"],
    "name": ["Alpha Co", "Beta Ltd", "Beta Ltd", "Gamma Inc", None],
    "country": ["VN", "CN", "CN", "XX", "TH"],
    "lei": ["5493001KJTIIGC8Y1R12", None, "BADLEI", None, None],
    "latitude": [10.98, 31.2, 31.2, None, 13.75],
    "longitude": [106.65, 121.5, 121.5, None, 100.5],
    "ownership_pct": [0.60, 1.20, 0.40, 0.50, None],
})

VALID_COUNTRIES = {"VN", "CN", "TH", "KR", "JP", "DE", "US"}
lei_pattern = re.compile(r"^[A-Z0-9]{18}[0-9]{2}$")

def pct(x): return f"{100 * x:.0f}%"

report = {
    "completeness_name": df["name"].notna().mean(),
    "completeness_coords": (df["latitude"].notna() & df["longitude"].notna()).mean(),
    "valid_country": df["country"].isin(VALID_COUNTRIES).mean(),
    "valid_lei_format": df["lei"].dropna().apply(lambda v: bool(lei_pattern.match(v))).mean(),
    "valid_ownership_range": df["ownership_pct"].dropna().between(0, 1).mean(),
    "duplicate_name_country": df.duplicated(subset=["name", "country"], keep=False)
                                .where(df["name"].notna(), False).mean(),
}
for k, v in report.items():
    print(f"{k:26s} {pct(v)}")
```

**Output**



```
completeness_name          80%
completeness_coords        80%
valid_country              80%
valid_lei_format           50%
valid_ownership_range      75%
duplicate_name_country     40%
```

Values are illustrative. The profile shows a spread of issues: a missing name, an unrecognized country code (`XX`), an ownership value above 100% (`1.20`), a malformed LEI, and a probable duplicate pair (`E2` and `E3`).

#### Spend-Weighted and Criticality-Weighted Metrics

Uniform record counts treat a critical sole-source supplier and a negligible one identically. Weighting reflects business importance:

$$Q_d = \frac{\sum_{i} w_i \cdot q_{i,d}}{\sum_{i} w_i}$$

where $q_{i,d} \in [0,1]$ is the quality indicator for record $i$ on dimension $d$ (for example, 1 if coordinates are present and rooftop-accurate, else 0) and $w_i$ is a weight such as spend, criticality, or risk exposure.

**Example** (Python: weighted completeness)

```python
suppliers = [
    {"id": "S1", "spend": 50.0, "has_verified_parent": 1},
    {"id": "S2", "spend": 30.0, "has_verified_parent": 0},
    {"id": "S3", "spend": 5.0,  "has_verified_parent": 1},
    {"id": "S4", "spend": 1.0,  "has_verified_parent": 1},
]

unweighted = sum(s["has_verified_parent"] for s in suppliers) / len(suppliers)
weighted = sum(s["spend"] * s["has_verified_parent"] for s in suppliers) / sum(s["spend"] for s in suppliers)
print(f"Unweighted parent completeness: {unweighted:.0%}")
print(f"Spend-weighted completeness:    {weighted:.0%}")
```

**Output**



```
Unweighted parent completeness: 75%
Spend-weighted completeness:    65%
```

The unweighted figure looks healthier than the spend-weighted one because the gap sits at a high-spend supplier, which is the number leadership should see.

#### Quality Dashboards

A practical quality dashboard reports, per source, tier, and region:

- Completeness of critical fields
- Validity and consistency violation counts
- Duplicate rate and unresolved match candidates
- Freshness distribution (median and 90th percentile record age)
- Verified versus inferred share of edges
- Provenance coverage
- Trend over time and against targets

### Common Defect Types and Remediation

| Defect | Example | Detection | Remediation |
| --- | --- | --- | --- |
| **Duplicate entities** | "Precision Parts Co., Ltd." and "PPC Ltd" as two nodes | Fuzzy matching, shared identifiers/addresses | Entity resolution, merge with survivorship rules |
| **False merges** | Two unrelated firms merged due to a similar name | Conflicting identifiers, inconsistent attributes | Split records, tighten match thresholds, add negative constraints |
| **Wrong parent or ownership** | Stale registry data, misattributed subsidiary | Cross-source conflict, date checks | Re-verify with primary source; keep both claims with rank |
| **Inconsistent percentages** | Shareholdings sum to more than 100% | Rule check | Investigate source; represent as ranges if bands |
| **Invalid coordinates** | Site plotted in the ocean or at a city centroid | Geospatial validation, accuracy class | Re-geocode, imagery check, supplier confirmation |
| **Stale records** | Facility closed, ownership changed | Record age vs policy | Refresh, event triggers |
| **Missing linkage** | Site without operator; edge without source | Referential-integrity checks | Backfill or flag as unresolved |
| **Semantic mismatch** | "Supplier" used for both legal seller and physical producer | Data dictionary review | Separate roles (contracting entity vs operator) |
| **Unit and scale errors** | Tonnes vs kilograms; percent vs fraction | Range and distribution checks | Normalize units at ingestion |
| **Encoding and transliteration errors** | Corrupted characters, inconsistent romanization | Character-set checks | Normalize encodings, store original plus normalized forms |
| **Fabricated or manipulated data** | Forged certificates, invented suppliers | Anomaly checks, external verification | Escalate, verify independently, sanction where warranted |

### Validation Layers

Validation is not a single step. Different techniques catch different error classes, and stronger evidence costs more, so validation effort should be **risk-proportionate**.

```mermaid
flowchart TD
    A[Layer 1: Syntactic and Rule Validation - formats, ranges, required fields] --> B[Layer 2: Referential and Logical Validation - graph integrity, ownership sums, tier logic]
    B --> C[Layer 3: Cross-Source Corroboration - agreement between independent sources]
    C --> D[Layer 4: Statistical and Plausibility Validation - capacity, mass balance, anomalies]
    D --> E[Layer 5: External Verification - registries, imagery, trade data, documents]
    E --> F[Layer 6: Physical and Human Verification - audits, site visits, interviews, lab analysis]
    F --> G[Verified Status and Updated Confidence]
```

#### Layer 1: Syntactic and Rule Validation

Automated checks at ingestion.

- Required fields present; types and formats correct.
- Controlled vocabularies (ISO country and currency codes, industry codes).
- Identifier checksums (for example, the LEI check-digit scheme, IBAN-style and tax-ID formats where defined).
- Ranges (percentages between 0 and 1; coordinates within valid bounds; dates not in the future).

**Example** (Python: rule-based validation with structured error reporting)

```python
from datetime import date

RULES = []

def rule(name):
    def deco(fn):
        RULES.append((name, fn))
        return fn
    return deco

@rule("ownership_in_range")
def _(rec): return 0.0 <= rec.get("pct", 0.0) <= 1.0

@rule("lat_lon_valid")
def _(rec): return -90 <= rec.get("lat", 0) <= 90 and -180 <= rec.get("lon", 0) <= 180

@rule("date_not_future")
def _(rec): return rec.get("as_of") is None or rec["as_of"] <= date.today()

@rule("source_present")
def _(rec): return bool(rec.get("source"))

def validate(rec):
    failures = [name for name, fn in RULES if not fn(rec)]
    return {"id": rec["id"], "passed": not failures, "failed_rules": failures}

records = [
    {"id": "R1", "pct": 0.6, "lat": 10.98, "lon": 106.65, "as_of": date(2025, 1, 15), "source": "registry_NL"},
    {"id": "R2", "pct": 1.2, "lat": 95.0,  "lon": 106.65, "as_of": date(2025, 1, 15), "source": ""},
]
for r in records:
    print(validate(r))
```

**Output**



```
{'id': 'R1', 'passed': True, 'failed_rules': []}
{'id': 'R2', 'passed': False, 'failed_rules': ['ownership_in_range', 'lat_lon_valid', 'source_present']}
```

#### Layer 2: Referential and Logical Validation

Graph-aware checks that a single record cannot reveal.

- **Referential integrity:** every edge endpoints exist; every site has an operator; every lot references a control point.
- **Ownership arithmetic:** direct shareholdings for an entity do not exceed 100% (allowing for treasury shares and reported bands).
- **Cycle checks:** unexpected cycles in hierarchical relationships (for example, a company owning its own ultimate parent).
- **Tier logic:** a supplier cannot be Tier-1 and also solely upstream of itself; tier assignments consistent with path length.
- **Temporal consistency:** relationship validity windows do not overlap contradictorily; end dates follow start dates.
- **Role consistency:** contracting entity, operator, and owner roles are coherent.

**Example** (Cypher: graph-level validation queries)

```cypher
// 1. Orphan edges: OWNS edges pointing to missing entities
MATCH ()-[r:OWNS]->(t)
WHERE NOT t:LegalEntity
RETURN count(r) AS orphan_owns_edges;

// 2. Ownership over 100% for an entity
MATCH (o)-[r:OWNS]->(t:LegalEntity)
WHERE r.valid_to IS NULL
WITH t, sum(r.pct) AS total_pct
WHERE total_pct > 1.0001
RETURN t.id AS entity, total_pct
ORDER BY total_pct DESC;

// 3. Sites without an operator
MATCH (s:Site)
WHERE NOT (:LegalEntity)-[:OPERATES]->(s)
RETURN s.id AS orphan_site;

// 4. Ownership cycles that include the focal entity
MATCH p = (e:LegalEntity)-[:OWNS*1..8]->(e)
RETURN e.id AS entity_in_cycle, length(p) AS cycle_length
LIMIT 20;
```

**Output**



```
orphan_owns_edges
0

entity    total_pct
E-4471    1.15

(0 rows)   // sites without operator

entity_in_cycle   cycle_length
E-9021            3
```

Results are illustrative. Note that legitimate cross-holdings (for example, keiretsu-style structures) may produce cycles that are structural rather than errors, so cycle findings need contextual review rather than automatic deletion.

#### Layer 3: Cross-Source Corroboration

Independent sources agreeing raises confidence; disagreement flags a problem.

| Comparison | Signal |
| --- | --- |
| Registry extract vs commercial vendor vs supplier declaration for ownership | Agreement across independent sources increases confidence. |
| Declared production site vs trade-data exporter address | Corroborates or contradicts site claims. |
| Declared certification vs certification-body registry | Detects lapsed or forged certificates. |
| Declared headcount and capacity vs imagery-inferred footprint | Plausibility of scale. |
| Two vendors' corporate family trees | Different definitions of "parent" surface as conflicts to reconcile. |

Independence matters: two vendors that both rely on the same underlying registry are **not** independent corroboration. Track **source lineage** to avoid counting one source twice.

**Example** (Python: corroboration score with source-independence handling)

```python
# Each claim about the same fact (e.g., "H1 owns 30% of S")
claims = [
    {"value": 0.30, "source": "registry_VN",   "origin_family": "registry_VN"},
    {"value": 0.30, "source": "vendor_A",      "origin_family": "registry_VN"},  # derived from same registry
    {"value": 0.30, "source": "supplier_decl", "origin_family": "self_report"},
    {"value": 0.25, "source": "vendor_B",      "origin_family": "vendor_B_proprietary"},
]

from collections import defaultdict
by_value = defaultdict(set)
for c in claims:
    by_value[c["value"]].add(c["origin_family"])   # count independent origin families only

for value, families in sorted(by_value.items(), key=lambda kv: -len(kv[1])):
    print(f"value={value:.2f}  independent_origins={len(families)}  {sorted(families)}")
```

**Output**



```
value=0.30  independent_origins=2  ['registry_VN', 'self_report']
value=0.25  independent_origins=1  ['vendor_B_proprietary']
```

Although three sources report 30%, two of them share a common origin, so only two independent origins support it. The 25% claim has one. The disagreement should be investigated rather than resolved by majority count.

#### Layer 4: Statistical and Plausibility Validation

Reasonableness checks against physical, economic, and statistical expectations.

- **Capacity plausibility:** claimed volumes vs plausible site capacity.
- **Mass balance:** inputs vs outputs at processing facilities (see the origin and chain-of-custody topics).
- **Mirror trade statistics:** exports reported by an origin country vs imports reported by partners.
- **Benchmark ratios:** headcount per unit of output, revenue per employee, energy use per tonne.
- **Distribution and outlier tests:** values that deviate strongly from peers.
- **Benford-style and digit-preference checks** on reported numbers [Inference: useful as a screening heuristic only, since legitimate data can violate expected digit distributions].
- **Temporal anomaly detection:** abrupt changes in ownership, volumes, or addresses.

**Example** (Python: robust outlier screen using median absolute deviation)

```python
import numpy as np

# Revenue per employee (USD thousands) across comparable suppliers
values = np.array([52, 48, 55, 61, 50, 47, 53, 210, 49, 58])

median = np.median(values)
mad = np.median(np.abs(values - median))
robust_z = 0.6745 * (values - median) / mad

for v, z in zip(values, robust_z):
    flag = "REVIEW" if abs(z) > 3.5 else "ok"
    print(f"{v:5.0f}  robust_z={z:6.2f}  {flag}")
```

**Output**



```
   52  robust_z= -0.10  ok
   48  robust_z= -0.90  ok
   55  robust_z=  0.30  ok
   61  robust_z=  1.61  ok
   50  robust_z= -0.51  ok
   47  robust_z= -1.10  ok
   53  robust_z=  0.10  ok
  210  robust_z= 32.99  REVIEW
   49  robust_z= -0.70  ok
   58  robust_z=  0.91  ok
```

Values are approximate. The flagged record could be a data-entry error (an extra digit), a different business model, or misrepresentation, so a flag triggers review and does not itself prove a defect.

#### Layer 5: External Verification

Checking claims against authoritative or independent external evidence.

- Registry lookups directly at the primary source rather than aggregator mirrors.
- Satellite or aerial imagery to confirm a site exists and matches claimed scale and activity.
- Trade and customs data to confirm shipments and counterparties.
- Certification-body registries to confirm certificate validity and scope.
- Sanctions, PEP, and adverse-media databases for screening validation.
- Government permit and inspection records.

#### Layer 6: Physical and Human Verification

Highest-cost, highest-assurance methods, reserved for high-risk or high-impact facts.

- Announced and unannounced audits and site visits.
- Worker and community interviews conducted safely and with appropriate protections.
- Sample collection and laboratory or geochemical analysis for origin claims.
- Document forensics on suspicious paperwork.
- Independent third-party verification.

**Key Points**

- **Match verification effort to risk and value of the fact.** Verify at the top layers only the claims that drive high-stakes decisions (sanctions determinations, forced-labor conclusions, product provenance claims).
- **Document what was verified, by whom, when, and how,** so verification status is auditable and can expire.
- **Verification is time-bound.** A verified ownership claim ages; assign a re-verification interval by risk.

### Confidence Scoring

#### What a Confidence Score Represents

A confidence score attaches an **estimate of reliability to an individual fact** (an edge, an attribute value, an entity match, an origin claim). It answers "how likely is this claim to be correct?" and "how much weight should downstream analytics give it?" It should be designed to support decisions, not merely to be displayed.

Confidence can be expressed as:

| Form | Description | When Useful |
| --- | --- | --- |
| **Categorical grade** | e.g., Verified, High, Medium, Low, Unverified | Simple communication and workflows |
| **Numeric score in [0, 1]** | Continuous reliability estimate | Weighting and thresholds |
| **Calibrated probability** | Score that matches observed frequency of correctness | Risk math and expected-value calculations |
| **Interval or distribution** | Range or posterior over the true value | Quantities with uncertainty (ownership %, volume) |
| **Evidence count with independence** | Number of independent corroborating sources | Analyst-facing explanation |

#### Determinants of Confidence

Confidence for a fact typically combines several factors:

| Factor | Description | Direction |
| --- | --- | --- |
| **Source reliability** | Registry or audited filing vs anonymous web scrape | Higher for authoritative sources |
| **Source independence and corroboration** | Number of independent sources agreeing | More agreement raises confidence |
| **Recency** | Age of the evidence relative to the volatility of the fact | Older evidence lowers confidence |
| **Method** | Direct observation, document, inference, or prediction | Direct methods rate higher than inference |
| **Specificity and precision** | Exact figure vs band; rooftop coordinates vs centroid | More precise raises confidence |
| **Consistency** | Absence of conflicting claims | Conflicts lower confidence |
| **Verification status** | Independently verified, self-reported, unverified | Verified raises confidence |
| **Model score** (for inferred facts) | Calibrated probability from a link-prediction or matching model | Feeds directly |
| **Contextual risk of manipulation** | Sector or jurisdiction where forgery or obfuscation is common | Higher risk lowers effective confidence |

#### A Transparent Additive Model

A simple, explainable approach is a weighted combination of normalized factor scores:

$$\text{Conf} = \sum_{j=1}^{k} w_j \cdot f_j, \qquad w_j \ge 0,\ \sum_j w_j = 1$$

where each factor score $f_j \in [0,1]$ (source reliability, recency, corroboration, and so on). Its strengths are interpretability and ease of audit; its weakness is that factors interact (an old but heavily corroborated fact behaves differently from an old, single-source fact).

#### Time Decay

Evidence loses value as the underlying fact may have changed. An exponential decay is common:

$$f_{recency}(a) = e^{-\lambda a}, \qquad \lambda = \frac{\ln 2}{h}$$

where $a$ is the age of the evidence and $h$ is the half-life, chosen per fact type (for example, ownership stakes may use a longer half-life than shipping status, and a site's operating status a shorter one in volatile sectors).

#### Combining Independent Evidence

If several independent sources each support a claim with probability of being correct $p_i$, a simple combination that treats the sources as conditionally independent is the "noisy-OR" style:

$$P(\text{claim true}) = 1 - \prod_{i=1}^{n} (1 - p_i)$$

This is an optimistic approximation that presumes independence and no shared errors, so it should be applied only across genuinely independent origin families, and it does not model contradicting evidence. For evidence that both supports and contradicts, a Bayesian update using likelihood ratios is more appropriate:

$$\text{posterior odds} = \text{prior odds} \times \prod_{i} LR_i, \qquad LR_i = \frac{P(e_i \mid \text{true})}{P(e_i \mid \text{false})}$$

where each $LR_i > 1$ for supporting evidence and $LR_i < 1$ for contradicting evidence.

**Example** (Python: a confidence scoring function combining reliability, corroboration, recency, method, and conflict)

```python
import math
from datetime import date

SOURCE_RELIABILITY = {
    "primary_registry": 0.95,
    "audited_filing": 0.90,
    "commercial_vendor": 0.75,
    "supplier_declaration": 0.55,
    "web_scrape": 0.35,
    "model_inference": 0.40,
}
METHOD_SCORE = {"direct_document": 1.0, "third_party_verified": 0.95,
                "declared": 0.6, "inferred": 0.4}

def recency_score(evidence_date: date, today: date, half_life_days: int) -> float:
    age = (today - evidence_date).days
    return math.exp(-math.log(2) * age / half_life_days)

def confidence(claims, today=date(2025, 6, 30), half_life_days=540):
    """claims: list of dicts describing supporting evidence for one fact."""
    if not claims:
        return 0.0

    # Independent origin families only (avoid double counting shared lineage)
    best_by_family = {}
    for c in claims:
        s = (SOURCE_RELIABILITY[c["source_type"]]
             * METHOD_SCORE[c["method"]]
             * recency_score(c["date"], today, half_life_days))
        fam = c["origin_family"]
        best_by_family[fam] = max(best_by_family.get(fam, 0.0), s)

    # Combine supporting evidence with noisy-OR across independent families
    support = 1.0
    for s in best_by_family.values():
        support *= (1.0 - s)
    p_support = 1.0 - support

    # Penalize documented conflicts
    conflicts = sum(1 for c in claims if c.get("contradicts", False))
    penalty = 0.75 ** conflicts
    return round(p_support * penalty, 3)

claims_a = [
    {"source_type": "primary_registry", "method": "direct_document",
     "date": date(2025, 2, 1), "origin_family": "registry_NL"},
    {"source_type": "supplier_declaration", "method": "declared",
     "date": date(2025, 3, 10), "origin_family": "self_report"},
]
claims_b = [
    {"source_type": "web_scrape", "method": "inferred",
     "date": date(2023, 1, 5), "origin_family": "web"},
]
claims_c = claims_a + [
    {"source_type": "commercial_vendor", "method": "declared",
     "date": date(2025, 1, 15), "origin_family": "vendor_B", "contradicts": True},
]

print("Fact A (registry + declaration):", confidence(claims_a))
print("Fact B (old web inference):     ", confidence(claims_b))
print("Fact C (A plus a conflict):     ", confidence(claims_c))
```

**Output**



```
Fact A (registry + declaration): 0.961
Fact B (old web inference):      0.045
Fact C (A plus a conflict):      0.721
```

Values are illustrative and depend on the chosen weights and half-life. The sketch is a starting point for a transparent model; production scoring should be calibrated against verified outcomes rather than relying on hand-set weights alone.

#### Calibration

A score is **calibrated** if, among facts assigned confidence near $c$, roughly a fraction $c$ turn out to be correct when verified. Calibration is what allows scores to feed probabilistic risk calculations.

**Approach**

1. Draw a **stratified verification sample** across confidence bands, source types, regions, and tiers (not only high-risk items, or the sample will be biased).
2. Verify the sample and record outcomes (correct or incorrect).
3. Compare predicted confidence to observed correctness by band (a reliability diagram).
4. **Recalibrate** with Platt scaling or isotonic regression if the score is systematically over- or under-confident.
5. Repeat periodically, since drift changes the relationship.

Expected calibration error over $M$ bins:

$$ECE = \sum_{m=1}^{M} \frac{|B_m|}{n} \big|\, \text{acc}(B_m) - \text{conf}(B_m) \,\big|$$

where $B_m$ is the set of facts in bin $m$, $\text{acc}(B_m)$ is the observed fraction correct, and $\text{conf}(B_m)$ is the mean predicted confidence.

**Example** (Python: checking calibration against a verified sample)

```python
import numpy as np

# Predicted confidence and verified correctness (1 = correct) for a stratified sample
conf = np.array([0.95, 0.92, 0.90, 0.85, 0.80, 0.72, 0.65, 0.55, 0.45, 0.35, 0.30, 0.20, 0.15, 0.10])
correct = np.array([1,    1,    1,    1,    1,    1,    0,    1,    0,    0,    0,    0,    0,    0])

bins = [0.0, 0.33, 0.66, 1.01]
n = len(conf)
ece = 0.0
for lo, hi in zip(bins[:-1], bins[1:]):
    mask = (conf >= lo) & (conf < hi)
    if mask.sum() == 0:
        continue
    avg_conf = conf[mask].mean()
    acc = correct[mask].mean()
    ece += (mask.sum() / n) * abs(acc - avg_conf)
    print(f"bin [{lo:.2f}, {hi:.2f}): n={mask.sum():2d}  mean_conf={avg_conf:.2f}  observed_acc={acc:.2f}")

print(f"ECE ≈ {ece:.3f}")
```

**Output**



```
bin [0.00, 0.33): n= 5  mean_conf=0.22  observed_acc=0.00
bin [0.33, 0.66): n= 4  mean_conf=0.50  observed_acc=0.25
bin [0.66, 1.01): n= 5  mean_conf=0.85  observed_acc=1.00
ECE ≈ 0.174
```

The tiny sample makes these numbers unstable and purely illustrative. The pattern shown, low-confidence facts that are less accurate than predicted and high-confidence facts that are more accurate, suggests miscalibration that recalibration could reduce. Real calibration requires a much larger, stratified sample.

#### Confidence Levels and Actions

Attach **operational meaning** to confidence bands so scores drive behavior.

| Band | Definition (Illustrative) | Typical Handling |
| --- | --- | --- |
| **Verified** | Independently verified within the validity window | May support compliance determinations and public claims (within scope of evidence) |
| **High** | Multiple independent sources agree, recent, authoritative | Used in analytics and screening; periodic reverification |
| **Medium** | Single reliable source or self-reported with partial corroboration | Used with flagging; targeted verification for critical items |
| **Low** | Old, single weak source, or inferred | Treated as a lead; not used for determinations; verification queue |
| **Contested** | Credible conflicting claims | Escalate; resolve before use in decisions |
| **Unverified / Unknown** | No adequate evidence | Excluded from claims; shown explicitly as a gap |

**Key Points**

- **Never let a score outrun its evidence in communication.** Present bands with definitions, not bare numbers.
- **Set thresholds per use case:** a threshold acceptable for prioritizing audits (Medium) may be unacceptable for a public disclosure (Verified only).
- **Keep predicted facts separate** from observed ones, and label them (see link-prediction outputs), so inferred data never silently inflates apparent coverage.

### Aggregating Confidence Across Paths and Entities

Confidence for a composite conclusion (an ownership chain, a supply path, an origin claim) depends on the confidence of each link.

For a chain of links that must **all** be true, and treating links as independent, the path confidence is a product:

$$\text{Conf}(\text{path}) = \prod_{i=1}^{n} c_i$$

This falls quickly with path length: five links at 0.9 each give about $0.59$. That is precisely why deep-tier conclusions deserve more caution than their individual-link scores suggest.

For a conclusion supported by **multiple alternative paths**, any one of which suffices, a noisy-OR combination is a rough approximation:

$$\text{Conf}(\text{conclusion}) \approx 1 - \prod_{k} \big(1 - \text{Conf}(\text{path}_k)\big)$$

Both formulas assume independence; correlated errors (for example, a shared faulty source) make the true confidence lower.

**Example** (Python: path and multi-path confidence for an ownership chain)

```python
from math import prod

# Ultimate parent -> target ownership chain links with per-link confidence
path_1 = [0.95, 0.90, 0.85]        # via Holdco 1
path_2 = [0.80, 0.70]              # via Holdco 2

conf_p1 = prod(path_1)
conf_p2 = prod(path_2)
combined = 1 - (1 - conf_p1) * (1 - conf_p2)

print(f"Path 1 confidence: {conf_p1:.3f}")
print(f"Path 2 confidence: {conf_p2:.3f}")
print(f"At least one ownership path holds (independence assumed): {combined:.3f}")
```

**Output**



```
Path 1 confidence: 0.727
Path 2 confidence: 0.560
At least one ownership path holds (independence assumed): 0.879
```

The combined figure is an upper-leaning estimate under an independence assumption. If both paths rely on the same vendor dataset, their errors are correlated and the true value is lower.

#### Propagating Confidence into Risk Outputs

Confidence should flow into downstream analytics rather than being discarded:

- **Sanctions and ownership screening:** low-confidence ownership links generate **review flags** rather than automatic blocks or automatic clearance.
- **Concentration metrics:** compute concentration using expected shares weighted by link probability, and report a range.
- **Risk scores:** carry a companion **data-confidence indicator** so a "low risk" score built on poor data is not mistaken for a verified low-risk finding.
- **Visualization:** encode confidence as line style, opacity, or badges (see the dependency-visualization topic).
- **Disclosure:** publish only facts meeting the verification level required for the claim, and state coverage and limits.

**Example** (Python: risk score paired with a data-confidence indicator)

```python
def score_with_confidence(risk_score, fact_confidences):
    """
    risk_score: 0-100 computed from available facts
    fact_confidences: confidence of the facts feeding the score
    Returns the risk score, an aggregate data confidence, and a decision label.
    """
    data_conf = sum(fact_confidences) / len(fact_confidences)
    if data_conf < 0.5:
        label = "INSUFFICIENT_DATA_REVIEW"
    elif risk_score >= 70:
        label = "HIGH_RISK"
    elif risk_score >= 40:
        label = "MEDIUM_RISK"
    else:
        label = "LOW_RISK"
    return {"risk": risk_score, "data_confidence": round(data_conf, 2), "label": label}

print(score_with_confidence(25, [0.9, 0.85, 0.8]))
print(score_with_confidence(25, [0.4, 0.3, 0.45]))
```

**Output**



```
{'risk': 25, 'data_confidence': 0.85, 'label': 'LOW_RISK'}
{'risk': 25, 'data_confidence': 0.38, 'label': 'INSUFFICIENT_DATA_REVIEW'}
```

Identical risk scores receive different labels depending on the reliability of the data behind them, preventing a well-scored but poorly evidenced supplier from being treated as safe.

### Entity Resolution Confidence

Entity resolution (matching records to the same real-world entity or site) is a primary source of error and needs its own confidence handling.

| Match Outcome | Confidence Handling |
| --- | --- |
| **Deterministic match** (shared strong identifier such as LEI, registration number, or verified tax ID) | High confidence; still check for identifier reuse or data-entry errors. |
| **Probabilistic match above upper threshold** | Auto-merge with a recorded match score. |
| **Probabilistic match between thresholds** | Route to human review; do not merge silently. |
| **Below lower threshold** | Keep separate; record as a possible-duplicate candidate. |
| **Conflicting strong identifiers** | Block merge; flag as potential false match. |

The Fellegi-Sunter framework formalizes probabilistic record linkage using match weights:

$$w = \sum_{k} \log_2 \frac{m_k}{u_k} \quad \text{(agreement on field } k\text{)}, \qquad w = \sum_{k} \log_2 \frac{1 - m_k}{1 - u_k} \quad \text{(disagreement)}$$

where $m_k = P(\text{field } k \text{ agrees} \mid \text{same entity})$ and $u_k = P(\text{field } k \text{ agrees} \mid \text{different entities})$. Pairs are classified as match, possible match, or non-match using two thresholds on the total weight.

**Example** (Python: Fellegi-Sunter style match weighting)

```python
import math

# m = P(agree | same entity), u = P(agree | different entities)
FIELDS = {
    "registration_no": {"m": 0.98, "u": 0.0001},
    "name_normalized": {"m": 0.90, "u": 0.01},
    "postal_code":     {"m": 0.85, "u": 0.02},
    "country":         {"m": 0.99, "u": 0.20},
}

def match_weight(agreements):
    w = 0.0
    for f, agree in agreements.items():
        m, u = FIELDS[f]["m"], FIELDS[f]["u"]
        w += math.log2(m / u) if agree else math.log2((1 - m) / (1 - u))
    return w

UPPER, LOWER = 12.0, 3.0

def classify(w):
    return "MATCH" if w >= UPPER else "POSSIBLE_REVIEW" if w >= LOWER else "NON_MATCH"

pairs = {
    "pair_1": {"registration_no": True,  "name_normalized": True,  "postal_code": True,  "country": True},
    "pair_2": {"registration_no": False, "name_normalized": True,  "postal_code": True,  "country": True},
    "pair_3": {"registration_no": False, "name_normalized": False, "postal_code": False, "country": True},
}
for name, agr in pairs.items():
    w = match_weight(agr)
    print(f"{name}: weight={w:6.1f} -> {classify(w)}")
```

**Output**



```
pair_1: weight=  44.6 -> MATCH
pair_2: weight=  21.3 -> MATCH
pair_3: weight= -17.0 -> NON_MATCH
```

Weights are illustrative and depend on the assumed $m$ and $u$ values. In production, these parameters are estimated from labeled data (for example, with the EM algorithm), thresholds are tuned to the tolerable false-merge rate, and a negative rule (for example, conflicting registration numbers must block a merge) is often layered on top, since pair 2 shows a strong name and address agreement overriding a registration-number mismatch, which may be unsafe.

### Handling Conflicts Between Sources

When sources disagree, **do not silently overwrite**. Use an explicit conflict-resolution policy.

| Strategy | Description | Suitable When |
| --- | --- | --- |
| **Source-priority hierarchy** | Prefer more authoritative sources (primary registry > audited filing > vendor > declaration > web) | Clear authority differences exist |
| **Recency preference** | Prefer the most recent evidence | Fast-changing facts and reliable timestamps |
| **Majority of independent sources** | Prefer the value supported by more independent origin families | Comparable-reliability sources |
| **Confidence-weighted selection** | Choose the value with highest computed confidence | Scoring model is trusted and calibrated |
| **Retain multiple values** | Keep all claims with ranks; expose the "best" value with alternatives | High-stakes or genuinely uncertain facts |
| **Human adjudication** | Escalate to an analyst | Material or ambiguous conflicts |
| **Field-level survivorship** | Choose per field the best source rather than per record | Mixed-quality records |

**Key Points**

- Preserve **all claims with provenance** in a claims-based (assertion) data model. Derived "best-value" attributes are then computed views that can be recomputed when policies or evidence change.
- **Record the resolution rationale** for material conflicts so decisions are auditable.
- Treat **persistent disagreement** between authoritative sources as a finding in its own right (possible restructuring, error, or concealment).

### Claims-Based Data Model with Provenance

Storing facts as **assertions with metadata**, rather than as single overwritten values, is the most robust way to support confidence, validation, and audit.

```yaml
claim:
  claim_id: "CLM-2025-118842"
  subject: "ENT-S-001"                 # Precision Parts Co
  predicate: "OWNED_BY"
  object: "ENT-H-001"                  # Holdco One BV
  value:
    pct: 0.30
    pct_min: 0.30
    pct_max: 0.30
  source:
    source_id: "SRC-REG-VN"
    source_type: "primary_registry"
    origin_family: "registry_VN"
    document_ref: "DOC-77120"
    retrieval_date: "2025-02-10"
  evidence_date: "2025-01-31"
  method: "direct_document"
  confidence:
    score: 0.91
    band: "High"
    model_version: "conf-v2.3"
    computed_on: "2025-06-30"
  verification:
    status: "third_party_verified"     # unverified | declared | corroborated | third_party_verified | contested
    verified_by: "ORG-7710"
    verified_on: "2025-03-01"
    valid_until: "2026-03-01"
  validity:
    valid_from: "2021-03-01"
    valid_to: null
  status: "active"                     # active | superseded | disputed | rejected
  supersedes: "CLM-2024-090311"
  notes: "Confirmed against registry extract; matches supplier declaration."
```

**Example** (SQL: selecting a best current value per fact with conflict visibility)

```sql
WITH ranked AS (
    SELECT
        subject, predicate, object,
        value_pct,
        confidence_score,
        verification_status,
        source_type,
        evidence_date,
        ROW_NUMBER() OVER (
            PARTITION BY subject, predicate, object
            ORDER BY
                CASE verification_status
                    WHEN 'third_party_verified' THEN 1
                    WHEN 'corroborated'         THEN 2
                    WHEN 'declared'             THEN 3
                    ELSE 4 END,
                confidence_score DESC,
                evidence_date DESC
        ) AS rn,
        COUNT(DISTINCT value_pct) OVER (PARTITION BY subject, predicate, object) AS distinct_values
    FROM claims
    WHERE status = 'active'
)
SELECT subject, predicate, object,
       value_pct       AS best_value_pct,
       confidence_score,
       verification_status,
       CASE WHEN distinct_values > 1 THEN 'CONFLICT' ELSE 'consistent' END AS conflict_flag
FROM ranked
WHERE rn = 1;
```

**Output**



```
subject     predicate  object     best_value_pct  confidence_score  verification_status    conflict_flag
ENT-S-001   OWNED_BY   ENT-H-001  0.30            0.91              third_party_verified   consistent
ENT-S-001   OWNED_BY   ENT-H-002  0.45            0.52              declared               CONFLICT
```

The second row shows a best value together with a `CONFLICT` flag, so a consumer of the data can see that alternative values exist and does not mistake the selected value for an uncontested fact.

### Data Quality Governance

#### Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| **Data owner** | Accountable for the quality of a data domain (suppliers, sites, ownership). |
| **Data steward** | Operates day-to-day quality processes: rules, reviews, remediation. |
| **Data engineering** | Builds pipelines, validation gates, lineage capture, and monitoring. |
| **Analytics / data science** | Builds and calibrates scoring and matching models. |
| **Procurement / supplier management** | Collects supplier data, enforces disclosure requirements, corrects source records. |
| **Compliance / legal** | Defines evidence standards for determinations and claims. |
| **Internal audit** | Independently tests controls, samples, and calibration. |

#### Policies to Define

- **Data dictionary and definitions** (for example, what "parent," "operator," "Tier-1," "verified" mean).
- **Minimum quality thresholds per use case** and per segment.
- **Source hierarchy and conflict-resolution rules.**
- **Confidence-band definitions and required actions.**
- **Verification standards and validity periods** by fact type and risk tier.
- **Refresh cadence and event triggers.**
- **Issue management:** logging, severity, ownership, and time-to-resolution targets.
- **Retention, lineage, and audit-trail requirements.**
- **Access control and data-protection obligations,** particularly for personal data on directors, workers, and smallholders.

#### Quality Gates in the Pipeline

```mermaid
flowchart LR
    A[Ingest Source Data] --> B{Gate 1: Schema and Rule Validation}
    B -- fail --> Q1[Quarantine and Error Report]
    B -- pass --> C[Normalize and Standardize]
    C --> D[Entity Resolution with Match Scores]
    D --> E{Gate 2: Graph Integrity and Logic Checks}
    E -- fail --> Q2[Steward Review Queue]
    E -- pass --> F[Confidence Scoring and Conflict Handling]
    F --> G{Gate 3: Threshold by Use Case}
    G -- below threshold --> V[Verification Workflow]
    G -- meets threshold --> H[Publish to Governed Graph]
    V --> F
    H --> I[Monitoring: Drift, Staleness, Calibration]
    I --> B
```

**Key Points**

- Use **quarantine, not deletion,** for failing records so issues can be investigated and source systems corrected.
- Apply **data contracts** with upstream providers (formats, semantics, timeliness) to prevent quality problems at the source.
- Automate wherever possible, but keep **human review for ambiguous and high-impact cases**.

### Monitoring, Drift, and Continuous Improvement

Quality degrades over time even when nothing is "wrong" at ingestion.

| Monitor | Purpose |
| --- | --- |
| **Freshness / staleness** | Records exceeding refresh windows, weighted by criticality. |
| **Coverage trend** | Change in tier and spend coverage over time. |
| **Defect rate trend** | Rule violations, duplicates, orphan links. |
| **Source health** | Feed outages, schema changes, sudden drops in record volume. |
| **Match quality drift** | Change in distribution of match scores; rising review-queue volume. |
| **Model drift** | Changes in feature distributions and confidence calibration. |
| **Verification backlog** | Number and age of items awaiting verification. |
| **Downstream discrepancy** | Disagreements between analytics outputs and ground-truth audits. |
| **Event triggers** | Ownership changes, sanctions updates, adverse media, hazard events that should force re-validation. |

**Example** (Python: freshness monitor prioritizing stale, high-criticality records)

```python
import pandas as pd
from datetime import date

today = date(2025, 6, 30)
policy_days = {"critical": 180, "high": 365, "standard": 730}

df = pd.DataFrame({
    "entity": ["E1", "E2", "E3", "E4"],
    "criticality": ["critical", "critical", "high", "standard"],
    "last_verified": [date(2024, 9, 1), date(2025, 5, 20), date(2023, 11, 1), date(2022, 1, 1)],
})

df["age_days"] = df["last_verified"].apply(lambda d: (today - d).days)
df["policy_days"] = df["criticality"].map(policy_days)
df["overdue_days"] = (df["age_days"] - df["policy_days"]).clip(lower=0)
df["status"] = df["overdue_days"].apply(lambda x: "OVERDUE" if x > 0 else "current")

print(df.sort_values("overdue_days", ascending=False)[["entity", "criticality", "age_days", "overdue_days", "status"]])
```

**Output**



```
  entity criticality  age_days  overdue_days   status
3     E4    standard      1276           546  OVERDUE
2     E3        high       607           242  OVERDUE
0     E1    critical       302           122  OVERDUE
1     E2    critical        41             0  current
```

Sorting by overdue days alone would put `E4` first, but a criticality-weighted queue would likely prioritize `E1` (critical and overdue). The queue ordering rule should reflect risk as well as age.

#### Feedback Loops

- **Verification outcomes feed back** as labeled data to recalibrate confidence scores and retrain matching and link-prediction models.
- **Analyst corrections** (merges, splits, rejected inferences) become training and rule-improvement signals.
- **Post-incident reviews** examine whether a data-quality failure contributed to a missed risk and update controls accordingly.
- **Source scorecards** track each provider's measured accuracy over time, adjusting source-reliability weights from evidence rather than assumption.

### Special Considerations by Data Type

| Data Type | Key Quality Concerns | Validation Approaches |
| --- | --- | --- |
| **Entity master data** | Duplicates, name variants, missing identifiers | Entity resolution, identifier checksums, registry lookup |
| **Ownership and corporate hierarchy** | Stale data, different "parent" definitions, hidden nominees, percentage bands | Multi-source corroboration, arithmetic checks, primary-registry verification, range representation |
| **Site and geospatial data** | Geocode precision, ambiguous addresses, closed or relocated sites | Accuracy classes, imagery checks, proximity-based deduplication, supplier confirmation |
| **Supply relationships (edges)** | Unobserved links, stale relationships, inferred vs confirmed | Provenance, verification status, temporal validity, corroboration by trade data |
| **Origin and chain-of-custody data** | Document forgery, origin laundering, blended flows | Mass-balance reconciliation, capacity plausibility, mirror statistics, scientific analysis, audits |
| **Volume, spend, and capacity** | Unit errors, double counting, outdated figures | Unit normalization, reconciliation to ledgers, benchmark ratios |
| **Certification and audit data** | Expired or forged certificates, scope mismatches | Certification-body registry checks, scope validation, sample verification |
| **Risk scores and third-party feeds** | Opaque methodology, entity mismatch, latency | Vendor scorecards, back-testing, spot checks |
| **Predicted/inferred data** | Model error, bias, label noise | Calibration, hold-out verification, explicit labeling |
| **Text-extracted data** | Extraction errors, context loss, hallucinated relations | Source-sentence evidence, human review of consequential extractions |

### Practical End-to-End Example

**Scenario:** A manufacturer consolidates supplier data from its ERP, two commercial vendors, national registries, and supplier questionnaires into a governed supply chain graph to support sanctions screening, concentration analysis, and a forced-labor inquiry.

**Step-by-step**

1. **Define fitness for purpose.** Sanctions and ownership need high uniqueness and verified ownership above a 25% threshold; the forced-labor inquiry needs verified site-level origin for one material; concentration analysis tolerates medium confidence but needs ownership consolidation.
2. **Profile the data.** Measure completeness, validity, duplicates, freshness, and coverage per source, tier, and region; weight by spend and criticality. Findings: 11% probable duplicates, ownership shares above 100% for 2% of entities, 34% of Tier-2 sites lacking coordinates, and median ownership-record age of 19 months.
3. **Apply ingestion gates.** Quarantine records failing schema and rule checks; normalize names, units, and encodings; keep raw and normalized forms.
4. **Resolve entities.** Use deterministic matching on registration numbers and LEIs first, then probabilistic matching with two thresholds; route ambiguous pairs to stewards; block merges when strong identifiers conflict.
5. **Store claims with provenance.** Represent ownership and relationships as assertions with source, date, method, and origin family, rather than single overwritten values.
6. **Score confidence.** Compute per-claim confidence from source reliability, independent corroboration, recency, method, and conflicts; compute path-level confidence for ownership chains and supply paths; calibrate against a stratified verified sample.
7. **Validate by layer.** Run graph-integrity checks (ownership arithmetic, orphan edges, cycles), cross-source corroboration, plausibility tests (capacity, mass balance, mirror statistics), then external verification (registry lookups, imagery) for the highest-impact claims, and audits for the forced-labor inquiry sites.
8. **Handle conflicts.** Retain competing ownership claims (30% vs 25%), apply the source-priority and independence rules, escalate the material conflict to an analyst, and record the rationale.
9. **Propagate confidence into outputs.** Sanctions screening treats low-confidence ownership links as review flags; concentration analysis reports ranges; risk scores are paired with a data-confidence indicator; visualizations dash inferred links and show unmapped placeholders.
10. **Set publication thresholds.** Public or regulatory claims use only Verified facts within their validity window and state coverage and limitations; internal analytics may use High and Medium with flags.
11. **Monitor and improve.** Track freshness, coverage, defect rates, and calibration; re-verify overdue critical records first; feed verification outcomes back into scoring and matching; trigger re-validation on ownership changes and sanctions updates.

**Output** (illustrative summary)



```
Baseline (before program)                     After 2 quarters
Duplicate entity rate            11%    ->     2%
Ownership arithmetic violations   2%    ->     0.2%
Tier-2 site coordinate coverage  66%    ->     88% (rooftop/street-accurate: 61%)
Median ownership record age      19 mo  ->     8 mo (critical suppliers: 4 mo)
Facts with full provenance       48%    ->     97%
Verified share of critical-supplier ownership claims   22%  ->  71%
Calibration error (ECE)          0.17   ->     0.06
Open contested claims            —            14 (all assigned, oldest 9 days)
```

Figures are illustrative and do not represent a real organization.

### Common Pitfalls

- Treating **data quality as a one-time cleanup** rather than a continuous process with monitoring and ownership.
- Measuring quality by **record counts alone**, ignoring criticality and spend, so the weakest, most important records stay hidden.
- Storing **a single overwritten value per attribute** with no provenance, making conflicts, audits, and confidence scoring impossible.
- **Mixing inferred and verified facts** without labeling, inflating apparent coverage and confidence.
- Counting **non-independent sources as independent corroboration** (two vendors sharing one registry feed).
- **Uncalibrated confidence scores** presented as probabilities, then used in risk math.
- **Hand-set weights never validated** against verification outcomes.
- **Over-merging entities** to reduce duplicates, creating false links that corrupt ownership and concentration analysis.
- **Silently resolving conflicts** by taking the newest or first value, hiding real disagreement that may itself be a risk signal.
- Ignoring **staleness**, treating old verified facts as permanently valid.
- **Verifying only easy or high-confidence items,** producing a biased sample that overstates accuracy.
- Applying the **same thresholds to every use case,** either over-constraining exploratory work or under-constraining compliance decisions.
- Treating **validation flags as proof** of wrongdoing, when many anomalies have benign explanations.
- **Letting confidence scores replace judgment** for high-stakes determinations, instead of triggering human review.
- Overlooking **coverage bias**, where the data is best where risk is lowest and worst where it is highest.
- Neglecting **data protection and confidentiality** when storing evidence containing personal or commercially sensitive information.
- **Failing to close the loop,** so verification results never improve scoring, matching, or source selection.

### Best Practices Summary

- **Define quality as fitness for purpose,** with explicit thresholds per use case and segment.
- Measure **all relevant dimensions** (completeness, accuracy, validity, consistency, uniqueness, timeliness, provenance, coverage) and **weight by spend, criticality, and risk**.
- Model facts as **claims with provenance:** source, origin family, evidence date, method, confidence, and verification status.
- Apply **layered validation:** rules, graph logic, cross-source corroboration, plausibility and statistical checks, external verification, and physical or human verification, with effort proportional to risk.
- Build **transparent, explainable confidence scores;** account for source reliability, independence, recency (time decay), method, and conflicts.
- **Calibrate scores against a stratified verified sample** and monitor calibration over time.
- Carry **path-level and aggregate confidence** into conclusions, recognizing that confidence falls with chain length and that independence assumptions can overstate it.
- **Separate observed, declared, verified, and inferred facts** in storage, analytics, and visualization.
- Treat **entity resolution as a first-class quality problem,** with deterministic rules, tuned probabilistic thresholds, negative constraints, and human review of ambiguous matches.
- **Preserve conflicting claims** and use explicit, documented resolution policies; treat persistent authoritative-source disagreement as a signal.
- **Pair every risk score with data confidence,** and use low confidence to trigger review or verification instead of false reassurance.
- Establish **quality gates, quarantine, data contracts, ownership, and issue management** in the pipeline.
- **Monitor freshness, coverage, defect rates, source health, and drift,** and prioritize re-verification by criticality.
- **Close the feedback loop:** feed verification outcomes and analyst corrections into scoring, matching, source scorecards, and rules.
- Restrict **public claims and compliance determinations** to evidence meeting the required verification level, and state coverage and limitations.
- Involve legal and compliance in setting **evidence standards,** and apply data-protection controls; this material is educational and not legal advice.

### Conclusion

A multi-tier supply chain map is only as trustworthy as the data beneath it, and that data is inherently partial, volatile, multi-sourced, and sometimes manipulated. Data quality management defines what "good enough" means for each purpose and measures it where it matters most; confidence scoring attaches a transparent, calibrated estimate of reliability to each individual fact so that analytics, screening, visualization, and disclosure can weight evidence appropriately; and layered validation converts uncertain claims into verified ones in proportion to the risk they carry. Together they depend on a claims-based, provenance-rich data model, careful entity resolution, explicit conflict handling, independence-aware corroboration, and continuous monitoring with feedback from verification outcomes. When these disciplines are in place, the map can honestly say not only what it knows but how well it knows it and where it does not know at all, which is the foundation for sound sourcing decisions, defensible compliance determinations, and credible external claims.

**Related Topics**

- Entity Resolution and Master Data Management for Suppliers
- Beneficial Ownership and Parent Company Mapping
- Site Level Versus Company Level Mapping
- Machine Learning and Link Prediction for Hidden Tiers
- Raw Material Origin and Mine to Market Mapping
- Chain of Custody Models: Identity Preserved, Segregated, Mass Balance, and Book and Claim
- Traceability Versus Visibility Versus Transparency
- Dependency Visualization and Network Diagrams
- Supplier Disclosure Requirements, Questionnaires, and Contractual Data Obligations
- Data Governance, Lineage, and Audit Trails for Supply Chain Data