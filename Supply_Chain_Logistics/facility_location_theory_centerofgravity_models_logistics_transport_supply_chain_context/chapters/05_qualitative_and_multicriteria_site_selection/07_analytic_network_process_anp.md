## Analytic Network Process (ANP)

The Analytic Network Process (ANP) is a multi-criteria decision-making method developed by Thomas L. Saaty (1996, expanded in his 2001 monograph). It generalizes the Analytic Hierarchy Process (AHP), which derives priority weights from pairwise comparisons arranged in a one-directional hierarchy (goal → criteria → alternatives). ANP replaces the hierarchy with a network, so criteria, sub-criteria and alternatives can influence one another, including feedback loops. In logistics site selection, where transport access, labor, land cost, market proximity and risk are rarely independent, this lets the model capture those interactions.

### Why ANP Suits Facility and Site Selection

Hierarchical models assume that each level is independent of the level below it and that criteria within a level are independent of each other. Site-selection data often violates this:

- **Inner dependence:** Highway access raises land prices. Population density supports labor availability but also raises wages and congestion.
- **Outer dependence:** The value of an alternative depends on the criteria, but the importance of a criterion may in turn depend on the alternative's context. For example, labor cost matters more for a labor-intensive value-added warehouse than for an automated hub.
- **Feedback:** Alternatives can influence the criteria weights.
- **Qualitative and quantitative mix:** Pairwise judgments let tangible measures (distance, rent) and intangible ones (political stability, expansion flexibility) share a common ratio scale.

**Key Points**

- ANP is used to shortlist or rank candidate sites, regions or terminals. It does not locate a point in continuous space.
- It complements quantitative models. A center-of-gravity model (which finds the point minimizing demand-weighted transport cost, approximately $x^*=\frac{\sum_i V_i x_i}{\sum_i V_i}$ for volumes $V_i$ at coordinates $x_i$) or a p-median model (which selects $p$ facilities from candidate sites to minimize total weighted distance) can generate candidate zones. ANP then scores the feasible, real sites on factors those models do not capture.
- ANP is more modeling- and elicitation-intensive than AHP. The extra effort is justified only when dependencies are material.

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| Node (element) | A single factor: a criterion, sub-criterion, stakeholder or alternative |
| Cluster | A group of related nodes, such as "Infrastructure", "Cost" or "Alternatives" |
| Outer dependence | Influence of nodes in one cluster on nodes in a different cluster |
| Inner dependence | Influence among nodes in the same cluster |
| Feedback | A cycle in which cluster A influences B and B influences A |
| Control criterion (control hierarchy) | The viewpoint under which all pairwise comparisons are made, such as "attractiveness for a regional DC" |
| Supermatrix | A block matrix of all local priority vectors, whose limit gives global priorities |
| BOCR | Benefits, Opportunities, Costs, Risks: four merit networks combined for a final ranking |

**Network structure types**

- **Hierarchy:** Dependence runs strictly downward. This is the AHP special case.
- **Hierarchy with inner dependence:** Criteria influence each other, but alternatives do not feed back.
- **Network with feedback:** Cycles exist between clusters.
- **General network:** Any pattern of inner and outer dependence among clusters.

(svg_diagram) Network structure for a distribution-center (DC) site-selection model:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img" font-family="Arial, Helvetica, sans-serif">
<title>ANP Network for DC Site Selection (svg_diagram)</title>
<rect width="760" height="430" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">ANP Network for DC Site Selection (svg_diagram)</text>
<rect x="290" y="40" width="180" height="56" rx="10" fill="#E8EEF9" stroke="#3B5BA9" stroke-width="2" />
<text x="380" y="62" text-anchor="middle" font-size="12" fill="#1a1a1a">Goal cluster</text>
<text x="380" y="82" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">G: Select DC site</text>
<line x1="380" y1="96" x2="380" y2="138" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="392" y="122" font-size="12" fill="#1a1a1a">criteria weights w.r.t. goal</text>
<rect x="60" y="140" width="640" height="145" rx="12" fill="#FFF4E0" stroke="#B26B00" stroke-width="2" />
<text x="74" y="160" font-size="13" font-weight="bold" fill="#1a1a1a">Criteria cluster</text>
<rect x="100" y="175" width="140" height="44" rx="8" fill="#ffffff" stroke="#B26B00" stroke-width="1.5" />
<text x="170" y="202" text-anchor="middle" font-size="13" fill="#1a1a1a">TA: Transport access</text>
<rect x="310" y="175" width="140" height="44" rx="8" fill="#ffffff" stroke="#B26B00" stroke-width="1.5" />
<text x="380" y="202" text-anchor="middle" font-size="13" fill="#1a1a1a">LA: Labor availability</text>
<rect x="520" y="175" width="140" height="44" rx="8" fill="#ffffff" stroke="#B26B00" stroke-width="1.5" />
<text x="590" y="202" text-anchor="middle" font-size="13" fill="#1a1a1a">LC: Land and op. cost</text>
<path d="M 190 219 Q 280 248 360 219" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<path d="M 400 219 Q 490 248 570 219" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<path d="M 600 219 Q 380 300 160 219" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="380" y="276" text-anchor="middle" font-size="12" fill="#1a1a1a">inner dependence: criteria influence criteria</text>
<line x1="380" y1="285" x2="380" y2="328" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="392" y="312" font-size="12" fill="#1a1a1a">outer dependence: sites compared per criterion</text>
<line x1="690" y1="328" x2="690" y2="287" stroke="#444444" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="680" y="316" text-anchor="end" font-size="12" fill="#1a1a1a">feedback (optional)</text>
<rect x="60" y="330" width="640" height="90" rx="12" fill="#E6F4EA" stroke="#2E7D32" stroke-width="2" />
<text x="74" y="348" font-size="13" font-weight="bold" fill="#1a1a1a">Alternatives cluster</text>
<rect x="100" y="362" width="140" height="44" rx="8" fill="#ffffff" stroke="#2E7D32" stroke-width="1.5" />
<text x="170" y="389" text-anchor="middle" font-size="13" fill="#1a1a1a">S1: Port-side site</text>
<rect x="310" y="362" width="140" height="44" rx="8" fill="#ffffff" stroke="#2E7D32" stroke-width="1.5" />
<text x="380" y="389" text-anchor="middle" font-size="13" fill="#1a1a1a">S2: Urban-edge site</text>
<rect x="520" y="362" width="140" height="44" rx="8" fill="#ffffff" stroke="#2E7D32" stroke-width="1.5" />
<text x="590" y="389" text-anchor="middle" font-size="13" fill="#1a1a1a">S3: Inland site</text>
</svg>

### Mathematical Foundations

#### Pairwise Comparison and Priority Vectors

For a set of $n$ nodes compared with respect to a controlling node, the decision-maker builds a positive reciprocal matrix $A=[a_{ij}]$, where $a_{ij}>0$ and $a_{ji}=1/a_{ij}$. Here $a_{ij}$ states how strongly node $i$ dominates node $j$ under the controlling node. Saaty's fundamental scale is used:

| Intensity | Interpretation |
| --- | --- |
| 1 | Equal importance or preference |
| 3 | Moderate dominance |
| 5 | Strong dominance |
| 7 | Very strong dominance |
| 9 | Extreme dominance |
| 2, 4, 6, 8 | Intermediate values |
| Reciprocals | Inverse judgment, for example 1/3 when $j$ moderately dominates $i$ |

The local priority vector $\mathbf{w}$ is the principal right eigenvector of $A$, normalized to sum to 1:

$$A\mathbf{w}=\lambda_{\max}\mathbf{w},\qquad \sum_i w_i=1$$

**Consistency.** A perfectly consistent matrix has $a_{ij}a_{jk}=a_{ik}$ and $\lambda_{\max}=n$. Saaty measures departure from this with:

$$CI=\frac{\lambda_{\max}-n}{n-1},\qquad CR=\frac{CI}{RI(n)}$$

where $RI(n)$ is the average consistency index of random reciprocal matrices. Saaty's conventional acceptance rule is $CR\le 0.10$.

| $n$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $RI$ | 0 | 0 | 0.58 | 0.90 | 1.12 | 1.24 | 1.32 | 1.41 | 1.45 | 1.49 |

The $RI$ values are commonly cited Saaty values. Other simulation studies report slightly different values, so software outputs can differ in the third decimal.

#### The Unweighted Supermatrix

Suppose the network has $N$ clusters, and cluster $C_k$ has $n_k$ nodes. The supermatrix $W$ is partitioned into blocks:

$$W=\begin{bmatrix}W_{11}&W_{12}&\cdots&W_{1N}\\W_{21}&W_{22}&\cdots&W_{2N}\\\vdots&\vdots&\ddots&\vdots\\W_{N1}&W_{N2}&\cdots&W_{NN}\end{bmatrix}$$

Block $W_{ij}$ has size $n_i\times n_j$. Its column $q$ is the local priority vector (from pairwise comparisons) of the nodes in $C_i$ that influence node $q$ of $C_j$. If a node has no influencers in a cluster, that block column is zero.

#### The Weighted Supermatrix

Each column of $W$ is normalized within a block, so a column can sum to more than 1 when several clusters influence the same node. Clusters are therefore compared with respect to each controlling cluster, which yields cluster weights $a_{ij}$ with $\sum_i a_{ij}=1$. The weighted supermatrix scales each block:

$$\widetilde{W}_{ij}=a_{ij}\,W_{ij}$$

$\widetilde{W}$ is column-stochastic: every column sums to 1. It can be read as a Markov chain on the nodes, where a column gives the probability of "flowing" from the controlling node to its influencers.

#### The Limit Supermatrix

Influence propagates through direct and indirect paths. The limit supermatrix captures all of them:

$$W^{\infty}=\lim_{k\to\infty}\widetilde{W}^{\,k}$$

The behavior depends on the structure of $\widetilde W$ (standard Markov-chain theory):

| Case | Behavior |
| --- | --- |
| Irreducible and primitive | Powers converge, and every column of $W^\infty$ equals the same stationary vector |
| Reducible | Powers may converge to columns that differ by starting node |
| Cyclic (period $d>1$) | Powers oscillate, so the Cesàro average is used: $\lim_{M\to\infty}\frac1M\sum_{k=1}^{M}\widetilde W^{\,k}$ |

#### Absorbing Alternatives and the Closed Form

A common structure puts a goal node and criteria in a transient part $Q$ and the alternatives in an absorbing part (an identity block, meaning alternatives influence only themselves). Partition:

$$\widetilde W=\begin{bmatrix}Q&0\\R&I\end{bmatrix}\;\Longrightarrow\;W^\infty=\begin{bmatrix}0&0\\R(I-Q)^{-1}&I\end{bmatrix}$$

For a goal $G$, a criteria cluster $C$ with inner dependence $W_{CC}$, and an alternatives cluster $A$, with cluster weights $a_{CC}$ and $a_{AC}=1-a_{CC}$, the final alternative priorities are:

$$\mathbf{s}=a_{AC}\,W_{AC}\,(I-a_{CC}W_{CC})^{-1}\mathbf{w}_G$$

Expanding the matrix inverse as a Neumann series (valid because $a_{CC}<1$ and $W_{CC}$ is column-stochastic):

$$\mathbf{s}=\sum_{k=0}^{\infty}(1-a_{CC})\,a_{CC}^{\,k}\;W_{AC}\,W_{CC}^{\,k}\,\mathbf{w}_G$$

Each term uses the goal-level criteria weights $\mathbf{w}_G$ pushed $k$ steps through the criteria interdependence network $W_{CC}$. The cluster weight $a_{CC}$ acts as a geometric damping factor. When $a_{CC}=0$ the formula reduces to the AHP result $W_{AC}\mathbf{w}_G$.

#### Behavior of the Goal Node in Feedback Networks

If a goal node is a pure source (nothing flows back to it) and the remaining network is irreducible and primitive, the goal-level weights drop out of the limit. Every column then converges to the same stationary vector, which depends only on the internal comparisons. Practitioners handle this in one of three ways:

- Use a control hierarchy: criteria weights come from a top-level hierarchy, each control criterion has its own network, and the results are combined by weighted sum.
- Use absorbing alternatives, as in the closed form above.
- Use the single-step interdependence weighting $\mathbf{w}^{int}=W_{CC}\mathbf{w}_G$ without a full limit.

These variants produce slightly different numbers, so the choice should be documented as a modeling decision.

### Step-by-Step Procedure

```mermaid
flowchart TD
    A["1. Define problem and control criterion"] --> B["2. Build network: clusters, nodes, dependencies"]
    B --> C["3. Pairwise comparisons for each controlling node"]
    C --> D{"CR at most 0.10 for every matrix?"}
    D -->|No| R["Revisit judgements"]
    R --> C
    D -->|Yes| E["4. Assemble unweighted supermatrix"]
    E --> F["5. Compare clusters to obtain cluster weights"]
    F --> G["6. Build weighted column-stochastic supermatrix"]
    G --> H["7. Compute limit supermatrix"]
    H --> I["8. Synthesize priorities; combine BOCR if used"]
    I --> J["9. Sensitivity analysis"]
    J --> K["10. Decision and hand-off to quantitative location models"]
```

1. **Frame the problem.** State the decision (for example, "select a regional distribution center site") and the control criterion that defines the comparison viewpoint.
2. **Identify clusters and nodes.** Use literature, expert workshops and stakeholder interviews. Keep the node count manageable.
3. **Define the dependency structure.** Build a cluster-level dependency matrix (1 if cluster $j$ influences cluster $i$). Then refine it at node level.
4. **Perform pairwise comparisons.** For each controlling node, compare only the nodes that influence it, asking "which influences this node more, and how much more?"
5. **Check consistency.** Revise judgments for any matrix with $CR>0.10$. Do not mechanically alter values to reach the threshold.
6. **Build the supermatrix and cluster weights.** Compare clusters with respect to each controlling cluster.
7. **Compute the limit.** Iterate matrix powers, or use the closed form for absorbing structures.
8. **Synthesize.** Normalize the alternatives' limit priorities. If BOCR is used, combine the four merit results.
9. **Run sensitivity analysis.** Vary the goal-level weights, cluster weights and key judgments.
10. **Hand off.** Use the ranking directly, or feed scores into an optimization or cost model.

### Typical Network Design for Logistics Site Selection

| Cluster | Example nodes | Typical dependencies (influenced by) |
| --- | --- | --- |
| Transport infrastructure | Highway access, rail spur, port or airport proximity, congestion | Land cost, regulatory zoning |
| Market and demand | Distance to demand centers, customer density, service-level reach | Transport infrastructure |
| Labor | Availability, wage level, skills, turnover | Market and demand, transport (commuting) |
| Cost | Land and rent, construction, utilities, taxes | Transport infrastructure, labor, market |
| Risk and resilience | Flood, seismic, political, supply-chain disruption | Transport infrastructure, cost (insurance) |
| Regulatory and incentives | Free-trade or special economic zones, permits, customs | Market and demand |
| Strategic fit | Expansion room, co-location with suppliers, competitor proximity | Cost, transport |
| Alternatives | Candidate sites | All of the above |

**Practical rules**

- Add a dependency only when it is substantive. Dense networks multiply the number of comparisons.
- Word comparison questions in terms of influence ("which criterion influences land cost more?"), not importance.
- Use comparable units of analysis. Mixing a regional factor with a site-level factor in the same comparison causes distorted judgments.
- Where objective data exist (rent per square meter, drive-time minutes), ratios of measured values can be used directly as comparison entries, or the data can be rescaled to priorities, instead of eliciting verbal judgments.

### Worked Example: Three-Site DC Selection

**Example**

A logistics operator evaluates three candidate sites for a regional distribution center.

- S1: port-side
- S2: urban-edge
- S3: inland

The criteria are Transport Access (TA), Labor Availability (LA) and Land and Operating Cost (LC, expressed as affordability). The criteria depend on each other, which makes this a hierarchy with inner dependence.

#### Step 1: Goal-Level Criteria Weights

Comparison of criteria with respect to the goal (rows and columns in the order TA, LA, LC):

$$A_G=\begin{bmatrix}1&4&3\\1/4&1&1/2\\1/3&2&1\end{bmatrix}$$

Result: $\mathbf{w}_G=(0.6250,\,0.1365,\,0.2385)^T$, $\lambda_{\max}=3.0183$, $CR=0.0158$.

#### Step 2: Inner Dependence Among Criteria

For each criterion, the experts compare which criteria influence it (the criterion itself is included, so each node retains self-influence).

| Controlling criterion | Comparison matrix (TA, LA, LC) | Priorities | CR |
| --- | --- | --- | --- |
| TA | [[1, 5, 3], [1/5, 1, 1/2], [1/3, 2, 1]] | (0.6483, 0.1220, 0.2297) | 0.0032 |
| LA | [[1, 1/2, 3], [2, 1, 4], [1/3, 1/4, 1]] | (0.3196, 0.5584, 0.1220) | 0.0158 |
| LC | [[1, 3, 1/2], [1/3, 1, 1/4], [2, 4, 1]] | (0.3196, 0.1220, 0.5584) | 0.0158 |

The columns of these vectors form the inner-dependence block:

$$W_{CC}=\begin{bmatrix}0.6483&0.3196&0.3196\\0.1220&0.5584&0.1220\\0.2297&0.1220&0.5584\end{bmatrix}$$

#### Step 3: Sites Compared per Criterion (Outer Dependence)

| Criterion | Comparison matrix (S1, S2, S3) | Priorities | CR |
| --- | --- | --- | --- |
| TA | [[1, 3, 5], [1/3, 1, 2], [1/5, 1/2, 1]] | (0.6483, 0.2297, 0.1220) | 0.0032 |
| LA | [[1, 1/3, 1/2], [3, 1, 2], [2, 1/2, 1]] | (0.1634, 0.5396, 0.2970) | 0.0079 |
| LC | [[1, 1/3, 1/5], [3, 1, 1/2], [5, 2, 1]] | (0.1095, 0.3090, 0.5816) | 0.0032 |

$$W_{AC}=\begin{bmatrix}0.6483&0.1634&0.1095\\0.2297&0.5396&0.3090\\0.1220&0.2970&0.5816\end{bmatrix}$$

#### Step 4: Cluster Weights

For each criterion column, the experts judge that the alternatives cluster is twice as influential as the criteria cluster: $a_{AC}=2/3$, $a_{CC}=1/3$. The goal column is influenced only by the criteria cluster, and the alternatives are absorbing, so their column has entry 1 on the diagonal.

#### Step 5: Weighted Supermatrix

Node order: G, TA, LA, LC, S1, S2, S3. Columns sum to 1.

|  | G | TA | LA | LC | S1 | S2 | S3 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| G | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| TA | 0.6250 | 0.2161 | 0.1065 | 0.1065 | 0 | 0 | 0 |
| LA | 0.1365 | 0.0407 | 0.1861 | 0.0407 | 0 | 0 | 0 |
| LC | 0.2385 | 0.0766 | 0.0407 | 0.1861 | 0 | 0 | 0 |
| S1 | 0 | 0.4322 | 0.1089 | 0.0730 | 1 | 0 | 0 |
| S2 | 0 | 0.1531 | 0.3597 | 0.2060 | 0 | 1 | 0 |
| S3 | 0 | 0.0813 | 0.1980 | 0.3877 | 0 | 0 | 1 |

#### Step 6: Convergence to the Limit

The goal column of $\widetilde W^{k}$, restricted to the sites, evolves as follows. The criteria entries fall to zero because the mass is absorbed by the sites.

| Power $k$ | S1 | S2 | S3 |
| --- | --- | --- | --- |
| 2 | 0.3024 | 0.1939 | 0.1703 |
| 3 | 0.3918 | 0.2626 | 0.2345 |
| 5 | 0.4297 | 0.2939 | 0.2640 |
| 10 | 0.4344 | 0.2979 | 0.2677 |

The limit equals the closed form $a_{AC}W_{AC}(I-a_{CC}W_{CC})^{-1}\mathbf{w}_G$.

#### Step 7: Interpreting the Series Expansion

Neumann-series terms for the criteria weights:

| Term $k$ | Coefficient $(1-a_{CC})a_{CC}^{k}$ | $W_{CC}^{k}\mathbf{w}_G$ (TA, LA, LC) |
| --- | --- | --- |
| 0 | 0.6667 | (0.6250, 0.1365, 0.2385) |
| 1 | 0.2222 | (0.5251, 0.1816, 0.2934) |
| 2 | 0.0741 | (0.4922, 0.2012, 0.3065) |
| 3 | 0.0247 | (0.4814, 0.2098, 0.3088) |

Summing all terms gives the effective criteria weights, with TA $=0.5876$, LA $=0.1541$ and LC $=0.2583$. Dependence therefore transfers some weight from Transport Access to Land and Operating Cost, because Transport Access and Land and Operating Cost influence each other.

**Output**

| Method | S1 | S2 | S3 | Ranking |
| --- | --- | --- | --- | --- |
| Hierarchy only (AHP, no inner dependence) | 0.4536 | 0.2909 | 0.2555 | S1 > S2 > S3 |
| Single-step interdependence ($W_{AC}W_{CC}\mathbf{w}_G$) | 0.4022 | 0.3092 | 0.2886 | S1 > S2 > S3 |
| Full supermatrix limit | 0.4344 | 0.2979 | 0.2677 | S1 > S2 > S3 |

The ranking is the same under all three methods, but the margins differ. Ignoring interdependence overstates the lead of S1.

#### Step 8: Sensitivity Analysis

**Sensitivity to the cluster weight $a_{CC}$** (influence of criteria on each other):

| $a_{CC}$ | S1 | S2 | S3 |
| --- | --- | --- | --- |
| 0.0 (no dependence) | 0.4536 | 0.2909 | 0.2555 |
| 0.2 | 0.4426 | 0.2949 | 0.2625 |
| 1/3 (base case) | 0.4344 | 0.2979 | 0.2677 |
| 0.5 | 0.4230 | 0.3023 | 0.2748 |
| 0.7 | 0.4071 | 0.3086 | 0.2843 |
| 0.9 | 0.3884 | 0.3164 | 0.2952 |

**Sensitivity to the goal-level weight of Transport Access** (LA and LC rescaled proportionally; the base case is $0.6250$):

| Goal weight of TA | S1 | S2 | S3 |
| --- | --- | --- | --- |
| 0.20 | 0.2695 | 0.3510 | 0.3796 |
| 0.40 | 0.3471 | 0.3260 | 0.3269 |
| 0.625 (base case) | 0.4344 | 0.2979 | 0.2677 |
| 0.80 | 0.5023 | 0.2761 | 0.2216 |

The recommendation is robust to the interdependence strength but sensitive to the goal-level importance of Transport Access. The ranking changes below a TA weight of roughly 0.4, where S1 stops leading and S3 and S2 become competitive. This is the judgment the decision-makers should scrutinize most.

**Conclusion**

S1 (the port-side site) is preferred under every formulation tested. Its lead narrows once criteria interdependence is modeled, and the ranking flips if Transport Access is weighted far lower than the elicited value.

### Reference Implementation (Python)

The script reproduces the worked example. Floating-point results depend on the NumPy and LAPACK builds, and the last digit may differ between environments.

```python
import numpy as np

RI = {1: 0.0, 2: 0.0, 3: 0.58, 4: 0.90, 5: 1.12,
      6: 1.24, 7: 1.32, 8: 1.41, 9: 1.45, 10: 1.49}

def priority_vector(A):
    """Principal right eigenvector (sum-normalised), lambda_max, CI, CR."""
    A = np.asarray(A, dtype=float)
    n = A.shape[0]
    vals, vecs = np.linalg.eig(A)
    k = np.argmax(vals.real)
    lam = vals[k].real
    w = np.abs(vecs[:, k].real)
    w /= w.sum()
    ci = (lam - n) / (n - 1)
    cr = ci / RI[n] if RI[n] > 0 else 0.0
    return w, lam, ci, cr

def weight_supermatrix(W, cluster_of, a):
    """Scale block (i, j) of W by cluster weight a[i, j]."""
    cl = np.asarray(cluster_of)
    return W * a[np.ix_(cl, cl)]

def limit_matrix(Wt, tol=1e-12, max_iter=20000):
    """Powers of Wt; falls back to a Cesaro average if powers do not settle."""
    P = Wt.copy()
    for _ in range(max_iter):
        Q = P @ Wt
        if np.max(np.abs(Q - P)) < tol:
            return Q
        P = Q
    S, P = np.zeros_like(Wt), np.eye(len(Wt))
    for _ in range(20000):
        P = P @ Wt
        S += P
    return S / 20000

# ---- Judgements -------------------------------------------------------
G   = [[1, 4, 3], [1/4, 1, 1/2], [1/3, 2, 1]]            # criteria vs goal
dTA = [[1, 5, 3], [1/5, 1, 1/2], [1/3, 2, 1]]            # influence on TA
dLA = [[1, 1/2, 3], [2, 1, 4], [1/3, 1/4, 1]]            # influence on LA
dLC = [[1, 3, 1/2], [1/3, 1, 1/4], [2, 4, 1]]            # influence on LC
TA  = [[1, 3, 5], [1/3, 1, 2], [1/5, 1/2, 1]]            # sites vs TA
LA  = [[1, 1/3, 1/2], [3, 1, 2], [2, 1/2, 1]]            # sites vs LA
LC  = [[1, 1/3, 1/5], [3, 1, 1/2], [5, 2, 1]]            # sites vs LC

pv = {k: priority_vector(M) for k, M in
      dict(G=G, dTA=dTA, dLA=dLA, dLC=dLC, TA=TA, LA=LA, LC=LC).items()}
for k, (w, lam, ci, cr) in pv.items():
    print(f"{k:>3}: w={np.round(w,4)}  lmax={lam:.4f}  CR={cr:.4f}")

wG  = pv["G"][0]
WCC = np.column_stack([pv["dTA"][0], pv["dLA"][0], pv["dLC"][0]])
WAC = np.column_stack([pv["TA"][0],  pv["LA"][0],  pv["LC"][0]])

# ---- Unweighted supermatrix: order [G, TA, LA, LC, S1, S2, S3] --------
W = np.zeros((7, 7))
W[1:4, 0]   = wG
W[1:4, 1:4] = WCC
W[4:7, 1:4] = WAC
W[4:7, 4:7] = np.eye(3)            # alternatives are absorbing

cluster_of = [0, 1, 1, 1, 2, 2, 2]  # G=0, Criteria=1, Alternatives=2
a = np.zeros((3, 3))                # a[i, j]: weight of cluster i w.r.t. cluster j
a[1, 0] = 1.0
a[1, 1], a[2, 1] = 1/3, 2/3
a[2, 2] = 1.0

Wt = weight_supermatrix(W, cluster_of, a)
assert np.allclose(Wt.sum(axis=0), 1.0)
L = limit_matrix(Wt)
print("Site priorities (goal column):", np.round(L[4:7, 0], 4))

# Cross-check with the closed form R (I - Q)^-1
Q = a[1, 1] * WCC
print("Closed form:", np.round(a[2, 1] * WAC @ np.linalg.solve(np.eye(3) - Q, wG), 4))
```

**Output**

```plaintext
  G: w=[0.625  0.1365 0.2385]  lmax=3.0183  CR=0.0158
dTA: w=[0.6483 0.122  0.2297]  lmax=3.0037  CR=0.0032
dLA: w=[0.3196 0.5584 0.122 ]  lmax=3.0183  CR=0.0158
dLC: w=[0.3196 0.122  0.5584]  lmax=3.0183  CR=0.0158
 TA: w=[0.6483 0.2297 0.122 ]  lmax=3.0037  CR=0.0032
 LA: w=[0.1634 0.5396 0.297 ]  lmax=3.0092  CR=0.0079
 LC: w=[0.1095 0.309  0.5816]  lmax=3.0037  CR=0.0032
Site priorities (goal column): [0.4344 0.2979 0.2677]
Closed form: [0.4344 0.2979 0.2677]
```

### Merit Networks: BOCR

When a decision has distinct upsides and downsides, Saaty's formulation builds four separate networks (or control hierarchies) and combines them.

- **Benefits (B):** The advantages of a site, such as market reach and service speed.
- **Opportunities (O):** Possible future gains, such as expansion, incentives or new trade corridors.
- **Costs (C):** The known costs, such as rent, construction and handling.
- **Risks (R):** Potential future losses, such as floods, regulatory change or labor disputes.

Each alternative gets normalized scores $B_i, O_i, C_i, R_i$. The four merits are themselves rated with strategic criteria (for example, the decision environment) to obtain normalized merit weights $b, o, c, r$. Common synthesis formulas are:

| Formula | Expression |
| --- | --- |
| Additive with negatives | $P_i=b\,B_i+o\,O_i-c\,C_i-r\,R_i$ |
| Probabilistic additive | $P_i=b\,B_i+o\,O_i+c\,(1-C_i)+r\,(1-R_i)$ |
| Multiplicative | $P_i=\dfrac{B_i\,O_i}{C_i\,R_i}$ |

Rankings can differ between formulas, because additive and multiplicative aggregation treat low-cost and low-risk alternatives differently. The chosen formula and its rationale should be documented and its sensitivity tested.

### Group Decision-Making

- **Aggregating individual judgments (AIJ):** Combine each expert's judgment for the same pairwise cell with the weighted geometric mean, $a_{ij}^{G}=\prod_{k}(a_{ij}^{(k)})^{\alpha_k}$ where $\sum_k\alpha_k=1$. The geometric mean preserves the reciprocal property. This is the standard approach when the group acts as a single decision unit.
- **Aggregating individual priorities (AIP):** Compute each expert's final priorities separately and then aggregate them (geometric or arithmetic mean). This is used when experts are separate decision-makers.
- **Process:** Report the dispersion of judgments, and discuss large disagreements before averaging them away.

### ANP Compared with Related Methods

| Aspect | AHP | ANP | Weighted scoring (WSM) | TOPSIS |
| --- | --- | --- | --- | --- |
| Structure | Hierarchy | Network with feedback | Flat list | Flat list |
| Criteria interdependence | Not modeled | Modeled | Not modeled | Not modeled |
| Elicitation burden | Moderate | High | Low | Low (weights plus data) |
| Weight derivation | Pairwise comparison | Pairwise comparison plus supermatrix | Direct assignment | External |
| Handles qualitative factors | Yes | Yes | Via scoring | Via scoring |
| Output | Ranking and weights | Ranking and weights | Weighted sum | Closeness coefficient |

**Common hybrids in logistics research**

- **Fuzzy ANP:** Linguistic or triangular fuzzy judgments are used to represent uncertainty in expert inputs.
- **DEMATEL-ANP (DANP):** The Decision-Making Trial and Evaluation Laboratory (DEMATEL) method derives influence relations among criteria from direct-influence matrices. These relations replace or inform the supermatrix inner-dependence structure.
- **GIS-ANP:** ANP weights are applied to spatial raster layers (distance to highways, land use, hazard zones) for suitability mapping.
- **ANP plus optimization:** ANP site scores become objective coefficients or constraints in a mixed-integer location model, balancing qualitative suitability against cost.
- **ANP plus TOPSIS or VIKOR:** ANP supplies criteria weights, and a ranking method evaluates the alternatives on measured data.

The relative accuracy and decision quality of these hybrids depend on the application, and published comparative claims should be checked against the original study [Unverified].

### Limitations and Pitfalls

- **Judgment volume:** A column with $m$ influencing nodes needs $m(m-1)/2$ comparisons. Dense networks quickly become unmanageable, so prune dependencies that are not material.
- **Rank reversal:** As in AHP, adding or removing an alternative can change the ranking of the existing ones under some normalization schemes. Whether this is a flaw or a legitimate property is debated in the literature.
- **Model dependence of results:** Different dependency structures, cluster weights and BOCR formulas can produce different outcomes. Document these choices and test them.
- **Scale limits:** The 1–9 scale and the cognitive limit of comparing roughly 7±2 items per matrix argue for small comparison sets.
- **Zero or near-zero columns:** A node with no influencers makes the column normalization undefined. Handle it explicitly (for example, by treating the node as absorbing or restructuring the network).
- **Convergence:** Reducible or cyclic supermatrices may not converge under plain powering. Use the Cesàro average or the closed form.
- **Double counting:** Interdependent criteria that overlap semantically (for example, "road access" and "transport cost") can count the same factor twice. Define criteria so that they are conceptually distinct.
- **Software behavior:** Packages may differ in normalization conventions, treatment of cluster weights, and the handling of non-convergent limits. Verify against a small hand-computed case before relying on large models.

### Implementation Notes

- **Dedicated software:** SuperDecisions (free, from the Creative Decisions Foundation) implements ANP and BOCR with supermatrix calculation [Unverified: features may change between versions].
- **Custom code:** NumPy, R or MATLAB are sufficient: eigenvector extraction, block scaling and matrix powers are all that is needed, as the script above shows.
- **Data-driven judgments:** For measurable factors (rent, drive time), compute comparison ratios from data instead of eliciting them. This improves repeatability and consistency.
- **Documentation:** Record the network diagram, all comparison matrices with their $CR$ values, cluster weights, and the sensitivity results. These form the audit trail for the decision.

**Key Points**

- ANP extends AHP to networks with inner dependence, outer dependence and feedback by assembling local priorities into a supermatrix.
- The weighted supermatrix must be column-stochastic, and the limit supermatrix yields global priorities.
- For hierarchy-with-dependence structures and absorbing alternatives, the limit has the closed form $a_{AC}W_{AC}(I-a_{CC}W_{CC})^{-1}\mathbf{w}_G$, a geometric mixture of direct and indirect criteria influence.
- Check consistency for every comparison matrix, and run sensitivity analysis on goal-level weights and cluster weights.
- ANP is best used to rank feasible candidate sites on mixed qualitative and quantitative criteria, then handed off to quantitative location and network models.

**Related Topics**

- Analytic Hierarchy Process (AHP) and consistency theory
- DEMATEL and DANP for deriving influence structures
- Fuzzy ANP and uncertainty modeling in expert judgments
- GIS-based multi-criteria suitability mapping for logistics sites
- Group decision aggregation (AIJ, AIP) and Delphi-style elicitation
- BOCR merit networks and strategic criteria rating
- Sensitivity and robustness analysis for multi-criteria decisions
- Center-of-gravity and p-median models fed by ANP-screened candidate sites

**Next Steps**

- Build a dependency matrix for a real candidate-site problem, and test how many dependencies are material by comparing results with and without them.
- Implement the supermatrix workflow on a four-to-six-criteria model with feedback, and compare convergence behavior.
- Integrate ANP site scores into a mixed-integer facility-location model as a qualitative-suitability term.