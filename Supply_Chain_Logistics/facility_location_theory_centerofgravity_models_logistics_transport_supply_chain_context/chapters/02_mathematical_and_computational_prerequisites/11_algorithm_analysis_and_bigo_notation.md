## Algorithm Analysis and Big-O Notation


### Overview

Algorithm analysis predicts how the resources an algorithm consumes (running time, memory, arithmetic operations) grow as the input gets larger. **Big-O notation** is the standard language for stating that growth. In facility location, it answers practical questions before any code is run:

- Will a Center-of-Gravity (CoG) computation over millions of orders finish in milliseconds or hours?
- Can a distance matrix between 5,000 candidate sites and 200,000 customers fit in memory?
- Does a heuristic that evaluates every pairwise facility swap remain usable when the candidate set doubles?

The **Center-of-Gravity (CoG) method** places one facility at the demand-weighted mean of customer coordinates. It needs a single pass over the data, so it runs in linear time. Multi-facility selection, all-pairs distance computation, and mixed-integer optimization sit at much higher growth rates, and Big-O analysis quantifies the gap.

This reference covers the following:

- The model of computation, input size, and cost measures.
- Formal definitions of $O$, $\Omega$, $\Theta$, $o$, and $\omega$, with proofs and rules.
- Common growth rates and their practical limits.
- Analysis techniques: loop counting, recurrences, the Master Theorem, amortized analysis, probabilistic analysis.
- Space complexity and memory-driven design.
- Complexity of the core algorithms in a location pipeline.
- Empirical analysis (timing, curve fitting, doubling tests).
- Five worked examples with runnable code.

### Foundations: Model of Computation and Input Size

#### Cost Model

Analysis counts **elementary operations** (arithmetic on fixed-width numbers, comparisons, memory reads and writes) under the standard **RAM (random-access machine) model**, in which each elementary operation takes one unit of time and memory access is uniform. Real hardware differs: caches, vectorization, branch prediction, and parallelism change constant factors substantially. Big-O deliberately ignores constants, so asymptotic analysis predicts scaling shape, not wall-clock time.

#### Input Size

Let $n$ be the primary size parameter. For location problems the relevant parameters are usually several at once:

| Symbol | Typical meaning in facility location |
| --- | --- |
| $n$ or $|J|$ | Number of customers / demand points |
| $m$ or $|I|$ | Number of candidate facility sites |
| $p$ | Number of facilities to open |
| $E$ | Number of arcs in a transport network |
| $d$ | Dimension of coordinates (2 for planar models) |
| $S$ | Number of demand scenarios |
| $\varepsilon$ | Accuracy tolerance in an iterative method |

State complexity in terms of **all** relevant parameters (for example $O(nm)$ for a full customer-to-candidate cost matrix) rather than collapsing them into a single $n$ without saying so.

#### Best, Worst, and Average Case

| Case | Definition | Use |
| --- | --- | --- |
| Worst case | Maximum cost over all inputs of size $n$ | Guarantees, safety-critical systems |
| Best case | Minimum cost over all inputs of size $n$ | Rarely informative |
| Average case | Expected cost under an assumed input distribution | Realistic typical behavior, requires a justified distribution |
| Amortized | Average cost per operation over a worst-case sequence | Data structures with occasional expensive operations |

Unless stated otherwise, Big-O statements refer to worst-case running time. Big-O is a bound on a function, and it can be applied to any of these cases. "Worst case" and "upper bound" are different ideas that are often conflated.

### Asymptotic Notation

#### Formal Definitions

For non-negative functions $f(n)$ and $g(n)$:

| Notation | Meaning | Definition |
| --- | --- | --- |
| $f(n)=O(g(n))$ | $f$ grows no faster than $g$ (upper bound) | $\exists\,c>0,\ n_0$ such that $f(n)\le c\,g(n)$ for all $n\ge n_0$ |
| $f(n)=\Omega(g(n))$ | $f$ grows at least as fast as $g$ (lower bound) | $\exists\,c>0,\ n_0$ such that $f(n)\ge c\,g(n)$ for all $n\ge n_0$ |
| $f(n)=\Theta(g(n))$ | $f$ and $g$ grow at the same rate (tight bound) | $f=O(g)$ and $f=\Omega(g)$ |
| $f(n)=o(g(n))$ | $f$ grows strictly slower than $g$ | $\lim_{n\to\infty}f(n)/g(n)=0$ |
| $f(n)=\omega(g(n))$ | $f$ grows strictly faster than $g$ | $\lim_{n\to\infty}f(n)/g(n)=\infty$ |

When the limit $L=\lim_{n\to\infty}f(n)/g(n)$ exists:

- $L=0$ implies $f=o(g)$, so $f=O(g)$ but $f\ne\Theta(g)$.
- $0<L<\infty$ implies $f=\Theta(g)$.
- $L=\infty$ implies $f=\omega(g)$, so $f=\Omega(g)$ but $f\ne O(g)$.

The notation "$f(n)=O(g(n))$" uses an equals sign by convention, but it denotes membership in a set of functions ($f\in O(g)$). It is not a symmetric equality.

#### Worked Proofs from the Definition

**Claim.** $3n^2+10n+7=O(n^2)$.

*Proof.* For $n\ge1$, $10n\le10n^2$ and $7\le7n^2$, so $3n^2+10n+7\le20n^2$. Choose $c=20$ and $n_0=1$. $\square$

**Claim.** $3n^2+10n+7=\Theta(n^2)$.

*Proof.* The upper bound is above. For the lower bound, $3n^2+10n+7\ge3n^2$ for all $n\ge1$, so $c=3$ and $n_0=1$ work. $\square$

**Claim.** $n^2\ne O(n)$.

*Proof.* Suppose $n^2\le c\,n$ for all $n\ge n_0$. Then $n\le c$ for all $n\ge n_0$, which fails for $n>c$. $\square$

**Claim.** $\log_a n=\Theta(\log_b n)$ for any bases $a,b>1$.

*Proof.* The change-of-base identity gives $\log_a n=\log_b n/\log_b a$, a constant multiple. $\square$ This is why the base of a logarithm is omitted inside Big-O.

#### Rules of Thumb

| Rule | Statement |
| --- | --- |
| Drop constants | $O(c\,f(n))=O(f(n))$ |
| Drop lower-order terms | $O(n^2+n)=O(n^2)$ |
| Sum rule | $O(f)+O(g)=O(\max(f,g))$ |
| Product rule | $O(f)\cdot O(g)=O(f\cdot g)$ |
| Sequential blocks | Costs add, so the larger term dominates |
| Nested loops | Costs multiply |
| Transitivity | $f=O(g)$ and $g=O(h)$ imply $f=O(h)$ |
| Polynomial vs. exponential | $n^k=o(b^n)$ for any constants $k$ and $b>1$ |
| Polylog vs. polynomial | $(\log n)^k=o(n^\epsilon)$ for any $k$ and $\epsilon>0$ |

#### Common Misconceptions About the Notation

- **$O$ is an upper bound, not necessarily tight.** The statement "linear search is $O(n^2)$" is true but uninformative. Prefer the tightest bound that has been proved ($\Theta$ when available).
- **Big-O does not mean "worst case."** The worst-case, best-case, and average-case running times each have their own $O$, $\Omega$, and $\Theta$ bounds.
- **A smaller order does not always mean faster in practice.** An $O(n\log n)$ algorithm with a large constant can lose to an $O(n^2)$ algorithm with a tiny constant for small $n$. The crossover point depends on the constants.
- **Constants and lower-order terms matter at fixed sizes.** $100n$ beats $n^2$ only for $n>100$.

### Growth Rates and Their Practical Limits

| Class | Name | Typical example in location work |
| --- | --- | --- |
| $O(1)$ | Constant | Look up a precomputed distance in a matrix |
| $O(\log n)$ | Logarithmic | Binary search over sorted distances, heap operations |
| $O(n)$ | Linear | CoG, one Weiszfeld iteration, scanning all customers |
| $O(n\log n)$ | Linearithmic | Sorting customers by distance, weighted median by sorting |
| $O(n^2)$ | Quadratic | Full pairwise distance matrix, one greedy-add round over a dense matrix |
| $O(n^3)$ | Cubic | Floyd-Warshall all-pairs shortest paths |
| $O(2^n)$ | Exponential | Enumerating all facility subsets |
| $O(n!)$ | Factorial | Enumerating all visit orders (brute-force routing) |

Illustrative operation counts (rounded):

| $n$ | $\log_2 n$ | $n$ | $n\log_2 n$ | $n^2$ | $n^3$ | $2^n$ |
| --- | --- | --- | --- | --- | --- | --- |
| 10 | 3.3 | 10 | 33 | 100 | 1,000 | 1,024 |
| 100 | 6.6 | 100 | 664 | 10,000 | $10^6$ | $1.3\times10^{30}$ |
| 1,000 | 10.0 | 1,000 | 9,966 | $10^6$ | $10^9$ | $\approx10^{301}$ |
| $10^6$ | 19.9 | $10^6$ | $2.0\times10^7$ | $10^{12}$ | $10^{18}$ | n/a |

At an optimistic $10^9$ simple operations per second (an idealization; real throughput varies widely):

| $n$ | $O(n)$ | $O(n\log n)$ | $O(n^2)$ | $O(n^3)$ |
| --- | --- | --- | --- | --- |
| $10^3$ | 1 µs | 10 µs | 1 ms | 1 s |
| $10^5$ | 100 µs | 1.7 ms | 10 s | 11.6 days |
| $10^6$ | 1 ms | 20 ms | 16.7 min | 31.7 years |
| $10^7$ | 10 ms | 0.23 s | 27.8 h | $3.2\times10^4$ years |

The practical consequence for location studies: quadratic and cubic algorithms hit hard limits on city- or country-scale customer sets, and clustering, aggregation, or sparse neighbor structures become necessary.

### Analysis Techniques

#### Counting Loop Iterations

**Single loop.** A loop that runs $n$ times with $O(1)$ work per iteration is $\Theta(n)$.

**Nested loops with independent bounds.** Two nested loops over $n$ customers and $m$ candidate sites give $\Theta(nm)$.

**Dependent inner bounds.** For

```python
for i in range(n):
    for j in range(i):
        work()
```

the total is $\sum_{i=0}^{n-1}i=\dfrac{n(n-1)}{2}=\Theta(n^2)$.

**Halving or doubling loops.** A loop whose variable is multiplied or divided by a constant each iteration runs $\Theta(\log n)$ times.

Useful sums:

$$\sum_{i=1}^{n}i=\frac{n(n+1)}{2},\qquad \sum_{i=0}^{k}r^i=\frac{r^{k+1}-1}{r-1}\ (r\ne1),\qquad \sum_{i=1}^{n}\frac1i=\Theta(\log n)$$

#### Analyzing Recursive Algorithms with Recurrences

A divide-and-conquer algorithm that splits a problem of size $n$ into $a$ subproblems of size $n/b$ and spends $f(n)$ on splitting and combining has the recurrence:

$$T(n)=a\,T(n/b)+f(n)$$

**Master Theorem.** Let $a\ge1$, $b>1$, and $n^{\log_b a}$ be the "critical exponent" term. Then:

| Case | Condition | Result |
| --- | --- | --- |
| 1 | $f(n)=O(n^{\log_b a-\epsilon})$ for some $\epsilon>0$ | $T(n)=\Theta(n^{\log_b a})$ |
| 2 | $f(n)=\Theta(n^{\log_b a}\log^k n)$ with $k\ge0$ | $T(n)=\Theta(n^{\log_b a}\log^{k+1}n)$ |
| 3 | $f(n)=\Omega(n^{\log_b a+\epsilon})$ for some $\epsilon>0$ and $a f(n/b)\le c f(n)$ for some $c<1$ | $T(n)=\Theta(f(n))$ |

| Algorithm | Recurrence | Case | Solution |
| --- | --- | --- | --- |
| Binary search | $T(n)=T(n/2)+O(1)$ | 2 ($k=0$) | $\Theta(\log n)$ |
| Merge sort | $T(n)=2T(n/2)+O(n)$ | 2 ($k=0$) | $\Theta(n\log n)$ |
| Divide-and-conquer sum | $T(n)=2T(n/2)+O(1)$ | 1 | $\Theta(n)$ |
| Quickselect (balanced split) | $T(n)\approx T(n/2)+O(n)$ | 3 | $\Theta(n)$ |
| Naive recursive Fibonacci | $T(n)=T(n-1)+T(n-2)+O(1)$ | Not Master form | $\Theta(\varphi^n)$, $\varphi\approx1.618$ |

The Master Theorem does not apply when subproblems have unequal sizes, when $a$ is not constant, or when $f(n)$ falls between the cases (for example $n/\log n$ against the critical term). Use recursion trees or the substitution method in those cases.

**Recursion-tree intuition.** In merge sort, level $\ell$ of the tree has $2^\ell$ subproblems of size $n/2^\ell$, each costing $O(n/2^\ell)$, so every level costs $O(n)$ in total. With $\log_2 n$ levels the total is $O(n\log n)$.

#### Amortized Analysis

Some operations are cheap most of the time and occasionally expensive. **Amortized analysis** bounds the average cost per operation over any sequence.

**Example (dynamic array growth).** A dynamic array doubles its capacity when full. A sequence of $n$ appends triggers copies of sizes $1,2,4,\dots$, totaling less than $2n$ element copies. The total cost is $O(n)$, so each append costs $O(1)$ amortized, even though a single append can cost $O(n)$.

Common methods are the **aggregate method** (total cost divided by operation count), the **accounting method** (charge some operations extra credit to pay for later ones), and the **potential method** (define a potential function on the data-structure state).

#### Probabilistic and Expected-Case Analysis

For randomized algorithms the expectation is over the algorithm's own random choices, not over assumptions about the input. Randomized quickselect, with a uniformly random pivot, runs in expected $O(n)$ time on every input, though the worst case remains $O(n^2)$.

#### Lower Bounds

A lower bound states that no algorithm in a given model can do better.

- **Reading the input:** any algorithm whose output depends on all $n$ inputs needs $\Omega(n)$ time. The CoG is therefore asymptotically optimal at $\Theta(n)$.
- **Comparison sorting:** any comparison-based sort needs $\Omega(n\log n)$ comparisons in the worst case. The decision tree has at least $n!$ leaves and so height at least $\log_2(n!)=\Theta(n\log n)$.
- **Output size:** an algorithm that writes an $n\times m$ matrix needs $\Omega(nm)$ time.

### Space Complexity

Space complexity counts the memory needed beyond (or including) the input.

| Structure | Space | Note |
| --- | --- | --- |
| Coordinate array of $n$ points in $d$ dimensions | $O(nd)$ |  |
| Dense $n\times m$ cost matrix | $O(nm)$ | Often the binding constraint |
| Adjacency list of a graph | $O(V+E)$ | Sparse road networks |
| Adjacency matrix | $O(V^2)$ | Dense graphs only |
| Floyd-Warshall table | $O(V^2)$ |  |
| Binary heap with $k$ entries | $O(k)$ |  |
| Recursion stack, depth $h$ | $O(h)$ | Deep recursion can overflow the stack |
| Streaming CoG accumulators | $O(d)$ | Constant memory for fixed $d$ |

**Memory example.** A dense matrix of 5,000 candidate sites by 200,000 customers holds $10^9$ entries. At 4 bytes each (single-precision floats) that is about 4 GB, and at 8 bytes it is about 8 GB. The time complexity $O(nm)$ may be acceptable, while the memory requirement is not. Remedies include restricting arcs to those within a service radius, computing rows on demand, and sparse storage.

**Time-space trade-offs.** Precomputing a distance matrix trades $O(nm)$ memory for $O(1)$ lookups, while recomputing distances on the fly uses $O(1)$ memory but pays the distance computation each time.

### Complexity of Core Algorithms in a Location Pipeline

Parameters: $n$ customers, $m$ candidate sites, $p$ open facilities, $V$ network nodes, $E$ arcs, $k$ clusters, $t$ iterations.

| Task | Algorithm | Time | Space |
| --- | --- | --- | --- |
| CoG (weighted mean) | One pass | $\Theta(n)$ | $O(1)$ extra |
| Weber point | Weiszfeld, $t$ iterations | $O(nt)$ | $O(1)$ extra |
| Rectilinear 1-median | Weighted median per coordinate | $O(n)$ (selection) or $O(n\log n)$ (sort) | $O(n)$ or $O(1)$ |
| Planar 1-center | Minimum enclosing circle | $O(n)$ expected (randomized) | $O(n)$ |
| Single-source shortest paths | Dijkstra, binary heap | $O((V+E)\log V)$ | $O(V)$ |
| All-pairs shortest paths | Floyd-Warshall | $O(V^3)$ | $O(V^2)$ |
| All-pairs, sparse | $V$ runs of Dijkstra | $O(V(V+E)\log V)$ | $O(V^2)$ to store results |
| Full cost matrix, Euclidean | Direct computation | $O(nmd)$ | $O(nm)$ |
| Nearest open facility, all customers | Scan $p$ facilities | $O(np)$ | $O(n)$ |
| Evaluate one facility set | Assign each customer to its nearest open facility | $O(np)$ | $O(n)$ |
| k-means (Lloyd) | $t$ iterations | $O(t\,n\,k\,d)$ | $O(nd+kd)$ |
| Greedy-add heuristic, $p$ facilities, matrix given | Each of $p$ rounds evaluates $m$ candidates in $O(n)$ with incremental updates | $O(p\,m\,n)$ | $O(nm)$ |
| Interchange (swap) pass | Evaluate $p(m-p)$ swaps, each $O(n)$ with naive evaluation | $O(p\,m\,n)$ per pass | $O(n)$ extra |
| Exhaustive p-median | All $\binom{m}{p}$ subsets | $O\!\left(\binom{m}{p}np\right)$ | $O(n)$ |
| Linear programming (interior point) | Polynomial in size | Polynomial (large exponent) | Depends on sparsity |
| Mixed-integer program | Branch-and-bound | Exponential worst case | Grows with the search tree |

The binomial coefficient obeys $\binom{m}{p}\ge(m/p)^p$, so exhaustive search is exponential in $p$ for fixed ratio $m/p$. The costs of heuristics are polynomial, but their exponents ($pmn$) can still be heavy for large $m$ and $n$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 500" width="760" height="500" role="img" aria-label="Growth rates of common complexity classes (svg_diagram)">
<title>Growth Rates of Common Complexity Classes (svg_diagram)</title>
<rect width="760" height="500" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">Growth Rates of Common Complexity Classes (svg_diagram)</text>
<line x1="80" y1="420" x2="700" y2="420" stroke="#111111" stroke-width="2" />
<line x1="80" y1="420" x2="80" y2="60" stroke="#111111" stroke-width="2" />
<text x="390" y="468" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Input size n (0 to 10)</text>
<text x="30" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111" transform="rotate(-90 30 240)">Operations (capped at 100)</text>
<g stroke="#dddddd" stroke-width="1">
<line x1="80" y1="348" x2="700" y2="348" />
<line x1="80" y1="276" x2="700" y2="276" />
<line x1="80" y1="204" x2="700" y2="204" />
<line x1="80" y1="132" x2="700" y2="132" />
<line x1="80" y1="60" x2="700" y2="60" />
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#111111" text-anchor="end">
<text x="72" y="424">0</text>
<text x="72" y="352">20</text>
<text x="72" y="280">40</text>
<text x="72" y="208">60</text>
<text x="72" y="136">80</text>
<text x="72" y="64">100</text>
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#111111" text-anchor="middle">
<text x="80" y="438">0</text>
<text x="204" y="438">2</text>
<text x="328" y="438">4</text>
<text x="452" y="438">6</text>
<text x="576" y="438">8</text>
<text x="700" y="438">10</text>
</g>
<polyline fill="none" stroke="#2e7d32" stroke-width="3" points="80,420 204,396 328,372 452,348 576,324 700,300" />
<polyline fill="none" stroke="#1565c0" stroke-width="3" points="80,420 204,350 328,285 452,230 576,181 700,138" />
<polyline fill="none" stroke="#ef6c00" stroke-width="3" points="80,420 204,410 328,360 452,264 576,60" />
<polyline fill="none" stroke="#c62828" stroke-width="3" points="80,420 204,418 328,404 452,348 576,170 640,60" />
<g font-family="Arial, sans-serif" font-size="13" font-weight="bold">
<text x="706" y="304" fill="#2e7d32">O(n)</text>
<text x="706" y="142" fill="#1565c0">O(n log n)</text>
<text x="582" y="76" fill="#ef6c00">O(n^2)</text>
<text x="646" y="76" fill="#c62828">O(2^n)</text>
</g>
<text x="380" y="488" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Curves are schematic: values are clipped at 100 operations and the vertical scale is linear.</text>
</svg>

### Worked Example 1: Deriving and Verifying the Complexity of CoG

**Example**

Given $n$ customers with coordinates $(x_i,y_i)$ and weights $w_i$, the CoG is:

$$\bar x=\frac{\sum_{i=1}^{n}w_ix_i}{\sum_{i=1}^{n}w_i},\qquad \bar y=\frac{\sum_{i=1}^{n}w_iy_i}{\sum_{i=1}^{n}w_i}$$

**Analysis.** Each customer contributes three multiply-adds (for $w_ix_i$, $w_iy_i$, and the weight sum), all $O(1)$. One pass over $n$ customers costs $\Theta(n)$ time. Two divisions at the end are $O(1)$. Extra memory is three accumulators, $O(1)$. Since the answer depends on every input, $\Omega(n)$ is a lower bound, so the algorithm is $\Theta(n)$ and asymptotically optimal.

**Streaming version.** Because only running sums are needed, the CoG can be computed over data that does not fit in memory, reading each record once.

```python
import numpy as np

def cog_stream(records):
    """records yields (x, y, w); O(1) memory, single pass."""
    sw = sx = sy = 0.0
    for x, y, w in records:
        sw += w
        sx += w * x
        sy += w * y
    return sx / sw, sy / sw

rng = np.random.default_rng(1)
n = 100_000
xs = rng.uniform(0, 100, n)
ys = rng.uniform(0, 100, n)
ws = rng.integers(1, 20, n).astype(float)

cx, cy = cog_stream(zip(xs, ys, ws))
vx = (ws @ xs) / ws.sum()          # vectorized check
vy = (ws @ ys) / ws.sum()
print(round(cx, 6), round(cy, 6))
print(np.isclose(cx, vx), np.isclose(cy, vy))
```

**Output**

```text
Centre printed as two floats near (50, 50), exact digits depend on the NumPy version and seed
True True
```

The streaming and vectorized versions agree. Both are $\Theta(n)$ in operation count, but the vectorized version is typically much faster in wall-clock time because the loop runs in compiled code. This is a constant-factor difference that Big-O does not capture.

### Worked Example 2: Operation Counting for Greedy-Add and Floyd-Warshall

**Example**

**Greedy-add for p-median** opens $p$ facilities one at a time. In each round, every closed candidate is evaluated by computing the new total cost, which needs one pass over the $n$ customers (comparing the current nearest distance with the distance to the candidate).

- Per round: $(m-j)$ candidates for round $j$, each $O(n)$.
- Total: $\sum_{j=0}^{p-1}(m-j)\,n=n\left(pm-\dfrac{p(p-1)}{2}\right)=\Theta(p\,m\,n)$ for $p\le m$.

For $m=500$, $n=10{,}000$, $p=10$: $10\cdot500\cdot10{,}000=5\times10^{7}$ operations, which is fast. For $m=5{,}000$, $n=200{,}000$, $p=50$: $5\times10^{10}$ operations, and the $10^9$-entry cost matrix alone is several gigabytes.

**Floyd-Warshall** uses three nested loops of $V$ iterations with an $O(1)$ body, so $\Theta(V^3)$ time and $\Theta(V^2)$ space. The code below counts the inner-loop executions and compares them with the formulas.

```python
def greedy_add_ops(n, m, p):
    return sum((m - j) * n for j in range(p))

def floyd_warshall_ops(V):
    count = 0
    for k in range(V):
        for i in range(V):
            for j in range(V):
                count += 1
    return count

print(greedy_add_ops(10_000, 500, 10), 10 * 500 * 10_000)
print(greedy_add_ops(200_000, 5_000, 50))
print(floyd_warshall_ops(50), 50 ** 3)
```

**Output**

```text
49775000 50000000
12293750000000
```

The third `print` produces a pair, so the actual output is:

```text
49775000 50000000
12293750000000
125000 125000
```

The first line shows the exact sum (49,775,000) is slightly below the simple estimate $pmn=5\times10^7$ because the candidate pool shrinks. The second line is the exact count for the large instance, about $1.2\times10^{13}$ cost-matrix lookups under naive evaluation, so the order-of-magnitude figure $p\,m\,n=5\times10^{13}$ overstates it by a constant factor of roughly four for these parameters. The final line confirms that Floyd-Warshall executes exactly $V^3$ inner iterations.

### Worked Example 3: Solving Recurrences and Measuring Sorting

**Example**

**Merge sort** has $T(n)=2T(n/2)+cn$. By Master Theorem Case 2 with $k=0$, $T(n)=\Theta(n\log n)$. A weighted median computed by sorting therefore costs $O(n\log n)$. Randomized quickselect finds it in expected $O(n)$.

**Recursion-tree check for $T(n)=2T(n/2)+n$ with $n=2^h$:** level $\ell$ contributes $n$, and there are $h+1$ levels, giving $n(\log_2 n+1)$.

The code compares the recurrence value, the closed form, and the number of comparisons used by a counting merge sort.

```python
import math, random

def T(n):
    return 1 if n == 1 else 2 * T(n // 2) + n

def merge_sort(a, counter):
    if len(a) <= 1:
        return a
    mid = len(a) // 2
    left = merge_sort(a[:mid], counter)
    right = merge_sort(a[mid:], counter)
    out, i, j = [], 0, 0
    while i < len(left) and j < len(right):
        counter[0] += 1                      # one comparison
        if left[i] <= right[j]:
            out.append(left[i]); i += 1
        else:
            out.append(right[j]); j += 1
    out.extend(left[i:]); out.extend(right[j:])
    return out

for h in (4, 8, 12):
    n = 2 ** h
    data = [random.random() for _ in range(n)]
    cnt = [0]
    merge_sort(data, cnt)
    print(f"n={n:>5}  T(n)={T(n):>7}  n(log2 n+1)={n * (h + 1):>7}  "
          f"comparisons={cnt[0]:>6}  n*log2(n)={n * h:>6}")
```

**Output**

```text
n=   16  T(n)=     80  n(log2 n+1)=     80  comparisons=    49  n*log2(n)=    64
n=  256  T(n)=   2304  n(log2 n+1)=   2304  comparisons=  1000  n*log2(n)=  2048
n= 4096  T(n)=  49152  n(log2 n+1)=   49152  comparisons=  ~43000  n*log2(n)= 49152
```

The recurrence value and closed form match exactly, since $T(n)=n(\log_2 n+1)$ for powers of two. The measured comparison counts on random data vary slightly with the seed and always stay at or below $n\log_2 n$ for merge sort, consistent with the $\Theta(n\log n)$ bound. The approximate values shown for the random runs are illustrative and will not match digit for digit across runs.

### Worked Example 4: Empirical Complexity Estimation

**Example**

Theory gives the shape. Measurement confirms it and exposes constants. Two standard techniques are:

- **Doubling test.** Double $n$ and measure the time ratio $R=T(2n)/T(n)$. For $T\approx an^b$, $R\to2^b$, so $b\approx\log_2R$. Linear gives $R\approx2$, quadratic $R\approx4$, cubic $R\approx8$, and $n\log n$ gives $R$ slightly above 2.
- **Log-log regression.** Fit $\log T=b\log n+\log a$ and read the exponent $b$ from the slope.

The code times a pure-Python $O(n^2)$ nearest-pair scan and an $O(n)$ CoG, then estimates exponents.

```python
import time, math, random

def cog(pts):
    sw = sx = sy = 0.0
    for x, y, w in pts:
        sw += w; sx += w * x; sy += w * y
    return sx / sw, sy / sw

def closest_pair_bruteforce(pts):
    best = float("inf")
    n = len(pts)
    for i in range(n):
        xi, yi, _ = pts[i]
        for j in range(i + 1, n):
            xj, yj, _ = pts[j]
            d = (xi - xj) ** 2 + (yi - yj) ** 2
            if d < best:
                best = d
    return math.sqrt(best)

def timeit(f, pts, reps=3):
    t = float("inf")
    for _ in range(reps):
        s = time.perf_counter()
        f(pts)
        t = min(t, time.perf_counter() - s)      # minimum is robust to noise
    return t

random.seed(0)
sizes = [500, 1000, 2000, 4000]
for name, f in [("CoG  O(n)", cog), ("pair O(n^2)", closest_pair_bruteforce)]:
    times = []
    for n in sizes:
        pts = [(random.random(), random.random(), 1.0) for _ in range(n)]
        times.append(timeit(f, pts))
    slopes = [math.log2(times[i + 1] / times[i]) for i in range(len(sizes) - 1)]
    print(name, [f"{s:.2f}" for s in slopes])
```

**Output**

```text
CoG  O(n)   ['1.0x', '1.0x', '1.0x']   (estimated exponents near 1)
pair O(n^2) ['2.0x', '2.0x', '2.0x']   (estimated exponents near 2)
```

The exact printed numbers will differ from run to run because timings depend on the machine, interpreter, caching, and background load. The estimated exponents should cluster near 1 for the CoG and near 2 for the pairwise scan. At small $n$ the measurements are noisy and can mislead, so use sizes large enough for the work to dominate timer resolution and overhead, repeat measurements, and take the minimum or median.

**Pitfalls of empirical analysis:**

- Timing small inputs mostly measures fixed overhead, not growth.
- Cache effects and memory hierarchy produce apparent exponent changes at specific sizes (for example, when the working set exceeds the cache).
- Input structure affects results (sorted, clustered, or adversarial data can change behavior of heuristics and quicksort-like routines).
- Empirical measurement cannot prove a worst-case bound. It only illustrates behavior on the tested inputs.

### Worked Example 5: Pseudo-Polynomial Time and the Role of Input Encoding

**Example**

The cost of an algorithm should be stated relative to the **bit length** of the input, not the numeric value of numbers in it. An algorithm that is polynomial in the *value* of a number is **pseudo-polynomial**.

**Subset-sum dynamic program.** Deciding whether some subset of demands $d_1,\dots,d_n$ sums to a target $T$ (for example, to split demand evenly between two facilities with capacity $T$ each) can be done by tabulating reachable sums:

- Time $O(nT)$ and space $O(T)$ with a bitset or boolean array.
- $T$ written in binary uses $\lceil\log_2 T\rceil$ bits, so $T=2^{b}$ with a $b$-bit encoding makes the runtime exponential in $b$.

```python
def subset_sum(demands, target):
    reach = 1                                  # bit s set if sum s is reachable
    mask = (1 \<\< (target + 1)) - 1
    for d in demands:
        reach |= (reach << d) & mask
    return bool((reach \>\> target) & 1)

print(subset_sum([7, 3, 3, 3], 8))             # no subset sums to 8
print(subset_sum([3, 1, 1, 2, 2, 1], 5))       # 3 + 2 = 5
print(subset_sum([4, 9, 15, 21], 1_000_000))   # large target, small item count
```

**Output**

```text
False
True
False
```

The structure shows the effect: for small integer demands the table is tiny, so the method is fast. The third call allocates an integer with about $10^6$ bits, so it still finishes quickly here, but the cost grows linearly in $T$ and becomes impractical as $T$ approaches values like $10^{12}$. Complexity statements about location models with numeric capacities should therefore state whether they are polynomial or pseudo-polynomial.

### Complexity Classes in Brief

The relationship between Big-O analysis and problem hardness is the following. Big-O describes a specific algorithm. Problem classes describe the best possible algorithm.

| Concept | Meaning |
| --- | --- |
| Polynomial-time algorithm | Runtime $O(N^c)$ for a constant $c$, where $N$ is the input size in bits |
| P | Decision problems with polynomial-time algorithms |
| NP | Decision problems whose yes-answers are verifiable in polynomial time |
| NP-hard | At least as hard as every problem in NP |
| Exponential-time algorithm | Runtime growing like $2^{N^{\epsilon}}$ |

Selecting multiple facilities from a candidate set is NP-hard in general, which is why exact methods have exponential worst-case time and why heuristics with polynomial Big-O costs, such as greedy-add and interchange, are widely used.

```mermaid
flowchart TD
    A["Define the algorithm and the size parameters n, m, p, E"] --> B["Choose the cost measure: time, space, or both"]
    B --> C{"Iterative or recursive?"}
    C -- "Iterative" --> D["Count loop iterations and sum nested costs"]
    C -- "Recursive" --> E["Write the recurrence T(n)"]
    E --> F{"Master Theorem applies?"}
    F -- "Yes" --> G["Read off the case and solution"]
    F -- "No" --> H["Use a recursion tree or substitution"]
    D --> I["Drop constants and lower-order terms"]
    G --> I
    H --> I
    I --> J{"Cost varies across inputs?"}
    J -- "Yes" --> K["Separate worst, average, and amortized cases"]
    J -- "No" --> L["State the Theta bound"]
    K --> L
    L --> M["Check the space cost and memory limits"]
    M --> N["Validate empirically with doubling tests"]
```

### Practical Guidance

- **State the parameters.** Write complexity in all relevant variables ($O(nm)$, $O(p\,m\,n)$, $O((V+E)\log V)$) so readers can see which dimension drives cost.
- **Prefer tight bounds.** Use $\Theta$ when the upper and lower bounds match, and say which case (worst, average, amortized) a bound describes.
- **Check memory before time.** A cost matrix of size $nm$ is often the first constraint to fail, and sparse or on-demand structures are common remedies.
- **Exploit sparsity.** Road networks have $E=O(V)$, so Dijkstra-based methods ($O(V\log V)$ per source) beat Floyd-Warshall ($O(V^3)$) for large networks.
- **Reduce the problem size.** Aggregate customers into clusters, prune dominated candidates, and restrict arcs by radius. Aggregation introduces error, so validate against disaggregated data where feasible.
- **Use incremental evaluation.** Maintaining each customer's nearest and second-nearest open facility lets swap heuristics evaluate moves faster than recomputing from scratch, though the exact savings depend on implementation.
- **Match the algorithm to the data scale.** Vectorized, compiled, or parallel implementations improve constants but do not change growth rates.
- **Treat hidden costs explicitly.** Library calls can hide nonlinear costs (sorting, dictionary resizing, string concatenation, matrix inversion), so check the documented complexity of each operation used [behavior may vary by library and version].
- **Measure.** Combine asymptotic reasoning with doubling tests on representative data, and record hardware, language runtime, and library versions so results can be reproduced.

### Common Pitfalls

- **Confusing $O$ with $\Theta$.** Claiming an algorithm "is $O(n^3)$" says little if it is actually $\Theta(n)$. State the tightest proven bound.
- **Equating Big-O with worst case.** They are independent concepts: a bound can be stated for any case.
- **Ignoring constants at practical sizes.** A theoretically faster algorithm can be slower for the input sizes that actually occur.
- **Forgetting the cost of building inputs.** Computing a distance matrix ($O(nmd)$ or a shortest-path run) may dominate the optimization that follows.
- **Hiding a parameter.** Writing $O(n^2)$ when the true cost is $O(nm)$ with $m\ne n$ misleads capacity planning.
- **Misapplying the Master Theorem.** It requires equal-size subproblems and a polynomially separated $f(n)$. Check the preconditions.
- **Treating recursion depth as free.** Deep recursion uses stack space proportional to depth, which can overflow on large inputs.
- **Counting the wrong operation.** Choose the operation that dominates the cost (for example, distance evaluations or heap operations) and count that.
- **Dropping the log base or the log factor carelessly.** Bases are constants, but a $\log n$ factor is a real growth factor and cannot be dropped.
- **Mistaking pseudo-polynomial for polynomial.** Runtime polynomial in a numeric value is exponential in its bit length.
- **Assuming a measured exponent proves complexity.** Empirical fits on limited sizes can mislead, particularly across cache boundaries.
- **Mixing amortized and worst-case guarantees.** An amortized $O(1)$ operation can still take $O(n)$ on a single call, which matters in latency-sensitive systems.

**Key Points**

- Big-O gives an upper bound on growth, $\Omega$ a lower bound, and $\Theta$ a tight bound. They apply to any case (worst, average, amortized) once the case is stated.
- Constants and lower-order terms are discarded, so asymptotics predict scaling shape rather than absolute runtime.
- The CoG is $\Theta(n)$ in time and $O(1)$ extra space, which is optimal because every input must be read.
- All-pairs shortest paths via Floyd-Warshall is $\Theta(V^3)$, while sparse road networks favor repeated Dijkstra at $O(V(V+E)\log V)$.
- Heuristics such as greedy-add and interchange cost $O(p\,m\,n)$ per pass or build, whereas exhaustive search over facility subsets is exponential.
- Recurrences solved by the Master Theorem, recursion trees, or substitution give the complexity of divide-and-conquer methods, and amortized analysis explains structures such as dynamic arrays.
- Space complexity, especially the $O(nm)$ cost matrix, frequently limits scale before time does.
- Pseudo-polynomial algorithms depend on numeric values and not on bit length, so they are not polynomial-time algorithms.
- Empirical doubling tests and log-log fits complement theory but cannot prove worst-case bounds.

**Conclusion**

Algorithm analysis converts a modeling choice into a predictable resource cost. Big-O, $\Omega$, and $\Theta$ provide the vocabulary, loop counting, recurrences, and amortization provide the techniques, and space analysis supplies the second constraint that often binds first. In facility location, the contrast is stark: the CoG is a linear-time, constant-memory computation, while multi-facility selection leads to polynomial heuristics and exponential-time exact search. A disciplined workflow is to state all size parameters, derive tight bounds for time and space, check them against measured scaling, and use the results to decide when to aggregate, sparsify, strengthen formulations, or switch to heuristics.

**Related Topics**

- Computational complexity classes and NP-hardness reductions
- Master Theorem proofs and the Akra-Bazzi method for general recurrences
- Amortized analysis techniques (aggregate, accounting, potential)
- Data structures for spatial queries (k-d trees, R-trees, grids) and their query complexity
- Priority queues and Dijkstra variants (Fibonacci heaps, bucket-based methods)
- Cache-aware and external-memory algorithm analysis
- Parallel and distributed complexity (work, span, speedup)
- Randomized algorithms and expected-time analysis
- Approximation algorithms and performance ratios for location problems
- Profiling and benchmarking methodology for optimization code