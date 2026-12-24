## Integer and Mixed-Integer Programming Essentials


### Overview

Integer Programming (IP) and Mixed-Integer Programming (MIP) extend Linear Programming (LP) by requiring some or all decision variables to take integer values. In Facility Location Theory these integrality requirements encode discrete decisions: open or do not open a warehouse, assign a customer to exactly one depot, choose one of several capacity sizes. The Center-of-Gravity (CoG) method returns a continuous coordinate that rarely coincides with a feasible site and ignores fixed costs, capacities, and multiple facilities. IP/MIP models handle those realities by choosing from a discrete set of candidate sites under explicit cost and service constraints.

This reference covers the following:

- Definitions and taxonomy.
- The modeling toolkit (binary variables, logical constraints, big-M).
- Canonical facility location formulations.
- Formulation strength.
- Solution algorithms (branch-and-bound, cutting planes, Lagrangian relaxation, Benders decomposition).
- Worked numerical examples with solver code.
- Practical guidance.

### Core Definitions

| Class | Decision variables | Typical facility location role |
| --- | --- | --- |
| Linear Program (LP) | All continuous | Shipment flows once the set of open facilities is fixed |
| Pure Integer Program (IP) | All integer | Counting problems, e.g., number of vehicles |
| Binary / 0-1 Integer Program (BIP) | All in $\{0,1\}$ | Set covering, location-allocation with all-binary assignment |
| Mixed-Integer Linear Program (MILP) | Some integer, some continuous | Capacitated facility location: binary open decisions plus continuous flows |
| Mixed-Integer Nonlinear Program (MINLP) | Integer plus nonlinear terms | Congestion or inventory-pooling costs (outside the scope of this reference) |

A general MILP in minimization form is:

$$\min\ c^\top x + d^\top y \quad \text{s.t.}\quad Ax + Gy \le b,\quad x \in \mathbb{Z}_{\ge 0}^{n},\quad y \in \mathbb{R}_{\ge 0}^{p}$$

where $x$ are the integer variables and $y$ the continuous ones. Dropping the integrality requirement yields the **LP relaxation**, whose optimal value $z_{LP}$ is a lower bound on the MILP optimum $z_{IP}$ (for minimization). The **integrality gap** is:

$$\text{gap} = \frac{z_{IP} - z_{LP}}{|z_{IP}|}$$

The size of this gap largely determines how hard a model is to solve.

### Why Integrality Matters in Facility Location

The classical CoG (centroid) location for demand points $j$ with coordinates $(a_j, b_j)$ and weights $w_j$ (volumes) is:

$$\bar{x} = \frac{\sum_j w_j a_j}{\sum_j w_j}, \qquad \bar{y} = \frac{\sum_j w_j b_j}{\sum_j w_j}$$

This point minimizes the weighted sum of *squared* Euclidean distances. The minimizer of the weighted sum of (unsquared) Euclidean distances, the Weber point, has no closed form and is found iteratively, e.g., with the Weiszfeld algorithm. Both are continuous, single-facility models. They do not handle:

- **Discrete candidate sites:** land, zoning, and existing buildings limit the feasible set.
- **Fixed opening costs:** these make "open many small facilities" versus "open few large ones" a combinatorial trade-off.
- **Multiple facilities:** simultaneously choosing locations and assigning demand to them.
- **Capacities and service-level constraints:** limits on throughput or maximum distance.

Rounding a fractional LP solution (e.g., opening a facility at 0.37) is generally neither feasible nor optimal. This is why the integer decisions must be solved explicitly.

**Key Points**

- CoG and Weber solutions are continuous and ignore fixed costs, capacities, and discrete sites.
- IP/MIP chooses among discrete candidates and optimizes the open-or-close and assignment decisions jointly.
- A hybrid workflow is common: use CoG centroids to generate or cluster candidate sites or aggregate demand points, then let a MIP select among them.
- Aggregating demand points introduces aggregation error that can distort distances. Validate it against the disaggregated data when feasible.

### Modeling Toolkit: Binary Variables and Logical Constraints

Let $y, \delta, u, v \in \{0,1\}$, let $q$ be a continuous variable with $0 \le q \le U$, and let $M$ be a sufficiently large constant.

| Requirement | Linear formulation |
| --- | --- |
| Fixed charge: flow $q$ allowed only if facility is open | $q \le U y$ |
| Minimum throughput if open | $L y \le q \le U y$ |
| Implication: if $y_a=1$ then $y_b=1$ | $y_a \le y_b$ |
| Mutual exclusion | $y_a + y_b \le 1$ |
| Exactly / at most $k$ facilities | $\sum_i y_i = k$ or $\sum_i y_i \le k$ |
| Either-or constraints (binary $\delta$ selects which holds) | $a^\top x \le b + M(1-\delta)$ and $c^\top x \le d + M\delta$ |
| Product of two binaries $z = uv$ | $z \le u,\ z \le v,\ z \ge u+v-1$ |
| Binary times continuous $w = yq$ | $w \le U y,\ w \le q,\ w \ge q - U(1-y),\ w \ge 0$ |
| Min-max (minimize the worst distance $W$) | $\min W$ with $W \ge \text{expression}_j\ \forall j$ |
| Facility size choice (sizes $k$, capacities $s_{ik}$) | $\sum_k z_{ik} \le 1$, capacity $\sum_k s_{ik} z_{ik}$ |
| Economies of scale (piecewise-linear cost) | Convex-combination formulation with binaries, or SOS2 sets |

Many solvers also support **indicator constraints** ($\delta = 1 \Rightarrow a^\top x \le b$), which avoid choosing $M$ manually. Solver behavior varies, so consult the documentation of the solver in use.

### Canonical Facility Location Formulations

Notation: $I$ = candidate facilities, $J$ = demand points, $f_i$ = fixed cost of opening $i$, $c_{ij}$ = cost of serving all of demand $j$ from $i$ (typically demand × unit cost × distance), $d_j$ = demand, $s_i$ = capacity, $y_i \in \{0,1\}$ = facility open indicator, $x_{ij}$ = fraction of demand $j$ served by $i$.

#### Uncapacitated Facility Location Problem (UFLP)

$$\min \sum_{i \in I} f_i y_i + \sum_{i \in I}\sum_{j \in J} c_{ij} x_{ij}$$

subject to:

$$\sum_{i \in I} x_{ij} = 1 \quad \forall j \in J$$



$$x_{ij} \le y_i \quad \forall i \in I,\ j \in J$$



$$x_{ij} \ge 0,\quad y_i \in \{0,1\}$$

Because each customer will choose its cheapest open facility, $x_{ij}$ can be left continuous and will be integral at an optimal solution (ties can be broken arbitrarily).

#### Capacitated Facility Location Problem (CFLP)

Add the capacity constraint to the UFLP:

$$\sum_{j \in J} d_j x_{ij} \le s_i y_i \quad \forall i \in I$$

If each customer must be served by a single facility (single-sourcing), $x_{ij}$ must be binary and the model becomes substantially harder. The linking constraints $x_{ij} \le y_i$ remain valid and tighten the relaxation even though capacity constraints already imply them in integer solutions.

#### p-Median Problem

$$\min \sum_{i \in I}\sum_{j \in J} d_j c_{ij} x_{ij} \quad \text{s.t.}\quad \sum_i x_{ij}=1,\ \ x_{ij}\le y_i,\ \ \sum_i y_i = p$$

This minimizes total weighted distance with exactly $p$ facilities. A classical result (Hakimi) states that on a network there is an optimal $p$-median solution located at nodes, which justifies a discrete candidate set.

#### Location Set Covering Problem (LSCP)

Let $N_j = \{i : c_{ij} \le S\}$ be the facilities within service distance $S$ of demand $j$:

$$\min \sum_i y_i \quad \text{s.t.}\quad \sum_{i \in N_j} y_i \ge 1\ \ \forall j,\quad y_i \in \{0,1\}$$

#### Maximal Covering Location Problem (MCLP)

With demand weight $a_j$ and coverage indicator $z_j$:

$$\max \sum_j a_j z_j \quad \text{s.t.}\quad z_j \le \sum_{i \in N_j} y_i\ \ \forall j,\quad \sum_i y_i = p,\quad y_i,z_j \in \{0,1\}$$

#### p-Center Problem

$$\min W \quad \text{s.t.}\quad \sum_i x_{ij}=1,\ \ x_{ij}\le y_i,\ \ \sum_i y_i=p,\ \ W \ge \sum_i c_{ij} x_{ij}\ \ \forall j$$

This minimizes the maximum customer-to-facility distance (a minimax objective).

| Problem | Objective | Key constraint | Notes |
| --- | --- | --- | --- |
| UFLP | Fixed + assignment cost | Linking $x_{ij} \le y_i$ | NP-hard |
| CFLP | Fixed + transport cost | Capacity $\sum_j d_j x_{ij} \le s_i y_i$ | Harder with single-sourcing |
| p-Median | Weighted distance | $\sum_i y_i = p$ | NP-hard on general graphs |
| LSCP | Minimize facilities | Coverage within radius $S$ | Pure binary |
| MCLP | Maximize covered demand | $p$ facilities, coverage links | Pure binary |
| p-Center | Minimize max distance | Epigraph variable $W$ | Weak LP relaxation in practice |

### Formulation Strength

Two formulations can have the same integer solutions but different LP relaxations. A **stronger** (tighter) formulation has a smaller integrality gap and generally helps branch-and-bound prune more nodes.

#### Aggregated vs. Disaggregated Linking Constraints

| Form | Constraint | LP behavior |
| --- | --- | --- |
| Aggregated (weak) | $\sum_{j} x_{ij} \le |J|\, y_i$ | Allows $y_i$ as small as $1/ |
| Disaggregated (strong) | $x_{ij} \le y_i\ \ \forall i,j$ | Forces $y_i \ge 1$ in the same situation |

The disaggregated form has $|I||J|$ constraints versus $|I|$, so models are larger. It often yields much smaller gaps and, on many instances, shorter solve times [Inference: instance-dependent, not guaranteed].

#### Big-M Tightening

Always use the smallest valid $M$ (for instance $U = \min(s_i, \sum_j d_j)$ rather than $10^9$). Large $M$ values cause two problems:

- **Weak relaxations:** the LP can set $y_i$ near zero and still allow large flows.
- **Numerical leakage:** solvers accept integrality violations within a tolerance (commonly on the order of $10^{-5}$ to $10^{-6}$, solver-dependent). With $M = 10^9$, a "binary" value of $10^{-6}$ still permits about 1000 units of flow.

Other strengthening techniques include valid inequalities (e.g., total capacity must cover total demand: $\sum_i s_i y_i \ge \sum_j d_j$), variable fixing from preprocessing, and symmetry-breaking constraints for identical candidates.

### Solution Algorithms

#### LP Relaxation and Bounding

Relaxing integrality produces an LP solvable by simplex or interior-point methods. Its value bounds the optimal value: lower bound for minimization, upper bound for maximization.

#### Branch-and-Bound (B&B)

B&B explores a tree of subproblems:

1. Solve the LP relaxation of a node.
2. **Fathom (prune)** the node if the LP is infeasible, if its bound is no better than the incumbent (best integer solution found), or if the LP solution is integer-feasible (updating the incumbent).
3. Otherwise **branch** on a fractional integer variable $x_k$ with value $\hat{x}_k$, creating children $x_k \le \lfloor \hat{x}_k \rfloor$ and $x_k \ge \lceil \hat{x}_k \rceil$.

Common branching rules are most-fractional, pseudocost, strong branching, and reliability branching. Common node-selection rules are depth-first (finds incumbents early, low memory), best-bound (minimizes nodes explored), and hybrids. If all objective coefficients and variables are integer, bounds can be rounded to the next integer value in the improving direction (e.g., floor for maximization), which allows extra pruning.

#### Cutting Planes

A **cut** is a valid inequality that removes the current fractional LP solution without removing any integer-feasible point. For a pure-integer simplex tableau row

$$x_B + \sum_{j \in N} \bar{a}_j x_j = \bar{b}, \qquad f_j = \bar{a}_j - \lfloor \bar{a}_j \rfloor,\quad f_0 = \bar{b} - \lfloor \bar{b} \rfloor > 0$$

the **Gomory fractional cut** is:

$$\sum_{j \in N} f_j x_j \ge f_0$$

Mixed-integer problems use the Gomory mixed-integer (GMI) cut. Other families used in solvers include mixed-integer rounding (MIR), cover, clique, flow-cover, and implied-bound cuts. Flow-cover and MIR cuts are particularly relevant to fixed-charge location structures.

#### Branch-and-Cut and Heuristics

Modern solvers combine presolve, root-node cuts, primal heuristics (e.g., feasibility pump, RINS, diving), and branching in a single **branch-and-cut** framework.

```mermaid
flowchart TD
    A["MILP model"] --> B["Presolve and tighten bounds"]
    B --> C["Solve node LP relaxation"]
    C --> D{"LP feasible?"}
    D -- "No" --> X["Prune: infeasible"]
    D -- "Yes" --> E{"LP bound no better than incumbent?"}
    E -- "Yes" --> Y["Prune: bound"]
    E -- "No" --> F{"All integer variables integral?"}
    F -- "Yes" --> G["Update incumbent and prune"]
    F -- "No" --> H["Add cutting planes and run heuristics"]
    H --> I["Branch on a fractional variable"]
    I --> J["Create two child nodes"]
    X --> K{"Open nodes remain and gap above tolerance?"}
    Y --> K
    G --> K
    J --> K
    K -- "Yes" --> L["Select next open node"]
    L --> C
    K -- "No" --> M["Return best incumbent and bound"]
```

#### Lagrangian Relaxation (UFLP)

Relax the assignment constraints $\sum_i x_{ij}=1$ with free multipliers $u_j$. The Lagrangian subproblem separates by facility, giving the lower bound:

$$L(u) = \sum_{j} u_j + \sum_{i} \min\Big\{0,\ f_i + \sum_{j} \min\{0,\ c_{ij} - u_j\}\Big\}$$

The best bound is $\max_u L(u)$, typically computed by subgradient optimization. Lagrangian solutions can also be repaired into feasible solutions (primal heuristics).

#### Benders Decomposition (UFLP)

Fix the binary vector $\bar{y}$. The subproblem is an LP whose dual is:

$$\max \sum_j v_j - \sum_{i,j} \bar{y}_i w_{ij} \quad \text{s.t.}\quad v_j - w_{ij} \le c_{ij},\ \ w_{ij} \ge 0$$

Each dual extreme point $(v,w)$ yields an optimality cut for the master problem $\min \sum_i f_i y_i + \theta$:

$$\theta \ge \sum_j v_j - \sum_i y_i \sum_j w_{ij}$$

Benders is attractive when $|J|$ is very large and the subproblem has a network structure (a transportation problem for the capacitated case). Naive implementations often converge slowly without cut-strengthening techniques.

#### Heuristics and Approximation

- **Greedy add, drop, and interchange (swap) heuristics** (e.g., Teitz-Bart for $p$-median) give fast feasible solutions and warm starts for MIP solvers.
- Metric UFLP admits constant-factor approximation algorithms. Per the literature known to the author, the best published ratio is about 1.488 with a hardness bound near 1.463; these figures may have been updated, so verify current results.

### Worked Example 1: Branch-and-Bound and a Gomory Cut

**Example**

Maximize $z = 5x_1 + 4x_2$ subject to:

$$6x_1 + 4x_2 \le 24, \qquad x_1 + 2x_2 \le 6, \qquad x_1, x_2 \in \mathbb{Z}_{\ge 0}$$

*Root LP relaxation:* the optimum is $x = (3, 1.5)$ with $z = 21$, so $x_2$ is fractional.

*Branch on $x_2$:*

- **$x_2 \le 1$:** the LP optimum is $x = (10/3, 1)$, $z \approx 20.67$, so $x_1$ is fractional.
- **$x_2 \ge 2$:** the LP optimum is $x = (2, 2)$, $z = 18$, which is integer-feasible and gives incumbent 18.

*Branch the $x_2 \le 1$ node on $x_1$:*

- **$x_1 \le 3$:** $x = (3, 1)$, $z = 19$, integer-feasible and a new incumbent of 19.
- **$x_1 \ge 4$:** $x = (4, 0)$, $z = 20$, integer-feasible and a new incumbent of 20.

| Node | Added restriction | LP solution | LP objective | Status |
| --- | --- | --- | --- | --- |
| 0 | none | (3, 1.5) | 21 | Fractional, branch on $x_2$ |
| 1 | $x_2 \le 1$ | (10/3, 1) | 20.67 | Fractional, branch on $x_1$ |
| 2 | $x_2 \ge 2$ | (2, 2) | 18 | Integer, incumbent = 18 |
| 3 | $x_2 \le 1,\ x_1 \le 3$ | (3, 1) | 19 | Integer, incumbent = 19 |
| 4 | $x_2 \le 1,\ x_1 \ge 4$ | (4, 0) | 20 | Integer, incumbent = 20 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 480" width="800" height="480" role="img" aria-label="Branch-and-bound tree (svg_diagram)">
<title>Branch-and-Bound Tree for Worked Example 1 (svg_diagram)</title>
<rect width="800" height="480" fill="#ffffff" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Branch-and-Bound Tree (svg_diagram)</text>
<line x1="400" y1="120" x2="230" y2="200" stroke="#555555" stroke-width="2" />
<line x1="400" y1="120" x2="610" y2="200" stroke="#555555" stroke-width="2" />
<line x1="230" y1="265" x2="120" y2="345" stroke="#555555" stroke-width="2" />
<line x1="230" y1="265" x2="340" y2="345" stroke="#555555" stroke-width="2" />
<text x="285" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">x2 ≤ 1</text>
<text x="520" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">x2 ≥ 2</text>
<text x="140" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">x1 ≤ 3</text>
<text x="320" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">x1 ≥ 4</text>
<rect x="300" y="55" width="200" height="65" rx="8" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<text x="400" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Node 0 (root LP)</text>
<text x="400" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">x=(3, 1.5) z=21</text>
<rect x="110" y="200" width="240" height="65" rx="8" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<text x="230" y="227" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Node 1: fractional</text>
<text x="230" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">x=(3.33, 1) z=20.67</text>
<rect x="490" y="200" width="240" height="65" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="610" y="227" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Node 2: integer feasible</text>
<text x="610" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">x=(2, 2) z=18</text>
<rect x="20" y="345" width="200" height="65" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="120" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Node 3: integer feasible</text>
<text x="120" y="393" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">x=(3, 1) z=19</text>
<rect x="240" y="345" width="200" height="65" rx="8" fill="#c8e6c9" stroke="#1b5e20" stroke-width="3" />
<text x="340" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Node 4: optimal</text>
<text x="340" y="393" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">x=(4, 0) z=20</text>
<text x="400" y="445" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Maximization: best integer solution is z=20 at x=(4, 0)</text>
<text x="400" y="466" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Orange = fractional LP (branch further); green = integer feasible (fathomed)</text>
</svg>

*Pruning by bound:* the objective coefficients and variables are integers, so $z$ is always an integer. The Node 1 bound 20.67 can be rounded down to 20. If Node 4 were processed first (incumbent 20), Nodes 2 and 3 (bounds 18 and 19) would be pruned by bound without further work. The processing order above is one possible order.

*Gomory cut at the root:* with slack variables $s_1, s_2$, the optimal tableau row for $x_2$ is:

$$x_2 - \tfrac{1}{8}s_1 + \tfrac{3}{4}s_2 = \tfrac{3}{2}$$

The fractional parts are $\tfrac{7}{8}$ for $s_1$, $\tfrac{3}{4}$ for $s_2$, and $\tfrac{1}{2}$ for the right-hand side, so the cut is $\tfrac{7}{8}s_1 + \tfrac{3}{4}s_2 \ge \tfrac{1}{2}$. Substituting $s_1 = 24 - 6x_1 - 4x_2$ and $s_2 = 6 - x_1 - 2x_2$ gives:

$$6x_1 + 5x_2 \le 25$$

This cut removes the fractional point $(3, 1.5)$, since $6(3)+5(1.5)=25.5$, but keeps every integer-feasible point. Re-solving the LP with the cut gives $x=(10/3, 1)$ with $z \approx 20.67$, tightening the root bound from 21.

**Conclusion**

The optimum is $x^*=(4,0)$ with $z^*=20$. Both branching and cutting tighten the LP bound, and solvers combine them.

### Worked Example 2: Uncapacitated Facility Location by Enumeration and Solver

**Example**

Three candidate facilities serve four customers. Opening costs are $f = (30, 25, 28)$ for F1, F2, F3. Assignment costs $c_{ij}$ (cost units):

|  | C1 | C2 | C3 | C4 |
| --- | --- | --- | --- | --- |
| F1 | 10 | 20 | 40 | 50 |
| F2 | 40 | 15 | 10 | 30 |
| F3 | 50 | 45 | 20 | 10 |

With only three candidates, all $2^3-1 = 7$ nonempty subsets can be enumerated, each customer being assigned to its cheapest open facility:

| Open set | Fixed cost | Assignment cost | Total |
| --- | --- | --- | --- |
| {F1} | 30 | 120 | 150 |
| {F2} | 25 | 95 | 120 |
| {F3} | 28 | 125 | 153 |
| {F1, F2} | 55 | 65 | 120 |
| {F1, F3} | 58 | 60 | **118** |
| {F2, F3} | 53 | 75 | 128 |
| {F1, F2, F3} | 83 | 45 | 128 |

The optimum is {F1, F3} with total cost 118: C1 and C2 go to F1, and C3 and C4 go to F3. Enumeration grows as $2^{|I|}$, which is why exact solvers are needed at realistic sizes. Enumeration also serves as a correctness check for a MIP model on a small instance.

```python
import pulp

facilities = ["F1", "F2", "F3"]
customers = ["C1", "C2", "C3", "C4"]
fixed = {"F1": 30, "F2": 25, "F3": 28}
cost = {
    "F1": {"C1": 10, "C2": 20, "C3": 40, "C4": 50},
    "F2": {"C1": 40, "C2": 15, "C3": 10, "C4": 30},
    "F3": {"C1": 50, "C2": 45, "C3": 20, "C4": 10},
}

model = pulp.LpProblem("UFLP", pulp.LpMinimize)
y = pulp.LpVariable.dicts("open", facilities, cat=pulp.LpBinary)
x = pulp.LpVariable.dicts("assign", (facilities, customers), lowBound=0, upBound=1)

# Objective: fixed opening costs + assignment costs
model += (
    pulp.lpSum(fixed[i] * y[i] for i in facilities)
    + pulp.lpSum(cost[i][j] * x[i][j] for i in facilities for j in customers)
)

# Each customer fully served
for j in customers:
    model += pulp.lpSum(x[i][j] for i in facilities) == 1, f"serve_{j}"

# Disaggregated (strong) linking constraints
for i in facilities:
    for j in customers:
        model += x[i][j] <= y[i], f"link_{i}_{j}"

model.solve(pulp.PULP_CBC_CMD(msg=False))

print("Status:", pulp.LpStatus[model.status])
print("Total cost:", pulp.value(model.objective))
print("Open:", [i for i in facilities if y[i].value() > 0.5])
for j in customers:
    for i in facilities:
        if x[i][j].value() > 0.5:
            print(f"{j} -> {i}")
```

**Output**

```text
Status: Optimal
Total cost: 118.0
Open: ['F1', 'F3']
C1 -> F1
C2 -> F1
C3 -> F3
C4 -> F3
```

The solver result matches the enumeration. Exact formatting of printed values may vary with PuLP and solver versions.

### Worked Example 3: Capacitated Facility Location (Mixed-Integer)

**Example**

Two candidate facilities serve three customers with demands $d = (30, 40, 20)$ units (total 90). Facility data: F1 has fixed cost 100 and capacity 60; F2 has fixed cost 120 and capacity 100. Unit shipping costs:

|  | C1 | C2 | C3 |
| --- | --- | --- | --- |
| F1 | 2 | 4 | 6 |
| F2 | 5 | 3 | 1 |

Reasoning by hand:

- F1 alone is infeasible (capacity 60 < demand 90).
- F2 alone: shipping $30(5)+40(3)+20(1)=290$, plus fixed 120, gives **410**.
- Both open: each customer uses its cheapest facility (C1 from F1, C2 and C3 from F2), shipping $60+120+20=200$, plus fixed 220, gives 420.

The optimum is to open only F2, at cost 410.

```python
import pulp

facilities = ["F1", "F2"]
customers = ["C1", "C2", "C3"]
fixed = {"F1": 100, "F2": 120}
capacity = {"F1": 60, "F2": 100}
demand = {"C1": 30, "C2": 40, "C3": 20}
unit_cost = {
    "F1": {"C1": 2, "C2": 4, "C3": 6},
    "F2": {"C1": 5, "C2": 3, "C3": 1},
}

model = pulp.LpProblem("CFLP", pulp.LpMinimize)
y = pulp.LpVariable.dicts("open", facilities, cat=pulp.LpBinary)
q = pulp.LpVariable.dicts("flow", (facilities, customers), lowBound=0)  # continuous units

model += (
    pulp.lpSum(fixed[i] * y[i] for i in facilities)
    + pulp.lpSum(unit_cost[i][j] * q[i][j] for i in facilities for j in customers)
)

for j in customers:                       # satisfy demand
    model += pulp.lpSum(q[i][j] for i in facilities) == demand[j]

for i in facilities:                      # capacity linked to open decision
    model += pulp.lpSum(q[i][j] for j in customers) <= capacity[i] * y[i]
    for j in customers:                   # valid strengthening constraint
        model += q[i][j] <= demand[j] * y[i]

model.solve(pulp.PULP_CBC_CMD(msg=False))

print("Status:", pulp.LpStatus[model.status])
print("Total cost:", pulp.value(model.objective))
print("Open:", [i for i in facilities if y[i].value() > 0.5])
for i in facilities:
    for j in customers:
        if q[i][j].value() > 1e-6:
            print(f"{i} -> {j}: {q[i][j].value()}")
```

**Output**

```text
Status: Optimal
Total cost: 410.0
Open: ['F2']
F2 -> C1: 30.0
F2 -> C2: 40.0
F2 -> C3: 20.0
```

#### Pure Integer Example with SciPy

SciPy (version 1.9 or later) exposes a MILP interface backed by the HiGHS solver. This solves Worked Example 1 directly:

```python
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds

c = np.array([-5, -4])                       # maximize 5x1+4x2 -> minimize negative
A = np.array([[6, 4], [1, 2]])
constraints = LinearConstraint(A, -np.inf, np.array([24, 6]))
res = milp(c, constraints=constraints, integrality=np.ones(2), bounds=Bounds(0, np.inf))

print(res.x, -res.fun)
```

**Output**

```text
[4. 0.] 20.0
```

### Total Unimodularity: When Integrality Is Free

A matrix is **totally unimodular (TU)** if every square submatrix has determinant in $\{-1, 0, 1\}$. If $A$ is TU and $b$ is integral, every vertex of $\{x : Ax \le b,\ x \ge 0\}$ is integral, so the LP solves the IP directly.

- The **assignment** and **transportation** problems have TU constraint matrices. Once the set of open facilities is fixed in a CFLP and demands and capacities are integral, the resulting flow subproblem has an integral optimal solution (with integer flows, not single-sourcing).
- Adding side constraints (capacity-linked binaries, single-sourcing restrictions, a cardinality constraint combined with other structure) generally destroys the TU property.
- Covering-type matrices in LSCP are not TU in general, which is why those models require genuine integer programming.

### Computational Complexity

- UFLP, CFLP, general-graph $p$-median, $p$-center, and set covering are NP-hard. UFLP can be reduced from set covering.
- Special structures can be easier. For example, $p$-median on tree networks admits polynomial-time algorithms.
- NP-hardness is a worst-case statement. Modern branch-and-cut solvers often solve UFLP instances with hundreds of candidates and thousands of customers to optimality [Inference: depends heavily on cost structure, hardware, and solver]. Problems with weak relaxations, such as $p$-center and single-source CFLP with tight capacities, are typically harder.
- Model size grows as $|I||J|$. With 500 candidates and 5,000 customers, a disaggregated UFLP has 2.5 million assignment variables and 2.5 million linking constraints. Restrict arcs by distance radius or candidate screening to control size.

### Practical Solver Usage

| Setting | Purpose |
| --- | --- |
| Time limit | Stop with the best incumbent and bound after a fixed duration |
| Relative / absolute MIP gap | Stop when the proven gap falls below tolerance (definitions differ among solvers) |
| Threads | Parallel tree search |
| Warm start / initial incumbent | Supply a heuristic solution (e.g., from a greedy-swap heuristic) to prune early |
| Branching priorities | Branch on facility-open variables $y_i$ before assignment variables |
| Presolve and cut emphasis | Adjust effort at the root; behavior varies by solver and version |
| Solution pool | Retain several near-optimal solutions for scenario comparison |

Open-source options include HiGHS, CBC, SCIP, and GLPK. Commercial options include Gurobi, CPLEX, Xpress, and COPT. Modeling interfaces include PuLP, Pyomo, OR-Tools, JuMP, and CVXPY. Branching, cut generation, and default tolerances differ across solvers and versions, so node counts and run times will vary.

### Common Pitfalls

- **Omitting or aggregating linking constraints:** this either breaks the model or weakens the relaxation.
- **Oversized big-M values:** these loosen the LP bound and risk numerical leakage through integrality tolerances.
- **Treating "Optimal" as always a proven optimum:** a run stopped at a nonzero gap reports the best incumbent, not a proven optimum. Check the reported gap and status.
- **Using unrounded binaries:** values such as 0.999999 appear because of tolerances. Round when extracting solutions, as with the `> 0.5` test above.
- **Infeasible capacity:** if total capacity of candidate sites is below total demand, the model is infeasible. Verify with $\sum_i s_i \ge \sum_j d_j$ before solving.
- **Symmetry:** identical candidate facilities produce many equivalent solutions that slow B&B. Add ordering constraints such as $y_1 \ge y_2$ among identical candidates.
- **Inconsistent units:** mixing distance units, currency, or per-period and per-year costs in $f_i$ and $c_{ij}$ yields meaningless trade-offs.
- **Using straight-line distance blindly:** Euclidean (CoG-style) distances can misrepresent road or network distances. Use network travel times where they matter.
- **Declaring $x_{ij}$ binary unnecessarily:** in UFLP-type models this adds solve effort without changing the optimum.

**Key Points**

- IP/MIP represents discrete facility decisions that continuous CoG methods cannot.
- The LP relaxation provides bounds, and its tightness (the integrality gap) governs solver performance.
- Strong formulations (disaggregated linking constraints, tight big-M values, valid inequalities) are often more important than solver tuning.
- Branch-and-cut combines LP bounding, branching, cuts, and heuristics. Lagrangian relaxation and Benders decomposition exploit structure at larger scale.
- Transportation-type subproblems are TU, so fixed-open-set flows are integral without further effort.
- Always validate a model on a small instance by enumeration and check solver status, gap, and tolerances.

**Conclusion**

IP/MIP provides the discrete-decision foundation for facility location. Binary variables encode open or closed choices, linking and capacity constraints encode operations, and relaxation-based algorithms provide both solutions and optimality guarantees. Continuous CoG results work best as inputs (candidate generation, clustering, warm starts) to MIP models rather than as final answers when real-world constraints apply.

**Related Topics**

- Linear programming duality and sensitivity analysis
- Weber problem and the Weiszfeld algorithm
- Lagrangian relaxation and subgradient optimization in depth
- Benders decomposition and cut-strengthening techniques
- Branch-and-price and column generation for location-routing
- Lot-sizing and multi-echelon network design MIPs
- Stochastic and robust facility location
- Heuristics: greedy add/drop, interchange, and metaheuristics for large instances
- Demand aggregation and candidate-site screening