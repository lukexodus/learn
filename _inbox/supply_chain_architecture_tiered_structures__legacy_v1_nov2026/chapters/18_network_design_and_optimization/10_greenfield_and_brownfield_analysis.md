## Greenfield and Brownfield Analysis


### Introduction and Scope

Supply chain network design studies are classified by how much of the existing network is treated as fixed. Two reference modes anchor the spectrum:

- **Greenfield analysis** designs the network from a blank slate. Existing facilities, contracts, and lanes are ignored (or treated as optional), and the model selects the number, location, role, and capacity of nodes purely on cost, service, and risk merits. The result is an *idealized target state*.
- **Brownfield analysis** designs the network subject to the existing footprint. Current facilities, leases, equipment, contracts, and workforce commitments are modeled as given, with explicit costs for closing, relocating, expanding, or adding nodes. The result is an *implementable roadmap*.

In tiered structures (Tier-1 assembly plants, Tier-2 component suppliers, Tier-3 raw material sources, plus distribution and customer tiers), the distinction applies at every echelon: a greenfield study may redesign supplier tiers as well as distribution, while a brownfield study often locks in long-term supplier contracts and tooling.

**Key Points**

- Greenfield answers *"What would the best network look like if we started over?"* Brownfield answers *"What is the best network we can actually get to from here?"*
- The gap between the two optimal costs is the **cost of legacy**, a quantity that guides whether transformation is worth pursuing.
- Most real studies combine both: a greenfield run to find the target and benchmark, then brownfield runs to build a phased path toward it.
- Both rely on the same underlying model family (capacitated facility location and multi-echelon flow MILPs) and differ mainly in which variables are free, which are fixed, and which transition costs are modeled.

### Comparison of the Two Modes

| Aspect | Greenfield | Brownfield |
| --- | --- | --- |
| Starting assumption | No existing facilities or contracts | Existing network is the baseline |
| Decision freedom | Maximum: all sites and flows free | Constrained: legacy assets, leases, contracts |
| Typical output | Ideal node count, locations, capacities, flow structure | Phased moves: open, close, expand, relocate, re-source |
| Cost components | Build or lease, operate, transport, inventory | Same, plus closure, relocation, severance, penalties, ramp-up |
| Primary use | Strategy, benchmarking, long-range vision, M&A integration | Implementation planning, business cases, budgeting |
| Risk | Unimplementable "ivory tower" result | Path dependence locks in suboptimal structure |
| Time horizon | Long (5 to 15 years) | Near to medium (1 to 5 years), phased |
| Data requirements | Candidate site costs, demand, lane rates | Greenfield data plus current asset and contract data and exit costs |

### Greenfield Analysis

#### Purpose and Typical Triggers

Greenfield modeling is appropriate when:

- A company is entering a new market or building a first network.
- A merger or acquisition creates overlapping networks that can be redesigned jointly.
- Leadership wants an unconstrained benchmark against which to measure the current network.
- Long-run structural shifts (new trade regime, automation, demand migration) may justify wholesale restructuring.
- Lease and contract expirations cluster within a window, making much of the network effectively free to change.

#### Formulation

Let $J$ be the set of candidate sites (potentially a large set generated from a geographic grid, demand centroids, or screened real-estate options), $I$ the customer or demand points, $y_j\in\{0,1\}$ the open decision, and $x_{ij}\ge 0$ the flow share. The capacitated fixed-charge model is:

$$\min_{x,y}\; \sum_{j\in J}\big(F_j\,y_j\big)+\sum_{i\in I}\sum_{j\in J} c_{ij}\,d_i\,x_{ij}$$

subject to

$$\sum_{j} x_{ij}=1 \;\;\forall i, \qquad x_{ij}\le y_j \;\;\forall i,j, \qquad \sum_{i} d_i\,x_{ij}\le K_j\,y_j \;\;\forall j.$$

Here $F_j$ is the annualized fixed cost of operating a facility at $j$ (annualized capital plus operating overhead), $c_{ij}$ the unit transportation and handling cost, $d_i$ demand, and $K_j$ capacity. For a multi-tier network, flows are added for each echelon (supplier to plant, plant to DC, DC to customer) with flow-conservation constraints at intermediate nodes.

Common additional constraints in greenfield studies:

- **Service-level constraints:** each customer within a maximum distance or transit time of an open facility.
- **Capacity bounds and economies of scale:** facility cost curves that are concave (larger is cheaper per unit) require piecewise-linear modeling, often with size options per site.
- **Cardinality bounds:** minimum or maximum number of facilities, or a maximum number of Tier-1 plants.
- **Policy constraints:** local-content requirements, regional sourcing mandates, or dual-source requirements for critical components.

#### Candidate Site Generation

Because there are no existing sites, the candidate set must be created:

1. **Demand-weighted centroid methods:** cluster customers (for example, k-means or center-of-gravity) to propose central locations.
2. **Grid or lattice candidates:** a regular grid over the region, filtered by feasibility.
3. **Real-estate and infrastructure screens:** industrial parks, port proximity, labor pools, utilities, and tax zones.
4. **Competitor and peer footprint:** nodes used by comparable firms, treated as plausibly viable.

The greenfield result is sensitive to the candidate set, so it should be broad enough that the optimizer is not constrained by an arbitrary shortlist.

#### Typical Greenfield Outputs

- Optimal number of facilities at each echelon and their approximate locations.
- Role assignment (which sites serve which markets or product families).
- The **cost-versus-number-of-facilities curve**, which typically shows steep early savings, then a flat region, then rising cost as fixed costs dominate.
- Service-versus-cost tradeoff curve (for example, the cost of guaranteeing next-day coverage to 95% versus 99% of customers).

**Example**

Illustrative results of a greenfield run sweeping the number of distribution centers $n$ (annual cost in millions):

| $n$ | Fixed + operating | Transportation | Inventory | Total | Avg. delivery days |
| --- | --- | --- | --- | --- | --- |
| 2 | 20 | 70 | 12 | 102 | 3.1 |
| 3 | 30 | 52 | 14 | 96 | 2.4 |
| 4 | 40 | 40 | 16 | 96 | 1.9 |
| 5 | 50 | 33 | 18 | 101 | 1.6 |
| 6 | 60 | 29 | 20 | 109 | 1.4 |

The total-cost curve is flat between 3 and 4 facilities, so the choice between them can rest on service, risk, and flexibility rather than cost. This is the *flat-optimum* property, which is common in facility location.

#### Strengths and Limitations

**Strengths**

- Reveals the structural potential of the network, free of historical bias.
- Provides a defensible benchmark for the gap analysis against the current network.
- Useful when most of the existing assets are going to change anyway.

**Limitations**

- Ignores transition cost and feasibility, so the result may be unachievable in practice.
- Sensitive to candidate site assumptions and to how scale economies are modeled.
- Can mislead if presented as a recommendation rather than a target.

### Brownfield Analysis

#### Purpose and Typical Triggers

Brownfield modeling is appropriate when:

- The organization will evolve its existing network rather than replace it.
- Substantial sunk assets, leases, or contracts constrain changes.
- A business case is needed that includes the one-time cost of change.
- Capital and organizational capacity limit how much can change per year.

#### Formulation with Existing Assets

Let $E\subseteq J$ be the set of existing facilities and $N=J\setminus E$ the set of new candidate sites. For each existing facility $j\in E$, introduce a binary $w_j=1$ if it is **retained** (kept open) and $w_j=0$ if it is **closed**. For new sites, $y_j=1$ means opened. A transition-aware objective is:

$$\min\; \underbrace{\sum_{j\in E} F_j\,w_j+\sum_{j\in N} F_j\,y_j}_{\text{ongoing fixed cost}}+\underbrace{\sum_{j\in E} C^{\text{close}}_j\,(1-w_j)}_{\text{closure cost}}+\underbrace{\sum_{j\in N} C^{\text{open}}_j\,y_j}_{\text{one-time opening cost}}+\underbrace{\sum_{i,j} c_{ij}\,d_i\,x_{ij}}_{\text{variable flow cost}}$$

Existing sites that remain open are not charged a build cost (it is sunk), while closed sites incur closure costs such as lease-break penalties, severance, asset write-off effects, and decommissioning. Capacity expansion at existing sites can be modeled with an integer or continuous expansion variable $e_j$ priced at $g_j$ per unit:

$$\sum_i d_i\,x_{ij}\le (K_j+e_j)\,(w_j) \quad (j\in E), \qquad 0\le e_j\le \bar e_j$$

where the last constraint caps feasible expansion at a site.

A brownfield study can also constrain *how much* of the network may change:

$$\sum_{j\in E}(1-w_j)\le M_{\text{close}} \qquad\text{and}\qquad \sum_{j\in N}y_j\le M_{\text{open}}$$

Such budgets express organizational or capital limits on the number of simultaneous moves.

#### Transition (One-Time) Costs

The central modeling difference in brownfield studies is explicit one-time costs, which must be reconciled with annual run-rate costs. A common approach is to compare options using **net present value (NPV)** over the study horizon $T$ at discount rate $r$:

$$\text{NPV}=\sum_{t=0}^{T}\frac{\text{Annual cost}_t}{(1+r)^t}+\text{One-time costs}$$

Typical one-time cost categories:

| Category | Examples |
| --- | --- |
| Closure | Lease termination fees, severance, asset impairment, environmental remediation |
| Opening | Fit-out, equipment, hiring, training, IT integration |
| Relocation | Moving inventory and equipment, duplicate operating costs during transition |
| Supplier transition | Re-qualification, tooling transfer, minimum-volume penalties, first-article inspection |
| Ramp-up inefficiency | Temporary productivity loss and elevated service risk while a new node stabilizes |

Treating one-time costs and annual savings on a consistent basis (NPV or payback) is critical. Comparing a one-time cost to a single year of savings, for example, misstates the economics.

#### Phased Roadmaps

Real transitions occur over multiple periods. A multi-period brownfield model adds a time index $t$, with decisions $y_{jt}$ and $w_{jt}$ and monotonic constraints that capture irreversibility, such as "once closed, a site stays closed" or "once opened, a site remains open for at least $L$ periods":

$$y_{jt}\ge y_{j,t-1}\;\;(\text{no re-closing within the horizon}),\qquad \sum_{t}\big(y_{jt}-y_{j,t-1}\big)^+\le 1$$

Additional multi-period constraints include:

- **Capital budget per period:** $\sum_j C^{\text{open}}_j\,\Delta y_{jt}\le B_t$.
- **Change capacity per period:** a maximum number of node transitions per quarter or year.
- **Lead times:** a site opened at $t$ is not available until $t+\ell_j$.
- **Dual-running period:** an old and a new node may both operate during transition to protect service.

#### Typical Brownfield Outputs

- The set of facilities to keep, close, expand, or newly open, with timing.
- Business case: one-time investment, annual savings, NPV, payback, and IRR.
- Impact on service, inventory, and risk metrics versus the baseline.
- Sequencing and dependencies (for example, "open site B before closing site A").

**Example**

Illustrative brownfield decision (annual figures in millions):

| Option | One-time cost | Annual run cost | Annual savings vs. baseline | Simple payback |
| --- | --- | --- | --- | --- |
| Baseline (no change) | 0 | 120 | 0 | n/a |
| Close DC-C, expand DC-A | 14 | 112 | 8 | 1.75 years |
| Close DC-C, open DC-D | 30 | 105 | 15 | 2.0 years |
| Greenfield target (full restructure) | 85 | 98 | 22 | 3.9 years |

Over a 10-year horizon at a 10% discount rate, the NPV of the annual savings of 8 is about 8 × 6.14 = 49.2 and of 15 is about 92.2, while 22 gives about 135.2. Subtracting one-time costs gives NPVs of roughly 35.2, 62.2, and 50.2 respectively. The middle option has the highest NPV, which illustrates that the unconstrained greenfield target is not necessarily the best economic path once transition cost is considered. (Annuity factor for 10 years at 10% is approximately 6.145; figures are illustrative.)

#### Strengths and Limitations

**Strengths**

- Produces actionable plans with a business case.
- Respects contracts, leases, and workforce realities.
- Quantifies the cost of change, which informs go or no-go decisions.

**Limitations**

- Path dependence can lock the network into a local optimum near the current design.
- Quality of the result depends on accurate transition-cost estimates, which are often the least reliable inputs.
- Excludes structurally different designs that might be better in the long run unless they are explicitly offered as candidates.

### The Cost of Legacy and Gap Analysis

The relationship between the two analyses is quantified through a **gap analysis**. Let $z_G$ be the greenfield optimal annual cost, $z_B$ the best brownfield (constrained) annual cost, and $z_0$ the cost of the current network (the status quo).

$$\text{Total improvement potential}=z_0-z_G$$



$$\text{Achievable improvement}=z_0-z_B$$



$$\text{Cost of legacy}=z_B-z_G \;\;\ge 0$$

The cost of legacy measures how much value is lost because of existing commitments and transition constraints. Because the brownfield feasible set is a subset of the greenfield feasible set (with one-time costs excluded from annual comparisons), $z_B\ge z_G$ when both are measured on the same annual-cost basis.

| Gap ratio | Interpretation |
| --- | --- |
| $z_B\approx z_G$ | Current footprint is already close to ideal, so incremental changes suffice |
| $z_0\gg z_B\approx z_G$ | Large, achievable savings from targeted changes |
| $z_0\gg z_B\gg z_G$ | Large theoretical savings, but heavily blocked by legacy; consider long-term contract and asset strategy |
| $z_0\approx z_G$ | Network is near-optimal; investigate service, risk, or flexibility rather than cost |

The legacy gap also helps prioritize **which constraints to relax**. A sensitivity analysis on each legacy constraint (for example, "what if the lease on site X were not binding?") shows the value of renegotiating or exiting specific commitments, turning an abstract gap into a ranked list of actions.

```mermaid
flowchart TD
    A["Define scope, horizon, and objectives"] --> B["Collect demand, cost, lane, and asset data"]
    B --> C["Baseline model: replicate current network and validate"]
    C --> D["Greenfield run: free all nodes and flows"]
    D --> E["Target-state benchmark and cost-vs-nodes curve"]
    C --> F["Brownfield runs: fix legacy assets, price transitions"]
    E --> G["Gap analysis: status quo vs. brownfield vs. greenfield"]
    F --> G
    G --> H["Scenario and sensitivity testing"]
    H --> I{"Business case positive after one-time costs?"}
    I -->|"Yes"| J["Phased roadmap with sequencing and budgets"]
    I -->|"No"| K["Relax constraints or refine candidate set"]
    K --> F
    J --> L["Implement, monitor, and re-baseline"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img">
<title>Cost Gap Between Status Quo, Brownfield, and Greenfield (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Cost Gap Between Status Quo, Brownfield, and Greenfield (svg_diagram)</text>
<text x="380" y="44" text-anchor="middle" font-size="12" fill="currentColor">Illustrative annual network cost (millions)</text>
<line x1="90" y1="60" x2="90" y2="220" stroke="currentColor" stroke-width="2" />
<line x1="90" y1="220" x2="700" y2="220" stroke="currentColor" stroke-width="2" />
<rect x="150" y="76" width="110" height="144" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-width="2" />
<text x="205" y="96" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">120</text>
<text x="205" y="240" text-anchor="middle" font-size="12" fill="currentColor">Status quo</text>
<rect x="320" y="94" width="110" height="126" fill="currentColor" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<text x="375" y="114" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">105</text>
<text x="375" y="240" text-anchor="middle" font-size="12" fill="currentColor">Brownfield</text>
<rect x="490" y="102" width="110" height="118" fill="currentColor" fill-opacity="0.45" stroke="currentColor" stroke-width="2" />
<text x="545" y="122" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">98</text>
<text x="545" y="240" text-anchor="middle" font-size="12" fill="currentColor">Greenfield</text>
<line x1="270" y1="76" x2="310" y2="76" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<line x1="270" y1="94" x2="310" y2="94" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<text x="292" y="70" text-anchor="middle" font-size="11" fill="currentColor">achievable: 15</text>
<line x1="440" y1="94" x2="480" y2="94" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<line x1="440" y1="102" x2="480" y2="102" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<text x="462" y="88" text-anchor="middle" font-size="11" fill="currentColor">legacy: 7</text>
</svg>

### Hybrid Approaches

#### Partial Greenfield (Constrained Greenfield)

Rather than ignoring all existing assets, a partial greenfield allows each existing site to be *optionally* retained at its sunk-cost economics while also allowing new candidates. This is formally the brownfield model with zero (or low) closure penalties, and it answers "which of our current sites deserve to stay in a world where changing is cheap?" Running the brownfield model with closure and relocation costs scaled by a factor $\kappa\in[0,1]$ traces a continuum from greenfield ($\kappa=0$) to full brownfield ($\kappa=1$):

$$\min \;\; \text{(ongoing cost)} + \kappa\cdot\text{(one-time transition costs)}$$

Plotting the resulting design against $\kappa$ shows which structural changes are robust (they appear even when change is expensive) and which are marginal.

#### Anchor-and-Expand

Identify the "anchor" nodes that appear in every reasonable design (greenfield, partial greenfield, and brownfield), lock them in as no-regret, and focus detailed analysis on the contested remainder. This reduces model size and focuses organizational attention.

#### Greenfield for Tiers, Brownfield for Others

In multi-tier networks, tiers differ in flexibility. A common pattern:

| Tier | Typical treatment | Reason |
| --- | --- | --- |
| Customer-facing DCs | Brownfield or partial greenfield | Short leases, relatively cheap to change |
| Tier-1 assembly plants | Brownfield with explicit change options | Heavy capital, workforce, and customer qualification |
| Tier-2 component suppliers | Mixed; greenfield for new sourcing categories | Contracts and tooling are partly changeable |
| Tier-3 raw materials | Constrained by geography and resource availability | Limited alternatives |

### Implementation Workflow

1. **Frame the study.** Define scope (echelons, product families, geographies), planning horizon, objective (cost, service, risk, emissions), and decision rights.
2. **Collect and validate data.** Demand by location and period, lane rates, facility fixed and variable costs, capacities, current contracts and lease terms, and transition cost estimates.
3. **Build and calibrate the baseline.** Replicate the current network in the model and reconcile modeled cost and flows against actuals. A baseline that does not match reality undermines every later result.
4. **Run greenfield.** Generate candidate sites, solve, sweep the number of facilities, and examine the flat region and service tradeoffs.
5. **Run brownfield.** Fix legacy assets, add transition costs, and solve. Run multiple variants: no change, minimal change, moderate change, and aggressive change.
6. **Perform gap analysis.** Quantify $z_0$, $z_B$, $z_G$ and rank the legacy constraints by value of relaxation.
7. **Stress test.** Evaluate leading options under scenarios and sensitivities (demand, freight, tariffs, disruptions) so that the roadmap is robust rather than tuned to a single forecast.
8. **Build the roadmap.** Sequence moves under budget and capacity limits, define decision gates, and quantify NPV, payback, and risk.
9. **Govern and re-baseline.** Re-run as assumptions change, and track realized savings against the plan.

### Implementation in Python

The script below solves a small multi-site example in three modes: a greenfield run (all candidate sites free, no sunk assets), a brownfield run (existing sites with closure costs, new sites with opening costs), and a gap analysis. It uses PuLP with the bundled CBC solver. Values are illustrative. Solver behavior, runtime, and exact solutions can vary by solver, version, and platform.

```python
import pulp

# --- Data (illustrative) ---------------------------------------------------
customers = {"C1": 60, "C2": 80, "C3": 50, "C4": 90, "C5": 70, "C6": 55}  # demand
# site: (annual fixed cost, capacity, exists_today, one-time open cost, one-time close cost)
sites = {
    "S_A": (22.0, 200, True,  0.0,  9.0),
    "S_B": (20.0, 180, True,  0.0,  7.0),
    "S_C": (24.0, 220, True,  0.0, 12.0),
    "S_D": (18.0, 200, False, 15.0, 0.0),
    "S_E": (21.0, 230, False, 18.0, 0.0),
}
# unit shipping cost matrix (site -> customer)
ship = {
    "S_A": {"C1": 1.0, "C2": 2.0, "C3": 3.0, "C4": 4.0, "C5": 5.0, "C6": 4.5},
    "S_B": {"C1": 3.0, "C2": 1.0, "C3": 2.0, "C4": 3.0, "C5": 4.0, "C6": 3.5},
    "S_C": {"C1": 5.0, "C2": 3.5, "C3": 1.0, "C4": 2.0, "C5": 3.0, "C6": 2.5},
    "S_D": {"C1": 4.5, "C2": 3.0, "C3": 2.5, "C4": 1.0, "C5": 1.5, "C6": 2.0},
    "S_E": {"C1": 2.0, "C2": 1.5, "C3": 3.5, "C4": 4.5, "C5": 1.0, "C6": 1.5},
}
HORIZON = 5          # years used to annualize one-time costs
SHIP_SCALE = 0.1     # converts unit cost * volume into annual cost units


def solve(mode, kappa=1.0):
    """
    mode = 'greenfield': every site is a free candidate; no one-time costs, no sunk assets.
    mode = 'brownfield': existing sites pay a closure cost if closed; new sites pay opening cost.
    kappa scales one-time costs (0 -> greenfield-like, 1 -> full brownfield).
    """
    m = pulp.LpProblem(f"network_{mode}", pulp.LpMinimize)
    open_ = pulp.LpVariable.dicts("open", sites, cat="Binary")
    x = pulp.LpVariable.dicts("x", (sites, customers), lowBound=0)

    obj = []
    for s, (fixed, cap, exists, c_open, c_close) in sites.items():
        obj.append(fixed * open_[s])
        if mode == "brownfield":
            if exists:
                obj.append((kappa * c_close / HORIZON) * (1 - open_[s]))   # closing penalty
            else:
                obj.append((kappa * c_open / HORIZON) * open_[s])          # opening cost
    obj.append(SHIP_SCALE * pulp.lpSum(ship[s][c] * x[s][c] for s in sites for c in customers))
    m += pulp.lpSum(obj)

    for c, d in customers.items():
        m += pulp.lpSum(x[s][c] for s in sites) == d
    for s, (_, cap, *_rest) in sites.items():
        m += pulp.lpSum(x[s][c] for c in customers) <= cap * open_[s]

    m.solve(pulp.PULP_CBC_CMD(msg=False))
    chosen = sorted(s for s in sites if open_[s].value() > 0.5)
    return chosen, pulp.value(m.objective)


def status_quo_cost():
    """Cost of running only the existing sites, flows re-optimized."""
    existing = {s for s, v in sites.items() if v[2]}
    m = pulp.LpProblem("status_quo", pulp.LpMinimize)
    x = pulp.LpVariable.dicts("x", (sorted(existing), customers), lowBound=0)
    m += pulp.lpSum(sites[s][0] for s in existing) + SHIP_SCALE * pulp.lpSum(
        ship[s][c] * x[s][c] for s in existing for c in customers
    )
    for c, d in customers.items():
        m += pulp.lpSum(x[s][c] for s in existing) == d
    for s in existing:
        m += pulp.lpSum(x[s][c] for c in customers) <= sites[s][1]
    m.solve(pulp.PULP_CBC_CMD(msg=False))
    return pulp.value(m.objective)


z0 = status_quo_cost()
g_sites, zG = solve("greenfield")
b_sites, zB = solve("brownfield", kappa=1.0)

print(f"Status quo (existing sites only): cost={z0:8.2f}")
print(f"Greenfield  sites={g_sites}  cost={zG:8.2f}")
print(f"Brownfield  sites={b_sites}  cost={zB:8.2f}  (annualized one-time costs included)")
print(f"Total improvement potential (z0 - zG): {z0 - zG:6.2f}")
print(f"Achievable improvement      (z0 - zB): {z0 - zB:6.2f}")
print(f"Cost of legacy              (zB - zG): {zB - zG:6.2f}")

# Sweep kappa: how does the design morph as change becomes cheaper or dearer?
print("\nkappa sweep (scale on one-time transition costs):")
for k in [0.0, 0.5, 1.0, 2.0, 4.0]:
    chosen, cost = solve("brownfield", kappa=k)
    print(f"  kappa={k:3.1f}  sites={chosen}  cost={cost:8.2f}")
```

Notes for adapting the script:

- The status quo cost is computed with the existing sites only. If the current network could not meet all demand, that LP would be infeasible, and a shortage variable with a penalty should be added.
- One-time costs are annualized by dividing by `HORIZON`, a simplification. A multi-period NPV model with discounting is more accurate for real business cases.
- The brownfield closure cost is applied through `(1 - open_[s])`, which is linear and valid because `open_[s]` is binary.
- A $\kappa$ sweep of this kind is a practical way to see which structural changes survive when transition is expensive.
- In practice, greenfield candidate sets contain hundreds of sites, so commercial solvers, Lagrangian relaxation, or heuristics (for example, greedy add and drop, or location-allocation) are often used for scale.

### Greenfield and Brownfield in Tiered Structures

#### Supplier-Tier Considerations

Network design in tiered supply chains extends beyond warehouses and plants:

- **Tier-1 supplier base:** brownfield treatment is typical because of qualification, tooling, and quality certification. A greenfield view is useful to identify what an ideal supplier footprint would be and to inform sourcing strategy for new products.
- **Tier-2 and Tier-3 visibility:** limited visibility into sub-tier suppliers makes both modes harder. Unknown shared dependencies can undermine a design that appears diversified.
- **Contractual lock-in:** minimum purchase commitments, tooling ownership, and exclusivity clauses are legacy constraints that should be modeled explicitly as part of the brownfield baseline.
- **Qualification lead time:** switching a Tier-1 supplier can require months of validation, and automotive, aerospace, and medical products can require far longer. This lead time belongs in the multi-period model as a delay between decision and availability.

#### Interactions Across Tiers

Changing one tier shifts the economics of others. Moving an assembly plant changes which Tier-2 suppliers are best placed, and consolidating Tier-2 sourcing can shift where Tier-1 plants should sit. Joint (integrated) optimization across tiers captures these interactions, while sequential optimization (design one tier, then the next) is simpler but can produce suboptimal outcomes. Integrated models are larger, so analysts often use a hybrid: integrated modeling for the core structure and sequential refinement for detail.

#### Resilience and Risk Considerations

Greenfield optimization on cost alone tends to concentrate activity in the lowest-cost locations, which can increase exposure to regional disruption. Brownfield footprints often include "inefficient" redundancy that happens to have resilience value. Good practice is to include risk in both modes:

- Add disruption scenarios (node loss, regional events, hidden shared suppliers) and evaluate each design with fixed structure and re-optimized flows.
- Include constraints such as a maximum share of volume per region or per supplier, or require dual sourcing for critical components.
- Report the cost of resilience as the cost difference between the cost-only optimum and the risk-constrained optimum.

### Data and Modeling Considerations

| Area | Greenfield emphasis | Brownfield emphasis |
| --- | --- | --- |
| Demand | Long-horizon projections, growth by region | Near-term forecast, current volumes |
| Facility costs | Build or lease benchmarks for candidate sites, scale economies | Actual costs of existing sites, lease terms, expansion options |
| Transportation | Lane rate benchmarks for lanes that do not exist yet | Contracted rates, carrier commitments |
| Transition costs | Usually excluded or minimal | Central: closure, relocation, ramp-up, dual-running |
| Capacity | Selectable size options | Fixed existing capacity plus defined expansion options |
| Labor | Regional wage and availability benchmarks | Existing workforce, severance, retraining |

Data-quality guidance:

- **Calibrate first.** Validate the baseline model against actual cost and flow data before running alternatives. A mismatch exceeding a few percent usually indicates missing cost elements or a lane or capacity error.
- **Treat transition-cost estimates as ranges.** Run sensitivity on closure and ramp-up costs, since they are often uncertain and frequently underestimated.
- **Aggregate carefully.** Aggregating customers or SKUs reduces model size but can distort transport costs. Test that results are stable under different aggregation levels.
- **Avoid false precision in site-level inputs** for candidate locations that have not been surveyed.

### Decision Criteria and Evaluation Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Annual total landed cost | Fixed + variable + transport + inventory + duties | Primary economic comparison |
| NPV of the transition | Discounted savings minus one-time costs | Business case for brownfield moves |
| Payback period | One-time cost divided by annual savings | Capital prioritization |
| Service coverage | Share of demand within target lead time | Service tradeoff |
| Resilience metrics | Time-to-survive, worst-case unmet demand, regional concentration | Risk |
| Emissions | Transport and facility CO2e | Sustainability objectives |
| Implementation risk | Number and complexity of simultaneous moves | Feasibility |

A recommended practice is to present three or four designs side by side (status quo, minimal-change brownfield, target brownfield, and greenfield benchmark) rather than a single "optimal" answer. This enables decision-makers to weigh cost, risk, and organizational capacity explicitly.

### Common Pitfalls

- **Presenting the greenfield result as a recommendation.** It is a benchmark. Without transition costs and feasibility checks, it is not an implementation plan.
- **Narrow candidate sets.** A brownfield study that offers no new sites can only reshuffle the status quo, and a greenfield study with a thin candidate set understates potential.
- **Underestimating transition costs.** One-time costs, ramp-up inefficiency, service dips, and management bandwidth are routinely under-budgeted, which makes moves look better than they will be.
- **Ignoring dual-running periods.** During transitions, both old and new nodes often operate, so costs temporarily rise above both steady states.
- **Comparing annual and one-time costs inconsistently.** Use NPV or payback with a consistent horizon and discount rate.
- **Skipping baseline calibration.** An unvalidated baseline can make improvements an artifact of modeling errors.
- **Optimizing on a single forecast.** Networks live for years. Test designs under scenarios and sensitivities before committing.
- **Overlooking lock-in and path dependence.** A sequence of individually sensible brownfield moves can lead away from the better long-term structure. Periodically re-run a greenfield benchmark to check direction.
- **Ignoring non-cost constraints.** Labor availability, permitting time, customer qualification, and organizational capacity can dominate cost in practice.

### Worked Mini Case

A manufacturer serves three regions through three existing distribution centers (DC-A, DC-B, DC-C) with an annual network cost of 120 (millions). Demand has shifted toward one region, and DC-C is poorly located.

1. **Baseline calibration.** The model reproduces the 120 total within 2%, accepted as adequate.
2. **Greenfield run.** The unconstrained solution uses four DCs at different locations and costs 98. The cost curve is flat between three and four sites, so the target is "three to four DCs, with one near the shifted demand."
3. **Brownfield run (minimal change).** Closing DC-C and expanding DC-A costs 14 one-time and reduces annual cost to 112.
4. **Brownfield run (moderate change).** Closing DC-C and opening DC-D near the shifted demand costs 30 one-time and reduces annual cost to 105.
5. **Gap analysis.** $z_0=120$, $z_B=105$, $z_G=98$. The achievable improvement is 15, the total potential is 22, and the cost of legacy is 7. A sensitivity on legacy constraints shows that most of the remaining 7 comes from a long lease on DC-B, so renegotiating that lease at its next break point is flagged as a follow-up action.
6. **Scenario stress test.** Under a "regional blocs" scenario with high cross-region tariffs, the moderate-change design retains its advantage, while the minimal-change design degrades. The moderate design is recommended, with a signpost (tariff announcements) that would trigger evaluation of an additional regional node.
7. **Roadmap.** Open DC-D in year 1, run DC-C and DC-D in parallel for two quarters, close DC-C, and review the lease strategy for DC-B ahead of its break point.

**Key Points**

- Greenfield analysis produces an unconstrained target-state benchmark. Brownfield analysis produces an implementable, costed path that respects existing assets and contracts.
- The gap between them, the **cost of legacy**, together with sensitivity on each legacy constraint, identifies which commitments are worth renegotiating or exiting.
- Brownfield models must include one-time transition costs and be evaluated with NPV or payback, not annual cost alone.
- Hybrid methods (partial greenfield with a $\kappa$ sweep, anchor-and-expand, tier-specific treatment) bridge the two and reveal which structural changes are robust.
- In tiered structures, supplier qualification lead times, contractual lock-in, sub-tier visibility, and cross-tier interactions strongly shape what is feasible.
- Always calibrate the baseline, stress test candidate designs under scenarios, and present multiple options rather than a single optimum.

**Conclusion**

Greenfield and brownfield analyses are complementary lenses on the same network design problem. The greenfield lens reveals what the network could be and sets a benchmark that exposes structural inefficiency. The brownfield lens converts that insight into a sequence of affordable, feasible moves with a business case grounded in transition costs. Their difference quantifies the price of history and points to the commitments worth renegotiating. Strong studies run both, calibrate against actual performance, test results against uncertain futures, and present decision-makers with a small set of costed alternatives. Applied across tiers, they also force explicit treatment of supplier lock-in, qualification lead times, and hidden dependencies that often determine whether a theoretically attractive network can actually be built.

**Related Topics**

- Capacitated facility location and multi-echelon network optimization models
- Multi-period and phased network transformation planning
- Net present value, payback, and real-options valuation of network moves
- Total cost of ownership and total landed cost modeling
- Scenario planning, sensitivity analysis, and robust design
- Center-of-gravity, p-median, and location-allocation heuristics
- Supplier qualification, tooling transfer, and sourcing transition planning
- Lease, contract, and asset exit strategy
- Resilience metrics and risk-constrained network design
- Sustainability-aware network design (emissions-constrained optimization)