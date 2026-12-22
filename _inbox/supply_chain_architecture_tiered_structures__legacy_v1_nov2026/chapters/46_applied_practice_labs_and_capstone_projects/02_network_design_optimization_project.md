## Network Design Optimization Project


**Supply chain network design** is the strategic decision of how many facilities a supply chain should have, where they should be, how large they should be, which role each plays, and how product should flow through the tiers between suppliers and customers. This capstone project walks through the full cycle: frame the problem, assemble and calibrate data, formulate and solve a mixed-integer linear program (MILP), stress-test the result against disruptions and cost shifts, and turn the findings into a decision-ready recommendation.

**Key Points**

- Network design couples discrete decisions (open or close a facility) with continuous flows (how much moves along each lane). The discrete part makes the problem hard and also makes it valuable.
- The cost-optimal network for average conditions is often fragile. A design evaluated only on the base case can look cheap and fail badly in a disruption.
- Model outputs depend on penalties and assumptions as much as on data. A shortage penalty that is too low makes the optimizer "choose" to leave demand unserved.
- Always report slack, unmet demand, and solver gap alongside the objective value. A low cost with hidden unmet demand is not a valid design.
- The project deliverable is a recommendation with a business case and sensitivity evidence, not a solver printout.

### Project Overview

| Item | Description |
| --- | --- |
| Scenario | A manufacturer with candidate plants and distribution centers (DCs) serving regional customer zones (a synthetic instance with fictional sites) |
| Decision | Which plants and DCs to operate, and how to route flows plant → DC → customer |
| Objective | Minimize total annual cost (fixed, production, transport, handling, shortage) subject to capacity and service limits |
| Duration | About 12–16 hours of lab time, or a multi-week capstone with real data |
| Prerequisites | Linear programming basics, binary variables, Python, and comfort with cost accounting |
| Tools | Python with SciPy's `milp` (HiGHS solver backend); alternatives include OR-Tools, Pyomo, PuLP, and commercial solvers |
| Deliverables | Framing memo, data book, calibrated baseline, optimized network, sensitivity and scenario report, implementation roadmap |

**Learning objectives**

1. Express a multi-echelon design problem as a fixed-charge MILP.
2. Calibrate a baseline model against current costs and flows before optimizing.
3. Interpret solver output, including slack variables and optimality gap.
4. Quantify the cost of resilience using scenario-based (two-stage) models.
5. Present a recommendation with trade-offs, risks, and a phased transition plan.

### Foundations

**Echelons and tiers.** An *echelon* is a stage of the physical network (supplier, plant, DC, customer). A *tier* in supplier terminology counts contractual distance from the focal firm (Tier 1 sells directly to the manufacturer, Tier 2 sells to Tier 1). A network design model usually covers the echelons the firm controls (plants, DCs) and takes the supplier tier as a source of inbound cost, capacity, or sourcing constraints.

**Cost components**

| Component | Behavior | Examples |
| --- | --- | --- |
| Fixed facility cost | Incurred if the site is open, independent of volume | Lease, overhead, minimum staffing |
| Variable production cost | Proportional to units made | Labor, materials, energy |
| Inbound transport | Per unit per distance, plant to DC | Line-haul freight |
| Outbound transport | Per unit per distance, DC to customer | Delivery |
| Handling | Per unit through a DC | Receiving, picking, shipping |
| Inventory | Cycle and safety stock; depends on number of stocking points | Carrying cost, obsolescence |
| Shortage | Penalty for unmet demand | Lost margin, expediting, contractual penalties |

**Fixed-charge structure.** A facility's capacity is available only if its binary open variable equals one. This linking constraint (capacity times a binary) is what makes the model a MILP. The **LP relaxation** replaces the binaries with continuous values between 0 and 1, which gives a lower bound on cost. The difference between the best integer solution and the bound is the **optimality gap**.

**Risk pooling and the square-root law.** If demands at stocking points are independent and similar, consolidating $n$ stocking points into one reduces required safety stock by a factor of about $\sqrt{n}$. For safety stock $SS = z\sigma\sqrt{L}$, where $z$ is the service-level factor, $\sigma$ the per-period demand standard deviation, and $L$ the replenishment lead time:

$$\frac{SS_{pooled}}{SS_{separate}} = \frac{z\sqrt{n}\,\sigma\sqrt{L}}{n\,z\,\sigma\sqrt{L}} = \frac{1}{\sqrt{n}}$$

**Example**

Four DCs each face weekly demand variability $\sigma = 100$ units, with $L = 4$ weeks and $z = 1.65$. Each holds $1.65 \times 100 \times 2 = 330$ units, so the total is 1,320. A single pooled DC faces $\sigma = \sqrt{4 \times 100^2} = 200$ and holds $1.65 \times 200 \times 2 = 660$, a 50% reduction. Pooling lowers inventory but lengthens delivery distance, which is the core network design trade-off. The law assumes independent demand and ignores correlation and capacity limits [Inference: real reductions are usually smaller].

```mermaid
flowchart LR
    S["Tier-1 suppliers: material inputs"] --> PL["Plants: open or close, capacity"]
    PL --> DC["Distribution centers: open or close, throughput"]
    DC --> CU["Customer zones: demand and service radius"]
    SC["Disruption and demand scenarios"] -.-> PL
    SC -.-> DC
    SC -.-> CU
```

### Project Workflow

```mermaid
flowchart TD
    A["1. Frame: objectives, scope, service targets"] --> B["2. Collect and clean data"]
    B --> C["3. Build baseline model and calibrate"]
    C --> D["4. Optimize the base-case network"]
    D --> E["5. Sensitivity and scenario analysis"]
    E --> F["6. Robust design and trade-off selection"]
    F --> G["7. Roadmap and business case"]
    G --> H["8. Monitor and re-optimize"]
    C -->|"baseline mismatch"| B
    E -->|"model gap or data issue"| B
    H --> A
```

| Phase | Activities | Output |
| --- | --- | --- |
| 1. Frame | Define the question (cost reduction, growth, resilience), candidate sites, service targets, time horizon | Scope memo with decision criteria |
| 2. Data | Gather demand, costs, capacities, lanes, distances; cluster customers | Data book with sources and assumptions |
| 3. Baseline | Model the current network and compare to actual cost and flows | Calibrated baseline with reconciliation |
| 4. Optimize | Solve the base case and inspect flows, slack, and gap | Candidate network |
| 5. Sensitivity | Vary service radius, transport rates, demand, capacities, penalties | Tornado and threshold analysis |
| 6. Robustness | Add disruption and demand scenarios; compare designs | Resilient network and price of robustness |
| 7. Roadmap | Transition costs, phasing, risks, governance | Business case and implementation plan |
| 8. Monitor | Track KPIs, refresh data, re-optimize on triggers | Maintenance plan |

### Data Requirements and Preparation

| Data | Typical Source | Preparation Notes |
| --- | --- | --- |
| Demand by customer zone | Order history, forecasts | Aggregate to zones; use multi-year averages; separate trend from noise |
| Facility fixed and variable costs | Finance, plant reports | Separate truly fixed from step-fixed costs; include lease terms |
| Capacities | Operations | Use practical capacity, not nameplate |
| Transport rates and lanes | Carrier contracts, freight invoices | Convert to rate per unit per distance; check minimums and surcharges |
| Distances and transit times | Mapping tools | Use road distances, not straight-line, for real projects |
| Service requirements | Contracts, sales | Translate into radius or lead-time limits |
| Disruption data | Risk assessments | Estimate outage probabilities and durations [Unverified: often poorly documented] |

**Customer aggregation.** Grouping many ship-to points into zones reduces model size. Aggregation introduces error that grows as zones get coarser, and a commonly cited rule of thumb is that a few hundred well-chosen zones keep distortion small [Unverified: rule of thumb, results vary with geography and demand density].

**Calibration.** Before optimizing, reproduce the current network's costs and flows in the model. Accept the baseline only when it matches actual cost within a tolerance agreed with finance (a few percent is a common target) [Inference: tolerance is a project convention]. Unexplained gaps usually reveal missing cost elements or rules the model does not capture.

### Mathematical Formulation

**Sets and parameters.** Let $P$ be candidate plants, $D$ candidate DCs, and $C$ customer zones. Let $f_p$ and $g_d$ be annual fixed costs, $K_p$ and $H_d$ capacities, $c_p$ unit production cost, $h_d$ unit handling cost, $\delta_c$ annual demand, $\ell$ distance, $L_{max}$ the service radius, and $t_{pd} = r_{in}\,\ell_{pd}$ and $t_{dc} = r_{out}\,\ell_{dc}$ transport costs per unit.

**Decision variables.** $y_p, z_d \in \{0,1\}$ indicate open facilities. $x_{pd} \ge 0$ is flow from plant to DC, and $w_{dc} \ge 0$ is flow from DC to customer zone.

**Base model**

$$\min \; \sum_{p \in P} f_p y_p + \sum_{d \in D} g_d z_d + \sum_{p,d} (c_p + t_{pd})\,x_{pd} + \sum_{d,c} (h_d + t_{dc})\,w_{dc}$$

subject to

$$\sum_{d} w_{dc} = \delta_c \quad \forall c \in C$$



$$\sum_{p} x_{pd} = \sum_{c} w_{dc} \quad \forall d \in D$$



$$\sum_{d} x_{pd} \le K_p\, y_p \quad \forall p \in P$$



$$\sum_{c} w_{dc} \le H_d\, z_d \quad \forall d \in D$$



$$w_{dc} = 0 \quad \text{whenever } \ell_{dc} > L_{max}$$

**Scenario-based (two-stage) model.** Location decisions $y_p, z_d$ are made before the scenario is known. Flows are scenario-specific recourse. With scenario probabilities $\pi_s$, capacity multipliers $\kappa^s$, demand multiplier $\mu^s$, unmet demand $u^s_c$, and shortage penalty $\theta$:

$$\min \; \sum_p f_p y_p + \sum_d g_d z_d + \sum_s \pi_s \Big[ \sum_{p,d} (c_p + t_{pd})\,x^s_{pd} + \sum_{d,c} (h_d + t_{dc})\,w^s_{dc} + \theta \sum_c u^s_c \Big]$$

with $\sum_d w^s_{dc} + u^s_c = \mu^s \delta_c$, $\sum_d x^s_{pd} \le K_p \kappa^s_p\, y_p$, and $\sum_c w^s_{dc} \le H_d \kappa^s_d\, z_d$.

**Common extensions**

- **Supplier tier.** Add flows $q_{sp}$ from supplier $s$ to plant $p$ with material ratio $\beta_p$: $\sum_s q_{sp} = \beta_p \sum_d x_{pd}$. To enforce dual sourcing, cap any supplier's share: $q_{sp} \le \alpha \sum_{s'} q_{s'p}$ with $\alpha$ such as 0.6. Add country or region caps to limit geographic concentration.
- **Single sourcing.** Replace $w_{dc}$ with a binary assignment $a_{dc}$ when each customer must be served by one DC.
- **Inventory.** Safety stock at DC $d$ is $z_\alpha\sqrt{L\,V_d}$, where $V_d$ is the demand variance assigned to the DC. This is nonlinear, so models use conic reformulations or piecewise-linear approximations.
- **Carbon and duties.** Add emissions per lane as a budget constraint or priced cost, and add tariffs or duty costs to cross-border lanes.
- **Multi-period.** Add time indices to model phased openings and closures with transition costs.

### Illustrative Instance

All costs are in thousands of dollars per year ($K), flows are in thousand units (kunits) per year, and coordinates are in km. Inbound transport costs $0.010K per kunit per km, outbound costs $0.020K per kunit per km, and the shortage penalty is $60K per kunit ($60 per unit).

| Plant | (x, y) | Fixed ($K) | Capacity (kunits) | Production ($K per kunit) |
| --- | --- | --- | --- | --- |
| P1 | (100, 100) | 900 | 600 | 20 |
| P2 | (400, 300) | 700 | 500 | 24 |
| P3 | (700, 150) | 850 | 550 | 18 |

| DC | (x, y) | Fixed ($K) | Capacity (kunits) | Handling ($K per kunit) |
| --- | --- | --- | --- | --- |
| D1 | (200, 250) | 300 | 400 | 2.0 |
| D2 | (350, 100) | 250 | 350 | 2.0 |
| D3 | (500, 350) | 320 | 450 | 2.0 |
| D4 | (650, 300) | 280 | 400 | 2.0 |

| Customer zone | (x, y) | Demand (kunits) |
| --- | --- | --- |
| C1 | (150, 350) | 120 |
| C2 | (300, 200) | 150 |
| C3 | (450, 150) | 100 |
| C4 | (550, 400) | 130 |
| C5 | (700, 350) | 110 |
| C6 | (750, 100) | 90 |

Total demand is 700 kunits. The deterministic model has 49 variables (7 binary). The four-scenario model has 175 variables (7 binary), since each scenario adds 42 flow and unmet-demand variables.

### Practical Implementation

The script below formulates and solves the two-echelon model with SciPy's `milp`, then runs the sensitivity and scenario analyses. Results are for this synthetic instance, and solver behavior can vary across SciPy and solver versions.

```python
import math
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds
from scipy.sparse import lil_matrix

# Costs in $K per year; flows in thousand units (kunits) per year; distances in km
PLANTS = {"P1": (100, 100, 900, 600, 20), "P2": (400, 300, 700, 500, 24),
          "P3": (700, 150, 850, 550, 18)}          # x, y, fixed, capacity, unit prod cost
DCS = {"D1": (200, 250, 300, 400, 2.0), "D2": (350, 100, 250, 350, 2.0),
       "D3": (500, 350, 320, 450, 2.0), "D4": (650, 300, 280, 400, 2.0)}  # x, y, fixed, capacity, handling
CUST = {"C1": (150, 350, 120), "C2": (300, 200, 150), "C3": (450, 150, 100),
        "C4": (550, 400, 130), "C5": (700, 350, 110), "C6": (750, 100, 90)}  # x, y, demand
RATE_IN, RATE_OUT, SHORT_PEN = 0.010, 0.020, 60.0
P, D, C = list(PLANTS), list(DCS), list(CUST)


def dist(a, b):
    return math.hypot(a[0] - b[0], a[1] - b[1])


def solve(scen, max_km=350, rate_mult=1.0, fix_y=None, fix_z=None, short_pen=SHORT_PEN):
    """Two-echelon fixed-charge design; scen = [(prob, demand_mult, plant_cap_mult, dc_cap_mult)]."""
    nP, nD, nC, nS = len(P), len(D), len(C), len(scen)
    per = nP * nD + nD * nC + nC
    base = nP + nD
    ix = lambda s, p, d: base + s * per + P.index(p) * nD + D.index(d)
    iw = lambda s, d, c: base + s * per + nP * nD + D.index(d) * nC + C.index(c)
    iu = lambda s, c: base + s * per + nP * nD + nD * nC + C.index(c)
    n = base + nS * per
    cost, lb, ub, integ = np.zeros(n), np.zeros(n), np.full(n, np.inf), np.zeros(n)
    for k, p in enumerate(P):
        cost[k], integ[k], ub[k] = PLANTS[p][2], 1, 1
        if fix_y: lb[k] = ub[k] = fix_y[p]
    for k, d in enumerate(D):
        cost[nP + k], integ[nP + k], ub[nP + k] = DCS[d][2], 1, 1
        if fix_z: lb[nP + k] = ub[nP + k] = fix_z[d]
    for s, (pr, dm, pcm, dcm) in enumerate(scen):
        for p in P:
            for d in D:
                cost[ix(s, p, d)] = pr * (PLANTS[p][4] + rate_mult * RATE_IN * dist(PLANTS[p][:2], DCS[d][:2]))
        for d in D:
            for c in C:
                dd = dist(DCS[d][:2], CUST[c][:2])
                cost[iw(s, d, c)] = pr * (DCS[d][4] + rate_mult * RATE_OUT * dd)
                if dd > max_km:
                    ub[iw(s, d, c)] = 0
        for c in C:
            cost[iu(s, c)] = pr * short_pen
    A, lo, hi, r = lil_matrix((nS * (nC + 2 * nD + nP), n)), [], [], 0
    for s, (pr, dm, pcm, dcm) in enumerate(scen):
        for c in C:                                   # demand (unmet allowed at a penalty)
            for d in D: A[r, iw(s, d, c)] = 1
            A[r, iu(s, c)] = 1
            lo.append(CUST[c][2] * dm); hi.append(CUST[c][2] * dm); r += 1
        for d in D:                                   # flow balance at DCs
            for p in P: A[r, ix(s, p, d)] = 1
            for c in C: A[r, iw(s, d, c)] = -1
            lo.append(0); hi.append(0); r += 1
        for k, p in enumerate(P):                     # plant capacity linked to open decision
            for d in D: A[r, ix(s, p, d)] = 1
            A[r, k] = -PLANTS[p][3] * pcm.get(p, 1.0)
            lo.append(-np.inf); hi.append(0); r += 1
        for k, d in enumerate(D):                     # DC capacity linked to open decision
            for c in C: A[r, iw(s, d, c)] = 1
            A[r, nP + k] = -DCS[d][3] * dcm.get(d, 1.0)
            lo.append(-np.inf); hi.append(0); r += 1
    res = milp(cost, constraints=LinearConstraint(A.tocsr()[:r], lo, hi),
               integrality=integ, bounds=Bounds(lb, ub))
    if not res.success:
        return None
    v = res.x
    sol = {"obj": res.fun, "y": {p: round(v[k]) for k, p in enumerate(P)},
           "z": {d: round(v[nP + k]) for k, d in enumerate(D)}}
    sol["w"] = {(d, c): v[iw(0, d, c)] for d in D for c in C if v[iw(0, d, c)] > 1e-6}
    sol["x"] = {(p, d): v[ix(0, p, d)] for p in P for d in D if v[ix(0, p, d)] > 1e-6}
    sol["unmet"] = sum(v[iu(0, c)] for c in C)
    return sol


def open_list(sol):
    return [p for p in P if sol["y"][p]], [d for d in D if sol["z"][d]]


def breakdown(sol):
    fixed = sum(PLANTS[p][2] * sol["y"][p] for p in P) + sum(DCS[d][2] * sol["z"][d] for d in D)
    prod = sum(PLANTS[p][4] * q for (p, d), q in sol["x"].items())
    inb = sum(RATE_IN * dist(PLANTS[p][:2], DCS[d][:2]) * q for (p, d), q in sol["x"].items())
    outb = sum(RATE_OUT * dist(DCS[d][:2], CUST[c][:2]) * q for (d, c), q in sol["w"].items())
    hand = sum(DCS[d][4] * q for (d, c), q in sol["w"].items())
    return {"fixed": fixed, "production": prod, "inbound": inb, "outbound": outb, "handling": hand}


BASE = [(1.0, 1.0, {}, {})]
allopen = solve(BASE, fix_y={p: 1 for p in P}, fix_z={d: 1 for d in D})
opt = solve(BASE)
print("status quo (all open):", f"{allopen['obj']:,.0f}")
print("optimized:", open_list(opt), f"{opt['obj']:,.0f}",
      f"savings={allopen['obj'] - opt['obj']:,.0f} ({(allopen['obj'] - opt['obj']) / allopen['obj']:.1%})")
bd = breakdown(opt)
print({k: round(v) for k, v in bd.items()}, "total", round(sum(bd.values())))
print("DC -> customer flows:", {f"{d}-{c}": round(q) for (d, c), q in sorted(opt["w"].items())})

print("\nservice radius sensitivity")
for km in (500, 350, 300, 250, 200, 150):
    r = solve(BASE, max_km=km)
    print(f"  {km:3d} km: cost={r['obj']:,.0f} unmet={r['unmet']:.0f} {open_list(r)}")

print("\ntransport rate sensitivity")
for m in (0.5, 1.0, 2.0, 3.0):
    r = solve(BASE, rate_mult=m)
    print(f"  x{m}: {r['obj']:,.0f} {open_list(r)}")

SCEN = [(0.70, 1.0, {}, {}), (0.10, 1.0, {"P3": 0.0}, {}),
        (0.10, 1.0, {}, {"D4": 0.0}), (0.10, 1.2, {}, {})]
names = ["base", "P3 outage", "D4 outage", "demand +20%"]
rob = solve(SCEN)
print("\nrobust design:", open_list(rob))
for label, sol in (("deterministic", opt), ("robust", rob)):
    costs, tot = [], 0.0
    for sc in SCEN:
        r = solve([(1.0,) + sc[1:]], fix_y=sol["y"], fix_z=sol["z"])
        tot += sc[0] * r["obj"]
        costs.append(f"{r['obj']:,.0f}" + (f"+unmet {r['unmet']:.0f}" if r["unmet"] > 1e-6 else ""))
    print(f"  {label:13s}", dict(zip(names, costs)), f"expected={tot:,.0f}")

print("\nshortage-penalty sensitivity (robust design)")
for pen in (30, 60, 120, 240):
    r = solve(SCEN, short_pen=pen)
    print(f"  penalty {pen:3d}: {open_list(r)} E[cost]={r['obj']:,.0f}")
```

**Output**

```text
status quo (all open): 21,201
optimized: (['P1', 'P3'], ['D1', 'D4']) 20,144 savings=1,057 (5.0%)
{'fixed': 2330, 'production': 13200, 'inbound': 1173, 'outbound': 2041, 'handling': 1400} total 20144
DC -> customer flows: {'D1-C1': 120, 'D1-C2': 150, 'D1-C3': 30, 'D4-C3': 70, 'D4-C4': 130, 'D4-C5': 110, 'D4-C6': 90}

service radius sensitivity
  500 km: cost=20,144 unmet=0 (['P1', 'P3'], ['D1', 'D4'])
  350 km: cost=20,144 unmet=0 (['P1', 'P3'], ['D1', 'D4'])
  300 km: cost=20,144 unmet=0 (['P1', 'P3'], ['D1', 'D4'])
  250 km: cost=20,203 unmet=0 (['P1', 'P3'], ['D1', 'D2', 'D4'])
  200 km: cost=23,250 unmet=90 (['P1', 'P3'], ['D1', 'D2', 'D4'])
  150 km: cost=23,250 unmet=90 (['P1', 'P3'], ['D1', 'D2', 'D4'])

transport rate sensitivity
  x0.5: 18,484 (['P1', 'P3'], ['D1', 'D4'])
  x1.0: 20,144 (['P1', 'P3'], ['D1', 'D4'])
  x2.0: 23,343 (['P1', 'P3'], ['D1', 'D2', 'D4'])
  x3.0: 26,355 (['P1', 'P3'], ['D1', 'D2', 'D4'])

robust design: (['P1', 'P3'], ['D1', 'D3', 'D4'])
  deterministic {'base': '20,144', 'P3 outage': '25,180+unmet 100', 'D4 outage': '32,079+unmet 330', 'demand +20%': '25,148+unmet 40'} expected=22,342
  robust        {'base': '20,364', 'P3 outage': '25,183+unmet 100', 'D4 outage': '23,878+unmet 90', 'demand +20%': '23,907'} expected=21,552

shortage-penalty sensitivity (robust design)
  penalty  30: (['P3'], ['D2', 'D4']) E[cost]=20,449
  penalty  60: (['P1', 'P3'], ['D1', 'D3', 'D4']) E[cost]=21,552
  penalty 120: (['P1', 'P2', 'P3'], ['D1', 'D3', 'D4']) E[cost]=22,516
  penalty 240: (['P1', 'P2', 'P3'], ['D1', 'D3', 'D4']) E[cost]=23,596
```

### Results and Interpretation

#### Optimized Base-Case Network

The optimizer opens plants P1 and P3 and DCs D1 and D4, and closes P2, D2, and D3. P1 supplies 300 kunits to D1 and P3 supplies 400 kunits to D4, which follows from the production cost split (13,200 = 20 × 300 + 18 × 400) and the inbound cost total. Cost falls from 21,201 with every candidate open to 20,144, a saving of $1,057K or 5.0%.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 540" width="900" height="540" role="img" aria-labelledby="svgnd">
<title id="svgnd">Optimized Two-Echelon Network, Base Case (svg_diagram)</title>
<rect width="900" height="540" fill="#ffffff" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Optimized Two-Echelon Network, Base Case (svg_diagram)</text>
<line x1="150" y1="380" x2="250" y2="230" stroke="#1d4ed8" stroke-width="4" />
<line x1="750" y1="330" x2="700" y2="180" stroke="#1d4ed8" stroke-width="4" />
<line x1="250" y1="230" x2="200" y2="130" stroke="#6b7280" stroke-width="2" />
<line x1="250" y1="230" x2="350" y2="280" stroke="#6b7280" stroke-width="2" />
<line x1="250" y1="230" x2="500" y2="330" stroke="#6b7280" stroke-width="2" />
<line x1="700" y1="180" x2="500" y2="330" stroke="#6b7280" stroke-width="2" />
<line x1="700" y1="180" x2="600" y2="80" stroke="#6b7280" stroke-width="2" />
<line x1="700" y1="180" x2="750" y2="130" stroke="#6b7280" stroke-width="2" />
<line x1="700" y1="180" x2="800" y2="380" stroke="#6b7280" stroke-width="2" />
<rect x="136" y="366" width="28" height="28" fill="#bfdbfe" stroke="#1d4ed8" stroke-width="2" />
<rect x="736" y="316" width="28" height="28" fill="#bfdbfe" stroke="#1d4ed8" stroke-width="2" />
<rect x="436" y="166" width="28" height="28" fill="#ffffff" stroke="#9ca3af" stroke-width="2" stroke-dasharray="5 4" />
<polygon points="250,213 267,230 250,247 233,230" fill="#bbf7d0" stroke="#15803d" stroke-width="2" />
<polygon points="700,163 717,180 700,197 683,180" fill="#bbf7d0" stroke="#15803d" stroke-width="2" />
<polygon points="400,363 417,380 400,397 383,380" fill="#ffffff" stroke="#9ca3af" stroke-width="2" stroke-dasharray="5 4" />
<polygon points="550,113 567,130 550,147 533,130" fill="#ffffff" stroke="#9ca3af" stroke-width="2" stroke-dasharray="5 4" />
<circle cx="200" cy="130" r="10" fill="#fed7aa" stroke="#c2410c" stroke-width="2" />
<circle cx="350" cy="280" r="10" fill="#fed7aa" stroke="#c2410c" stroke-width="2" />
<circle cx="500" cy="330" r="10" fill="#fed7aa" stroke="#c2410c" stroke-width="2" />
<circle cx="600" cy="80" r="10" fill="#fed7aa" stroke="#c2410c" stroke-width="2" />
<circle cx="750" cy="130" r="10" fill="#fed7aa" stroke="#c2410c" stroke-width="2" />
<circle cx="800" cy="380" r="10" fill="#fed7aa" stroke="#c2410c" stroke-width="2" />
<g font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827" paint-order="stroke" stroke="#ffffff" stroke-width="3">
<text x="150" y="358" text-anchor="middle">P1</text>
<text x="750" y="308" text-anchor="middle">P3</text>
<text x="450" y="158" text-anchor="middle">P2 (closed)</text>
<text x="272" y="234">D1</text>
<text x="722" y="184">D4</text>
<text x="425" y="384">D2 (closed)</text>
<text x="575" y="134">D3 (closed)</text>
<text x="214" y="134">C1 (120)</text>
<text x="364" y="284">C2 (150)</text>
<text x="514" y="334">C3 (100)</text>
<text x="614" y="84">C4 (130)</text>
<text x="764" y="134">C5 (110)</text>
<text x="814" y="384">C6 (90)</text>
</g>
<g font-family="sans-serif" font-size="11" fill="#1f2937" paint-order="stroke" stroke="#ffffff" stroke-width="3">
<text x="176" y="305">300</text>
<text x="700" y="258">400</text>
<text x="205" y="182">120</text>
<text x="300" y="247">150</text>
<text x="430" y="302">30</text>
<text x="600" y="243">70</text>
<text x="662" y="122">130</text>
<text x="738" y="162">110</text>
<text x="772" y="282">90</text>
</g>
<rect x="40" y="468" width="18" height="18" fill="#bfdbfe" stroke="#1d4ed8" stroke-width="2" />
<text x="66" y="482" font-family="sans-serif" font-size="12" fill="#111827">Open plant</text>
<polygon points="200,466 211,477 200,488 189,477" fill="#bbf7d0" stroke="#15803d" stroke-width="2" />
<text x="218" y="482" font-family="sans-serif" font-size="12" fill="#111827">Open DC</text>
<circle cx="330" cy="477" r="8" fill="#fed7aa" stroke="#c2410c" stroke-width="2" />
<text x="344" y="482" font-family="sans-serif" font-size="12" fill="#111827">Customer zone (demand in kunits)</text>
<rect x="580" y="468" width="18" height="18" fill="#ffffff" stroke="#9ca3af" stroke-width="2" stroke-dasharray="5 4" />
<text x="606" y="482" font-family="sans-serif" font-size="12" fill="#111827">Closed candidate (plant or DC)</text>
<text x="40" y="512" font-family="sans-serif" font-size="12" fill="#1f2937">Line labels: annual flow in kunits (plant to DC, DC to customer). Axes: km east and km north.</text>
</svg>

**Cost structure of the optimized design**

| Component | Cost ($K) | Share |
| --- | --- | --- |
| Fixed facilities | 2,330 | 11.6% |
| Production | 13,200 | 65.5% |
| Inbound transport | 1,173 | 5.8% |
| Outbound transport | 2,041 | 10.1% |
| DC handling | 1,400 | 6.9% |
| Total | 20,144 | 100% |

Production dominates, so network design here mainly shifts volume toward the lower-cost plant (P3 at 20 per kunit versus 24 at P2) while keeping distribution cost low. In other industries, where transport is a larger share of total cost, location choices matter more.

#### Service Radius Sensitivity

| Max distance to DC | Cost ($K) | Unmet demand (kunits) | Open DCs |
| --- | --- | --- | --- |
| 500 km | 20,144 | 0 | D1, D4 |
| 350 km | 20,144 | 0 | D1, D4 |
| 300 km | 20,144 | 0 | D1, D4 |
| 250 km | 20,203 | 0 | D1, D2, D4 |
| 200 km | 23,250 | 90 | D1, D2, D4 |
| 150 km | 23,250 | 90 | D1, D2, D4 |

Tightening the radius from 300 km to 250 km forces D2 open at an added cost of $59K. At 200 km and below, zone C6 has no candidate DC within range (its nearest candidate is about 224 km away), so the model leaves its 90 kunits unserved and pays the shortage penalty. The "cost" at 200 and 150 km is not a valid design. It is a signal that the candidate set cannot meet that service target, and the fix is a new candidate site near C6, not a better solver run. This is why unmet demand must always be reported.

#### Transport Rate Sensitivity

The open set is unchanged at half and at current rates and changes to include D2 by the time rates double. Cost rises from 20,144 at current rates to 23,343 at 2× and 26,355 at 3×. A topology that holds across a range of rates is a robust recommendation. A topology that flips near the expected rate is a sign that the decision hinges on an uncertain input and deserves more data.

#### Robust Design under Disruptions

The scenario set weights the base case at 70% and three stress cases at 10% each: loss of plant P3, loss of DC D4, and demand 20% above forecast.

| Design | Open plants | Open DCs | Base | P3 outage | D4 outage | Demand +20% | Expected cost |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Deterministic | P1, P3 | D1, D4 | 20,144 | 25,180 (100 unmet) | 32,079 (330 unmet) | 25,148 (40 unmet) | 22,342 |
| Robust | P1, P3 | D1, D3, D4 | 20,364 | 25,183 (100 unmet) | 23,878 (90 unmet) | 23,907 | 21,552 |

Hedging with D3 raises the base-case cost by $220K (1.1\%), which is the **price of robustness**, and cuts expected cost by $790K (3.5%). The robust design avoids most of the D4 outage damage because D3 can serve customers in the north-east. Both designs still leave 100 kunits unserved if P3 fails, because P1's 600-kunit capacity is below total demand of 700 and neither design opens P2.

#### Shortage Penalty Sensitivity

| Penalty ($K per kunit) | Robust plants | Robust DCs | Expected cost ($K) |
| --- | --- | --- | --- |
| 30 | P3 | D2, D4 | 20,449 |
| 60 | P1, P3 | D1, D3, D4 | 21,552 |
| 120 | P1, P2, P3 | D1, D3, D4 | 22,516 |
| 240 | P1, P2, P3 | D1, D3, D4 | 23,596 |

Opening P2 costs $700K per year. With a 10\% outage probability and 100 unserved kunits, the expected shortage cost at a penalty of 60 is 0.10 × 100 × 60 = $600K, which is below the hedge cost, so the model does not hedge. At a penalty of 120 the expected shortage cost is $1,200K and P2 opens. At a penalty of 30 the model even drops to a single plant and accepts shortage. The recommendation is therefore only as good as the shortage penalty, which should come from the business (margin lost, penalties, customer attrition) and be tested over a range.

### Validation and Verification

- **Baseline replication.** The calibrated model must reproduce current cost and flows within the agreed tolerance before any optimization result is trusted.
- **Mass balance checks.** Total production equals total demand plus unmet demand, and DC inflow equals outflow.
- **Extreme-case tests.** Remove capacity limits, then fixed costs, and confirm results behave as expected (for example, with no fixed costs the optimizer should open every useful facility).
- **Solver diagnostics.** Record the optimality gap, solve time, and status. If a time limit stops the solver, report the gap with the result.
- **Unit audit.** Confirm costs, volumes, and distances use consistent units.
- **Independent check.** Compare the optimizer's design against a manually constructed alternative or a simple heuristic.
- **Slack review.** Inspect unmet demand and any binding service or capacity constraints.

### Scaling and Solution Methods

| Method | Use | Note |
| --- | --- | --- |
| Exact MILP (branch and bound) | Small to medium instances | Provides a proven gap; used in this project |
| Greedy add/drop heuristics | Large instances, quick screening | No optimality guarantee |
| Lagrangian relaxation | Capacitated location structures | Gives bounds and good feasible solutions |
| Benders decomposition | Scenario-based models | Separates location decisions from recourse flows |
| Customer clustering | Reducing size | Controls aggregation error |
| Solver time limit and warm start | Practical runs | Report the remaining gap |

### Sensitivity and Robustness Practices

- **One-at-a-time sensitivity.** Vary each input (demand, rates, capacities, penalty, service radius) and note where the open set changes. Plot results as a tornado chart.
- **Scenario design.** Choose scenarios that matter: facility outages, lane disruptions, demand surges, rate spikes, and policy shifts such as tariffs. Assign probabilities with documented rationale [Inference: probabilities are judgment calls, so test several sets].
- **Regret analysis.** For each design, compute the cost gap to the best design in each scenario. Choose designs with acceptable worst-case regret when probabilities are uncertain.
- **Trade-off frontier.** Plot cost against service level or resilience to show decision-makers what an extra unit of robustness costs.
- **Price of robustness.** Report the base-case premium of the robust design (here 1.1%) next to the expected-cost savings (here 3.5%).

### Implementation Roadmap

1. **Business case.** Combine run-rate savings with one-time transition costs (lease exits, severance, relocation, inventory build, systems), and compute payback and net present value.
2. **Phasing.** Sequence openings before closures to protect service, and pilot with one region.
3. **Risk plan.** Identify execution risks (labor, permits, carrier capacity) and contingency options.
4. **Governance.** Assign a steering group, a design owner, and a monitoring cadence.
5. **Re-optimization triggers.** Set triggers such as sustained rate changes, new customers, supplier changes, or a disruption, and refresh the model on a regular cycle.

### Metrics and KPIs

| KPI | Definition | Purpose |
| --- | --- | --- |
| Total landed cost | All network costs per unit delivered | Efficiency |
| Service coverage | Share of demand served within the radius or lead-time target | Service |
| Unmet demand under stress | Unserved volume across scenarios | Resilience |
| Capacity utilization | Throughput divided by capacity for each facility | Sizing |
| Price of robustness | Base-case premium of robust design over cost-optimal design | Resilience cost |
| Expected cost under scenarios | Probability-weighted cost | Decision metric |
| Model gap and runtime | Solver optimality gap and solve time | Model quality |
| Realized savings | Actual versus projected savings after implementation | Accountability |

### Common Pitfalls

- Optimizing before the baseline matches actual cost.
- Using a shortage penalty that is lower than the true cost of unmet demand, which makes the optimizer prefer shortage.
- Reading a high objective as "infeasible" or a low one as "good" without checking unmet demand and the gap.
- Ignoring transition costs, so that the recommended change cannot pay back.
- Using straight-line distances for final results.
- Treating fixed costs as purely fixed when they actually step up with capacity.
- Optimizing on a single base scenario and calling the result resilient.
- Overfitting to one dataset: if the recommendation flips when a rate changes slightly, gather better data before acting.
- Producing a model that stakeholders cannot follow, which blocks adoption.

### Capstone Deliverables and Rubric

| Component | Weight | Evidence of Mastery |
| --- | --- | --- |
| Problem framing and data book | 15% | Clear objectives, justified candidates, documented sources and assumptions |
| Model formulation | 20% | Correct sets, variables, constraints; linking constraints; documented extensions |
| Baseline calibration and validation | 15% | Reconciliation to actual cost; sanity and extreme-case tests |
| Optimization and interpretation | 20% | Correct solution, cost breakdown, slack and gap reported, insight beyond the numbers |
| Sensitivity and scenario analysis | 20% | Meaningful scenarios, price of robustness, penalty and rate sensitivity |
| Recommendation and roadmap | 10% | Business case with transition costs, phasing, risks, KPIs |

**Stretch extensions.** Add the supplier tier with dual-sourcing and region caps, a multi-period model with phased openings, an inventory term using the square-root law, a carbon budget, or a customer-to-DC single-sourcing constraint.

### Limitations

- The instance is synthetic and small, so numeric results illustrate method and not any real network.
- The model is static and annual, so it does not capture seasonality, transit-time variability, or dynamic inventory.
- Linear transport costs ignore economies of scale, minimum charges, and fleet effects.
- Scenario probabilities and the shortage penalty are judgments, and results can change materially with them, as the penalty table shows.
- Optimal solutions can be sensitive to ties and near-ties, so near-optimal alternatives should be reviewed for non-cost advantages.

**Conclusion**

Network design optimization turns a set of facility and flow decisions into an explicit, testable model. The lab shows three habits that separate a credible result from a misleading one: calibrate the baseline before optimizing, report slack and unmet demand next to the objective, and test the design against disruptions and shifting inputs. In the example, the cost-optimal network saved 5.0% but performed poorly under disruption. A modest hedge (a 1.1% base-case premium) reduced expected cost by 3.5%, and whether to hedge further depended on the shortage penalty, a business judgment and not a solver output. The recommendation that follows is a design, a measured price for resilience, and a plan for monitoring and revisiting it.

**Related Topics**

- Facility location models: p-median, covering, and fixed-charge formulations
- Multi-echelon inventory optimization and the risk-pooling effect
- Stochastic programming and robust optimization for supply chains
- Supplier selection, dual sourcing, and supplier tier constraints in network models
- Time-to-Recover and Time-to-Survive analysis for disruption planning
- Transportation cost modeling and mode selection
- Carbon-aware and sustainability-constrained network design
- Supply chain digital twins and simulation for validating designs
- Network design software and solver ecosystems (OR-Tools, Pyomo, commercial solvers)
- Business cases, transition planning, and change management for network redesign