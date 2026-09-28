## Multi-Criteria Decision Making: AHP and TOPSIS


### Conceptual Foundation

Multi-Criteria Decision Making (MCDM) refers to a family of structured methods for evaluating and ranking alternatives against multiple, often conflicting, criteria — a recurring need in supply chain contexts such as supplier selection, facility location, transportation mode selection, and technology/vendor evaluation, where decisions cannot be reduced to a single optimization objective. Unlike the game-theoretic and network-propagation models used to analyze strategic interaction or systemic risk, MCDM methods are primarily **decision-support tools for a single decision-maker (or group) evaluating a finite, known set of discrete alternatives** against a defined set of criteria (cost, quality, lead time, sustainability, risk exposure, financial stability, etc.).

Two of the most widely applied MCDM techniques in supply chain practice are the **Analytic Hierarchy Process (AHP)**, developed by Thomas Saaty in the 1970s, and **TOPSIS (Technique for Order Preference by Similarity to Ideal Solution)**, developed by Hwang and Yoon in 1981. They are frequently used together in a **hybrid AHP-TOPSIS** workflow: AHP derives criteria weights through structured pairwise comparison, and TOPSIS uses those weights to rank alternatives based on geometric distance from ideal solutions.

### Key Points

- MCDM methods require: (1) a defined set of alternatives, (2) a defined set of evaluation criteria, (3) criteria weights (reflecting relative importance), and (4) a decision matrix scoring each alternative against each criterion.
- **AHP** is primarily a **weighting and consistency-checking method**, structuring subjective judgment into a mathematically derived, internally consistent set of criteria weights.
- **TOPSIS** is primarily a **ranking method**, given weights (from AHP or another source), that scores alternatives by their geometric distance to an ideal-best and ideal-worst hypothetical solution.
- Both methods assume criteria can be classified as either **benefit criteria** (higher is better, e.g., quality score) or **cost criteria** (lower is better, e.g., unit price, lead time).

### Analytic Hierarchy Process (AHP)

**Structural Decomposition**

AHP decomposes a decision problem into a hierarchy: Goal (top level) → Criteria (middle level) → Alternatives (bottom level). For supplier selection, this might be: Goal = "Select Best Supplier" → Criteria = {Cost, Quality, Delivery Reliability, Financial Stability, Sustainability} → Alternatives = {Supplier A, Supplier B, Supplier C}.

**Pairwise Comparison and the Saaty Scale**

Decision-makers compare criteria pairwise using Saaty's 1–9 fundamental scale:

| Intensity | Definition |
| --- | --- |
| 1 | Equal importance |
| 3 | Moderate importance of one over another |
| 5 | Strong importance |
| 7 | Very strong importance |
| 9 | Extreme importance |
| 2,4,6,8 | Intermediate values |

These judgments populate a pairwise comparison matrix $C$ where $c_{ij}$ represents how much more important criterion $i$ is than criterion $j$, with the reciprocal property $c_{ji} = 1/c_{ij}$ and $c_{ii}=1$.

**Deriving Weights**

The priority weight vector $w$ is derived as the **principal eigenvector** of the comparison matrix $C$, corresponding to its largest eigenvalue $\lambda_{max}$:

$$Cw = \lambda_{max} w$$

In practice, a common approximation method normalizes each column of $C$, then averages across rows, which converges closely to the exact eigenvector solution for well-formed matrices. [Inference] The normalized-column-average approximation is standard practice for hand calculation and is widely taught, though the exact eigenvector method is generally preferred for computational implementations where matrix algebra tools are available.

**Consistency Ratio (CR)**

Because pairwise judgments are subjective, AHP includes a built-in consistency check. The **Consistency Index (CI)** is computed as:

$$CI = \frac{\lambda_{max} - n}{n - 1}$$

where $n$ is the matrix dimension. This is compared against a **Random Index (RI)** — a benchmark average CI value derived from randomly generated reciprocal matrices of the same size (published lookup tables exist for $n = 1$ through $10$, e.g., $RI = 0.58$ for $n=3$, $RI=0.90$ for $n=4$, per Saaty's original derivation) — to compute the **Consistency Ratio**:

$$CR = \frac{CI}{RI}$$

A widely applied rule of thumb holds that $CR \leq 0.10$ indicates acceptable consistency; a higher ratio suggests the decision-maker's pairwise judgments contain significant logical contradictions (e.g., rating A > B, B > C, but also C > A by a wide margin) and should be revisited before proceeding.

**Example — Criteria Weighting for Supplier Selection:**

Comparing four criteria (Cost, Quality, Delivery, Sustainability) via pairwise judgment might yield derived weights: Cost = 0.42, Quality = 0.31, Delivery = 0.18, Sustainability = 0.09 (summing to 1.0), with a computed $CR = 0.04$, confirming the judgments are sufficiently consistent to proceed to the ranking stage.

### TOPSIS

**Core Logic**

TOPSIS ranks alternatives based on the principle that the best alternative should have the **shortest geometric distance to the positive ideal solution (PIS)** — the hypothetical best value on every criterion — and the **longest geometric distance from the negative ideal solution (NIS)** — the hypothetical worst value on every criterion.

**Algorithm Steps**

1. **Construct the decision matrix** $X = [x_{ij}]$, where rows are alternatives ($i = 1,\dots,m$) and columns are criteria ($j=1,\dots,n$).
2. **Normalize the decision matrix** (vector normalization, the standard TOPSIS approach):

$$r_{ij} = \frac{x_{ij}}{\sqrt{\sum_{k=1}^{m} x_{kj}^2}}$$

3. **Apply criteria weights** (e.g., derived from AHP) to construct the weighted normalized matrix:

$$v_{ij} = w_j \cdot r_{ij}$$

4. **Determine the positive ideal solution ($A^+$) and negative ideal solution ($A^-$)**:

$$A^+ = \{v_1^+, \dots, v_n^+\}, \quad v_j^+ = \begin{cases} \max_i v_{ij} & \text{if benefit criterion} \\ \min_i v_{ij} & \text{if cost criterion} \end{cases}$$



$$A^- = \{v_1^-, \dots, v_n^-\}, \quad v_j^- = \begin{cases} \min_i v_{ij} & \text{if benefit criterion} \\ \max_i v_{ij} & \text{if cost criterion} \end{cases}$$

5. **Compute Euclidean separation measures** for each alternative from both ideals:

$$S_i^+ = \sqrt{\sum_{j=1}^{n} (v_{ij} - v_j^+)^2}, \qquad S_i^- = \sqrt{\sum_{j=1}^{n} (v_{ij} - v_j^-)^2}$$

6. **Compute the relative closeness coefficient**:

$$C_i^* = \frac{S_i^-}{S_i^+ + S_i^-}$$

$C_i^*$ ranges from 0 to 1, with values closer to 1 indicating the alternative is closer to the ideal-best and farther from the ideal-worst. Alternatives are ranked in descending order of $C_i^*$.

**Example — Ranking Three Suppliers:**

Using the AHP-derived weights (Cost = 0.42, Quality = 0.31, Delivery = 0.18, Sustainability = 0.09) and a raw decision matrix:

| Supplier | Cost ($, lower better) | Quality (score, higher better) | Delivery (days, lower better) | Sustainability (score, higher better) |
| --- | --- | --- | --- | --- |
| A | 50 | 8 | 5 | 6 |
| B | 45 | 7 | 7 | 8 |
| C | 55 | 9 | 4 | 5 |

After normalization and weighting (per steps 2–3 above), suppose the computed relative closeness coefficients are $C_A^* = 0.58$, $C_B^* = 0.51$, $C_C^* = 0.64$ [Inference: illustrative values; exact figures require full numeric computation from the stated raw matrix and weights]. Supplier C ranks highest despite its higher cost, because its superior quality and delivery performance — weighted according to the AHP-derived priorities — outweigh the cost disadvantage in the aggregate distance calculation.

```mermaid
flowchart TD
    A[Define goal, criteria, and alternatives] --> B[AHP: Pairwise compare criteria using Saaty 1-9 scale]
    B --> C[Derive priority weights via eigenvector method]
    C --> D[Compute Consistency Ratio CR]
    D --> E{CR less than or equal 0.10?}
    E -->|No| B
    E -->|Yes| F[Weights accepted]
    F --> G[TOPSIS: Build decision matrix of alternatives vs criteria]
    G --> H[Normalize decision matrix]
    H --> I[Apply AHP weights to normalized matrix]
    I --> J[Determine positive and negative ideal solutions]
    J --> K[Compute separation measures S+ and S-]
    K --> L[Compute relative closeness Ci*]
    L --> M[Rank alternatives by Ci* descending]
```

### Python Implementation Pattern

```python
import numpy as np

# --- AHP: derive weights from pairwise comparison matrix ---
def ahp_weights(comparison_matrix):
    n = comparison_matrix.shape[0]
    eigvals, eigvecs = np.linalg.eig(comparison_matrix)
    max_idx = np.argmax(eigvals.real)
    weights = eigvecs[:, max_idx].real
    weights = weights / weights.sum()
    lambda_max = eigvals[max_idx].real
    CI = (lambda_max - n) / (n - 1)
    RI_table = {1:0, 2:0, 3:0.58, 4:0.90, 5:1.12, 6:1.24, 7:1.32, 8:1.41, 9:1.45, 10:1.49}
    RI = RI_table.get(n, 1.49)
    CR = CI / RI if RI > 0 else 0
    return weights, CR

# Example: 4 criteria pairwise comparison matrix (Cost, Quality, Delivery, Sustainability)
C = np.array([
    [1,   2,   3,   5],
    [1/2, 1,   2,   4],
    [1/3, 1/2, 1,   3],
    [1/5, 1/4, 1/3, 1]
])
weights, cr = ahp_weights(C)
print("AHP Weights:", weights, "CR:", cr)

# --- TOPSIS: rank alternatives given weights ---
def topsis(decision_matrix, weights, benefit_criteria):
    # Vector normalization
    norm_matrix = decision_matrix / np.sqrt((decision_matrix**2).sum(axis=0))
    weighted_matrix = norm_matrix * weights

    ideal_best = np.where(benefit_criteria, weighted_matrix.max(axis=0), weighted_matrix.min(axis=0))
    ideal_worst = np.where(benefit_criteria, weighted_matrix.min(axis=0), weighted_matrix.max(axis=0))

    dist_best = np.sqrt(((weighted_matrix - ideal_best)**2).sum(axis=1))
    dist_worst = np.sqrt(((weighted_matrix - ideal_worst)**2).sum(axis=1))

    closeness = dist_worst / (dist_best + dist_worst)
    return closeness

# Example: 3 suppliers x 4 criteria (Cost, Quality, Delivery, Sustainability)
decision_matrix = np.array([
    [50, 8, 5, 6],
    [45, 7, 7, 8],
    [55, 9, 4, 5]
], dtype=float)
benefit_criteria = np.array([False, True, False, True])  # Cost & Delivery are cost-type; Quality & Sustainability are benefit-type

scores = topsis(decision_matrix, weights, benefit_criteria)
print("TOPSIS Closeness Scores:", scores)
print("Ranking (best to worst):", np.argsort(-scores))
```

This pattern generalizes directly to larger criteria sets and alternative pools; for very large pairwise comparison matrices (many criteria), decomposing into a multi-level AHP hierarchy (grouping related sub-criteria) is standard practice to keep individual pairwise comparison sets manageable (Saaty's original guidance suggests limiting any single comparison set to roughly 7±2 items to maintain reliable human judgment consistency).

### Comparison of AHP, TOPSIS, and Hybrid Use

| Aspect | AHP | TOPSIS | Hybrid AHP-TOPSIS |
| --- | --- | --- | --- |
| Primary role | Derive criteria weights | Rank alternatives | Weight via AHP, rank via TOPSIS |
| Handles qualitative judgment | Yes (pairwise comparison) | Not directly (requires numeric decision matrix) | Yes, combined |
| Built-in consistency check | Yes (CR) | No | Inherited from AHP stage |
| Computational complexity | Grows with pairwise comparisons ($\binom{n}{2}$ per level) | Low (matrix arithmetic) | Combined |
| Common supply chain use | Weighting supplier evaluation criteria | Ranking supplier/site/technology alternatives | End-to-end supplier or site selection |

### Extensions and Related MCDM Methods

- **Fuzzy AHP / Fuzzy TOPSIS**: replace crisp pairwise judgments or decision matrix values with fuzzy numbers (e.g., triangular fuzzy numbers) to explicitly model linguistic uncertainty in expert judgment ("moderately important" rather than a forced crisp "3"), widely used when supplier evaluation criteria involve significant subjective or linguistic ambiguity.
- **ANP (Analytic Network Process)**: generalizes AHP to allow feedback and interdependency among criteria (not strictly hierarchical), relevant when supply chain criteria are not independent (e.g., cost and quality may interact rather than being purely separable).
- **ELECTRE and PROMETHEE**: outranking-based MCDM methods that build a preference relation between alternatives rather than a fully compensatory distance-based score, useful when decision-makers do not want strong criteria trade-offs to fully compensate for weak performance on another criterion (a key conceptual difference from TOPSIS's fully compensatory aggregation).
- **Weighted Sum Model (WSM) / Weighted Product Model (WPM)**: simpler compensatory aggregation methods, sometimes used as a robustness check or sensitivity comparison against TOPSIS rankings.

### Practical Considerations and Limitations

- **Rank reversal**: a well-documented critique of both AHP and TOPSIS is that adding or removing a non-optimal alternative from the alternative set can, under certain conditions, change the relative ranking of the remaining alternatives — a property considered undesirable from a normative decision theory perspective. [Inference] The practical frequency and severity of rank reversal in real supplier-selection applications is debated in the MCDM literature and depends on the specific data structure; ANP and certain modified TOPSIS variants have been proposed to mitigate it.
- **Subjectivity in pairwise judgments**: despite the consistency-ratio safeguard, AHP weights ultimately still reflect the subjective priorities of whichever expert(s) provide the pairwise comparisons; different expert panels can produce materially different weight vectors even when each is individually "consistent" by the CR test.
- **Criteria independence assumption**: standard AHP and TOPSIS assume criteria are evaluated independently; when criteria are strongly correlated or interdependent (e.g., "financial stability" and "delivery reliability" may be correlated in practice), double-counting of underlying factors can distort the aggregate ranking unless criteria are carefully defined to minimize overlap.
- **Scale and normalization sensitivity**: TOPSIS rankings can be sensitive to the choice of normalization method (vector normalization vs. linear min-max normalization); results should ideally be checked for robustness across normalization choices when the ranking is close between top alternatives.

### Related Topics

- Fuzzy AHP and Fuzzy TOPSIS for linguistic uncertainty in supplier evaluation
- ELECTRE and PROMETHEE outranking methods
- Analytic Network Process (ANP) for interdependent criteria structures
- Supplier scorecarding and vendor risk rating systems
- Data Envelopment Analysis (DEA) as an efficiency-frontier alternative to MCDM ranking
- Multi-objective optimization (Pareto frontier methods) as a related but distinct framework
- Group decision-making and consensus-building methods in multi-stakeholder AHP