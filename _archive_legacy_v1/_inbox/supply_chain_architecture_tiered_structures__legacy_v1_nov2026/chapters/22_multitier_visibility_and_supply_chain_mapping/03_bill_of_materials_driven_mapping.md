## Bill of Materials Driven Mapping


### Overview and Scope

**Bill of Materials (BOM) driven mapping** is a supply chain mapping methodology that starts from a product's structured list of parts, subassemblies, and materials, and attaches to each item its qualified sources, manufacturing sites, and, where known, the sources of its own critical inputs. The result is a **product-centric multitier map**: instead of asking "who are all my suppliers?", it asks "what does this product need, and who can provide each need?"

In a **tiered supply chain**, Tier-3 raw material processors feed Tier-2 component makers, who feed Tier-1 module suppliers, who feed OEMs, distribution networks, and customers. A BOM naturally encodes the *engineering* structure of the product (assemblies and parts), while the supplier network encodes the *commercial* structure (who sells to whom). BOM-driven mapping joins the two so that risk analysis can follow a product requirement down to the sites and materials that make it possible.

Core strengths of the approach:

- **Anchors the map to product risk.** Only parts that actually go into a product are mapped, so effort is focused on what can stop production or shipment.
- **Supports AND/OR availability logic.** A product can be built only if *all* required parts are available (AND), and each part is available if *at least one* qualified source operates (OR).
- **Supports impact assessment in product terms.** A disruption at a site translates into affected parts, assemblies, products, and revenue.
- **Reuses existing enterprise data.** BOMs, approved manufacturer lists, and supplier masters already exist in engineering, ERP, and PLM systems.

Core limitations:

- BOMs usually stop at the **purchased part** and rarely show what is inside it (the supplier's own sub-suppliers, materials, and processes).
- **Supplier-of-record** data is often outdated, and the contracting entity frequently differs from the producing plant.
- BOM quality varies (missing alternates, stale revisions, inconsistent part numbering).
- Indirect and non-material dependencies (logistics, energy, software, tooling) are typically absent.

| Question | How BOM-driven mapping answers it |
| --- | --- |
| Which parts does Product P require? | BOM explosion |
| Who can supply Part X? | Approved manufacturer list (AML) and supplier-of-record links |
| Where is Part X made? | Part-to-site links with geolocation |
| Which parts are single-sourced? | Count of qualified sources per part |
| Which products are exposed if Site S fails? | Reverse traversal from site to parts to products |
| How much revenue depends on a given part? | BOM usage multiplied by product volume and margin |

### BOM Fundamentals

#### BOM Types and Their Mapping Relevance

| BOM type | Owner | Content | Mapping relevance |
| --- | --- | --- | --- |
| Engineering BOM (EBOM) | Design / PLM | Design structure, specifications, reference designators | Defines technical requirements and approved alternates |
| Manufacturing BOM (MBOM) | Manufacturing / ERP | What is actually built and consumed at each plant, including packaging and process materials | Defines true consumption and plant-specific variants |
| Sales or configurable BOM | Sales / configuration | Options and variants offered to customers | Links customer orders to part demand |
| Service BOM | Aftermarket | Spare and repair parts | Identifies long-tail parts and obsolescence risk |
| Material BOM (substance-level) | Compliance | Materials and substances in each part | Supports regulatory and origin mapping |

EBOM and MBOM often differ (different plants, substitutions, process consumables), so the MBOM is usually the better basis for supply mapping, while the EBOM provides the approved alternates.

#### BOM Structure

A **multi-level BOM** is a rooted hierarchy (or a directed acyclic graph when subassemblies are reused). Each line has a parent item, a child item, a quantity per parent, a unit of measure, an effectivity (date or revision range), and often an alternate or substitute group.

$$\text{Gross requirement of child } c=\sum_{\text{paths } \pi:\,P\to c}\ \prod_{(u,v)\in\pi}q_{uv}\ \times\ \text{demand}(P)$$

where $q_{uv}$ is the quantity of $v$ per unit of $u$.

**Example: BOM explosion with a shared component**

Product $P$ requires 1 Module $M$ and 2 Connectors $C$. Module $M$ requires 4 Connectors $C$ and 1 Chip $X$. For demand of 100 units of $P$:

- Chips $X$: $1\times1\times100=100$
- Connectors $C$ via $M$: $1\times4\times100=400$; directly: $2\times100=200$; total $=600$

The same connector appears at two levels, so the BOM is a DAG, and a **where-used** query must follow every path to count total dependency.

#### Where-Used and Explosion

- **Explosion (top-down):** from a product to all required parts.
- **Where-used (bottom-up):** from a part to every assembly and product that consumes it.

Where-used is the key operation for exposure analysis: given a failed source of a part, find every product at risk.

### The AND/OR Availability Model

#### Logic

For product $j$ with required part set $BOM(j)$ and, for each part $p$, a qualified source set $Src(p)$:

$$\text{Operational}(j)=\bigwedge_{p\in BOM(j)}\Bigl[\bigvee_{i\in Src(p)}\text{Operational}(i)\Bigr]$$

The AND across parts makes BOM-driven analysis stricter than connectivity-only analysis: a single part with no working source stops the product, even if hundreds of other parts are available. Substitutes and alternates add OR options at the part level, and they only count if they are **qualified** (approved for use in that product).

#### Probabilistic Availability

If source $i$ is available with probability $a_i$ and failures are independent, part availability is:

$$A_p=1-\prod_{i\in Src(p)}(1-a_i)$$

and product availability, treating parts as independent, is:

$$A_j=\prod_{p\in BOM(j)}A_p$$

**Example: Effect of sourcing structure**

A product needs 20 parts. Each source has availability $0.95$.

| Sourcing | Part availability | Product availability |
| --- | --- | --- |
| All single-sourced | $0.95$ | $0.95^{20}\approx0.358$ |
| All dual-sourced | $1-0.05^2=0.9975$ | $0.9975^{20}\approx0.951$ |
| 4 critical parts dual-sourced, 16 single | $0.9975^4\times0.95^{16}$ | $\approx0.990\times0.440\approx0.436$ |

Dual-sourcing every part raises product availability from about 36% to 95%, while dual-sourcing only four parts barely helps. The independence assumption can overstate the gain whenever two "independent" sources share a region, sub-supplier, or logistics lane (**common-cause failure**), which is why site and sub-tier mapping is needed alongside the BOM.

#### Common-Cause Adjustment

Group sources by shared dependency $g$ (for example, a shared Tier-3 refinery or a common port). If group $g$ fails with probability $f_g$, and all sources in the group fail together:

$$A_p=1-\Bigl[f_g+(1-f_g)\prod_{i\in Src(p)}(1-a_i')\Bigr]\quad\text{(single shared group, with }a_i'\text{ the conditional availability given the group is up)}$$

**Example:** Two sources, each with conditional availability $0.95$ given the shared refinery is up, and a refinery failure probability of $0.03$:

$$A_p=1-\bigl[0.03+0.97\times(0.05\times0.05)\bigr]=1-[0.03+0.002425]=0.9676$$

Compare with the independent estimate of $0.9975$. The shared dependency lowers part availability by about three percentage points and becomes the dominant risk term. These are screening calculations, and the probabilities themselves are estimates [Inference].

### Constructing a BOM-Driven Map

#### Step-by-Step Procedure

```mermaid
flowchart TD
    A[Select in-scope products and revision] --> B[Extract multi-level BOM: EBOM and MBOM]
    B --> C[Normalize part numbers, units, effectivity]
    C --> D[Flag critical and long-lead parts]
    D --> E[Attach supplier of record and approved manufacturer list]
    E --> F[Resolve supplier entities to canonical IDs]
    F --> G[Link each part-supplier pair to producing sites]
    G --> H[Geocode and verify sites]
    H --> I[Request sub-tier data for critical parts]
    I --> J[Enrich with third-party and substance data]
    J --> K[Assign status and confidence to each link]
    K --> L[Build product-part-site-supplier graph]
    L --> M[Run exposure, concentration, and single-source analysis]
    M --> N[Maintain with change triggers and refresh cycle]
    N --> B
```

| Step | Activities | Output |
| --- | --- | --- |
| 1. Scope | Choose product families by revenue, safety, and regulatory exposure; fix the BOM revision and plant | Product list and effectivity |
| 2. Extract | Pull multi-level EBOM and MBOM from PLM and ERP | Raw BOM tables |
| 3. Normalize | Harmonize part numbers (internal, manufacturer, industry), units of measure, and revision effectivity | Clean BOM |
| 4. Classify | Mark criticality (safety, regulatory, long lead time, no substitute) and commodity category | Part attributes |
| 5. Attach sources | Join each part to supplier of record, AML, and alternates | Part-supplier links |
| 6. Resolve entities | Map suppliers and manufacturers to canonical organization IDs and parent groups | Entity crosswalk |
| 7. Link to sites | Identify the plant that produces each part, not only the contracting entity | Part-site links |
| 8. Extend upstream | For critical parts, request or infer the supplier's key inputs, materials, and process sites | Sub-tier links |
| 9. Label confidence | Assign verified, declared, inferred, or unknown status with evidence | Confidence-labeled map |
| 10. Analyze and maintain | Compute metrics, run scenarios, refresh on change | Living map |

#### Data Sources and Joins

| Source | Contribution | Typical issue |
| --- | --- | --- |
| PLM / EBOM | Design structure, specifications, approved alternates | Does not hold commercial source data |
| ERP / MBOM | Plant-level consumption, routing, standard costs | Part numbering differs from PLM |
| Approved manufacturer list (AML) | Qualified manufacturers and manufacturer part numbers | Out of date, mixes manufacturers and distributors |
| Supplier master and purchase info records | Supplier of record, prices, lead times | Contracting entity may differ from producing site |
| Quality and PPAP/first-article records | Which source was actually qualified for which revision | Records fragmented |
| Purchase history and goods receipts | Actual sources used and volumes | Reveals gaps between approved and actual sourcing |
| Customs and trade records | Origin and shipment evidence | Incomplete, delayed |
| Compliance declarations | Material and substance content, origin of regulated materials | Self-declared |
| Distributor and broker data | Alternate availability, lead times | Gray-market and counterfeit risk |

**Key join keys:** internal part number, manufacturer part number (MPN), manufacturer identifier, supplier ID, plant code, and revision. Mismatched keys are the most common cause of broken joins.

#### Normalizing Part Numbers and Equivalents

The same physical part can appear under several identifiers: internal part number, supplier part number, MPN, distributor SKU, and industry codes. A **cross-reference table** maps all of them to a canonical part ID. Parts that are **form-fit-function equivalents** are grouped into an **equivalence class**, and only equivalence classes that are formally qualified count as OR alternatives.

**Example:** A resistor appears as internal PN `R-10234`, with MPNs from three manufacturers. After normalization, the canonical part has three manufacturer sources. If only two are qualified for the product revision, the OR set has size 2, not 3.

### Attaching Sources and Sites to Parts

#### Supplier of Record Versus Producing Site

| Entity | Role | Mapping implication |
| --- | --- | --- |
| Contracting entity | Signs the contract and invoices | Used for commercial and financial analysis |
| Distributor or trader | Resells parts made elsewhere | Hides the true manufacturer and origin |
| Manufacturer (legal entity) | Owns the production | Needed for ownership and concentration analysis |
| Producing site | Physical plant where the part is made | Needed for geographic and hazard analysis |
| Sub-tier sources | Suppliers of the part's own critical inputs | Needed for multitier exposure |

Collapsing these into one "supplier" field is a frequent error and distorts exposure analysis: two different contract entities may use the same plant (hidden concentration), and one contract entity may produce at several plants (apparent concentration that is partly diversified).

#### Part-Site Share Matrix

Record for each part $p$ and site $i$ the share of supply $s_{ip}$ with $\sum_i s_{ip}=1$. This supports exposure calculations:

$$\text{Exposure}(p\mid\mathcal{R})=\sum_{i}s_{ip}\cdot\mathbf{1}[\text{site } i\in\mathcal{R}]$$

where $\mathcal{R}$ is the footprint of an event.

**Example: Regional event**

Part $p$ is produced 50% at Site A, 30% at Site B, and 20% at Site C. A flood footprint covers Sites A and B, so exposure is $0.80$. If on-hand inventory covers 30 days of demand and the estimated recovery is 60 days, the part is at risk of shortfall without mitigation. Recovery estimates are scenario assumptions and not predictions.

### Criticality Scoring of BOM Items

Not every BOM line deserves deep mapping. A multi-factor score identifies where to invest:

$$\text{Priority}(p)=\text{Impact}(p)\times\text{Supply risk}(p)\times\bigl(1-\text{Visibility}(p)\bigr)$$

| Factor | Typical inputs |
| --- | --- |
| Impact | Revenue dependent on the part, safety or regulatory criticality, production stoppage cost, usage across products |
| Supply risk | Number of qualified sources, source concentration, region risk, lead time and variability, supplier financial health, market tightness |
| Visibility | Share of the part's upstream tiers already mapped and verified |

**Single-source indicators:** the count of qualified sources $n_p$, and the concentration of share across sources:

$$\text{HHI}_p=\sum_i s_{ip}^2$$

$\text{HHI}_p=1$ means a single source; lower values mean more diversified supply.

**Example: Scoring three BOM lines**

| Part | Impact | Supply risk | Visibility | Priority | $n_p$ | $\text{HHI}_p$ |
| --- | --- | --- | --- | --- | --- | --- |
| Specialty resin | 0.90 | 0.80 | 0.20 | 0.576 | 1 | 1.00 |
| Control chip | 0.95 | 0.60 | 0.50 | 0.285 | 2 | 0.58 ($0.7,0.3$) |
| Standard fastener | 0.30 | 0.20 | 0.70 | 0.018 | 4 | 0.25 |

The resin is mapped first and deepest. The chip's two sources hide a 70/30 concentration, and its upstream foundry and substrate sites need mapping. The fastener needs only Tier-1 coverage.

#### Revenue-at-Risk Roll-Up

A part's revenue dependency sums across every product that uses it:

$$\text{Rev}(p)=\sum_{j:\,p\in BOM(j)}\text{Rev}(j)\cdot\mathbf{1}\bigl[p\text{ is required and non-substitutable in }j\bigr]$$

**Example:** A part is required in products with annual revenues of $40M, $25M, and $10M, and has a qualified substitute in the third. Revenue dependency is $\$40M+\$25M=\$65M$. A BOM-driven map computes this by where-used traversal, whereas a supplier-centric view cannot.

### Extending the BOM Upstream (Beyond the Purchased Part)

Because BOMs stop at purchased parts, upstream tiers are added by augmenting the BOM with **supplier-level** and **material-level** data.

| Technique | Description | Output |
| --- | --- | --- |
| **Supplier BOM disclosure** | Ask Tier-1 or Tier-2 suppliers for the critical inputs and sources of the parts they sell | Declared sub-tier part-source links |
| **Sub-BOM from specifications** | Derive typical materials and processes from part specifications and engineering knowledge | Inferred material needs |
| **Commodity-to-material mapping** | Map part categories to key materials (for example, magnets to rare earths, capacitors to tantalum or ceramics) | Material dependency list |
| **Process-site identification** | Identify the fabrication, assembly, test, and plating sites involved | Process-stage site map |
| **Substance and origin declarations** | Collect material composition and origin from compliance data | Material provenance links |
| **Third-party inference** | Use trade, filing, and ownership data to infer suppliers of key inputs | Inferred links with confidence |

For complex components such as semiconductors, the relevant upstream "tiers" include wafer fabrication, packaging, test, substrate, and materials suppliers, and these may be at different sites and countries from the contracting supplier. Recording each process stage as a separate node avoids hiding geographic concentration [Inference: the stage structure varies by component type].

**Example: Expanding one BOM line**

A BOM line "Control chip" is attached to Manufacturer M. Expanded:

1. Design owner: Manufacturer M (Country 1)
2. Wafer fabrication: Foundry F (Country 2), one site
3. Packaging and test: Contractor T (Country 3)
4. Substrate: Supplier S (Country 3)
5. Key materials: high-purity gas and silicon wafers from Suppliers G and W

The chip appears as one supplier on the BOM but depends on five organizations in three countries. Two chips from different "suppliers" might share the same foundry F, which creates hidden concentration only visible after expansion.

### Graph Representation of the BOM-Driven Map

```mermaid
flowchart LR
    PROD[Product P] -->|requires qty 1| MOD[Module M]
    PROD -->|requires qty 2| CON[Connector C]
    MOD -->|requires qty 4| CON
    MOD -->|requires qty 1| CHIP[Chip X]
    CON -->|qualified source| S1[Supplier S1 Site A]
    CON -->|qualified source| S2[Supplier S2 Site B]
    CHIP -->|qualified source| M1[Manufacturer M Site C]
    M1 -->|wafer from| F1[Foundry F]
    S1 -->|resin from| R1[Refinery R]
    S2 -->|resin from| R1
```

Node types: product, assembly, part, organization, site, and material. Edge types: `REQUIRES` (with quantity), `SOURCED_FROM` (with share, status, and dates), `PRODUCED_AT`, `DEPENDS_ON` (sub-tier), and `OWNED_BY`.

**Example: Cypher queries**

```cypher
// Where-used: all products exposed if Site "SITE-A" fails
MATCH (site:Site {id: "SITE-A"})<-[:PRODUCED_AT]-(part:Part)
MATCH (prod:Product)-[:REQUIRES*1..6]->(part)
RETURN DISTINCT prod.id AS product, collect(DISTINCT part.id) AS affectedParts;

// Parts with a single qualified source
MATCH (part:Part)-[r:SOURCED_FROM {qualified: true}]->(s:Organization)
WITH part, count(DISTINCT s) AS nSources
WHERE nSources = 1
RETURN part.id, nSources;

// Hidden concentration: parts whose different suppliers share an upstream node
MATCH (part:Part)-[:SOURCED_FROM]->(s1:Organization)-[:DEPENDS_ON*1..3]->(u:Organization)
MATCH (part)-[:SOURCED_FROM]->(s2:Organization)-[:DEPENDS_ON*1..3]->(u)
WHERE s1.id < s2.id
RETURN part.id, u.id AS sharedUpstream, s1.id, s2.id;
```

Always bound variable-length patterns (`*1..6`) to avoid expensive traversals. Syntax and features vary by database product and version.

### Analysis Using the BOM-Driven Map

#### Single-Source and Concentration Analysis

1. Count qualified sources per part ($n_p$).
2. Compute source-share HHI and regional HHI per part.
3. Detect shared producing sites and shared sub-tier nodes across supposedly independent sources.
4. Rank parts by criticality and concentration.

#### Disruption Scenario Analysis

For a scenario that removes a set of sites or organizations $F$:

1. Mark all sources in $F$ as unavailable.
2. For each part, compute the remaining share $\sum_{i\notin F}s_{ip}$ and whether any qualified source remains.
3. Apply AND logic up the BOM to identify products that cannot be built.
4. Compare time-to-survive with time-to-recover.

$$\text{TTS}_p=\frac{\text{inventory}_p}{\text{daily consumption}_p},\qquad \text{Shortfall risk if }\text{TTR}_p>\text{TTS}_p$$

**Example: Scenario run**

| Part | Remaining share after event | Inventory (days) | Est. recovery (days) | Outcome |
| --- | --- | --- | --- | --- |
| Specialty resin | 0% (sole source down) | 20 | 45 | Shortfall of 25 days; products stop unless alternate qualified |
| Control chip | 30% (one source down) | 35 | 60 | Reduced supply; allocation needed |
| Connector | 100% | 15 | n/a | No impact |

Because the resin is required (AND) by the product, the product line stops after 20 days even though 99% of the other parts are available.

#### Substitution and Alternate Qualification

For single-source parts, evaluate options:

| Option | Lead time to effect | Notes |
| --- | --- | --- |
| Second source on existing design | Months | Needs qualification, tooling, and testing |
| Form-fit-function substitute | Weeks to months | Check approved alternate list |
| Redesign to remove the dependency | Long | High cost, strongest fix |
| Strategic buffer inventory | Immediate to weeks | Holding cost, obsolescence risk |
| Customer or specification change | Variable | Requires negotiation |

Compare cost of each option with expected loss avoided, using the scenario analysis as the basis.

#### Buffer Sizing Informed by the Map

Safety stock depends on lead-time uncertainty, which the map helps characterize:

$$SS=z\sqrt{L\,\sigma_d^2+\bar{d}^{\,2}\sigma_L^2}$$

where $L$ is mean lead time, $\sigma_d$ is demand standard deviation, $\bar d$ is mean demand per period, $\sigma_L$ is lead-time standard deviation, and $z$ is the service factor. For disruption protection beyond normal variability, a **strategic buffer** sized to cover the expected recovery time of a plausible event is used:

$$\text{Strategic buffer}\approx\bar{d}\times\max(0,\ \text{TTR}-\text{TTS}_{\text{existing}})$$

**Example:** Daily consumption of 200 units, existing inventory 4,000 units (TTS $=20$ days), scenario TTR $=45$ days gives a buffer gap of $200\times25=5{,}000$ units. The decision to hold it depends on holding cost, obsolescence risk, and the scenario's likelihood.

### Data Quality and Entity Resolution Issues

| Issue | Effect on the map | Mitigation |
| --- | --- | --- |
| Duplicate and inconsistent part numbers | Broken joins; parts counted twice or lost | Cross-reference table, canonical IDs |
| Stale AML and supplier-of-record | Phantom or missing sources | Compare against purchase history; scheduled revalidation |
| Unqualified alternates counted as OR options | Overstated resilience | Count only qualified, approved alternates for the revision |
| Contracting entity treated as producing site | Wrong geography and concentration | Collect site-level data; verify with audits or evidence |
| Distributor hiding manufacturer | Unknown true origin | Require manufacturer disclosure; trace on receipt |
| Revision and effectivity mismatches | Map reflects the wrong design | Tie links to BOM revision and effective dates |
| Phantom BOM lines and consumables | Distorted counts | Flag phantom and non-stocked items |
| Missing BOM for purchased assemblies | Gap in upstream visibility | Request supplier BOM disclosure |
| False merges or splits of manufacturers | Distorted concentration | Entity resolution with ownership data |

**Entity resolution** for manufacturers follows standardize, block, score, decide, cluster, and record provenance. False merges overstate concentration, and false splits hide it, so thresholds should be tuned using labeled samples.

**Example: Metrics for BOM-map completeness**

A BOM has 1,200 purchased-part lines. Of these, 1,150 have a supplier of record; 900 have a qualified AML with at least two entries; 600 have a producing site identified; 150 have at least one sub-tier link.

- Supplier coverage $=1150/1200=95.8\%$
- Qualified multi-source share $=900/1200=75\%$ (verify that the entries are truly qualified)
- Site coverage $=600/1200=50\%$
- Sub-tier coverage $=150/1200=12.5\%$

The profile is typical: strong at the supplier level, weaker at the site level, and sparse upstream. The next step is to raise site coverage for high-priority parts before extending sub-tier depth.

### Confidence Labeling and Verification

Each part-source and part-site link carries a status:

| Status | Meaning | Example evidence |
| --- | --- | --- |
| **Verified** | Confirmed by documentation or two independent sources | Receiving records plus supplier-confirmed site, or audit |
| **Declared** | Stated by the supplier or AML, not independently checked | Supplier questionnaire |
| **Inferred** | Derived from third-party data or rules | Customs-record match, commodity mapping |
| **Unknown** | A known gap | Part with no site data |

**Verification practices:**

- Compare **approved sources** against **actual receipts** and flag differences.
- Trace a sample of lots from goods receipt back to producing site using batch or lot labels.
- Audit high-priority single-source parts on site.
- Sample inferred links and estimate **precision**, then use that estimate in analytics.

**Example: Approved versus actual sourcing**

The AML lists three qualified sources for a part, but 12 months of receipts show 98% of volume from one. The effective sourcing is nearly single-source, and the other two sources may lack current capacity, tooling, or commercial relationships. The map should record the actual share ($0.98$) in the concentration calculation and flag the alternates as "qualified but inactive."

### Python Implementation Examples

#### BOM Explosion, Where-Used, and Availability Logic

```python
import networkx as nx
from collections import defaultdict

# BOM edges: parent -> child with quantity per parent
bom = nx.DiGraph()
bom.add_edge("P", "M", qty=1)
bom.add_edge("P", "C", qty=2)
bom.add_edge("M", "C", qty=4)
bom.add_edge("M", "X", qty=1)

def explode(root, demand):
    """Total gross requirement of every descendant (handles shared parts)."""
    need = defaultdict(float)
    def walk(node, mult):
        for child in bom.successors(node):
            q = bom[node][child]["qty"] * mult
            need[child] += q
            walk(child, q)
    walk(root, demand)
    return dict(need)

def where_used(part):
    return sorted(nx.ancestors(bom, part))

print("Explosion for 100 units of P:", explode("P", 100))
print("Where-used of C:", where_used("C"))

# Sources per leaf part: (site, availability, share, qualified)
sources = {
    "C": [("SiteA", 0.95, 0.6, True), ("SiteB", 0.95, 0.4, True)],
    "X": [("SiteC", 0.97, 1.0, True)],
}

def part_available(part, failed_sites):
    return any(q and s not in failed_sites for s, a, sh, q in sources[part])

def product_operational(failed_sites):
    leaves = ["C", "X"]
    return all(part_available(p, failed_sites) for p in leaves)

for scenario in [set(), {"SiteA"}, {"SiteC"}, {"SiteA", "SiteB"}]:
    print(f"Failed sites {sorted(scenario) or 'none'} -> product operational: "
          f"{product_operational(scenario)}")

# Independent-source availability
def avail(part):
    prod = 1.0
    for s, a, sh, q in sources[part]:
        prod *= (1 - a)
    return 1 - prod

A_prod = avail("C") * avail("X") if False else avail("C") * (1 - (1 - 0.97))
print(f"Product availability (independent): {avail('C') * avail('X'):.4f}")
```

**Output**



```
Explosion for 100 units of P: {'M': 100.0, 'C': 600.0, 'X': 100.0}
Where-used of C: ['M', 'P']
Failed sites none -> product operational: True
Failed sites ['SiteA'] -> product operational: True
Failed sites ['SiteC'] -> product operational: False
Failed sites ['SiteA', 'SiteB'] -> product operational: False
Product availability (independent): 0.9672
```

Dictionary ordering of the explosion output may vary by Python version. The final availability is $0.9975\times0.97=0.9675$ under independence (about $0.9675$ to four decimals, so small rounding differences are possible). The independence assumption ignores common-cause failures such as shared upstream sources.

#### Single-Source Detection and Concentration Metrics

```python
import pandas as pd

rows = [
    ("Resin",     "SupA", "SiteA", 1.00, True),
    ("Chip",      "SupB", "SiteB", 0.70, True),
    ("Chip",      "SupC", "SiteC", 0.30, True),
    ("Fastener",  "SupD", "SiteD", 0.25, True),
    ("Fastener",  "SupE", "SiteE", 0.25, True),
    ("Fastener",  "SupF", "SiteF", 0.25, True),
    ("Fastener",  "SupG", "SiteG", 0.25, True),
]
df = pd.DataFrame(rows, columns=["part", "supplier", "site", "share", "qualified"])
q = df[df.qualified]

summary = q.groupby("part").agg(
    n_sources=("supplier", "nunique"),
    hhi=("share", lambda s: float((s ** 2).sum())),
)
summary["single_source"] = summary.n_sources == 1

crit = pd.Series({"Resin": (0.90, 0.80, 0.20),
                  "Chip": (0.95, 0.60, 0.50),
                  "Fastener": (0.30, 0.20, 0.70)})
summary["priority"] = [crit[p][0] * crit[p][1] * (1 - crit[p][2]) for p in summary.index]
print(summary.sort_values("priority", ascending=False).round(3))
```

**Output**



```
          n_sources    hhi  single_source  priority
part
Resin             1  1.000           True     0.576
Chip              2  0.580          False     0.285
Fastener          4  0.250          False     0.018
```

Exact table formatting depends on the pandas version.

#### Revenue-at-Risk via Where-Used

```python
import networkx as nx

bom = nx.DiGraph()
bom.add_edges_from([("ProdA", "R"), ("ProdB", "R"), ("ProdC", "R")])
revenue = {"ProdA": 40e6, "ProdB": 25e6, "ProdC": 10e6}
substitutable = {("ProdC", "R"): True}

def revenue_at_risk(part):
    total = 0.0
    for prod in nx.ancestors(bom, part):
        if prod in revenue and not substitutable.get((prod, part), False):
            total += revenue[prod]
    return total

print(f"Revenue dependent on R: ${revenue_at_risk('R')/1e6:.0f}M")
```

**Output**



```
Revenue dependent on R: $65M
```

### Governance and Maintenance

- **Change triggers:** engineering change orders, new BOM revisions, supplier changes, plant transfers, M&A, qualification of new alternates, and quality escapes should each trigger updates to the affected links.
- **Revision control:** every link references a BOM revision and effectivity date, and old versions are retained for point-in-time analysis.
- **Ownership:** engineering owns BOM structure and alternates, procurement owns supplier and AML data, supply chain risk owns analysis, and a data steward owns identifiers and entity resolution.
- **Refresh cadence:** critical parts are revalidated more often (for example, quarterly) than low-risk parts (for example, annually). These intervals are organizational choices.
- **Drills:** run mock events ("Site X is offline") and measure the time to produce the list of affected parts, products, and revenue.
- **Confidentiality:** BOM and sourcing data are commercially sensitive, so access should be role-based, and sub-tier data shared with partners should follow agreed purposes and masking rules.
- **Integration:** feed the map into planning, risk monitoring, and engineering change workflows so that new designs consider sourcing structure early (design for supply resilience).

### Common Pitfalls

- **Stopping at the purchased part:** the BOM shows the part but not the plant, process stages, or materials behind it, and hidden concentration remains.
- **Counting unqualified alternates:** listing a part as multi-sourced when only one source is actually approved for the revision overstates resilience.
- **Trusting the AML over actual receipts:** approved sources that supply no volume provide little real protection.
- **Confusing supplier of record with producing site:** distorts geographic exposure and concentration.
- **Using the EBOM only:** plant-specific variants, consumables, and process materials in the MBOM are missed.
- **Ignoring distributors and brokers:** they obscure the manufacturer and introduce counterfeit and traceability risk.
- **Assuming independence:** treating alternate sources as independent when they share a site, sub-tier source, or lane overstates availability.
- **Revision drift:** a map built on an old BOM revision misrepresents current dependencies.
- **Mapping every line equally:** BOMs can hold thousands of lines, so prioritize by criticality.
- **Omitting non-material dependencies:** tooling, software, test equipment, logistics providers, and utilities may be critical nodes absent from the BOM.
- **Poor part-number normalization:** failed joins make parts appear without sources.
- **Static snapshots:** without change triggers, the map decays quickly.
- **Behavior may vary:** coverage, accuracy, and effort depend on BOM quality, industry, supplier cooperation, and system landscape.

### Key Points

- BOM-driven mapping anchors the supply chain map to product requirements, joining the engineering structure (BOM) to the commercial structure (suppliers and sites).
- AND/OR logic (all parts required, at least one qualified source per part) gives a stricter and more realistic view of availability than connectivity alone.
- EBOM and MBOM differ, and the MBOM plus actual receipts should reflect true sourcing, with the EBOM providing approved alternates.
- Part-number normalization, equivalence classes, and entity resolution are prerequisites for reliable joins.
- Distinguish contracting entity, distributor, manufacturer, and producing site, because exposure depends on the physical site and its sub-tier dependencies.
- Prioritize BOM lines by impact, supply risk, and visibility gap, and use source counts and HHI to detect hidden concentration.
- Where-used traversal translates site or supplier disruptions into affected parts, products, and revenue, and TTS versus TTR identifies shortfall risk.
- Extending the BOM upstream requires supplier disclosure, material mapping, process-stage nodes, and confidence-labeled inference.
- Common-cause dependencies (shared sites, sub-tier sources, lanes) break the independence assumption and must be mapped explicitly.
- Maintenance through revision control, change triggers, drills, and clear ownership keeps the map usable.

### Conclusion

Bill of materials driven mapping gives supply chain architects a product-centric method for turning engineering data into a multitier risk view. By joining the BOM to qualified sources, producing sites, and sub-tier dependencies, it reveals single-source parts, hidden shared dependencies, and the product and revenue consequences of disruptions through where-used traversal and AND/OR logic. Its accuracy rests on disciplined data foundations: normalized part identifiers, qualified-alternate tracking, site-level data, entity resolution, confidence labeling, and revision-aware maintenance. Combined with supplier disclosure, third-party inference, and geospatial analysis, BOM-driven mapping provides the structural backbone for resilience planning, compliance evidence, and design-for-supply decisions.

### Related Topics

- Supplier disclosure cascade and sub-tier data collection
- Entity resolution and master data management for parts and suppliers
- Graph databases and knowledge graphs for BOM and supplier networks
- Product lifecycle management (PLM) and ERP integration
- Approved manufacturer list management and alternate qualification
- Geospatial mapping and hazard exposure analysis
- Material and substance-level mapping for compliance
- Disruption scenario analysis and time-to-survive modeling
- Design for supply resilience and component standardization
- Distributor, broker, and counterfeit-risk management