## Data Envelopment Analysis for Supplier Efficiency


### Conceptual Foundation

Data Envelopment Analysis (DEA) is a non-parametric linear programming technique for measuring the **relative efficiency** of a set of comparable decision-making units (DMUs) — in the supply chain context, typically suppliers, distribution centers, warehouses, or production plants — that each convert multiple inputs into multiple outputs. Originally developed by Charnes, Cooper, and Rhodes in 1978 (the **CCR model**), DEA constructs an empirical **efficiency frontier** from the observed data itself, rather than assuming a pre-specified functional form for the production relationship between inputs and outputs, distinguishing it fundamentally from parametric efficiency estimation methods (e.g., regression-based approaches).

Where the Analytic Hierarchy Process and TOPSIS require the decision-maker to specify subjective criteria weights, DEA's defining feature is that it **derives the most favorable weighting for each supplier endogenously**, solving a separate optimization problem for each DMU that selects the input/output weights that make that specific supplier look as efficient as possible relative to all others, subject to the constraint that no supplier (using those same weights) could exceed an efficiency score of 1. This makes DEA particularly useful in supplier evaluation contexts where imposing a single, universally-agreed weighting scheme across heterogeneous criteria (cost, quality, delivery, capacity) is contentious or impractical.

### Key Points

- Each supplier (DMU) is characterized by a vector of **inputs** (resources consumed — cost, lead time, defect rate, capital employed) and **outputs** (value delivered — units supplied, on-time delivery rate, quality-passed units, service level).
- DEA computes an **efficiency score** for each DMU, typically normalized to $[0,1]$, where a score of 1 indicates the supplier lies on the **efficient frontier** (no other supplier, or combination of suppliers, produces at least as much output using no more input).
- Inefficient suppliers are benchmarked against a **reference set (peer group)** of efficient suppliers whose input-output combinations, in weighted combination, could produce the same or greater output with less input — providing a concrete, data-derived improvement target rather than an abstract score.
- Two foundational model orientations exist: **input-oriented** (minimize inputs for a given output level) and **output-oriented** (maximize outputs for a given input level), which generally yield the same efficient/inefficient classification but different efficiency score interpretations.

### The CCR Model (Constant Returns to Scale)

**Fractional Programming Formulation**

For DMU $_0$ among $n$ total DMUs, each with $m$ inputs $x_{ij}$ and $s$ outputs $y_{rj}$, the input-oriented CCR efficiency score is defined as the ratio of weighted outputs to weighted inputs, maximized by choosing the most favorable weights $u_r$ (output weights) and $v_i$ (input weights):

$$\max_{u,v} \quad h_0 = \frac{\sum_{r=1}^{s} u_r y_{r0}}{\sum_{i=1}^{m} v_i x_{i0}}$$

subject to:

$$\frac{\sum_{r=1}^{s} u_r y_{rj}}{\sum_{i=1}^{m} v_i x_{ij}} \leq 1 \quad \forall j = 1, \dots, n$$



$$u_r, v_i \geq 0$$

This fractional program is converted to an equivalent **linear program** (the Charnes-Cooper transformation) by normalizing the denominator to 1:

$$\max_{u,v} \quad h_0 = \sum_{r=1}^{s} u_r y_{r0}$$



$$\text{s.t.} \quad \sum_{i=1}^{m} v_i x_{i0} = 1$$



$$\sum_{r=1}^{s} u_r y_{rj} - \sum_{i=1}^{m} v_i x_{ij} \leq 0 \quad \forall j$$



$$u_r, v_i \geq 0$$

This linear program is solved **separately for every DMU** (i.e., $n$ separate LPs are solved, one per supplier), each time optimizing the weights specifically to maximize that DMU's own efficiency score subject to no DMU exceeding a score of 1 under those weights.

**Constant Returns to Scale Assumption**

The CCR model assumes **constant returns to scale (CRS)**: doubling all inputs is assumed to exactly double achievable outputs. This is a strong assumption that may not hold for suppliers of very different sizes (e.g., a small specialized supplier vs. a large diversified manufacturer), motivating the extension described next.

### The BCC Model (Variable Returns to Scale)

Banker, Charnes, and Cooper (1984) extended the CCR model by adding a **convexity constraint** ($\sum_j \lambda_j = 1$ in the dual/envelopment formulation) that allows the efficiency frontier to exhibit **variable returns to scale (VRS)** — increasing, constant, or decreasing returns at different points along the frontier. The BCC model decomposes CCR (overall technical) efficiency into two components:

$$\text{Overall Technical Efficiency (CCR)} = \text{Pure Technical Efficiency (BCC)} \times \text{Scale Efficiency}$$

This decomposition is practically valuable in supplier evaluation: a supplier might show low overall CCR efficiency, but the BCC decomposition can reveal whether the inefficiency stems from genuinely poor operational practice (**low pure technical efficiency**) or simply from operating at a suboptimal scale (**low scale efficiency**, e.g., a small supplier that would need to grow to reach its most productive scale size) — leading to very different improvement recommendations.

### Envelopment Form and Peer Benchmarking

The **dual (envelopment) formulation** of the DEA linear program is often more practically interpretable, as it directly identifies each inefficient DMU's peer benchmark set:

$$\min_{\theta, \lambda} \quad \theta$$



$$\text{s.t.} \quad \theta x_{i0} \geq \sum_{j=1}^{n} \lambda_j x_{ij} \quad \forall i$$



$$\sum_{j=1}^{n} \lambda_j y_{rj} \geq y_{r0} \quad \forall r$$



$$\lambda_j \geq 0$$

Here, $\theta$ is the efficiency score (input-oriented), and the $\lambda_j$ values identify the composite "virtual peer" — a weighted combination of actually-observed efficient DMUs — against which DMU $_0$ is benchmarked. Suppliers with $\lambda_j > 0$ in DMU $_0$'s solution constitute its **reference set**: the specific real-world suppliers whose practices represent an achievable efficiency target.

**Example — Supplier Efficiency Evaluation:**

Consider five suppliers evaluated on two inputs (unit cost in $, defect rate in %) and two outputs (units delivered per month, on-time delivery rate in %):

| Supplier | Cost ($) | Defect Rate (%) | Units Delivered | On-Time Rate (%) |
| --- | --- | --- | --- | --- |
| A | 10 | 2 | 1000 | 95 |
| B | 12 | 1 | 1100 | 98 |
| C | 15 | 3 | 900 | 90 |
| D | 8 | 4 | 800 | 85 |
| E | 11 | 2 | 1050 | 96 |

Solving the CCR input-oriented model separately for each supplier, Suppliers A and B might emerge with efficiency scores of 1.0 (on the frontier — no combination of other suppliers dominates them across all four dimensions simultaneously), while Suppliers C and D emerge with scores below 1.0 (e.g., $\theta_C \approx 0.82$, [Inference: illustrative value; exact figure requires solving the specific LP]), indicating Supplier C could theoretically achieve the same output levels using only about 82% of its current input levels, referenced against a weighted combination of Suppliers A and B as its efficient peer benchmark.

```mermaid
flowchart TD
    A[Define DMUs: suppliers being compared] --> B[Select input variables: cost, defect rate, lead time]
    B --> C[Select output variables: units delivered, on-time rate, quality-passed units]
    C --> D{Assume Constant or Variable Returns to Scale?}
    D -->|Constant CRS| E[Solve CCR linear program per DMU]
    D -->|Variable VRS| F[Solve BCC linear program per DMU: add convexity constraint]
    E --> G[Obtain overall technical efficiency scores theta]
    F --> G
    G --> H{theta equals 1?}
    H -->|Yes| I[DMU is on efficient frontier]
    H -->|No| J[Identify peer reference set via lambda weights]
    J --> K[Compute input/output improvement targets for inefficient DMU]
```

### Python Implementation Pattern

```python
import numpy as np
from scipy.optimize import linprog

def dea_ccr_efficiency(inputs, outputs, dmu_index):
    """
    Input-oriented CCR DEA efficiency score for a single DMU,
    solved via the envelopment (dual) linear program using scipy.optimize.linprog.
    inputs: (n_dmus x m_inputs) array
    outputs: (n_dmus x s_outputs) array
    """
    n, m = inputs.shape
    _, s = outputs.shape

    # Variables: [theta, lambda_1, ..., lambda_n]
    c = np.zeros(1 + n)
    c[0] = 1  # minimize theta

    # Input constraints: theta*x0 - sum(lambda_j * x_ij) >= 0  =>  -theta*x0 + sum(lambda_j*x_ij) <= 0
    A_ub = []
    b_ub = []
    for i in range(m):
        row = np.zeros(1 + n)
        row[0] = -inputs[dmu_index, i]
        row[1:] = inputs[:, i]
        A_ub.append(row)
        b_ub.append(0)

    # Output constraints: sum(lambda_j * y_rj) >= y_r0  =>  -sum(lambda_j*y_rj) <= -y_r0
    for r in range(s):
        row = np.zeros(1 + n)
        row[1:] = -outputs[:, r]
        A_ub.append(row)
        b_ub.append(-outputs[dmu_index, r])

    bounds = [(None, None)] + [(0, None)] * n  # theta unrestricted sign in some formulations; typically bounded [0,1]
    bounds[0] = (0, 1)

    result = linprog(c, A_ub=A_ub, b_ub=b_ub, bounds=bounds, method='highs')
    return result.x[0], result.x[1:]  # theta, lambda weights

# Example data: 5 suppliers, 2 inputs (cost, defect rate), 2 outputs (units, on-time rate)
inputs = np.array([
    [10, 2], [12, 1], [15, 3], [8, 4], [11, 2]
], dtype=float)
outputs = np.array([
    [1000, 95], [1100, 98], [900, 90], [800, 85], [1050, 96]
], dtype=float)

for idx in range(5):
    theta, lambdas = dea_ccr_efficiency(inputs, outputs, idx)
    print(f"Supplier {chr(65+idx)}: Efficiency = {theta:.4f}, Peers (lambda>0.01): "
          f"{[chr(65+j) for j,l in enumerate(lambdas) if l > 0.01]}")
```

For production use, dedicated DEA libraries (e.g., `pyDEA`, or R's `Benchmarking` package) are generally preferable to hand-rolled linear programs, as they handle model variants (CCR, BCC, additive, slack-based measure), orientation choices, and super-efficiency computations directly; specific function signatures and behavior should be checked against the current documentation of whichever library is adopted, as APIs and default assumptions vary across packages and versions.

### Extensions Relevant to Supply Chain Applications

- **Slacks-Based Measure (SBM)**: addresses a limitation of the basic radial CCR/BCC models — that they can report a DMU as "efficient" ($\theta=1$) even when non-radial input/output slacks remain (i.e., some inputs could still be reduced or outputs increased without proportionally scaling all dimensions) — by directly incorporating slack variables into the efficiency measure itself.
- **Super-efficiency DEA**: extends the model to rank efficient DMUs *among themselves* (which the basic model cannot do, since all efficient DMUs tie at a score of 1) by excluding the DMU under evaluation from its own reference set, useful for identifying the single best-performing supplier(s) among a cluster of otherwise-efficient ones.
- **Network DEA / Two-Stage DEA**: models multi-stage processes (e.g., a supplier's procurement-to-production stage feeding into a production-to-delivery stage) as a linked network of sub-DMUs rather than a single black-box input-output transformation, appropriate when internal process visibility into a supplier's operations is available.
- **Malmquist Productivity Index**: extends DEA to a **panel (multi-period) setting**, decomposing productivity change over time into efficiency change and technological/frontier shift components — useful for tracking whether a supplier's efficiency is improving over successive evaluation periods, and whether industry-wide best practice (the frontier itself) is advancing.

### Comparison to Related Techniques

| Aspect | DEA | AHP/TOPSIS | Regression-based Efficiency (e.g., SFA) |
| --- | --- | --- | --- |
| Weight derivation | Endogenous, DMU-specific (self-optimizing) | Exogenous, decision-maker-specified | Estimated statistically from functional form assumption |
| Functional form assumption | None (non-parametric frontier) | Not applicable (weighted scoring) | Parametric (requires specifying production function form) |
| Handles multiple inputs/outputs simultaneously | Yes, natively | Yes, via weighted aggregation | Typically single output per model |
| Sensitivity to outliers/measurement error | High (frontier methods sensitive to extreme observations) | Moderate | Lower (statistical averaging smooths noise) |
| Output | Relative efficiency score + peer benchmark set | Preference ranking/score | Efficiency estimate with statistical confidence intervals |

### Practical Considerations and Limitations

- **Sensitivity to input/output selection and DMU count**: DEA efficiency scores are highly sensitive to which inputs and outputs are included; adding more variables generally increases the number of DMUs classified as efficient (more dimensions make it easier for a supplier to be non-dominated on at least one measure). A common practical guideline suggests the number of DMUs should be at least 2–3 times the combined number of inputs and outputs to maintain meaningful discriminatory power [Inference: specific ratio thresholds vary across methodological guidance in the DEA literature and should not be treated as a rigid rule].
- **No statistical noise accounting in the basic model**: because DEA is a deterministic frontier method, measurement error or one-time anomalous performance (e.g., an unusually good delivery month) can distort a supplier's efficiency score, since the model has no mechanism to distinguish genuine efficiency from statistical noise (in contrast to stochastic frontier analysis, which explicitly separates the two).
- **Relative, not absolute, efficiency**: a DEA score of 1.0 indicates efficiency *relative to the observed peer set only* — it does not certify that a supplier is efficient in any absolute sense, and the efficient frontier can shift if new, better-performing suppliers are added to the comparison set in a future evaluation round.
- **Assumes inputs/outputs are correctly and completely specified**: omitting a materially relevant input or output (e.g., excluding sustainability metrics from an otherwise cost/quality/delivery model) can produce efficiency rankings that do not reflect the full set of criteria actually relevant to the sourcing decision, requiring careful upfront variable selection in consultation with domain stakeholders.

### Related Topics

- Multi-Criteria Decision Making: AHP and TOPSIS (weighted preference alternative to endogenous DEA weighting)
- Stochastic Frontier Analysis as a parametric, noise-accounting alternative to DEA
- Malmquist Productivity Index for longitudinal supplier performance tracking
- Supplier scorecarding and balanced scorecard frameworks
- Network DEA for multi-stage supply chain process efficiency
- Benchmarking methodologies in operations management
- Vendor risk rating systems combining efficiency and risk dimensions