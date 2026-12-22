## Heuristics and Metaheuristics


Heuristics and metaheuristics are the practical workhorses of supply chain network design. Real tiered networks combine discrete facility decisions, multi-echelon flows, capacity limits, nonlinear cost structures and uncertainty, and the resulting optimization problems are usually too large or too complex for exact solvers to handle within a decision-useful time. Heuristics trade a proof of optimality for speed, flexibility and scalability. This reference covers problem structure, solution representation, constructive and improvement heuristics, the major metaheuristics, hybrid "matheuristic" methods, evaluation methodology, and a verified worked example.

---

### Why Exact Methods Reach Their Limits in Tiered Networks

**Context refresher.** A tiered supply chain is organized in echelons: Tier-3 and Tier-2 suppliers feed Tier-1 suppliers, which feed plants, distribution centers (DCs) and finally customers. Network design chooses which nodes to activate (location), how large they are (capacity), and how material flows between tiers (allocation).

The canonical building block is the **Capacitated Facility Location Problem (CFLP)**: choose a subset of candidate sites to open and assign customer demand to open sites without exceeding capacities, minimizing fixed plus transportation cost. CFLP and its multi-echelon extensions are NP-hard. Three sources of difficulty matter in practice:

- **Combinatorial growth.** With $n$ candidate sites in one tier, there are $2^n$ open/close combinations. With $T$ tiers of $n_t$ candidates each, the space is $\prod_{t=1}^{T} 2^{n_t}$. Single-sourcing assignment of $m$ customers to $n$ sites adds a further $n^m$ assignments.
- **Non-linear or non-convex cost terms.** Examples include inventory pooling effects, economies of scale in capacity, and congestion-dependent lead times. For identical, independent demand streams, total safety stock is often approximated as growing with $\sqrt{n_{DC}}$ (the square-root law of inventory pooling), which a linear MIP cannot represent directly.
- **Uncertainty and multiple objectives.** Scenario-based stochastic or robust models multiply problem size, and objectives such as cost, service level, emissions and resilience conflict.

**Key Points**

- Heuristics sacrifice guaranteed optimality for tractable run time and modeling freedom.
- Many metaheuristics treat the objective as a black box, so a nonlinear inventory model, a simulation or a custom service metric can be plugged in without reformulation.
- Exact solvers remain valuable for small instances, for lower bounds, and as components inside hybrid methods.

---

### Reference Problem Formulation

Consider a two-echelon network with plants $P$, candidate DCs $D$ and customers $K$.

**Parameters.** $f_d$ is the fixed cost of opening DC $d$; $u_d$ its capacity; $s_p$ the supply capacity of plant $p$; $\delta_k$ the demand of customer $k$; $c_{pd}$ and $h_{dk}$ the unit shipping costs plant-to-DC and DC-to-customer.

**Decision variables.** $y_d\in\{0,1\}$ equals 1 if DC $d$ is open; $x_{pd}\ge 0$ is the flow from plant to DC; $w_{dk}\ge 0$ is the flow from DC to customer.

$$\min \; \sum_{d\in D} f_d\, y_d \;+\; \sum_{p\in P}\sum_{d\in D} c_{pd}\, x_{pd} \;+\; \sum_{d\in D}\sum_{k\in K} h_{dk}\, w_{dk}$$

subject to

$$\sum_{d\in D} w_{dk} = \delta_k \quad \forall k \in K$$



$$\sum_{k\in K} w_{dk} \le u_d\, y_d \quad \forall d \in D$$



$$\sum_{p\in P} x_{pd} = \sum_{k\in K} w_{dk} \quad \forall d \in D$$



$$\sum_{d\in D} x_{pd} \le s_p \quad \forall p \in P$$



$$y_d \in \{0,1\},\quad x_{pd}, w_{dk} \ge 0$$

**Structural insight that drives most heuristics.** For a fixed vector $y$, the remaining problem in $x$ and $w$ is a linear **transportation or min-cost-flow problem**, which is solvable in polynomial time. The hard part is therefore the binary location vector. This is why many methods search over $y$ only and use a flow solver (or a fast assignment rule) as a **decoder** to evaluate each candidate. If customers must be single-sourced, $w_{dk}=\delta_k\,a_{dk}$ with $a_{dk}\in\{0,1\}$. The fixed-$y$ subproblem then becomes a generalized assignment problem, which is itself NP-hard, so a heuristic decoder is typically used.

---

### Taxonomy of Solution Approaches

| Class | Guarantee | Typical scalability | Role in network design |
| --- | --- | --- | --- |
| Exact (branch-and-bound, branch-and-cut, Benders) | Proven optimal or bounded gap | Small to medium | Benchmarks, lower bounds, sub-solvers |
| Approximation algorithms | Worst-case ratio proven | Large | Theoretical guarantees (mainly metric uncapacitated problems) |
| Constructive heuristics | None | Very large | Initial solutions, warm starts |
| Improvement heuristics (local search) | Local optimality only | Very large | Polishing solutions |
| Metaheuristics | None (some asymptotic convergence results) | Large | Main engine for complex, nonlinear or multi-objective models |
| Matheuristics | Depends on component | Medium to large | Combine MIP solvers with heuristic search |
| Hyper-heuristics | None | Large | Select or generate heuristics automatically |

**Heuristic versus metaheuristic.** A *heuristic* is a problem-specific rule of thumb (for example, "open the site with the lowest fixed cost per unit capacity"). A *metaheuristic* is a general high-level strategy that guides one or more subordinate heuristics to explore the search space, balancing two forces:

- **Intensification:** concentrating search around promising regions.
- **Diversification:** exploring new regions to escape local optima.

```mermaid
flowchart TD
    A["Optimization Methods for Network Design"] --> B["Exact Methods"]
    A --> C["Approximation Algorithms"]
    A --> D["Heuristics"]
    A --> E["Metaheuristics"]
    A --> F["Matheuristics"]
    B --> B1["Branch and bound / cut"]
    B --> B2["Benders decomposition"]
    D --> D1["Constructive: ADD, DROP, Savings"]
    D --> D2["Improvement: Flip, Swap, VND"]
    E --> E1["Trajectory based: SA, TS, GRASP, VNS, ILS, ALNS"]
    E --> E2["Population based: GA, Memetic, ACO, PSO, DE"]
    F --> F1["Lagrangian heuristics"]
    F --> F2["Fix and optimize, RINS, Local branching"]
```

---

### Solution Representation and Constraint Handling

#### Representations

- **Binary open/close vector.** $[y_1,\dots,y_n]$ for one tier. For $T$ tiers, concatenate the tier vectors: $[y^{(1)}\mid y^{(2)}\mid\cdots\mid y^{(T)}]$.
- **Integer assignment vector.** Entry $j$ stores the supplier or DC serving customer $j$ (single-sourcing).
- **Random-key encoding.** Real-valued keys in $[0,1]$ are decoded into priorities or open/close decisions (for example, open if key $>0.5$). It keeps crossover and mutation always valid, which suits continuous-variable metaheuristics such as differential evolution and PSO.
- **Priority-based and tree encodings.** Permutation or Prüfer-number encodings for transportation and spanning-tree-structured networks. Priority encodings decode into flows by repeatedly serving the highest-priority node-pair.
- **Hybrid encoding.** The metaheuristic manipulates $y$; an LP or min-cost-flow routine computes flows exactly.

#### Tier-coupling considerations

In multi-tier structures, decisions interact across echelons: a Tier-1 supplier is only useful if at least one qualified Tier-2 source can feed it. Optimizing each tier sequentially ignores this coupling and yields only an upper bound on what an integrated model could achieve. Effective designs include:

- **Connectivity-aware repair:** after any change, verify that each active node has at least one feasible upstream and downstream link, and activate or deactivate nodes accordingly.
- **Cascade moves:** a neighborhood move that opens a downstream node and simultaneously activates the cheapest feasible upstream node.
- **Joint evaluation:** always evaluate the whole network cost, never a single tier in isolation.

#### Constraint handling strategies

| Strategy | Mechanism | Trade-off |
| --- | --- | --- |
| Penalty function | Add $\mu \cdot \text{violation}$ to the objective | Simple; $\mu$ is hard to scale |
| Repair | Modify an infeasible solution (e.g., open extra sites until capacity covers demand) | Keeps population feasible; may bias search |
| Decoder | Map any encoding to a feasible solution | Always feasible; decoder quality dominates |
| Feasibility-preserving operators | Moves that cannot violate constraints | Restricts neighborhood |
| Strategic oscillation | Allow controlled excursions into infeasible space | Better connectivity; needs tuning |

**Important caution.** Total open capacity $\ge$ total demand is necessary but not sufficient for single-sourcing feasibility, because the assignment embeds a bin-packing structure. Repair routines should therefore verify actual assignment feasibility.

---

### Constructive Heuristics

Constructive heuristics build a solution from scratch in one pass.

#### Greedy ADD

Start with no open sites. Repeatedly open the site that reduces total cost the most, and stop when no addition improves the objective. It is fast but myopic: a site opened early may become redundant once later sites are added. Classical references include Kuehn and Hamburger (1963), who combined add moves with a "bump and shift" step.

#### Greedy DROP

Start with all sites open. Repeatedly close the site whose closure reduces total cost the most, and stop when no closure improves the objective. DROP often performs well when fixed costs are modest relative to transportation costs; ADD tends to do better when fixed costs dominate. [Inference: this rule of thumb is instance-dependent and should be verified on the data at hand.]

#### Ratio-based greedy

Rank sites by cost-effectiveness, for example fixed cost per unit of capacity $f_d/u_d$ or fixed cost per unit of demand covered, and open sites in ranked order until capacity covers demand. This mirrors the greedy set-cover algorithm.

#### Regret-based assignment

For each unassigned customer $j$, compute the regret $r_j = c^{(2)}_j - c^{(1)}_j$, the difference between the cost of the second-best and best feasible open site. Assign the customer with the largest regret first, since it has the most to lose from being delayed.

#### Savings (Clarke-Wright) for the distribution tier

When the last-mile tier involves routes, begin with one route per customer and merge routes by descending savings:

$$s_{ij} = c_{0i} + c_{0j} - c_{ij}$$

where $0$ is the depot.

#### Approximation guarantees

For the metric *uncapacitated* facility location problem, polynomial-time algorithms with proven worst-case ratios exist: primal-dual and greedy algorithms reach ratios near 1.6, and LP-rounding and hybrid algorithms have pushed the best known ratio to roughly 1.49. A hardness bound of about 1.46 is known under standard complexity assumptions. These guarantees do not transfer directly to capacitated, multi-echelon or non-metric variants.

---

### Local Search and Neighborhood Structures

Local search starts from a solution and repeatedly moves to a better neighbor until none exists. The result is a **local optimum** with respect to the chosen neighborhood.

#### Common neighborhoods for network design

| Neighborhood | Move | Approximate size |
| --- | --- | --- |
| Flip | Open one closed site or close one open site | $n$ |
| Swap (interchange) | Close one open site and open one closed site | $n_{open}\cdot n_{closed}$ |
| Shift | Reassign one customer to a different site | $m\cdot n$ |
| Capacity adjust | Move a site to a higher or lower capacity level | $n\cdot L$ |
| Cascade | Open a node and activate required upstream nodes | Problem-dependent |

#### Search strategy variants

- **First improvement:** accept the first improving neighbor. Cheaper per step.
- **Best improvement:** scan the whole neighborhood and take the best move. More thorough, more costly per step.
- **Delta (incremental) evaluation:** compute only the cost change caused by a move rather than re-evaluating the entire network. It is often the single largest speedup available.

#### Variable Neighborhood Descent (VND)

VND uses an ordered list of neighborhoods $N_1, N_2, \dots, N_{k_{max}}$ and exploits the fact that a local optimum for one neighborhood is often not one for another:

```text
x <- initial solution
k <- 1
while k <= k_max:
    x' <- best (or first improving) neighbor of x in N_k
    if cost(x') < cost(x):
        x <- x'
        k <- 1          # restart from the cheapest neighborhood
    else:
        k <- k + 1
return x
```

---

### Metaheuristics

#### Simulated Annealing (SA)

SA accepts worse moves with a probability that decreases over time, mimicking the cooling of a metal. For a cost increase $\Delta = f(x') - f(x)$ at temperature $T$:

$$P(\text{accept}) = \begin{cases} 1 & \Delta \le 0 \\ \exp\!\left(-\dfrac{\Delta}{T}\right) & \Delta > 0 \end{cases}$$

A common schedule is geometric cooling $T_{k+1}=\alpha\,T_k$ with $\alpha$ typically in the range 0.90 to 0.999 (a rule of thumb; the best value depends on the instance and iteration budget). The initial temperature $T_0$ should be set relative to typical $\Delta$ values so that early acceptance of worsening moves is substantial but not total.

- *Network mapping:* flip or swap moves on the open/close vector.
- *Strengths:* simple, few parameters, naturally escapes local optima.
- *Weaknesses:* sensitive to the cooling schedule; no memory of the search history.

#### Tabu Search (TS)

TS always moves to the best admissible neighbor, even if it is worse, and uses memory to prevent cycling.

- **Tabu list (short-term memory):** recently changed attributes (for example, "site 7 was just closed") are forbidden for a **tenure** of $\tau$ iterations. Tenure is often randomized within a range to avoid cycling.
- **Aspiration criterion:** a tabu move is allowed if it yields a solution better than the best known.
- **Long-term memory:** frequency counters encourage diversification toward rarely changed sites, or intensification around frequently appearing "elite" configurations.
- **Strategic oscillation:** temporarily allow capacity-violating solutions with an adaptive penalty, which is well suited to tightly capacitated networks.

#### GRASP (Greedy Randomized Adaptive Search Procedure)

GRASP is a multi-start method. Each iteration (1) builds a solution with a randomized greedy rule, then (2) applies local search. The construction picks randomly from a **Restricted Candidate List (RCL)**:

$$\text{RCL} = \{\,c : g(c) \le g_{min} + \alpha\,(g_{max}-g_{min})\,\}$$

where $g$ is the greedy cost of adding candidate $c$ and $\alpha\in[0,1]$ controls randomness ($\alpha=0$ is purely greedy, $\alpha=1$ is purely random). Path relinking between elite solutions is a common enhancement.

#### Variable Neighborhood Search (VNS)

VNS adds a *shaking* step to VND. From the incumbent $x$, a random neighbor $x'$ is drawn from a progressively larger neighborhood $N_k$ (for example, flip $k$ random sites), local search or VND is applied to $x'$, and the search moves to the result only if it improves; otherwise $k$ is increased. VNS is well suited to location problems because "flip $k$ sites" has a natural meaning and scale.

#### Iterated Local Search (ILS)

ILS alternates between local search and a *perturbation* (for example, randomly flipping 2 to 4 sites), with an acceptance criterion such as "accept if better" or "accept with SA-like probability". It is easy to implement and a strong baseline.

#### Genetic Algorithms (GA) and Memetic Algorithms

A GA maintains a population of encoded solutions.

1. **Initialize** with random, greedy and perturbed solutions.
2. **Select** parents (tournament selection of size 2 to 5 is common).
3. **Crossover:** for binary open/close vectors, uniform crossover takes each gene from either parent with probability 0.5; one-point or two-point crossover are alternatives.
4. **Mutation:** bit-flip with per-gene probability around $1/n$ (a common default).
5. **Repair** infeasible children.
6. **Survivor selection** with elitism.

A **memetic algorithm** applies local search to offspring, which usually improves solution quality on location problems at the cost of extra evaluations per generation.

#### Ant Colony Optimization (ACO)

ACO suits routing and assignment-type decisions. Artificial ants build solutions by probabilistic choice guided by pheromone $\tau_{ij}$ and heuristic desirability $\eta_{ij}=1/c_{ij}$:

$$p_{ij} = \frac{\tau_{ij}^{\alpha}\,\eta_{ij}^{\beta}}{\sum_{l\in\mathcal{N}_i}\tau_{il}^{\alpha}\,\eta_{il}^{\beta}}$$

Pheromone is then evaporated and reinforced:

$$\tau_{ij} \leftarrow (1-\rho)\,\tau_{ij} + \sum_{a}\Delta\tau^{a}_{ij}$$

where $\rho$ is the evaporation rate and $\Delta\tau^a_{ij}$ is the deposit from ant $a$ (typically inversely proportional to its solution cost).

#### Particle Swarm Optimization (PSO)

Particles update velocity from their personal best $p_{best}$ and the swarm's global best $g_{best}$:

$$v \leftarrow \omega\, v + c_1 r_1 (p_{best}-x) + c_2 r_2 (g_{best}-x)$$

For binary location decisions, a binary PSO maps velocity through a sigmoid $S(v)=1/(1+e^{-v})$ and sets each bit to 1 with that probability. Random-key PSO is a common alternative.

#### Adaptive Large Neighborhood Search (ALNS)

ALNS repeatedly *destroys* part of the current solution and *repairs* it, selecting among several operators with probabilities that adapt to past success.

- **Destroy operators:** close $q$ random open facilities; close the least-utilized facilities; close a geographic cluster of facilities ("related removal"); unassign customers served by the costliest links.
- **Repair operators:** greedy opening by best cost-effectiveness; regret-$k$ insertion of customers; random opening.
- **Operator weight update** (Ropke-Pisinger style): after each segment of iterations,

$$w_i \leftarrow (1-r)\,w_i + r\,\frac{\pi_i}{\theta_i}$$

where $\pi_i$ is the score earned by operator $i$ (higher for new global bests than for merely accepted solutions), $\theta_i$ is the number of times it was used, and $r\in[0,1]$ is the reaction factor. An SA-style acceptance rule is common.

#### Multi-objective Metaheuristics

When objectives conflict (for example, cost, emissions, service coverage, resilience), the goal is a set of **Pareto-optimal** solutions. Solution $a$ *dominates* $b$ if $a$ is no worse in every objective and strictly better in at least one. Popular algorithms include NSGA-II (non-dominated sorting plus crowding-distance diversity), MOEA/D (decomposition into scalar subproblems) and SPEA2. Quality is assessed with indicators such as **hypervolume**, inverted generational distance (IGD) and spread. The $\varepsilon$-constraint method with an exact or heuristic single-objective solver is a common alternative.

#### Comparative Overview

| Method | Type | Memory | Key parameters | Best suited for |
| --- | --- | --- | --- | --- |
| SA | Trajectory | None | $T_0$, $\alpha$, iterations | Quick, robust baseline |
| TS | Trajectory | Short/long-term | Tenure, aspiration | Tightly constrained networks |
| GRASP | Multi-start | None (or elite set) | RCL $\alpha$, iterations | Easy-to-code constructive + LS |
| VNS / ILS | Trajectory | None | $k_{max}$, perturbation size | Location problems with clear flip/swap structure |
| GA / Memetic | Population | Population | Pop. size, $p_c$, $p_m$ | Diverse search, multi-objective variants |
| ACO | Population | Pheromone | $\alpha,\beta,\rho$ | Routing and assignment |
| PSO / DE | Population | Particle bests | $\omega, c_1, c_2$ / $F$, $CR$ | Continuous or random-key encodings |
| ALNS | Trajectory | Operator weights | Destroy size, $r$ | Large, constrained, heterogeneous problems |

Reported performance rankings between metaheuristics are known to depend strongly on the instance class, encoding and tuning effort, so no single method should be assumed universally superior.

---

### Relaxation-Based and Matheuristic Approaches

Matheuristics combine mathematical programming with heuristic search.

#### Lagrangian Relaxation and Lagrangian Heuristics

Consider the single-echelon CFLP with demand constraints $\sum_d w_{dk}=\delta_k$. Relaxing them with multipliers $\lambda_k$ (free in sign, since the constraints are equalities) gives:

$$L(\lambda)=\sum_{k}\lambda_k\delta_k+\min_{y,w}\Big\{\sum_{d}f_d y_d+\sum_{d,k}(h_{dk}-\lambda_k)\,w_{dk}\Big\}$$

subject to $\sum_k w_{dk}\le u_d y_d$ and $0\le w_{dk}\le\delta_k$. The bound $w_{dk}\le\delta_k$ is implied in the original problem and is kept in the subproblem so that it stays bounded. The subproblem decomposes by facility:

- If DC $d$ is closed, its contribution is 0.
- If open, its contribution is $f_d$ plus the value of a **fractional knapsack**: fill capacity $u_d$ with customers in ascending order of reduced cost $h_{dk}-\lambda_k$, using only negative reduced costs.
- DC $d$ is opened in the relaxed solution if the total is negative.

For any $\lambda$, $L(\lambda)$ is a valid **lower bound** on the optimal cost. The multipliers are improved by **subgradient ascent**:

$$\lambda_k^{t+1}=\lambda_k^{t}+\theta_t\,g_k^{t},\qquad g_k^{t}=\delta_k-\sum_{d}w_{dk}^{t},\qquad \theta_t=\mu_t\,\frac{UB-L(\lambda^t)}{\lVert g^t\rVert^2}$$

where $UB$ is the best known feasible cost and $\mu_t\in(0,2]$ is a step multiplier that is typically reduced when the bound stalls. A **Lagrangian heuristic** extracts a primal solution at each iteration: take the relaxed open set $y$, repair it to cover total demand, then solve the resulting transportation problem to get an upper bound. The gap between $UB$ and the best $L(\lambda)$ quantifies solution quality.

#### Other Matheuristic Patterns

- **Fix-and-optimize:** fix most location variables at their incumbent values, free a subset (a region, an echelon or a cluster of sites), and solve the resulting small MIP; iterate over subsets.
- **Relax-and-fix:** solve a relaxation, fix variables that are integral or clearly determined, and re-solve progressively.
- **RINS (Relaxation Induced Neighborhood Search):** fix variables where the incumbent and the LP relaxation agree, and solve the remaining sub-MIP.
- **Local branching:** add a constraint that restricts the search to a Hamming ball of radius $k$ around an incumbent $\bar y$:

$$\sum_{d:\,\bar y_d=0} y_d+\sum_{d:\,\bar y_d=1}(1-y_d)\le k$$

- **Metaheuristic plus flow decoder:** the metaheuristic searches $y$; a min-cost-flow or LP routine returns the optimal flows for each candidate.
- **MIP warm start:** a heuristic solution can be supplied to an exact solver as an initial incumbent, which tightens the upper bound and prunes the branch-and-bound tree.

---

### Hybrid Pipeline Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 850 350" width="850" height="350" role="img" aria-label="Hybrid metaheuristic pipeline for tiered network design (svg_diagram)">
<title>Hybrid Metaheuristic Pipeline for Tiered Network Design (svg_diagram)</title>
<rect x="0" y="0" width="850" height="350" fill="#ffffff" stroke="#9ca3af" />
<text x="425" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Hybrid Metaheuristic Pipeline for Tiered Network Design (svg_diagram)</text>
<rect x="20" y="70" width="130" height="60" rx="8" fill="#e5e7eb" stroke="#374151" />
<text x="85" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Instance Data</text>
<text x="85" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Sites, demand, costs</text>
<rect x="190" y="70" width="130" height="60" rx="8" fill="#dbeafe" stroke="#374151" />
<text x="255" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Constructive</text>
<text x="255" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Greedy ADD / DROP</text>
<rect x="360" y="70" width="130" height="60" rx="8" fill="#dcfce7" stroke="#374151" />
<text x="425" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Local Search</text>
<text x="425" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">VND: flip, swap, shift</text>
<rect x="530" y="70" width="130" height="60" rx="8" fill="#fef3c7" stroke="#374151" />
<text x="595" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Metaheuristic</text>
<text x="595" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">SA / TS / GA / ALNS</text>
<rect x="700" y="70" width="130" height="60" rx="8" fill="#fce7f3" stroke="#374151" />
<text x="765" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Decoder</text>
<text x="765" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Assignment / LP flows</text>
<rect x="700" y="200" width="130" height="60" rx="8" fill="#e5e7eb" stroke="#374151" />
<text x="765" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Incumbent</text>
<text x="765" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Update best solution</text>
<rect x="530" y="200" width="130" height="60" rx="8" fill="#e5e7eb" stroke="#374151" />
<text x="595" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Stop?</text>
<text x="595" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Time / iters / stall</text>
<rect x="530" y="290" width="130" height="40" rx="8" fill="#dcfce7" stroke="#374151" />
<text x="595" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Return Best</text>
<line x1="150" y1="100" x2="188" y2="100" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="320" y1="100" x2="358" y2="100" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="490" y1="100" x2="528" y2="100" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="660" y1="100" x2="698" y2="100" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="765" y1="130" x2="765" y2="198" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="700" y1="230" x2="662" y2="230" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="595" y1="200" x2="595" y2="132" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="595" y1="260" x2="595" y2="288" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="605" y="172" font-family="Arial, sans-serif" font-size="11" fill="#111827">No: perturb / accept</text>
<text x="605" y="278" font-family="Arial, sans-serif" font-size="11" fill="#111827">Yes</text>
</svg>

---

### Performance Evaluation Methodology

#### Solution quality

$$\text{Gap}\,(\%)=\frac{z_H-z_{ref}}{z_{ref}}\times 100$$

where $z_H$ is the heuristic's cost and $z_{ref}$ is the optimal cost, the best known cost, or a lower bound (for example, a Lagrangian or LP bound). Always state which reference is used: a gap against a lower bound is an *upper estimate* of the true gap to optimality.

#### Statistical rigor

- Stochastic metaheuristics must be run multiple times (commonly 10 to 30 independent runs with different seeds). Report best, mean, worst and standard deviation.
- Compare algorithms with non-parametric tests, such as the Wilcoxon signed-rank test for pairs and the Friedman test with post-hoc analysis for several algorithms.
- Report computational effort fairly: equal time limits or equal numbers of objective evaluations, on the same hardware.

#### Convergence and robustness

- Plot best-cost-versus-time (anytime performance) and time-to-target curves.
- Test sensitivity to demand perturbations and parameter changes.
- For stochastic models, evaluate candidates with **common random numbers** (the same scenario set for every candidate) to reduce comparison noise.

#### Benchmarks

Standard public sets include the OR-Library capacitated warehouse location instances (Beasley), p-median instances, the Holmberg et al. capacitated location instances, and (for routing tiers) Solomon and related vehicle-routing sets. Use these alongside real industrial data.

#### Parameter tuning

Tune on a training instance set and report results on separate test instances to avoid overfitting. Automated configurators such as irace, ParamILS and SMAC are widely used. Fix and report all parameter values for reproducibility.

---

### Worked Example: Heuristics for a Capacitated DC Location Problem

The following Python script generates a random instance with 14 candidate DCs and 60 customers, and evaluates each candidate open-set with a **greedy assignment decoder**: customers are processed in decreasing demand order and each is assigned to the cheapest open DC with remaining capacity; unserved demand incurs a large penalty. It compares Greedy ADD, Greedy DROP, local search (flip + swap neighborhoods, first improvement), simulated annealing from random starts, and a full enumeration of all $2^{14}$ open-sets as a reference.

**Example**

```python
import math, random, itertools

UNSERVED_PENALTY = 1000.0  # cost per unserved demand unit

def make_instance(n_dc=14, n_cust=60, seed=11):
    rng = random.Random(seed)
    dcs = [(rng.uniform(0, 100), rng.uniform(0, 100)) for _ in range(n_dc)]
    custs = [(rng.uniform(0, 100), rng.uniform(0, 100)) for _ in range(n_cust)]
    demand = [rng.randint(5, 25) for _ in range(n_cust)]
    cap = [rng.randint(60, 120) for _ in range(n_dc)]
    fixed = [rng.randint(600, 1800) for _ in range(n_dc)]
    cost = [[math.dist(d, c) * demand[j] for j, c in enumerate(custs)] for d in dcs]
    return {"n_dc": n_dc, "n_cust": n_cust, "demand": demand,
            "cap": cap, "fixed": fixed, "cost": cost}

def evaluate(open_vec, inst):
    """Decoder: assign customers (largest demand first) to the cheapest open DC with capacity."""
    n_dc, n_cust = inst["n_dc"], inst["n_cust"]
    demand, cap, fixed, cost = inst["demand"], inst["cap"], inst["fixed"], inst["cost"]
    opened = [i for i in range(n_dc) if open_vec[i]]
    remaining = {i: cap[i] for i in opened}
    total = sum(fixed[i] for i in opened)
    for j in sorted(range(n_cust), key=lambda j: -demand[j]):
        best = None
        for i in opened:
            if remaining[i] >= demand[j] and (best is None or cost[i][j] < cost[best][j]):
                best = i
        if best is None:
            total += UNSERVED_PENALTY * demand[j]
        else:
            remaining[best] -= demand[j]
            total += cost[best][j]
    return total

def greedy_drop(inst):
    x = [1] * inst["n_dc"]
    cur = evaluate(x, inst)
    while True:
        best_i, best_val = None, cur
        for i in range(inst["n_dc"]):
            if x[i]:
                x[i] = 0
                v = evaluate(x, inst)
                x[i] = 1
                if v < best_val:
                    best_i, best_val = i, v
        if best_i is None:
            return x, cur
        x[best_i] = 0
        cur = best_val

def greedy_add(inst):
    x = [0] * inst["n_dc"]
    cur = evaluate(x, inst)
    while True:
        best_i, best_val = None, cur
        for i in range(inst["n_dc"]):
            if not x[i]:
                x[i] = 1
                v = evaluate(x, inst)
                x[i] = 0
                if v < best_val:
                    best_i, best_val = i, v
        if best_i is None:
            return x, cur
        x[best_i] = 1
        cur = best_val

def neighbors(x):
    n = len(x)
    for i in range(n):                      # flip neighborhood
        y = x[:]; y[i] ^= 1
        yield y
    for i in range(n):                      # swap neighborhood
        if x[i]:
            for k in range(n):
                if not x[k]:
                    y = x[:]; y[i], y[k] = 0, 1
                    yield y

def local_search(x, inst):
    cur = evaluate(x, inst)
    improved = True
    while improved:
        improved = False
        for y in neighbors(x):
            v = evaluate(y, inst)
            if v < cur - 1e-9:
                x, cur, improved = y, v, True
                break                        # first-improvement
    return x, cur

def random_neighbor(x, rng):
    y = x[:]
    if rng.random() < 0.5:
        i = rng.randrange(len(y)); y[i] ^= 1
    else:
        on = [i for i, v in enumerate(y) if v]
        off = [i for i, v in enumerate(y) if not v]
        if on and off:
            y[rng.choice(on)] = 0; y[rng.choice(off)] = 1
    return y

def simulated_annealing(inst, x0, seed=1, t0=500.0, alpha=0.995, iters=4000):
    rng = random.Random(seed)
    x, cur = x0[:], evaluate(x0, inst)
    best, best_val = x[:], cur
    t = t0
    for _ in range(iters):
        y = random_neighbor(x, rng)
        v = evaluate(y, inst)
        d = v - cur
        if d < 0 or rng.random() < math.exp(-d / t):
            x, cur = y, v
            if cur < best_val:
                best, best_val = x[:], cur
        t *= alpha
    return best, best_val

def brute_force(inst):
    best, best_val = None, float("inf")
    for bits in itertools.product([0, 1], repeat=inst["n_dc"]):
        v = evaluate(list(bits), inst)
        if v < best_val:
            best, best_val = list(bits), v
    return best, best_val

if __name__ == "__main__":
    inst = make_instance()
    print("Total demand:", sum(inst["demand"]), "| Total capacity:", sum(inst["cap"]))
    xa, va = greedy_add(inst)
    print(f"Greedy ADD       : cost={va:10.2f} open={sum(xa)} {xa}")
    xal, val_ = local_search(xa, inst)
    print(f"ADD + LocalSrch  : cost={val_:10.2f} open={sum(xal)} {xal}")
    xg, vg = greedy_drop(inst)
    print(f"Greedy DROP      : cost={vg:10.2f} open={sum(xg)} {xg}")
    xl, vl = local_search(xg, inst)
    print(f"DROP + LocalSrch : cost={vl:10.2f} open={sum(xl)} {xl}")
    results = []
    for s in range(5):
        rng0 = random.Random(100 + s)
        x0 = [rng0.randint(0, 1) for _ in range(inst["n_dc"])]
        xs, vs = simulated_annealing(inst, x0, seed=s, iters=1500)
        results.append(vs)
        print(f"SA seed={s}        : cost={vs:10.2f} open={sum(xs)}")
    xb, vb = brute_force(inst)
    print(f"Enumeration ref  : cost={vb:10.2f} open={sum(xb)} {xb}")
    for name, v in [("Greedy ADD", va), ("ADD+LS", val_), ("Greedy DROP", vg), ("DROP+LS", vl), ("SA best", min(results))]:
        print(f"Gap {name:12s}: {100*(v-vb)/vb:6.2f}%")
```

**Output**

```text
Total demand: 884 | Total capacity: 1218
Greedy ADD       : cost=  29385.08 open=12 [0, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1]
ADD + LocalSrch  : cost=  27981.58 open=11 [0, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 1]
Greedy DROP      : cost=  27981.58 open=11 [0, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 1]
DROP + LocalSrch : cost=  27981.58 open=11 [0, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 1]
SA seed=0        : cost=  27981.58 open=11
SA seed=1        : cost=  27981.58 open=11
SA seed=2        : cost=  27981.58 open=11
SA seed=3        : cost=  27981.58 open=11
SA seed=4        : cost=  27981.58 open=11
Enumeration ref  : cost=  27981.58 open=11 [0, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 1]
Gap Greedy ADD  :   5.02%
Gap ADD+LS      :   0.00%
Gap Greedy DROP  :   0.00%
Gap DROP+LS      :   0.00%
Gap SA best     :   0.00%
```

**Interpretation**

- Greedy ADD is trapped 5.02% above the reference: it opens one site early that later becomes redundant. A single local-search pass (a swap that closes that site and opens a better one) removes the gap, which illustrates why constructive heuristics are rarely used alone.
- Greedy DROP, local search and all five SA runs reach the reference value on this instance.
- **Caveats.** The enumeration reference is optimal *with respect to the heuristic assignment decoder*, not necessarily the true MIP optimum, because the decoder is itself a heuristic. This is a single small instance with 14 sites. Matching the reference here does not imply the same behavior on larger or more tightly constrained networks, where differences between methods usually become more visible. Results also vary with random seeds, parameters and implementation details.

---

### Practical Guidelines for Method Selection

| Situation | Suggested approach |
| --- | --- |
| Small instance, proof of optimality needed | Exact MIP solver; use a heuristic solution as warm start |
| Medium instance with a strong MIP structure | Matheuristic (fix-and-optimize, RINS, local branching) or Lagrangian heuristic |
| Large instance, linear costs, tight deadline | Greedy construction plus VND, or GRASP |
| Large instance with capacity-tight, heterogeneous constraints | ALNS or tabu search with strategic oscillation |
| Non-linear, simulation-based or black-box objective | SA, GA/memetic, PSO or differential evolution |
| Multiple conflicting objectives | NSGA-II, MOEA/D or $\varepsilon$-constraint with a heuristic inner solver |
| Stochastic or scenario-based demand | Metaheuristic over $y$ with scenario evaluation via common random numbers |

#### Common pitfalls

- **Premature convergence:** insufficient diversification. Remedies: restarts, larger perturbations, higher mutation rates, population diversity measures.
- **Poorly scaled penalties:** too small allows infeasible "bargains"; too large flattens the landscape. Adaptive penalty weights are a common remedy.
- **Slow evaluation:** if each evaluation requires an LP solve, the iteration budget collapses. Use delta evaluation, caching of previously evaluated open-sets (hashing the binary vector), or a fast decoder for search plus an exact flow solve only for elite solutions.
- **Overfitted tuning:** parameters tuned on the same instances used for reporting overstate performance.
- **Ignoring bounds:** a heuristic result without any lower bound gives no information about how far it may be from optimal.
- **Non-reproducibility:** always record seeds, parameter values, software versions and hardware.

**Conclusion**

Heuristics and metaheuristics make tiered network design tractable when exact methods cannot scale or when the cost model is nonlinear, simulation-based or multi-objective. The most effective practical designs share a common pattern: exploit the structure that is easy (flows for a fixed location vector are a polynomial problem), search the part that is hard (the combinatorial location and sourcing decisions) with a well-chosen neighborhood and metaheuristic, and measure quality against bounds and rigorous statistics.

**Related Topics**

- Lagrangian relaxation and subgradient optimization in depth
- Benders decomposition for two-stage network design
- Stochastic and robust network design (sample average approximation, scenario reduction)
- Multi-objective optimization and Pareto front analysis for cost-service-emissions trade-offs
- Simulation-optimization for supply chain networks
- Vehicle routing heuristics for the distribution tier (savings, sweep, tabu, ALNS)
- Hyper-heuristics and automated algorithm configuration (irace, SMAC)
- Machine-learning-guided heuristics for facility location and routing
- Disruption-aware and resilient network design