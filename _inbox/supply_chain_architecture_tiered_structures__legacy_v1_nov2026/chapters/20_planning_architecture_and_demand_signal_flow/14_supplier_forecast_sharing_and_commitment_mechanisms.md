## Supplier Forecast Sharing and Commitment Mechanisms


### Overview

**Forecast sharing** is the structured transfer of a buyer's expected future requirements to a supplier so the supplier can plan capacity, materials, and labor ahead of firm orders. A **commitment mechanism** is the contractual or procedural device that attaches a cost, obligation, or guarantee to part of that forecast. This makes the forecast credible to the supplier and makes the supplier's capacity and material response credible to the buyer.

A forecast without commitment is only a statement of intent. A commitment without a forecast is a blunt purchase obligation with no planning value. In a tiered supply chain the two must be designed together at every buyer-supplier interface, because each tier's release becomes the demand signal for the tier behind it.

**Terminology used here:**

- **Rolling forecast**: a forecast re-issued on a fixed cadence with a constant forward horizon, so the window moves forward each cycle.
- **Release**: one published version of the forecast or schedule sent from buyer to supplier.
- **Frozen (firm) window**: the near-term period in which the buyer may not change quantities without explicit approval or cost.
- **Flex band**: the permitted percentage deviation between a released quantity and the quantity finally ordered.
- **Cancellation (termination) liability**: the amount the buyer owes the supplier for spend already incurred when the buyer reduces or cancels a released quantity.
- **Capacity reservation**: a paid or contractual hold on supplier capacity for a future period.
- **Cumulative lead time**: the sum of lead times along the longest path from raw material to the customer-facing node.
- **Bullwhip effect**: the amplification of order variability as orders move upstream. Forecast sharing reduces, but does not eliminate, this amplification.
- **Cheap talk**: communication that costs the sender nothing and therefore carries limited credibility.

### Why Sharing Needs Commitment

#### The credibility problem

A buyer holds private information about demand. A supplier holds private information about capacity, costs, and lead times. Sending a forecast costs the buyer nothing, so a supplier has reason to discount it. A buyer who expects to be discounted, or who expects capacity to be rationed in proportion to stated needs, has reason to inflate the forecast. The result is a self-reinforcing loss of information value.

Research on this problem (for example Cachon and Lariviere's 2001 analysis of forecast sharing under capacity decisions, and the empirical study of semiconductor-equipment forecast sharing by Terwiesch, Ren, Ho, and Cohen in 2005) supports three general findings:

- Forecast sharing creates value when the supplier acts on the forecast, but the value depends on how credible the forecast is.
- Credibility is improved by contracts that make the buyer bear some cost when actual orders fall short of what was signaled.
- Rationing rules based on the quantity requested encourage forecast inflation, while rules based on history or contract terms discourage it.

These are model-based and study-specific results. Magnitudes depend on the assumptions used and vary by industry and contract design.

#### Value of information sharing

Studies of two-level chains (for example Lee, So, and Tang, 2000) find that sharing demand information tends to help the upstream party most when demand is highly correlated over time, lead times are long, and the upstream party would otherwise forecast from the buyer's orders alone. These conditions describe many tiered supply chains, which is why sharing is concentrated at long-lead-time interfaces.

#### What commitment adds

| Without commitment | With commitment |
| --- | --- |
| Supplier discounts the forecast | Supplier can plan to a defined floor |
| Buyer inflates the forecast under scarcity | Inflation has a cost, so the signal is more informative |
| Supplier holds unplanned buffers | Buffers are replaced by agreed reservations |
| Disputes over who owns excess inventory | Liability is computed from an agreed schedule |

### Forecast Sharing Design

#### What is shared

| Information | Direction | Purpose | Sensitivity |
| --- | --- | --- | --- |
| Rolling demand forecast by item and period | Buyer to supplier | Capacity and material planning | High |
| Firm shipping schedule | Buyer to supplier | Execution | Medium |
| Buyer inventory and consumption (point of use) | Buyer to supplier | Pull replenishment, VMI | Medium |
| Forecast uncertainty (bands, error history) | Buyer to supplier | Buffer sizing | Medium |
| Supplier declared capacity and constraints | Supplier to buyer | Feasibility, allocation | High |
| Supplier inventory of buyer-specific parts | Supplier to buyer | Liability and risk tracking | Medium |
| Order confirmation with dates and quantities | Supplier to buyer | Commitment back | Medium |
| Upcoming events (promotions, launches, engineering changes) | Buyer to supplier | Explaining known deviations | High |

#### Cadence, horizon, and grain

Three parameters define a forecast interface, and each should be tied to supplier economics:

- **Cadence**: how often releases are issued (weekly is common; daily or event-driven for short-horizon schedules). A slower cadence adds latency because the supplier waits for the next release.
- **Horizon**: how far ahead the forecast extends. The horizon should at least cover the supplier's own lead time to procure and produce, and where sub-tier visibility is the goal it should approach the cumulative lead time.
- **Grain**: the time bucket (day or week) and the item level (SKU or family). A finer grain gives more precise signals but typically more noise at long horizons, so many agreements use weekly buckets near term and monthly buckets far out.

#### Release content

A release that can carry commitment needs more than quantities.

**Example** (illustrative message structure; field names are not a published standard):

```json
{
  "releaseId": "REL-2026-W45-0412",
  "version": 7,
  "supersedes": "REL-2026-W44-0398",
  "buyer": {"node": "OEM-PLANT-01"},
  "supplier": {"node": "SUP-T1-0457"},
  "item": {"buyerPartNo": "A-1000", "uom": "EA"},
  "calendar": {"grain": "WEEK", "firstBucket": "2026-W46"},
  "buckets": [
    {"bucket": "2026-W46", "qty": 400, "zone": "FROZEN", "authorization": "FABRICATION"},
    {"bucket": "2026-W49", "qty": 420, "zone": "MATERIAL", "authorization": "MATERIAL", "flexPct": 10},
    {"bucket": "2026-W53", "qty": 450, "zone": "PLANNING", "flexPct": 25},
    {"bucket": "2027-W08", "qty": 500, "zone": "INFORMATIONAL"}
  ],
  "cumulative": {"shippedQty": 12800, "asOf": "2026-11-06"},
  "forecastQuality": {"lag": "4w", "wmape": 0.18, "bias": 0.06}
}
```

Each bucket states its **zone** (what the buyer is committing to) and its **flex**. The **cumulative shipped quantity** lets both sides reconcile what has been delivered against what was authorized. The forecast quality block gives the supplier an uncertainty estimate to plan against.

### Commitment Zones and Time Alignment

#### Aligning commitment to the supplier's irreversible spend

The principle for setting commitment windows is that the buyer's commitment should begin where the supplier's spending becomes hard to reverse. If the supplier must buy raw material $L_m$ weeks before shipment and begin fabrication $L_f$ weeks before shipment, then:

$$H_{mat} \ge L_m, \qquad H_{fab} \ge L_f$$

where $H_{mat}$ is the horizon over which the buyer accepts material liability and $H_{fab}$ is the frozen (fabrication) horizon. A frozen window shorter than $L_f$ leaves the supplier carrying unprotected work in process. A material horizon shorter than $L_m$ leaves raw material unprotected.

#### Typical zone structure

The values below are illustrative; actual terms are contract-specific.

| Zone | Weeks before need date | Status | What the buyer commits | Typical flex |
| --- | --- | --- | --- | --- |
| Frozen | 0 to 2 | Fabrication authorized | Finished goods and work in process | 0% |
| Material | 3 to 6 | Material authorized | Raw material and purchased components | ±10% |
| Planning | 7 to 13 | Planned | Capacity reserved, no material liability | ±25% |
| Informational | 14 to 26 | Forecast only | Nothing binding | Non-binding |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Commitment Zones vs. Supplier Lead Times (svg_diagram)</text>
<text x="380" y="46" text-anchor="middle" font-size="11" fill="#374151">Time runs left to right toward the need date. Illustrative values: material lead time 6 weeks, fabrication 2 weeks.</text>

<text x="80" y="66" font-size="11" font-weight="bold" fill="`#111827`">Commitment zone</text>

<rect x="80" y="72" width="312" height="56" fill="`#e5e7eb`" stroke="`#6b7280`" />

<text x="236" y="98" text-anchor="middle" font-size="12" fill="`#111827`">Informational</text>

<text x="236" y="114" text-anchor="middle" font-size="10" fill="`#111827`">weeks 14 to 26, non-binding</text>

<rect x="392" y="72" width="168" height="56" fill="`#dbeafe`" stroke="`#1d4ed8`" />

<text x="476" y="98" text-anchor="middle" font-size="12" fill="`#111827`">Planning</text>

<text x="476" y="114" text-anchor="middle" font-size="10" fill="`#111827`">weeks 7 to 13, capacity held</text>

<rect x="560" y="72" width="96" height="56" fill="`#fef3c7`" stroke="`#b45309`" />

<text x="608" y="98" text-anchor="middle" font-size="12" fill="`#111827`">Material</text>

<text x="608" y="114" text-anchor="middle" font-size="10" fill="`#111827`">weeks 3 to 6</text>

<rect x="656" y="72" width="48" height="56" fill="`#fecaca`" stroke="`#b91c1c`" />

<text x="680" y="98" text-anchor="middle" font-size="11" fill="`#111827`">Frozen</text>

<text x="680" y="114" text-anchor="middle" font-size="10" fill="`#111827`">1 to 2</text>

<text x="80" y="150" font-size="11" font-weight="bold" fill="`#111827`">Flex band on quantity</text>

<text x="236" y="168" text-anchor="middle" font-size="10" fill="`#111827`">non-binding</text>

<text x="476" y="168" text-anchor="middle" font-size="10" fill="`#111827`">±25%</text>

<text x="608" y="168" text-anchor="middle" font-size="10" fill="`#111827`">±10%</text>

<text x="680" y="168" text-anchor="middle" font-size="10" fill="`#111827`">±0%</text>

<text x="80" y="192" font-size="11" font-weight="bold" fill="`#111827`">Supplier lead times (spend becomes irreversible at the left edge of each bar)</text>

<rect x="560" y="198" width="144" height="20" fill="`#fde68a`" stroke="`#b45309`" />

<text x="552" y="212" text-anchor="end" font-size="10" fill="`#111827`">Raw material procurement, 6 wk</text>

<rect x="656" y="224" width="48" height="20" fill="`#fca5a5`" stroke="`#b91c1c`" />

<text x="648" y="238" text-anchor="end" font-size="10" fill="`#111827`">Fabrication and finishing, 2 wk</text>

<text x="80" y="268" font-size="11" font-weight="bold" fill="`#111827`">Buyer cancellation liability if the quantity is cut</text>

<rect x="80" y="274" width="480" height="30" fill="`#f3f4f6`" stroke="`#6b7280`" />

<text x="320" y="293" text-anchor="middle" font-size="10" fill="`#111827`">No liability: change allowed within flex bands</text>

<rect x="560" y="274" width="96" height="30" fill="`#fef3c7`" stroke="`#b45309`" />

<text x="608" y="293" text-anchor="middle" font-size="10" fill="`#111827`">Materials</text>

<rect x="656" y="274" width="48" height="30" fill="`#fecaca`" stroke="`#b91c1c`" />

<text x="680" y="293" text-anchor="middle" font-size="10" fill="`#111827`">+WIP</text>

<line x1="392" y1="72" x2="392" y2="304" stroke="#6b7280" stroke-width="1" stroke-dasharray="4 3" />
<line x1="560" y1="72" x2="560" y2="304" stroke="#6b7280" stroke-width="1" stroke-dasharray="4 3" />
<line x1="656" y1="72" x2="656" y2="304" stroke="#6b7280" stroke-width="1" stroke-dasharray="4 3" />
<line x1="80" y1="322" x2="704" y2="322" stroke="#6b7280" stroke-width="1" />
<line x1="80" y1="318" x2="80" y2="326" stroke="#6b7280" />
<line x1="392" y1="318" x2="392" y2="326" stroke="#6b7280" />
<line x1="560" y1="318" x2="560" y2="326" stroke="#6b7280" />
<line x1="656" y1="318" x2="656" y2="326" stroke="#6b7280" />
<line x1="704" y1="318" x2="704" y2="326" stroke="#6b7280" />
<text x="80" y="340" text-anchor="middle" font-size="10" fill="#111827">26</text>
<text x="392" y="340" text-anchor="middle" font-size="10" fill="#111827">13</text>
<text x="560" y="340" text-anchor="middle" font-size="10" fill="#111827">6</text>
<text x="656" y="340" text-anchor="middle" font-size="10" fill="#111827">2</text>
<text x="704" y="340" text-anchor="middle" font-size="10" fill="#111827">0</text>
<text x="392" y="354" text-anchor="middle" font-size="10" fill="#374151">Weeks before need date</text>
</svg>

#### Cancellation liability function

If a buyer reduces a released quantity $q$ with $n$ weeks of notice, the supplier's recoverable cost per unit is a step function of the notice period:

$$Liab(q,n) = q\left[\, c_m\,\mathbb{1}(n < L_m) + c_c\,\mathbb{1}(n < L_f) + (p - c_m - c_c)\,\mathbb{1}(n \le 0) \,\right]$$

where $c_m$ is material cost per unit, $c_c$ is conversion cost per unit, $p$ is the unit price, and $\mathbb{1}(\cdot)$ is an indicator that equals 1 when the condition holds. The liability steps up as the notice period crosses each lead-time boundary. Many contracts add a **mitigation duty**, requiring the supplier to reuse or return material where possible and reducing the liability accordingly.

**Example**

Unit price 50, material cost 20, conversion cost 15, material lead time 6 weeks, fabrication lead time 2 weeks, cancelled quantity 1,000 units.

```python
price, c_mat, c_conv = 50.0, 20.0, 15.0
L_mat, L_fab = 6, 2      # weeks before shipment
qty = 1000

def liability(notice_weeks):
    if notice_weeks >= L_mat:
        return 0.0                       # before materials are committed
    if notice_weeks >= L_fab:
        return qty * c_mat               # materials purchased
    if notice_weeks > 0:
        return qty * (c_mat + c_conv)    # materials plus work in process
    return qty * price                   # finished goods

print(f"{'Notice (wk)':>11} {'Liability':>10} {'Per unit':>9}")
for n in (8, 6, 4, 1, 0):
    liab = liability(n)
    print(f"{n:>11} {liab:>10,.0f} {liab / qty:>9.2f}")
```

**Output**

```text
Notice (wk)  Liability  Per unit
          8          0      0.00
          6          0      0.00
          4     20,000     20.00
          1     35,000     35.00
          0     50,000     50.00
```

The same 1,000-unit cut costs the buyer nothing at 6 or more weeks of notice and the full price on the need date. The supplier's exposure is exactly what the buyer's liability schedule recovers, which is why the zone boundaries should match the supplier's lead times.

### Commitment Mechanisms

#### Catalog

| Mechanism | What is committed | Who bears forecast risk | Typical use |
| --- | --- | --- | --- |
| Frozen window | Quantity and date inside the window | Buyer | Short-horizon execution |
| Flex bands | Allowed deviation by horizon | Shared, set by band width | Direct materials, automotive and electronics |
| Material and WIP liability | Cost of spend already incurred | Buyer for committed spend | Long-lead components |
| Take-or-pay (minimum purchase) | Minimum volume over a period | Buyer | Capacity-intensive suppliers, volume pricing |
| Capacity reservation | Paid hold on future capacity | Buyer pays for assurance | Scarce or long-lead capacity |
| Option contract | Reserve now, exercise later at a set price | Shared by fee and exercise price | Volatile demand with supply risk |
| Buyback or return | Supplier takes back unsold goods | Supplier | Short-life or seasonal goods |
| Backup agreement | Buyer commits a base, supplier holds a backup quantity | Shared | Seasonal items with late information |
| VMI or consignment with min/max | Supplier holds buyer-site stock, buyer pays on consumption | Supplier until consumption, with aging terms | Stable, visible consumption |
| Forecast accuracy incentives | Credits or charges tied to accuracy or bias | Buyer | Improving signal quality |
| Supplier-side commitments | Upside capacity, on-time delivery, confirmation speed | Supplier | Reciprocal assurance |

#### Quantity flexibility contract

In a quantity flexibility arrangement (analyzed by Tsay, 1999), the buyer commits to purchase at least a fraction of the forecast and the supplier guarantees to deliver up to a larger quantity. With forecast $F$, downside flex $\delta$, and upside flex $\alpha$:

$$Q^{buy} = \max\bigl(Q,\; (1-\delta)F\bigr), \qquad Q^{sup} = \min\bigl(Q,\; (1+\alpha)F\bigr)$$

where $Q$ is the quantity the buyer actually wants, $Q^{buy}$ is what the buyer pays for, and $Q^{sup}$ is what the supplier is obligated to deliver.

**Example**

Forecast $F = 1000$, $\delta = 0.10$, $\alpha = 0.20$, so the buyer pays for at least 900 and the supplier delivers up to 1,200.

| Actual need $Q$ | Buyer pays for | Supplier obligated to deliver | Note |
| --- | --- | --- | --- |
| 850 | 900 | 850 | Buyer pays for 50 units not needed |
| 1,000 | 1,000 | 1,000 | Forecast met |
| 1,200 | 1,200 | 1,200 | Upside ceiling reached |
| 1,300 | 1,300 if supplied | 1,200 | The extra 100 units are best-effort |

The floor protects the supplier from over-forecasting, and the ceiling protects the buyer from under-forecasting. A narrower $\delta$ (smaller allowed shortfall) makes the forecast more credible to the supplier but raises the buyer's risk.

#### Band-referencing rules

Contracts differ in what the band is measured against, and the choice changes outcomes.

| Reference | Meaning | Effect |
| --- | --- | --- |
| Last release (step rule) | Each revision compared to the previous release | Permits cumulative drift through several in-band steps |
| Baseline at zone entry | Revisions compared to the forecast when the period entered the zone | Caps total drift within a zone |
| First release | Compared to the earliest forecast of that period | Strictest, protects the supplier most |

**Example**

A target period was forecast at 12, 8, 4, and 2 weeks before the need date. Bands are 25% for weeks 7 to 13, 10% for weeks 3 to 6, and 0% for weeks 1 to 2.

```python
releases = [(12, 1000), (8, 1150), (4, 1230), (2, 1400)]  # (weeks before need date, forecast)

def band(h):
    if h <= 2:
        return 0.0
    if h <= 6:
        return 0.10
    if h <= 13:
        return 0.25
    return 0.50          # illustrative value for the informational zone

first = releases[0][1]
prior = first
ceiling = first

print(f"{'Horizon':>7} {'Forecast':>8} {'vs prior':>9} {'vs first':>9} {'Band':>5}  {'Step rule':<10} Baseline rule")
for i, (h, f) in enumerate(releases):
    if i == 0:
        print(f"{h:>7} {f:>8} {'-':>9} {'-':>9} {'-':>5}  {'baseline':<10} -")
        continue
    b = band(h)
    step = (f - prior) / prior
    base = (f - first) / first
    step_ok = abs(step) <= b + 1e-9
    base_ok = abs(base) <= b + 1e-9
    if step_ok:
        ceiling = f
    print(f"{h:>7} {f:>8} {step:>+9.1%} {base:>+9.1%} {b:>5.0%}  "
          f"{'ok' if step_ok else 'BREACH':<10} {'ok' if base_ok else 'BREACH'}")
    prior = f

print(f"Last in-band forecast (step rule): {ceiling}")
print(f"Requested above that ceiling: {releases[-1][1] - ceiling} units "
      f"({(releases[-1][1] - ceiling) / ceiling:+.1%})")
```

**Output**

```text
Horizon Forecast  vs prior  vs first  Band  Step rule  Baseline rule
     12     1000         -         -     -  baseline   -
      8     1150    +15.0%    +15.0%   25%  ok         ok
      4     1230     +7.0%    +23.0%   10%  ok         BREACH
      2     1400    +13.8%    +40.0%    0%  BREACH     BREACH
```

```text
Last in-band forecast (step rule): 1230
Requested above that ceiling: 170 units (+13.8%)
```

**Reading the result:** Under the step rule, the week-4 revision passes (+7.0% against a 10% band) even though total drift from the first release is +23.0%. Under the baseline rule, the same revision breaches. The frozen-window increase to 1,400 breaches under both rules, so the supplier is obligated only up to the last in-band quantity (1,230) and supplies the remaining 170 units on a best-effort basis. Contract designers should choose the reference rule deliberately, because it decides how much drift the supplier absorbs.

#### Take-or-pay and minimum commitments

A take-or-pay clause requires the buyer to pay for a minimum volume $Q_{min}$ over a period regardless of actual purchases:

$$Pay = p\,Q + p_s\,\max(0,\; Q_{min} - Q)$$

where $p$ is the unit price, $Q$ is the quantity actually taken, and $p_s \le p$ is the shortfall charge per unit. The shortfall charge is often set to the supplier's avoidable-cost savings subtracted from the price, so the buyer pays for stranded fixed cost and margin but not for costs the supplier avoids.

#### Capacity reservation and option contracts

An option contract splits payment into a reservation fee on the capacity held and an exercise price on the amount used. With reserved capacity $K$, reservation fee $w_r$ per unit, exercise price $w_e$ per unit, and actual quantity $Q$:

$$C = w_r K + w_e \min(Q, K)$$

**Example**

Reserved capacity 1,000 units per week, reservation fee 2 USD per unit reserved, exercise price 8 USD per unit used.

| Actual quantity $Q$ | Total cost | Effective cost per unit used |
| --- | --- | --- |
| 700 | 2 × 1,000 + 8 × 700 = 7,600 USD | 10.86 USD |
| 1,000 | 2 × 1,000 + 8 × 1,000 = 10,000 USD | 10.00 USD |

The effective unit cost rises when the buyer uses less than the reservation, which is the price of assured capacity. Whether the premium is worthwhile depends on how costly a stockout or a late supply response would be, so the right reservation level is usually chosen by comparing that cost against the premium, using the demand distribution.

#### Buyback, backup, and consignment variants

- **Buyback or return**: the supplier repurchases unsold goods at a set price, shifting overage risk upstream. It is common where the buyer cannot predict demand and the goods lose value quickly.
- **Backup agreement** (Eppen and Iyer, 1997): the buyer commits to a base quantity early and receives a right to a backup quantity later, with a penalty on backup units not taken. The supplier holds the backup capacity or stock.
- **VMI and consignment**: the supplier holds stock at or near the buyer and the buyer pays on consumption. Contracts specify min and max levels, a maximum stock age, and what happens to aged stock (buyer purchase, return, or write-off).

#### Reciprocal supplier commitments

Commitment should run both ways. Buyers who commit volume expect:

- **Upside capacity**: a guaranteed ability to deliver up to a stated percentage above forecast within a notice period.
- **Confirmation SLAs**: a maximum time to accept, reject, or counter a release.
- **Delivery performance**: on-time-in-full targets, with remedies.
- **Constraint disclosure**: advance notice of capacity, material, or quality constraints that put the committed quantity at risk.

### Supplier Planning from a Shared Forecast

#### Planning quantity with bias correction

A supplier that tracks the buyer's historical forecast bias can adjust the quantity it plans to, within the contract bounds. With released forecast $F_h$ at horizon $h$, estimated bias $\hat{b}_h$ (positive when the buyer over-forecasts), floor flex $\delta_h$, and ceiling flex $\alpha_h$:

$$Q^{plan}_h = \min\Bigl(F_h(1+\alpha_h),\; \max\bigl(F_h(1-\delta_h),\; \tfrac{F_h}{1+\hat{b}_h}\bigr)\Bigr)$$

The floor represents what the buyer is obliged to take, so the supplier should never plan below it. The ceiling represents what the supplier is obliged to be able to deliver.

With $F = 1000$, $\delta = 0.10$, $\alpha = 0.20$, and $\hat{b} = 0.20$: the bias-corrected value is $1000 / 1.2 \approx 833$, the floor is 900, so $Q^{plan} = 900$. The commitment floor, not the bias estimate, determines the plan.

**Example**

Estimate WMAPE and bias from four lag-4 forecast snapshots and test a simple multiplicative correction.

```python
actual   = [100, 120, 80, 100]
forecast = [130, 140, 100, 110]   # snapshot taken 4 weeks before each need date

def wmape(a, f):
    return sum(abs(x - y) for x, y in zip(a, f)) / sum(a)

def bias(a, f):
    return (sum(f) - sum(a)) / sum(a)

b = bias(actual, forecast)
adjusted = [f / (1 + b) for f in forecast]

print(f"Raw:        WMAPE {wmape(actual, forecast):.1%}, bias {bias(actual, forecast):+.1%}")
print(f"Corrected:  WMAPE {wmape(actual, adjusted):.1%}, bias {round(bias(actual, adjusted), 6) + 0.0:+.1%}")
print("Adjusted forecast:", [round(x, 1) for x in adjusted])
```

**Output**

```text
Raw:        WMAPE 20.0%, bias +20.0%
Corrected:  WMAPE 5.8%, bias +0.0%
Adjusted forecast: [108.3, 116.7, 83.3, 91.7]
```

This is an in-sample illustration on four points. A real correction needs many more observations, should be estimated per item family and horizon, and can fail if the buyer's behavior changes. The supplier should use it for internal buffers and material buys, while the contract floor still governs what the buyer owes.

### Response and Escalation Protocol

#### Release, response, and commitment flow

```mermaid
sequenceDiagram
    autonumber
    participant B as Buyer Planner
    participant S as Supplier Planner
    participant L as Supplier Sub-tier
    B->>S: Forecast release (version n, zones, flex bands)
    S->>S: Validate, net against capacity and material
    alt Accept in full
        S-->>B: Accept (quantities and dates)
    else Partial or counter
        S-->>B: Counter (constrained quantities, reason codes)
        B->>B: Replan, accept, re-sequence, or escalate
    end
    S->>L: Derived release within agreed flex
    B->>S: Authorization steps up as weeks pass (material, then fabrication)
    S-->>B: Advance ship notice with cumulative shipped quantity
    B-->>S: Receipt and cumulative reconciliation
```

#### Commitment escalation states

Each bucket moves through authorization states as its need date approaches.

```mermaid
stateDiagram-v2
    [*] --> Informational
    Informational --> Planning: enters planning horizon
    Planning --> MaterialAuthorized: enters material horizon
    MaterialAuthorized --> FabricationAuthorized: enters frozen window
    FabricationAuthorized --> FirmShipment: shipping schedule issued
    FirmShipment --> Shipped: advance ship notice sent
    Shipped --> Received: goods receipt
    Received --> Invoiced: invoice matched
    Invoiced --> [*]
    MaterialAuthorized --> Planning: reduction with materials liability
    FabricationAuthorized --> MaterialAuthorized: reduction with WIP liability
```

#### Supplier response codes

A response should carry a structured reason so the buyer can act on it.

| Response | Meaning | Required detail |
| --- | --- | --- |
| Accept | Supplier commits to all quantities and dates | None |
| Accept with date change | Same quantity, later dates | New dates, reason |
| Partial accept | Reduced quantity in one or more buckets | Confirmed quantity per bucket, reason |
| Reject | Cannot supply | Reason, earliest feasible alternative |
| Constraint alert | Supply at risk but not yet unfeasible | Constrained resource, expected duration |

Typical reason categories are capacity, raw material, tooling, quality hold, sub-tier shortfall, and labor. A free-text reason is not enough for aggregation, so a coded reason with optional text is the usual compromise.

### Confidentiality and Legal Considerations

- **Aggregation and masking**: forecasts that are shared beyond the first tier are often aggregated across products or masked by item family to protect competitive information.
- **Competing buyers**: a supplier serving several competing buyers must not pass one buyer's forecast to another. Information firewalls, access control, and audit logs are standard safeguards.
- **Competition law**: sharing competitively sensitive information among horizontal competitors raises regulatory concern. Agreements that involve joint forecasting across competitors should be reviewed by counsel.
- **Contract enforceability**: a forecast is usually stated to be non-binding except where the contract specifies otherwise. The binding portions (frozen window, material liability, take-or-pay) should be defined explicitly to avoid disputes.

This section is general information and does not constitute legal advice. Requirements vary by jurisdiction and industry.

### Standards and Interfaces

| Domain | Message | Purpose |
| --- | --- | --- |
| ANSI X12 EDI | 830 (Planning Schedule with Release Capability) | Rolling forecast and material or fabrication release |
| ANSI X12 EDI | 862 (Shipping Schedule) | Short-horizon firm shipping requirements |
| ANSI X12 EDI | 866 (Production Sequence) | Sequenced delivery for just-in-sequence supply |
| ANSI X12 EDI | 856 (Advance Ship Notice) | Shipment notification with cumulative quantities |
| ANSI X12 EDI | 855 / 865 (PO Acknowledgment, Seller-Initiated Change) | Supplier confirmation and counters |
| ANSI X12 EDI | 852 (Product Activity Data) | Consumption and inventory reporting |
| UN/EDIFACT | DELFOR, DELJIT | Delivery forecast and just-in-time schedule |
| UN/EDIFACT | INVRPT, SLSRPT | Inventory and sales reporting |
| RosettaNet | Forecast-related Partner Interface Processes | XML forecast exchange in electronics (verify specific PIP numbers against current RosettaNet documentation) |
| Modern APIs | REST with webhooks, or event streaming | Low-latency release and response exchange |

Qualifier codes that distinguish firm quantities from planning quantities, and the meaning of cumulative quantity fields, are defined by each trading partner's implementation guide, so mapping rules should be confirmed per relationship.

### Metrics

| Metric | Definition | What it reveals |
| --- | --- | --- |
| Weighted MAPE by lag | $\dfrac{\sum_t \lvert A_t - F_t\rvert}{\sum_t A_t}$ at a fixed lag | Forecast accuracy at the horizon the supplier acts on |
| Bias by lag | $\dfrac{\sum_t (F_t - A_t)}{\sum_t A_t}$ | Systematic over- or under-forecasting |
| Forecast churn | Week-over-week change in the same target bucket | Planning nervousness |
| Band compliance rate | Revisions within the contractual band / total revisions | Buyer discipline |
| Frozen-window breach rate | Changes inside the frozen window / total changes | Execution discipline |
| Commitment utilization | Quantity taken / committed minimum | Whether commitments match real needs |
| Liability incurred vs. liability realized | Buyer liability claimed / total cancelled value | Cost of forecast error to the buyer |
| Supplier confirmation rate | Releases accepted in full / releases sent | Feasibility of the plan |
| Confirmation response time | Time from release to supplier response | Process responsiveness |
| Upside delivery performance | Upside quantity delivered / upside quantity requested within flex | Whether supplier assurance is real |
| Excess and obsolete exposure | Value of buyer-specific stock held by the supplier | Hidden risk |
| Cumulative quantity variance | Shipped cumulative minus received cumulative | Reconciliation errors |

### Failure Modes and Mitigations

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Forecast inflation | Rationing rules scaled to the quantity requested | History- or contract-based allocation, accuracy incentives |
| Supplier discounting | History of unreliable forecasts | Commitment floors, published accuracy and bias metrics |
| Cumulative drift through in-band steps | Step rule permits repeated revisions in one direction | Baseline-at-zone-entry rule, drift caps |
| Frozen window shorter than lead time | Window set without reference to supplier lead times | Align zones to lead times |
| Unfunded supplier inventory | No liability schedule for materials and WIP | Cancellation liability tied to lead times, with mitigation duty |
| Stale or superseded releases | Out-of-order delivery or manual overrides | Version numbers, idempotent processing, one source of truth |
| Silent supplier shortfall | No required confirmation or reason | Mandatory response codes and SLAs |
| Cumulative quantity mismatch | Late or missing ship notices | Reconciliation cadence, tolerance rules |
| One-sided contracts | Buyer commitments without supplier assurance | Reciprocal upside, confirmation, and delivery terms |
| Over-committing to long horizons | Take-or-pay sized from optimistic forecasts | Size minimums from demand distribution, review periodically |
| Information leakage across customers | Weak access control at the supplier | Firewalls, role-based access, audit trails |
| Unit, calendar, or SKU mismatch | Different part numbers or week definitions | Canonical data model and explicit bucket metadata |

### Implementation Checklist

1. Map the buyer-supplier interfaces, supplier lead times (material and fabrication), and the sub-tier dependencies behind them.
2. Define zones (frozen, material, planning, informational) with boundaries aligned to those lead times.
3. Define flex bands per zone, the reference rule they are measured against, and what happens on a breach.
4. Build the cancellation liability schedule from supplier cost components, including the mitigation duty.
5. Choose supplementary mechanisms (take-or-pay, reservation, options, VMI) where volume, scarcity, or demand volatility justify them.
6. Specify the release schema with version, zone, flex, authorization status, cumulative quantities, and forecast quality fields.
7. Define supplier response codes, SLAs, and escalation paths for counters and constraint alerts.
8. Define reciprocal supplier commitments (upside capacity, delivery performance, disclosure).
9. Set confidentiality rules, data access controls, and legal review for shared data.
10. Instrument the metrics above, baseline forecast bias and band compliance, and review them with each supplier on a regular cadence.
11. Pilot with a few high-volume, long-lead suppliers before extending to the wider base.

**Key Points**

- A shared forecast is cheap talk unless part of it is backed by a cost to the sender. Commitment mechanisms make the signal credible.
- Commitment windows should begin where the supplier's spending becomes irreversible, so frozen and material horizons should be at least the fabrication and material lead times.
- Liability is a step function of notice: $Liab(q,n)$ rises as $n$ falls below each lead-time boundary, and a mitigation duty reduces it.
- The reference rule for flex bands matters. A step rule permits cumulative drift, while a baseline rule caps it.
- Quantity flexibility contracts set a buyer floor $(1-\delta)F$ and a supplier ceiling $(1+\alpha)F$, and both parties' risks depend on those two numbers.
- Allocation and reservation rules shape behavior. Rules scaled to the quantity requested invite inflation.
- Suppliers can correct for measured bias, but the contract floor, not the bias estimate, determines what the buyer owes.
- Commitment must be reciprocal, with supplier confirmation, upside capacity, and constraint disclosure alongside buyer volume commitments.
- Numerical results here depend on the stated assumptions, and actual behavior varies by contract, industry, and system configuration. This content is not legal advice.

**Conclusion**

Supplier forecast sharing turns a buyer's expectations into planning inputs for the next tier, and commitment mechanisms determine whether those inputs are believed and acted on. An effective design aligns commitment zones to supplier lead times, prices the risk of forecast change through a transparent liability schedule, selects flexibility or reservation instruments in proportion to demand volatility and capacity scarcity, and requires structured supplier responses so shortfalls are visible early. Measured accuracy, bias, and band compliance keep both sides honest over time. Chains that treat forecast sharing and commitment as a single designed interface carry less unprotected inventory, resolve disputes against agreed schedules, and reduce amplification across tiers.

**Related Topics**

- Quantity flexibility, option, buyback, and revenue-sharing contract theory
- Cancellation and termination liability schedules and mitigation clauses
- Capacity reservation agreements and take-or-pay sizing
- Time fences, frozen horizons, and planning nervousness
- Forecast accuracy measurement (WMAPE, bias, forecast value added)
- Vendor-managed inventory and consignment stock agreements
- Multi-tier forecast propagation and sub-tier visibility
- Backup agreements and postponement for seasonal items
- Supplier scorecards and reciprocal service-level agreements
- EDI 830 / 862 / 866 and EDIFACT DELFOR / DELJIT implementation
- Information-sharing governance, confidentiality, and competition-law considerations
- Allocation and rationing rules during shortages