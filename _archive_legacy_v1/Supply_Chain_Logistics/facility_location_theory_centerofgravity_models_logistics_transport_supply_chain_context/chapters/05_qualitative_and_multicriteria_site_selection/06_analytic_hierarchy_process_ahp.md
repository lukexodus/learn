## Analytic Hierarchy Process (AHP)

### Introduction and Scope

The **Analytic Hierarchy Process (AHP)**, developed by Thomas L. Saaty in the 1970s, is a multi-criteria decision method that derives numerical priorities from **pairwise comparisons**. The decision problem is arranged as a hierarchy: a goal at the top, criteria (and sub-criteria) in the middle, and candidate alternatives at the bottom. Decision makers compare elements two at a time with respect to a parent element, and the judgments are converted into **priority weights** (ratio-scale numbers that sum to 1). The weights are then combined down the hierarchy into an overall priority for each alternative.

AHP differs from direct-rating methods in three ways:

- **Pairwise judgments replace direct scoring.** Comparing two items is usually easier and more reliable than assigning an absolute score to one.
- **Weights and alternative scores come from the same mechanism.** Criteria weights and site-versus-site preferences are both derived from comparison matrices.
- **A built-in consistency measure** reveals contradictory judgments (for example, A is preferred to B, B to C, but C to A).

**Typical logistics applications:**

- Choosing among shortlisted distribution center, cross-dock, or fulfillment sites on mixed quantitative and qualitative criteria
- Deriving factor weights for a weighted scoring model or the subjective measure of a composite location model
- Selecting ports, hubs, 3PL partners, or transport modes where several stakeholders hold different priorities
- Ranking regions or countries at the macro-screening stage of a network design

### Context: Position Among Site-Selection Methods

Facility location analysis usually proceeds from a long list to a screened short list, then to detailed evaluation. AHP belongs to the detailed-evaluation stage and is **compensatory**: a weak result on one criterion can be offset by strength on another. Two neighboring methods are summarized here for contrast:

- **Factor rating (weighted scoring)** ranks sites by $S_i=\sum_j w_j s_{ij}$, where $w_j$ are normalized weights and $s_{ij}$ are direct scores. Weights and scores are usually assigned directly or by rank or point allocation.
- **Center-of-gravity (COG)** finds the coordinates minimizing volume-weighted transport distance, $x^*=\sum_k V_k x_k/\sum_k V_k$ and $y^*=\sum_k V_k y_k/\sum_k V_k$. It is a purely geometric, quantitative tool that often supplies the long list.

| Feature | Factor rating | AHP |
| --- | --- | --- |
| Weight elicitation | Direct assignment, ranking, swing | Pairwise comparison on a ratio scale |
| Alternative scores | Direct ratings or normalized data | Pairwise comparison, or normalized data, or rating intensities |
| Consistency check | None built in | Consistency ratio (CR) |
| Judgment workload | Low | Grows quadratically with the number of elements |
| Transparency | Very high | High, but the eigenvector step is less intuitive |
| Main weakness | Weights treated as abstract importance | Same issue, plus rank-reversal debates |

### Conceptual Foundations

#### Structure of Saaty's Approach

AHP rests on four axioms (Saaty):

1. **Reciprocal comparisons:** if element $i$ is $a_{ij}$ times as preferable as $j$, then $j$ is $1/a_{ij}$ times as preferable as $i$.
2. **Homogeneity:** compared elements should be of the same order of magnitude, so that the 1-to-9 scale is meaningful. This motivates grouping elements into clusters in the hierarchy.
3. **Hierarchical structure:** elements at one level depend only on the level above, not on those below or beside them.
4. **Completeness of the hierarchy:** all criteria and alternatives relevant to the decision are represented.

The method also assumes that judgments can be treated as ratio-scale measurements of relative dominance. Whether this holds for any particular set of judgments is a modeling assumption, not a fact.

#### The Fundamental Comparison Scale

Comparisons ask "how many times more important, preferred, or dominant is element $i$ than $j$, with respect to the parent?"

| Intensity | Verbal meaning | Interpretation |
| --- | --- | --- |
| 1 | Equal | Two elements contribute equally |
| 3 | Moderate | Judgment slightly favors one |
| 5 | Strong | Judgment strongly favors one |
| 7 | Very strong | One is dominant in practice |
| 9 | Extreme | Evidence favoring one is of the highest possible order |
| 2, 4, 6, 8 | Intermediate | Compromise between adjacent values |
| Reciprocals (1/2 to 1/9) | Inverse | Used when $j$ dominates $i$ |

**Key Points**

- The scale is bounded at 9. If one site is more than nine times better than another on a criterion, the scale compresses the difference. Where measured data exist, derive ratios from data instead (see below).
- Judgments should refer to a specific parent. "Which is more important?" is incomplete without "with respect to what?"
- A hierarchy of 7 or fewer elements per cluster is a common working rule, because comparison matrices larger than that become hard to judge consistently [Inference: this is a practice heuristic].

### Mathematical Formulation

#### Pairwise Comparison Matrix

For $n$ elements, the judgments form a positive reciprocal matrix $A=[a_{ij}]$:

$$a_{ii}=1,\qquad a_{ji}=\frac{1}{a_{ij}},\qquad a_{ij}>0$$

Only $n(n-1)/2$ judgments are needed, because the diagonal is 1 and the lower triangle follows by reciprocity.

| Elements $n$ | 3 | 4 | 5 | 6 | 7 | 9 |
| --- | --- | --- | --- | --- | --- | --- |
| Judgments $n(n-1)/2$ | 3 | 6 | 10 | 15 | 21 | 36 |

#### Perfect Consistency

If the true priorities are $w=(w_1,\dots,w_n)$ with $\sum_i w_i=1$, a perfectly consistent matrix has $a_{ij}=w_i/w_j$. It then satisfies transitivity of ratios:

$$a_{ij}\,a_{jk}=a_{ik}\quad\forall\, i,j,k$$

A consistent matrix has rank 1, and $Aw=nw$, so its principal eigenvalue is $\lambda_{\max}=n$.

#### Priority Vector (Eigenvector Method)

Real judgments are not perfectly consistent, so the priority vector is defined as the principal right eigenvector of $A$:

$$Aw=\lambda_{\max}w,\qquad \sum_i w_i=1$$

By the Perron-Frobenius theorem for positive matrices, $\lambda_{\max}$ is real and positive, $\lambda_{\max}\ge n$, and the associated eigenvector has strictly positive entries. Equality $\lambda_{\max}=n$ holds if and only if the matrix is consistent.

#### Practical Approximations

| Method | Formula | Notes |
| --- | --- | --- |
| Row geometric mean (logarithmic least squares) | $w_i=\dfrac{\left(\prod_{j}a_{ij}\right)^{1/n}}{\sum_{k}\left(\prod_{j}a_{kj}\right)^{1/n}}$ | Easy by hand or spreadsheet. Identical to the eigenvector for a consistent matrix, and for $n=3$ it can differ slightly otherwise |
| Column normalization and row average | Normalize each column to sum to 1, then average across each row | Quick hand calculation. Less accurate for inconsistent matrices |
| Power iteration | Repeat $w^{(t+1)}=Aw^{(t)}/\lVert Aw^{(t)}\rVert_1$ | Converges to the principal eigenvector |

Library implementations and the approximations differ by small amounts when $A$ is nearly consistent. The differences grow as inconsistency grows.

**Deriving ratios from data.** If an attribute has a measured value $x_i$ per site (benefit type), the comparison matrix can be built directly as $a_{ij}=x_i/x_j$. The matrix is then perfectly consistent and gives $w_i=x_i/\sum_k x_k$. For a cost-type attribute, use $a_{ij}=x_j/x_i$ so that a lower value earns a higher priority.

#### Consistency Measures

$$CI=\frac{\lambda_{\max}-n}{n-1},\qquad CR=\frac{CI}{RI}$$

where $\lambda_{\max}$ is estimated as the mean of $(Aw)_i/w_i$ across $i$, and $RI$ is the **random index**, the average $CI$ of randomly generated reciprocal matrices of the same size.

| $n$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $RI$ | 0 | 0 | 0.58 | 0.90 | 1.12 | 1.24 | 1.32 | 1.41 | 1.45 | 1.49 |

$RI$ values vary slightly by source and by simulation method.

Saaty's guidance treats a matrix as acceptably consistent when $CR\le0.05$ for $n=3$, $CR\le0.08$ for $n=4$, and $CR\le0.10$ for larger $n$. A common simplification applies 0.10 to all sizes. A $CR$ above the threshold does not mean the judgments are wrong, only that they merit review.

#### Locating the Most Inconsistent Judgment

Compute the **error matrix** $e_{ij}=a_{ij}\,w_j/w_i$. For a consistent matrix, every $e_{ij}=1$. The judgment with $e_{ij}$ farthest from 1 (in ratio terms) is the first candidate for revision. A suggested replacement value is $w_i/w_j$, rounded to the nearest scale value.

#### Synthesis Across the Hierarchy

Let $w_j$ be the weight of criterion $j$ and $p_{ij}$ the local priority of alternative $i$ with respect to $j$. The overall (global) priority is:

$$P_i=\sum_{j}w_j\,p_{ij},\qquad \sum_i P_i=1$$

For a hierarchy with sub-criteria, the weight of a sub-criterion is the product of the weights along its path from the goal:

$$w_{\text{sub}}=w_{\text{parent}}\times w_{\text{sub}\mid\text{parent}}$$

#### Distributive Versus Ideal Synthesis

| Mode | Local priorities | Property |
| --- | --- | --- |
| Distributive (default) | Normalized to sum to 1 within each criterion | Alternatives share a fixed total, so adding or removing a similar alternative can change other rankings |
| Ideal | Each local priority is divided by the largest local priority under that criterion; final scores are re-normalized | Preserves rank when a non-best duplicate is added or removed, but still can reverse rankings if the best alternative on a criterion changes |

### Hierarchy for a Logistics Site Decision

```mermaid
flowchart TD
    G["Goal: select regional distribution center site"]
    G --> C1["Cost"]
    G --> C2["Transport access"]
    G --> C3["Labor"]
    G --> C4["Risk exposure"]
    C1 --> SA["Site A"] & SB["Site B"] & SC["Site C"]
    C2 --> SA & SB & SC
    C3 --> SA & SB & SC
    C4 --> SA & SB & SC
```

**Design guidelines:**

- Criteria should be **non-overlapping** and **operationally defined**. Avoid scoring "freight cost" and "distance to market" as separate criteria when one drives the other, since this double counts.
- Place measurable, cost-type factors and judgment-type factors in separate clusters if comparisons across the two feel incommensurable.
- Use sub-criteria when a cluster would otherwise exceed about seven elements.
- Include only alternatives that have already passed hard feasibility screens.

### Process

```mermaid
flowchart TD
    A["Define goal, alternatives, and stakeholders"] --> B["Build hierarchy: criteria, sub-criteria, alternatives"]
    B --> C["Pairwise-compare criteria with respect to the goal"]
    C --> D["Compute criteria weights and consistency ratio"]
    D --> E{"CR acceptable?"}
    E -- No --> F["Locate inconsistent judgment and revisit it"]
    F --> C
    E -- Yes --> G["Pairwise-compare alternatives under each criterion, or derive ratios from data"]
    G --> H["Compute local priorities and consistency per matrix"]
    H --> I["Synthesize global priorities: P_i = sum of w_j * p_ij"]
    I --> J["Sensitivity analysis on criteria weights and key judgments"]
    J --> K{"Ranking stable?"}
    K -- No --> L["Refine judgments, gather evidence, or revisit structure"]
    L --> C
    K -- Yes --> M["Recommend site and document rationale"]
```

### Worked Example

Three shortlisted sites (A, B, C) are compared for a regional distribution center on four criteria: **Cost** (C), **Transport access** (T), **Labor** (L), and **Risk exposure** (R). The sites have already passed zoning, utility, and area screens. The example involves 6 criteria judgments and 12 site judgments (3 per criterion), so 18 judgments in total.

#### Step 1: Criteria Comparison Matrix

Order: Cost, Transport, Labor, Risk. Entry $a_{ij}$ states how many times more important the row criterion is than the column criterion for the goal of selecting the site.

$$A=\begin{bmatrix}
1 & 2 & 3 & 5\\
1/2 & 1 & 2 & 3\\
1/3 & 1/2 & 1 & 2\\
1/5 & 1/3 & 1/2 & 1
\end{bmatrix}$$

**Row geometric means:**

| Criterion | Product of row | Geometric mean | Weight $w_j$ |
| --- | --- | --- | --- |
| Cost | $1\cdot2\cdot3\cdot5=30$ | $30^{1/4}=2.3403$ | 0.4832 |
| Transport | $0.5\cdot1\cdot2\cdot3=3$ | $3^{1/4}=1.3161$ | 0.2717 |
| Labor | $\tfrac13\cdot\tfrac12\cdot1\cdot2=\tfrac13$ | $(1/3)^{1/4}=0.7598$ | 0.1569 |
| Risk | $\tfrac15\cdot\tfrac13\cdot\tfrac12\cdot1=\tfrac1{30}$ | $(1/30)^{1/4}=0.4273$ | 0.0882 |
| **Sum** |  | 4.8435 | 1.0000 |

**Consistency check:** computing $(Aw)_i/w_i$ gives approximately 4.012, 4.018, 4.017, and 4.011, so $\lambda_{\max}\approx4.015$.

$$CI=\frac{4.015-4}{3}\approx0.005,\qquad CR=\frac{0.005}{0.90}\approx0.005$$

This is well below the 0.08 guideline for $n=4$, so the judgments are acceptably consistent.

**Error matrix diagnostics** ($e_{ij}=a_{ij}w_j/w_i$):

| Pair | $e_{ij}$ |
| --- | --- |
| Cost vs Transport | 1.125 |
| Cost vs Labor | 0.974 |
| Cost vs Risk | 0.913 |
| Transport vs Labor | 1.155 |
| Transport vs Risk | 0.974 |
| Labor vs Risk | 1.125 |

The largest deviation is Transport vs Labor ($e=1.155$). The implied ratio is $w_T/w_L=0.2717/0.1569\approx1.73$, versus the stated 2. Because $CR$ is already low, no revision is required, but this is the first judgment to revisit if consistency were a concern.

#### Step 2: Site Comparison Matrices

Entry $a_{ij}$ states how strongly the row site is preferred to the column site on the criterion. Order within each matrix is A, B, C.

**Cost** (lower cost is preferred; Site C is cheapest):

$$A_{\text{cost}}=\begin{bmatrix}1&1/3&1/5\\3&1&1/2\\5&2&1\end{bmatrix}$$

**Transport access:**

$$A_{\text{trans}}=\begin{bmatrix}1&2&4\\1/2&1&2\\1/4&1/2&1\end{bmatrix}$$

**Labor:**

$$A_{\text{labor}}=\begin{bmatrix}1&1/2&3\\2&1&4\\1/3&1/4&1\end{bmatrix}$$

**Risk exposure** (a higher preference means lower exposure):

$$A_{\text{risk}}=\begin{bmatrix}1&3&1/2\\1/3&1&1/4\\2&4&1\end{bmatrix}$$

**Output** (local priorities by row geometric mean; rounded values may differ from 1 in the last digit):

| Criterion | Site A | Site B | Site C | $\lambda_{\max}$ | $CR$ |
| --- | --- | --- | --- | --- | --- |
| Cost | 0.1095 | 0.3090 | 0.5816 | 3.004 | 0.003 |
| Transport access | 0.5714 | 0.2857 | 0.1429 | 3.000 | 0.000 |
| Labor | 0.3196 | 0.5584 | 0.1220 | 3.018 | 0.016 |
| Risk exposure | 0.3196 | 0.1220 | 0.5584 | 3.018 | 0.016 |

The transport matrix is perfectly consistent ($2\times2=4$). All four matrices are well below the 0.05 guideline for $n=3$.

#### Step 3: Synthesis

$$P_A=0.4832(0.1095)+0.2717(0.5714)+0.1569(0.3196)+0.0882(0.3196)\approx0.2865$$

**Output** (weight × local priority contributions):

| Criterion | Weight | Site A | Site B | Site C |
| --- | --- | --- | --- | --- |
| Cost | 0.4832 | 0.0529 | 0.1493 | 0.2810 |
| Transport access | 0.2717 | 0.1553 | 0.0776 | 0.0388 |
| Labor | 0.1569 | 0.0501 | 0.0876 | 0.0191 |
| Risk exposure | 0.0882 | 0.0282 | 0.0108 | 0.0493 |
| **Global priority $P_i$** | 1.0000 | **0.2865** | **0.3253** | **0.3882** |

**Ranking:** Site C (0.3882) > Site B (0.3253) > Site A (0.2865).

Site C wins largely because cost carries almost half of the weight and C is strongly preferred on cost. Site A is the clear transport leader, but transport has a smaller weight.

#### Step 4: Ideal-Mode Cross-Check

Dividing each local priority by the best local priority in its criterion, then re-normalizing, gives:

| Synthesis mode | Site A | Site B | Site C |
| --- | --- | --- | --- |
| Distributive | 0.2865 | 0.3253 | 0.3882 |
| Ideal | 0.2882 | 0.3259 | 0.3860 |

Both modes give the same ranking with similar magnitudes, which supports the result.

#### Step 5: Sensitivity to the Cost Weight

Set the cost weight to $t$ and rescale the other three weights proportionally so that they still sum to 1: $w_j(t)=w_j\,\dfrac{1-t}{1-w_{\text{cost}}}$. Overall priorities become linear in $t$:

$$P_A(t)=0.4520-0.3425\,t,\qquad P_B(t)=0.3405-0.0316\,t,\qquad P_C(t)=0.2074+0.3741\,t$$

**Output**

| Cost weight $t$ | Site A | Site B | Site C | Ranking |
| --- | --- | --- | --- | --- |
| 0.10 | 0.4177 | 0.3374 | 0.2449 | A > B > C |
| 0.20 | 0.3835 | 0.3342 | 0.2823 | A > B > C |
| 0.30 | 0.3492 | 0.3311 | 0.3197 | A > B > C |
| 0.35 | 0.3321 | 0.3295 | 0.3384 | C > A > B |
| 0.40 | 0.3150 | 0.3279 | 0.3571 | C > B > A |
| 0.4832 (base) | 0.2865 | 0.3253 | 0.3882 | C > B > A |
| 0.60 | 0.2465 | 0.3216 | 0.4319 | C > B > A |

**Switch points** (values of $t$ at which two sites tie):

- C overtakes A at $t\approx0.341$, and this is the point at which the top-ranked site changes.
- C overtakes B at $t\approx0.328$.
- B overtakes A at $t\approx0.358$.

Site B is never first at any $t$: it beats C only when $t<0.328$, and beats A only when $t>0.358$, so those ranges do not overlap.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 440" width="100%" role="img" aria-label="Line chart of overall AHP priority for Sites A, B and C as a function of the cost criterion weight, showing Site C overtaking Site A at a cost weight of about 0.341">
<text x="360" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Overall Priority Versus Cost Weight (svg_diagram)</text>
<g stroke="#888888" stroke-width="1" opacity="0.35">
<line x1="90" y1="60" x2="90" y2="330" />
<line x1="230" y1="60" x2="230" y2="330" />
<line x1="370" y1="60" x2="370" y2="330" />
<line x1="510" y1="60" x2="510" y2="330" />
<line x1="650" y1="60" x2="650" y2="330" />
<line x1="90" y1="60" x2="650" y2="60" />
<line x1="90" y1="114" x2="650" y2="114" />
<line x1="90" y1="168" x2="650" y2="168" />
<line x1="90" y1="222" x2="650" y2="222" />
<line x1="90" y1="276" x2="650" y2="276" />
<line x1="90" y1="330" x2="650" y2="330" />
</g>
<line x1="90" y1="330" x2="650" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="90" y1="60" x2="90" y2="330" stroke="currentColor" stroke-width="1.5" />
<g font-family="sans-serif" font-size="12" fill="currentColor" text-anchor="middle">
<text x="90" y="348">0</text>
<text x="230" y="348">0.25</text>
<text x="370" y="348">0.50</text>
<text x="510" y="348">0.75</text>
<text x="650" y="348">1.00</text>
</g>
<g font-family="sans-serif" font-size="12" fill="currentColor" text-anchor="end">
<text x="80" y="334">0.1</text>
<text x="80" y="280">0.2</text>
<text x="80" y="226">0.3</text>
<text x="80" y="172">0.4</text>
<text x="80" y="118">0.5</text>
<text x="80" y="64">0.6</text>
</g>
<text x="370" y="372" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Weight on the cost criterion t (other weights rescaled proportionally)</text>
<text transform="translate(26,195) rotate(-90)" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Overall priority</text>
<line x1="360.6" y1="60" x2="360.6" y2="330" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<text x="366" y="74" font-family="sans-serif" font-size="12" fill="currentColor">Base case t = 0.483</text>
<line x1="90" y1="139.9" x2="650" y2="324.9" stroke="#E15759" stroke-width="2.5" />
<line x1="90" y1="200.1" x2="650" y2="217.2" stroke="#4E79A7" stroke-width="2.5" />
<line x1="90" y1="272" x2="650" y2="70" stroke="#59A14F" stroke-width="2.5" />
<g stroke="currentColor" stroke-width="1.2">
<circle cx="360.6" cy="229.3" r="5" fill="#E15759" />
<circle cx="360.6" cy="208.3" r="5" fill="#4E79A7" />
<circle cx="360.6" cy="174.4" r="5" fill="#59A14F" />
</g>
<circle cx="281.1" cy="203" r="7" fill="none" stroke="currentColor" stroke-width="2" />
<text x="281" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Top rank switches</text>
<text x="281" y="166" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">A to C at t = 0.341</text>
<line x1="281" y1="170" x2="281" y2="194" stroke="currentColor" stroke-width="1" />
<g font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">
<text x="658" y="328">Site A</text>
<text x="658" y="221">Site B</text>
<text x="658" y="74">Site C</text>
</g>
<g font-family="sans-serif" font-size="12" fill="currentColor">
<rect x="150" y="394" width="12" height="12" fill="#E15759" /><text x="168" y="404">Site A</text>
<rect x="270" y="394" width="12" height="12" fill="#4E79A7" /><text x="288" y="404">Site B</text>
<rect x="390" y="394" width="12" height="12" fill="#59A14F" /><text x="408" y="404">Site C</text>
<text x="150" y="428">Circles on the dashed line mark priorities at the base case weight</text>
</g>
</svg>

**Conclusion:** Site C is the recommended choice under the stated judgments, with Site B second. The result is moderately robust. The base cost weight (0.483) exceeds the switch point (0.341) by about 0.14. If stakeholders believe cost deserves less than about 34% of the decision weight, Site A becomes the top site, because its transport advantage then dominates. Site B is never the top choice, so the real trade-off is between C (cost advantage) and A (transport advantage).

### Group Decisions and Judgment Aggregation

When several evaluators compare the same elements, two aggregation approaches are used:

- **Aggregation of individual judgments (AIJ):** combine each judgment $a_{ij}^{(r)}$ across $r=1,\dots,m$ evaluators using the **geometric mean**, which preserves the reciprocal property. This approach treats the group as a single decision maker.
- **Aggregation of individual priorities (AIP):** compute each evaluator's weights separately and then average them (geometric or arithmetic). This approach preserves individual perspectives and is more suitable when evaluators represent distinct stakeholders.

$$a_{ij}^{G}=\left(\prod_{r=1}^{m}a_{ij}^{(r)}\right)^{1/m}$$

**Example**

Three evaluators judge Cost versus Transport as 2, 3, and 4:

$$a^{G}_{CT}=(2\cdot3\cdot4)^{1/3}=24^{1/3}\approx2.884$$

The arithmetic mean is 3.000. If the same evaluators had judged Transport versus Cost as 1/2, 1/3, and 1/4, the geometric mean would be $1/2.884$, so reciprocity holds. The arithmetic mean of the reciprocals (0.361) would not equal $1/3.000$ (0.333), which is why the geometric mean is preferred for AIJ.

**Practical guidance:**

- Collect judgments independently first, to limit dominance by senior participants and anchoring.
- Report the dispersion of individual judgments. A wide spread signals disagreement that the average hides.
- Use the Delphi method or structured workshops when judgments diverge, and revisit the evidence rather than averaging away the disagreement.

### Absolute Measurement (Ratings Mode)

When there are too many alternatives for pairwise comparison (for example, dozens of candidate parcels), AHP supports an **absolute measurement** mode. For each criterion, define intensity categories (such as Excellent, Good, Fair, Poor), derive their priorities once by pairwise comparison, and then rate each alternative by assigning a category. An alternative's overall score is $\sum_j w_j r_{ij}$, where $r_{ij}$ is the priority of the category assigned.

**Illustrative intensity priorities for highway access** (ideal-normalized; the values are examples, not standards):

| Category | Definition | Priority |
| --- | --- | --- |
| Excellent | At most 2 km to a limited-access interchange | 1.00 |
| Good | 2 to 5 km | 0.60 |
| Fair | 5 to 10 km | 0.30 |
| Poor | More than 10 km | 0.10 |

Ratings mode avoids the quadratic growth of pairwise comparisons and keeps scores independent of which alternatives are present, so adding a site does not change the others' scores.

### Integration With Cost and Other Models

| Pattern | How it works | Comment |
| --- | --- | --- |
| Cost inside the hierarchy | Cost is one criterion, with ratios derived from data (as in the worked example) | Simple, but the exchange rate between cost and other criteria is hidden in the criteria weights |
| Benefit/cost ratio | AHP is used for non-cost criteria to obtain benefit priorities $B_i$, and the ratio $B_i/C_i$ is computed with normalized costs $C_i$ | Makes the cost trade-off explicit |
| Cost-versus-score frontier | Keep AHP benefit priority and total cost separate, remove dominated sites, and judge the remaining trade-off | Avoids choosing a cost weight |
| AHP as subjective measure | AHP priorities from qualitative factors serve as the subjective component of a composite model (a blend of a critical-factor gate, an inverse-cost objective measure, and a subjective measure) | Adds a consistency check to the subjective side |
| Weight source for scoring | AHP derives weights, and a factor rating model scores sites directly | Keeps scoring simple while improving weight elicitation |
| Screening then AHP | Hard gates remove infeasible sites before comparison | Prevents AHP from ranking infeasible sites highly |

### Limitations, Pitfalls, and Mitigations

**Methodological limitations**

- **Weights as importance, not trade-offs.** Asking "how much more important is cost than labor?" does not specify the range of variation. If all sites cost almost the same, a high cost weight has little practical effect. Phrase comparisons in terms of the realistic swing between the best and worst alternatives, or cross-check with swing weighting.
- **Rank reversal.** Adding or removing an alternative, even a duplicate, can change the order of the others in distributive mode. This behavior has been documented in the literature (Belton and Gear, 1983) and remains debated. Ideal mode and ratings mode reduce but do not eliminate the issue in general.
- **Scale bounds.** The 1-to-9 scale limits the representable ratio. Strong differences can be compressed.
- **Consistency is not correctness.** A low $CR$ means judgments agree with each other, not that they are accurate or well-informed.
- **Hierarchical independence.** The standard model assumes criteria do not depend on each other or on alternatives. The **Analytic Network Process (ANP)** generalizes AHP to feedback and dependence, at the cost of much greater elicitation effort.
- **Compensation.** A very weak result on one criterion can be offset by strengths elsewhere. Apply knockout gates for must-have requirements before using AHP.
- **Workload.** Judgments grow quadratically with the number of elements, which causes fatigue and lowers quality in large matrices.
- **Method variants disagree.** Eigenvector, geometric mean, and other priority-derivation methods can yield different rankings when inconsistency is high.

**Behavioral biases**

- **Anchoring** on the first judgment or on a prominent number
- **Advocacy bias:** adjusting judgments after seeing which site they favor
- **Halo effect:** favorable impressions of a site inflating unrelated comparisons
- **Compromise drift:** group sessions drifting to middle values (2s and 3s) to avoid conflict

**Mitigations**

- Fix the hierarchy and elicit criteria judgments before examining site-level results.
- Derive ratios from measured data wherever data exist, and reserve judgment for genuinely qualitative comparisons.
- Check $CR$ for every matrix, and use the error matrix to find the specific judgment to revisit.
- Collect judgments independently, aggregate with geometric means, and report dispersion.
- Run weight sensitivity analysis, and report switch points alongside the ranking.
- Cross-check with a second method, such as ideal-mode synthesis, direct weighted scoring, or a cost-versus-score frontier.

### Implementation

#### Python

The code reproduces the worked example, including consistency measures, synthesis, switch points, and a Monte Carlo test. Library behavior and printed formatting may vary by NumPy and pandas version, and the printed values in comments are approximate.

```python
import numpy as np
import pandas as pd

RI = {1: 0.0, 2: 0.0, 3: 0.58, 4: 0.90, 5: 1.12,
      6: 1.24, 7: 1.32, 8: 1.41, 9: 1.45, 10: 1.49}

def gm_priority(A):
    """Row geometric mean priorities (normalized to sum to 1)."""
    g = np.prod(A, axis=1) ** (1.0 / A.shape[0])
    return g / g.sum()

def eig_priority(A):
    """Principal right eigenvector priorities and lambda_max."""
    vals, vecs = np.linalg.eig(A)
    k = np.argmax(vals.real)
    v = np.abs(vecs[:, k].real)
    return v / v.sum(), vals[k].real

def consistency(A, w):
    """lambda_max estimate, CI, CR for given weights."""
    n = A.shape[0]
    lam = np.mean(A @ w / w)
    ci = (lam - n) / (n - 1) if n > 2 else 0.0
    cr = ci / RI[n] if RI[n] > 0 else 0.0
    return lam, ci, cr

def error_matrix(A, w):
    """e_ij = a_ij * w_j / w_i; values far from 1 flag inconsistent judgments."""
    return A * w[None, :] / w[:, None]

def aij_group(judgments):
    """Geometric-mean aggregation of one judgment across evaluators."""
    j = np.asarray(judgments, dtype=float)
    return float(np.prod(j) ** (1.0 / len(j)))

# --- Criteria -------------------------------------------------------------
criteria = ["Cost", "Transport", "Labor", "Risk"]
sites = ["A", "B", "C"]
A_crit = np.array([[1,   2,   3,   5],
                   [1/2, 1,   2,   3],
                   [1/3, 1/2, 1,   2],
                   [1/5, 1/3, 1/2, 1]])
wc = gm_priority(A_crit)
lam, ci, cr = consistency(A_crit, wc)
print(dict(zip(criteria, wc.round(4))))
# approx {'Cost': 0.4832, 'Transport': 0.2717, 'Labor': 0.1569, 'Risk': 0.0882}
print(round(lam, 3), round(ci, 4), round(cr, 4))   # approx 4.01, 0.005, 0.005

w_eig, lam_eig = eig_priority(A_crit)              # eigenvector check
print(w_eig.round(4))   # close to the geometric-mean weights (small differences possible)

# --- Alternatives per criterion ------------------------------------------
site_mats = {
    "Cost":      np.array([[1, 1/3, 1/5], [3, 1, 1/2], [5, 2, 1]]),
    "Transport": np.array([[1, 2, 4], [1/2, 1, 2], [1/4, 1/2, 1]]),
    "Labor":     np.array([[1, 1/2, 3], [2, 1, 4], [1/3, 1/4, 1]]),
    "Risk":      np.array([[1, 3, 1/2], [1/3, 1, 1/4], [2, 4, 1]]),
}
local = pd.DataFrame({c: gm_priority(M) for c, M in site_mats.items()}, index=sites)
for c, M in site_mats.items():
    print(c, round(consistency(M, local[c].values)[2], 3))
# approx Cost 0.003, Transport 0.0, Labor 0.016, Risk 0.016

# --- Synthesis ------------------------------------------------------------
overall = local @ wc
print(overall.round(4).to_dict())     # approx {'A': 0.2865, 'B': 0.3253, 'C': 0.3882}

# Ideal-mode synthesis
ideal_local = local / local.max(axis=0)
ideal = ideal_local @ wc
print((ideal / ideal.sum()).round(4).to_dict())   # approx {'A': 0.2882, 'B': 0.3259, 'C': 0.3860}

# --- Weight sensitivity ---------------------------------------------------
def overall_at(local, wc, k, t):
    """Set weight k to t and rescale the others proportionally."""
    w = wc * (1 - t) / (1 - wc[k])
    w[k] = t
    return local @ w

def switch_point(local, wc, k, i, l):
    """Weight on criterion k at which sites i and l tie."""
    s = local @ wc
    a = local.iloc[:, k]
    m = (s - wc[k] * a) / (1 - wc[k])          # average on the other criteria
    return (m[l] - m[i]) / ((a[i] - m[i]) - (a[l] - m[l]))

for t in (0.2, 0.35, 0.6):
    print(t, overall_at(local, wc, 0, t).round(4).to_dict())
print(round(switch_point(local, wc, 0, "C", "A"), 3))   # approx 0.341
print(round(switch_point(local, wc, 0, "C", "B"), 3))   # approx 0.328

# --- Monte Carlo on criteria weights --------------------------------------
rng = np.random.default_rng(3)
N, conc = 10_000, 50                              # conc controls dispersion
W = rng.dirichlet(conc * wc, size=N)              # N x 4 sampled weight vectors
scores = W @ local.values.T                       # N x 3 overall priorities
winners = scores.argmax(axis=1)
share = {s: float((winners == j).mean()) for j, s in enumerate(sites)}
print(share)       # depends on seed, N, and concentration; not reported here

# --- Group aggregation ----------------------------------------------------
print(round(aij_group([2, 3, 4]), 3))             # 2.884
```

**Output**

The deterministic values are shown in the comments. The Monte Carlo win shares depend on the random seed, the sample size, and the Dirichlet concentration, so they are not reported here.

#### Spreadsheet

With the criteria matrix in `B2:E5` (lower triangle entered as `=1/C2`-style reciprocals):

- Row geometric mean in `G2` (fill down): `=GEOMEAN(B2:E2)`
- Weight in `H2` (fill down): `=G2/SUM($G$2:$G$5)`
- Principal eigenvalue estimate: `=SUMPRODUCT(MMULT($B$2:$E$5,$H$2:$H$5)/$H$2:$H$5)/4`
- Consistency index: `=(lambda_cell-4)/3`
- Consistency ratio: `=CI_cell/0.90`
- Global priorities, with local priorities for sites in rows `B12:E14` (columns in the same order as the weights): `=MMULT($B$12:$E$14,$H$2:$H$5)` entered as an array formula

### Best Practice Checklist

1. State the decision, the alternatives, and the screening gates before building the hierarchy.
2. Structure the hierarchy so that criteria are non-overlapping, operationally defined, and limited to about seven per cluster.
3. Use measured data to derive ratios wherever possible, and reserve pairwise judgment for qualitative comparisons.
4. Phrase every comparison with respect to a named parent, and anchor it to the realistic range of the alternatives.
5. Collect judgments independently from several evaluators, aggregate with geometric means, and report dispersion.
6. Check $CR$ for every matrix, and use the error matrix to find the judgment to revisit.
7. Synthesize in distributive mode, cross-check in ideal mode, and compare against a simple weighted score.
8. Test sensitivity of the ranking to criteria weights and to the most uncertain judgments, and report switch points.
9. Keep the cost trade-off explicit, either with a benefit/cost view or a cost-versus-score frontier.
10. Document the hierarchy, judgments, evaluators, dates, data sources, and consistency results.

**Key Points**

- AHP converts pairwise comparisons on a 1-to-9 ratio scale into priority vectors using the principal eigenvector, or its geometric-mean approximation, and synthesizes them as $P_i=\sum_j w_j p_{ij}$.
- The consistency ratio $CR=CI/RI$ flags contradictory judgments. A value of about 0.10 or less is the usual guideline (0.05 for $n=3$ and 0.08 for $n=4$), and the error matrix $e_{ij}=a_{ij}w_j/w_i$ locates the offending judgment.
- Where measured data exist, ratios should be built from data instead of elicited, which yields perfectly consistent matrices.
- Weights should reflect trade-offs over the realistic range of alternatives, not abstract importance. Sensitivity analysis and switch points show how much a weight must move to change the decision.
- Group judgments are best aggregated with geometric means, while retaining a record of disagreement.
- Known weaknesses include rank reversal, scale bounds, the independence assumption, and the compensatory logic. Hard gates, ratings mode, ANP, and cross-checks with other methods address them.

**Related Topics**

- Factor rating and weighted scoring models
- Brown-Gibson composite model
- Checklist and screening methods
- Analytic Network Process (ANP) for interdependent criteria
- Swing weighting and rank-based weight elicitation
- TOPSIS, PROMETHEE, and ELECTRE outranking methods
- Delphi method and group decision-making for weight elicitation
- Multi-attribute value theory and value-function elicitation
- Stochastic multicriteria acceptability analysis (SMAA)
- Cost-versus-score efficient frontier and dominance analysis
- Fuzzy AHP and uncertainty modeling for pairwise judgments