## Safety Stock and Service Level Costs


### Overview

Safety stock is a buffer inventory held above expected demand during lead time, sized to absorb demand and lead-time variability while meeting a target service level. Within Total Cost of Ownership (TCO) and Make-or-Buy analysis, safety stock represents a direct financial cost of uncertainty in the "buy" pathway: it converts a probabilistic risk (stockout) into a quantified carrying cost, allowing that risk to be compared numerically against alternative sourcing strategies (e.g., a "make" option with tighter internal lead-time control).

### Why Safety Stock Exists

**Key Points**

- Under deterministic assumptions (as in the classic Economic Order Quantity model), demand and lead time are known constants and no buffer is needed — replenishment arrives exactly when stock hits zero.
- Real systems have variability in daily demand, lead time duration, or both; safety stock exists to cover the risk that actual demand during lead time exceeds the forecasted average before the next order arrives.
- The Reorder Point (ROP) is the trigger level combining expected lead-time demand and the safety stock buffer.

### Core Safety Stock Formula

The most widely used formulation assumes demand during lead time is normally distributed:

$$SS = Z \times \sigma_{dLT}$$

Where:

- $Z$ = service level factor (z-score from the standard normal distribution corresponding to the desired cycle service level)
- $\sigma_{dLT}$ = standard deviation of demand during lead time

When both demand and lead time vary independently, $\sigma_{dLT}$ combines both sources of variance:

$$\sigma_{dLT} = \sqrt{L \times \sigma_d^2 + \bar{d}^2 \times \sigma_L^2}$$

Where:

- $\bar{d}$ = average daily (or periodic) demand
- $\sigma_d$ = standard deviation of daily demand
- $L$ = average lead time
- $\sigma_L$ = standard deviation of lead time

This combined-variance form is standard in inventory theory; when lead time is constant ($\sigma_L = 0$), it collapses to $\sigma_{dLT} = \sigma_d\sqrt{L}$.

**Example**

A procurement stream for document scanning consumables has:

- Average daily demand $\bar{d} = 40$ units
- Daily demand std dev $\sigma_d = 8$ units
- Average lead time $L = 10$ days
- Lead time std dev $\sigma_L = 2$ days
- Target service level: 95% ($Z = 1.645$)

$$\sigma_{dLT} = \sqrt{10 \times 8^2 + 40^2 \times 2^2} = \sqrt{640 + 6400} = \sqrt{7040} \approx 83.9$$



$$SS = 1.645 \times 83.9 \approx 138 \text{ units}$$



$$ROP = (\bar{d} \times L) + SS = 400 + 138 = 538 \text{ units}$$

Note that lead-time variability ($\sigma_L^2$ term contributes 6400) dominates demand variability (640) in this example — a common pattern that shows why supplier lead-time reliability often matters more than demand forecasting accuracy for safety stock sizing.

### Service Level Definitions

**Key Points**

- **Cycle Service Level (CSL)**: probability of *not* stocking out during a single replenishment cycle. This is what the $Z$-score in the formula above directly targets.
- **Fill Rate**: percentage of *units* of demand satisfied immediately from stock, across all cycles. Fill rate is typically higher than CSL for the same safety stock level, because a stockout event doesn't mean all demand in that cycle goes unfilled.
- These two metrics are frequently conflated but are mathematically distinct; converting between them requires the loss function of the demand distribution, not a simple lookup.

| Service Level (CSL) | Z-score |
| --- | --- |
| 50% | 0.00 |
| 80% | 0.84 |
| 90% | 1.28 |
| 95% | 1.645 |
| 97.5% | 1.96 |
| 99% | 2.33 |
| 99.9% | 3.09 |

### Cost Structure of Safety Stock

**Key Points**

- Safety stock carrying cost is a direct annual cost: $C_{SS} = SS \times H$, where $H$ is the annual holding cost per unit (capital cost, storage, insurance, obsolescence risk — the same fully loaded rate used in EOQ).
- This cost must be weighed against **stockout cost**, which includes lost sales margin, expedited replenishment freight, contractual penalties, or — in a government service context — service delivery delays and constituent-facing SLA breaches.
- The relationship between service level and safety stock cost is **nonlinear and convex**: because $Z$ grows disproportionately as CSL approaches 100% (see table above), each additional percentage point of service level near the top costs progressively more inventory investment.

$$TC_{SS}(Z) = \underbrace{Z\sigma_{dLT}H}_{\text{holding cost of buffer}} + \underbrace{D \times (1-CSL(Z)) \times \pi}_{\text{expected stockout cost}}$$

Where $\pi$ is the stockout cost per unit short and $D$ is annual demand. The service level that minimizes $TC_{SS}$ is the **economically optimal service level**, found by solving:

$$\Phi(Z^*) = \frac{D\pi}{D\pi + H \times Q}$$

This is the **critical ratio** (newsvendor-style formulation), where $\Phi$ is the standard normal CDF — a direct extension of the newsvendor model into the reorder-point context. [Inference] In practice, many organizations set service level targets by policy or contractual SLA rather than solving this optimization explicitly, since estimating $\pi$ (true stockout cost) accurately is often harder than estimating $H$.

### Marginal Cost of Service Level (Diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
<title>Safety Stock Cost vs Service Level (svg_diagram)</title>
<rect x="0" y="0" width="700" height="420" fill="#ffffff" />
<line x1="60" y1="360" x2="660" y2="360" stroke="#333" stroke-width="2" />
<line x1="60" y1="360" x2="60" y2="30" stroke="#333" stroke-width="2" />
<text x="360" y="400" font-size="14" text-anchor="middle">Cycle Service Level (%)</text>
<text x="20" y="200" font-size="14" text-anchor="middle" transform="rotate(-90 20,200)">Safety Stock Cost ($)</text>
<path d="M 80,350 C 300,340 480,290 580,190 C 620,140 640,90 650,50" fill="none" stroke="#b2182b" stroke-width="3" />
<line x1="80" y1="360" x2="80" y2="370" stroke="#333" />
<text x="80" y="385" font-size="11" text-anchor="middle">50%</text>
<line x1="360" y1="360" x2="360" y2="370" stroke="#333" />
<text x="360" y="385" font-size="11" text-anchor="middle">90%</text>
<line x1="520" y1="360" x2="520" y2="370" stroke="#333" />
<text x="520" y="385" font-size="11" text-anchor="middle">95%</text>
<line x1="620" y1="360" x2="620" y2="370" stroke="#333" />
<text x="620" y="385" font-size="11" text-anchor="middle">99%</text>
<line x1="650" y1="360" x2="650" y2="370" stroke="#333" />
<text x="650" y="385" font-size="11" text-anchor="middle">99.9%</text>

<text x="450" y="120" font-size="13" fill="`#b2182b`" font-weight="bold">Cost accelerates sharply</text>

<text x="450" y="140" font-size="13" fill="`#b2182b`" font-weight="bold">near very high service levels</text>

</svg>

### Safety Stock Under Non-Normal Demand

**Key Points**

- The normal-distribution formula assumes symmetric, continuous demand; it becomes unreliable for slow-moving or intermittent-demand items (frequent zero-demand periods with occasional spikes), which is common for spare parts or low-volume specialized goods.
- For intermittent demand, methods such as the **Poisson distribution** (for low-volume count data) or empirical percentile-based safety stock (using historical demand distribution directly rather than assuming normality) are standard alternatives.
- [Inference] Applying the normal-distribution safety stock formula to highly intermittent or lumpy demand tends to understate required buffer stock, since the normal distribution underestimates the probability of demand spikes in right-skewed distributions — this is a widely recognized limitation in inventory theory rather than a claim about any specific dataset.

### Safety Stock in Periodic Review Systems

**Key Points**

- In continuous review (s, Q) systems, safety stock only needs to cover variability during lead time $L$, since inventory position is monitored continuously and an order fires the instant the reorder point is crossed.
- In periodic review (R, S) systems, safety stock must cover variability across the **review period plus lead time** ($R + L$), because demand can vary during the wait until the next review, not just during the supplier's lead time.

$$SS_{periodic} = Z \times \sigma_d \times \sqrt{R + L}$$

This produces materially higher safety stock than the continuous-review formula for the same service level, since $R + L > L$ — a direct structural cost of choosing periodic review (e.g., weekly ordering cycles) over continuous monitoring.

### Decision Logic for Sizing Safety Stock

```mermaid
flowchart TD
    A[Determine target service level: CSL or Fill Rate] --> B{Demand pattern}
    B -->|Normally distributed, continuous| C[Use Z * sigma_dLT formula]
    B -->|Intermittent/lumpy demand| D[Use Poisson or empirical percentile method]
    C --> E{Review policy}
    D --> E
    E -->|Continuous review s,Q| F[Safety stock covers Lead Time only]
    E -->|Periodic review R,S| G[Safety stock covers Review Period + Lead Time]
    F --> H[Compute carrying cost of SS]
    G --> H
    H --> I{Carrying cost vs stockout cost balanced?}
    I -->|No, over-covered| J[Lower Z, reduce buffer]
    I -->|No, under-covered| K[Raise Z, increase buffer]
    I -->|Yes| L[Finalize Safety Stock Policy]
```

### Integration with TCO and Make-or-Buy

**Key Points**

- Safety stock cost is an often-underestimated component of the "buy" side TCO: a supplier with a low unit price but long, variable lead time can require substantially more safety stock investment than a higher-priced supplier with short, reliable lead time — this trade-off should be quantified explicitly rather than left implicit in a unit-price comparison.
- In Make-or-Buy analysis, an internal "make" option often has shorter and more controllable/predictable lead time, directly reducing $\sigma_L$ and therefore $\sigma_{dLT}$ and required safety stock — this is a legitimate quantifiable advantage to include in the internal-production cost case, not just a qualitative point.
- Supplier reliability metrics (on-time delivery variance, historical lead-time data) should feed directly into $\sigma_L$ estimation; treating supplier lead time as a fixed constant when it is not systematically understates true landed cost of the buy option.

**Conclusion**

Safety stock quantifies the financial cost of protecting against demand and lead-time uncertainty, converting an abstract risk of stockout into a carrying-cost figure that can be compared directly against the cost of that risk materializing. Because the relationship between service level and safety stock investment is convex, service level targets should be set deliberately — ideally via a cost-balancing critical ratio — rather than defaulted to a round-number target like 95% or 99%. In TCO and Make-or-Buy contexts, safety stock cost is a key differentiator between sourcing options with different lead-time reliability profiles, and omitting it from the comparison biases the analysis toward whichever option has the most optimistic (and often untested) lead-time assumptions.

**Related Topics**

- Reorder Point (ROP) and Continuous Review (s, Q) Systems
- Newsvendor Model and Critical Ratio Optimization
- Periodic Review Inventory Policies (R, S)
- Supplier Lead-Time Variability and Reliability Scoring
- Intermittent Demand Forecasting (Croston's Method)
- Multi-Echelon Safety Stock Optimization
- Total Holding Cost Rate Derivation for TCO Models