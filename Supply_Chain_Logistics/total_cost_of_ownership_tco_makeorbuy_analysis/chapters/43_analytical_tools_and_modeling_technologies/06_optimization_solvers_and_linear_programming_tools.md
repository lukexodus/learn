## Optimization Solvers and Linear Programming Tools


### Overview

Optimization Solvers and Linear Programming Tools address a class of quantitative techniques distinct from the sensitivity, scenario, and simulation methods discussed in Scenario Managers and Data Tables and Monte Carlo Simulation Tools: rather than evaluating a small, predefined set of Make-or-Buy alternatives, optimization techniques search across a large or continuous space of possible decisions to identify the combination that minimizes Total Cost of Ownership (TCO) or maximizes value subject to explicit constraints — most relevant when a Make-or-Buy decision is not a single binary choice but a more complex allocation problem (e.g., how much capacity to build in-house versus how much to outsource, across multiple facilities or service tiers).

### Core Concepts

**Optimization**

The mathematical process of finding the best solution (maximum or minimum of an objective function) from a set of feasible alternatives, subject to defined constraints — in a cost context, typically minimizing total cost subject to constraints such as capacity limits, service level requirements, or budget ceilings.

**Linear Programming (LP)**

A specific class of optimization problem in which both the objective function (e.g., total cost) and all constraints are linear functions of the decision variables — a well-established mathematical technique with efficient, guaranteed-optimal solution algorithms (e.g., the simplex method), making it one of the most tractable and widely used optimization approaches for resource allocation problems.

**Mixed-Integer Linear Programming (MILP)**

An extension of linear programming in which some decision variables are constrained to take only integer (often binary 0/1) values — directly relevant to Make-or-Buy contexts involving discrete choices (e.g., "build this specific facility or don't," "select this specific vendor from a discrete set"), which cannot be represented by the continuous decision variables of pure linear programming alone.

**Decision Variables, Objective Function, and Constraints**

The three core components of any optimization formulation:

- **Decision variables**: the quantities the model is solving for (e.g., the fraction of document processing volume allocated to in-house staff versus each of several candidate vendors).
- **Objective function**: the quantity being minimized or maximized (typically total TCO, potentially incorporating the environmental and risk cost terms developed elsewhere in this curriculum).
- **Constraints**: the limits the solution must satisfy (e.g., total processing capacity, minimum service level, maximum acceptable vendor concentration risk, budget ceilings).

### When Optimization Techniques Apply to Make-or-Buy Analysis

Optimization is most relevant when a Make-or-Buy decision involves:

- **Partial or blended sourcing**: allocating a divisible workload across in-house capacity and one or more vendors, rather than a single all-or-nothing choice, where the optimal allocation depends on relative costs and capacity constraints across all sourcing options simultaneously.
- **Multiple discrete alternatives with combinatorial interactions**: selecting among several candidate vendors or facility configurations where the choices interact (e.g., vendor concentration risk constraints that depend on the combination of vendors selected, not just each vendor's individual cost).
- **Capacity planning under constraints**: determining how much in-house capacity to build or maintain, balancing the fixed cost of capacity against the variable cost of overflow outsourcing, subject to demand uncertainty and service level requirements.

For a genuinely binary, single Make-or-Buy comparison (build the entire system in-house, or fully outsource to a single selected vendor), the deterministic and probabilistic techniques discussed elsewhere in this chapter are typically sufficient, and formal optimization is not usually needed — optimization becomes valuable specifically when the decision space includes many possible allocations or combinations rather than a small discrete set.

### Optimization Formulation and Solving Process

```mermaid
flowchart TD
    A[Define Decision Variables] --> B[Define Objective Function - Minimize TCO]
    B --> C[Define Constraints]
    C --> D[Capacity Constraints]
    C --> E[Service Level Constraints]
    C --> F[Budget Constraints]
    C --> G[Risk/Concentration Constraints]
    D --> H[Formulate as LP or MILP]
    E --> H
    F --> H
    G --> H
    H --> I[Solve with Optimization Solver]
    I --> J{Feasible Optimal Solution Found?}
    J -->|Yes| K[Extract Optimal Allocation]
    J -->|No - Infeasible| L[Review and Relax Constraints]
    L --> C
    K --> M[Sensitivity Analysis on Solution]
```

### Formal Representation (Illustrative)

A simplified blended sourcing allocation problem, minimizing total cost across in-house capacity and multiple vendor options subject to a demand constraint, can be expressed as:

$$\min \sum_{i} c_i x_i \quad \text{subject to} \quad \sum_{i} x_i \geq D, \quad x_i \leq Cap_i, \quad x_i \geq 0$$

Where $x_i$ is the quantity of workload allocated to sourcing option $i$ (in-house or a specific vendor), $c_i$ is the per-unit cost of option $i$, $D$ is total required demand, and $Cap_i$ is the maximum capacity available from option $i$. Additional constraints (e.g., a maximum percentage of total workload allocated to any single vendor, to limit concentration risk as discussed implicitly in vendor risk topics elsewhere in this curriculum) can be added as additional linear inequalities.

### Common Optimization Solver Tools

**Spreadsheet Solver Add-Ins**

- Excel's built-in Solver add-in and similar spreadsheet tools provide accessible optimization capability directly within the spreadsheet environment discussed in Spreadsheet TCO Model Design, suitable for smaller-scale LP and MILP problems without requiring a separate programming environment.

**Open-Source Solvers (Python Ecosystem)**

- Libraries such as PuLP, SciPy's optimization module, and Google's OR-Tools provide linear and mixed-integer programming capability within the Python environment discussed in Python for Cost Modeling and Simulation, offering greater scalability and integration with broader cost modeling code than spreadsheet-based solvers.

**Commercial Solvers**

- Dedicated commercial optimization engines (e.g., Gurobi, CPLEX) offer substantially greater computational performance for large-scale or complex MILP problems than open-source or spreadsheet alternatives, typically justified only when problem scale or complexity genuinely exceeds what accessible free tools can handle within a practical time frame.

### Key Points

- **Optimization techniques address a fundamentally different question than the scenario, sensitivity, and simulation techniques discussed elsewhere in this chapter** — rather than evaluating the cost of a small set of predefined alternatives, optimization searches across a potentially large or continuous space of allocations to identify the cost-minimizing combination, and is most valuable specifically when the Make-or-Buy decision involves partial, blended, or combinatorial sourcing rather than a single discrete choice.
- **Formulating the constraints correctly is as important as formulating the objective function** — an optimization model that omits a genuine real-world constraint (e.g., a practical limit on how quickly in-house capacity can be scaled, or a genuine minimum service level requirement) will produce a mathematically optimal but practically infeasible or undesirable solution, echoing the boundary-definition integrity concerns discussed in Ethics and Integrity in Cost Modeling.
- **Mixed-integer formulations are necessary whenever the decision involves genuine discrete choices** (selecting specific vendors, building or not building a specific facility) rather than purely continuous allocation, and MILP problems are generally more computationally demanding to solve than pure linear programs, which can affect tool and solver selection for larger problems.
- **An optimal solution to a specific formulation is only as good as the formulation itself** — the same integrity principles discussed in Ethics and Integrity in Cost Modeling apply to constraint and objective function design, since a model can be steered toward a predetermined preferred outcome through selective constraint inclusion or exclusion just as a deterministic TCO model can be steered through selective scope definition.
- Optimization output should generally be paired with sensitivity analysis on the resulting solution (e.g., how much would the optimal allocation change if a key cost input shifted), connecting the optimization technique back to the sensitivity and scenario methods discussed in Scenario Managers and Data Tables, since an optimal solution under one specific set of cost assumptions may be substantially different under a plausible alternative set of assumptions.

### Example

A government IT office managing document processing needs across multiple departments considers a blended sourcing approach: maintaining some in-house processing capacity while allocating overflow and specialized document types to one or more external vendors. Formulating this as a linear program with decision variables representing the volume allocated to in-house staff and to each of two candidate vendors, an objective function minimizing total cost (including per-unit processing cost and shadow-priced environmental cost per unit, per Externalities and Shadow Pricing), and constraints reflecting in-house capacity limits, each vendor's maximum capacity, a minimum service-level turnaround requirement, and a maximum concentration limit preventing over-90%-reliance on any single vendor, the office uses a spreadsheet Solver add-in to identify the cost-minimizing allocation. Subsequent sensitivity analysis on the resulting optimal solution reveals how the recommended allocation would shift if one vendor's per-unit pricing increased, informing a more resilient sourcing strategy than a single static allocation decision would have provided.

### Related Topics

- Mixed-Integer Linear Programming Formulation Techniques
- Capacity Planning Under Demand Uncertainty
- Python for Cost Modeling and Simulation
- Scenario Managers and Data Tables
- Ethics and Integrity in Cost Modeling