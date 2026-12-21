## Macro-Level Versus Micro-Level Site Selection

Facility location decisions are rarely made in a single step. Supply chain and logistics planners usually resolve them hierarchically. **Macro-level site selection** chooses the broad geography (country, region, metropolitan area, or transport corridor). **Micro-level site selection** chooses the specific parcel, building, or industrial park inside that geography. The two levels differ in scale, data, criteria, analytical methods, decision makers, and the cost of being wrong. Treating them as distinct stages makes the overall decision cheaper, more transparent, and easier to defend.

### Core Definitions

**Macro-level site selection** answers the question "Which area should host the facility?" It evaluates aggregated, mostly secondary data at the level of countries, states or provinces, metropolitan areas, and corridors. It is strategic: it is tied to network design, market coverage, and long-term cost structure.

**Micro-level site selection** answers the question "Which specific site within that area should we acquire, lease, or build on?" It evaluates parcel-level, mostly primary and verifiable data. It is tactical and project-oriented: it is tied to physical suitability, entitlement, due diligence, and negotiation.

**Center-of-Gravity (CoG) method** (refresher): a quantitative technique that computes a coordinate for a single facility as the weighted average of demand and supply point coordinates, where each weight is typically shipment volume multiplied by a transport rate. It is used mainly at the macro level to produce a target search area, not a final address.

**Weighted-factor scoring** (refresher): a multi-criteria technique in which each alternative receives a score on each criterion, each criterion carries a weight, and the weighted sum ranks the alternatives. It is used at both levels, with different criteria and different data quality.

Many organizations add a **meso-level** between the two: country, then region or metro area, then submarket or industrial park, then parcel. The two-level and multi-tier views are the same logic applied at different granularities.

### The Hierarchical Funnel

Each stage narrows the geography and raises the data resolution. The cost of evaluating one alternative rises sharply as resolution increases, because site visits, surveys, and engineering studies are expensive. Screening cheaply and early avoids spending site-level due diligence effort on poor regions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-label="Macro-to-micro site selection funnel (svg_diagram)">
<title>Macro-to-Micro Site Selection Funnel (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" stroke="#d1d5db" />
<text x="380" y="30" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111827">Macro-to-Micro Site Selection Funnel (svg_diagram)</text>
<polygon points="40,60 440,60 400,130 80,130" fill="#dbeafe" stroke="#1f2937" stroke-width="1.5" />
<text x="240" y="92" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111827">Macro: Country / Region</text>
<text x="240" y="112" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">strategic, low resolution</text>
<polygon points="80,134 400,134 360,204 120,204" fill="#bfdbfe" stroke="#1f2937" stroke-width="1.5" />
<text x="240" y="166" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111827">Macro: Metro Area / Corridor</text>
<text x="240" y="186" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">network and cost based</text>
<polygon points="120,208 360,208 320,278 160,278" fill="#fde68a" stroke="#1f2937" stroke-width="1.5" />
<text x="240" y="240" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111827">Micro: Candidate Sites</text>
<text x="240" y="260" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">site-specific, verifiable</text>
<polygon points="160,282 320,282 290,352 190,352" fill="#fcd34d" stroke="#1f2937" stroke-width="1.5" />
<text x="240" y="314" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">Micro: Final Parcel</text>
<text x="240" y="332" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">due diligence</text>
<line x1="425" y1="95" x2="462" y2="95" stroke="#6b7280" stroke-dasharray="4,3" />
<line x1="385" y1="169" x2="462" y2="169" stroke="#6b7280" stroke-dasharray="4,3" />
<line x1="345" y1="243" x2="462" y2="243" stroke="#6b7280" stroke-dasharray="4,3" />
<line x1="305" y1="317" x2="462" y2="317" stroke="#6b7280" stroke-dasharray="4,3" />
<text x="470" y="92" font-family="Arial, sans-serif" font-size="12" fill="#374151">Market access, labor, tariffs and tax,</text>
<text x="470" y="108" font-family="Arial, sans-serif" font-size="12" fill="#374151">political and climate risk</text>
<text x="470" y="166" font-family="Arial, sans-serif" font-size="12" fill="#374151">Corridor connectivity, port/rail/air,</text>
<text x="470" y="182" font-family="Arial, sans-serif" font-size="12" fill="#374151">landed cost, CoG search ring</text>
<text x="470" y="240" font-family="Arial, sans-serif" font-size="12" fill="#374151">Zoning, utilities, parcel size,</text>
<text x="470" y="256" font-family="Arial, sans-serif" font-size="12" fill="#374151">access ramps, land/lease cost</text>
<text x="470" y="314" font-family="Arial, sans-serif" font-size="12" fill="#374151">Soil, environmental, permits,</text>
<text x="470" y="330" font-family="Arial, sans-serif" font-size="12" fill="#374151">negotiation, final approval</text>
<text x="380" y="382" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#374151">Spatial scale narrows and data resolution increases from top to bottom</text>
</svg>

The workflow below shows the same logic as a process with elimination gates and feedback loops.

```mermaid
flowchart TD
    A["Define network strategy and service requirements"] --> B["Macro screening: country / region / metro"]
    B --> C{"Must-have criteria met?"}
    C -->|"No"| X["Eliminate region"]
    C -->|"Yes"| D["Macro scoring and cost modeling"]
    D --> E["Shortlist 2 to 4 target areas"]
    E --> F["Micro search: identify candidate sites"]
    F --> G{"Feasibility knockouts passed?"}
    G -->|"No"| Y["Eliminate site"]
    G -->|"Yes"| H["Micro evaluation: scorecard, TCO, due diligence"]
    H --> I["Select preferred site and negotiate"]
    I --> J{"Fatal issue found in due diligence?"}
    J -->|"Yes"| F
    J -->|"No"| K["Final approval"]
    H -.->|"No viable site in area"| B
```

### Side-by-Side Comparison

| Dimension | Macro-Level | Micro-Level |
| --- | --- | --- |
| Core question | Which country, region, or metro area? | Which specific parcel or building? |
| Spatial unit | Countries, states or provinces, metros, corridors | Parcels, buildings, industrial parks, submarkets |
| Nature of decision | Strategic, network-shaping, long horizon | Tactical, project-oriented, execution-focused |
| Typical decision makers | Executive leadership, supply chain strategy, finance | Real estate, operations, engineering, legal, local government liaisons |
| Data type | Aggregated, secondary, publicly available statistics | Primary, parcel-level, site-verified |
| Data collection cost per alternative | Low | High (site visits, surveys, engineering studies) |
| Dominant criteria | Market access, transport network, labor market, tax and tariff regime, political and climate risk | Zoning, utilities, parcel geometry, highway access, soil and environmental condition, land or lease cost |
| Dominant methods | Center-of-gravity, landed-cost models, network optimization, coarse weighted scoring | Detailed weighted scoring, AHP or TOPSIS, total cost of occupancy, GIS drive-time analysis, due diligence checklists |
| Typical number of alternatives | Many regions screened to a short list | A handful of candidate sites |
| Dominant uncertainty | Macroeconomic, geopolitical, demand forecast | Entitlement, construction, site condition, negotiation |
| Reversibility | Very low; the decision shapes the whole network | Partially mitigable (lease terms, sublease, resale) but still costly |
| Output | Target search area and ranked regions | Ranked sites, recommended site, negotiating position |

### Macro-Level Decision Factors

- **Market and demand proximity:** distance and transit time to customer concentrations, and the expected growth of those markets.
- **Transportation infrastructure and network connectivity:** access to ports, rail, interstate or national highways, airports, and intermodal terminals. Carrier density and capacity availability also matter.
- **Supply base proximity:** distance to suppliers and inbound material flows.
- **Labor market:** wage levels, available labor pool, skill profile, unionization, turnover.
- **Fiscal and trade environment:** corporate tax, customs duties, free trade zones, incentives, and trade agreements.
- **Political and regulatory stability:** legal framework, enforceability of contracts, regulatory predictability.
- **Currency and macroeconomic risk:** exchange rate volatility and inflation.
- **Natural hazard and climate exposure:** seismic, flood, storm, heat, and water-stress risk at the regional scale.
- **Utilities and energy:** regional power reliability and cost.
- **Competitive and cluster effects:** competitor presence, industry clusters, and shared labor pools.

Macro data typically come from national and regional statistical agencies, labor market surveys, trade statistics, infrastructure indices (for example, the World Bank Logistics Performance Index), carrier rate quotes, and internal shipment data.

### Micro-Level Decision Factors

- **Parcel physical characteristics:** acreage, shape, topography, and building footprint and clear height (for existing buildings).
- **Zoning and entitlements:** permitted use, setbacks, height limits, permitting timeline, and community acceptance.
- **Access:** distance to highway interchanges, ingress and egress geometry, truck turning radii, queueing space, rail spur feasibility.
- **Utilities capacity:** power capacity and redundancy, water and sewer, natural gas, telecommunications and fiber.
- **Geotechnical and environmental condition:** soil bearing capacity, contamination history (a Phase I Environmental Site Assessment under ASTM E1527 is a common due diligence step), wetlands, and local flood zone designation.
- **Local labor shed:** commute times, public transit access, and shift coverage within a drive-time radius.
- **Cost structure:** land price or lease rate, local property tax and abatements, construction cost, and fit-out cost.
- **Expansion and flexibility:** expansion land, adjacent parcel availability, and lease options.
- **Neighboring land use and security:** compatibility, congestion, crime, and emergency response coverage.

Micro data come from site visits, parcel and GIS databases, zoning maps, utility provider capacity letters, geotechnical and environmental reports, broker listings, and municipal planning departments.

### Factor Allocation to Avoid Double Counting

Many criteria appear at both levels but should be evaluated through a different lens at each. Scoring the same underlying attribute at both levels inflates its effective weight.

| Factor | Macro Lens | Micro Lens |
| --- | --- | --- |
| Labor | Regional wage level, pool size, skill mix | Commute shed, transit access, local shift coverage |
| Taxes and incentives | National and state tax regime, tariffs, trade zones | Property tax abatements, local incentive packages |
| Transportation | Corridor connectivity, port, rail, and air access | Interchange distance, turning radii, dock and yard layout |
| Utilities | Regional grid reliability and energy price | Substation capacity, service connection lead time |
| Risk | Regional hazard exposure, political stability | Parcel flood zone, soil, adjacent hazards |
| Cost | Regional cost indices, landed cost | Actual land or lease rate, construction quote |

### Analytical Methods by Level

#### Macro-Level Methods

**1. Center-of-Gravity (CoG).** For $n$ demand or supply points with coordinates $(x_i, y_i)$ and weights $w_i$, the CoG coordinates are:

$$x^* = \frac{\sum_{i=1}^{n} w_i x_i}{\sum_{i=1}^{n} w_i}, \qquad y^* = \frac{\sum_{i=1}^{n} w_i y_i}{\sum_{i=1}^{n} w_i}$$

Here $w_i = V_i \cdot r_i$, with $V_i$ the annual volume and $r_i$ the transport rate per unit distance. The weighted mean exactly minimizes the sum of weighted *squared* Euclidean distances. For the actual transport cost objective (weighted sum of Euclidean distances, known as the Weber problem), it is an approximation, and the exact minimizer is found by Weiszfeld's iterative algorithm:

$$x^{(k+1)} = \frac{\sum_{i} w_i x_i / d_i^{(k)}}{\sum_{i} w_i / d_i^{(k)}}, \qquad y^{(k+1)} = \frac{\sum_{i} w_i y_i / d_i^{(k)}}{\sum_{i} w_i / d_i^{(k)}}$$

where $d_i^{(k)} = \sqrt{(x^{(k)} - x_i)^2 + (y^{(k)} - y_i)^2}$.

Key assumptions and limits: a single facility, transport cost linear in distance and volume, straight-line distances, static demand, no fixed-cost differences between locations, and no service-time constraints. A uniform road circuity factor scales every distance equally and does not move the Euclidean optimum, but it does change the cost estimate. Because the result is a coordinate that may fall in a lake or a mountain range, it should be interpreted as a **search zone**, not a site.

**2. Total landed cost modeling.** For candidate area $j$:

$$TLC_j = F_j + L_j + T_j + \sum_{s} c_{sj}\, q_s + \sum_{k} c_{jk}\, d_k$$

where $F_j$ is annualized fixed facility cost, $L_j$ is operating labor and utilities cost, $T_j$ is taxes net of incentives, $c_{sj}$ is the inbound unit transport cost from supplier $s$, $q_s$ is the inbound quantity, $c_{jk}$ is the outbound unit transport cost to customer zone $k$, and $d_k$ is the demand of that zone.

**3. Weighted-factor scoring.** Each alternative $j$ receives:

$$S_j = \sum_{m=1}^{M} w_m\, s_{jm}, \qquad \sum_{m=1}^{M} w_m = 1$$

where $w_m$ is the weight of criterion $m$ and $s_{jm}$ is the score of alternative $j$ on that criterion.

**4. Knockout (must-have) screening.** Define a binary feasibility indicator $f_{jm} \in \{0,1\}$ for each mandatory criterion. Alternative $j$ is admissible only if $f_{jm} = 1$ for all mandatory criteria. Applying knockouts before scoring prevents a high total from masking a fatal flaw.

**5. Optimization models.** Multi-facility network design (p-median, capacitated facility location, mixed-integer network design) is typically applied at the macro level to decide how many facilities and which regions they serve. Demand points are usually aggregated (for example, to ZIP3 or metro centroids), which introduces aggregation error that should be tested.

#### Micro-Level Methods

- **Detailed weighted-factor scoring** with site-specific criteria and verified data.
- **Analytic Hierarchy Process (AHP)** or **TOPSIS** for structured pairwise weighting and distance-to-ideal ranking when many criteria and several stakeholders are involved.
- **Total cost of occupancy and NPV analysis** that compares land, construction or lease, utilities, taxes, and labor commute effects over the planning horizon.
- **GIS drive-time and isochrone analysis** to quantify the labor shed, customer coverage, and highway access.
- **Due diligence checklists** covering title, zoning confirmation, environmental, geotechnical, utilities, and permitting.
- **Risk registers** that rate each site's probability and impact of entitlement delay, cost overrun, and hazard exposure.

### Interface Between the Two Levels

The quality of the micro stage depends on what the macro stage hands over.

1. **Search geography:** a defined area, such as a radius or a drive-time polygon around the CoG or the top-ranked metro.
2. **Carried-down constraints:** minimum labor pool, maximum transit time to key customers, required modal access, service-level targets.
3. **Assumption set:** demand forecast, volume, mode mix, and expected facility size, so that micro-level site requirements are consistent with macro-level cost estimates.
4. **Non-overlapping criteria:** use the allocation table above so that no attribute is scored twice.
5. **Feedback loop:** if no viable site exists in the chosen area, planners either widen the search geography or return to the macro ranking and take the next-best area.

In practice the sequence is sometimes inverted. A government incentive offer or an available existing building (a **site-led** process) can force a region to be evaluated backward from a specific site. In that case the macro analysis serves as a validation step rather than a screening step, and the risk of anchoring bias is higher.

### Worked Scenario: Region to Parcel

**Example**

A distributor plans one new distribution center to serve four markets. Coordinates are in miles on a planar grid, and weights are annual loads multiplied by a uniform rate.

| Market | $x_i$ | $y_i$ | Weight $w_i$ |
| --- | --- | --- | --- |
| A | 100 | 200 | 1200 |
| B | 300 | 450 | 800 |
| C | 550 | 300 | 1500 |
| D | 400 | 100 | 500 |

**Step 1: Compute the center of gravity.** Total weight is $\sum w_i = 4000$.

$$x^* = \frac{100(1200) + 300(800) + 550(1500) + 400(500)}{4000} = \frac{1{,}385{,}000}{4000} = 346.25$$



$$y^* = \frac{200(1200) + 450(800) + 300(1500) + 100(500)}{4000} = \frac{1{,}100{,}000}{4000} = 275.00$$

The centroid is $(346.25,\ 275.00)$. The exact Weiszfeld solution is approximately $(387.78,\ 285.40)$ (computed in the code section below). The weighted-distance cost at the centroid is about 853,160 load-miles versus about 846,670 at the optimum, a gap of roughly 0.8%. The two points are about 43 miles apart. The centroid is therefore a reasonable starting point, but the search zone should be wide enough to cover both.

**Step 2: Macro scoring of areas inside the search zone.** Three metropolitan areas (A, B, C) lie within the search ring. Scores use a 1 to 10 scale where 5 means "meets minimum requirement."

| Criterion | Weight | Area A | Area B | Area C |
| --- | --- | --- | --- | --- |
| Market access | 0.30 | 9 | 7 | 6 |
| Transport network connectivity | 0.20 | 8 | 7 | 9 |
| Labor availability and cost | 0.20 | 6 | 8 | 7 |
| Tax and incentives | 0.10 | 5 | 8 | 9 |
| Political and regulatory stability | 0.10 | 8 | 7 | 6 |
| Hazard and climate risk | 0.10 | 7 | 6 | 8 |
| **Weighted total** | 1.00 | **7.50** | **7.20** | **7.30** |

Area A ranks first, with Area C second. The 0.10 gap between B and C is within scoring noise, so a planner would keep at least A and C on the short list.

**Step 3: Micro scoring of sites inside Area A.** Three candidate parcels (S1, S2, S3) are evaluated with verified site data.

| Criterion | Weight | S1 | S2 | S3 |
| --- | --- | --- | --- | --- |
| Highway access | 0.20 | 9 | 7 | 8 |
| Utility capacity | 0.15 | 7 | 9 | 6 |
| Land or lease cost | 0.20 | 5 | 8 | 9 |
| Labor availability (commute shed) | 0.15 | 8 | 6 | 7 |
| Zoning and permitting | 0.10 | 8 | 6 | 9 |
| Expansion potential | 0.10 | 6 | 9 | 5 |
| Flood and hazard risk | 0.10 | 9 | 7 | 5 |
| **Weighted total** | 1.00 | **7.35** | **7.45** | **7.25** |

**Step 4: Sensitivity test.** If management raises the weight on highway access to 0.30 and lowers the weight on land or lease cost to 0.10 (other weights unchanged), the totals become S1 = 7.75, S2 = 7.35, and S3 = 7.15. The top-ranked site changes from S2 to S1. The recommendation is therefore sensitive to the cost versus access trade-off, and that trade-off should be an explicit executive decision, not an artifact of the scoring spreadsheet.

### Python Implementation

```python
import math

# ---------- Macro: Center of Gravity and Weiszfeld ----------
demand = [  # (x, y, weight) where weight = volume * rate
    (100, 200, 1200),
    (300, 450, 800),
    (550, 300, 1500),
    (400, 100, 500),
]

def weighted_cost(x, y, pts):
    return sum(w * math.hypot(x - a, y - b) for a, b, w in pts)

def centroid(pts):
    total = sum(w for _, _, w in pts)
    x = sum(w * a for a, _, w in pts) / total
    y = sum(w * b for _, b, w in pts) / total
    return x, y

def weiszfeld(pts, start, tol=1e-6, max_iter=500, eps=1e-9):
    cx, cy = start
    for k in range(1, max_iter + 1):
        nx = ny = den = 0.0
        for a, b, w in pts:
            d = max(math.hypot(cx - a, cy - b), eps)  # avoid division by zero
            nx += w * a / d
            ny += w * b / d
            den += w / d
        nx, ny = nx / den, ny / den
        step = math.hypot(nx - cx, ny - cy)
        cx, cy = nx, ny
        if step < tol:
            break
    return cx, cy, k

cx, cy = centroid(demand)
print(f"CoG: ({cx:.2f}, {cy:.2f})  cost = {weighted_cost(cx, cy, demand):.2f}")
wx, wy, iters = weiszfeld(demand, (cx, cy))
print(f"Weiszfeld: converged in {iters} iterations -> ({wx:.2f}, {wy:.2f})  "
      f"cost = {weighted_cost(wx, wy, demand):.2f}")

# ---------- Micro: Weighted-factor scoring with sensitivity ----------
criteria = ["Highway access", "Utility capacity", "Land/lease cost",
            "Labor availability", "Zoning/permitting",
            "Expansion potential", "Flood/hazard risk"]

base_weights = [0.20, 0.15, 0.20, 0.15, 0.10, 0.10, 0.10]
alt_weights  = [0.30, 0.15, 0.10, 0.15, 0.10, 0.10, 0.10]

sites = {
    "S1": [9, 7, 5, 8, 8, 6, 9],
    "S2": [7, 9, 8, 6, 6, 9, 7],
    "S3": [8, 6, 9, 7, 9, 5, 5],
}

def score(weights, scores):
    assert abs(sum(weights) - 1.0) < 1e-9, "weights must sum to 1"
    return sum(w * s for w, s in zip(weights, scores))

for label, weights in [("Base weights", base_weights),
                       ("Highway-emphasis weights", alt_weights)]:
    ranked = sorted(((score(weights, s), name) for name, s in sites.items()),
                    reverse=True)
    print(f"\n{label}:")
    for total, name in ranked:
        print(f"  {name}: {total:.2f}")
```

**Output**

```text
CoG: (346.25, 275.00)  cost = 853159.70
Weiszfeld: converged in 44 iterations -> (387.78, 285.40)  cost = 846670.40

Base weights:
  S2: 7.45
  S1: 7.35
  S3: 7.25

Highway-emphasis weights:
  S1: 7.75
  S2: 7.35
  S3: 7.15
```

Iteration counts and tiny numeric differences may vary with the convergence tolerance, the starting point, and the floating-point environment. Weiszfeld's algorithm can stall if an iterate lands exactly on a demand point, which the small `eps` guard in the code handles in a simple way.

### Common Pitfalls

1. **Premature micro focus.** Evaluating attractive buildings before the geography is settled leads to anchoring on available inventory instead of on network fit.
2. **Double counting.** Scoring labor cost at both levels, or tax effects at both levels, inflates those factors beyond their intended weight.
3. **False precision at the macro level.** Decimal-level score differences between regions rest on coarse data and rarely justify a ranking claim.
4. **Treating the CoG as a final answer.** The coordinate ignores road networks, land availability, and fixed-cost differences.
5. **Aggregation error.** Collapsing many customers to a few centroids can shift the apparent optimum. Test with finer demand resolution where data permits.
6. **Skipping knockouts.** A site that fails zoning or utility minimums can still score well on a weighted total if knockouts are not applied first.
7. **Unexamined weights.** Weights are value judgments. Without sensitivity analysis, a ranking can hide the fact that it depends on a single contested weight.
8. **No feedback loop.** If the macro-to-micro handoff is one-way, a failed site search forces ad hoc decisions.
9. **Uncalibrated scoring.** Different evaluators interpret a "7" differently unless scoring anchors are defined.
10. **Ignoring the future network.** A site optimal for today's demand may be poorly placed after planned expansions or market shifts.

### Practical Guidelines

- Define scoring anchors in writing (for example, 1 = unacceptable, 5 = meets minimum, 9 = clearly exceeds) before scoring begins.
- Apply knockout criteria first, then score the survivors.
- Record the source and date of every data point so that scores can be audited and refreshed.
- Run weight sensitivity and, for key criteria, score sensitivity before presenting a recommendation.
- Keep two or more macro alternatives alive into the early micro stage when their scores are close.
- Include operations, finance, real estate, and engineering stakeholders at the micro stage, and strategy and finance leadership at the macro stage.
- Re-validate macro assumptions (volume, mode mix, service levels) when micro-level findings, such as site size limits, change the facility design.

**Key Points**

- Macro-level selection chooses *where* (region, metro, corridor). Micro-level selection chooses *which exact site*.
- The two levels differ in scale, data quality, criteria, methods, decision makers, and reversibility.
- The hierarchical funnel reduces evaluation cost by screening cheaply at coarse resolution before spending on site-level due diligence.
- The center-of-gravity method and landed-cost models are macro tools. The CoG output is a search zone, not a site. The weighted centroid is exact only for squared distances, while Weiszfeld's algorithm solves the true weighted Euclidean distance problem.
- Weighted-factor scoring works at both levels, but criteria must be allocated so that no factor is counted twice.
- Knockout screening and sensitivity analysis protect against hidden fatal flaws and fragile rankings.
- A one-way handoff is risky, so a feedback loop from micro to macro should be planned.

**Conclusion**

Macro-level and micro-level site selection are complementary stages of one decision. The macro stage uses aggregated data and network-oriented methods to identify where the facility should be, and the micro stage uses verified, parcel-level evidence to choose the specific site. Good practice means a clean handoff of search geography, constraints, and assumptions, non-overlapping criteria, explicit knockout screening, and sensitivity testing at both levels.

**Related Topics**

- Center-of-gravity method assumptions, extensions, and the Weber problem
- Weiszfeld's algorithm and convergence behavior
- Weighted-factor scoring design: scale anchors, weight elicitation, and normalization
- Analytic Hierarchy Process (AHP) and consistency ratio
- TOPSIS and other outranking methods for site ranking
- Knockout (must-have) criteria and fatal-flaw analysis
- Total landed cost and total cost of ownership modeling
- Network design models: p-median and capacitated facility location
- Demand aggregation error in location models
- GIS drive-time analysis and labor-shed modeling
- Site due diligence: zoning, environmental, geotechnical, utilities
- Site-led versus region-led location processes and anchoring bias
- Sensitivity analysis and rank reversal in multi-criteria decisions