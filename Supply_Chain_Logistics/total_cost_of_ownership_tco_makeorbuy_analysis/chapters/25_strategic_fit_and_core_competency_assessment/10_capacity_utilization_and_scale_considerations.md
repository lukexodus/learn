## Capacity Utilization and Scale Considerations


### Overview

Capacity Utilization and Scale Considerations examine how the volume and consistency of demand for an activity affect the relative economics of insourcing versus outsourcing. Even an activity that is strategically differentiating, IP-sensitive, and well-served by a healthy supplier market may still favor a buy decision if internal demand volume is too low, too volatile, or too seasonal to justify the fixed-cost investment required to build and maintain dedicated internal capacity. Conversely, an activity that appears commodity-like in nature may justify insourcing once volume reaches a scale where internal unit economics outperform vendor pricing.

This dimension is central to Total Cost of Ownership (TCO) analysis because capacity and scale determine whether fixed costs (of building internal capability) or variable costs (of paying per-unit vendor pricing) dominate the total cost equation — and that balance shifts as volume changes over time.

### Key Points

- **Fixed vs. variable cost structures** differ fundamentally between insourcing (typically fixed-cost-heavy: salaries, infrastructure, tooling) and outsourcing (typically variable-cost-heavy: per-unit, per-seat, or usage-based vendor pricing).
- **Break-even volume** is the threshold demand level at which insourcing's fixed cost is fully offset by savings versus outsourcing's variable cost; below this threshold, buy is generally more economical, and above it, make becomes more economical.
- **Demand volatility** matters as much as demand level — even high average volume with high variance can favor outsourcing, since internal capacity must be sized for peak demand (creating idle cost in troughs) unless a flexible internal staffing model is feasible.
- **Economies of scale** available to specialized vendors (who aggregate demand across many clients) can outperform even large internal operations, particularly for infrastructure-heavy or highly standardized activities.
- **Diseconomies of scale** can also apply — an internal team stretched across too many activities without sufficient focused volume in any one may underperform a specialized vendor concentrated solely on that activity.

### Break-Even Analysis Model

The foundational quantitative tool for this assessment is break-even volume analysis:

$$V_{BE} = \frac{FC_{internal}}{VC_{external} - VC_{internal}}$$

Where:

- $V_{BE}$ = break-even volume (units of activity per period)
- $FC_{internal}$ = fixed cost of building and maintaining internal capacity (salaries, tooling, infrastructure amortization)
- $VC_{external}$ = variable cost per unit when outsourced (vendor per-unit price)
- $VC_{internal}$ = variable cost per unit when performed internally (marginal cost beyond fixed capacity, e.g., consumables, incremental compute)

Total cost curves can be expressed as:

$$TC_{internal}(V) = FC_{internal} + VC_{internal} \cdot V$$



$$TC_{external}(V) = VC_{external} \cdot V$$

Insourcing becomes the lower-total-cost option when $V > V_{BE}$, since the internal fixed cost is amortized across a larger volume base, driving down internal cost-per-unit below the vendor's variable rate.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 400" font-family="Arial, sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Break-Even Volume: Make vs Buy Cost Curves (svg_diagram)</text>
<line x1="80" y1="350" x2="80" y2="60" stroke="#333" stroke-width="2" />
<line x1="80" y1="350" x2="540" y2="350" stroke="#333" stroke-width="2" />
<text x="25" y="210" font-size="13" transform="rotate(-90 25,210)" text-anchor="middle">Total Cost</text>
<text x="310" y="380" font-size="13" text-anchor="middle">Volume (V)</text>

<line x1="80" y1="350" x2="540" y2="100" stroke="#c0392b" stroke-width="2.5" />
<text x="500" y="90" font-size="11" fill="#c0392b">Buy (variable cost only)</text>

<line x1="80" y1="230" x2="540" y2="150" stroke="#1a7f37" stroke-width="2.5" />
<text x="500" y="140" font-size="11" fill="#1a7f37">Make (fixed + variable)</text>

<line x1="80" y1="350" x2="80" y2="230" stroke="#1a7f37" stroke-width="1" stroke-dasharray="3,3" />
<text x="30" y="290" font-size="10" fill="#1a7f37">FC internal</text>

<circle cx="255" cy="182" r="6" fill="#000" />
<line x1="255" y1="182" x2="255" y2="350" stroke="#000" stroke-dasharray="4,3" />
<text x="255" y="368" font-size="11" font-weight="bold" text-anchor="middle">V(BE)</text>
<text x="255" y="165" font-size="10" text-anchor="middle">Break-even point</text>
</svg>

### Demand Volatility and Peak-Load Considerations

Beyond average volume, the *shape* of demand over time materially affects sourcing economics:

| Demand Pattern | Insourcing Implication | Outsourcing Implication |
| --- | --- | --- |
| Stable, high volume | Favorable — fixed cost fully utilized, predictable ROI | Vendor variable pricing forgoes potential internal scale economies |
| Stable, low volume | Unfavorable — fixed cost poorly amortized | Favorable — pay only for actual low usage |
| Volatile/seasonal, high peak | Unfavorable unless flexible staffing/elastic infrastructure available — capacity sized for peak sits idle in troughs | Favorable — vendor absorbs peak-load variability across its broader client base |
| Growing/uncertain trajectory | Risky — committing fixed cost before demand is proven | Favorable initially — preserves flexibility to insource later once volume is confirmed |

A useful supplementary metric is the **coefficient of variation** of demand:

$$CV = \frac{\sigma_V}{\mu_V}$$

Where $\sigma_V$ is the standard deviation of period-over-period volume and $\mu_V$ is the mean volume. Higher $CV$ values indicate greater demand volatility, generally strengthening the case for outsourcing even when average volume exceeds the nominal break-even threshold, since internal capacity cannot be costlessly scaled up and down to match variable demand.

### Worked Example: Government Document Management System

Applying capacity and scale analysis to sourcing decisions for a records/workflow platform serving a local government unit:

- **Document storage infrastructure**: Demand (storage volume, request throughput) is relatively steady with gradual growth and predictable seasonal peaks (e.g., tax season, election periods) rather than sharp volatility. Given the LGU's scale, internal fixed costs to build equivalent redundancy, backup, and scaling infrastructure would almost certainly exceed commodity cloud storage's variable pricing, since cloud providers aggregate demand across vastly larger volumes to achieve economies of scale no single municipality could replicate. Recommendation: buy, regardless of otherwise-commodity classification confirmation — scale economics reinforce the same conclusion reached via market analysis.
- **Workflow/approval routing engine (differentiating, per earlier classification)**: Even though this activity is strategically differentiating and best suited to insourcing on strategic-fit grounds, capacity analysis should confirm the LGU has sufficient *ongoing* development and maintenance volume (regulatory changes, feature requests, bug fixes) to justify a dedicated internal team rather than a fixed cost sitting mostly idle between infrequent change requests. If actual change volume is low and infrequent, a hybrid model — a small internal team supplemented by an on-demand contractor arrangement for infrequent major changes — may better match capacity to actual demand than a full-time dedicated team.
- **PDF processing/OCR for scanned document intake**: Volume likely varies significantly with intake batches (e.g., digitizing historical archives in bursts versus steady-state new document processing). High demand volatility ($CV$ likely elevated) strengthens the case for a usage-based buy decision (managed OCR API) over building dedicated internal processing infrastructure sized for peak archival digitization events that occur infrequently.
- **Citizen-facing search infrastructure**: Usage scales with citizen adoption and public awareness campaigns, which may be lumpy (spikes around public announcements) rather than smooth. This volatility favors an elastic, buy-based hosting/search infrastructure (e.g., managed search service with auto-scaling) over fixed internal capacity sized for peak load.

### Common Pitfalls

- **Using average volume without examining variance** — a break-even calculation based solely on mean demand can mask the real cost of peak-load capacity that sits idle most of the time.
- **Ignoring capacity flexibility options** — assuming internal capacity must be fixed and immovable, when hybrid models (core internal team plus flexible contractor surge capacity) can better match variable internal fixed costs to actual demand shape.
- **Static break-even assumptions** — failing to revisit the calculation as volume grows or vendor pricing changes; an activity correctly bought at low volume may cross the break-even threshold as the organization scales.
- **Conflating strategic importance with capacity justification** — an activity correctly classified as differentiating can still be poorly served by a full-scale dedicated internal team if actual ongoing volume doesn't support it; strategic fit and capacity/scale are separate, complementary tests that must both be satisfied.

### Mermaid Diagram: Capacity and Scale Decision Flow

```mermaid
flowchart TD
    A[Estimate Expected Volume and Demand Pattern] --> B[Calculate Break-Even Volume]
    B --> C{Actual/Projected Volume Above Break-Even?}
    C -- No --> D[Favor Buy: fixed cost not justified by volume]
    C -- Yes --> E{Demand Volatility (CV) High?}
    E -- Yes --> F[Consider Hybrid: core internal capacity + flexible surge sourcing]
    E -- No --> G[Favor Make: stable volume supports fixed internal investment]
    D --> H[Reassess periodically as volume grows]
    F --> H
    G --> H
```

### Conclusion

Capacity Utilization and Scale Considerations provide the quantitative volume-based check that complements the qualitative strategic-fit assessments covered elsewhere in this chapter. An activity can be strategically differentiating, IP-sensitive, and well-supported by supplier market analysis, yet still be poorly suited to full internal insourcing if actual demand volume and volatility do not support amortizing the fixed cost of dedicated internal capacity. Incorporating break-even volume analysis and demand volatility metrics into the TCO model ensures sourcing decisions are grounded not only in strategic intent but in the realistic economics of the organization's actual scale of operation — and that these calculations are revisited as volume evolves over time.

**Related Topics**

- Differentiating vs Commodity Activities (Prerequisite Classification)
- Supply Market Analysis and Supplier Landscape
- Break-Even Analysis and Fixed vs Variable Cost Modeling
- Elastic and Auto-Scaling Infrastructure Economics
- Hybrid Sourcing Models (Core Team Plus Flexible Surge Capacity)
- Demand Forecasting and Volatility Measurement Techniques