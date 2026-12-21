## Linear Programming and Duality Essentials


### Overview

A **linear program (LP)** optimizes a linear objective over a region defined by linear equalities and inequalities. LPs are the computational backbone of facility location and supply-chain network design: the continuous relaxations of the p-median, fixed-charge, and covering formulations are LPs, transportation and assignment subproblems are LPs, and the lower bounds that drive branch-and-bound come from LP relaxations and their duals.

**Duality** associates with every LP a companion LP (its dual) whose optimal value matches the original when both are feasible. The dual variables are **shadow prices**: they quantify how the optimal cost changes when a right-hand side (a demand, a capacity, a budget) changes. Duality also supplies optimality certificates, stopping criteria, and the foundations of Lagrangian relaxation, Benders decomposition, and dual-ascent algorithms for facility location.

**Key Points**

- An LP has a convex, polyhedral feasible region, and an optimal solution (if one exists) occurs at an **extreme point (vertex)**.
- Every LP has exactly one of three outcomes: optimal solution, infeasible, or unbounded.
- Weak duality always holds; strong duality holds whenever the primal has a finite optimum.
- Complementary slackness links primal and dual optimal solutions and gives a practical test for optimality.
- LP relaxations of facility location problems give lower bounds (for minimization); their quality depends on how tightly the constraints are written.
- LPs are solvable in polynomial time (interior-point and ellipsoid methods), and the simplex method is typically very fast in practice even though its worst case is exponential.

### Standard Forms

#### General Form

$$\min\; \mathbf{c}^\top\mathbf{x}\quad\text{s.t.}\quad A\mathbf{x}\ge\mathbf{b},\;\; \mathbf{x}\ge\mathbf{0}$$

with $\mathbf{x}\in\mathbb{R}^n$, $A\in\mathbb{R}^{m\times n}$, $\mathbf{b}\in\mathbb{R}^m$, $\mathbf{c}\in\mathbb{R}^n$.

#### Equality (Standard Computational) Form

Simplex implementations work with

$$\min\; \mathbf{c}^\top\mathbf{x}\quad\text{s.t.}\quad A\mathbf{x}=\mathbf{b},\;\; \mathbf{x}\ge\mathbf{0},\;\;\mathbf{b}\ge\mathbf{0}$$

#### Conversion Rules

| Original element | Transformation |
| --- | --- |
| Maximize $f(\mathbf{x})$ | Minimize $-f(\mathbf{x})$ |
| Inequality $\mathbf{a}^\top\mathbf{x}\le b$ | Add slack $s\ge0$: $\mathbf{a}^\top\mathbf{x}+s=b$ |
| Inequality $\mathbf{a}^\top\mathbf{x}\ge b$ | Subtract surplus $s\ge0$: $\mathbf{a}^\top\mathbf{x}-s=b$ |
| Free variable $x_j$ | Write $x_j=x_j^+-x_j^-$ with $x_j^\pm\ge0$ |
| Negative right-hand side | Multiply the constraint by $-1$ |
| Absolute value $\lvert x\rvert$ in a minimized objective | Introduce $u\ge x$, $u\ge-x$ and minimize $u$ |
| Maximum $\max_i f_i(\mathbf{x})$ in a minimized objective | Introduce $z\ge f_i(\mathbf{x})$ for each $i$ and minimize $z$ |

The last two rows are how rectilinear-distance and minimax location problems become LPs.

**Example: A Small Transportation LP**

Two plants (supply $30$, $40$) ship to two customers (demand $35$, $35$). Unit costs: plant 1 to customers 1 and 2 are $4$ and $6$; plant 2 to customers 1 and 2 are $5$ and $3$. Let $x_{ij}$ be the shipment.

$$\min\;4x_{11}+6x_{12}+5x_{21}+3x_{22}$$



$$\text{s.t.}\;\; x_{11}+x_{12}\le30,\;\; x_{21}+x_{22}\le40,\;\; x_{11}+x_{21}=35,\;\; x_{12}+x_{22}=35,\;\; x_{ij}\ge0$$

Total supply ($70$) equals total demand ($70$), so all supply is used. Try shipping plant 1 entirely to customer 1 ($x_{11}=30$), then customer 1 needs $5$ more from plant 2 ($x_{21}=5$), and plant 2 sends the remaining $35$ to customer 2 ($x_{22}=35$).

| Variable | Value |
| --- | --- |
| $x_{11}$ | $30$ |
| $x_{12}$ | $0$ |
| $x_{21}$ | $5$ |
| $x_{22}$ | $35$ |

**Output**

Total cost $=4(30)+5(5)+3(35)=120+25+105=250$. This is optimal (verified by duality below).

### Geometry and the Simplex Method

#### Feasible Region and Vertices

The feasible set $\{\mathbf{x}:A\mathbf{x}=\mathbf{b},\mathbf{x}\ge\mathbf{0}\}$ is a **polyhedron**. A **basic feasible solution (BFS)** corresponds to a vertex: choose $m$ linearly independent columns of $A$ (the **basis** $B$), set the other variables (non-basic) to zero, and solve $B\mathbf{x}_B=\mathbf{b}$, requiring $\mathbf{x}_B\ge\mathbf{0}$.

**Fundamental theorem of LP:** if an LP has an optimal solution, it has an optimal basic feasible solution. This reduces the search from a continuum to a finite set of vertices.

#### The Simplex Method

| Step | Operation |
| --- | --- |
| 1. Start | Find an initial BFS (Phase I with artificial variables if none is obvious) |
| 2. Price | Compute reduced costs $\bar c_j=c_j-\mathbf{c}_B^\top B^{-1}\mathbf{a}_j$ for non-basic variables |
| 3. Test | If all $\bar c_j\ge0$ (minimization), the current BFS is optimal; stop |
| 4. Enter | Choose a non-basic variable with $\bar c_j<0$ to enter the basis |
| 5. Ratio test | Compute the largest step before a basic variable hits zero; that variable leaves |
| 6. Pivot | Update the basis and repeat |

Each pivot moves along an edge of the polyhedron to an adjacent vertex without increasing the objective. **Degeneracy** (a basic variable at zero) can produce pivots with no progress, and cycling is prevented by rules such as Bland's rule. [Inference] On typical practical instances, simplex requires a number of pivots that is a modest multiple of the number of constraints, but there is no guarantee of this.

#### Alternative Algorithms

| Method | Idea | Typical strength |
| --- | --- | --- |
| Primal simplex | Maintain primal feasibility, improve the objective | Warm starts after small changes |
| Dual simplex | Maintain dual feasibility, restore primal feasibility | Re-solves after adding constraints or cuts (branch-and-bound) |
| Interior-point (barrier) | Follow a path through the interior to the optimum | Very large, sparse LPs; polynomial-time guarantees |
| Network simplex | Simplex specialized to flow structure | Transportation, assignment, min-cost flow |
| Column generation | Add columns on demand via pricing | Problems with huge numbers of variables |

Solver performance depends heavily on problem structure, presolve, scaling, and implementation.

### Linear Programming Duality

#### The Dual of a Primal LP

For the primal (P) and its dual (D):

$$\text{(P)}\;\;\min\;\mathbf{c}^\top\mathbf{x}\;\;\text{s.t.}\;\;A\mathbf{x}\ge\mathbf{b},\;\mathbf{x}\ge\mathbf{0}$$



$$\text{(D)}\;\;\max\;\mathbf{b}^\top\mathbf{y}\;\;\text{s.t.}\;\;A^\top\mathbf{y}\le\mathbf{c},\;\mathbf{y}\ge\mathbf{0}$$

Each primal constraint corresponds to a dual variable, and each primal variable corresponds to a dual constraint. The dual of the dual is the primal.

#### Primal-Dual Conversion Table

| Primal (minimize) | Dual (maximize) |
| --- | --- |
| Constraint $\mathbf{a}_i^\top\mathbf{x}\ge b_i$ | Variable $y_i\ge0$ |
| Constraint $\mathbf{a}_i^\top\mathbf{x}\le b_i$ | Variable $y_i\le0$ |
| Constraint $\mathbf{a}_i^\top\mathbf{x}=b_i$ | Variable $y_i$ free |
| Variable $x_j\ge0$ | Constraint $\mathbf{a}^{j\top}\mathbf{y}\le c_j$ |
| Variable $x_j\le0$ | Constraint $\mathbf{a}^{j\top}\mathbf{y}\ge c_j$ |
| Variable $x_j$ free | Constraint $\mathbf{a}^{j\top}\mathbf{y}=c_j$ |
| Objective coefficients $\mathbf{c}$ | Right-hand sides |
| Right-hand sides $\mathbf{b}$ | Objective coefficients |

Here $\mathbf{a}^j$ denotes column $j$ of $A$.

#### Weak Duality

For any primal-feasible $\mathbf{x}$ and dual-feasible $\mathbf{y}$:

$$\mathbf{b}^\top\mathbf{y}\le\mathbf{y}^\top A\mathbf{x}\le\mathbf{c}^\top\mathbf{x}$$

The first inequality uses $\mathbf{y}\ge\mathbf{0}$ and $A\mathbf{x}\ge\mathbf{b}$; the second uses $\mathbf{x}\ge\mathbf{0}$ and $A^\top\mathbf{y}\le\mathbf{c}$. Every dual-feasible solution therefore yields a **lower bound** on the primal optimum (for a minimization primal), and any feasible dual solution can serve as a bound even if it is not optimal. This is the mechanism behind dual-ascent lower bounds for facility location.

#### Strong Duality

If the primal has a finite optimal solution, the dual does too, and the optimal values are equal:

$$\min\;\mathbf{c}^\top\mathbf{x}=\max\;\mathbf{b}^\top\mathbf{y}$$

#### Possible Primal-Dual Outcomes

| Primal | Dual | Possible? |
| --- | --- | --- |
| Optimal | Optimal | Yes (equal values) |
| Unbounded | Infeasible | Yes |
| Infeasible | Unbounded | Yes |
| Infeasible | Infeasible | Yes (rare, but possible) |
| Unbounded | Unbounded | No |
| Optimal | Infeasible or unbounded | No |

#### Complementary Slackness

Feasible solutions $\mathbf{x}$ and $\mathbf{y}$ are both optimal if and only if

$$x_j\,(c_j-\mathbf{a}^{j\top}\mathbf{y})=0\;\;\forall j,\qquad y_i\,(\mathbf{a}_i^\top\mathbf{x}-b_i)=0\;\;\forall i$$

In words: a variable can be positive only if its dual constraint is tight, and a dual variable can be positive only if its primal constraint is tight. This yields an optimality check and a way to recover one solution from the other.

**Example: Dualizing the Transportation LP**

Using the transportation LP above, attach dual variables $u_1,u_2\le0$ to the supply constraints (written $\le$) and free variables $v_1,v_2$ to the demand constraints (equalities). In the common form for transportation, the dual constraints are

$$v_j-u_i'\le c_{ij}\quad\text{for each arc }(i,j),$$

where $u_i'=-u_i\ge0$ is the price of a unit of supply at plant $i$, and the dual objective is $\max\;35v_1+35v_2-30u_1'-40u_2'$.

Use complementary slackness with the primal solution $x_{11},x_{21},x_{22}>0$, so the corresponding dual constraints are tight:

| Tight arc | Equation |
| --- | --- |
| $(1,1)$ | $v_1-u_1'=4$ |
| $(2,1)$ | $v_1-u_2'=5$ |
| $(2,2)$ | $v_2-u_2'=3$ |

Both supply constraints are tight (all supply used), so $u_1',u_2'$ may be positive; set $u_2'=0$ to fix the free scale of the system (one degree of freedom remains, and the shift is absorbed by the objective only if supply and demand totals balance, which they do). Then $v_1=5$, $v_2=3$, $u_1'=v_1-4=1$.

Check the remaining arc $(1,2)$: $v_2-u_1'=3-1=2\le6$. Feasible, and the arc is slack, matching $x_{12}=0$.

**Output**

Dual objective: $35(5)+35(3)-30(1)-40(0)=175+105-30=250$, equal to the primal cost $250$. Strong duality confirms that the primal solution is optimal. Plant 1's supply price is $1$: one extra unit of plant-1 capacity (with demand fixed) would lower cost by $1$, in the direction in which total supply can be increased.

### Interpreting Dual Variables as Shadow Prices

At an optimal basis $B$, the dual solution is $\mathbf{y}^*=\mathbf{c}_B^\top B^{-1}$. If the right-hand side $b_i$ changes by a small $\Delta$ and the optimal basis remains feasible, the optimal objective changes by $y_i^*\Delta$:

$$\frac{\partial z^*}{\partial b_i}=y_i^*$$

| Constraint type in a location model | Shadow price meaning |
| --- | --- |
| Capacity $\sum_ih_ix_{ij}\le K_j$ | Value (cost saving) of one more unit of capacity at site $j$ |
| Demand satisfaction $\sum_jx_{ij}=1$ | Marginal cost of serving customer $i$ |
| Budget $\sum_jf_jy_j\le B$ | Value of an extra unit of budget |
| Service coverage $\sum_{j\in N_i}y_j\ge1$ | Marginal cost of requiring coverage of customer $i$ |
| Linking $x_{ij}\le y_j$ | Value of relaxing the opening requirement for site $j$ |

The **reduced cost** $\bar c_j=c_j-\mathbf{a}^{j\top}\mathbf{y}^*$ gives the amount by which a non-basic variable's cost must fall before it becomes attractive. Shadow prices are valid only within a **range of feasibility** of the right-hand side; beyond it, the optimal basis changes and the price jumps. They are local, marginal values rather than prices for large changes.

**Example: Shadow Price of Capacity**

In the transportation example, the shadow price on plant 1 capacity is $1$. Increasing plant-1 supply from $30$ to $31$ while reducing plant-2 supply to $39$ (to keep totals balanced) changes cost by $y_1'-y_2'=1-0$ in the cheaper direction.

New feasible solution: $x_{11}=31$, $x_{21}=4$, $x_{22}=35$, cost $=4(31)+5(4)+3(35)=124+20+105=249$.

**Output**

Cost drops from $250$ to $249$, a saving of exactly $1$, matching the dual variable. The interpretation is limited to this local range.

### Sensitivity Analysis

| Change | Question | Tool |
| --- | --- | --- |
| Objective coefficient $c_j$ | How far can $c_j$ move before the basis changes? | Cost ranging (reduced costs stay nonnegative) |
| Right-hand side $b_i$ | How far can $b_i$ move before the basis becomes infeasible? | RHS ranging ($B^{-1}\mathbf{b}\ge\mathbf{0}$) |
| New variable | Is a new activity profitable? | Compute its reduced cost with current $\mathbf{y}^*$ |
| New constraint | Is the current solution still feasible? | Check; if violated, re-optimize with the dual simplex |

**Example: Pricing Out a New Route**

A new shipping lane from plant 1 to customer 2 offers cost $c_{12}'=1.5$ instead of $6$. Its reduced cost is $c_{12}'-(v_2-u_1')=1.5-(3-1)=-0.5<0$.

**Output**

The negative reduced cost means the new lane would improve the solution, so it should enter the basis and the plan should be re-optimized. At cost $6$ (reduced cost $+4$) it stays unused. The break-even lane cost is $2$, the value at which the reduced cost equals zero.

### Duality and Facility Location Models

#### LP Relaxation of the Uncapacitated Fixed-Charge Problem

$$\min\sum_jf_jy_j+\sum_{i,j}h_ic_{ij}x_{ij}\;\;\text{s.t.}\;\;\sum_jx_{ij}=1,\;\;x_{ij}\le y_j,\;\;x_{ij},y_j\ge0$$

Assign dual variable $v_i$ to the demand constraint and $\alpha_{ij}\ge0$ to the linking constraint. Eliminating $\alpha_{ij}$ by taking it at its smallest feasible value gives the compact dual

$$\max\sum_iv_i\;\;\text{s.t.}\;\;\sum_i\max(0,\,v_i-h_ic_{ij})\le f_j\;\;\forall j$$

**Interpretation:** $v_i$ is the "price" that customer $i$ is willing to pay, and each site $j$ collects contributions $v_i-h_ic_{ij}$ from the customers whose price exceeds their service cost; the sum of contributions at a site cannot exceed its fixed opening cost. Any feasible $\mathbf{v}$ yields a lower bound $\sum_iv_i$ on the optimal cost. This is the structure exploited by Erlenkotter's **dual-ascent (DUALOC)** procedure.

**Example: Dual Bound for a Small UFLP**

Two customers with $h_i=1$ and two sites with $f_1=f_2=10$. Service costs: $c_{11}=2$, $c_{12}=6$, $c_{21}=6$, $c_{22}=2$.

Try $v_1=v_2=7$:

| Site | Contributions $\max(0,v_i-c_{ij})$ | Sum | Limit $f_j$ | Feasible? |
| --- | --- | --- | --- | --- |
| 1 | customer 1: $5$; customer 2: $1$ | $6$ | $10$ | Yes |
| 2 | customer 1: $1$; customer 2: $5$ | $6$ | $10$ | Yes |

Try raising to $v_1=v_2=10$: site 1 contributions are $8+4=12>10$, infeasible. Try $v_1=v_2=8.5$: site 1 contributions are $6.5+2.5=9\le10$, feasible. Try $v_1=v_2=9$: contributions are $7+3=10\le10$, feasible and tight.

**Output**

The dual bound is $\sum_iv_i=18$. The best integer solution opens both sites at cost $10+10+2+2=24$, or opens one site at cost $10+2+6=18$. The one-site solution costs exactly $18$, so the bound is tight here and certifies optimality. In general a gap between the dual bound and the best integer solution remains and must be closed by branching.

#### Covering Models

The LP relaxation of the location set covering problem is $\min\sum_jy_j$ s.t. $\sum_{j\in N_i}y_j\ge1$, $y_j\ge0$. Its dual is a fractional packing problem, $\max\sum_i\pi_i$ s.t. $\sum_{i:j\in N_i}\pi_i\le1$ for each $j$, $\pi_i\ge0$. Any feasible packing gives a lower bound on the number of facilities required, and a set of demand points with pairwise-disjoint coverage sets certifies a lower bound equal to its size.

#### p-Median and Integrality

For the p-median LP relaxation, solutions are often integral on moderate instances, but fractional solutions occur and the integrality gap is not zero in general. Strong formulations (with $x_{ij}\le y_j$ rather than aggregated linking) give tighter relaxations.

### Integer Programming Connections

| Concept | Role of LP and duality |
| --- | --- |
| LP relaxation | Drop integrality; optimum is a lower bound (minimization) |
| Integrality gap | Ratio or difference between the integer optimum and the LP bound |
| Branch-and-bound | Solve an LP at each node; prune with the LP bound; dual simplex re-solves after each branch |
| Cutting planes | Add valid inequalities that cut off fractional LP solutions |
| Reduced-cost fixing | If $z_{LP}+\bar c_j>z_{UB}$, variable $x_j$ can be fixed at $0$ |
| Lagrangian relaxation | Dualize hard constraints with multipliers; bound is at least as good as the LP bound only if the subproblem lacks the integrality property |
| Benders decomposition | Dual variables of the second-stage LP generate optimality and feasibility cuts for the first-stage decisions |
| Dantzig-Wolfe / column generation | Dual prices drive the pricing subproblem |

**Example: Reduced-Cost Fixing**

Suppose an LP relaxation has value $z_{LP}=100$, the best known integer solution has cost $z_{UB}=105$, and a non-basic variable (a site's opening variable currently at zero) has reduced cost $\bar c_j=7$.

**Output**

Forcing this variable to $1$ would raise the LP bound to at least $100+7=107>105$, so it cannot appear in any solution better than $105$. The variable can be permanently fixed at $0$, which shrinks the search.

### Infeasibility, Unboundedness, and Farkas' Lemma

**Farkas' lemma:** exactly one of the following has a solution: (i) $A\mathbf{x}=\mathbf{b}$, $\mathbf{x}\ge\mathbf{0}$; (ii) $A^\top\mathbf{y}\ge\mathbf{0}$ with $\mathbf{b}^\top\mathbf{y}<0$. A vector $\mathbf{y}$ of type (ii) is a **certificate of infeasibility**.

An unbounded primal has a feasible direction $\mathbf{d}\ge\mathbf{0}$ with $A\mathbf{d}=\mathbf{0}$ and $\mathbf{c}^\top\mathbf{d}<0$ (a **ray**). In location models, infeasibility often arises from capacity totals below demand or a coverage radius too small for the candidate sites; unboundedness usually signals a missing constraint.

**Example: Infeasibility Certificate**

Total capacity is $60$ but total demand is $70$ in a model with constraints $\sum_jx_{ij}=1$ (demand) and $\sum_ih_ix_{ij}\le K_j$ (capacity). Summing all demand constraints (weighted by $h_i$) and all capacity constraints gives $70\le60$.

**Output**

The weighted sum of constraints yields a contradiction, which is exactly a Farkas certificate. The remedy is to add outsourcing or unserved-demand variables $u_i$ with a penalty, as in stochastic location models.

### Workflow for Solving and Interpreting an LP

```mermaid
flowchart TD
    A["Formulate: variables, objective, constraints"] --> B["Convert: slack, surplus, free variables"]
    B --> C["Solve: simplex, dual simplex, or barrier"]
    C --> D{"Status?"}
    D -- "Optimal" --> E["Extract primal x, dual y, reduced costs"]
    D -- "Infeasible" --> F["Find certificate (Farkas);<br/>relax constraints or add slack variables"]
    D -- "Unbounded" --> G["Find the ray;<br/>add missing bounds or constraints"]
    E --> H["Check complementary slackness<br/>and duality gap = 0"]
    H --> I["Sensitivity: shadow prices,<br/>ranging, new columns"]
    I --> J{"Integer variables present?"}
    J -- "Yes" --> K["Use LP as relaxation:<br/>branch-and-bound, cuts, decomposition"]
    J -- "No" --> L["Report solution and shadow prices"]
```

### Visual Summary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="Arial, Helvetica, sans-serif">
<title>Primal-Dual Relationship and Feasible Region (svg_diagram)</title>
<rect x="0" y="0" width="700" height="380" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Primal-Dual Relationship and Feasible Region (svg_diagram)</text>
<line x1="50" y1="320" x2="320" y2="320" stroke="#444444" stroke-width="1.5" />
<line x1="50" y1="320" x2="50" y2="60" stroke="#444444" stroke-width="1.5" />
<text x="326" y="324" font-size="11" fill="#333333">x1</text>
<text x="40" y="56" font-size="11" fill="#333333">x2</text>
<polygon points="50,320 50,150 130,100 230,130 280,220 220,320" fill="#e8f1fb" stroke="#4a78b5" stroke-width="2" />
<circle cx="130" cy="100" r="5" fill="#4a78b5" />
<circle cx="230" cy="130" r="6" fill="#c0392b" />
<circle cx="280" cy="220" r="5" fill="#4a78b5" />
<circle cx="220" cy="320" r="5" fill="#4a78b5" />
<circle cx="50" cy="150" r="5" fill="#4a78b5" />
<circle cx="50" cy="320" r="5" fill="#4a78b5" />
<line x1="170" y1="60" x2="300" y2="190" stroke="#9a4f9a" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="238" y="112" font-size="11" font-weight="bold" fill="#c0392b">optimal vertex</text>
<text x="185" y="345" text-anchor="middle" font-size="11" fill="#222222">Feasible region (vertices are basic solutions)</text>
<rect x="390" y="70" width="270" height="90" fill="#eaf6ea" stroke="#4f9a4f" stroke-width="1.5" />
<text x="525" y="95" text-anchor="middle" font-size="13" font-weight="bold" fill="#1f5a1f">Primal (min cost)</text>
<text x="525" y="118" text-anchor="middle" font-size="11" fill="#222222">any feasible x gives an upper bound</text>
<text x="525" y="138" text-anchor="middle" font-size="11" fill="#222222">c'x &gt;= b'y</text>
<rect x="390" y="200" width="270" height="90" fill="#fdf1e3" stroke="#c98a3a" stroke-width="1.5" />
<text x="525" y="225" text-anchor="middle" font-size="13" font-weight="bold" fill="#6b4410">Dual (max value)</text>
<text x="525" y="248" text-anchor="middle" font-size="11" fill="#222222">any feasible y gives a lower bound</text>
<text x="525" y="268" text-anchor="middle" font-size="11" fill="#222222">equal at the optimum (strong duality)</text>
<line x1="525" y1="160" x2="525" y2="200" stroke="#444444" stroke-width="1.5" />
<text x="580" y="185" font-size="10" fill="#555555">gap closes at optimum</text>
<text x="350" y="368" text-anchor="middle" font-size="11" fill="#555555">Schematic only, not to scale</text>
</svg>

### Numerical Implementation

```python
import numpy as np
from scipy.optimize import linprog

# Transportation LP: variables x11, x12, x21, x22
c = np.array([4.0, 6.0, 5.0, 3.0])

# Supply (<=) constraints and demand (=) constraints
A_ub = np.array([[1, 1, 0, 0],
                 [0, 0, 1, 1]], dtype=float)
b_ub = np.array([30.0, 40.0])
A_eq = np.array([[1, 0, 1, 0],
                 [0, 1, 0, 1]], dtype=float)
b_eq = np.array([35.0, 35.0])

res = linprog(c, A_ub=A_ub, b_ub=b_ub, A_eq=A_eq, b_eq=b_eq,
              bounds=(0, None), method="highs")

print(np.round(res.x, 3), round(res.fun, 3))

# Dual values (HiGHS reports marginals: change in objective per unit RHS increase)
print("supply marginals:", np.round(res.ineqlin.marginals, 3))
print("demand marginals:", np.round(res.eqlin.marginals, 3))

# Dual bound for the small UFLP example: v1 = v2 = 9
f = np.array([10.0, 10.0])
cost = np.array([[2.0, 6.0], [6.0, 2.0]])
v = np.array([9.0, 9.0])
contrib = np.maximum(0.0, v[:, None] - cost).sum(axis=0)
print(contrib, bool(np.all(contrib <= f + 1e-9)), v.sum())
```

Expected printed output (hand-verified from the examples above; the marginals follow SciPy's sign convention, where a supply marginal is the objective change per unit increase of the right-hand side, so the plant-1 value is $-1$ and the plant-2 value is $0$, and the demand marginals are $5$ and $3$):



```
[30.  0.  5. 35.] 250.0
supply marginals: [-1.  0.]
demand marginals: [5. 3.]
[10. 10.] True 18.0
```

Exact formatting, and the particular optimal basis chosen when alternative optima exist, may vary with the SciPy and HiGHS versions. The dual solution is unique here because the primal optimum is nondegenerate, but marginals can be non-unique in degenerate problems.

### Common Pitfalls

- **Misreading the sign of dual variables:** the sign depends on whether the problem is a minimization or maximization and on the constraint direction; solver conventions differ, so check the documentation.
- **Treating shadow prices as global:** they are valid only within the range over which the optimal basis stays unchanged.
- **Ignoring degeneracy:** degenerate vertices can yield non-unique duals, so sensitivity reports may be ambiguous.
- **Assuming an LP relaxation is integral:** for fixed-charge and capacitated models the relaxation is often fractional, and the integrality gap can be significant with weak (aggregated) linking constraints.
- **Weak linking constraints:** replacing $x_{ij}\le y_j$ with $\sum_ix_{ij}\le My_j$ and a loose big-$M$ produces a much weaker bound.
- **Forgetting that a feasible dual only gives a bound:** a dual-feasible point certifies a lower bound, not optimality, unless its value equals a primal-feasible cost.
- **Confusing infeasible and unbounded:** an infeasible primal can have an unbounded or infeasible dual, so inspect the solver status rather than inferring from the dual alone.
- **Unscaled data:** coefficients that differ by many orders of magnitude cause numerical trouble; scale units (for example, thousands of units rather than units).
- **Equating a Lagrangian bound with the LP bound:** the two coincide only when the Lagrangian subproblem has the integrality property.
- **Reading reduced costs for basic variables:** reduced costs of basic variables are zero by definition; they carry information only for non-basic variables.

Solver behavior, pivoting rules, tolerances, and reported sensitivity ranges vary across implementations, so validate against small hand-checkable instances.

**Conclusion**

Linear programming supplies the computational engine for facility location and network design: continuous relaxations, flow subproblems, and rectilinear or minimax reformulations are all LPs. Duality complements the primal view with lower bounds, optimality certificates, and economic interpretation, since dual variables price capacities, demands, and budgets, and reduced costs reveal which activities are worth adding. The same machinery generalizes to integer programming through relaxation bounds, reduced-cost fixing, Lagrangian relaxation, Benders decomposition, and column generation, which together make large network design problems tractable.

**Related Topics**

- Simplex method implementation and degeneracy handling
- Interior-point methods for large-scale LPs
- Transportation, assignment, and minimum-cost flow problems
- Lagrangian relaxation and subgradient optimization
- Benders decomposition for two-stage location problems
- Column generation and Dantzig-Wolfe decomposition
- Integer programming: branch-and-bound and cutting planes
- Parametric and sensitivity analysis in network design