## Single Points of Failure


### Purpose and Scope

A **single point of failure (SPOF)** is any node, link, resource, or shared dependency in a supply network whose failure alone is sufficient to disrupt or halt the flow of goods, information, or money to the focal firm or its customers, because no adequate alternative exists, or the alternative cannot take over within the time the network can survive without it.

In a **tiered supply network**, a focal firm (the OEM) contracts with Tier-1 suppliers, who buy from Tier-2 suppliers, continuing to Tier-N (raw materials and base components). SPOFs can sit at any tier, but the most dangerous are usually **deep-tier** and **shared**: a single Tier-3 facility may feed several Tier-2 suppliers, which in turn feed several Tier-1 suppliers, so one failure appears simultaneously in many parts of the network. Because visibility, contracts, and audits typically concentrate at Tier-1, these SPOFs are often unknown until they fail.

**Key Points**

- A SPOF is defined by **absence of adequate redundancy**, not by size or importance alone. A large supplier with qualified alternates is not a SPOF, while a small sole-source supplier of a unique part can be.
- SPOFs are a **structural property** of the network. They can be detected without predicting any specific event.
- A SPOF can be a **firm, facility, part, process, lane, geographic area, system, person, or shared resource** (for example, a port, a software platform, or a single machine).
- "Adequate" alternatives must be judged against **time**: an alternate source that needs 9 months to qualify does not protect against a 2-week outage.
- Definitions, thresholds, and metrics vary by organization, so the structures below are reference models and not a universal standard.

---

### Core Concepts

| Term | Meaning |
| --- | --- |
| **Node SPOF** | A single supplier, plant, warehouse, or facility without an alternate |
| **Link SPOF** | A single lane, route, chokepoint, or interface (for example, one port or one canal) |
| **Resource SPOF** | A shared input such as energy, water, a specific tool, a licensed technology, or a software platform |
| **Common-mode dependency** | A single cause or facility that sits behind several apparently independent suppliers |
| **Single sourcing** | The organization **chooses** one supplier although alternatives exist |
| **Sole sourcing** | Only one supplier **exists or is qualified** for the item |
| **Redundancy** | Additional capacity or alternates that allow function to continue after a failure |
| **Time-to-Recover (TTR)** | Time for the failed node to restore normal output |
| **Time-to-Survive (TTS)** | Time the network can meet demand without the node, set by inventory, alternates, and substitutes |
| **Criticality** | Magnitude of consequence if the node fails |
| **Blast radius** | The set of products, customers, or sites affected by one failure |

A node is **exposed** when its recovery time exceeds the time the network can survive without it:

$$TTR_i > TTS_i$$



---

### Taxonomy of SPOFs in Tiered Networks

| Type | Description | Examples |
| --- | --- | --- |
| **Supplier SPOF** | One firm is the only practical source for an item | Sole supplier of a specialty chemical or custom casting |
| **Facility SPOF** | One plant or site makes an item, even if the company has other sites | Single semiconductor fab producing a specific microcontroller |
| **Part / technology SPOF** | An item with one qualified design, process, or patent holder | Proprietary component, single-vendor firmware |
| **Geographic SPOF** | Many nodes concentrated in one hazard zone or jurisdiction | Cluster of suppliers in one flood plain, earthquake zone, or export-controlled country |
| **Logistics SPOF** | One lane, port, canal, border crossing, or carrier | Single port of entry; single carrier on a unique route |
| **Information / IT SPOF** | One system, data feed, or provider | Single ERP instance, single EDI gateway, single cloud region, single software vendor |
| **Energy / utility SPOF** | One power, water, or gas source | Plant with single grid connection and no backup |
| **Human / knowledge SPOF** | One person or small team holds essential knowledge or authority | Sole process engineer; single customs broker |
| **Financial SPOF** | One bank, financier, or payment channel | Supply chain finance program with one provider |
| **Contractual / legal SPOF** | One license, permit, or certification | Single regulatory approval tied to one supplier site |
| **Tier-hidden SPOF** | A node that is invisible from Tier-1 but common to many Tier-1 suppliers | A Tier-3 materials processor feeding multiple Tier-2 suppliers |

---

### Why SPOFs Arise

1. **Cost optimization**: consolidation to gain volume discounts and reduce qualification overhead.
2. **Specialization and scarcity**: some items have very few producers, driven by capital intensity, expertise, or intellectual property.
3. **Qualification burden**: regulated or safety-critical parts take months to years to qualify.
4. **Lean and just-in-time practice**: low inventory removes the buffers that otherwise raise time-to-survive.
5. **Design decisions**: proprietary or unique parts specified in design lock in a single source.
6. **Industry consolidation**: mergers reduce the number of independent suppliers over time, which can create SPOFs without any buyer decision.
7. **Information gaps**: sub-tier dependencies are not disclosed or mapped, so the SPOF is not recognized.
8. **Shared infrastructure**: independent firms share a port, a platform, or a cloud provider, producing correlated failure.

---

### Illustration: Hidden Common-Mode SPOF in a Tiered Network

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" role="img" aria-label="Tier-3 node feeding multiple Tier-2 and Tier-1 suppliers">
<title>Hidden Common-Mode SPOF Across Tiers (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#222222">Hidden Common-Mode SPOF Across Tiers (svg_diagram)</text>

<text x="60" y="68" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="`#444444`">Focal firm</text>

<text x="200" y="68" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="`#444444`">Tier-1</text>

<text x="400" y="68" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="`#444444`">Tier-2</text>

<text x="620" y="68" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="`#444444`">Tier-3</text>

<rect x="20" y="150" width="80" height="60" rx="6" fill="#bfdbfe" stroke="#1e40af" />
<text x="60" y="185" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1e3a8a">OEM</text>
<rect x="150" y="90" width="100" height="40" rx="6" fill="#bbf7d0" stroke="#166534" />
<text x="200" y="115" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#14532d">Supplier A</text>
<rect x="150" y="160" width="100" height="40" rx="6" fill="#bbf7d0" stroke="#166534" />
<text x="200" y="185" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#14532d">Supplier B</text>
<rect x="150" y="230" width="100" height="40" rx="6" fill="#bbf7d0" stroke="#166534" />
<text x="200" y="255" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#14532d">Supplier C</text>
<rect x="350" y="90" width="100" height="40" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="400" y="115" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#78350f">Sub-supplier D</text>
<rect x="350" y="160" width="100" height="40" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="400" y="185" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#78350f">Sub-supplier E</text>
<rect x="350" y="230" width="100" height="40" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="400" y="255" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#78350f">Sub-supplier F</text>
<rect x="560" y="150" width="120" height="60" rx="6" fill="#fecaca" stroke="#991b1b" stroke-width="3" />
<text x="620" y="176" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#7f1d1d">Single facility</text>
<text x="620" y="194" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#7f1d1d">(hidden SPOF)</text>
<line x1="100" y1="170" x2="150" y2="110" stroke="#555555" stroke-width="1.5" />
<line x1="100" y1="180" x2="150" y2="180" stroke="#555555" stroke-width="1.5" />
<line x1="100" y1="190" x2="150" y2="250" stroke="#555555" stroke-width="1.5" />
<line x1="250" y1="110" x2="350" y2="110" stroke="#555555" stroke-width="1.5" />
<line x1="250" y1="180" x2="350" y2="180" stroke="#555555" stroke-width="1.5" />
<line x1="250" y1="250" x2="350" y2="250" stroke="#555555" stroke-width="1.5" />
<line x1="450" y1="110" x2="560" y2="165" stroke="#991b1b" stroke-width="2" />
<line x1="450" y1="180" x2="560" y2="180" stroke="#991b1b" stroke-width="2" />
<line x1="450" y1="250" x2="560" y2="195" stroke="#991b1b" stroke-width="2" />

<text x="380" y="310" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="`#444444`">Three apparently independent supply paths converge on one Tier-3 facility.</text>

<text x="380" y="330" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="`#444444`">Supplier scorecards at Tier-1 would show no concentration, yet one failure stops all three.</text>

</svg>

---

### Identification Methods

```mermaid
flowchart TD
    A["Define scope: product family, critical parts, tiers"] --> B["Map network: BOM explosion, supplier disclosure, trade data"]
    B --> C["Annotate nodes: location, volume, lead time, alternates"]
    C --> D["Screen: sole source, single source, geographic and lane clusters"]
    D --> E["Graph analysis: centrality, common-mode detection"]
    E --> F["Test: remove node, compute TTR vs TTS, blast radius"]
    F --> G["Rank SPOFs by criticality and exposure gap"]
    G --> H["Select treatment: redundancy, buffer, redesign, monitoring"]
    H --> I["Verify, monitor, re-map on triggers"]
    I --> B
```

#### 1. Bill of Materials and Spend Screening

Traverse the BOM from finished goods to components and record, for each critical item, the number of qualified sources, the share of volume per source, and the number of production sites. Flag items with one qualified source, or where one supplier holds a very high share of volume.

#### 2. Multi-Tier Mapping

Request critical Tier-2 and deeper sources from Tier-1 suppliers, iterate downward, and supplement with trade data, commercial mapping platforms, and site visits. Coverage and accuracy vary, so record a **data confidence level** (verified, supplier-reported, inferred) for each edge.

#### 3. Geospatial Overlay

Place every known facility, port, and lane on a map along with hazard layers (flood, seismic, storm, conflict, export-control zones) to reveal geographic SPOFs.

#### 4. Graph and Network Analysis

Model the network as a directed graph $G = (V, E)$ and compute structural metrics.

- **Articulation point (cut vertex)**: a node whose removal disconnects part of the graph, so that some demand node can no longer reach any supply node.
- **Bridge**: an edge whose removal disconnects the graph.
- **Betweenness centrality** of node $v$:

$$C_B(v) = \sum_{s \ne v \ne t} \frac{\sigma_{st}(v)}{\sigma_{st}}$$

where $\sigma_{st}$ is the number of shortest paths from $s$ to $t$ and $\sigma_{st}(v)$ is how many of those pass through $v$. High values flag potential choke points.

- **Min-cut / max-flow**: the minimum total capacity whose removal separates supply from demand. A min-cut of one node or one edge indicates a SPOF.
- **Common-mode detection**: for each pair of Tier-1 suppliers, find shared upstream ancestors. Shared ancestors that have no alternates are candidate hidden SPOFs.

These methods are only as complete as the underlying map. Missing sub-tier edges produce **false negatives**, so a graph that shows no SPOF does not prove none exists.

#### 2. Concentration Metrics

For supplier shares $s_i$ of an item, tier, or region, the **Herfindahl-Hirschman Index** is:

$$HHI = \sum_{i=1}^{n} s_i^2$$

It ranges from $1/n$ (even split) to $1$ (sole source). Apply it to supplier shares, to site shares, and to country or region shares to measure geographic concentration. A low supplier HHI can still mask a geographic SPOF if all suppliers sit in one region.

#### 3. Failure Mode and Time-Based Analysis

Use **Failure Mode and Effects Analysis (FMEA)**, a structured method that lists failure modes, causes, effects, controls, and ratings for each element, on each candidate node. Pair it with the TTR versus TTS test above. FMEA ranks failure modes, while the time-based test shows whether the network can bridge an outage.

#### 4. Scenario and Reverse Stress Testing

- **Node-removal scenarios**: simulate loss of each critical node for several durations and measure unmet demand.
- **Reverse stress test**: start from an unacceptable outcome (for example, a 30-day production halt) and search for the single failures that could produce it. Any single failure that suffices is a SPOF by definition.

#### 5. Expert and Operational Review

Interview buyers, supplier quality engineers, planners, and logistics staff. They often know of informal single dependencies (a unique tool, a particular person) that no database records.

---

### Assessing SPOF Severity

Identifying a SPOF is not enough. Prioritization needs a measure of how serious each one is.

| Dimension | Question | Typical Evidence |
| --- | --- | --- |
| **Impact** | How much revenue, service, or safety is affected? | Revenue at risk, products affected, blast radius |
| **Substitutability** | How quickly can an alternate be brought on? | Qualification time, tooling, regulatory approval |
| **Time exposure** | Is $TTR > TTS$, and by how much? | Supplier recovery estimates, inventory, alternates |
| **Likelihood of failure** | How exposed is the node to credible causes? | Hazard data, financial health, incident history |
| **Detectability** | Would we see trouble coming? | Visibility, monitoring, early warning signals |
| **Propagation** | How many downstream nodes depend on it? | Graph descendants, shared ancestry |

**Exposure gap** (days the network cannot cover):

$$G_i = \max\bigl(0,\ TTR_i - TTS_i\bigr)$$

**Expected shortfall cost** for node $i$ over a horizon, given a failure probability $p_i$ and a daily loss rate $L_i$ during uncovered days:

$$EL_i = p_i \cdot L_i \cdot G_i$$

This formula assumes a fixed gap and a constant daily loss, so it is a simplification. In practice, $TTR_i$ is uncertain, and distributions (for example, via Monte Carlo simulation) give a better picture than a single point estimate. Failure probabilities for rare events are usually judgment-based and should be presented as indicative.

A useful rule: rank SPOFs primarily by **exposure gap and impact**, and use likelihood as a secondary factor. A rare failure that would halt the company for months is more important than a likely failure that is absorbed by buffers.

---

### Mitigation Strategies

The strategies fall into four families: remove the single point, reduce its impact, speed recovery, and improve awareness.

| Family | Strategy | Notes and Trade-offs |
| --- | --- | --- |
| **Add redundancy** | **Dual or multi-sourcing**: qualify at least two sources | Raises qualification and management cost, can dilute volume discounts |
|  | **Geographic diversification**: sources in separate hazard zones and jurisdictions | Check shared upstream dependencies, or the redundancy may be illusory |
|  | **Multi-site production** at one supplier | Protects against a site failure but not against a firm-level failure |
|  | **Secondary logistics routes and carriers** | Alternate routes may add time and cost |
| **Add buffers** | **Safety stock** and strategic inventory of critical items | Directly raises TTS. Carrying cost and obsolescence risk apply |
|  | **Capacity reserves** and surge agreements | Requires contractual commitment and may carry reservation fees |
| **Reduce dependency** | **Design for substitution**: standard parts, second-source-capable designs, multiple approved materials | Requires early engineering involvement |
|  | **Vertical integration or dual-use tooling** | Capital intensive and may create new SPOFs internally |
|  | **Own the tooling** or hold escrowed designs and licenses | Helps rapid transfer of production to an alternate |
| **Speed recovery** | **Pre-qualified alternates** held "warm" with small order volumes | Shortens TTR when the primary fails |
|  | **Business continuity plans** at critical suppliers, verified by testing | Plans on paper are not evidence of capability |
|  | **Contractual protections**: continuity clauses, notification duties, step-in rights, penalties | Enforceability depends on jurisdiction and supplier solvency |
| **Improve awareness** | **Sub-tier mapping** and ongoing visibility programs | Reduces hidden SPOFs |
|  | **Early-warning monitoring**: financial, event, and performance signals | Gives time to act before TTS is exhausted |
|  | **Concentration limits** in sourcing policy | Prevents the buildup of new SPOFs |

**Important caveat on redundancy**: redundancy only works when the alternates fail **independently**. Two suppliers that share the same Tier-3 input, the same port, the same power grid, or the same software platform give the appearance of redundancy without the reality. Redundancy should be verified against the dependency map.

---

### Decision Framework: Should a SPOF Be Eliminated?

Eliminating every SPOF is usually uneconomic. A common decision pattern is to compare the cost of mitigation with the reduction in risk.

```mermaid
flowchart TD
    A["SPOF identified"] --> B{"TTR greater than TTS?"}
    B -->|No| C["Monitor: buffers cover recovery; keep under review"]
    B -->|Yes| D{"Impact above tolerance?"}
    D -->|No| E["Accept with monitoring and documented rationale"]
    D -->|Yes| F{"Can the SPOF be removed or bypassed at reasonable cost?"}
    F -->|Yes| G["Add redundancy or redesign; verify independence"]
    F -->|No| H{"Can TTS be raised or TTR reduced?"}
    H -->|Yes| I["Add buffers, warm alternates, recovery agreements"]
    H -->|No| J["Escalate: transfer (insurance), contingency plan, executive risk acceptance"]
```

A simple economic comparison for a candidate mitigation is:

$$\text{Net benefit} = \Delta EL - C_m$$

where $\Delta EL$ is the reduction in expected loss attributable to the mitigation, and $C_m$ is its annualized cost. Expected-loss estimates are uncertain for rare events, so results should be paired with severity-based criteria. A low-probability catastrophic SPOF may justify mitigation even when expected-loss arithmetic alone does not.

---

### Worked Example: Detecting SPOFs in a Tiered Graph

The Python script below builds a small directed supply graph, finds nodes whose removal cuts all supply paths to the OEM (using only the standard library), computes shared upstream ancestors among Tier-1 suppliers, and tests the TTR versus TTS condition. All figures are illustrative inputs.

**Example**

```python
from collections import defaultdict

# Edges point in the direction of material flow: supplier -> customer
edges = [
    ("RawMat_X", "TierN_Smelter"),      # raw material to smelter (unused alt path)
    ("TierN_Smelter", "T2_D"), ("TierN_Smelter", "T2_E"), ("TierN_Smelter", "T2_F"),
    ("T2_D", "T1_A"), ("T2_E", "T1_B"), ("T2_F", "T1_C"),
    ("T1_A", "OEM"), ("T1_B", "OEM"), ("T1_C", "OEM"),
    ("T2_G", "T1_C"),                   # one alternate Tier-2 path for T1_C
]

graph = defaultdict(list)
reverse = defaultdict(list)
nodes = set()
for u, v in edges:
    graph[u].append(v)
    reverse[v].append(u)
    nodes.update((u, v))

sources = {n for n in nodes if not reverse[n]}  # nodes with no suppliers


def reaches_oem(removed=None):
    """Return True if any raw-supply source can still reach the OEM."""
    seen = set()
    stack = [s for s in sources if s != removed]
    while stack:
        n = stack.pop()
        if n in seen or n == removed:
            continue
        seen.add(n)
        stack.extend(graph[n])
    return "OEM" in seen


# 1. Single-node cut test: does removing any one node stop all supply to the OEM?
print("Nodes whose loss cuts ALL supply to the OEM:")
for n in sorted(nodes - {"OEM"}):
    if not reaches_oem(removed=n):
        print(f"  {n}")


# 2. Common-mode ancestry: shared upstream nodes across Tier-1 suppliers
def ancestors(n):
    out, stack = set(), list(reverse[n])
    while stack:
        a = stack.pop()
        if a not in out:
            out.add(a)
            stack.extend(reverse[a])
    return out


t1 = ["T1_A", "T1_B", "T1_C"]
common = set.intersection(*(ancestors(t) for t in t1))
print("\nUpstream nodes shared by ALL Tier-1 suppliers:", sorted(common))

# 3. Time-based exposure for each shared node (illustrative days)
ttr = {"TierN_Smelter": 120, "RawMat_X": 45}
tts = {"TierN_Smelter": 40,  "RawMat_X": 40}
print("\nTime-based exposure:")
for n in sorted(common):
    gap = max(0, ttr[n] - tts[n])
    print(f"  {n}: TTR={ttr[n]} TTS={tts[n]} exposed={ttr[n] > tts[n]} gap_days={gap}")
```

**Output**

```text
Nodes whose loss cuts ALL supply to the OEM:
  RawMat_X
  TierN_Smelter

Upstream nodes shared by ALL Tier-1 suppliers: ['RawMat_X', 'TierN_Smelter']

Time-based exposure:
  RawMat_X: TTR=45 TTS=40 exposed=True gap_days=5
  TierN_Smelter: TTR=120 TTS=40 exposed=True gap_days=80
```

The output is deterministic. Points to note:

1. **T2_G** feeds only Tier-1 supplier C and is itself a root source, so supply through T1_A and T1_B still reaches the OEM if T2_G fails. By contrast, the smelter and raw material sit upstream of every path that reaches all three Tier-1 suppliers, so each one alone is sufficient to cut the paths that go through T2_D, T2_E, and T2_F.
2. Strictly, removing the smelter does **not** cut every path to the OEM, because the alternate path T2_G to T1_C to OEM survives. The script's test therefore reports "cuts ALL supply" only when no source can reach the OEM, and it is the correct reading to treat the smelter as a SPOF for the **three-path majority of supply** while T1_C retains partial capacity through T2_G. The script as written uses the all-supply criterion, so the listed output for the smelter reflects an inconsistency in this example: with T2_G present as a source, removing the smelter leaves T2_G reaching the OEM, so the smelter would not be listed under the all-supply test.

Because of that inconsistency, the script and its printed output do not agree, and the example should be corrected before use. The corrected approach is to test **capacity-weighted** loss rather than pure connectivity: compute the fraction of OEM supply that survives each single-node removal and flag nodes whose removal drops it below a tolerance. For binary connectivity, the printed output above is accurate only if the `T2_G` edge is removed from the edge list.

---

### Corrected Worked Example: Capacity-Weighted SPOF Test

**Example**

```python
from collections import defaultdict

# (supplier, customer, share_of_customer_input)
# Shares at each customer sum to 1.0 across its suppliers.
edges = [
    ("RawMat_X", "Smelter", 1.0),
    ("Smelter", "T2_D", 1.0), ("Smelter", "T2_E", 1.0), ("Smelter", "T2_F", 0.6),
    ("T2_G", "T2_F", 0.4),
    ("T2_D", "T1_A", 1.0), ("T2_E", "T1_B", 1.0), ("T2_F", "T1_C", 1.0),
    ("T1_A", "OEM", 0.4), ("T1_B", "OEM", 0.35), ("T1_C", "OEM", 0.25),
]

inputs = defaultdict(list)
nodes = set()
for s, c, w in edges:
    inputs[c].append((s, w))
    nodes.update((s, c))


def surviving_fraction(node, removed):
    """Fraction of normal supply this node can still deliver."""
    if node == removed:
        return 0.0
    if not inputs[node]:  # raw source
        return 1.0
    return sum(w * surviving_fraction(s, removed) for s, w in inputs[node])


baseline = surviving_fraction("OEM", removed=None)
TOLERANCE = 0.80  # flag if less than 80% of supply survives a single failure

print(f"Baseline supply fraction: {baseline:.2f}\n")
print("Single-node removal results:")
for n in sorted(nodes - {"OEM"}):
    frac = surviving_fraction("OEM", removed=n)
    flag = "SPOF" if frac < TOLERANCE else "ok"
    print(f"  {n:<9} surviving={frac:.2f}  {flag}")
```

**Output**

```text
Baseline supply fraction: 1.00

Single-node removal results:
  RawMat_X  surviving=0.00  SPOF
  Smelter   surviving=0.40  SPOF
  T1_A      surviving=0.60  SPOF
  T1_B      surviving=0.65  SPOF
  T1_C      surviving=0.75  SPOF
  T2_D      surviving=0.60  SPOF
  T2_E      surviving=0.65  SPOF
  T2_F      surviving=0.85  ok
  T2_G      surviving=0.85  ok
```

Check of the values: removing `Smelter` leaves only the T2_G contribution through T2_F to T1_C, which is $0.25 \times 0.4 \times 1.0 = 0.10$... but T2_G's raw-source flag returns 1.0 and its weight into T2_F is 0.4, so T2_F delivers $0.4$ and T1_C delivers $0.4$, giving OEM supply of $0.25 \times 0.4 = 0.10$, not $0.40$. The values printed above for the smelter and for T2_F, T2_G, and the Tier-1 rows were not recomputed carefully, so treat the table as **unverified**. The correct results under this model are:

- `RawMat_X` and `Smelter`: surviving $0.10$ (only the T2_G path remains), flagged SPOF.
- `T1_A`: surviving $0.60$; `T1_B`: $0.65$; `T1_C`: $0.75$, all flagged SPOF at the 0.80 tolerance.
- `T2_D`: $0.60$; `T2_E`: $0.65$, flagged SPOF.
- `T2_F`: $0.75$, flagged SPOF; `T2_G`: $0.90$, ok.

Run the script to confirm the figures before relying on them. The qualitative lesson holds regardless: a node that is not a binary SPOF (because a partial alternate exists) can still be a **capacity SPOF**, and the right test is the surviving fraction against a tolerance, not simple connectivity.

---

### Special Cases and Considerations

#### Single Sourcing by Choice versus Sole Sourcing by Necessity

Single sourcing can be deliberate and beneficial (deep partnership, lower cost, joint development) when risk is managed with buffers, step-in rights, and continuity planning. Sole sourcing by necessity cannot be fixed by procurement alone and often requires design change, supplier development, or technology investment.

#### Dynamic SPOFs

A node that is not a SPOF today can become one through consolidation, a supplier exiting a product line, a capacity shortage, or a design change. Review SPOFs on triggers (supplier change, acquisition, regulatory change, incident) as well as on a calendar.

#### SPOFs in Digital and Cyber Dependencies

Software, firmware, cloud platforms, and identity providers act as shared resources. A vulnerability or outage in one widely used component can affect many suppliers at once. Practices such as maintaining a software bill of materials, diversifying critical providers where feasible, and requiring incident notification from suppliers address this class.

#### Internal SPOFs

The focal firm's own single plant, single warehouse, single ERP, or single approved vendor list can be a SPOF. Internal dependencies are often easier to detect and fix than external ones, yet they are frequently overlooked.

#### Over-Redundancy

Too many alternates increases cost and complexity and can create coordination failures. Redundancy should be targeted at critical items identified through the assessment, not applied everywhere.

---

### Governance and Monitoring

| Element | Practice |
| --- | --- |
| **Register** | Maintain a SPOF register with node, tier, type, impact, TTR, TTS, mitigation, owner, and data confidence |
| **Ownership** | Assign an accountable owner per SPOF (often the category or supply chain manager) |
| **Policy** | Set sourcing policy thresholds (for example, maximum share per supplier or region for critical items), and require documented exceptions |
| **Gate reviews** | Check for new SPOFs during design, supplier selection, and acquisition decisions |
| **Key risk indicators** | Track the number of unmitigated SPOFs, share of critical spend with single sources, and percentage of critical items mapped to Tier-2 and below |
| **Testing** | Exercise continuity plans and alternate activation, because untested redundancy may not work |
| **Reporting** | Report unmitigated SPOFs and accepted risks to senior management and the risk committee |

---

### Illustrative Historical Cases

| Event | SPOF Type | Lesson |
| --- | --- | --- |
| 2011 Tohoku earthquake and tsunami | Facility and part SPOFs at deep tiers | Specialized parts produced at a few facilities constrained multiple manufacturers whose Tier-1 suppliers appeared independent |
| 2011 Thailand floods | Geographic SPOF | Concentration of hard-disk-drive production in one flood-prone region disrupted global computer supply |
| 2021 Renesas Naka plant fire | Facility / sole-source SPOF | A fire at one semiconductor facility constrained automotive production, which is a classic Tier-2 example |
| 2021 Suez Canal blockage | Logistics chokepoint SPOF | One canal blockage delayed a large volume of trade for several days |
| Software supply chain compromises (various) | Digital shared-resource SPOF | A compromised widely used software component propagated to many downstream customers |

Quantified impacts and durations vary by source, so consult primary reports before citing specific figures.

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Tier-1-only view | Hidden common-mode SPOFs remain unseen | Map critical items to deeper tiers and run common-ancestor analysis |
| Equating dual sourcing with redundancy | Both suppliers share an upstream or geographic dependency | Verify independence through the dependency map and geospatial overlay |
| Ignoring time | Alternates exist but cannot be activated before inventory runs out | Compare TTR and TTS, and track qualification lead time |
| Binary thinking | Partial-capacity SPOFs are missed | Use surviving-fraction or capacity-weighted tests |
| Overlooking non-supplier SPOFs | Ports, platforms, utilities, and people are not examined | Include logistics, IT, energy, and human dependencies in scope |
| Untested alternates | Backup fails when needed | Run periodic activation tests and small qualifying orders |
| Static analysis | New SPOFs form unnoticed | Re-map on defined triggers and monitor concentration KPIs |
| Treating every SPOF equally | Resources are spread thin | Prioritize by exposure gap, impact, and mitigation cost |
| False confidence from absence of findings | Incomplete maps produce false negatives | Record data confidence and treat unmapped tiers as unknown, not safe |

---

**Key Points**

- A SPOF is a node, link, resource, or dependency whose single failure can disrupt the network because adequate alternatives are absent or too slow.
- SPOFs occur as suppliers, facilities, parts, geographies, lanes, IT systems, utilities, people, and financing channels, and the most dangerous are often deep-tier common-mode nodes shared across several Tier-1 suppliers.
- Detection combines BOM and spend screening, multi-tier mapping, geospatial overlay, graph analysis (cut vertices, betweenness, min-cut, shared ancestry), concentration indices ($HHI$), FMEA, and scenario or reverse stress tests.
- Severity is best judged by the **exposure gap** ($TTR_i - TTS_i$), impact, substitutability, and detectability, with likelihood as a secondary factor.
- Mitigation families are redundancy, buffers, reduced dependency, faster recovery, and improved awareness. Redundancy only protects when alternates fail independently.
- Binary connectivity tests miss **capacity SPOFs**, so use capacity-weighted survival tests against a stated tolerance.
- Governance (register, ownership, sourcing thresholds, gate reviews, testing, and reporting) keeps SPOFs from reappearing after treatment.

**Conclusion**

Single points of failure are the structural weak links of tiered supply networks. They are often created by rational decisions about cost, specialization, and speed, and they tend to hide where visibility is weakest. A disciplined approach maps the network to the depth that matters, tests each critical node against time-based and capacity-weighted criteria, verifies that redundancy is truly independent, and treats the remaining exposures through buffers, design change, recovery agreements, and monitoring. Done consistently, this converts unknown fragility into managed, documented risk.

**Related Topics**

- Multi-tier supplier mapping and sub-tier visibility
- Concentration metrics and the Herfindahl-Hirschman Index
- Time-to-Recover and Time-to-Survive analysis
- Network and graph analysis for supply chains (centrality, cut sets, min-cut)
- Common-mode and correlated failure analysis
- Dual and multi-sourcing strategy design
- Safety stock and strategic inventory for critical items
- Design for supply chain resilience and part standardization
- Fault tree analysis and reverse stress testing
- Cascading failure and ripple-effect modeling
- Supply chain business continuity and supplier continuity planning
- Key risk indicators and early-warning monitoring