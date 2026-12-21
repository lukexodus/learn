## Checklist and Screening Methods


### Introduction and Scope

**Checklist and screening methods** reduce a long list of candidate locations to a short list before any detailed scoring or costing begins. They apply explicit pass/fail or threshold rules to site attributes. Most of these rules are **non-compensatory**: a weakness on one criterion cannot be offset by strength on another.

A **checklist** is a structured list of requirements, each with a measurable test, an evidence source, and a status. A **screening method** is the decision rule that turns checklist results into an outcome such as advance, reject, review, or reserve. The two are used together.

**Typical logistics applications:**

- Cutting a long list of 20 to 200 parcels, buildings, or metropolitan areas to 3 to 6 finalists for a distribution center, cross-dock, or cold-storage facility
- Fatal-flaw screening of port, rail-served, or airport-adjacent sites
- Country or region elimination at the macro stage of a network design
- Gating inputs to later models, so that weighted scoring and cost models only see feasible sites

### Context: Where Screening Fits

Location analysis usually narrows in stages:

1. **Long list generation:** from brokers, GIS searches, economic-development agencies, and a geometric ideal such as the center-of-gravity (COG) point.
2. **Screening (this topic):** non-compensatory gates, dominance checks, and tiered checklists.
3. **Detailed evaluation:** compensatory methods such as factor rating (weighted scoring, $S_i=\sum_j w_j s_{ij}$ with normalized weights $w_j$), the Brown-Gibson model (a blend of critical-factor gate, cost-based measure, and subjective measure), and total landed cost analysis.
4. **Validation:** network optimization, site visits, due diligence, and negotiation.

Screening protects the later stages in two ways. First, it removes infeasible sites that a compensatory score could otherwise rank highly, because a strong cost or proximity score can "buy back" a fatal flaw. Second, it cuts the cost of detailed analysis by limiting how many sites receive it.

### Conceptual Foundations

#### Compensatory Versus Non-Compensatory Decision Rules

| Property | Compensatory (for example, weighted scoring) | Non-compensatory (screening) |
| --- | --- | --- |
| Trade-offs between criteria | Allowed | Not allowed, or limited |
| Output | Scalar score and full ranking | Accept, reject, or partial order |
| Data needed | Scores or values on every criterion | Thresholds, often a few critical attributes |
| Effort per site | Higher | Lower |
| Main risk | Hides fatal flaws | Wrongly rejects a good site because of one narrow miss |

#### Satisficing

Screening embodies **satisficing** (Simon): a site is acceptable if it meets minimum requirements, without searching for the single best option at this stage. Optimization is deferred to the detailed stage, where fewer sites justify the analytical effort.

#### Notation for Formal Rules

Let $i$ index sites and $j$ index attributes. $x_{ij}$ is the value of site $i$ on attribute $j$. For a benefit attribute (higher is better), $\theta_j$ is a minimum acceptable level. For a cost-type attribute (lower is better), $\theta_j$ is a maximum acceptable level. Define the pass indicator:

$$g_{ij}=\begin{cases}1 & \text{if } x_{ij} \text{ meets } \theta_j\\ 0 & \text{otherwise}\end{cases}$$

**Key Points**

- Screening answers "is this site acceptable?", while scoring answers "which acceptable site is best?"
- Thresholds must trace to operational, legal, or financial requirements. Arbitrary thresholds are the main source of screening error.
- Boundary conventions (inclusive or exclusive) must be stated, because a site exactly at a threshold is a common edge case.

### Screening Decision Rules

| Rule | Definition | Compensation | Typical logistics use |
| --- | --- | --- | --- |
| Conjunctive | Accept if $g_{ij}=1$ for all $j$ | None | Must-have gates: zoning, power, minimum area |
| Disjunctive | Accept if $g_{ij}=1$ for at least one $j$ | None | Qualify if the site has any one of several intermodal options |
| $m$-of-$n$ (partial conjunctive) | Accept if $\sum_j g_{ij}\ge m$ | Limited | "Should-have" lists: at least 3 of 5 desirable features |
| Lexicographic | Rank on the most important criterion, and break ties on the next | None | Sequential priority: service coverage first, then cost |
| Elimination by aspects (EBA) | Remove sites lacking each aspect in priority order | None | Sequential narrowing on ordered requirements |
| Dominance (Pareto) | Remove $l$ if another site is at least as good on all criteria and strictly better on one | None | Remove clearly inferior sites without any weights |

#### Conjunctive Rule

$$\text{Accept}_i \iff \prod_{j}g_{ij}=1$$

This is the standard "knockout" or **fatal-flaw** screen. It is equivalent to the critical factor measure used in the Brown-Gibson model.

#### Disjunctive Rule

$$\text{Accept}_i \iff \max_j g_{ij}=1$$

Example: a site qualifies as an intermodal candidate if it has rail-ramp access, port access, or airport access, with any one sufficient.

#### $m$-of-$n$ Rule

$$\text{Accept}_i \iff \sum_{j=1}^{n} g_{ij}\ge m$$

With $m=n$ this is the conjunctive rule, and with $m=1$ it is the disjunctive rule. It is the natural form for soft requirements.

#### Lexicographic Rule With Tolerance

Order the criteria by priority. For criterion 1, keep every site within a tolerance $\delta_1$ of the best value (a semi-order). Among the survivors, apply criterion 2 with tolerance $\delta_2$, and continue. Zero tolerance gives the strict lexicographic order. Tolerances prevent a trivial difference on a top criterion from deciding the outcome.

#### Elimination by Aspects

Tversky's (1972) **elimination by aspects** is a probabilistic choice model. An aspect (a desirable feature) is selected with probability proportional to its weight $u(\alpha)$, and all alternatives lacking that aspect are eliminated. The process repeats until one alternative remains. The probability of choosing $x$ over $y$ is:

$$P(x,y)=\frac{\sum_{\alpha\in A_x\setminus A_y}u(\alpha)}{\sum_{\alpha\in A_x\setminus A_y}u(\alpha)+\sum_{\alpha\in A_y\setminus A_x}u(\alpha)}$$

Here $A_x$ is the set of aspects possessed by $x$. Site selection practice uses a deterministic variant: aspects are applied in descending order of importance, and each removes the sites that lack it.

#### Dominance (Pareto) Screening

Convert all attributes so that higher is better. Site $a$ **dominates** site $b$ if:

$$x_{aj}\ge x_{bj}\;\;\forall j \quad\text{and}\quad x_{aj}>x_{bj}\;\;\text{for at least one } j$$

Dominated sites can be removed without eliciting any weights. The surviving set is the **Pareto-efficient** (non-dominated) set.

### Checklist Design

#### Properties of a Good Checklist Item

- **Binary or banded:** the test has a defined pass condition (for example, "available power at least 5 MVA").
- **Observable:** it can be verified with a document, a measurement, or a data source.
- **Sourced:** it names an evidence source and an owner.
- **Dated:** it records the date of verification, because zoning, power, and incentive data change.
- **Independent:** it does not duplicate another item.
- **Linked to a requirement:** it traces back to a business, legal, or operational need.

#### Three-Valued Status

Real data is often incomplete. Use three statuses, not two: **Pass**, **Fail**, **Unknown**. Treat Unknown as unresolved, not as a pass:

$$\text{Site status}=\begin{cases}\text{Fail} & \text{if any critical item is Fail}\\ \text{Unknown} & \text{else if any critical item is Unknown}\\ \text{Pass} & \text{otherwise}\end{cases}$$

A site with Unknown status should carry an action, an owner, and a resolution deadline, so that missing data does not silently advance or eliminate it.

#### Tiered Checklists

| Tier | Meaning | Rule | Consequence of a miss |
| --- | --- | --- | --- |
| Must-have (critical) | Legal, safety, or operational necessity | Conjunctive | Reject, or waiver review |
| Should-have | Strongly desirable | $m$-of-$n$ | Review or reserve |
| Nice-to-have | Marginal advantage | Not a gate | Used for tie-breaking or passed to scoring |

#### Red-Amber-Green (RAG) Status

RAG labels classify findings by severity:

- **Red:** fatal flaw with no feasible mitigation. The site is excluded.
- **Amber:** significant issue that may be mitigable (for example, a rezoning application). The site is retained with a mitigation plan, cost, and time estimate.
- **Green:** no issue.

A common rule excludes any site with a red finding, and flags a site with more than a set number of ambers for review [Inference: the amber limit is a practice heuristic, not a standard].

#### Illustrative Logistics Screening Criteria

Thresholds below are illustrative and must be set from each project's requirements.

| Category | Example criterion | Threshold type | Evidence |
| --- | --- | --- | --- |
| Legal | Zoning permits warehousing and distribution use | Binary | Zoning certificate, municipal records |
| Physical | Gross floor area at least a computed minimum | Minimum | Survey, building plans |
| Utilities | Available power at least 5 MVA | Minimum | Utility letter of capacity |
| Transport | Distance to a limited-access highway interchange at most 10 km | Maximum | GIS, route check |
| Hazard | Not in the 100-year floodplain | Binary | Hazard maps, insurer data |
| Labor | Labor pool within a 45-minute commute at least 30,000 workers | Minimum | Labor statistics, commute analysis |
| Operations | 24-hour truck operations permitted | Binary | Municipal ordinance, permit conditions |
| Timing | Occupancy achievable by the required date | Maximum lead time | Broker, landlord, permit authority |

#### Deriving a Threshold From Requirements

Thresholds should come from a calculation or a contract, not from preference.

**Example**

A facility must hold a peak of 36,000 pallet positions. Assuming an illustrative storage density of 0.9 pallet positions per m² of gross building area (this varies with racking, aisle design, and building height):

$$A_{\min}=\frac{36{,}000}{0.9}=40{,}000\ \text{m}^2$$

The 40,000 m² minimum area gate therefore traces to a throughput and storage requirement.

#### COG-Based Radius Screen

The **center-of-gravity (COG) model** finds the coordinates that minimize volume-weighted transport distance:

$$x^*=\frac{\sum_k V_k x_k}{\sum_k V_k},\qquad y^*=\frac{\sum_k V_k y_k}{\sum_k V_k}$$

Here $V_k$ is the volume at demand or supply point $k$ with coordinates $(x_k,y_k)$. A common first screen retains only candidates within radius $R$ of the COG point:

$$d_i=\sqrt{(x_i-x^*)^2+(y_i-y^*)^2}\le R$$

**Example**

With planar coordinates in kilometers and the COG point at $(120,85)$, a candidate at $(135,97)$ has $d=\sqrt{15^2+12^2}=\sqrt{369}\approx19.2$ km. With $R=25$ km, it passes. Total cost surfaces are often relatively flat near the optimum, which is why a radius is a reasonable proxy, but flatness depends on the data and should be checked [Inference]. For latitude and longitude, use great-circle distance, and consider road-network drive time instead of straight-line distance.

### Screening Process

```mermaid
flowchart TD
    A["Long list of candidate sites"] --> B["Define criteria, thresholds, and evidence sources"]
    B --> C["Stage 1: hard gates (conjunctive, three-valued status)"]
    C --> D{"Any failed gate?"}
    D -- "Fail" --> E["Reject, or near-miss waiver review"]
    D -- "Unknown" --> F["Resolve data gap by deadline"]
    D -- "Pass" --> G["Stage 2: dominance screen on quantitative attributes"]
    F --> C
    G --> H["Remove dominated sites"]
    H --> I["Stage 3: tiered checklist (m-of-n on should-haves)"]
    I --> J{"Meets m-of-n?"}
    J -- "Yes" --> K["Advance to detailed evaluation"]
    J -- "No" --> L["Reserve list or reject, with documented reason"]
    K --> M["Factor rating, Brown-Gibson, total landed cost"]
    E --> N["Rejection audit: re-test at relaxed thresholds"]
    L --> N
    N --> M
```

### Worked Example

A company has eight candidate sites (S1 to S8) for a regional distribution center.

#### Stage 1: Hard Gates (Conjunctive)

**Gates:** zoning permits distribution use; gross area at least 40,000 m²; power at least 5 MVA; interchange at most 10 km; not in the 100-year floodplain; labor pool within 45 minutes at least 30,000 workers. Boundaries are inclusive. Failed values are in bold.

| Site | Zoning permits DC | Area (m²) | Power (MVA) | Interchange (km) | In floodplain | Labor pool |
| --- | --- | --- | --- | --- | --- | --- |
| S1 | Yes | 52,000 | 8 | 3 | No | 48,000 |
| S2 | Yes | 45,000 | 6 | 9.5 | No | 55,000 |
| S3 | **No** | 60,000 | 10 | 2 | No | 62,000 |
| S4 | Yes | **38,000** | 7 | 4 | No | 41,000 |
| S5 | Yes | 70,000 | 12 | 6 | **Yes** | 36,000 |
| S6 | Yes | 48,000 | 5 | 8 | No | 33,000 |
| S7 | Yes | 41,000 | **4** | 5 | No | **29,000** |
| S8 | Yes | 55,000 | 9 | 9 | No | 44,000 |

**Output**

| Site | Failed gates | Status |
| --- | --- | --- |
| S1 | none | Pass |
| S2 | none | Pass |
| S3 | Zoning | Reject |
| S4 | Area (5% below the minimum) | Reject, near-miss |
| S5 | Floodplain | Reject |
| S6 | none (power exactly at the threshold) | Pass |
| S7 | Power, labor pool | Reject |
| S8 | none | Pass |

Four of eight sites advance (S1, S2, S6, S8), so the pass rate is $p=0.5$. S4 is flagged as a near-miss for a documented waiver check, covering whether the building can be extended or reconfigured. Assume the landlord confirms it cannot, so S4 remains rejected.

**Threshold sensitivity** (area gate varied, other gates unchanged):

| Area threshold (m²) | Survivors | Sites |
| --- | --- | --- |
| 37,000 | 5 | S1, S2, S4, S6, S8 |
| 40,000 | 4 | S1, S2, S6, S8 |
| 45,000 | 4 | S1, S2, S6, S8 |
| 50,000 | 2 | S1, S8 |

Raising the area threshold from 40,000 to 50,000 m² halves the survivor count. This shows why the threshold must come from a requirement calculation.

#### Stage 2: Dominance Screen

Attributes for the four survivors: annual total cost (USD millions, lower is better), one-day demand coverage (percent, higher is better), and labor pool (workers, higher is better).

| Site | Annual cost (USD millions) | Coverage (%) | Labor pool |
| --- | --- | --- | --- |
| S1 | 4.9 | 92 | 48,000 |
| S2 | 4.6 | 88 | 55,000 |
| S6 | 4.4 | 80 | 33,000 |
| S8 | 5.1 | 90 | 44,000 |

**Output**

S1 dominates S8: S1 has lower cost (4.9 versus 5.1), higher coverage (92 versus 90), and a larger labor pool (48,000 versus 44,000). No other dominance relation exists:

- S2 has lower cost than S1 but lower coverage than S1, so neither dominates the other.
- S6 has the lowest cost, so no site beats it on every attribute.
- S2 does not dominate S8, because S8's coverage (90) exceeds S2's (88).

The non-dominated set is S1, S2, and S6. S8 is removed with a documented reason (dominated by S1).

**Alternative lexicographic result:** with coverage first (tolerance 3 points) and cost second (tolerance 0), the best coverage is 92 and sites at or above 89 survive (S1 at 92, S8 at 90). Cost then selects S1 (4.9 versus 5.1). A lexicographic rule picks one site, while dominance keeps all non-dominated sites, so it is less decisive but makes fewer value judgments.

#### Stage 3: Tiered Checklist ($m$-of-$n$)

Five should-have items: intermodal ramp within 50 km; 24-hour operations permitted; redundant fiber; expansion land of at least 25% of building area; incentive package available. The rule is at least 3 of 5.

| Site | Intermodal | 24-hour ops | Fiber | Expansion | Incentives | Count | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| S1 | 1 | 1 | 0 | 1 | 0 | 3 | Advance |
| S2 | 1 | 0 | 1 | 0 | 1 | 3 | Advance |
| S6 | 0 | 1 | 0 | 0 | 1 | 2 | Reserve |

S6 misses the soft rule. Because it is the lowest-cost non-dominated site, it is held as a **reserve** instead of rejected automatically. A soft criterion should not silently remove the cheapest feasible option.

#### Funnel Summary

| Stage | Method | Sites in | Sites out | Removed |
| --- | --- | --- | --- | --- |
| 0 | Long list | 8 | 8 | none |
| 1 | Hard gates | 8 | 4 | S3, S4, S5, S7 |
| 2 | Dominance | 4 | 3 | S8 |
| 3 | Tiered checklist | 3 | 2 (+1 reserve) | S6 held in reserve |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 290" width="100%" role="img" aria-label="Funnel diagram showing the number of candidate sites remaining after each screening stage">
<text x="360" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Screening Funnel for the Worked Example (svg_diagram)</text>
<g font-family="sans-serif" font-size="13" fill="currentColor">
<text x="20" y="77">Candidate long list</text>
<text x="20" y="133">Stage 1: hard gates</text>
<text x="20" y="189">Stage 2: dominance</text>
<text x="20" y="245">Stage 3: tiered checklist</text>
</g>
<g stroke="#888888" stroke-width="0.5">
<rect x="240" y="50" width="320" height="44" fill="#4E79A7" />
<rect x="320" y="106" width="160" height="44" fill="#59A14F" />
<rect x="340" y="162" width="120" height="44" fill="#B07AA1" />
<rect x="360" y="218" width="80" height="44" fill="#E15759" />
</g>
<g font-family="sans-serif" font-size="14" font-weight="bold" fill="#ffffff" text-anchor="middle">
<text x="400" y="77">8 sites</text>
<text x="400" y="133">4 sites</text>
<text x="400" y="189">3 sites</text>
<text x="400" y="245">2 sites</text>
</g>
<g font-family="sans-serif" font-size="12" fill="currentColor">
<text x="570" y="133">Out: S3, S4, S5, S7</text>
<text x="570" y="189">Out: S8 (by S1)</text>
<text x="570" y="245">Reserve: S6</text>
</g>
</svg>

#### Economics of the Funnel

Let $n$ be the number of candidates, $c_s$ the screening cost per site, $c_d$ the detailed-evaluation cost per site, and $p$ the share passing the screen. Screening saves money when:

$$n\,c_s+n\,p\,c_d<n\,c_d \iff c_s<(1-p)\,c_d$$

**Example**

With $n=8$, $c_s=\$500$, $c_d=\$25{,}000$, and $p=0.5$:

- With screening: $8(500)+4(25{,}000)=\$104{,}000$
- Without screening: $8(25{,}000)=\$200{,}000$
- Savings: $96,000 (48%)

The condition $500<0.5\times25{,}000=12{,}500$ holds comfortably.

**Conclusion:** S1 and S2 advance to detailed evaluation (factor rating, Brown-Gibson, or total landed cost), with S6 kept as a reserve. The screening produced a defensible shortlist without eliciting weights, and every elimination has a recorded reason.

### Test Sequencing

When tests have different costs, sequential order affects the expected screening cost. Tests stop at the first failure. For independent tests with cost $c_j$ and pass probability $p_j$, the expected cost of an ordering is:

$$E=\sum_{j=1}^{n} c_{(j)}\prod_{q<j}p_{(q)}$$

The ordering that minimizes $E$ sorts tests by ascending ratio $c_j/(1-p_j)$, meaning cheap tests that reject often go first.

**Example**

| Test | Cost per site | Pass probability | Ratio $c/(1-p)$ |
| --- | --- | --- | --- |
| Area check | $20 | 0.80 | 100.0 |
| Zoning check | $50 | 0.70 | 166.7 |
| Floodplain check | $100 | 0.85 | 666.7 |
| Power capacity letter | $400 | 0.75 | 1,600.0 |

**Output**

- Ratio order (area, zoning, floodplain, power): $20+0.8(50)+0.56(100)+0.476(400)=20+40+56+190.4=\$306.40$ per site
- Listed order (zoning, area, power, floodplain): $50+0.7(20)+0.56(400)+0.42(100)=50+14+224+42=\$330.00$ per site

The ratio order saves about $23.60 per site (about 7%). The result assumes independent tests. Correlated tests (for example, zoning and flood exposure in the same district) change the optimal order [Inference].

### Screening Errors and Quality Control

#### Error Types

- **False rejection (Type I-style error):** a site that would have ranked best is eliminated by an over-tight or poorly specified threshold. This error is invisible in the final recommendation, so it is the more dangerous one.
- **False acceptance (Type II-style error):** an unsuitable site advances and consumes detailed-evaluation effort. This error is usually caught later, at a cost.

#### Controls

- **Near-miss review:** flag sites within a tolerance of a threshold (for example, 5%) for waiver analysis [Inference: the tolerance is a practice heuristic], and document the decision.
- **Reserve list:** keep sites that miss only soft criteria.
- **Rejection audit:** re-run the screen at relaxed thresholds, and confirm no rejected site would have entered the top ranks in the detailed stage.
- **Evidence and date stamps:** record the source and verification date for each test.
- **Unknown handling:** resolve Unknown statuses by a deadline, or exclude the site and record the reason.
- **Independent verification:** have a second reviewer confirm every elimination, particularly for high-value sites.

### Implementation

#### Python

The code reproduces the worked example. Library behavior and printed formatting may vary by NumPy and pandas version.

```python
import operator as op
import numpy as np
import pandas as pd

sites = [f"S{i}" for i in range(1, 9)]
df = pd.DataFrame(
    {"zoning":         [1, 1, 0, 1, 1, 1, 1, 1],          # 1 = permits DC use
     "area":           [52000, 45000, 60000, 38000, 70000, 48000, 41000, 55000],
     "power":          [8, 6, 10, 7, 12, 5, 4, 9],
     "interchange_km": [3, 9.5, 2, 4, 6, 8, 5, 9],
     "floodplain":     [0, 0, 0, 0, 1, 0, 0, 0],          # 1 = in 100-year floodplain
     "labor":          [48000, 55000, 62000, 41000, 36000, 33000, 29000, 44000]},
    index=sites,
)

# --- Stage 1: conjunctive gates (boundaries inclusive) -------------------
ops = {">=": op.ge, "<=": op.le, "==": op.eq}
gates = {
    "zoning": ("==", 1),
    "area": (">=", 40_000),
    "power": (">=", 5),
    "interchange_km": ("<=", 10),
    "floodplain": ("==", 0),
    "labor": (">=", 30_000),
}
passes = pd.DataFrame({c: ops[o](df[c], t) for c, (o, t) in gates.items()})
conjunctive = passes.all(axis=1)
failed = passes.apply(lambda r: [c for c, v in r.items() if not v], axis=1)

print(conjunctive[conjunctive].index.tolist())   # ['S1', 'S2', 'S6', 'S8']
print(failed[~conjunctive].to_dict())
# {'S3': ['zoning'], 'S4': ['area'], 'S5': ['floodplain'],
#  'S7': ['power', 'labor']}

# Threshold sensitivity on the area gate
for a in (37_000, 40_000, 45_000, 50_000):
    ok = passes.drop(columns="area").all(axis=1) & (df["area"] >= a)
    print(a, ok[ok].index.tolist())

# --- k-of-n rule (m=1 disjunctive, m=n conjunctive) ----------------------
def m_of_n(flags: pd.DataFrame, m: int) -> pd.Series:
    return flags.sum(axis=1) >= m

# --- Stage 2: dominance --------------------------------------------------
stage2 = pd.DataFrame(
    {"cost": [4.9, 4.6, 4.4, 5.1],
     "coverage": [92, 88, 80, 90],
     "labor": [48000, 55000, 33000, 44000]},
    index=["S1", "S2", "S6", "S8"],
)
maximize = {"cost": False, "coverage": True, "labor": True}

def non_dominated(data, maximize):
    sign = np.array([1 if maximize[c] else -1 for c in data.columns])
    X = data.values * sign                      # higher is better in every column
    keep = []
    for i in range(len(X)):
        dominated = any(
            np.all(X[l] >= X[i]) and np.any(X[l] > X[i])
            for l in range(len(X)) if l != i
        )
        keep.append(not dominated)
    return data.index[keep].tolist()

print(non_dominated(stage2, maximize))          # ['S1', 'S2', 'S6']

# --- Lexicographic screen with tolerances --------------------------------
def lexicographic(data, order, maximize, tol):
    remaining = data.copy()
    for c in order:
        if len(remaining) == 1:
            break
        if maximize[c]:
            remaining = remaining[remaining[c] >= remaining[c].max() - tol[c]]
        else:
            remaining = remaining[remaining[c] <= remaining[c].min() + tol[c]]
    return remaining.index.tolist()

print(lexicographic(stage2, ["coverage", "cost"], maximize,
                    {"coverage": 3, "cost": 0.0}))   # ['S1']

# --- Stage 3: tiered checklist, 3-of-5 -----------------------------------
should = pd.DataFrame(
    {"intermodal_50km": [1, 1, 0],
     "ops_24x7":        [1, 0, 1],
     "redundant_fiber": [0, 1, 0],
     "expansion_land":  [1, 0, 0],
     "incentives":      [0, 1, 1]},
    index=["S1", "S2", "S6"],
)
meets = m_of_n(should, 3)
print(should.sum(axis=1).to_dict())             # {'S1': 3, 'S2': 3, 'S6': 2}
print(meets[meets].index.tolist())              # ['S1', 'S2']

# --- Test sequencing: order by c / (1 - p) -------------------------------
tests = pd.DataFrame(
    {"cost": [50, 20, 400, 100], "p_pass": [0.7, 0.8, 0.75, 0.85]},
    index=["zoning", "area", "power", "flood"],
)
tests["ratio"] = tests["cost"] / (1 - tests["p_pass"])
best_order = tests.sort_values("ratio").index.tolist()

def expected_cost(t, order):
    total, reach = 0.0, 1.0
    for name in order:
        total += reach * t.loc[name, "cost"]
        reach *= t.loc[name, "p_pass"]
    return total

print(best_order)                                           # ['area', 'zoning', 'flood', 'power']
print(round(expected_cost(tests, best_order), 1))           # 306.4
print(round(expected_cost(tests, ["zoning", "area", "power", "flood"]), 1))  # 330.0
```

**Output**

The values in the comments are the expected printed results. The three-valued status logic (Pass, Fail, Unknown) can be added by storing `NaN` for Unknown values and treating a row with any `NaN` as Unknown before applying the conjunctive rule.

#### Spreadsheet

With area in `B2`, power in `C2`, interchange distance in `D2`, and a floodplain flag in `E2`:

- Gate pass flag: `=AND(B2>=40000, C2>=5, D2<=10, E2=0)`
- Count of failed gates: `=(B2<40000)+(C2<5)+(D2>10)+(E2=1)`
- $m$-of-$n$ on should-have flags in `F2:J2`: `=IF(SUM(F2:J2)>=3,"Advance","Review")`
- Dominance flag for rows 2 to 5 with cost in `B`, coverage in `C`, and labor in `D`: `=COUNTIFS($B$2:$B$5,"<="&B2,$C$2:$C$5,">="&C2,$D$2:$D$5,">="&D2)>1` returns TRUE when another site is at least as good on all three attributes. Two identical rows will flag each other, so check ties manually.

### Integration With Compensatory Methods

| Pairing | How it works |
| --- | --- |
| Screening, then factor rating | Gates and dominance reduce the set, then weighted scoring ranks survivors |
| Screening, then Brown-Gibson | The conjunctive gate supplies the critical factor measure, and survivors are normalized together |
| Screening, then total landed cost | Cost models run only on feasible sites, and dominance can use cost as one attribute |
| COG, then screening | The COG radius generates the long list, then gates test feasibility |
| Screening with sensitivity | Vary thresholds to see which sites enter or leave, and carry borderline sites forward as reserves |

Two cautions apply to every pairing. First, the survivors' normalized scores depend on which sites remain, so re-run the detailed stage if the shortlist changes. Second, do not apply the same criterion as a gate and again as a weighted factor without a reason, because it double counts.

### Limitations, Pitfalls, and Mitigations

**Methodological limitations**

- **Threshold arbitrariness:** small changes in a threshold can change the survivor set sharply (see the area threshold sensitivity).
- **Loss of information:** a pass/fail test treats a site just above a threshold the same as one far above it.
- **Wrongly rejecting the best site:** a hard cutoff on a soft criterion can remove the lowest-cost or strategically best site.
- **Order dependence:** in elimination by aspects and lexicographic rules, the criterion order affects the result.
- **Unknown data treated as pass:** missing data silently advances weak sites.
- **Correlated criteria:** screening on several highly correlated criteria over-penalizes one underlying weakness.
- **Static thresholds:** capacity, zoning, and incentives change over time, so a stale screen can mislead.

**Behavioral biases**

- **Anchoring and advocacy:** setting thresholds after seeing which sites they eliminate.
- **Confirmation bias:** seeking evidence to pass a favored site and to fail a disliked one.
- **Familiarity bias:** granting waivers more easily to well-known locations.

**Mitigations**

- Define thresholds, boundary conventions, and evidence requirements before examining sites.
- Distinguish must-have gates from should-have tests, and use reserve status for soft misses.
- Use the three-valued status, with deadlines for resolving Unknowns.
- Run threshold sensitivity and a rejection audit.
- Document every elimination with the criterion, the value, the source, the date, and the reviewer.
- Verify with a second reviewer.

### Best Practice Checklist

1. State the decision, the candidate universe, and the screening stages before scoring any site.
2. Derive each threshold from a requirement calculation, a contract, or a regulation, and record the derivation.
3. Separate must-have, should-have, and nice-to-have criteria.
4. Define boundary conventions (inclusive or exclusive) and units for every test.
5. Use three statuses (Pass, Fail, Unknown), and assign owners and deadlines for Unknowns.
6. Sequence tests by cost and rejection likelihood where tests are expensive.
7. Apply dominance screening to quantitative attributes before eliciting any weights.
8. Treat near-misses and soft-criterion failures through waiver review or a reserve list.
9. Run threshold sensitivity and a rejection audit before finalizing the shortlist.
10. Hand the shortlist to a compensatory method, and record assumptions, sources, dates, and reviewers.

**Key Points**

- Screening applies non-compensatory rules (conjunctive, disjunctive, $m$-of-$n$, lexicographic, elimination by aspects, dominance) to cut a long list to a manageable shortlist.
- Hard gates protect later compensatory models from ranking infeasible sites highly, and dominance removes inferior sites without needing weights.
- A tiered checklist with a three-valued status and a reserve list handles incomplete data and soft requirements better than a simple pass/fail list.
- Screening pays off when $c_s<(1-p)\,c_d$, and test order can be optimized with the ratio $c_j/(1-p_j)$ under independence.
- The main risk is false rejection from poorly derived thresholds, so use near-miss review, sensitivity analysis, and a rejection audit.
- Every elimination should have a recorded reason, source, date, and reviewer, so the process is auditable.

**Related Topics**

- Factor rating and weighted scoring models
- Brown-Gibson composite model
- Fatal-flaw analysis and risk registers for site selection
- Center-of-gravity model and radius-based long-list generation
- Pareto dominance and efficient frontier analysis
- Elimination by aspects and other non-compensatory choice models
- Threshold derivation from throughput, storage, and utility requirements
- Total landed cost modeling for location comparison
- Due diligence checklists for sites and buildings
- Sensitivity and robustness analysis for multi-criteria screening