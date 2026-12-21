## Distance Matrices at Scale


### Overview

A **distance matrix** (more generally an **origin-destination cost matrix**) is a table $D \in \mathbb{R}^{m \times n}$ whose entry $d_{ij}$ gives the distance, travel time, or generalized cost from origin $i$ to destination $j$. Discrete location models (p-median, covering, fixed-charge, and vehicle routing) consume this matrix directly.

Refresher on the **Center-of-Gravity (CoG) model**: the continuous single-facility Weber problem minimizes $\sum_i w_i\,d_i(x,y)$ over a point $(x,y)$ in the plane, where $w_i$ is the demand weight. It needs no matrix because $d_i$ is computed from coordinates. Once real road distances, travel times, or a discrete candidate set are introduced, the matrix becomes the dominant data structure and computational bottleneck.

**Key Points**

- Matrix size grows as $m \times n$, so doubling both dimensions quadruples storage, compute, and (for paid APIs) cost.
- The goal at scale is to compute only the entries a model needs, at the precision it needs, and to store them compactly.
- Scale is handled with five levers: **faster algorithms**, **fewer entries**, **smaller entries**, **parallelism**, and **caching**.

---

### Why Scale Becomes a Problem

#### Memory

For $m$ origins, $n$ destinations, and $b$ bytes per entry:

$$M = m \cdot n \cdot b \quad \text{bytes}$$

| Square matrix size $n$ | Entries | float64 (8 B) | float32 (4 B) | uint16 (2 B) |
| --- | --- | --- | --- | --- |
| 1,000 | $10^6$ | 8 MB | 4 MB | 2 MB |
| 10,000 | $10^8$ | 800 MB | 400 MB | 200 MB |
| 100,000 | $10^{10}$ | 80 GB | 40 GB | 20 GB |
| 1,000,000 | $10^{12}$ | 8 TB | 4 TB | 2 TB |

If both distance and time are stored, double these figures. If time-of-day variants are stored, multiply by the number of time slices $T_s$.

For a symmetric matrix, only the upper triangle is needed:

$$\text{entries} = \frac{n(n-1)}{2}$$

Real travel times are often asymmetric, so this saving applies mainly to distance on networks without one-way restrictions.

#### Computation

Running Dijkstra's algorithm from each origin on a graph with $V$ nodes and $E$ arcs costs:

$$O\big(m\,(E + V \log V)\big) \quad \text{(Fibonacci heap)} \qquad O\big(m\,E \log V\big) \quad \text{(binary heap)}$$

A national road network can have tens of millions of nodes, so a naive all-pairs computation is impractical. Floyd-Warshall at $O(V^3)$ is only usable for small, dense graphs, not road networks.

#### Monetary Cost (Commercial APIs)

Commercial matrix services typically bill per **element** (one origin-destination pair), so cost scales as:

$$C_{api} = m \cdot n \cdot p$$

where $p$ is the price per element. Prices, per-request element limits, rate limits, and terms (including restrictions on storing results) differ by provider and change over time, so verify current documentation before budgeting.

---

### Sources of Distance Values

| Source | Cost per pair | Accuracy | Storage needed |
| --- | --- | --- | --- |
| Euclidean / Haversine on the fly | $O(1)$ | Lower bound only | None |
| Circuity-adjusted $\kappa \cdot d_E$ | $O(1)$ | Approximate | None |
| Self-hosted routing engine (OSRM, Valhalla, GraphHopper) | Low after preprocessing | High (network based) | Graph plus index |
| Commercial matrix API | Billed per element | High, traffic aware | Result cache |
| Precomputed all-pairs | Lookup | Exact for the snapshot | Very large |

**Key Points**

- Coordinate-based measures need no stored matrix because they can be recomputed in constant time. The Haversine distance remains cheap enough to evaluate inside the solver loop.
- Network-based values must be computed once and reused.

---

### Algorithms for Large Matrices

#### Contraction Hierarchies (CH) and Bucket-Based Many-to-Many

**Contraction Hierarchies** preprocess the road graph by ordering nodes by importance and adding **shortcut arcs** so that any shortest path can be found by an *upward-only* search from both endpoints. The preprocessing is done once per graph and cost metric.

The **bucket-based many-to-many** method (Knopp et al.) computes an $|S| \times |T|$ matrix as follows:

1. For each target $t \in T$, run a backward upward search. Store $(t, d(v,t))$ in a bucket at every settled node $v$.
2. For each source $s \in S$, run a forward upward search. At each settled node $v$, scan its bucket and update the tentative value $d(s,t) = \min\big(d(s,t),\; d(s,v) + d(v,t)\big)$.

The upward search spaces on road networks are small (commonly hundreds to low thousands of nodes), so the cost is roughly $(|S| + |T|)$ small searches plus bucket scanning. For large matrices the run time approaches a small constant multiple of the output size $|S|\,|T|$.

#### Multi-Level Dijkstra (MLD) and Customizable Route Planning (CRP)

These partition the graph into cells and precompute boundary-to-boundary costs. They are slower to query than CH but allow **fast re-customization** when edge weights change (for example, traffic updates), which suits time-dependent or frequently updated speed profiles. OSRM supports both CH and MLD pipelines.

#### Hub Labeling

Each node stores a label of "hub" nodes with distances, and a query is a merge of two sorted labels. Query time is very low, but memory for labels is large. The method suits workloads with enormous query counts on a fixed network.

#### PHAST and GPU Variants

PHAST uses the CH structure to compute **one-to-all** shortest paths with cache-friendly linear sweeps. GPU variants (such as GPHAST) parallelize this. They suit cases where nearly all nodes are potential destinations.

#### Complexity Comparison

| Method | Preprocessing | Per-query or per-source cost | Memory | Best for |
| --- | --- | --- | --- | --- |
| Dijkstra per source | None | $O(E \log V)$ | Low | Small instances |
| CH + buckets | Moderate | Very low (small search spaces) | Moderate | Static many-to-many matrices |
| MLD / CRP | Moderate | Low | Moderate | Frequently changing weights |
| Hub labeling | High | Very low | High | Huge query volume, static network |
| PHAST / GPHAST | Moderate | Linear sweep | Moderate | One-to-all |
| Floyd-Warshall | None | $O(V^3)$ total | $O(V^2)$ | Tiny dense graphs |

---

### Reducing the Number of Entries

#### 1. Demand Aggregation

Replace many individual customers by cluster centroids (postal codes, census tracts, grid cells, or k-means clusters), shrinking $m$ substantially. Aggregation introduces **aggregation error**. Because network distance is a metric, moving customer $j$ to its cluster representative $c(j)$ changes the distance to any site $s$ by at most the customer-to-centroid distance:

$$\big|d(j,s) - d(c(j),s)\big| \le d(j, c(j))$$

so the absolute change in a weighted objective is bounded by:

$$\left|\Delta Z\right| \le \sum_j w_j \, d(j, c(j))$$

The classical location literature (for example Current and Schilling, 1987) distinguishes several sources of aggregation error and proposes correction methods. Choosing representatives that minimize within-cluster weighted distance (a p-median choice inside each cluster) usually reduces error compared to using geometric centroids.

#### 2. Candidate Site Reduction

Screen candidate sites with cheap measures first (zoning, land availability, Euclidean proximity to demand) before building network rows for them. A continuous CoG solution can seed a small neighborhood of candidate sites, so the full matrix is only computed for that neighborhood.

#### 3. Sparsification

Many models only need entries below a threshold $T_{max}$ (covering models) or only each customer's nearest $k$ sites (p-median with a restricted assignment set). Store a **sparse matrix** (CSR or edge list) containing:

$$\mathcal{E} = \{(i,j) : d_{ij} \le T_{max}\} \quad \text{or} \quad \{(i,j) : j \in \text{kNN}_k(i)\}$$

Entries outside $\mathcal{E}$ are treated as "not eligible" or as a large penalty.

#### 4. Lower-Bound Pruning (Exact)

Because road distance is never shorter than straight-line distance, $d_{road}(i,j) \ge d_E(i,j)$. Likewise, travel time satisfies $t_{ij} \ge d_E(i,j) / v_{max}$, where $v_{max}$ is the maximum permitted speed. This yields an **exact** pruning rule for finding the nearest $k$ sites by network cost:

1. Rank all sites by $d_E$ from customer $i$ and compute network cost for the first $K \ge k$ sites.
2. Let $U$ be the $k$-th smallest network cost found so far.
3. Any unevaluated site with $d_E > U$ cannot be among the true $k$ nearest, so stop. If sites with $d_E \le U$ remain, evaluate them and update $U$.

This avoids full rows while guaranteeing the same $k$-nearest result as the full matrix (for the same distance definition and a correct $d_E$).

#### 5. Hierarchical Refinement

Solve a coarse problem with aggregated demand and approximate costs, then recompute exact network costs only for the shortlisted sites and their assigned demand.

#### 6. Lazy Evaluation and Caching

Compute entries on demand and store them in a cache keyed by snapped coordinates (or node IDs) plus the cost profile. Adding one candidate site then only requires one new column, not a recomputed matrix.

---

### Reducing the Size of Entries

| Technique | Detail |
| --- | --- |
| Lower precision | float32 represents integer meters exactly up to about 16.7 million (24-bit mantissa), which covers most single-continent road distances in meters |
| Integer quantization | Store seconds or decimeters as `uint16` (max 65,535) or `uint32`; `uint16` seconds covers only about 18.2 hours, so long-haul cases need `uint32` or coarser units |
| Scaled units | Store minutes $\times 10$ in `uint16` for a range of 0 to 6,553.5 minutes at 0.1-minute resolution |
| Sentinel values | Reserve a code (for example the maximum integer) for "unreachable" instead of using floating-point infinity |
| Column-oriented compression | Parquet or Zarr with dictionary, delta, or general-purpose compression; effectiveness depends on data and codec |

**Key Points**

- Quantization error should be far smaller than the model's decision tolerance. A resolution of 1 second is unnecessary for a strategic network design problem.
- Document the unit and scale factor in the file metadata to prevent silent misinterpretation.

---

### Storage and Data Layout

- **Dense binary arrays** (NumPy `memmap`, HDF5, Zarr): fast block access; chunk shapes should match the access pattern (row blocks for per-customer assignment, column blocks for per-site evaluation).
- **Sparse formats** (CSR, CSC, COO): appropriate when density is low after thresholding or kNN.
- **Long-format columnar tables** (Parquet or database tables with columns `origin_id`, `dest_id`, `dist_m`, `time_s`, and optionally `time_slice`): flexible and joinable, but with higher per-row overhead than dense arrays.
- **Integer IDs** rather than strings for origins and destinations; keep a separate lookup table mapping IDs to coordinates and snapped network nodes.
- **Out-of-core processing** when $M$ exceeds RAM: process in tiles and stream results to disk instead of holding the full matrix.

---

### Parallelism and Tiling

Matrix entries are independent, so the problem is embarrassingly parallel across origin blocks. Partition the matrix into tiles of $b_r$ origins by $b_c$ destinations, subject to a per-request element limit $E_{max}$:

$$b_r \cdot b_c \le E_{max}$$

The number of requests is:

$$N_{req} = \left\lceil \frac{m}{b_r} \right\rceil \cdot \left\lceil \frac{n}{b_c} \right\rceil$$

**Practical rules**

- Make each tile **idempotent** and keyed by `(row_block, col_block)` so failed tiles can be retried without recomputing the rest.
- **Checkpoint** completed tiles to disk before proceeding.
- Respect provider rate limits with a token-bucket throttle and exponential backoff.
- For self-hosted engines, size worker count to available cores and keep the graph memory-mapped and shared across workers.
- Square-ish tiles usually maximize elements per request when limits are on the product, though engine-specific limits on sources or destinations may change the best shape.

---

### Time-Dependent Matrices

Travel time varies with departure time $\tau$. Storing a full matrix per time slice multiplies storage:

$$M_{td} = m \cdot n \cdot b \cdot T_s$$

Mitigation strategies:

- Compute only a small set of representative profiles (for example free-flow, morning peak, midday, evening peak).
- Store a **free-flow matrix** plus a per-corridor or per-zone **congestion multiplier** $\gamma_{z}(\tau)$ so that $t_{ij}(\tau) \approx \gamma(\tau)\, t_{ij}^{ff}$. [Inference: a single multiplier is a coarse approximation and can misrank routes whose congestion differs by direction or road class.]
- Use CRP/MLD-style engines that re-customize weights quickly when a new speed profile is loaded.

---

### Quality Control and Validation

Large matrices hide errors. Apply automated checks:

| Check | Rule | Typical cause of failure |
| --- | --- | --- |
| Diagonal | $d_{ii} = 0$ (or near zero after snapping) | ID mix-up |
| Lower bound | $d_{road}(i,j) \ge d_E(i,j)$ | Wrong units, swapped lat/lon |
| Circuity ratio | $\kappa_{ij} = d_{road}/d_E$ within plausible range (flag outliers) | Bad snapping, missing links |
| Unreachable pairs | Count `inf` or sentinel values | Disconnected components, ferries, access restrictions |
| Symmetry | Compare $d_{ij}$ with $d_{ji}$ | Legitimate one-way effects vs. bugs |
| Triangle inequality | Sample triples $(i,k,j)$ and test $d_{ij} \le d_{ik} + d_{kj}$ | Mixed profiles, rounding, stale cache |
| Row/column completeness | No unexpected empty tiles | Failed requests, silent timeouts |

**Snapping.** Customer coordinates rarely lie on the road graph. Each point is snapped to the nearest routable node or edge, and the **snap distance** should be stored and optionally added as an access leg. Snapping to a wrong road class (for example a pedestrian path or a motorway without access) produces large errors.

---

### Worked Example

**Problem.** A retailer wants to select distribution centers from 500 candidate sites to serve 20,000 customers. Use a hypothetical commercial price of $5 per 1,000 matrix elements ($0.005 per element) purely for illustration.

**Step 1: Naive full matrix.**

$$20{,}000 \times 500 = 10{,}000{,}000 \text{ elements}$$

Storage (float32, one metric): $10^7 \times 4 = 40$ MB, which is manageable. Cost at the hypothetical price:

$$10^7 \times 0.005 = \$50{,}000$$

The bottleneck is cost and request volume, not memory.

**Step 2: Aggregate demand to 2,000 clusters.**

$$2{,}000 \times 500 = 1{,}000{,}000 \text{ elements} \;\Rightarrow\; \$5{,}000$$

If the weighted mean customer-to-representative distance is 0.8 km and the mean customer-to-assigned-site distance is about 40 km, the aggregation error bound on the objective is approximately:

$$\frac{0.8}{40} = 2\%$$

This is an upper bound from the triangle inequality, not an expected error.

**Step 3: Lower-bound pruning to the nearest candidates.**

Keep, for each cluster, only candidates needed to certify the 25 nearest sites by network cost. Suppose evaluation of roughly 25 to 40 sites per cluster is needed on average. Taking 25 as a representative figure:

$$2{,}000 \times 25 = 50{,}000 \text{ elements} \;\Rightarrow\; \$250$$

**Step 4: Result summary.**

| Stage | Elements | Hypothetical API cost | float32 storage |
| --- | --- | --- | --- |
| Full customer-level matrix | 10,000,000 | $50,000 | 40 MB |
| After aggregation | 1,000,000 | $5,000 | 4 MB |
| After pruning | about 50,000 | about $250 | about 0.2 MB |

**Output.** A reduction of about 200x in matrix elements, with a bounded aggregation error and an exact nearest-$k$ guarantee from the pruning step.

**Conclusion.** For this instance, memory was never the constraint. Per-element cost and request volume were, and aggregation plus exact pruning removed most of both.

---

### Code Example: Candidate Screening and Tiling

```python
import numpy as np
from sklearn.neighbors import BallTree

EARTH_RADIUS_KM = 6371.0088

def haversine_knn(customer_latlon_deg, site_latlon_deg, k):
    """Return (distance_km, site_index) of the k nearest sites by great-circle distance."""
    tree = BallTree(np.radians(site_latlon_deg), metric="haversine")
    dist_rad, idx = tree.query(np.radians(customer_latlon_deg), k=k)
    return dist_rad * EARTH_RADIUS_KM, idx

def tiles(m, n, max_elements, max_rows=None, max_cols=None):
    """Yield (row_start, row_end, col_start, col_end) tiles under an element limit."""
    max_rows = max_rows or m
    max_cols = max_cols or n
    b_c = min(max_cols, n)
    b_r = min(max_rows, max(1, max_elements // b_c))
    for r in range(0, m, b_r):
        for c in range(0, n, b_c):
            yield r, min(r + b_r, m), c, min(c + b_c, n)

# Dense memory-mapped result store (uint32 seconds, sentinel for unreachable)
UNREACHABLE = np.iinfo(np.uint32).max
def open_store(path, m, n):
    return np.memmap(path, dtype=np.uint32, mode="w+", shape=(m, n))
```

Each tile returned by `tiles` is submitted to the routing engine, written into the memory-mapped array, and flushed, with a completed-tile log for restart.

**Self-hosted engine request pattern (OSRM table service, parameters may vary by version):**



```
GET /table/v1/driving/{lon,lat;lon,lat;...}?sources=0;1;2&destinations=3;4;5&annotations=duration,distance
```

Self-hosted servers enforce a configurable maximum table size, and the default may be small, so check the version's documentation and server options before tiling.

---

### Diagram: Pipeline for Building a Large Matrix

```mermaid
flowchart TD
    A[Raw demand points and candidate sites] --> B[Clean and snap coordinates to network]
    B --> C{Matrix too large for budget or memory?}
    C -->|No| G[Compute full matrix with routing engine]
    C -->|Yes| D[Aggregate demand to representatives]
    D --> E[Screen candidates with Euclidean or Haversine]
    E --> F[Exact kNN pruning using lower bound]
    F --> G
    G --> H[Tile requests and run in parallel]
    H --> I[Checkpoint tiles to disk]
    I --> J[Quantize and store dense or sparse]
    J --> K[Validate: lower bound, symmetry, unreachable pairs]
    K --> L{Checks pass?}
    L -->|No| B
    L -->|Yes| M[Feed matrix to location model]
```

---

### Diagram: Element Reduction Funnel

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" width="680" height="300" font-family="sans-serif">
<title>Element Reduction Funnel (svg_diagram)</title>
<text x="340" y="26" text-anchor="middle" font-size="16" font-weight="bold">Element Reduction Funnel (svg_diagram)</text>
<rect x="60" y="50" width="560" height="50" fill="#cfe2f3" stroke="#333" />
<text x="340" y="80" text-anchor="middle" font-size="13">Full matrix: 20,000 x 500 = 10,000,000 elements</text>
<rect x="190" y="115" width="300" height="50" fill="#9fc5e8" stroke="#333" />
<text x="340" y="145" text-anchor="middle" font-size="13">After aggregation: 2,000 x 500 = 1,000,000</text>
<rect x="270" y="180" width="140" height="50" fill="#6fa8dc" stroke="#333" />
<text x="340" y="210" text-anchor="middle" font-size="13">After pruning: about 50,000</text>
<text x="340" y="262" text-anchor="middle" font-size="13">Aggregation bounds error via the triangle inequality; pruning is exact for nearest-k.</text>
<text x="340" y="282" text-anchor="middle" font-size="12">Illustrative example sizes only.</text>
</svg>

---

### Decision Guide

| Situation | Recommended approach |
| --- | --- |
| Continuous CoG or strategic screening | Haversine or circuity-adjusted distance, no stored matrix |
| Up to a few thousand points each side, static network | Full matrix from a self-hosted engine, dense float32 |
| Tens of thousands of origins, few hundred sites | Aggregate demand, then compute sparse nearest-$k$ rows |
| Covering model with a time limit | Sparse matrix of pairs with $t_{ij} \le T_{max}$, using the $d_E / v_{max}$ lower bound to prune |
| Traffic-aware time in final selection | Few time profiles on shortlisted sites only |
| Many repeated scenario runs | Persist and cache matrix by snapped node ID and cost profile |

---

### Common Pitfalls

- Computing a full dense matrix before checking whether the model only uses a small fraction of its entries.
- Mixing coordinate order (latitude/longitude vs. longitude/latitude), which silently produces plausible but wrong values.
- Storing time in `uint16` seconds on long-haul problems and overflowing at about 18.2 hours.
- Treating an unreachable pair as zero or as a missing value that is later averaged.
- Reusing a cached matrix after the road network, speed profile, or vehicle profile has changed.
- Assuming a symmetric matrix when one-way streets or directional congestion are material.
- Ignoring snap distance, so remote customers appear closer to the network than they are.
- Violating provider terms on result storage or caching; confirm the license before persisting commercial API results.
- Aggregating demand without checking within-cluster spread, which can dominate the objective in sparse rural areas.

---

**Conclusion**

At scale, a distance matrix is a data engineering problem as much as a modeling one. Matrix size grows with the product of origins and destinations, so the practical approach is to avoid computing and storing unneeded entries: aggregate demand with a bounded error, prune candidates exactly using the straight-line lower bound, sparsify to the entries the model uses, and compute the rest with a preprocessed routing engine (such as Contraction Hierarchies) in idempotent parallel tiles. Compact numeric storage and automated validation keep the result affordable and trustworthy.

**Related Topics**

- Contraction Hierarchies, Customizable Route Planning, and hub labeling in depth
- Demand aggregation error and correction methods for p-median models
- Sparse covering matrices and coverage threshold design
- Snapping, map matching, and network connectivity diagnostics
- Time-dependent shortest paths and speed profile management
- Self-hosted routing engines: OSRM, Valhalla, and GraphHopper deployment
- Caching, versioning, and provenance of cost matrices
- Out-of-core and GPU methods for large shortest-path computation
- Heuristic location solvers that avoid full matrices (Lagrangian relaxation, vertex substitution)
- Circuity factor calibration and approximate distance models