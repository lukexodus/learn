## Linear and Mixed Integer Programming


### Introduction and Role in Network Design

Linear programming (LP) and mixed integer programming (MIP) are the main mathematical optimization tools for supply chain network design. They answer questions such as:

- Which supplier tiers and which plants or DCs should be used?
- Which candidate sites should be opened?
- How much should flow along each lane in each tier?
- How should capacity, cost, and service constraints be traded off?

An LP has only continuous decision variables, such as flow quantities. A MIP adds integer or binary variables, such as open/closed or sole-source decisions. Most network design problems contain both kinds of decision, so they are MIPs, and the LP is usually the engine inside the MIP solver.

**Key Points**

- LP models continuous flows, allocations, and mixes. It is solved efficiently in practice and gives dual values (shadow prices).
- MIP adds discrete decisions (open/close, single-sourcing, minimum order quantities). It is NP-hard in general, so model quality matters.
- The LP relaxation of a MIP, which drops the integrality requirements, provides a lower bound for a minimization problem. A tighter formulation gives a stronger bound and faster solves.
- MIP solvers return an optimal solution or a feasible solution with a proven optimality gap.

### Linear Programming Fundamentals

**General form**

$$\min_{x}\; c^\top x \quad \text{s.t.}\quad Ax \le b,\; x \ge 0$$

- Each constraint is a half-space, so the feasible region is a convex polyhedron.
- If an optimum exists, at least one optimal solution lies at a vertex (a basic feasible solution).
- A model can be infeasible (no point satisfies all constraints) or unbounded (the objective improves without limit). Both usually signal a data or modeling error.

**Solution algorithms**

| Algorithm | Idea | Typical use |
| --- | --- | --- |
| Primal / dual simplex | Moves along vertices of the polyhedron | Workhorse inside MIP solvers; re-solves quickly after small changes |
| Interior-point (barrier) | Moves through the interior toward the optimum | Very large LPs |
| Network simplex | Specialized simplex for flow problems | Pure transportation and min-cost-flow models |

LPs are solvable in polynomial time. The simplex method has exponential worst-case behavior but is efficient in practice.

**Duality.** For the primal problem $\min c^\top x$ subject to $Ax \ge b$, $x \ge 0$, the dual is

$$\max_{y}\; b^\top y \quad \text{s.t.}\quad A^\top y \le c,\; y \ge 0$$

- **Strong duality:** if both problems are feasible, their optimal objective values are equal.
- **Shadow price:** the dual variable $y_i$ of a constraint is the rate of change of the optimal cost per unit increase in that constraint's right-hand side, within the range where the optimal basis does not change.
- **Reduced cost:** the amount a variable's cost must fall before it enters the solution.
- **Complementary slackness:** a constraint with slack has a zero dual, and a variable with a positive reduced cost is zero.

**Sensitivity analysis.** Ranging on costs and right-hand sides reports how far data can change before the optimal basis changes. Within the range, shadow prices are exact. Beyond it, they no longer apply.

### Core Supply Chain LP Models

**Transportation problem.** Sources $i$ with supply $s_i$ ship to destinations $j$ with demand $d_j$ at unit cost $c_{ij}$:

$$\min \sum_{i}\sum_{j} c_{ij}x_{ij} \quad \text{s.t.}\quad \sum_j x_{ij} \le s_i,\;\; \sum_i x_{ij} = d_j,\;\; x_{ij}\ge 0$$

With integer supplies and demands, a basic optimal solution is integral because the constraint matrix is totally unimodular, so no integer variables are needed.

**Min-cost network flow (transshipment).** For a directed graph with arc set $A$, node balance $b_i$ (positive for sources, negative for sinks, zero for transshipment nodes), and arc capacities $u_{ij}$:

$$\min \sum_{(i,j)\in A} c_{ij}x_{ij} \quad \text{s.t.}\quad \sum_{j}x_{ij}-\sum_{j}x_{ji}=b_i\;\;\forall i,\;\; 0\le x_{ij}\le u_{ij}$$

This is the natural LP for multi-tier flows with intermediate hubs. It also keeps the integrality property for integer data.

**Other common LP models**

- **Multi-commodity flow:** one flow variable per product or commodity and arc, with shared capacity constraints. Integrality is no longer guaranteed.
- **Production-distribution planning:** flow conservation plus production capacity, inventory balance, and bill-of-materials conversion constraints.
- **Blending and allocation:** continuous mix or allocation decisions under capacity and quality limits.

### Integer and Mixed Integer Programming

A MIP adds variables restricted to integers, usually binary $z \in \{0,1\}$:

$$\min c^\top x + h^\top z \quad \text{s.t.}\quad Ax + Gz \le b,\;\; x \ge 0,\;\; z \in \{0,1\}^p$$

**Common modeling patterns**

| Pattern | Formulation sketch | Network design use |
| --- | --- | --- |
| Fixed-charge cost | $\text{flow} \le K z$ with cost $f z$ | Opening a plant or DC; activating a lane |
| Semi-continuous flow (minimum order) | $L z \le x \le U z$ | Supplier minimum volumes |
| Single sourcing | $\sum_d w_{cd}=1$, $w_{cd}\in\{0,1\}$ | Each customer or plant served by exactly one source |
| Logical implication | $z_1 \le z_2$ | A downstream node requires an upstream node |
| Cardinality limit | $\sum_d z_d \le p$ | At most $p$ facilities |
| Coverage | $\sum_{d\in N_c} z_d \ge 1$ | A DC within a service radius of every customer |
| Either-or constraints | big-M with a binary switch | Alternative sourcing modes |
| Piecewise-linear cost | convex combination or SOS2 formulation | Volume-discount or step cost curves |

**Capacitated facility location (two-echelon).** Let $\mathcal{S}$, $\mathcal{D}$, and $\mathcal{C}$ denote suppliers, candidate DCs, and customers. The parameters are:

- $a_s$: supplier capacity
- $K_d$: DC capacity
- $f_d$: fixed cost of opening DC $d$
- $q_c$: customer demand
- $t_{sd}$: inbound unit cost
- $u_{dc}$: outbound unit cost

The variables are inbound flow $x_{sd}\ge0$, outbound flow $y_{dc}\ge0$, and open decision $z_d\in\{0,1\}$.

$$\min \sum_{d} f_d z_d + \sum_{s,d} t_{sd}x_{sd} + \sum_{d,c} u_{dc}y_{dc}$$



$$\begin{aligned}
\sum_d x_{sd} &\le a_s && \forall s \quad \text{(supplier capacity)}\\
\sum_s x_{sd} &= \sum_c y_{dc} && \forall d \quad \text{(flow balance at DC)}\\
\sum_d y_{dc} &= q_c && \forall c \quad \text{(demand satisfaction)}\\
\sum_c y_{dc} &\le K_d z_d && \forall d \quad \text{(capacity linked to open decision)}
\end{aligned}$$

**Strengthening the formulation.** The aggregate linking constraint $\sum_c y_{dc} \le K_d z_d$ has a weak LP relaxation. Adding the disaggregated constraints

$$y_{dc} \le q_c\, z_d \quad \forall d, c$$

is valid and tightens the relaxation, because a DC cannot ship more to a customer than that customer demands. Always choose big-M style coefficients as small as validity allows. An oversized $M$ weakens the relaxation and causes numerical trouble.

### Solution Methods for MIP

**Branch and bound.** The solver solves the LP relaxation, branches on a fractional integer variable (for example $z_d \le 0$ or $z_d \ge 1$), and prunes any node that is infeasible or whose bound cannot beat the best known feasible (incumbent) solution.

```mermaid
flowchart TD
    A["Solve LP relaxation at node"] --> B{"Infeasible or bound worse than incumbent?"}
    B -->|"Yes"| C["Prune node"]
    B -->|"No"| D{"All integer variables integral?"}
    D -->|"Yes"| E["Update incumbent solution"]
    D -->|"No"| F["Optionally add cutting planes"]
    F --> G["Branch on fractional variable: z <= 0 or z >= 1"]
    G --> H["Create two child nodes"]
    H --> A
    E --> I{"Open nodes remain and gap above tolerance?"}
    C --> I
    I -->|"Yes"| A
    I -->|"No"| J["Return best solution and proven gap"]
```

**Components of modern solvers**

- **Presolve:** removes redundant rows and variables and tightens bounds.
- **Cutting planes:** valid inequalities (cover, flow cover, mixed-integer rounding, Gomory) that cut off fractional LP solutions. Combined with branching, this is branch-and-cut.
- **Primal heuristics:** rounding, diving, and local-search methods that find good incumbents early.
- **Decomposition for large models:** Benders decomposition (fix the binaries, solve the LP subproblem, return cuts from its duals), Lagrangian relaxation, and column generation. [Inference] Their benefit depends strongly on instance structure, so test them against a direct solve.

**Optimality gap.** The relative gap is

$$\text{gap} = \frac{\text{incumbent} - \text{best bound}}{\lvert\text{incumbent}\rvert}$$

A solver stopped at a time limit reports the incumbent and its proven gap. A gap of zero means the incumbent is proven optimal.

**LP versus MIP**

| Aspect | LP | MIP |
| --- | --- | --- |
| Variables | Continuous | Some integer or binary |
| Complexity | Polynomial | NP-hard in general |
| Duals | Available | Not directly meaningful; fix integers and re-solve the LP |
| Result | Optimal solution | Optimal solution or incumbent with proven gap |
| Scaling | Millions of variables are feasible | Strongly depends on formulation tightness |

### Worked Example

A network has two suppliers, three candidate DCs, and four customers.

**Data (units per week, costs per unit)**

| Supplier | Capacity | Inbound cost to D1 | to D2 | to D3 |
| --- | --- | --- | --- | --- |
| S1 | 600 | 4 | 6 | 5 |
| S2 | 500 | 5 | 3 | 6 |

| DC | Fixed cost | Capacity | Outbound to C1 | C2 | C3 | C4 |
| --- | --- | --- | --- | --- | --- | --- |
| D1 | 4,000 | 500 | 2 | 5 | 6 | 4 |
| D2 | 3,000 | 400 | 6 | 2 | 3 | 5 |
| D3 | 3,500 | 450 | 5 | 4 | 2 | 3 |

| Customer | C1 | C2 | C3 | C4 |
| --- | --- | --- | --- | --- |
| Demand | 150 | 200 | 120 | 180 |

Total demand is 650. No single DC can cover it, since the largest capacity is 500.

**Example**

```python
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds, linprog

sup = [600, 500]; fix = [4000, 3000, 3500]; cap = [500, 400, 450]
dem = [150, 200, 120, 180]
cin = np.array([[4, 6, 5], [5, 3, 6]])
cout = np.array([[2, 5, 6, 4], [6, 2, 3, 5], [5, 4, 2, 3]])
nS, nD, nC = 2, 3, 4
nx, ny, nz = nS * nD, nD * nC, nD
N = nx + ny + nz
xi = lambda s, d: s * nD + d            # inbound flow index
yi = lambda d, c: nx + d * nC + c       # outbound flow index
zi = lambda d: nx + ny + d              # open-DC binary index

cvec = np.zeros(N)
for s in range(nS):
    for d in range(nD): cvec[xi(s, d)] = cin[s, d]
for d in range(nD):
    for c in range(nC): cvec[yi(d, c)] = cout[d, c]
for d in range(nD): cvec[zi(d)] = fix[d]

rows, lb, ub = [], [], []
def add(coefs, lo, hi):
    r = np.zeros(N)
    for i, v in coefs: r[i] = v
    rows.append(r); lb.append(lo); ub.append(hi)

for s in range(nS):                     # supplier capacity
    add([(xi(s, d), 1) for d in range(nD)], -np.inf, sup[s])
for d in range(nD):                     # flow balance at each DC
    add([(xi(s, d), 1) for s in range(nS)] + [(yi(d, c), -1) for c in range(nC)], 0, 0)
for c in range(nC):                     # demand satisfaction
    add([(yi(d, c), 1) for d in range(nD)], dem[c], dem[c])
for d in range(nD):                     # capacity linked to open decision
    add([(yi(d, c), 1) for c in range(nC)] + [(zi(d), -cap[d])], -np.inf, 0)

cons = LinearConstraint(np.array(rows), lb, ub)
bounds = Bounds(np.zeros(N), np.concatenate([np.full(nx + ny, np.inf), np.ones(nz)]))
integrality = np.zeros(N); integrality[nx + ny:] = 1

mip = milp(cvec, constraints=cons, integrality=integrality, bounds=bounds)
lp = milp(cvec, constraints=cons, integrality=np.zeros(N), bounds=bounds)  # relaxation
print(mip.fun, lp.fun)

# Fix the open set from the MIP, then solve the pure LP to obtain dual values
openset = [round(mip.x[zi(d)]) for d in range(nD)]
M = nx + ny
A_ub, b_ub, A_eq, b_eq = [], [], [], []
for s in range(nS):
    r = np.zeros(M)
    for d in range(nD): r[xi(s, d)] = 1
    A_ub.append(r); b_ub.append(sup[s])
for d in range(nD):
    r = np.zeros(M)
    for c in range(nC): r[yi(d, c)] = 1
    A_ub.append(r); b_ub.append(cap[d] * openset[d])
for d in range(nD):
    r = np.zeros(M)
    for s in range(nS): r[xi(s, d)] = 1
    for c in range(nC): r[yi(d, c)] = -1
    A_eq.append(r); b_eq.append(0)
for c in range(nC):
    r = np.zeros(M)
    for d in range(nD): r[yi(d, c)] = 1
    A_eq.append(r); b_eq.append(dem[c])

lpf = linprog(cvec[:M], A_ub=np.array(A_ub), b_ub=b_ub,
              A_eq=np.array(A_eq), b_eq=b_eq, bounds=(0, None), method="highs")
print(lpf.eqlin.marginals)              # duals: DC balances, then demands
```

For the stronger formulation, append `add([(yi(d, c), 1), (zi(d), -dem[c])], -np.inf, 0)` for every DC and customer pair before building `cons`.

**Output**

| Quantity | Result |
| --- | --- |
| MIP optimal cost | 11,060 (fixed 7,000 + transport 4,060) |
| Open DCs | D1 and D2 (D3 closed) |
| LP relaxation bound, aggregate linking | 9,037.78 (gap 18.28%); $z = (0.300, 1.000, 0.222)$ |
| LP relaxation bound, strengthened linking | 9,604.44 (gap 13.16%); $z = (0, 1, 0.556)$ |

| Lane | Flow |
| --- | --- |
| S1 → D1 | 250 |
| S2 → D2 | 400 |
| D1 → C1 | 150 |
| D1 → C4 | 100 |
| D2 → C2 | 200 |
| D2 → C3 | 120 |
| D2 → C4 | 80 |

DC utilization is 250/500 = 50% at D1 and 400/400 = 100% at D2. Supplier utilization is 250/600 at S1 and 400/500 at S2.

(svg_diagram) below shows the optimal network.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" width="700" height="420" font-family="Arial, Helvetica, sans-serif">
<rect width="700" height="420" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Optimal Two-Echelon Network (svg_diagram)</text>
<g font-size="12" font-weight="bold" fill="#444444" text-anchor="middle">
<text x="85" y="56">Suppliers</text>
<text x="350" y="56">Distribution centers</text>
<text x="600" y="56">Customers</text>
</g>
<g stroke="#555555" fill="none" marker-end="url(#arr)" opacity="0.85">
<line x1="140" y1="125" x2="293" y2="115" stroke-width="5.2" />
<line x1="140" y1="255" x2="293" y2="225" stroke-width="7.7" />
<line x1="405" y1="115" x2="543" y2="90" stroke-width="3.5" />
<line x1="405" y1="115" x2="543" y2="165" stroke-width="2.7" />
<line x1="405" y1="225" x2="543" y2="165" stroke-width="2.3" />
<line x1="405" y1="225" x2="543" y2="240" stroke-width="4.3" />
<line x1="405" y1="225" x2="543" y2="315" stroke-width="3" />
</g>
<g font-size="12" font-weight="bold" fill="#222222" text-anchor="middle" stroke="#ffffff" stroke-width="3" paint-order="stroke">
<text x="217" y="108">250</text>
<text x="217" y="232">400</text>
<text x="474" y="94">150</text>
<text x="462" y="145">100</text>
<text x="462" y="200">80</text>
<text x="474" y="226">200</text>
<text x="474" y="272">120</text>
</g>
<g stroke-width="1.5">
<rect x="30" y="100" width="110" height="50" rx="6" fill="#c6dbef" stroke="#3182bd" />
<rect x="30" y="230" width="110" height="50" rx="6" fill="#c6dbef" stroke="#3182bd" />
<rect x="295" y="87" width="110" height="56" rx="6" fill="#c7e9c0" stroke="#31a354" />
<rect x="295" y="197" width="110" height="56" rx="6" fill="#c7e9c0" stroke="#31a354" />
<rect x="295" y="307" width="110" height="56" rx="6" fill="#f0f0f0" stroke="#999999" stroke-dasharray="5,4" />
<rect x="545" y="68" width="110" height="44" rx="6" fill="#fdd0a2" stroke="#e6550d" />
<rect x="545" y="143" width="110" height="44" rx="6" fill="#fdd0a2" stroke="#e6550d" />
<rect x="545" y="218" width="110" height="44" rx="6" fill="#fdd0a2" stroke="#e6550d" />
<rect x="545" y="293" width="110" height="44" rx="6" fill="#fdd0a2" stroke="#e6550d" />
</g>
<g font-size="13" font-weight="bold" fill="#222222" text-anchor="middle">
<text x="85" y="121">S1</text>
<text x="85" y="251">S2</text>
<text x="350" y="111">D1</text>
<text x="350" y="221">D2</text>
<text x="350" y="331" fill="#777777">D3</text>
<text x="600" y="86">C1</text>
<text x="600" y="161">C4</text>
<text x="600" y="236">C2</text>
<text x="600" y="311">C3</text>
</g>
<g font-size="10" fill="#444444" text-anchor="middle">
<text x="85" y="138">cap 600, used 250</text>
<text x="85" y="268">cap 500, used 400</text>
<text x="350" y="128">cap 500, open</text>
<text x="350" y="238">cap 400, open (full)</text>
<text x="350" y="348" fill="#777777">cap 450, closed</text>
<text x="600" y="102">demand 150</text>
<text x="600" y="177">demand 180</text>
<text x="600" y="252">demand 200</text>
<text x="600" y="327">demand 120</text>
</g>
<text x="350" y="396" text-anchor="middle" font-size="12" fill="#222222">Total cost 11,060 = fixed 7,000 + transport 4,060 (line width grows with flow)</text>
</svg>

**Interpreting the result**

- **Dual values.** With D1 and D2 fixed open, the LP duals on the demand constraints are 6, 5, 6, and 8 for C1 to C4. Each equals the cheapest delivered unit cost to that customer. For example, C1 costs 4 + 2 = 6 via S1 and D1. The dual on the flow balance of D1 is 4 and of D2 is 3, matching their cheapest inbound costs. Transport cost recomputed from the duals is $150(6)+200(5)+120(6)+180(8)=4060$.
- **Degeneracy.** C4 costs 8 per unit through either D1 (4 inbound + 4 outbound) or D2 (3 inbound + 5 outbound). Because the two routes tie, D2's capacity constraint shows a zero dual even though D2 is full. Reported shadow prices can depend on which optimal basis the solver returns.
- **Weak versus strong linking.** The aggregate linking constraint gives a relaxation 18.28% below the MIP optimum. The disaggregated constraints reduce the gap to 13.16%, which typically means fewer branch-and-bound nodes.
- **Enumeration check.** Solving the transport LP for every feasible subset of open DCs confirms the MIP result:

| Open DCs | Transport | Fixed | Total |
| --- | --- | --- | --- |
| D1, D2 | 4,060 | 7,000 | **11,060** |
| D2, D3 | 4,580 | 6,500 | 11,080 |
| D1, D3 | 5,030 | 7,500 | 12,530 |
| D1, D2, D3 | 4,060 | 10,500 | 14,560 |
| Any single DC | infeasible (capacity below 650) |  |  |

Opening all three DCs gives the same transport cost as D1 and D2, because D3 carries no flow, so its 3,500 fixed cost is pure waste. The runner-up (D2 and D3) costs only 20 more, about 0.18%. A near-tie like this means the decision is sensitive to data errors, so test scenarios before committing.

### Modeling Tiered Supply Chain Structures

- **Multi-echelon flow conservation.** Add one balance constraint per node in each tier (Tier-2 supplier, Tier-1 supplier, plant, DC, customer). The inbound-equals-outbound pattern repeats at every echelon.
- **Bill-of-materials conversion.** If a plant consumes $\beta_{kp}$ units of component $k$ per unit of product $p$, enforce $\sum_s x^{k}_{s,\text{plant}} = \sum_p \beta_{kp}\,\text{output}_p$ for each component.
- **Supplier selection.** Use semi-continuous constraints $L_s z_s \le \text{volume}_s \le U_s z_s$ for minimum and maximum volumes, and add share limits (for example, no supplier above 60% of a component) for diversification.
- **Single sourcing.** Use binary assignment variables with $\sum_s w_{ps}=1$ for each plant and component.
- **Multiple periods and lead times.** Use inventory balance $I_t = I_{t-1} + \text{inflow}_t - \text{outflow}_t$, and shift flows by the lead time in a time-expanded network.
- **Multi-commodity capacity.** Share lane and facility capacity across products with one capacity constraint per resource summing all commodity flows.
- **Resilience.** Add scenario sets (disrupted supplier or lane), either by solving each scenario separately or in a two-stage formulation with scenario-dependent recourse flows. [Inference] Scenario count drives model size, so limit scenarios to representative cases.

### Solvers and Modeling Tools

| Category | Examples |
| --- | --- |
| Open-source MIP/LP solvers | HiGHS, CBC, SCIP, GLPK |
| Commercial solvers | Gurobi, CPLEX, Xpress |
| Modeling layers | PuLP, Pyomo, JuMP, OR-Tools, AMPL, GAMS |
| Python entry point used above | `scipy.optimize.linprog` and `scipy.optimize.milp` (HiGHS backend; `milp` requires SciPy 1.9 or later) |

Solver speed and capabilities vary by version and instance, so benchmark on representative data before choosing.

**Reading solver status.** Typical outcomes are optimal, infeasible, unbounded, and time limit reached with a gap. For an infeasible model, relax suspect constraints one at a time (for example, add penalized slack variables on demand) to locate the conflict.

### Common Pitfalls

| Pitfall | Consequence and remedy |
| --- | --- |
| Oversized big-M values | Weak relaxation and numerical instability; use the smallest valid $M$ |
| Missing disaggregated linking constraints | Large gaps; add $y_{dc}\le q_c z_d$ |
| Reading duals from a MIP directly | Misleading; fix integers and re-solve the LP |
| Ignoring degeneracy | Shadow prices depend on the returned basis; interpret them with care |
| Poor data scaling (costs differing by many orders of magnitude) | Numerical issues; rescale units |
| Near-tied alternatives | Fragile decisions; run scenarios and compare top solutions |
| Linear cost assumption | Real freight and warehousing have economies of scale; use piecewise-linear cost where it matters |
| Treating the model as ground truth | Output quality depends on data accuracy and on constraints that were omitted |

**Conclusion**

LP provides fast, interpretable flow optimization with dual values that price constraints, and MIP adds the discrete decisions that define real network structure. The quality of a MIP formulation, particularly how tightly its LP relaxation approximates the integer problem, often matters more than raw solver power. Build the model in layers (flows first, then fixed charges, then logical and service constraints), validate it against small cases that can be enumerated, and test the stability of the chosen design under data changes.

**Related Topics**

- Capacitated and uncapacitated facility location formulations
- Benders decomposition and Lagrangian relaxation for large networks
- Stochastic and robust network design under uncertainty
- Multi-period inventory and production planning models
- Piecewise-linear and nonlinear cost modeling (SOS1/SOS2)
- Sensitivity analysis and scenario-based network design
- Heuristics and metaheuristics for very large network design problems