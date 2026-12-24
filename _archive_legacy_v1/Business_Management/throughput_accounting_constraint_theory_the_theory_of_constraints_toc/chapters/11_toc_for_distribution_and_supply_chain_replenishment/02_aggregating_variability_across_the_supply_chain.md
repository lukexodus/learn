## Aggregating Variability Across the Supply Chain

### The Statistical Basis for Aggregation

Aggregating variability across the supply chain is the quantitative justification underlying pull-based replenishment's central structural claim: that inventory held at a small number of centralized, strategically positioned buffer points can protect the same service level as inventory dispersed across many independent downstream locations, while requiring substantially less total inventory. This relies on a specific statistical property — the variance of a sum of largely independent random variables grows more slowly than the sum of their individual variances — and understanding this property precisely (including where it breaks down) is essential to correctly sizing centralized buffers under TOC Replenishment.

### The Core Statistical Relationship

For $n$ independent demand streams, each with standard deviation $\sigma_i$, the standard deviation of their combined (aggregated) demand is:

$$\sigma_{aggregate} = \sqrt{\sum_{i=1}^{n} \sigma_i^2}$$

This is strictly less than the simple sum $\sum_{i=1}^{n} \sigma_i$ whenever more than one stream is involved, because variances add under independence while standard deviations do not. The practical consequence: required safety stock, which scales with standard deviation (via a service-level multiplier $z$ under a normal-demand assumption), grows sub-linearly as more demand streams are pooled into a single buffer.

$$\text{Safety Stock (pooled)} = z \times \sigma_{aggregate} \quad \ll \quad \sum_{i=1}^{n} \left(z \times \sigma_i\right) = \text{Safety Stock (independent)}$$

### Worked Example: Special Case of Equal, Independent Streams

For $n$ identical, independent demand streams each with standard deviation $\sigma$:

$$\sigma_{aggregate} = \sigma\sqrt{n}$$



$$\text{Independent-stock total} = n\sigma$$



$$\text{Pooling ratio} = \frac{\sigma\sqrt{n}}{n\sigma} = \frac{1}{\sqrt{n}}$$

| Number of Locations ($n$) | Pooling Ratio ($1/\sqrt{n}$) | Effective Safety Stock Reduction |
| --- | --- | --- |
| 2 | 0.707 | ~29% |
| 4 | 0.500 | ~50% |
| 9 | 0.333 | ~67% |
| 16 | 0.250 | ~75% |

This table illustrates why centralizing buffer stock across a larger number of downstream locations produces disproportionately large inventory-reduction benefits as the network grows — the marginal benefit of adding one more location to the pool is largest at small $n$ and diminishes at large $n$, though the aggregate benefit continues to grow.

### Numerical Illustration With Realistic Figures

Five retail locations each sell the same SKU with weekly demand standard deviation of 12 units, targeting a 95% service level ($z \approx 1.645$):

**Independent (push) approach:**

$$\text{Total safety stock} = 5 \times (1.645 \times 12) = 5 \times 19.74 = 98.7 \text{ units}$$

**Pooled (pull/TOC) approach:**

$$\sigma_{aggregate} = 12\sqrt{5} \approx 26.83$$



$$\text{Central buffer} = 1.645 \times 26.83 \approx 44.1 \text{ units}$$

The pooled buffer (≈44 units) achieves the identical 95% service level using roughly 55% less total safety stock than the sum of five independently held safety stocks (≈99 units) — inventory reduction achieved purely through statistical aggregation, with no change to underlying demand, lead time, or service target.

### The Critical Assumption: Independence (or Weak Correlation)

The aggregation benefit depends fundamentally on demand streams being independent or only weakly, non-positively correlated. This assumption requires explicit validation before applying pooled buffer sizing in practice:

$$\sigma_{aggregate}^2 = \sum_{i=1}^{n} \sigma_i^2 + 2\sum_{i<j} \rho_{ij}\sigma_i\sigma_j$$

where $\rho_{ij}$ is the correlation coefficient between demand streams $i$ and $j$. When $\rho_{ij} = 0$ for all pairs, this reduces to the simple sum-of-variances formula above. As positive correlation increases, the aggregation benefit shrinks — in the extreme case of perfect positive correlation ($\rho_{ij} = 1$ for all pairs), $\sigma_{aggregate}$ collapses back to the simple sum $\sum \sigma_i$, and pooling provides no statistical benefit whatsoever.

**Common sources of positive correlation that erode the aggregation benefit:**

- Shared macroeconomic or seasonal demand drivers affecting all locations simultaneously (a holiday surge hitting every retail location at once)
- A common promotional calendar applied uniformly across locations
- Regional demand shocks (weather events, local economic conditions) affecting geographically clustered locations together
- Shared upstream supply disruption inducing correlated stockout-driven demand shifts across locations simultaneously

[Inference] In practice, few real multi-location demand streams are perfectly independent — some positive correlation from shared seasonality or promotional activity is typical — which means the pooling benefit calculated under a strict independence assumption should generally be treated as an upper bound on the achievable reduction rather than a guaranteed figure; correlation should be estimated from historical multi-location sales data before committing to a specific pooled buffer size.

### Diagram: Effect of Correlation on Aggregation Benefit

```mermaid
flowchart TD
    A[Measure historical demand<br/>at each downstream location] --> B[Estimate pairwise correlation<br/>between location demand streams]
    B --> C{Correlation approximately zero<br/>or weakly negative?}
    C -->|Yes| D[Full aggregation benefit applies:<br/>sigma_aggregate = sqrt of sum of variances]
    C -->|Moderate positive correlation| E[Partial aggregation benefit:<br/>include covariance terms in sizing]
    C -->|Strong positive correlation| F[Minimal aggregation benefit:<br/>pooled buffer approaches sum of individual buffers]
    D --> G[Size central buffer using<br/>full pooled formula]
    E --> G
    F --> H[Reconsider centralization strategy;<br/>correlated demand may still<br/>benefit from partial regional pooling]
```

### Partial Pooling and Network Design Implications

Where correlation is significant at the full-network level but weaker within subsets of locations (e.g., locations in different climate regions have low cross-correlation, but locations within the same region are highly correlated with each other), a **partial pooling** strategy — regional buffers rather than either fully centralized or fully distributed — can capture much of the aggregation benefit while respecting genuine correlation structure and, critically, keeping replenishment lead time to each downstream location short enough for the pull mechanism to remain responsive. This reflects the standard TOC Replenishment network-design trade-off:

$$\text{Aggregation benefit} \uparrow \text{ as buffer count} \downarrow \quad \text{vs.} \quad \text{Replenishment lead time} \uparrow \text{ as buffer count} \downarrow \text{ (fewer, more distant buffers)}$$

Fully centralizing into a single national or global buffer maximizes the statistical aggregation benefit but typically increases the physical distance (and therefore lead time) from buffer to point of consumption, which works against pull-based replenishment's requirement for short, frequent, responsive replenishment cycles. Regional intermediate buffers are a common compromise, pooling enough locations to capture most of the diminishing-returns aggregation curve (per the $1/\sqrt{n}$ table above) while keeping replenishment lead time acceptably short.

### Interaction With Dynamic Buffer Sizing

Once a pooled buffer's initial size is established using aggregate variability calculations, it remains subject to the same ongoing recalibration discipline as any other TOC buffer: observed buffer-zone completion distribution (green/yellow/red) should be tracked over time, and buffer size trimmed or increased using the trim-and-recover method exactly as with a production constraint buffer or order/throughput buffer, since the initial aggregate-variability calculation is a starting estimate, not a permanently fixed value — actual correlation and demand variability should be allowed to reveal themselves empirically and adjust the buffer accordingly.

### Related Topics

- Pull Based Replenishment versus Forecast Based Push
- Dynamic Buffer Sizing Over Time
- Buffer Zones Red Yellow and Green
- Aligning non constraint resources to the constraint pace
- Capacity versus demand analysis techniques