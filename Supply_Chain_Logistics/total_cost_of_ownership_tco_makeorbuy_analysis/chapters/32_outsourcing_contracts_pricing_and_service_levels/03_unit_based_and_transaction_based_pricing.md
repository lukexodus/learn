## Unit Based and Transaction Based Pricing

### Definition and Purpose

**Unit-Based Pricing** and **Transaction-Based Pricing** are outsourcing contract pricing models in which the vendor is compensated according to a discrete, countable unit of output or activity, rather than by input hours (Time and Materials) or a lump-sum deliverable (Fixed Price). The buyer pays a pre-agreed rate multiplied by the volume of units actually consumed or transacted.

- **Unit-Based Pricing**: Price is tied to a defined unit of work product or output (e.g., price per invoice processed, price per ticket resolved, price per line of code tested, price per square foot cleaned).
- **Transaction-Based Pricing**: A specific subcategory of unit pricing where the unit is explicitly a discrete business transaction (e.g., price per payroll run, price per claims adjudication, price per API call, price per order fulfilled).

Both models directly link vendor compensation to measurable business activity, which aligns cost with actual consumption and is a foundational pricing structure for Business Process Outsourcing (BPO), IT infrastructure services, and transactional back-office functions.

### Key Points

- **Variable cost structure**: Total spend scales linearly (or near-linearly) with volume, converting what might otherwise be a largely fixed vendor cost base into a variable cost from the buyer's perspective — a key lever in TCO models for demand-fluctuating processes.
- **Requires well-defined, countable units**: The model only works when the unit of measure is unambiguous, auditable, and not easily gamed (e.g., "per ticket resolved" requires a clear definition of "resolved").
- **Volume tiering is common**: Rates frequently decrease at higher volume bands (tiered/blended pricing), incentivizing consolidation of volume with a single vendor.
- **Distinct from Time and Materials**: T&M pays for input effort (hours); unit-based pricing pays for output/outcome units, shifting productivity risk to the vendor — a vendor that resolves tickets inefficiently absorbs the cost of that inefficiency rather than billing more hours for it.
- **Common pairing with SLAs**: Unit rates are often coupled with service level agreements (e.g., resolution time, accuracy rate) to prevent the vendor from optimizing purely for volume/speed at the expense of quality.

### Pricing Mechanics

$$\text{Total Cost} = \sum_{k} u_k \cdot r_k$$

where $u_k$ is the volume of units consumed in tier or category $k$, and $r_k$ is the contracted rate for that tier/category.

**Tiered volume example:**

$$r(u) = \begin{cases}
r_1 & \text{if } u \leq T_1 \\
r_2 & \text{if } T_1 < u \leq T_2 \\
r_3 & \text{if } u > T_2
\end{cases}$$

where $T_1, T_2$ are volume thresholds and $r_1 > r_2 > r_3$ reflects declining per-unit cost as volume increases (economies of scale passed through to the buyer).

### Common Unit Definitions by Domain

| Domain | Example Unit | Notes |
| --- | --- | --- |
| IT Help Desk / Support | Price per ticket resolved | Often tiered by ticket complexity (L1/L2/L3) |
| Finance & Accounting BPO | Price per invoice processed, per payroll run | Frequently paired with accuracy SLA |
| Claims Processing (Insurance) | Price per claim adjudicated | May vary by claim type/complexity |
| Cloud Infrastructure | Price per API call, per GB transferred, per compute-hour | Usage-based/consumption pricing, common in cloud service TCO models |
| Contact Center | Price per call handled, price per minute | May combine per-call base fee with per-minute overage |
| Logistics / Fulfillment | Price per order shipped, per pallet handled | Often tiered by weight/distance/zone |
| Recruitment Process Outsourcing | Price per hire, per requisition filled | Outcome-based variant of transaction pricing |
| Document/Data Processing | Price per page scanned, per record entered | Common in digitization and data-entry outsourcing |

### Volume-Tiered Rate Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380">
\<style\>
.axis { stroke: #333; stroke-width: 1.5; }
.bar1 { fill: #4f8fd9; }
.bar2 { fill: #6fb3e0; }
.bar3 { fill: #9fd3e8; }
.label { font-family: sans-serif; font-size: 13px; fill: #1a1a1a; }
.title { font-family: sans-serif; font-size: 15px; font-weight: bold; fill: #1a1a1a; }
\</style\>
<text x="400" y="25" text-anchor="middle" class="title">Tiered Unit Rate vs. Monthly Volume (svg_diagram)</text>
<line x1="90" y1="320" x2="750" y2="320" class="axis" />
<line x1="90" y1="320" x2="90" y2="60" class="axis" />
<text x="420" y="355" text-anchor="middle" class="label">Monthly Volume (units)</text>
<text x="30" y="190" text-anchor="middle" class="label" transform="rotate(-90 30,190)">Rate per Unit ($)</text>
<rect x="130" y="90" width="150" height="230" class="bar1" />
<text x="205" y="115" text-anchor="middle" fill="white" class="label">$4.50</text>
<text x="205" y="345" text-anchor="middle" class="label">0–10,000</text>
<rect x="310" y="150" width="150" height="170" class="bar2" />
<text x="385" y="175" text-anchor="middle" fill="white" class="label">$3.20</text>
<text x="385" y="345" text-anchor="middle" class="label">10,001–50,000</text>
<rect x="490" y="200" width="150" height="120" class="bar3" />
<text x="565" y="225" text-anchor="middle" class="label">$2.10</text>
<text x="565" y="345" text-anchor="middle" class="label">50,000+</text>
</svg>

### Contract Governance Flow (Mermaid)

```mermaid
flowchart TD
    A[Define Unit of Measure] --> B[Establish Tiered Rate Card]
    B --> C[Attach SLA per Unit Type]
    C --> D[Monthly Volume Reporting by Vendor]
    D --> E{Volume Reconciliation Match?}
    E -- Yes --> F[Invoice Approved at Applicable Tier Rate]
    E -- No --> G[Dispute / Volume Audit]
    G --> H[Adjust Invoice or Escalate]
    F --> I[Periodic Rate Card Review]
    I --> B
```

### Example

A retail company outsources contact center operations under a transaction-based pricing model: $3.80 per call handled for the first 20,000 calls/month, dropping to $2.90 per call for volume between 20,001 and 60,000, and $2.20 per call above 60,000. The contract couples this with an SLA requiring 90% first-call resolution and average handle time under 6 minutes; falling below either threshold triggers a service credit reducing that month's invoice by a pre-agreed percentage. This structure lets the retailer's contact center cost scale down automatically during low season without renegotiating the contract, directly reducing TCO volatility compared to a fixed monthly retainer.

### Impact on TCO and Make-or-Buy Analysis

- **Converts fixed cost to variable cost**: For processes with seasonal or unpredictable demand, unit-based pricing avoids paying for idle in-house capacity, which is often a decisive factor favoring "buy" in a make-or-buy comparison.
- **Simplifies cost forecasting at the margin**: Because cost scales with a known driver (volume), forecasting incremental cost for a new business initiative becomes a straightforward multiplication rather than a capacity-planning exercise.
- **Requires volume forecasting discipline**: TCO models built on unit pricing are highly sensitive to volume assumptions; underestimating volume growth can push the buyer into a lower, cheaper tier assumption that doesn't materialize, understating projected spend.
- **Benchmarking enables should-cost modeling**: Because units are standardized and comparable across vendors, unit-based rate cards are well-suited to competitive benchmarking and should-cost analysis during vendor selection.

### Common Pitfalls

- **Ambiguous unit definitions**: If "ticket resolved" or "claim processed" is not tightly defined, vendors may close/reopen items to inflate unit counts, or classify complex work as simple units to game the rate card.
- **Volume gaming vs. quality trade-off**: Without paired SLAs, a vendor paid per unit has a structural incentive to maximize throughput at the expense of quality or accuracy — a known risk in per-transaction BPO pricing.
- **Tier-boundary distortion**: Buyers or vendors may structure work timing to land volume just above/below a tier threshold, distorting the intended volume-based discount economics.
- **Under-forecasted volume growth**: A TCO model built on an early, low-volume tier rate becomes stale and understates cost once actual volume shifts the effective blended rate upward or downward.
- **Reconciliation disputes**: Because invoices depend on vendor-reported volume, disputes over the "true" unit count are common; contracts should specify an audit right and a reconciliation cadence to control this risk.

### Related Topics

- Service Level Agreements (SLAs): Metrics, Penalties, and Credits
- Should-Cost Modeling for Vendor Price Benchmarking
- Volume Forecasting and Demand Variability in TCO Models
- Business Process Outsourcing (BPO) Contract Structures
- Cloud Consumption-Based Pricing Models
- Vendor Invoice Auditing and Cost Substantiation Processes