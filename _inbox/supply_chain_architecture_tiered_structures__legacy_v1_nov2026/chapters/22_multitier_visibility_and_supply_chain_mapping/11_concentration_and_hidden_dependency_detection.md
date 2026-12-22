## Concentration and Hidden Dependency Detection


### Scope and Definitions

**Multitier visibility** is the ability of a focal firm to identify suppliers beyond its direct (Tier 1) suppliers, down to Tier 2, Tier 3, and raw-material origin. **Supply chain mapping** records those entities, the products and volumes flowing between them, and their attributes (ownership, location, process, capacity).

**Concentration** means a large share of a critical input, capability, or flow depends on a small number of entities, locations, processes, or infrastructure points. A **hidden dependency** is a concentration or single-point dependency that is not visible in the firm's own records. It is invisible because it sits at a deeper tier, behind a different legal name, inside a shared location or utility, or in a category (software, tooling, knowledge) that sourcing systems do not track.

Concentration is not inherently bad. Specialisation brings quality, scale economies, and learning effects. The risk lies in concentration the firm does not know about, cannot price, and cannot mitigate. Detection is the discipline of converting unknown concentration into measured, weighted, and monitored exposure.

---

### Why Concentration Hides in Multitier Networks

Five structural mechanisms cause hidden concentration:

1. **Fan-in at lower tiers.** A firm sees many Tier 1 suppliers. Those suppliers independently buy from the same small set of Tier 2 or Tier 3 sources, so the network narrows as it goes deeper. Tier 1 looks diversified while Tier 3 does not.
2. **Name-level versus entity-level views.** The same legal entity or corporate group appears under different names, brands, subsidiaries, or trading arms. Counting names overstates diversity.
3. **Shared environment.** Independent firms can sit in the same flood plain, port, grid, or industrial cluster, so one event hits them simultaneously (a **common-cause** dependency).
4. **Spend-based visibility.** Procurement systems rank suppliers by spend. A low-spend, single-source part can halt a whole product line, yet it receives little scrutiny.
5. **Incomplete data.** Sub-tier information is often missing, stale, or withheld. Metrics computed only on the known portion systematically understate concentration.

---

### Dimensions of Concentration

Concentration should be measured along several dimensions, because each one fails differently.

| Dimension | What is concentrated | Example hidden pattern |
| --- | --- | --- |
| Supplier (legal entity) | Share of volume per entity | One entity trades under several names |
| Corporate parent | Share per ultimate owner | Subsidiaries "competing" for the same buyer share a parent |
| Geography | Country, region, or hazard zone | Different suppliers in one earthquake or flood zone |
| Site | A single plant or facility | Multiple product lines produced at one site |
| Process or technology step | A scarce manufacturing step | Only a few facilities can perform a specific process |
| Material or commodity | Origin or processing capacity | Refining or purification concentrated in few locations |
| Logistics | Port, canal, carrier, or lane | All alternates route through one chokepoint |
| Infrastructure and utilities | Power, water, gas, telecom | Several plants on one grid or water source |
| Software and digital | ERP, EDI, cloud, or control software vendors | A shared provider across many suppliers |
| Tooling and IP | Molds, dies, masks, licences | Customer-owned or licensor-held tooling is a single copy |
| Labour and knowledge | Skilled workforce or key individuals | One qualified team or one engineer holds process know-how |
| Financial | Shared lenders, insurers, or parent | One credit event affects many suppliers |
| Regulatory and sanctions | A single jurisdiction's rules | Export controls or sanctions affect an entire sub-tier |
| Capacity allocation | Shared capacity with competitors | A supplier rations output among customers during shortages |

---

### Hidden Dependency Patterns

#### False Redundancy

Two suppliers qualified as alternates are not true alternates if they share an upstream dependency. The test is **independence across dimensions**: ownership, geography, hazard zone, upstream sources, process, logistics node, power grid, and software. Redundancy at Tier 1 that collapses at Tier 2 is false redundancy.

#### Nth-Party Dependency

The firm depends on a supplier's supplier's supplier. Typical forms include a Tier 3 chemical, a Tier 2 foundry or fabricator, or a raw-material processor.

#### Ownership Consolidation

Mergers, acquisitions, and minority stakes can silently merge two independent suppliers into one risk. Roll-ups must use the ultimate parent, with ownership thresholds defined in advance (for example, control versus minority holding).

#### Distributor and Trader Opacity

Brokers, distributors, and traders mix material from many origins and hide the source. The concentration may sit in the unseen upstream of the trader.

#### Common-Cause Exposure

Independent entities in the same location share hazard exposure. Examples include a flood-prone river basin, a seismic zone, a single regional grid, or a port that all alternates use.

#### Shared Tooling, Licences, and Knowledge

A single mold, mask set, qualified process recipe, or software licence can be the real constraint even when several plants exist. Knowledge concentration (one team or one individual) is the least visible form.

#### Digital and Fourth-Party Dependency

Many suppliers using the same cloud platform, ERP, or industrial control software creates a correlated failure path that does not appear in any BOM. Cyber events can propagate across the shared provider.

---

### Illustrative Historical Cases

These are widely reported public examples. Figures and details vary by source and should be treated as approximate.

- **1997, Toyota and a brake-component supplier fire:** A fire at a supplier of a single critical brake-related part halted Toyota production. The firm had effectively single-sourced a low-value part.
- **2000, Philips Albuquerque plant fire:** A fire at a semiconductor plant disrupted a shared chip supply for two competing handset makers. One reportedly reacted faster and secured alternative capacity, which illustrates the value of early detection and response.
- **2011, Tōhoku earthquake and tsunami:** Automotive and electronics makers discovered dependencies on specialty chemicals and microcontrollers made at a few affected sites. Toyota subsequently built a deeper supply-chain database, often referred to as RESCUE, to understand parts and sites at risk.
- **2011, Thailand floods:** Industrial estates in one flood zone hosted many electronics and hard-disk-drive facilities, an example of common-cause geographic concentration.
- **2021, automotive microcontroller shortage:** A fire at a single microcontroller plant, plus capacity constraints at foundries, exposed concentration in automotive chips. Many automakers reportedly lacked visibility into which chips they used and where those chips were made.
- **2024, hospital IV fluid shortage:** Storm damage at one manufacturing plant disrupted a large share of a national supply of a basic medical product, illustrating site-level concentration in a low-margin commodity.

The common lesson is that **a small, low-cost, single-source item at a deep tier often matters more than a large, visible supplier**.

---

### Concentration Metrics

Let $s_i$ be the share of supply provided by entity $i$, with $\sum_i s_i = 1$.

#### Concentration Ratio

$$CR_k = \sum_{i=1}^{k} s_{(i)}$$

where $s_{(1)} \ge s_{(2)} \ge \dots$ are shares sorted in descending order. $CR_1$ is the largest single entity's share.

#### Herfindahl-Hirschman Index

$$HHI = 10{,}000 \sum_i s_i^2$$

On this scale, $HHI$ ranges from near 0 (many equal-sized sources) to 10,000 (a single source).

Merger-control practice uses HHI bands (the U.S. 2023 Merger Guidelines treat markets above 1,800 as highly concentrated; earlier guidance used 2,500). Those bands were designed for market competition, not supplier risk, so using them as supply-risk cut-offs is a heuristic [Inference].

#### Effective Number of Suppliers

$$N_{eff} = \frac{1}{\sum_i s_i^2} = \frac{10{,}000}{HHI}$$

$N_{eff}$ is the number of equal-sized suppliers that would give the same HHI. Four suppliers with shares 0.4, 0.3, 0.2, and 0.1 give $N_{eff} \approx 3.33$, which is less than the nominal four.

#### Entropy-Based Diversity

$$H = -\sum_i s_i \ln s_i, \qquad D_1 = e^{H}$$

$D_1$ is less sensitive to the largest entity than $N_{eff}$ and gives more weight to the long tail. Reporting both is useful because they respond differently to a dominant source.

#### Normalised HHI

$$HHI^{*} = \frac{\sum_i s_i^2 - 1/n}{1 - 1/n}$$

Here $n$ is the number of entities. This rescales to a 0 to 1 range so that concentration can be compared across categories with different numbers of suppliers.

---

### Handling Unknown Data

If the share of supply attributable to unidentified sources is $u$ (with known shares summing to $1 - u$), computing HHI on the known part alone gives a misleadingly low value. Bound the result instead:

$$HHI_{\min} \approx \sum_{i \in \text{known}} s_i^2 \qquad \text{(unknown spread across many tiny sources)}$$



$$HHI_{\max} = (s_{(1)} + u)^2 + \sum_{i \ne (1)} s_i^2 \qquad \text{(unknown all attached to the largest known entity)}$$

Example: known shares of 0.5 and 0.2 with $u = 0.3$ give $HHI_{\min} \approx 2{,}900$ and $HHI_{\max} = 0.8^2 + 0.2^2 = 0.68$, or 6,800. The wide gap is itself the finding: visibility is too low to conclude the position is safe.

**Practice:** always report the "unknown" bucket explicitly, and track visibility coverage per tier as a first-class metric.

---

### Look-Through Exposure Propagation

**Look-through** converts direct sourcing shares into the share of a product's supply attributable to each upstream entity at each tier.

Let $S$ be a share matrix where $S_{ij}$ is the fraction of buyer $i$'s input sourced from supplier $j$. Let $e_0$ be a row vector that selects the product. The look-through exposure at tier $k$ is:

$$e^{(k)} = e_0 S^{k}$$

The $j$-th entry of $e^{(k)}$ is the share of the product's supply that traces to entity $j$ at tier $k$. Each entry equals the sum over all paths of the product of edge shares along the path. For a network that is strictly layered (every entity sits at a single tier depth), each $e^{(k)}$ is itself a distribution summing to 1. For networks with entities at mixed depths, shares must be tracked per path length and not summed naively across tiers. This is related to the Leontief inverse $(I - S)^{-1}$ used in input-output analysis, which accumulates all indirect requirements.

The result is a tier-by-tier distribution to which the metrics above can be applied. Concentration at Tier $k$ can be much higher than at Tier 1.

---

### Graph-Based Detection Techniques

Represent the network as a directed graph $G = (V, E)$ with edges from supplier to buyer, with optional weights (share, volume, capacity) and edge confidence $c_{ij} \in [0,1]$.

#### Convergence (Fan-In) Analysis

For each node, count how many distinct Tier 1 suppliers (or product lines) have paths through it. A node reached by most Tier 1 suppliers is a **convergence point**. High convergence with low visible redundancy is a primary hidden-dependency signal.

#### Single Points of Failure and Dominators

A node $v$ is a **single point of failure** if every path from the raw-material sources to the product passes through $v$. In graph terms, it is a vertex cut of size 1. By Menger's theorem, the maximum number of vertex-disjoint source-to-product paths equals the minimum vertex cut, so a maximum of one disjoint path signals a single point of failure. Dominator-tree algorithms (such as Lengauer-Tarjan) compute this efficiently on directed graphs.

#### Articulation Points

In the undirected form of the graph, articulation points are nodes whose removal disconnects the graph. They are a quick screen but ignore edge direction and quantities.

#### Overlap of Upstream Sets

For two nominal alternates $A$ and $B$ with upstream entity sets $U_A$ and $U_B$:

$$J(A,B) = \frac{|U_A \cap U_B|}{|U_A \cup U_B|}$$

$J$ near 0 indicates independent alternates, and $J$ near 1 indicates near-complete overlap (false redundancy).

#### Centrality Measures

Betweenness centrality identifies nodes lying on many shortest paths. A reversed PageRank-style score, which propagates importance from the product back upstream, highlights nodes with broad downstream reach. These scores rank candidates for review but do not replace share-based and capacity-based analysis.

#### Community and Cluster Detection

Community detection groups nodes with dense interconnection. Combined with a spatial index (for example, grouping facilities into hexagonal grid cells or clustering by distance), it reveals clusters that share a hazard zone, utility, or logistics node.

#### Co-Failure Analysis

Historical performance data (late deliveries, quality escapes, shutdowns) can reveal hidden links. Suppliers that fail together repeatedly likely share an unseen dependency. This is empirical evidence of correlation, though it does not identify the cause [Inference].

---

### Entity Resolution and Roll-Ups

Roll-ups are meaningful only if entities are correctly resolved. The usual pipeline is:

1. **Normalise** names, addresses, and identifiers (for example, strip legal suffixes, standardise address formats).
2. **Match** records using deterministic keys (legal entity identifiers, registration numbers, tax IDs, DUNS-type identifiers) first, then fuzzy matching on names, addresses, phone numbers, and domains, with human review of uncertain matches.
3. **Create a golden record** per legal entity, plus separate records for **sites** (facilities) because risk attaches to sites.
4. **Link ownership** to ultimate parents using registry and corporate-structure data, with a documented rule for ownership thresholds.
5. **Geocode** sites and attach hazard, utility, and logistics attributes.
6. **Roll up** shares by legal entity, parent, site, region, hazard zone, process, and logistics node, then recompute concentration on each view.

Match errors cut both ways. False negatives (missed matches) understate concentration, while false positives (over-merging) overstate it. Record match confidence and propagate it into the exposure estimate.

---

### Data Sources and Evidence Hierarchy

No single source is complete, so combine them and track confidence.

| Source | What it provides | Typical limitation |
| --- | --- | --- |
| Bill of materials and engineering specs | Part and material dependencies | Rarely names sub-tier suppliers |
| Purchase orders, invoices, ERP spend cube | Tier 1 identity, volumes, spend | Spend does not equal criticality |
| Supplier declarations and surveys | Sub-tier names, sites, capacity | Self-reported, partial, possible staleness |
| Customs and bill-of-lading data | Observed trade flows, ports, origins | Coverage varies by country; names may be inconsistent |
| Corporate registries and ownership databases | Legal entities, parents | Lags in reflecting changes; opaque ownership structures |
| Geospatial and hazard data | Site coordinates, flood, seismic, storm exposure | Accuracy depends on geocoding quality |
| Certification and audit registries | Site-level facts | Only covers certified sites |
| Financial filings and news | Capacity, outages, ownership changes | Unstructured; needs NLP and review |
| Industry and trade association data | Capacity and market structure | Aggregated, not company-specific |

A practical **evidence grading** scheme assigns each edge a confidence label (for example: confirmed by supplier, observed in trade data, inferred from industry structure, assumed). Confidence should feed a sensitivity analysis rather than be discarded. Inferred edges can be valuable for screening but should be flagged as such.

---

### Criticality Weighting and Time Metrics

Share alone is not exposure. A node with a small share but no substitute can matter more than a large node with easy alternatives. Weight concentration by:

- **Revenue or output at risk** if the node is lost.
- **Substitutability**: availability of qualified alternates, and the lead time and cost to qualify them.
- **Time-to-recover (TTR):** how long the node takes to resume supply.
- **Time-to-survive (TTS):** how long the firm can operate before the shortage causes loss (inventory cover, alternative stock, production rescheduling).

A simplified screening score for node $j$ is:

$$E_j = \ell_j \cdot r \cdot \max\left(0,\; \text{TTR}_j - \text{TTS}_j\right)$$

where $\ell_j$ is the fraction of product output lost if $j$ fails (its look-through share, absent substitution) and $r$ is revenue per day of that product line. This is a first-order screening model [Inference]. It ignores partial recovery, demand effects, and correlated failures. The idea of comparing recovery time against survival time is drawn from published supply-chain risk-exposure methods.

For correlated events, evaluate scenarios and not only individual nodes. A scenario fails the set of nodes sharing a region, hazard zone, owner, or logistics node simultaneously:

$$\ell_{\text{scenario}} = \sum_{j \in \text{affected set}} \ell_j \;\; (\text{with overlaps counted once})$$



---

### Detection Workflow

```mermaid
flowchart TD
    A["Select critical products and services"] --> B["Explode BOM and service dependencies"]
    B --> C["Collect supplier, trade, ownership, and location data"]
    C --> D["Resolve entities: legal entity, parent, site"]
    D --> E["Build multitier graph with edge confidence"]
    E --> F["Compute look-through shares per tier"]
    F --> G["Roll up by parent, geography, hazard zone, process, logistics node"]
    G --> H["Run graph tests: convergence, dominators, upstream overlap"]
    H --> I["Weight by criticality: revenue at risk, TTS versus TTR"]
    I --> J{"Exposure above threshold?"}
    J -- Yes --> K["Validate with suppliers and select mitigation"]
    J -- No --> L["Monitor and refresh"]
    K --> M["Update graph and re-test"]
    M --> L
    L --> C
```

---

### Visual Summary

The chart below shows the result of the worked example in the next section. Concentration rises when the view moves from visible Tier 1 to look-through Tier 2, and rises again when entities are rolled up by owner or by region.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="760" height="350" role="img">
<title>HHI by View: Tier 1 versus Look-Through and Roll-Ups (svg_diagram)</title>
<rect x="0" y="0" width="760" height="350" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">HHI by View: Tier 1 versus Look-Through and Roll-Ups (svg_diagram)</text>
<line x1="40" y1="280" x2="720" y2="280" stroke="#555555" stroke-width="1" />
<line x1="40" y1="80" x2="40" y2="280" stroke="#555555" stroke-width="1" />
<text x="34" y="284" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">0</text>
<text x="34" y="84" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">10,000</text>
<line x1="40" y1="230" x2="720" y2="230" stroke="#c5221f" stroke-width="1" stroke-dasharray="5,4" />
<text x="716" y="224" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#8a1c1a">2,500 (market-concentration heuristic)</text>
<rect x="70" y="220" width="100" height="60" fill="#8ab4f8" stroke="#1a73e8" stroke-width="1.5" />
<text x="120" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">3,000</text>
<text x="120" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier 1</text>
<text x="120" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(visible)</text>
<rect x="200" y="160" width="100" height="120" fill="#8ab4f8" stroke="#1a73e8" stroke-width="1.5" />
<text x="250" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">5,992</text>
<text x="250" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier 2</text>
<text x="250" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(look-through)</text>
<rect x="330" y="181" width="100" height="99" fill="#8ab4f8" stroke="#1a73e8" stroke-width="1.5" />
<text x="380" y="173" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">4,934</text>
<text x="380" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier 3</text>
<text x="380" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(look-through)</text>
<rect x="460" y="155" width="100" height="125" fill="#fbbc04" stroke="#b06000" stroke-width="1.5" />
<text x="510" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">6,230</text>
<text x="510" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier 3</text>
<text x="510" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(rolled up by owner)</text>
<rect x="590" y="148" width="100" height="132" fill="#fbbc04" stroke="#b06000" stroke-width="1.5" />
<text x="640" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">6,600</text>
<text x="640" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier 2</text>
<text x="640" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(rolled up by region)</text>
<text x="380" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Blue: tier views by entity. Orange: roll-ups by corporate parent or region.</text>
</svg>

---

### Example

**Example**

A product $P$ is sourced from four Tier 1 suppliers (A, B, C, D). They buy from four Tier 2 fabricators (F1 to F4), which buy from three Tier 3 material sources (S1 to S3). Sourcing shares are as follows:

| Buyer | Sources (share of buyer's input) |
| --- | --- |
| P | A 0.40, B 0.30, C 0.20, D 0.10 |
| A | F1 0.9, F2 0.1 |
| B | F1 1.0 |
| C | F1 0.5, F3 0.5 |
| D | F4 1.0 |
| F1 | S1 0.8, S2 0.2 |
| F2 | S1 1.0 |
| F3 | S2 1.0 |
| F4 | S3 1.0 |

Entity resolution shows that S1 and S3 share a corporate parent ("ParentX"). Geocoding places F1 and F2 in the same hazard region (R1), F3 in R2, and F4 in R3.

The Python code computes look-through shares, HHI, effective supplier counts, roll-ups, convergence, and upstream overlap using only the standard library.

```python
from collections import defaultdict

SUPPLY = {
    "P":  {"A": 0.40, "B": 0.30, "C": 0.20, "D": 0.10},
    "A":  {"F1": 0.9, "F2": 0.1},
    "B":  {"F1": 1.0},
    "C":  {"F1": 0.5, "F3": 0.5},
    "D":  {"F4": 1.0},
    "F1": {"S1": 0.8, "S2": 0.2},
    "F2": {"S1": 1.0},
    "F3": {"S2": 1.0},
    "F4": {"S3": 1.0},
}
OWNER  = {"S1": "ParentX", "S3": "ParentX"}
REGION = {"F1": "R1", "F2": "R1", "F3": "R2", "F4": "R3"}

def look_through(supply, root):
    levels, frontier = [], {root: 1.0}
    while frontier:
        nxt = defaultdict(float)
        for node, weight in frontier.items():
            for sup, share in supply.get(node, {}).items():
                nxt[sup] += weight * share
        if nxt:
            levels.append(dict(nxt))
        frontier = nxt
    return levels

def hhi(shares):
    return 10_000 * sum(s * s for s in shares.values())

def rollup(shares, mapping):
    out = defaultdict(float)
    for k, v in shares.items():
        out[mapping.get(k, k)] += v
    return dict(out)

def upstream(supply, node):
    seen, stack = set(), [node]
    while stack:
        n = stack.pop()
        for s in supply.get(n, {}):
            if s not in seen:
                seen.add(s)
                stack.append(s)
    return seen

def jaccard(a, b):
    return len(a & b) / len(a | b)

t1, t2, t3 = look_through(SUPPLY, "P")
for name, lvl in (("Tier 1", t1), ("Tier 2", t2), ("Tier 3", t3)):
    print(name, {k: round(v, 3) for k, v in sorted(lvl.items())},
          "HHI =", round(hhi(lvl)), " N_eff =", round(10_000 / hhi(lvl), 2))

t3_parent = rollup(t3, OWNER)
print("Tier 3 by parent", {k: round(v, 3) for k, v in sorted(t3_parent.items())},
      "HHI =", round(hhi(t3_parent)))
t2_region = rollup(t2, REGION)
print("Tier 2 by region", {k: round(v, 3) for k, v in sorted(t2_region.items())},
      "HHI =", round(hhi(t2_region)))

print("Convergence (Tier-1 suppliers whose upstream includes node):")
tier1 = list(SUPPLY["P"])
for n in sorted(set(t2) | set(t3)):
    k = sum(1 for s in tier1 if n in upstream(SUPPLY, s))
    print(" ", n, f"{k}/{len(tier1)}")

ua, ub, ud = upstream(SUPPLY, "A"), upstream(SUPPLY, "B"), upstream(SUPPLY, "D")
print("Upstream A:", sorted(ua), " Upstream B:", sorted(ub))
print("Jaccard(A,B) =", round(jaccard(ua, ub), 2))
print("Jaccard(A,D) =", round(jaccard(ua, ud), 2))
```

**Output**

```text
Tier 1 {'A': 0.4, 'B': 0.3, 'C': 0.2, 'D': 0.1} HHI = 3000  N_eff = 3.33
Tier 2 {'F1': 0.76, 'F2': 0.04, 'F3': 0.1, 'F4': 0.1} HHI = 5992  N_eff = 1.67
Tier 3 {'S1': 0.648, 'S2': 0.252, 'S3': 0.1} HHI = 4934  N_eff = 2.03
Tier 3 by parent {'ParentX': 0.748, 'S2': 0.252} HHI = 6230
Tier 2 by region {'R1': 0.8, 'R2': 0.1, 'R3': 0.1} HHI = 6600
Convergence (Tier-1 suppliers whose upstream includes node):
  F1 3/4
  F2 1/4
  F3 1/4
  F4 1/4
  S1 3/4
  S2 3/4
  S3 1/4
Upstream A: ['F1', 'F2', 'S1', 'S2']  Upstream B: ['F1', 'S1', 'S2']
Jaccard(A,B) = 0.75
Jaccard(A,D) = 0.0
```

#### Interpreting the Result

- **Tier 1 looks moderately diversified** (HHI 3,000, about 3.3 effective suppliers). **Tier 2 is highly concentrated**: F1 carries 76% of look-through supply, and the effective supplier count falls to about 1.7.
- **Ownership roll-up raises Tier 3 concentration** from 4,934 to 6,230, because S1 and S3 are controlled by one parent that represents 74.8% of look-through supply.
- **Region roll-up reveals common-cause exposure**: 80% of Tier 2 supply sits in region R1, even though F1 and F2 are separate entities.
- **Convergence confirms F1, S1, and S2 as shared upstream nodes** reached by three of four Tier 1 suppliers.
- **A and B look like alternates but are not independent**: their upstream sets overlap with Jaccard 0.75. D is fully independent of A in this model (Jaccard 0.0), so D is the only genuinely diverse alternate despite having the smallest share.

Actions that follow from this result include qualifying a second source for F1's function in a different region, verifying the S1 and S3 ownership link, building buffer stock for materials from S1 and S2, and increasing D's share only after checking its capacity.

All shares here are illustrative. Real networks have edges at mixed depths, shares that change over time, and uncertain data, so results should be treated as screening output.

---

### Stress Testing and Scenario Analysis

Static metrics show where concentration exists. Scenarios estimate consequences.

1. **Node removal:** remove one entity and compute the share of output lost, with and without re-sourcing to qualified alternates.
2. **Group removal:** remove all nodes sharing a region, hazard zone, owner, logistics node, or software provider.
3. **Capacity-constrained rerouting:** reassign lost volume to remaining suppliers only up to their spare capacity and qualification status.
4. **Time-phased simulation:** model inventory depletion over time against TTR, to find when and where shortages occur.
5. **Probabilistic scenarios:** assign event probabilities and sample, for example with Monte Carlo simulation, to estimate expected loss and tail loss. The output depends on assumed probabilities, which are often poorly known [Inference].
6. **Sensitivity to edge confidence:** re-run with uncertain edges removed or weighted, and identify conclusions that depend on low-confidence data.

Scenario results usually change the priority ranking relative to static metrics. For example, a diversified-looking set of suppliers in one flood zone can rank above a single-source supplier in a low-hazard location.

---

### Mitigation and Response

Detection is useful only if it leads to decisions. Common responses, by situation:

| Finding | Response options |
| --- | --- |
| Single source at a deep tier | Qualify an alternate; hold safety stock sized to TTR; negotiate capacity reservation |
| False redundancy (high upstream overlap) | Qualify an alternate with independent upstream; require sub-tier source declarations |
| Geographic common cause | Diversify across hazard zones; regional buffer inventory; business-continuity plans with suppliers |
| Parent-level concentration | Treat owned entities as one source in sourcing strategy; monitor ownership changes |
| Process-level scarcity | Early engagement with scarce-process providers; design for substitution; long-term agreements |
| Logistics chokepoint | Alternate routing and carriers; stock positioning |
| Shared digital provider | Contract for resilience and recovery objectives; offline fallback procedures |
| Tooling and IP concentration | Duplicate critical tooling; escrow arrangements; document process knowledge |
| Data gaps | Targeted supplier outreach; third-party verification; imputed edges flagged as such |

Trade-offs to weigh explicitly:

- **Cost of diversification:** splitting volume can reduce scale benefits, raise unit costs, and increase qualification effort.
- **Inventory cost versus exposure:** buffers protect against short disruptions but not long ones.
- **Probability matters:** a concentrated node with a low disruption probability can be a smaller risk than diversified nodes in a hazard-prone zone.
- **Partial visibility:** mitigation spending should favour actions that are robust to the uncertainty in the map.

---

### Monitoring and Governance

- **Refresh cadence:** update maps on a defined schedule and on trigger events (supplier change, acquisition, new site, major incident, product redesign).
- **Thresholds and alerts:** define review triggers for look-through share, $N_{eff}$, convergence count, upstream overlap, and visibility coverage, tuned by category criticality.
- **Ownership of the data:** assign a responsible owner for each category and a clear escalation path.
- **Link to design and sourcing decisions:** include concentration checks at new product introduction and supplier selection, when changes are cheapest.
- **Track coverage:** report the share of spend and of critical parts mapped to each tier, with confidence grades.
- **Learn from incidents:** after each disruption, compare what the map predicted with what happened, and correct the map.
- **Document assumptions:** record ownership thresholds, imputation rules, and edge-confidence definitions so that results can be reproduced and audited.

---

### Common Pitfalls

- **Measuring only spend.** Low-spend, single-source parts can stop production, so weight by criticality and substitutability.
- **Stopping at Tier 1.** Tier 1 diversity can mask Tier 2 and Tier 3 concentration.
- **Counting names, not entities.** Unresolved aliases and unrolled parents understate concentration.
- **Ignoring the unknown bucket.** Metrics on partial data are biased low, so report bounds and coverage.
- **Equating qualified alternates with redundancy.** Alternates must be independent across ownership, geography, upstream inputs, and shared infrastructure.
- **Overlooking digital and knowledge dependencies.** Software, tooling, and people rarely appear in sourcing data.
- **Treating the map as static.** Ownership, capacity, and sourcing change, so a stale map gives false comfort.
- **False precision.** Look-through shares inherit the uncertainty of every edge. Use ranges and sensitivity analysis rather than single-point numbers.
- **Using market-concentration thresholds as risk cut-offs without calibration.** They are reference points, not validated supply-risk limits [Inference].
- **Mistaking correlation for cause.** Co-failure patterns suggest hidden links but need investigation to confirm them.

---

### Key Points

- Concentration must be measured at every tier and along multiple dimensions: entity, parent, site, geography, process, material, logistics, infrastructure, software, tooling, and knowledge.
- Look-through propagation converts direct sourcing shares into upstream exposure and typically shows higher concentration at deeper tiers than at Tier 1.
- Core metrics are $CR_k$, $HHI$, $N_{eff} = 1/\sum s_i^2$, and entropy-based diversity. Each should be reported on resolved entities and on rolled-up views.
- Graph analysis finds structural hidden dependencies: convergence points, single points of failure (dominators and vertex cuts), and overlap between supposed alternates.
- Entity resolution and ownership roll-ups determine whether the numbers are right, and match confidence should be carried through the analysis.
- Unknown share must be shown explicitly, with lower and upper bounds on concentration, and coverage should be tracked as a metric.
- Weight exposure by criticality, using output at risk, substitutability, and the comparison of time-to-recover with time-to-survive.
- Scenario and stress testing, including group failures, usually reorders the priorities that static metrics suggest.
- Results are screening outputs. They depend on data quality and assumptions, and real-world behaviour may vary.

**Conclusion**

Hidden dependencies cause the surprises in supply disruptions: a deep-tier single source, a shared owner, a shared hazard zone, or a shared tool. Detecting them requires three things working together: a multitier graph with confidence-graded edges, resolved entities rolled up along the dimensions where failures correlate, and criticality weighting that ties concentration to business impact. The worked example shows the typical pattern, in which a diversified-looking Tier 1 conceals a concentrated Tier 2 and a single corporate owner at Tier 3. Treating concentration as something to be measured, bounded, stress-tested, and monitored turns it from a source of surprise into a managed exposure.

**Related Topics**

- Multitier supplier discovery and Tier-N mapping methods
- Entity resolution and corporate ownership graphs for supplier data
- Bill of materials explosion and part-level criticality analysis
- Geospatial hazard overlays and site-level risk scoring
- Supply chain stress testing and Monte Carlo disruption simulation
- Time-to-survive and time-to-recover analysis for risk exposure
- Dual and multi-sourcing strategy and supplier qualification lead times
- Chokepoint analysis for ports, canals, and logistics networks
- Digital and fourth-party dependency risk in supplier ecosystems
- Supply chain knowledge graphs and continuous monitoring platforms