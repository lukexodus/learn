## Mixed Integer Linear Programming for Network Optimization


### Overview

Mixed-Integer Linear Programming (MILP) is the mathematical optimization framework underlying most supply chain network design and planning models. It combines continuous decision variables (flows, quantities, production volumes) with integer or binary decision variables (open/close a facility, select a supplier, use a transportation mode) within a linear objective and constraint structure, allowing simultaneous optimization of discrete structural decisions and continuous operational decisions.

### Formal Structure

**General MILP Formulation**

$$\text{Minimize (or Maximize) } Z = c^T x + d^T y$$

Subject to:

$$Ax + By \leq b$$



$$x \geq 0 \text{ (continuous)}, \quad y \in \{0, 1\}^n \text{ or } \mathbb{Z}^n \text{ (integer)}$$

Where $x$ represents continuous decision variables, $y$ represents integer or binary decision variables, $c$ and $d$ are cost coefficient vectors, and $A$, $B$, $b$ define the linear constraint system.

**Why "Mixed"**

The term "mixed" specifically refers to the combination of both variable types in a single model. A pure Linear Program (LP) has only continuous variables; a pure Integer Program (IP) has only integer variables; a MILP has both, which is necessary because most real network optimization problems genuinely require both kinds of decisions simultaneously, whether to build a facility (discrete) and how much to ship through it (continuous).

**Key Points**

- The presence of integer/binary variables is what distinguishes MILP from standard Linear Programming and is also the source of its substantially higher computational difficulty, since integer programs cannot generally be solved with the polynomial-time guarantees that apply to continuous linear programs
- Binary variables ($y \in \{0,1\}$) are the most common integer variable type in supply chain applications, representing yes/no structural decisions (open a facility, select this supplier, use this transportation lane); general integer variables ($y \in \mathbb{Z}$) are used less frequently, typically for decisions like the number of production lines or shifts to run
- Linearity is a defining constraint of MILP: all objective and constraint relationships must be linear (no variables multiplied together, no exponents); problems with genuinely nonlinear cost or constraint structure require different formulation techniques (piecewise linearization, or nonlinear/mixed-integer nonlinear programming) rather than being directly MILP-solvable

### Common Supply Chain Applications

**Facility Location and Network Design**

As covered under network design and facility location modeling, the canonical MILP application: binary facility-open variables combined with continuous flow variables.

**Production Planning and Lot-Sizing**

Determines production quantities and timing across multiple periods, with binary variables representing whether a production run (with an associated setup cost) occurs in a given period.

$$\text{Minimize} \sum_{t} (h \cdot I_t + s \cdot y_t + c \cdot q_t)$$

Subject to inventory balance: $I_t = I_{t-1} + q_t - D_t$, and setup linkage: $q_t \leq M \cdot y_t$ (production quantity $q_t$ can only be positive if setup variable $y_t = 1$, where $M$ is a sufficiently large constant).

**Vehicle Routing and Transportation Mode Selection**

Binary variables represent whether a specific vehicle traverses a specific route segment, or whether a specific transportation mode (truck, rail, air) is used for a given shipment lane, combined with continuous variables for quantity shipped.

**Supplier Selection and Sourcing Allocation**

Binary variables represent whether a supplier is selected/qualified for a given component or category, combined with continuous variables for order allocation quantity across selected suppliers, subject to capacity, quality, and single/dual-source policy constraints.

**Key Points**

- The "Big-M" constraint pattern ($q_t \leq M \cdot y_t$) used in lot-sizing and similar setup-linkage constraints requires careful selection of the constant $M$: too small a value can incorrectly restrict feasible production quantities, while an unnecessarily large value can weaken the model's linear relaxation and slow solver performance
- Supplier selection MILP models frequently incorporate policy constraints beyond pure cost (minimum number of qualified suppliers per category, maximum share awarded to any single supplier) reflecting risk-management objectives rather than pure cost minimization, directly connecting to network concentration and resilience considerations

### Solution Methodology

**Linear Relaxation and Branch-and-Bound**

The standard exact solution method for MILP is branch-and-bound, which works by:

1. Solving the "linear relaxation" (temporarily ignoring the integer requirement, allowing $y$ variables to take any value between 0 and 1)
2. If the relaxed solution happens to already be integer-valued, it is the optimal MILP solution
3. If not, the solver "branches" by selecting a fractional integer variable and creating two sub-problems (one with that variable fixed to 0, one fixed to 1), then re-solves the relaxation for each
4. This process repeats recursively, "bounding" (discarding) any branch whose relaxed solution is provably worse than the best integer solution found so far, until all branches are either solved or discarded

$$\text{Optimality Gap} = \frac{|Z_{\text{best relaxation bound}} - Z_{\text{best integer solution found}}|}{|Z_{\text{best integer solution found}}|}$$

**Cutting Planes**

Modern solvers combine branch-and-bound with cutting plane methods, which add additional linear constraints ("cuts") that tighten the relaxation without excluding any valid integer solution, reducing the size of the search tree that must be explored.

**Key Points**

- Branch-and-bound (typically combined with cutting planes, called "branch-and-cut" in modern commercial solvers) is guaranteed to find the provably optimal solution given sufficient time, but computation time can grow rapidly (in the worst case, exponentially) with problem size, particularly the number of binary variables
- The optimality gap is a critical practical concept: for large real-world network optimization problems, solvers are frequently configured to stop once a solution within a small gap (e.g., 0.5%–2% of the true optimum, though the acceptable threshold is a practitioner judgment call) is found, rather than running to absolute proven optimality, since the additional computation time to close the last fraction of a percent of gap is frequently very large relative to the practical value gained
- Problem formulation quality (tight versus loose constraint formulation, appropriate Big-M values, effective use of symmetry-breaking constraints) has a substantial practical impact on solve time, meaning two mathematically equivalent formulations of the same problem can have dramatically different solver performance

### Branch-and-Bound Search Tree (svg_diagram)

```mermaid
flowchart TD
    A["Root: Linear Relaxation
    (y1 = 0.6, fractional)"] -->|"Branch: y1 = 0"| B["Relaxation A
    Z = 850 (bound)"]
    A -->|"Branch: y1 = 1"| C["Relaxation B
    Z = 790 (bound)"]
    B -->|"y2 fractional,
    branch again"| D["Integer Solution
    Z = 870"]
    B -->|"y2 fractional,
    branch again"| E["Pruned:
    bound worse than
    best known"]
    C -->|"All integer:
    feasible solution"| F["Integer Solution
    Z = 795 (BEST SO FAR)"]
    D -.->|"870 > 795,
    not improving"| G["Discarded"]
```

### Solver Landscape

**Commercial Solvers**

Gurobi and IBM CPLEX are the two most widely used commercial MILP solvers in enterprise supply chain optimization, both offering branch-and-cut implementations with extensive performance tuning options, along with modeling language integration (Python, AMPL, GAMS, and others).

**Open-Source Solvers**

CBC (COIN-OR Branch and Cut), HiGHS, and SCIP are commonly used open-source alternatives, with performance that has improved substantially over recent years, though commercial solvers generally retain a performance advantage on large, difficult problem instances. [Inference: relative solver performance is problem-dependent and benchmark results vary; current comparative performance for a specific problem class should be verified against up-to-date solver benchmarks rather than assumed static.]

**Modeling Layers**

Rather than writing solver-specific code directly, practitioners typically build models using a modeling language or library (Pyomo, PuLP, or Python-MIP for Python; AMPL or GAMS as dedicated modeling languages) that expresses the mathematical formulation in readable syntax and then passes the compiled problem to a chosen underlying solver, allowing the same model to be tested against multiple solvers without rewriting the formulation.

**Key Points**

- Solver choice involves a genuine cost-performance trade-off: commercial solver licensing represents a real cost that should be weighed against problem scale and solve-time requirements, and open-source solvers are frequently entirely adequate for small-to-medium scale supply chain network models
- Cloud-based solver access (rather than on-premise licensing) has become increasingly common, allowing elastic compute scaling for large problem instances without requiring dedicated high-performance computing infrastructure

### Practical Formulation Considerations for Network Optimization

**Model Size and Tractability**

Real-world network optimization models can involve thousands of candidate facility locations, tens of thousands of demand points, and multiple product/time-period dimensions, producing MILP instances with millions of variables and constraints. Practical formulation techniques (aggregating demand points into zones, restricting candidate locations to a pre-screened shortlist using heuristics such as Center-of-Gravity analysis, decomposing multi-echelon problems into solvable sub-problems) are frequently necessary to keep problems tractable within acceptable solve time.

**Data Quality Sensitivity**

MILP network models are only as reliable as their cost and demand input data; because the model will find the mathematically optimal solution given the inputs provided, systematic errors in transportation cost estimation, demand forecasting, or facility cost data will produce a confidently wrong "optimal" answer rather than an obviously flawed one, since the mathematical optimization process itself provides no signal about input data quality.

**Key Points**

- Pre-screening candidate locations using faster heuristic methods before formal MILP optimization is a standard and practical technique for managing problem scale, rather than attempting to include every conceivable location as a candidate in the full MILP formulation
- Sensitivity analysis (re-solving the model under varied cost, demand, or capacity assumptions) is an essential complement to a single-point MILP solution, since presenting a single "optimal" network recommendation without characterizing how sensitive that recommendation is to input uncertainty overstates the model's actual certainty

### Common Pitfalls

- Formulating a genuinely nonlinear cost or capacity relationship (e.g., volume discounts, economies of scale) as if it were linear, producing a mathematically solvable but structurally incorrect model
- Running solvers to unnecessarily tight optimality gaps on very large problems, consuming substantial compute time for marginal improvement over a solution already within a practically acceptable gap
- Treating a single MILP solution as a definitive answer without sensitivity analysis, understating the genuine uncertainty in underlying cost and demand assumptions
- Including an excessive number of candidate locations or decision variables without pre-screening, producing a problem that is technically correct but practically intractable to solve within a useful timeframe

**Related Topics**

- Supply chain network design and facility location models
- Linear Programming fundamentals and simplex method
- Branch-and-bound and branch-and-cut solver algorithms
- Heuristic and metaheuristic optimization (genetic algorithms, simulated annealing) for large-scale problems
- Stochastic and robust optimization under demand uncertainty
- Sensitivity analysis and scenario planning in optimization models