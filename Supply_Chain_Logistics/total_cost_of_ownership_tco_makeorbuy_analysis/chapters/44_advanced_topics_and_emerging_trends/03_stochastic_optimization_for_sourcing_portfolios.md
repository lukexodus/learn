## Stochastic Optimization for Sourcing Portfolios

### Overview

Stochastic Optimization for Sourcing Portfolios refers to a family of mathematical optimization techniques that explicitly incorporate uncertainty into sourcing decisions spanning multiple suppliers, categories, or contract structures simultaneously. Where a single Make-or-Buy comparison typically evaluates one decision under a set of point-estimate assumptions, a sourcing portfolio problem asks a broader question: given uncertain future costs, demand, and supplier reliability, how should sourcing volume be allocated across multiple suppliers and internal capacity simultaneously to minimize expected Total Cost of Ownership (TCO) while managing risk to an acceptable level. This extends the single-decision logic of Real Options in Sourcing Flexibility into a multi-supplier, multi-period allocation problem.

### Why Portfolio-Level Optimization Differs from Single-Decision TCO

A traditional Make-or-Buy analysis evaluates a binary or discrete choice (Make vs. Buy, Supplier A vs. Supplier B) for a given category. Portfolio optimization instead treats sourcing allocation as a continuous or mixed decision variable problem across an entire category or set of related categories, recognizing that:

- **Diversification reduces risk**: Allocating volume across multiple suppliers (or splitting between Make and Buy) can reduce the portfolio's overall cost variance even when it does not minimize expected cost alone, analogous to financial portfolio diversification.
- **Correlated versus independent risks**: Some cost or supply risks are correlated across suppliers (e.g., a regional natural disaster or a shared upstream raw material shock affecting all suppliers in a geography), while others are supplier-specific (e.g., an individual supplier's financial distress) — the optimization should explicitly account for this correlation structure.
- **Nonlinear cost structures**: Volume-based pricing tiers, capacity constraints, and switching costs create nonlinear relationships between allocation decisions and total cost that simple weighted-average comparisons cannot capture.

**Key Points**

- A pure expected-cost-minimizing allocation (typically concentrating all volume with the single lowest-expected-cost source) is often not the risk-adjusted optimal allocation once cost and supply variance are properly modeled — this is the same fundamental insight as financial portfolio theory applied to sourcing.
- Portfolio optimization does not replace individual Make-or-Buy or should-cost analysis; it operates one level above, taking the individual cost and risk estimates for each sourcing option as inputs and determining the optimal allocation across them.

### Core Mathematical Framework

**Mean-Variance Formulation**

Adapted directly from Markowitz portfolio theory, the sourcing allocation problem can be formulated as minimizing portfolio cost variance for a given expected cost level (or minimizing expected cost for a given acceptable variance):

$$\min_{w} \quad w^T \Sigma w \quad \text{subject to} \quad w^T \mu \leq C_{target}, \quad \sum_i w_i = 1, \quad w_i \geq 0$$

Where $w$ is the vector of allocation weights across sourcing options, $\mu$ is the vector of expected costs per option, $\Sigma$ is the covariance matrix of costs across options, and $C_{target}$ is the maximum acceptable expected cost.

**Stochastic Programming Formulation**

For problems with discrete decision stages (e.g., an initial sourcing commitment followed by a later adjustment decision once demand is observed), a two-stage (or multi-stage) stochastic program is more appropriate:

$$\min_{x} \quad c^T x + \mathbb{E}_{\xi}\left[Q(x, \xi)\right]$$

Where $x$ represents first-stage (here-and-now) sourcing decisions, $\xi$ represents the realization of an uncertain parameter (demand, cost, supplier availability), and $Q(x, \xi)$ represents the optimal second-stage (recourse) cost given the first-stage decision and the realized uncertainty — directly connecting to the option-to-adjust concept in real options analysis.

**Key Points**

- The choice between a mean-variance formulation and a full stochastic program depends on whether the decision truly involves distinct sequential stages with recourse (favoring stochastic programming) or a single simultaneous allocation under uncertainty (where mean-variance optimization is simpler and often sufficient).
- [Inference] Building a robust multi-stage stochastic program requires meaningfully more data, modeling expertise, and computational infrastructure than a mean-variance approach; organizations should weigh this implementation cost against the specific decision's stakes and the degree of genuine sequential structure present, rather than defaulting to the more complex method as inherently superior.

### Portfolio Optimization Process

```mermaid
flowchart TD
    A[Define Sourcing Options:<br/>Multiple Suppliers + Internal Capacity] --> B[Estimate Expected Cost<br/>per Option]
    A --> C[Estimate Cost Variance<br/>per Option]
    A --> D[Estimate Cross-Option<br/>Correlation Structure]
    B --> E[Construct Cost/Covariance Matrix]
    C --> E
    D --> E
    E --> F{Optimization Approach}
    F -->|Single-Stage| G[Mean-Variance Optimization]
    F -->|Multi-Stage with Recourse| H[Stochastic Programming]
    G --> I[Efficient Frontier of<br/>Cost vs Risk Allocations]
    H --> I
    I --> J[Select Allocation per<br/>Organizational Risk Tolerance]
    J --> K[Implement Multi-Supplier<br/>Sourcing Allocation]
    K --> L[Monitor Actuals vs Model]
    L -->|Material Deviation| A
```

### Key Inputs and Estimation Challenges

| Input | Description | Common Estimation Approach |
| --- | --- | --- |
| Expected cost per option | Mean cost estimate for each supplier/Make option | Should-cost models, historical actuals, ML cost predictions |
| Cost variance per option | Volatility of cost outcomes for each option | Historical cost variability, scenario analysis |
| Cross-option correlation | Degree to which cost or supply risks move together across options | Shared input cost exposure, geographic overlap, historical co-movement |
| Capacity constraints | Maximum volume each option can realistically supply | Supplier-stated capacity, internal capacity planning data |
| Switching/transition costs | Cost of moving volume between options | Historical transition cost data, contract terms |
| Demand distribution | Probability distribution of required volume | Demand forecasting models, historical demand variability |

**Key Points**

- Correlation estimation is frequently the weakest link in practice: organizations often have reasonable data on individual supplier cost and variance but limited empirical basis for estimating how supplier risks co-move, particularly for tail-risk events (e.g., simultaneous disruption of multiple suppliers in the same region) that are inherently rare and therefore have limited historical data to estimate from.
- Capacity constraints often bind before cost considerations do in practice — a mathematically optimal allocation that assumes unlimited supplier capacity is not implementable if the recommended volume exceeds what any single supplier can realistically deliver.

### Example Application

**Example**

A consumer goods company sources a key packaging material from three qualified suppliers plus a small internal production capability, with total demand subject to meaningful seasonal and promotional-driven variability. A pure lowest-expected-cost allocation would concentrate the vast majority of volume with the single cheapest supplier. However, portfolio optimization incorporating each supplier's cost variance, capacity limits, and — critically — the correlation between two of the three suppliers who share a common upstream raw material source (meaning a disruption to that shared input affects both suppliers simultaneously) recommends a more diversified allocation: a moderate majority share to the lowest-cost supplier, a meaningful minority share to a higher-cost but uncorrelated supplier as a risk hedge, and a smaller reserved allocation to internal production as a capacity buffer that can flex during a supply disruption. The resulting portfolio shows a modestly higher expected cost than the pure lowest-cost concentration, but a substantially reduced probability of a severe cost or availability shock — a trade-off the company's risk tolerance, established at the executive level, determines is worthwhile.

### Integration with the Broader TCO/Make-or-Buy Analytical Stack

- **Inputs from should-cost and ML cost prediction models**: The expected cost and variance estimates feeding the portfolio optimization should draw on the same independently-derived should-cost estimates discussed under Machine Learning for Cost Prediction, rather than relying solely on supplier-quoted pricing, for the same information-asymmetry reasons relevant to negotiation.
- **Connection to real options**: A diversified sourcing portfolio inherently embeds several of the real options discussed previously — the option to shift volume toward the internal capacity buffer functions as an embedded option to expand or contract Make volume in response to observed supplier performance or demand.
- **Governance requirements**: Given the mathematical complexity and the multiple estimated parameters (expected costs, variances, correlations) involved, portfolio optimization models should be brought under the same model governance and version control discipline as other TCO models, with particular attention to documenting the source and vintage of correlation estimates, which are especially prone to becoming stale.
- **Dashboard and monitoring implications**: The resulting portfolio allocation should be monitored via dashboards tracking actual realized cost and supply performance against the model's assumptions, triggering a re-optimization when actual correlation or variance patterns deviate materially from the model's estimates.

### Common Pitfalls

- **Optimizing for expected cost alone**: Ignoring variance and correlation entirely and defaulting to a pure lowest-expected-cost concentration, which may look optimal under a static analysis but exposes the organization to concentrated risk that a portfolio approach is specifically designed to manage.
- **Underestimating correlation, particularly tail correlation**: Treating supplier risks as independent when they in fact share common exposures (regional, raw material, or macroeconomic), understating the portfolio's true risk during a systemic disruption event.
- **Ignoring capacity and practical implementation constraints**: Producing a mathematically elegant allocation that assumes suppliers can flexibly absorb any volume shift, without validating this against actual supplier capacity commitments and contractual minimums.
- **Treating the optimized allocation as static**: Failing to re-run the optimization as cost, variance, and correlation estimates evolve, allowing the portfolio to drift away from its intended risk-return profile over time without detection.
- **Overfitting model sophistication to data quality**: Deploying a complex multi-stage stochastic program on top of thin, low-quality historical variance and correlation data, producing a result whose apparent mathematical precision is not supported by the underlying data's actual reliability.

**Related Topics**

- Real Options in Sourcing Flexibility
- Machine Learning for Cost Prediction
- Model Governance and Version Control
- Supply Chain Architecture & Tiered Structures (Supplier Diversification)
- Contract Renewal, Rebid, and Insourcing Reviews
- Dashboards and Executive Reporting
- Game Theory in Supplier Negotiations