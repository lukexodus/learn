## Computational Complexity and NP-Hardness


### Overview

Computational complexity theory classifies problems by how the resources needed to solve them (time, memory) grow with input size. For facility location, the classification explains an asymmetry that shapes the whole field:

- The **Center-of-Gravity (CoG)** method, which places one facility at the demand-weighted mean of customer coordinates, is a closed-form computation that takes linear time.
- Choosing *which* sites to open among many candidates, and *which* customers each serves, is typically **NP-hard**. No polynomial-time exact algorithm is known for such problems, and finding one would resolve the P versus NP question.

This reference covers the following:

- Problem formalization (decision versus optimization, input size, asymptotic growth).
- The classes P, NP, NP-complete, NP-hard, and their relationships.
- Polynomial-time reductions, including fully worked NP-hardness proofs for p-median, p-center, and uncapacitated facility location.
- Weak versus strong NP-hardness and pseudo-polynomial algorithms.
- A complexity map of standard location problems.
- Strategies for coping with hardness: exact methods, approximation algorithms with known guarantees and inapproximability bounds, heuristics, parameterized algorithms, and special structure.
- Four worked examples with runnable code.

### Why Complexity Matters for Facility Location

Notation used throughout: $n$ is the number of customers or nodes, $m$ the number of arcs, $p$ the number of facilities to open, and $I$ and $J$ the candidate-facility and customer index sets. The key problem names are refreshed here:

- **Uncapacitated Facility Location Problem (UFLP):** choose a set of facilities to open, paying a fixed cost $f_i$ for each opened facility $i$ plus an assignment cost $c_{ij}$ for serving each customer $j$ from an open facility.
- **p-median:** open exactly $p$ facilities to minimize the total demand-weighted distance from customers to their nearest open facility.
- **p-center:** open $p$ facilities to minimize the maximum customer-to-facility distance.
- **Weber problem:** place one facility in the plane to minimize the weighted sum of Euclidean distances to demand points.
- **Hakimi's theorem:** on a network with non-negative edge lengths, an optimal p-median solution exists at nodes, so the candidate set can be restricted to the $n$ nodes.

The practical consequences of complexity are:

- **Method selection.** Knowing a problem's complexity class tells a planner whether to expect an exact closed form, a polynomial algorithm, or only heuristics and solvers with optimality gaps.
- **Scaling expectations.** The number of facility subsets of size $p$ is $\binom{n}{p}$, which grows explosively, so even fast hardware cannot enumerate realistic instances.
- **Honest guarantees.** Hardness and inapproximability results state what *no* efficient algorithm can promise (unless P = NP), which prevents over-claiming from heuristics.
- **Model design.** Whether a numeric parameter (such as demand or capacity) is encoded in binary or small integers changes whether the problem is weakly or strongly NP-hard.

**Key Points**

- Closed-form and convex location problems (CoG, rectilinear 1-median, planar 1-center, Weber) are polynomial-time solvable.
- Selecting several facilities from a discrete or continuous set is NP-hard in general, even though special structures (trees, small $p$, small treewidth) can be tractable.
- NP-hardness is a worst-case statement. Modern solvers often solve large practical instances [Inference: instance-dependent].

### Foundations: Problems, Input Size, and Running Time

#### Decision Versus Optimization Problems

Complexity classes are defined for **decision problems** (yes/no answers). An optimization problem is paired with a decision version by adding a threshold $K$.

| Optimization problem | Associated decision problem |
| --- | --- |
| Minimize total cost of UFLP | Is there a set of open facilities and an assignment with total cost $\le K$? |
| Minimize p-center radius | Is there a set of $p$ centers with every customer within distance $\le r$? |
| Maximize covered demand with $p$ facilities | Can at least $D$ units of demand be covered with $p$ facilities? |

If the decision version is NP-hard, the optimization version is at least as hard, because an optimizer answers the decision question by comparing its optimum to $K$.

#### Input Size and Encoding

The **input size** is the number of bits needed to write the instance down. For a location instance:

- A p-median instance on a general network has $\Theta(n^2)$ numbers if the distance matrix is given explicitly.
- Coordinates and demands written in binary contribute roughly $\log_2$ of their value in bits each, not the value itself. This distinction drives the difference between polynomial and *pseudo*-polynomial algorithms (see the section on number problems).

#### Asymptotic Notation

| Notation | Meaning | Example |
| --- | --- | --- |
| $O(g(n))$ | Upper bound: runtime $\le c\,g(n)$ for large $n$ | CoG: $O(n)$ |
| $\Omega(g(n))$ | Lower bound | Reading the input: $\Omega(n)$ |
| $\Theta(g(n))$ | Tight bound (both) | Sorting by comparison: $\Theta(n\log n)$ |

An algorithm is **polynomial-time** if its worst-case runtime is $O(N^c)$ for some constant $c$, where $N$ is the input size. It is **exponential-time** if its runtime grows like $2^{N^{\epsilon}}$ for a constant $\epsilon>0$. The table shows why the distinction is decisive.

| $n$ | $n^2$ | $n^3$ | $2^n$ | $n!$ |
| --- | --- | --- | --- | --- |
| 10 | 100 | 1,000 | 1,024 | 3,628,800 |
| 20 | 400 | 8,000 | 1,048,576 | $2.4\times10^{18}$ |
| 50 | 2,500 | 125,000 | $1.1\times10^{15}$ | $3.0\times10^{64}$ |
| 100 | 10,000 | 1,000,000 | $1.3\times10^{30}$ | $9.3\times10^{157}$ |

At an optimistic $10^9$ elementary operations per second, $2^{50}$ operations take about 13 days and $2^{100}$ operations take about $4\times10^{13}$ years. Faster hardware shifts the boundary only slightly, since multiplying speed by 1000 adds about 10 to the feasible $n$ for a $2^n$ algorithm.

#### Complexity of Core Computations in Location Pipelines

| Computation | Typical complexity |
| --- | --- |
| CoG (weighted mean of $n$ points) | $O(n)$ |
| One Weiszfeld iteration for the Weber problem | $O(n)$ |
| Weighted median in one coordinate (rectilinear 1-median) | $O(n)$ with linear-time selection |
| Minimum enclosing circle (planar 1-center) | $O(n)$ (expected for the randomized method) |
| Shortest paths from one source, Dijkstra with a binary heap | $O((n+m)\log n)$ |
| Full distance matrix via $n$ Dijkstra runs | $O(n(n+m)\log n)$ |
| Floyd-Warshall all-pairs | $O(n^3)$ |
| Evaluating the cost of one candidate set of $p$ facilities | $O(np)$ |
| Solving a linear program | Polynomial (ellipsoid, interior-point) |
| Transportation or assignment problem after sites are fixed | Polynomial |

### Complexity Classes

| Class | Definition | Location-related example |
| --- | --- | --- |
| **P** | Decision problems solvable in polynomial time by a deterministic algorithm | Shortest path, transportation problem, linear programming, CoG, 1-center in the plane |
| **NP** | Decision problems whose "yes" answers have a certificate verifiable in polynomial time | Decision versions of UFLP, p-median, p-center (certificate: the set of open facilities) |
| **co-NP** | Problems whose "no" answers have a polynomial-time verifiable certificate | "No cover of size $\le k$ exists" |
| **NP-hard** | At least as hard as every problem in NP (every NP problem reduces to it in polynomial time) | Optimization versions of p-median and UFLP |
| **NP-complete** | In NP and NP-hard | Decision versions of UFLP, p-median, p-center, set cover |
| **PSPACE, EXP** | Polynomial space, exponential time | Some game-like or adversarial planning models (outside typical location models) |

The inclusions $P\subseteq NP\subseteq PSPACE\subseteq EXP$ are known, and whether $P=NP$ is a famous open problem. The working assumption throughout the field is $P\neq NP$. This matters because NP-hardness is only meaningful evidence of intractability under that assumption.

**Membership in NP for UFLP (decision version).** A certificate is the set $S$ of opened facilities. Given $S$, each customer is assigned to its cheapest open facility and the total cost is computed in $O(|I||J|)$ time, then compared with $K$. This is polynomial, so the decision version is in NP.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" role="img" aria-label="Complexity classes under P not equal NP (svg_diagram)">
<title>Complexity Classes Under P ≠ NP (svg_diagram)</title>
<rect width="760" height="470" fill="#ffffff" />
<text x="380" y="32" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">Complexity Classes Under P ≠ NP (svg_diagram)</text>
<ellipse cx="270" cy="250" rx="200" ry="160" fill="#e3f2fd" fill-opacity="0.75" stroke="#1565c0" stroke-width="2" />
<ellipse cx="480" cy="250" rx="200" ry="160" fill="#fff4e0" fill-opacity="0.6" stroke="#ef6c00" stroke-width="2" />
<ellipse cx="190" cy="250" rx="80" ry="70" fill="#e6f4ea" fill-opacity="0.9" stroke="#2e7d32" stroke-width="2" />
<g font-family="Arial, sans-serif" fill="#111111" text-anchor="middle">
<text x="190" y="222" font-size="15" font-weight="bold">P</text>
<text x="190" y="243" font-size="11">LP, shortest path,</text>
<text x="190" y="259" font-size="11">transportation,</text>
<text x="190" y="275" font-size="11">CoG, 1-center</text>
<text x="185" y="135" font-size="15" font-weight="bold">NP</text>
<text x="185" y="153" font-size="11">poly-time verifiable</text>
<text x="375" y="218" font-size="14" font-weight="bold">NP-complete</text>
<text x="375" y="240" font-size="11">UFLP, p-median,</text>
<text x="375" y="256" font-size="11">p-center, set cover</text>
<text x="375" y="272" font-size="11">(decision versions)</text>
<text x="580" y="218" font-size="15" font-weight="bold">NP-hard</text>
<text x="580" y="240" font-size="11">includes optimization</text>
<text x="580" y="256" font-size="11">versions of the problems</text>
<text x="580" y="272" font-size="11">in the overlap</text>
<text x="190" y="100" font-size="12" fill="#1565c0">NP</text>
<text x="590" y="100" font-size="12" fill="#ef6c00">NP-hard</text>
<text x="380" y="438" font-size="12">Assumes P ≠ NP. If P = NP, P, NP, and NP-complete coincide.</text>
</g>
</svg>

### Reductions and NP-Hardness Proofs

#### Polynomial-Time Many-One (Karp) Reductions

A decision problem $A$ **reduces** to $B$ (written $A\le_p B$) if there is a polynomial-time computable function $f$ mapping instances of $A$ to instances of $B$ such that:

$$x\in A\iff f(x)\in B$$

If $A\le_p B$ and $A$ is NP-hard, then $B$ is NP-hard: an efficient algorithm for $B$ would, composed with $f$, give one for $A$. Reductions transfer hardness upward and algorithms downward.

#### The Cook-Levin Theorem and the Standard Recipe

The **Cook-Levin theorem** shows that Boolean satisfiability (SAT) is NP-complete, so every problem in NP reduces to it. Karp then showed that many classical problems (vertex cover, set cover, partition, and others) are NP-complete. To prove a new problem $B$ NP-hard:

1. Choose a known NP-hard problem $A$ whose structure resembles $B$.
2. Describe a polynomial-time map $f$ from instances of $A$ to instances of $B$.
3. Prove the "if" direction: a yes-instance of $A$ yields a yes-instance of $B$.
4. Prove the "only if" direction: a yes-instance of $B$ yields a yes-instance of $A$.
5. Argue that $f$ runs in polynomial time and that the output is a valid $B$ instance (for example, that distances satisfy the triangle inequality when the problem requires a metric).

#### Reduction Web for Location Problems

```mermaid
flowchart LR
    SAT["3-SAT"] --> VC["Vertex Cover"]
    VC --> DS["Dominating Set"]
    DS --> PMED["p-median on metric distances"]
    DS --> PCEN["p-center on metric distances"]
    SC["Set Cover"] --> UFLP["Uncapacitated facility location"]
    SC --> LSCP["Location set covering"]
    SC --> MCLP["Maximal covering location"]
    DS <--> SC
    PART["Partition"] --> CFLP["Single-source capacitated assignment feasibility"]
    BP["Bin Packing"] --> CFLP
    PMED --> HUB["p-hub median"]
```

Arrows read "reduces to." The double arrow between Dominating Set and Set Cover indicates that each can be expressed as a special case of the other in polynomial time. The reduction from Vertex Cover to Dominating Set is a standard one from the literature (add a new vertex for each edge, adjacent to the edge's endpoints). It is not reproduced here.

### Number Problems: Pseudo-Polynomial Time and Strong NP-Hardness

Many location parameters (demands, capacities, costs) are numbers. Let $\text{Max}$ be the largest number in the instance.

- An algorithm is **pseudo-polynomial** if its runtime is polynomial in the input size *and* in $\text{Max}$. Because the *value* $\text{Max}$ can be exponential in the number of bits used to write it, such algorithms are not polynomial-time.
- A problem is **weakly NP-hard** if it is NP-hard but admits a pseudo-polynomial algorithm (for example, Partition and 0/1 Knapsack, solvable by dynamic programming in time proportional to $n\cdot\text{Max}$).
- A problem is **strongly NP-hard** if it remains NP-hard even when all numbers are bounded by a polynomial in the input size. Unless P = NP, strongly NP-hard problems have no pseudo-polynomial algorithm.

Consequences for location models:

- **Capacity feasibility with two facilities** (Partition) is weakly NP-hard, so a pseudo-polynomial dynamic program can work when capacities are modest integers.
- **UFLP, p-median, and p-center** are strongly NP-hard: the reductions below use only costs in $\{0,1,2\}$. Rounding or scaling the numbers therefore cannot make them polynomial.
- **Single-sourcing with the number of facilities as part of the input** contains Bin Packing as a special case, which is strongly NP-hard.

### Complexity Map of Standard Location Problems

Results below are classical published results unless tagged. Bounds on approximability are updated periodically in the literature, so verify current best figures before citing them.

| Problem | Setting | Complexity status |
| --- | --- | --- |
| CoG (minimize weighted squared Euclidean distance) | Plane, one facility | $O(n)$ closed form (weighted mean) |
| Rectilinear 1-median | Plane, one facility | $O(n)$ via coordinate-wise weighted medians |
| Weber problem (minimize weighted Euclidean distance) | Plane, one facility | Convex problem. $\epsilon$-accurate solutions in polynomial time (for example, second-order cone programming or Weiszfeld iteration). Not solvable in general by closed-form radicals (Bajaj, 1988) |
| 1-center (minimum enclosing circle) | Plane, one facility | $O(n)$ |
| 1-median on a network | General graph | Polynomial (after computing shortest paths) |
| p-median on a tree | Tree network | Polynomial (dynamic programming, for example $O(pn^2)$ by Tamir) |
| p-median | General graph, metric | NP-hard (Kariv and Hakimi, 1979) |
| p-median | Plane, Euclidean or rectilinear | NP-hard (Megiddo and Supowit, 1984) |
| p-center | General graph, metric | NP-hard. No $(2-\epsilon)$-approximation unless P = NP (Hsu and Nemhauser, 1979) |
| p-center | Plane, Euclidean | NP-hard. Approximating within a factor of about 1.822 is NP-hard (Feder and Greene, 1988) |
| UFLP | General costs | NP-hard (strongly). Equivalent in approximability to set cover |
| UFLP | Metric costs | NP-hard. Approximation known; hardness near 1.463 |
| CFLP with splittable demand | Capacities, flows continuous | NP-hard (contains UFLP) |
| CFLP with single sourcing | Each customer to one facility | NP-hard. Even feasibility with fixed open facilities is NP-hard (Partition, Bin Packing) |
| Location set covering (LSCP) | Cover all demand within radius | NP-hard (equivalent to set cover) |
| Maximal covering location (MCLP) | Choose $p$ facilities to maximize covered demand | NP-hard. Greedy achieves factor $1-1/e$, which is best possible unless P = NP |
| p-hub median | Hub-and-spoke network | NP-hard (generalizes p-median) |
| Transportation or assignment problem | Facilities fixed | Polynomial (totally unimodular constraint matrix) |
| Linear programming relaxation | Any of the above | Polynomial |
| Mixed-integer programming (general) | Binary open decisions plus continuous flows | NP-hard |

**A note on the planar p-median.** For a fixed number of facilities, planar location problems have polynomial-time algorithms whose exponent grows with $p$. Published results give running times of the form $n^{O(\sqrt{p})}$ for planar Euclidean p-center and p-median problems (Hwang, Lee, and Chang for p-center; Marx and Pilipczuk showed the $\sqrt{p}$ exponent is tight under the Exponential Time Hypothesis). These are asymptotic results and do not mean such algorithms are practical for large $p$.

### Worked Example 1: NP-Hardness of p-Median and p-Center via Dominating Set

**Example**

**Dominating Set (decision version).** Given an undirected graph $G=(V,E)$ with $|V|=n$ and an integer $k\le n$, is there a set $D\subseteq V$ with $|D|\le k$ such that every vertex is in $D$ or adjacent to a vertex of $D$? This problem is NP-complete.

**Reduction.** Build a location instance with facilities $=$ customers $=V$, unit demand per customer, and distance:

$$d(u,v)=\begin{cases}0 & u=v\\ 1 & \{u,v\}\in E\\ 2 & \text{otherwise}\end{cases}$$

This distance function is a metric: for $u\ne w$ we have $d(u,w)\le2$, while any intermediate $v\notin\{u,w\}$ gives $d(u,v)+d(v,w)\ge2$, and $v\in\{u,w\}$ gives equality. All numbers are in $\{0,1,2\}$, and the construction takes $O(n^2)$ time.

**Claim for p-median.** Set $p=k$ and threshold $K=n-k$. Then $G$ has a dominating set of size $\le k$ if and only if the minimum p-median cost is $\le n-k$.

- *Forward direction:* if $D$ is a dominating set with $|D|\le k$, pad $D$ with arbitrary vertices to size exactly $k$ (extra centers never raise cost). The $k$ centers contribute 0, and each of the $n-k$ non-centers is dominated by (adjacent to) some center in $D$, so it is at distance at most 1. Total cost $\le n-k$.
- *Reverse direction:* suppose $k$ centers have cost $\le n-k$. Each of the $n-k$ non-center vertices is at distance $\ge1$ from every center, so the cost is at least $n-k$. Equality therefore holds, so each non-center is at distance exactly 1, meaning it is adjacent to some center. The $k$ centers form a dominating set.

Hence p-median is NP-hard (strongly, since the numbers are $\le 2$).

**Claim for p-center.** With $p=k$, the optimal radius is 1 if $G$ has a dominating set of size $\le k$, and exactly 2 otherwise. Any algorithm guaranteeing a radius strictly less than twice the optimum would output a radius below 2 exactly when the optimum is 1, which decides Dominating Set. So no $(2-\epsilon)$-approximation for metric p-center exists unless P = NP.

**Parameter preservation.** The reduction keeps $p=k$, so it also shows that p-median and p-center on general metrics are W[2]-hard when parameterized by $p$ (Dominating Set is W[2]-complete). Unless the parameterized hierarchy collapses, no algorithm runs in $f(p)\cdot n^{O(1)}$ time for these problems on general metrics.

**Verification on a small instance.** Take the cycle $C_6$ (vertices $0,\dots,5$, edges between consecutive vertices modulo 6). Its domination number is 2, for example $\{0,3\}$.

```python
from itertools import combinations

n = 6
adj = {i: {(i - 1) % n, (i + 1) % n} for i in range(n)}   # cycle C6

def d(u, v):
    if u == v:
        return 0
    return 1 if v in adj[u] else 2

def best(k):
    best_cost, best_rad = None, None
    for S in combinations(range(n), k):
        dists = [min(d(c, v) for c in S) for v in range(n)]
        cost, rad = sum(dists), max(dists)
        best_cost = cost if best_cost is None else min(best_cost, cost)
        best_rad = rad if best_rad is None else min(best_rad, rad)
    return best_cost, best_rad

for k in (1, 2):
    cost, rad = best(k)
    print(f"k={k}: p-median optimum = {cost} (threshold n-k = {n-k}) "
          f"-> dominating set exists: {cost == n - k}; p-center radius = {rad}")
```

**Output**

```text
k=1: p-median optimum = 8 (threshold n-k = 5) -> dominating set exists: False; p-center radius = 2
k=2: p-median optimum = 4 (threshold n-k = 4) -> dominating set exists: True; p-center radius = 1
```

With $k=1$, any single vertex dominates only itself and its two neighbors, leaving three vertices at distance 2 (cost $0+1+1+3\cdot2=8>5$). With $k=2$, the set $\{0,3\}$ achieves the lower bound $n-k=4$, and the p-center radius drops to 1, matching the claims.

**Reduction of Set Cover to UFLP.** Given a universe $U$, subsets $S_1,\dots,S_m\subseteq U$, and an integer $k$, create one facility per subset with fixed cost $f_i=1$, one customer per element, and assignment cost $c_{ij}=0$ if element $j\in S_i$ and $c_{ij}=k+1$ otherwise. A cover with $\le k$ sets gives a UFLP solution of cost $\le k$. Conversely, a solution of cost $\le k$ cannot use any cost-$(k+1)$ assignment, so every customer is served at cost 0 by an opened set containing it, and at most $k$ facilities are open. This shows UFLP with general costs is NP-hard and inherits the approximability of set cover, which is $\Theta(\log n)$.

### Worked Example 2: Single-Sourcing Capacity Feasibility and Pseudo-Polynomial Dynamic Programming

**Example**

Fix two open facilities, each with capacity $T/2$, where $T=\sum_j d_j$ is total demand. Deciding whether customers can be assigned *each to exactly one facility* without exceeding capacity is exactly the **Partition** problem: does a subset of the demands sum to $T/2$? Partition is weakly NP-hard.

Consider demands $(7,3,3,3)$ with two facilities of capacity 8 each. Total demand is $16$, which equals total capacity. The fractional (linear programming) relaxation is feasible: customer 1 can send 7 units to one facility and customers 2 to 4 can fill the remaining capacity by splitting. The integral problem is infeasible, because no subset sums to 8 ($7+3=10$, $3+3=6$, $3+3+3=9$, $7=7$). This shows how integrality creates infeasibility that the relaxation hides.

A bitset dynamic program decides subset-sum feasibility in $O(n\cdot T)$ time. This is polynomial in $T$ but exponential in the bit length of $T$, hence pseudo-polynomial.

```python
def can_split(demands):
    total = sum(demands)
    if total % 2:
        return False
    reach = 1                      # bit s is set if some subset sums to s
    for d in demands:
        reach |= reach \<\< d
    return bool((reach \>\> (total // 2)) & 1)

print(can_split([3, 1, 1, 2, 2, 1]))   # a subset summing to 5 exists: 3 + 2
print(can_split([7, 3, 3, 3]))         # no subset sums to 8
```

**Output**

```text
True
False
```

**Conclusion**

For small integer demands the dynamic program is effective, but if demands are encoded as large numbers (for example, in units of single pieces across millions of orders), the table grows with the value, not the bit length. With many facilities the same question generalizes to Bin Packing, which is strongly NP-hard, so no pseudo-polynomial algorithm is expected for that version.

### Worked Example 3: Combinatorial Explosion of Subset Selection

**Example**

The number of ways to choose $p$ facilities from $n$ candidates is $\binom{n}{p}$. The number of facility subsets of any size is $2^n$. The code below counts subsets and estimates enumeration time assuming an optimistic $10^9$ subset evaluations per second. Each evaluation actually costs $O(np)$ operations, so true runtimes are larger.

```python
import math

for n, p in [(20, 5), (50, 10), (100, 10), (100, 20)]:
    c = math.comb(n, p)
    secs = c / 1e9
    print(f"n={n:>3}, p={p:>2}: subsets={c:.3e}, time at 1e9 subsets/s={secs:.3e} s")
```

**Output**

```text
n= 20, p= 5: subsets=1.550e+04, time at 1e9 subsets/s=1.550e-05 s
n= 50, p=10: subsets=1.027e+10, time at 1e9 subsets/s=1.027e+01 s
n=100, p=10: subsets=1.731e+13, time at 1e9 subsets/s=1.731e+04 s
n=100, p=20: subsets=5.360e+20, time at 1e9 subsets/s=5.360e+11 s
```

Interpretation:

- $n=100$, $p=10$ needs about 4.8 hours of idealized enumeration, and with the $O(np)$ evaluation cost it is slower by a factor of roughly 1000.
- $n=100$, $p=20$ needs about $1.7\times10^{4}$ years of idealized enumeration.
- Real solvers avoid enumeration through bounding (branch-and-bound), cutting planes, and heuristics, which is why instances far beyond brute-force reach can still be solved [Inference: results depend on the instance structure and solver].

### Coping with NP-Hardness

NP-hardness classifies the worst case. It does not forbid useful algorithms. The standard toolbox is:

| Strategy | Idea | Typical location use |
| --- | --- | --- |
| Exact exponential-time search | Branch-and-bound, branch-and-cut, dynamic programming with pruning | Solve moderate instances to proven optimality |
| Exploit special structure | Trees, paths, small treewidth, small $p$, geometric structure | Polynomial algorithms where structure holds |
| Approximation algorithms | Polynomial time with a provable worst-case ratio | Guaranteed-quality solutions |
| Heuristics and metaheuristics | Greedy, interchange, local search, simulated annealing, genetic algorithms | Fast good solutions, warm starts |
| Relaxation and decomposition | LP relaxation, Lagrangian relaxation, Benders | Lower bounds and large-scale solving |
| Parameterized algorithms | Runtime $f(\text{parameter})\cdot n^{O(1)}$ | Tractable when a parameter is small |
| Randomized and sampling methods | Scenario sampling, random restarts | Stochastic variants |

#### Exact Methods and Their Limits

**Branch-and-bound** explores a tree of partial decisions and prunes nodes whose lower bound (often from a linear programming relaxation) cannot beat the best known solution (the incumbent). Its worst-case runtime is still exponential, but strong bounds can prune most of the tree. Bound quality depends on the formulation. Disaggregated linking constraints $x_{ij}\le y_i$ give tighter relaxations than aggregated ones, and formulation strength often matters more than hardware speed.

**Dynamic programming on structure.** On trees, p-median is solvable in polynomial time. On graphs of bounded treewidth, dynamic programming often yields algorithms whose exponent depends on the treewidth rather than $n$.

**Complexity of proving optimality.** Verifying that a given solution is optimal can itself be hard, since a certificate of optimality is a matching lower bound. In practice, solvers report an optimality gap (the relative difference between the best incumbent and the best proven bound) and may stop at a nonzero gap.

#### Approximation Algorithms

A **$\rho$-approximation algorithm** runs in polynomial time and, for every instance of a minimization problem, returns a solution with cost at most $\rho\cdot\text{OPT}$. Related classes:

- **PTAS (polynomial-time approximation scheme):** for every fixed $\epsilon>0$, a $(1+\epsilon)$-approximation in polynomial time (the exponent may depend on $1/\epsilon$).
- **FPTAS:** runtime polynomial in both the input size and $1/\epsilon$.
- **APX-hard:** no PTAS exists unless P = NP.

Inapproximability results are typically proved with **gap-introducing reductions**, as in the p-center example above, where the optimum is either 1 or 2.

| Problem | Best-known approximation or algorithm | Hardness of approximation |
| --- | --- | --- |
| Metric p-center | 2-approximation (Gonzalez; Hochbaum and Shmoys) | $(2-\epsilon)$ is NP-hard |
| Euclidean planar p-center | 2-approximation applies (Euclidean is metric) | Factor $\approx1.822$ is NP-hard (Feder and Greene) |
| Metric UFLP | Roughly 1.488 (Li, 2013); earlier 1.61 (greedy) and 3 (primal-dual) | About 1.463 unless P = NP |
| Metric p-median | Roughly 2.6 (Byrka et al.; later improvements may exist). Local search with $p$-swaps gives $3+2/p$ (Arya et al.) | About $1+2/e\approx1.736$ |
| Euclidean p-median, fixed dimension | PTAS (Arora, Raghavan, and Rao, 1998) | NP-hard to solve exactly |
| Non-metric UFLP, set cover | Greedy $\approx\ln n$ | $(1-\epsilon)\ln n$ is NP-hard |
| Maximal covering (max $k$-coverage) | Greedy $1-1/e\approx0.632$ (a maximization guarantee) | $1-1/e+\epsilon$ is NP-hard |

The ratios above were stated from published results at the time of writing. Best-known bounds are refined over time, so verify the current literature before citing them in a design or report.

**Pigeonhole argument for the 2-approximation of metric p-center (Gonzalez).** Start with an arbitrary center, then repeatedly add the point farthest from the current centers. Let $r$ be the distance of the $(p+1)$-th farthest point selected. The $p+1$ points picked are pairwise at distance $\ge r$. Any set of $p$ centers must place two of these points under the same center, so by the triangle inequality $\text{OPT}\ge r/2$. The greedy solution has radius $\le r$, giving a ratio of at most 2.

#### Heuristics for p-Median and UFLP

- **Greedy add:** open one facility at a time, choosing the one that reduces total cost the most.
- **Greedy drop:** open all, then close the facility whose removal costs least.
- **Interchange (swap) local search:** swap an open facility with a closed one if total cost falls, repeating until no swap helps (Teitz-Bart style).
- **Lagrangian and primal-dual methods:** produce lower bounds and repairable primal solutions.
- **Metaheuristics:** simulated annealing, tabu search, genetic algorithms, and variable neighborhood search.

Heuristics usually have no proven worst-case guarantee (swap local search for p-median is a notable exception, with the $3+2/p$ bound), but they often reach near-optimal solutions on practical data [Inference: instance-dependent]. They are also used to warm-start exact solvers.

#### Parameterized Complexity

Parameterized complexity measures runtime as a function of both input size and a parameter such as $p$, treewidth, or maximum degree.

- **FPT (fixed-parameter tractable):** runtime $f(\kappa)\cdot n^{O(1)}$.
- **W[1]-hard and W[2]-hard:** problems unlikely to be FPT (under standard assumptions).
- The p-median and p-center problems on general metrics are W[2]-hard when parameterized by $p$ (shown by the Dominating Set reduction above), so brute force over $\binom{n}{p}$ subsets cannot be fundamentally improved to $f(p)\cdot n^{O(1)}$ unless the parameterized hierarchy collapses.
- Planar Euclidean variants are easier in this sense: published results give $n^{O(\sqrt{p})}$ algorithms, and this is believed optimal under the Exponential Time Hypothesis.

#### Computational Role of the CoG in a Hard Problem

The CoG method solves a different, easy problem (a single facility, squared Euclidean distance). It is nonetheless useful in hard multi-facility pipelines:

- **Cluster centroids** (the Lloyd or k-means iteration for the continuous multi-facility squared-distance problem) give initial candidate sites. The multi-facility continuous problem is itself NP-hard in general, and Lloyd's iteration finds local optima only.
- **Warm starts** for mixed-integer models come from snapping centroids to feasible sites.
- **Lower-bound sanity checks:** the single-facility optimum is a reference point for solution quality.

### Worked Example 4: Gonzalez Farthest-First Heuristic Versus the Exact Optimum

**Example**

Eight-or-fewer demand points on a line suffice to illustrate the guarantee. Points are at positions $0,2,3,7,8,12$ and two centers ($k=2$) must be placed at demand points. The code runs Gonzalez's farthest-first algorithm from the first point and compares it with exhaustive search.

```python
import numpy as np
from itertools import combinations

pts = np.array([0, 2, 3, 7, 8, 12], dtype=float)
k = 2

def gonzalez(pts, k, first=0):
    centers = [first]
    dist = np.abs(pts - pts[first])
    while len(centers) < k:
        nxt = int(dist.argmax())                    # farthest point from current centers
        centers.append(nxt)
        dist = np.minimum(dist, np.abs(pts - pts[nxt]))
    return centers, float(dist.max())

def radius(idx):
    return float(np.abs(pts[:, None] - pts[list(idx)][None, :]).min(axis=1).max())

centers, r_greedy = gonzalez(pts, k)
r_opt = min(radius(S) for S in combinations(range(len(pts)), k))

print(f"Gonzalez: centers {pts[centers].tolist()}, radius {r_greedy}")
print(f"Exact optimum radius (centers at demand points): {r_opt}")
print(f"Ratio: {r_greedy / r_opt:.2f} (worst-case guarantee: 2)")
```

**Output**

```text
Gonzalez: centers [0.0, 12.0], radius 5.0
Exact optimum radius (centers at demand points): 4.0
Ratio: 1.25 (worst-case guarantee: 2)
```

Walkthrough: starting at position 0, the farthest point is 12, so the centers are $\{0,12\}$. The farthest remaining point from either center is 7 (distance 5 from 12), giving radius 5. The exact optimum is 4, achieved for example by $\{0,8\}$ (the point at 12 is 4 from 8, and the point at 3 is 3 from 0). The ratio 1.25 is well inside the worst-case factor of 2. The guarantee is a worst-case bound, and the greedy method is not optimal here.

### Decision Flow for Classifying a Location Model

```mermaid
flowchart TD
    A["New location model"] --> B{"Single facility?"}
    B -- "Yes" --> C{"Distance measure"}
    C -- "Squared Euclidean" --> C1["CoG closed form, linear time"]
    C -- "Rectilinear" --> C2["Weighted medians, linear time"]
    C -- "Euclidean" --> C3["Weber: convex, iterative or conic solver"]
    C -- "Worst case" --> C4["Minimum enclosing circle, linear time"]
    B -- "No" --> D{"Network is a tree or has small treewidth?"}
    D -- "Yes" --> E["Dynamic programming may give polynomial time"]
    D -- "No" --> F["Expect NP-hardness"]
    F --> G{"Instance size"}
    G -- "Small or moderate" --> H["Mixed-integer program with strong formulation"]
    G -- "Large" --> I["Heuristics plus relaxation bounds"]
    H --> J{"Optimality gap acceptable?"}
    I --> J
    J -- "No" --> K["Tighten formulation, decompose, or aggregate"]
    K --> H
    J -- "Yes" --> L["Report solution with gap and sensitivity"]
```

### Practical Guidance

- **Classify first.** Identify whether the model is a closed-form or convex single-facility problem, a polynomial network problem on special structure, or a general NP-hard selection problem. This determines whether to expect exactness.
- **Treat NP-hardness as a worst-case warning, not a verdict.** Structure in real data (clustered demand, sparse arcs, dominant fixed costs) often makes instances much easier than worst-case constructions [Inference: instance-dependent].
- **Control model size.** Variable and constraint counts grow like $|I|\cdot|J|$ in assignment formulations. Screening dominated candidates or restricting arcs by a distance radius cuts size substantially.
- **Strengthen formulations.** Tighter linear relaxations reduce branch-and-bound tree size. Disaggregated linking constraints and small valid big-M values are standard measures.
- **Use bounds to judge heuristics.** Report the gap between a heuristic solution and a relaxation bound, since a heuristic solution alone gives no quality guarantee.
- **Record solver settings.** Branching rules, presolve, cut settings, and default tolerances differ across solvers and versions, so node counts and runtimes vary. Record versions, seeds, and time limits for reproducibility.
- **Choose time limits deliberately.** A time-limited run returns the best incumbent and a bound, not necessarily a proven optimum. Always inspect the reported status and gap.
- **Use aggregation with care.** Clustering demand points reduces model size but introduces aggregation error. Validate against disaggregated data where feasible.
- **Check numbers for strong versus weak hardness.** When a pseudo-polynomial algorithm exists (small integer capacities), exploit it. For strongly NP-hard structures, scaling will not help.

### Common Pitfalls

- **Confusing "NP-hard" with "unsolvable."** NP-hardness describes worst-case growth. Many large NP-hard location instances are solved routinely.
- **Confusing "NP-hard" with "not in NP."** A problem can be both in NP and NP-hard (NP-complete). Optimization versions are NP-hard but are not decision problems, so they are not themselves "in NP."
- **Forgetting that the reduction direction matters.** To prove a *new* problem hard, reduce *from* a known hard problem *to* the new one, not the reverse.
- **Overlooking the encoding.** A pseudo-polynomial algorithm is not polynomial. Quoting $O(nT)$ as "polynomial" is wrong when $T$ is written in binary.
- **Assuming a metric when it is not.** Approximation guarantees (for example, the 2-approximation for p-center) require the triangle inequality. Asymmetric travel times from one-way streets or non-metric cost matrices can invalidate them.
- **Treating heuristics as guaranteed.** Local search and greedy results carry no worst-case ratio unless specifically proved, and a good result on one instance does not generalize.
- **Judging hardness by the formulation size alone.** A small model can be hard (symmetry, weak relaxation), and a large model can be easy (strong relaxation, near-integral structure) [Inference: instance-dependent].
- **Over-trusting stated approximation constants.** Best-known ratios change as research progresses, so cite the source and date.
- **Using brute-force enumeration for validation at scale.** Enumeration is only a correctness check for small instances, as the subset-count example shows.

**Key Points**

- P contains the polynomial-time solvable problems (CoG, rectilinear 1-median, planar 1-center, shortest paths, transportation, linear programming). NP-complete problems (decision versions of p-median, p-center, UFLP, set cover) are believed to have no polynomial algorithm if $P\neq NP$.
- NP-hardness is shown by a polynomial-time reduction from a known NP-hard problem. The Dominating Set reduction with distances in $\{0,1,2\}$ proves p-median and p-center NP-hard in the strong sense and gives a $(2-\epsilon)$ inapproximability bound for p-center.
- Weak NP-hardness (Partition-like capacity feasibility) admits pseudo-polynomial dynamic programming. Strong NP-hardness (UFLP, p-median, bin-packing-like assignment) does not, unless P = NP.
- The number of candidate subsets, $\binom{n}{p}$, rules out enumeration. Branch-and-bound with strong formulations, structure-exploiting dynamic programming, approximation algorithms, and heuristics are the standard responses.
- Known approximation guarantees include factor 2 for metric p-center, about 1.488 for metric UFLP, and $1-1/e$ for maximal covering, together with matching or near-matching hardness bounds (verify current figures).
- The CoG is an efficient, closed-form building block that supports, but does not replace, the optimization of hard multi-facility problems.

**Conclusion**

Computational complexity separates facility location problems into those with clean closed-form or polynomial solutions (a single facility under common distance measures, fixed-site flow problems, tree networks) and those that are NP-hard in general (choosing multiple sites, covering, capacitated single-sourcing, hub networks). Recognizing which side of the line a model falls on tells a planner what to expect from exact solvers, what guarantees approximation algorithms can offer, and how much weight to put on heuristic results. Hardness proofs by reduction, the weak versus strong distinction, and the inapproximability thresholds give a precise vocabulary for those expectations. In practice the discipline is to classify the problem, strengthen the formulation, bound the heuristic's quality, and report optimality gaps honestly.

**Related Topics**

- Linear programming duality and the polynomial-time solvability of LP
- Branch-and-bound, branch-and-cut, and formulation strengthening for location models
- Lagrangian relaxation, subgradient optimization, and Benders decomposition
- Primal-dual and LP-rounding approximation algorithms for UFLP and k-median
- Local search analysis for p-median (swap neighborhoods)
- Parameterized complexity and treewidth-based dynamic programming
- Exponential Time Hypothesis and fine-grained lower bounds
- Integrality gaps and hardness of approximation (PCP-based results)
- Metaheuristics for large-scale network design and location-routing
- Smoothed and average-case analysis of optimization algorithms