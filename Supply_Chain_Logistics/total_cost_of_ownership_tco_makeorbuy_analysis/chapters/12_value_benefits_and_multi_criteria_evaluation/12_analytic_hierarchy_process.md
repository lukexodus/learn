## Analytic Hierarchy Process

### Overview

The Analytic Hierarchy Process (AHP) is a structured multi-criteria decision-making (MCDM) technique developed by Thomas Saaty in the 1970s. It decomposes a complex decision — such as a make-or-buy choice or vendor selection under Total Cost of Ownership (TCO) constraints — into a hierarchy of a goal, criteria, sub-criteria, and alternatives, then uses pairwise comparisons to derive numerical priority weights for each element.

AHP is particularly useful in TCO and make-or-buy contexts because purchasing decisions rarely reduce to cost alone. Factors such as vendor reliability, integration risk, support quality, and strategic alignment are qualitative but decision-relevant. AHP provides a mathematically consistent way to convert these qualitative judgments into weights that can be combined with quantitative TCO figures.

### Core Concepts

**Hierarchy Structure**

AHP organizes a decision into three or more levels:

1. **Goal** — the top-level objective (e.g., "Select the optimal ERP deployment option")
2. **Criteria** — the factors used to judge alternatives (e.g., Acquisition Cost, Maintenance Cost, Vendor Reliability, Implementation Risk)
3. **Sub-criteria** (optional) — further decomposition of a criterion
4. **Alternatives** — the actual options being compared (e.g., Buy On-Premise, Buy SaaS, Build In-House)

**Pairwise Comparison**

Instead of asking a decision-maker to assign weights directly (which is cognitively difficult and inconsistent), AHP asks for relative judgments between two elements at a time: "How much more important is Criterion A than Criterion B with respect to the goal?"

Judgments are recorded using Saaty's fundamental 1–9 scale:

| Intensity | Definition |
| --- | --- |
| 1 | Equal importance |
| 3 | Moderate importance of one over another |
| 5 | Strong importance |
| 7 | Very strong importance |
| 9 | Extreme importance |
| 2, 4, 6, 8 | Intermediate values |

Reciprocals are used for the inverse comparison: if A is 5 times more important than B, then B is $1/5$ as important as A.

**Pairwise Comparison Matrix**

For $n$ criteria, a pairwise comparison matrix $A$ is constructed such that:

$$a_{ij} = \frac{1}{a_{ji}}, \quad a_{ii} = 1$$

Where $a_{ij}$ represents how much more important criterion $i$ is than criterion $j$.

### Mathematical Procedure

**Step 1: Construct the Pairwise Comparison Matrix**

For four criteria — Acquisition Cost (AC), Maintenance Cost (MC), Vendor Reliability (VR), Implementation Risk (IR) — a decision-maker might produce:

|  | AC | MC | VR | IR |
| --- | --- | --- | --- | --- |
| AC | 1 | 3 | 5 | 4 |
| MC | 1/3 | 1 | 3 | 2 |
| VR | 1/5 | 1/3 | 1 | 1/2 |
| IR | 1/4 | 1/2 | 2 | 1 |

**Step 2: Normalize the Matrix**

Each column is divided by its column sum, producing a normalized matrix where each column sums to 1.

**Step 3: Derive Priority Weights (Eigenvector Method)**

The priority vector $w$ is approximated by averaging each row of the normalized matrix. This approximates the principal eigenvector of matrix $A$, which in the exact solution satisfies:

$$Aw = \lambda_{max} w$$

Where $\lambda_{max}$ is the principal eigenvalue.

For the matrix above, the approximate normalized weights are:

- AC ≈ 0.492
- MC ≈ 0.199
- VR ≈ 0.079
- IR ≈ 0.129

[Inference] These specific values are illustrative outputs of the row-average approximation method applied to the example matrix above; exact figures depend on the precision of the calculation method used (eigenvector vs. geometric mean vs. row-average approximation), which can differ slightly.

**Step 4: Consistency Check**

Because human judgments are not perfectly transitive (e.g., A > B > C but C > A), AHP requires a consistency check using the **Consistency Ratio (CR)**:

$$CI = \frac{\lambda_{max} - n}{n - 1}$$



$$CR = \frac{CI}{RI}$$

Where $CI$ is the Consistency Index, $n$ is the matrix size, and $RI$ is the Random Index — a benchmark value derived empirically for random matrices of size $n$.

| n | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| RI | 0.00 | 0.00 | 0.58 | 0.90 | 1.12 | 1.24 | 1.32 | 1.41 |

A commonly cited threshold is $CR \leq 0.10$; matrices exceeding this are considered too inconsistent and the decision-maker should revise their pairwise judgments. [Confirmed — this threshold convention is part of Saaty's original methodology.]

**Step 5: Repeat for Alternatives**

The same pairwise comparison process is repeated for the alternatives with respect to each criterion, producing local priority vectors (e.g., how Build vs. Buy On-Prem vs. Buy SaaS compare specifically on "Vendor Reliability").

**Step 6: Synthesize Global Priorities**

The overall score for each alternative is the weighted sum of its local priority under each criterion, weighted by that criterion's global weight:

$$S_k = \sum_{i=1}^{n} w_i \cdot l_{ik}$$

Where $S_k$ is the global score of alternative $k$, $w_i$ is the weight of criterion $i$, and $l_{ik}$ is the local priority of alternative $k$ under criterion $i$.

### Application to Make-or-Buy / TCO Analysis

AHP complements a purely numerical TCO calculation by allowing qualitative and quantitative criteria to coexist:

1. **Quantitative criteria** (Acquisition Cost, Maintenance Cost, Support Cost) can be derived directly from TCO models and converted into relative pairwise judgments based on the ratio of computed costs.
2. **Qualitative criteria** (Vendor Lock-in Risk, Strategic Control, Data Security Posture) are scored using expert pairwise judgment.
3. The final synthesized score gives a defensible, auditable ranking of Build vs. Buy options that goes beyond "lowest TCO wins," which is important when stakeholders disagree on non-cost priorities.

### Process Flow Diagram

```mermaid
flowchart TD
    A[Define Goal: Select Best Option] --> B[Identify Criteria]
    B --> C[Identify Alternatives]
    C --> D[Pairwise Compare Criteria]
    D --> E[Derive Criteria Weights]
    E --> F[Check Consistency Ratio]
    F -->|CR > 0.10| D
    F -->|CR <= 0.10| G[Pairwise Compare Alternatives per Criterion]
    G --> H[Derive Local Priority Vectors]
    H --> I[Check Consistency Ratio per Matrix]
    I -->|CR > 0.10| G
    I -->|CR <= 0.10| J[Synthesize Global Priorities]
    J --> K[Rank Alternatives]
```

### Worked Example: Build vs. Buy Decision

**Scenario**: An organization is choosing between three options for a document management capability — Build In-House, Buy SaaS, Buy On-Premise Licensed Software — evaluated against four criteria: Acquisition Cost, Maintenance Cost, Vendor Reliability, Implementation Risk.

**Key Points**

- Criteria weights are derived first (as shown in the Mathematical Procedure section above).
- Each alternative is then scored per criterion using its own pairwise comparison matrix.
- Global scores combine both levels using the weighted-sum synthesis formula.

**Example**

Suppose local priority vectors under each criterion are:

| Alternative | AC (w=0.492) | MC (w=0.199) | VR (w=0.079) | IR (w=0.129) |
| --- | --- | --- | --- | --- |
| Build | 0.163 | 0.122 | 0.582 | 0.109 |
| Buy SaaS | 0.540 | 0.648 | 0.309 | 0.309 |
| Buy On-Prem | 0.297 | 0.230 | 0.109 | 0.582 |

Global score for Buy SaaS:

$$S_{SaaS} = (0.492)(0.540) + (0.199)(0.648) + (0.079)(0.309) + (0.129)(0.309)$$



$$S_{SaaS} \approx 0.266 + 0.129 + 0.024 + 0.040 = 0.459$$

Repeating this calculation for Build and Buy On-Prem would allow direct ranking. [Unverified] The remaining two totals are omitted here since they depend on the same formula applied to their respective rows and are left as a direct extension of the demonstrated method.

### Strengths and Limitations

**Key Points**

- Strengths: transparent audit trail, handles both qualitative and quantitative criteria, built-in consistency checking, widely accepted in procurement and public-sector decision governance.
- Limitations: pairwise comparison count grows quadratically ($\frac{n(n-1)}{2}$ comparisons for $n$ elements), making it cumbersome beyond ~7–9 elements per level; results are sensitive to how criteria are framed; rank reversal can occur when new alternatives are added [Inference — this is a documented critique in MCDM literature, though its practical significance is debated among practitioners].

### Common Software and Implementation Approaches

- Spreadsheet-based implementations (manual matrix construction and eigenvector approximation via iterative power method)
- Dedicated MCDM tools (e.g., Super Decisions, Expert Choice)
- Custom scripts using libraries capable of eigenvalue decomposition (e.g., NumPy's `linalg.eig` for the principal eigenvector)

**Conclusion**

AHP provides a rigorous, mathematically grounded method for converting subjective and objective decision criteria into a single comparable ranking, making it well-suited to make-or-buy decisions where TCO figures alone do not capture the full decision context. Its consistency-checking mechanism distinguishes it from ad hoc weighted-scoring models by quantifying the reliability of the judgments themselves.

**Related Topics**

- Weighted Sum Model (WSM) and Weighted Product Model (WPM) as simpler alternatives to AHP
- Analytic Network Process (ANP) — generalization of AHP allowing dependencies between criteria
- TOPSIS (Technique for Order Preference by Similarity to Ideal Solution)
- Sensitivity analysis in multi-criteria decision models
- Group decision-making and judgment aggregation in AHP (geometric mean method)