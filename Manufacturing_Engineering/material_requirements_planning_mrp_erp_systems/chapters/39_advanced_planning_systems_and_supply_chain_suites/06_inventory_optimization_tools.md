## Inventory Optimization Tools

### Overview

Inventory Optimization tools determine the right quantity and placement of inventory across a supply network to meet target service levels at minimum cost. They move beyond static reorder-point logic to explicitly model demand variability, lead-time variability, and network structure — answering not just "how much" but "where" inventory should be held.

**Key Points**

- Inventory optimization is distinct from simple safety stock calculation — it typically operates network-wide (multi-echelon) rather than at a single node in isolation
- The core trade-off is always service level vs. inventory carrying cost; optimization tools make this trade-off explicit and quantifiable rather than a matter of planner intuition
- Modern tools increasingly incorporate stochastic simulation (Monte Carlo) alongside closed-form statistical formulas, especially for complex, non-normal demand patterns

### The Core Trade-off

```mermaid
flowchart LR
    A[Higher Safety Stock] --> B[Higher Service Level]
    A --> C[Higher Carrying Cost]
    D[Lower Safety Stock] --> E[Lower Carrying Cost]
    D --> F[Higher Stockout Risk]
    B --> G[Optimization: Find Efficient Frontier]
    C --> G
    E --> G
    F --> G
```

The "efficient frontier" concept — familiar from portfolio theory — applies directly: for any given inventory investment level, there is a maximum achievable service level, and optimization tools seek to identify the inventory policy that sits on that frontier rather than below it.

### Safety Stock Calculation Foundations

#### Single-Item, Single-Location (Base Case)

$$SS = z \cdot \sigma_{LT}$$

Where $z$ is the safety factor corresponding to the target service level (from the standard normal distribution) and $\sigma_{LT}$ is the standard deviation of demand during lead time.

When both demand and lead time vary independently:

$$\sigma_{LT} = \sqrt{L \cdot \sigma_D^2 + \bar{D}^2 \cdot \sigma_L^2}$$

Where $L$ is average lead time, $\bar{D}$ is average demand, $\sigma_D$ is demand standard deviation, and $\sigma_L$ is lead-time standard deviation.

**Example**

If average daily demand is 100 units ($\sigma_D = 20$), average lead time is 7 days ($\sigma_L = 1.5$ days), and the target service level requires $z = 1.65$ (95%):

$$\sigma_{LT} = \sqrt{7 \cdot 20^2 + 100^2 \cdot 1.5^2} = \sqrt{2800 + 22500} \approx 159.1$$



$$SS = 1.65 \times 159.1 \approx 263 \text{ units}$$

#### Service Level Definitions

| Metric | Definition |
| --- | --- |
| Cycle Service Level (CSL) | Probability of *not* stocking out during a replenishment cycle |
| Fill Rate | Percentage of demand units satisfied immediately from stock |
| Ready Rate | Percentage of *time* an item is in stock (continuous review context) |

**Key Points**

- These metrics are not interchangeable — a 95% cycle service level does not imply a 95% fill rate, since fill rate also depends on the *magnitude* of shortfall when stockouts occur, not just their frequency
- Optimization tools must be configured against the specific metric the business actually cares about, since targeting the wrong one systematically over- or under-stocks

### Multi-Echelon Inventory Optimization (MEIO)

MEIO extends safety stock logic across the full network, recognizing that inventory decisions at one echelon affect requirements at connected echelons.

**Key Points**

- **Risk Pooling**: holding safety stock centrally (e.g., at a regional DC serving multiple downstream locations) reduces total required safety stock versus holding it independently at each downstream location, because aggregated demand variability is proportionally lower than the sum of individual variabilities
- **Guaranteed Service Model**: assumes each node commits to a guaranteed replenishment time to downstream nodes, and optimization finds the safety stock placement minimizing total cost while honoring those commitments
- **Stochastic Service Model**: instead of guaranteed times, models actual probabilistic replenishment lead times, generally more realistic but computationally harder to solve at scale [Inference — the relative prevalence of each model in commercial tools is not something I can verify precisely without documentation review, but guaranteed-service models are more commonly implemented due to tractability]

$$\sigma_{\text{pooled}} = \sqrt{\sum_{i=1}^{n} \sigma_i^2 + 2\sum_{i<j} \rho_{ij}\sigma_i\sigma_j}$$

Where $\sigma_i$ is the demand variability at node $i$ and $\rho_{ij}$ is the demand correlation between nodes $i$ and $j$. When demand is uncorrelated ($\rho_{ij} = 0$), pooled variability grows with the square root of the number of nodes rather than linearly — the mathematical basis of the risk-pooling benefit.

#### Diagram: Risk Pooling Effect (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300">
<text x="360" y="22" text-anchor="middle" font-size="16" font-weight="bold">Risk Pooling Effect (svg_diagram)</text>

<text x="150" y="50" text-anchor="middle" font-size="12" font-weight="bold">Decentralized (No Pooling)</text>

<rect x="40" y="70" width="80" height="60" rx="5" fill="`#fecaca`" stroke="`#dc2626`" />

<text x="80" y="105" text-anchor="middle" font-size="10">DC A</text>

<text x="80" y="120" text-anchor="middle" font-size="9">SS=150</text>

<rect x="140" y="70" width="80" height="60" rx="5" fill="`#fecaca`" stroke="`#dc2626`" />

<text x="180" y="105" text-anchor="middle" font-size="10">DC B</text>

<text x="180" y="120" text-anchor="middle" font-size="9">SS=150</text>

<text x="150" y="160" text-anchor="middle" font-size="12" font-weight="bold">Total SS = 300</text>

<text x="550" y="50" text-anchor="middle" font-size="12" font-weight="bold">Centralized (Pooled)</text>

<rect x="480" y="70" width="140" height="60" rx="5" fill="`#bbf7d0`" stroke="`#16a34a`" />

<text x="550" y="105" text-anchor="middle" font-size="10">Regional DC</text>

<text x="550" y="120" text-anchor="middle" font-size="9">SS≈212</text>

<text x="550" y="160" text-anchor="middle" font-size="12" font-weight="bold">Total SS ≈ 212</text>

<line x1="260" y1="100" x2="380" y2="100" stroke="#333" stroke-width="2" marker-end="url(#arrx)" />
<text x="320" y="90" text-anchor="middle" font-size="10">Consolidate</text>
<rect x="40" y="200" width="640" height="70" rx="5" fill="#f9fafb" stroke="#9ca3af" />
<text x="360" y="225" text-anchor="middle" font-size="11" font-weight="bold">Net Effect: ~29% reduction in required safety stock</text>
<text x="360" y="245" text-anchor="middle" font-size="10">(assuming uncorrelated demand between DC A and DC B)</text>
</svg>

### Demand Classification for Inventory Policy

Not all items warrant the same optimization treatment — classification drives differentiated policy:

| Classification | Basis | Typical Policy |
| --- | --- | --- |
| ABC Analysis | Value/volume contribution (Pareto) | Tight control (A), moderate (B), simplified (C) |
| XYZ Analysis | Demand variability (coefficient of variation) | Statistical methods (X, low variability) vs. judgment/buffer-heavy (Z, high variability) |
| ABC-XYZ Combined | Cross-tabulation of both | Differentiated review frequency and safety stock methodology per cell |

$$CV = \frac{\sigma_D}{\bar{D}}$$

The coefficient of variation determines whether classical normal-distribution-based safety stock formulas are appropriate (low CV, smooth demand) or whether intermittent-demand methods (Croston's, bootstrapping) are needed (high CV, lumpy demand).

### Optimization Techniques

#### Closed-Form Statistical Methods

Fast, analytically solvable formulas (as shown above) — suitable for high-volume, relatively normal demand patterns where computational speed matters more than capturing complex distributional nuance.

#### Monte Carlo Simulation

For non-normal demand, correlated multi-echelon networks, or complex policy evaluation, simulation generates many random demand/lead-time scenarios and evaluates inventory policy performance empirically rather than analytically.

```mermaid
flowchart TD
    A[Define Demand & Lead-Time Distributions] --> B[Generate N Random Scenarios]
    B --> C[Simulate Inventory Policy Across Each Scenario]
    C --> D[Measure Resulting Service Level & Cost per Scenario]
    D --> E[Aggregate Results Across All Scenarios]
    E --> F{Meets Target Service Level?}
    F -->|No| G[Adjust Safety Stock Parameter]
    G --> B
    F -->|Yes| H[Adopt Policy]
```

**Key Points**

- Monte Carlo approaches trade computational cost for flexibility — they can model virtually any demand/lead-time distribution shape and any policy logic, at the expense of requiring many simulation iterations for statistically stable results
- Increasingly used for high-value or highly variable SKUs where closed-form normality assumptions would materially misstate risk

#### Optimization Under Multiple Objectives

Some tools frame inventory placement as a formal optimization problem minimizing total cost (holding + stockout + obsolescence) subject to a service-level constraint, rather than simply calculating safety stock from a fixed service target:

$$\min \left( c_h \cdot SS + c_s \cdot E[\text{Shortage}] \right) \quad \text{s.t.} \quad P(\text{Stockout}) \leq (1 - \text{TargetCSL})$$

### Reorder Point and Order-Up-To Policies

Inventory optimization tools typically calculate the parameters feeding standard replenishment policies:

| Policy | Formula | Use Case |
| --- | --- | --- |
| Reorder Point (ROP) | $ROP = \bar{D} \cdot L + SS$ | Continuous review systems |
| Order-Up-To Level (Base Stock) | $S = \bar{D} \cdot (L + R) + SS$ | Periodic review systems (review period $R$) |
| (s, S) Policy | Order up to $S$ when inventory falls to or below $s$ | Hybrid continuous/periodic systems |

### Special Considerations: Intermittent and Slow-Moving Demand

Standard normal-distribution safety stock formulas break down for items with sparse, irregular demand (common in spare parts, service parts networks):

- **Croston's Method / Syntetos-Boylan Approximation (SBA)**: separately models demand *size* and demand *interval*, rather than treating each period's demand as continuously distributed
- **Bootstrapping**: resamples historical demand observations directly to build an empirical distribution, avoiding parametric assumptions entirely
- **Poisson/Negative Binomial Models**: appropriate when demand is count-based and low-volume (e.g., 0-3 units per period)

### Obsolescence and Excess Inventory Management

Inventory optimization tools also flag excess and at-risk inventory, not just calculate replenishment targets:

- **Excess Inventory Identification**: on-hand quantity substantially exceeding calculated optimal target, flagged for redistribution, markdown, or write-off consideration
- **Slow-Mover/Obsolescence Risk Scoring**: combines demand trend decline, product lifecycle stage, and shelf-life/technical obsolescence risk into a prioritized action list

### Integration Points

```mermaid
flowchart LR
    Demand[Demand Planning: Forecast & Variability] --> IO[Inventory Optimization Engine]
    Supply[Supply Planning: Lead Time Data] --> IO
    Network[Network Model: Echelon Structure] --> IO
    IO --> ERP[ERP: Reorder Points, Safety Stock Parameters]
    IO --> SNP[Supply Network Planning: Target Inventory Levels]
```

**Key Points**

- Consumes demand variability from demand planning and lead-time variability/network structure from supply planning and master data
- Publishes calculated safety stock, reorder points, and target inventory levels back to ERP (for MRP execution) and SNP (as planning targets)
- Requires periodic recalculation as demand patterns, lead times, and network structure evolve — static, "set once" safety stock parameters degrade in relevance over time

### Common Implementation Pitfalls

- **Misapplying normal-distribution formulas to lumpy demand**: using standard $z \cdot \sigma_{LT}$ formulas on intermittent-demand SKUs systematically understates required buffer, since the normal approximation doesn't fit sparse, skewed demand well
- **Ignoring lead-time variability**: focusing only on demand variability while treating supplier lead time as a fixed constant significantly understates true safety stock requirements in volatile supply environments
- **Static parameters**: calculating safety stock once at implementation and failing to periodically refresh as demand and supply conditions change
- **Wrong service-level metric**: optimizing for cycle service level when the business actually measures fill rate (or vice versa) produces a policy that doesn't achieve the KPI leadership actually tracks
- **Ignoring risk pooling opportunities**: maintaining decentralized safety stock policies without evaluating whether centralization or partial pooling could reduce total inventory investment

### Best Practices

- Classify items (ABC-XYZ) before choosing a calculation method — one-size-fits-all safety stock formulas misallocate effort and risk
- Explicitly define which service-level metric matters to the business before configuring the optimization target
- Recalculate safety stock and reorder point parameters on a regular cadence, not just at initial implementation
- Evaluate multi-echelon risk-pooling opportunities before assuming decentralized stocking is the only option
- Use simulation-based approaches for high-value or highly variable items where the cost of a wrong parametric assumption is significant

**Next Steps**

- Multi-Echelon Inventory Optimization (MEIO) Modeling in Depth
- Demand Classification: ABC-XYZ Analysis Methodology
- Intermittent Demand Forecasting (Croston's, SBA, Bootstrapping)
- Guaranteed Service Model vs. Stochastic Service Model in MEIO
- Excess and Obsolete Inventory Risk Scoring
- Reorder Point and Periodic Review Policy Design