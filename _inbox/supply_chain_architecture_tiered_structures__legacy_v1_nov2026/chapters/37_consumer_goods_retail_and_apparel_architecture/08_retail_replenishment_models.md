## Retail Replenishment Models


### Overview and Scope

A replenishment model is the rule set that decides, for each item and location, **when** to order, **how much** to order, **from which source**, and **how the order moves** through the network to the shelf. Retail replenishment spans three linked flows: supplier to distribution center (DC), DC to store or fulfillment node, and backroom to shelf. The same item often runs a different model at each hop, because demand uncertainty, lead time, handling cost, and data availability differ by hop.

Terms used throughout:

- **Inventory position (IP):** on-hand stock plus on-order stock, minus backorders and committed (reserved) units: $IP = OH + OO - BO - CM$. Ordering decisions are made on IP, not on on-hand alone, because stock already in transit will arrive.
- **Protection interval:** the time over which a stock decision cannot be corrected. For periodic review with review period $R$ and lead time $L$, it is $R+L$. For continuous review it is $L$.
- **Cycle service level (CSL):** the probability of no stock-out in a replenishment cycle. It is different from fill rate, the fraction of demand served from stock.
- **Presentation stock (PM):** the minimum quantity needed to make a shelf look stocked, set by facings and depth.
- **On-shelf availability (OSA):** the share of time an item is actually available to the shopper at the shelf.

**Key Points**

- Replenishment quality is mostly determined by **data quality and lead-time reliability**, not by algorithm sophistication. A good formula applied to a wrong on-hand count produces a wrong order.
- Policies are built from a small set of building blocks: a **review rule** (continuous or periodic), a **trigger** (reorder point or time), and a **target** (order-up-to level or fixed quantity).
- Safety stock must be sized on **forecast error over the protection interval**, not on raw demand variability, and a periodic review policy needs more safety stock than continuous review for the same service target.
- Store replenishment is bounded by **shelf capacity, case pack, truck fill, and labor**, so the unconstrained optimum is rarely the executable order.
- Collaborative models such as vendor-managed inventory (VMI) and continuous replenishment (CRP) **move the ordering decision to whichever party has the best data and incentives**, but they introduce governance and dependency risks.
- Stock shortages at the DC require an **allocation rule**, and fair-share by days of supply is a defensible default.
- Perishables need a **newsvendor or age-aware model**, because leftover stock has little or no salvage value.

### Replenishment Decision Anatomy

```mermaid
flowchart TD
    A["Collect state: POS, on-hand, on-order, shelf capacity"] --> B["Validate inventory record"]
    B --> C["Forecast demand over protection interval"]
    C --> D["Compute target stock: order-up-to or max level"]
    D --> E{"Inventory position below trigger?"}
    E -- "No" --> F["No order this cycle"]
    E -- "Yes" --> G["Raw order = target minus position"]
    G --> H["Apply constraints: case pack, MOQ, capacity, budget"]
    H --> I["Exception review or auto-approve"]
    I --> J["Transmit order to DC or supplier"]
    J --> K["Receive, put away, update records"]
    K --> A
    F --> A
```

The decision splits into five questions, each with its own failure modes:

| Question | Typical inputs | Typical controls |
| --- | --- | --- |
| What is the true stock? | Perpetual inventory, cycle counts, RFID reads, shrink and damage adjustments | Record-accuracy audits, zero-sales exception flags |
| What will demand be? | POS history, promotions, price, weather, events, like-item forecasts | Forecast bias and error tracking by level |
| How much protection is needed? | Service target, forecast error, lead-time variability | Parameter review by item class |
| What can physically be ordered? | Case pack, layer, pallet, MOQ, shelf and backroom capacity, truck cube | Rounding rules, constraint solvers |
| Who decides and who checks? | Auto-order, buyer or manager override, supplier-managed | Override logging, exception thresholds |

#### Lead Time Components

Replenishment lead time is the elapsed time from the moment the order is triggered to the moment the stock is available on the shelf. It is a sum of stages, and each stage has variability:

$$L = L_{cutoff} + L_{process} + L_{pick} + L_{transport} + L_{receive} + L_{shelf}$$

Here $L_{cutoff}$ is the wait until the next order cutoff, $L_{process}$ is order transmission and validation, $L_{pick}$ is DC picking and loading, $L_{transport}$ is line-haul and store delivery, $L_{receive}$ is store receiving, and $L_{shelf}$ is backroom-to-shelf. The cutoff wait is often the largest controllable term, since an order missed by five minutes can add a full day.

### Policy Building Blocks

(svg_diagram) The following diagram shows the stock trajectory of a continuous-review reorder-point policy with a fixed order quantity.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" font-family="Arial, sans-serif" font-size="12">
<rect width="720" height="360" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-weight="bold" font-size="15" fill="#111111">Reorder-Point Policy Stock Trajectory (svg_diagram)</text>
<line x1="60" y1="300" x2="690" y2="300" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="60" y1="300" x2="60" y2="44" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow2)" />
<text x="690" y="320" text-anchor="end" fill="#111111">Time</text>
<text x="16" y="170" fill="#111111" transform="rotate(-90 16 170)" text-anchor="middle">On-hand inventory</text>
<line x1="60" y1="180" x2="690" y2="180" stroke="#aa5511" stroke-width="1.2" stroke-dasharray="6,4" />
<text x="694" y="184" fill="#aa5511" font-size="11">ROP</text>
<line x1="60" y1="240" x2="690" y2="240" stroke="#226633" stroke-width="1.2" stroke-dasharray="3,3" />
<text x="694" y="244" fill="#226633" font-size="11">SS</text>
<path d="M80,60 L260,240 L260,60 L440,240 L440,60 L620,240 L620,60 L680,120" fill="none" stroke="#1a4f99" stroke-width="2.5" />
<circle cx="200" cy="180" r="4" fill="#aa5511" />
<circle cx="380" cy="180" r="4" fill="#aa5511" />
<circle cx="560" cy="180" r="4" fill="#aa5511" />
<text x="200" y="170" text-anchor="middle" fill="#111111" font-size="11">order placed</text>
<text x="260" y="52" text-anchor="middle" fill="#111111" font-size="11">receipt (+Q)</text>
<line x1="200" y1="268" x2="260" y2="268" stroke="#444444" marker-end="url(#arrow2)" />
<text x="230" y="284" text-anchor="middle" fill="#111111" font-size="11">lead time L</text>
<line x1="80" y1="86" x2="80" y2="300" stroke="#bbbbbb" stroke-dasharray="2,3" />
<text x="72" y="64" text-anchor="end" fill="#111111" font-size="11">Q + SS</text>
<text x="400" y="340" text-anchor="middle" fill="#111111" font-size="11">ROP = demand during lead time + safety stock; the gap between ROP and SS is the expected lead-time demand</text>
</svg>

#### Review Policy Families

| Policy | Notation | Rule | Typical use |
| --- | --- | --- | --- |
| Continuous review, fixed quantity | $(s,Q)$ | When IP falls to or below $s$, order $Q$ | DC items with stable pack economics, items with real-time stock visibility |
| Continuous review, order-up-to | $(s,S)$ or min-max | When IP is at or below $s$, order up to $S$ | Store and DC min-max replenishment |
| Periodic review, order-up-to | $(R,S)$ | Every $R$ periods, order up to $S$ | Store ordering on a delivery calendar |
| Periodic review with trigger | $(R,s,S)$ | Every $R$ periods, order up to $S$ only if IP $\le s$ | Items with significant fixed order or handling cost |
| One-for-one base stock | $(S-1,S)$ | Each unit sold triggers one unit of reorder | Slow, high-value items, spare parts-like retail items |
| Time-phased netting | DRP | Net forecast against stock and receipts across periods | DC networks planning against promotions |
| Demand-driven buffers | Buffer zones | Net flow position compared against red, yellow, and green zone thresholds | Decoupling points in networks with volatile demand |
| Two-bin / kanban | n/a | An empty bin triggers a reorder | Low-technology, low-value items |

#### Core Formulas

Let $d$ be mean demand per period, $\sigma_d$ the standard deviation of per-period demand or forecast error, $L$ the mean lead time, $\sigma_L$ the lead-time standard deviation, and $z=\Phi^{-1}(CSL)$ the service factor under a normal approximation.

Continuous review, with lead-time variability:

$$s = dL + z\sqrt{L\sigma_d^2 + d^2\sigma_L^2}$$

Periodic review, with review period $R$:

$$S = d(R+L) + z\sqrt{(R+L)\sigma_d^2 + d^2\sigma_L^2}$$

Order quantity for a periodic policy, before rounding:

$$q = \max\left(0,\; S - IP\right)$$

For an economic fixed order quantity at a node with annual demand $D$, fixed cost per order $K$, and annual holding cost per unit $h$:

$$Q^{EOQ} = \sqrt{\frac{2DK}{h}}$$

The EOQ formula is rarely applied directly at store level, because handling cost per case dominates and constraints (case pack, truck fill) override it. It remains useful at DCs and for supplier orders with a real fixed cost.

The expected shortage per cycle under normal demand is $\sigma_{R+L}\,G(z)$, where $G(z)=\varphi(z)-z\left(1-\Phi(z)\right)$ is the standard normal loss function. This gives an approximate fill rate for a periodic policy:

$$\beta \approx 1 - \frac{\sigma_{R+L}\,G(z)}{dR}$$

This approximation is slightly conservative because it counts shortage over the whole protection interval. The key point is that **a 97.5% cycle service level usually corresponds to a much higher fill rate**, so the two must not be used interchangeably in service targets.

**Example**

```python
from math import sqrt, ceil
from statistics import NormalDist

nd = NormalDist()
d, sd = 40.0, 12.0            # mean and std dev of daily demand (units/day)
L, R = 3, 2                   # lead time and review period (days)
csl = 0.975
z = nd.inv_cdf(csl)

# Periodic review (R, S)
sigma_RL = sd * sqrt(R + L)
ss_periodic = z * sigma_RL
S = d * (R + L) + ss_periodic
ip = 120                      # on-hand + on-order - committed
raw = max(0.0, S - ip)
case_pack = 12
order_units = ceil(raw / case_pack) * case_pack

G = nd.pdf(z) - z * (1 - nd.cdf(z))
fill_rate = 1 - sigma_RL * G / (d * R)

# Continuous review (s, Q) for comparison
ss_cont = z * sd * sqrt(L)
rop = d * L + ss_cont

print(f"z={z:.4f}  sigma(R+L)={sigma_RL:.2f}")
print(f"Periodic: SS={ss_periodic:.1f}  S={S:.1f}  raw order={raw:.1f}  rounded={order_units} units")
print(f"Approx. fill rate={fill_rate:.2%}")
print(f"Continuous: SS={ss_cont:.1f}  ROP={rop:.1f}")
```

**Output**

Approximate values from the formulas (run the script to confirm):

- $z \approx 1.96$ and $\sigma_{R+L} \approx 26.83$ units
- Periodic review: safety stock ≈ 52.6, order-up-to level $S \approx 252.6$, raw order ≈ 132.6, rounded to 144 units (12 cases of 12)
- Approximate fill rate ≈ 99.7%
- Continuous review: safety stock ≈ 40.7 and reorder point ≈ 160.7

The periodic policy needs about 29% more safety stock than the continuous policy ($\sqrt{5/3}\approx 1.29$) for the same service factor, because it must cover the review period as well as the lead time. The assumptions are independent, normally distributed daily demand with stable parameters, which break down for promoted and intermittent items.

#### Sizing on Forecast Error, Not Demand Variability

The $\sigma_d$ in the formulas above should be the standard deviation of **forecast error** over the relevant lead time, not the standard deviation of historical demand. A strong forecast explains seasonality and promotions, so using raw demand variability overstates uncertainty and inflates safety stock. Using error from a different forecast horizon than the protection interval understates it. For intermittent or slow items the normal approximation is poor, and quantile or count-distribution methods (for example Poisson or negative binomial) should be used so that the order-up-to level is a direct quantile of protection-interval demand: $S = F^{-1}_{D_{R+L}}(CSL)$.

### Store-Level Replenishment

#### Constraints on the Executable Order

An unconstrained order-up-to level becomes a practical order after these steps:

1. **Presentation floor.** Order-up-to is at least the presentation minimum: $S' = \max(S, PM)$.
2. **Capacity ceiling.** On-hand plus incoming must not exceed shelf plus backroom capacity for the item.
3. **Pack rounding.** Order in multiples of the inner pack, case, or layer.
4. **Minimum order and truck fill.** Combine lines to meet drop minimums, and trim or add lines to fill a delivery vehicle efficiently.
5. **Budget and promotional holds.** Apply category open-to-buy limits, promotional allocations, and new-item caps.

Case-pack rounding introduces a systematic bias. Always rounding up inflates average stock for slow items, and always rounding down raises stock-out risk. For very slow items a rounding rule that compares the expected cost of each option is more accurate than a fixed direction.

#### Inventory Record Accuracy and Phantom Inventory

Replenishment triggers off the system's stock figure. If the system believes a unit exists that does not (theft, damage, misplacement, receiving error), no order is triggered and the shelf stays empty. This is known as **phantom inventory**. DeHoratius and Raman (2008) reported that a large share of inventory records in a sample of retail stores were inaccurate, and the finding has been repeated in later studies, which is why record accuracy is treated as a core replenishment input.

A practical detector flags items that show positive on-hand but unexpectedly zero sales. If daily demand is approximately Poisson with mean $\lambda$, the probability of $n$ consecutive zero-sale days is $e^{-\lambda n}$.

**Example**

An item averaging $\lambda = 3$ units per day with 8 units on hand records zero sales for 3 days. The probability under normal demand is $e^{-9} \approx 0.00012$, so the system flags the record for a count and temporarily boosts the replenishment alert. Thresholds should account for known causes of zero sales, such as a display change or price error.

Other controls include rolling cycle counts prioritized by velocity and value, adjustment-pattern analysis, RFID or electronic shelf sensing where economical, and receiving audits at the dock.

#### Order Cadence and Delivery Calendars

Stores usually order against a fixed delivery calendar. An illustrative structure:

| Category | Order cutoff | Delivery | Review period $R$ | Notes |
| --- | --- | --- | --- | --- |
| Fresh and chilled | Daily, early afternoon | Next morning | 1 day | Short shelf life, tight cutoffs |
| Ambient fast movers | Mon, Wed, Fri | 2 days after cutoff | 2 to 3 days | Aligned with truck routes |
| Ambient slow movers | Weekly | 3 to 5 days after cutoff | 7 days | Consolidated for truck fill |
| General merchandise | Weekly or biweekly | Variable | 7 to 14 days | Larger packs, promotional builds |

Delivery frequency is a cost trade-off. More frequent, smaller drops lower store holding cost, shelf gaps, and waste but raise transport and handling cost per case. The optimum depends on item velocity, shelf life, and how labor and trucks are priced.

#### Slow and Intermittent Items

For items that sell a few units per month, a $(S-1,S)$ one-for-one policy, or a min-max with $s = PM$ and a small $S$, avoids both over-stocking and repeated stock-outs. Standard normal-based safety stock is unreliable here, so count-distribution quantiles or simple service-driven rules are used. Items with low sales and high value may be moved from store replenishment to central stocking with ship-to-store or direct-to-customer fulfillment.

### Distribution Center to Store: Allocation and Flow

#### Replenishment, Allocation, and Cross-Docking

| Mode | Description | When it fits |
| --- | --- | --- |
| Pull replenishment | Store orders trigger DC picks from stock | Continuing, forecastable items |
| Push allocation | The DC decides how to split a received quantity across stores | New items, seasonal buys, promotions |
| Cross-dock / flow-through | Inbound stock is sorted and shipped out with minimal storage | Fresh items, promotions, high-velocity lines |
| Hold-back | A share of receipts is kept at the DC to steer later to stores with demand | Uncertain demand, early-season items |

#### Fair-Share Allocation When Supply Is Short

When the DC has less stock than store requirements, an allocation rule decides who gets it. Proportional-to-order rules reward inflated orders (shortage gaming). A more defensible rule equalizes **days of supply** after allocation, which water-fills toward the stores with the least coverage:

$$a_i = \max\left(0,\; \theta\, d_i - I_i\right), \qquad \sum_i a_i = A$$

Here $a_i$ is the allocation to store $i$, $d_i$ its demand rate, $I_i$ its inventory position, $A$ the available quantity, and $\theta$ the common days-of-supply level solved so the allocations sum to $A$.

**Example**

```python
def equalize_dos(avail, stores):
    """stores: list of (name, daily_demand, inventory_position)."""
    s = sorted(stores, key=lambda x: x[2] / x[1])
    cum_d = cum_i = 0.0
    level = None
    for idx, (_, d, inv) in enumerate(s):
        cum_d += d
        cum_i += inv
        level = (avail + cum_i) / cum_d
        nxt = s[idx + 1][2] / s[idx + 1][1] if idx + 1 < len(s) else float("inf")
        if level <= nxt:
            break
    return level, {n: max(0.0, level * d - inv) for n, d, inv in stores}

stores = [("A", 50, 100), ("B", 30, 0), ("C", 20, 60)]
level, alloc = equalize_dos(1000, stores)
print(f"common days of supply: {level:.1f}")
for name, units in alloc.items():
    print(name, round(units))
```

**Output**

- Common days of supply: 11.6
- Store A: 480 units, Store B: 348 units, Store C: 172 units (total 1,000)

Every store ends at 11.6 days of supply. In practice allocations are rounded to case packs, capped by store capacity, and checked against presentation minimums.

#### Multi-Echelon Considerations

Treating each node independently ignores the interaction between the DC and the stores. A standard result from multi-echelon theory (Clark and Scarf, 1960) is that **base-stock policies are optimal for serial two-stage systems**, with the upstream base-stock level set using the downstream node's shortage penalty. For divergent networks (one DC feeding many stores), exact solutions are harder, and practitioners use approximations. A common simplification is to size the DC on the **aggregate store demand over the DC's lead time** and let store base-stock levels absorb the last-mile uncertainty. Risk pooling means central stock needs less safety stock than the sum of store stocks, but only when store demand is not strongly correlated and DC lead times are reliable.

### Supplier to Retailer: Collaborative Models

```mermaid
sequenceDiagram
    participant Store as Store POS and stock
    participant Hub as Retailer data hub
    participant Sup as Supplier planning system
    participant DC as Retailer DC
    Store->>Hub: Daily sales and on-hand
    Hub->>Sup: Share POS, DC stock, promotions, open orders
    Sup->>Sup: Forecast, net against DC stock, apply min-max
    Sup->>Hub: Proposed replenishment order or ASN
    Hub->>DC: Order acknowledged within agreed band
    DC->>Store: Store deliveries on calendar
    Hub->>Sup: Exception report: stock-outs, excess, expiry risk
```

| Model | Who decides the order | Data shared | Ownership of stock | Key risks |
| --- | --- | --- | --- | --- |
| Retailer-managed (traditional) | Retailer | Orders only | Retailer on receipt | Supplier sees only lumpy orders, causing amplification |
| Continuous replenishment (CRP) | Supplier proposes, retailer approves or auto-accepts | POS or warehouse withdrawals | Retailer on receipt | Dependence on data timeliness |
| Vendor-managed inventory (VMI) | Supplier within agreed min and max | Stock, sales, promotions | Retailer on receipt, or supplier if consigned | Supplier errors, unaligned incentives, overlapping forecasts |
| Consignment | Often supplier | Stock and sales | Supplier until sale | Supplier carries stock cost |
| Scan-based trading | Either | POS | Supplier until scanned at POS | Shrink allocation disputes |
| Collaborative planning, forecasting, and replenishment (CPFR) | Joint | Joint plans, exceptions | Per contract | Process overhead, requires trust |

Order variability amplification across a chain was described by Lee, Padmanabhan, and Whang (1997), who identified demand signal processing, rationing and shortage gaming, order batching, and price fluctuations as causes. Sharing sales data and smoothing order patterns (more frequent, smaller orders) reduce this amplification, and VMI and CRP are practical vehicles for both.

Practical agreements for collaborative models typically cover:

- **Min and max bands** per item and location, plus the authority to deviate in promotions.
- **Data requirements:** frequency, latency, and quality thresholds for POS and stock data.
- **Service targets and penalties:** fill rate, on-time delivery, and out-of-stock thresholds.
- **Ownership transfer point:** at dock receipt, at DC release, or at point of sale.
- **Exception handling:** who resolves phantom stock, data gaps, and forecast disputes.

### Forecast-Driven and Demand-Sensing Replenishment

Forecast-driven replenishment replaces the history-based mean and variance with a forecast and error estimate for each item, location, and day:

- **Baseline forecasts** reflect seasonality, trend, price, and promotion calendars.
- **Demand sensing** adjusts short-horizon forecasts using the latest POS, weather, and events. Its value is greatest for fast movers and perishables, with benefits that depend on data and category [Inference, as benefit size varies widely by implementation].
- **Probabilistic forecasts** provide quantiles directly, so the order-up-to level can be read as a quantile without a normality assumption.
- **Promotion handling:** a promotional uplift forecast drives the build quantity, and post-promotion demand dips must be modeled to avoid over-ordering after the event.
- **Censored demand:** stock-outs hide true demand, so sales during stock-out periods should be down-weighted or imputed before they enter the forecast, otherwise the system learns to under-order and reinforces the stock-out.

### Perishable and Short-Life Items

For an item with a single-day life, the order quantity follows the newsvendor model. With unit selling price $p$, unit cost $c$, and salvage value $s$, the underage cost is $C_u = p - c$ and the overage cost is $C_o = c - s$:

$$CR = \frac{C_u}{C_u + C_o}, \qquad Q^* = \mu + z\sigma, \quad z = \Phi^{-1}(CR)$$

**Example**

A fresh item sells at $2.00, costs $1.20, and has no salvage value. Demand is $N(100, 20^2)$ units.

- $C_u = 0.80$, $C_o = 1.20$, so $CR = 0.80/2.00 = 0.40$
- $z = \Phi^{-1}(0.40) \approx -0.2533$
- $Q^* = 100 - 0.2533 \times 20 \approx 94.9$, rounded to 95 units

**Output**

The optimal order is below mean demand, because the cost of a leftover unit exceeds the margin on a lost sale. Raising the salvage value (for example, by a reduced-price end-of-day sale) moves the critical ratio up and the order quantity toward the mean.

For items with a multi-day shelf life, the age profile of stock matters. A stock-up-to rule based only on total inventory ignores units that will expire before they sell. Age-aware models track units by remaining life, issue stock FEFO (first-expired-first-out) at the DC and FIFO at the shelf, and subtract near-expiry units from usable inventory when computing the order. Additional levers include dynamic markdown of near-expiry stock, shorter order cutoffs, and smaller, more frequent deliveries. Temperature-controlled items also require cold-chain continuity records at each handoff.

### Omnichannel Replenishment

When stores also serve online demand (pick-up in store, ship-from-store, delivery from store), replenishment must protect two demand streams with one stock pool.

- **Available-to-promise at the store** should include a buffer so the online channel does not sell the last shelf units:

$$ATP_{store} = \max\left(0,\; OH - PM - B\right)$$

where $B$ is a buffer sized on the short-term uncertainty of in-store demand and pick-time delay.

- **Pick accuracy and substitution rules** feed back into stock accuracy, since picking errors and unrecorded substitutions create phantom inventory.
- **Node selection** for online orders trades off shipping cost, stock risk at the source store, and delivery promise. Pulling stock from stores with high local demand raises their stock-out risk.
- **Replenishment frequency** for dark stores and micro-fulfillment nodes is typically high, with thresholds checked several times per day against small assortments.

### Seasonal and Fashion Items

Items with a single buy and a hard end date do not use steady-state replenishment. They follow a **buy once, allocate in waves** pattern, in which a portion of receipts is held at the DC and released to stores according to early sell-through, and chase reorders occur only where flexible supplier capacity exists. Time-limited items follow a pace-to-plan logic: the replenishment trigger is deviation from the planned sell-through curve rather than a stock level against a fixed reorder point. Slow performers are transferred between stores before any price reduction is considered, because a transfer preserves margin at the cost of freight and handling.

### Model Selection Framework

| Item or situation | Preferred model | Rationale |
| --- | --- | --- |
| Stable fast mover, ambient | Periodic order-up-to with forecast-based $S$ | Predictable demand, calendar-aligned delivery |
| Promoted item | Forecast-driven with promotion uplift and post-promo dip | History is not representative |
| Slow mover, low value | Min-max with $s=PM$, case-pack aware | Avoids repeated tiny orders |
| Slow mover, high value | One-for-one or centrally held with direct fulfillment | Holding cost and obsolescence risk |
| Fresh, short life | Newsvendor or age-aware, daily order | Waste dominates the cost |
| New item | Allocation with hold-back, like-item forecast | No history |
| Seasonal, single buy | Pace-to-plan allocation | Hard end date |
| Supplier with strong data capability | VMI or CRP within min-max bands | Better forecast and lower order amplification |
| Large-store, many-SKU assortment | Automatic ordering with exception review | Human review cannot scale to all lines |

### Systems and Data Architecture

| Capability | Typical system | Key data |
| --- | --- | --- |
| Demand forecasting | Forecasting engine | Sales history, price, promotions, weather, events |
| Replenishment calculation | Replenishment or auto-ordering module | Forecast, stock, policy parameters, calendars |
| Inventory records | Perpetual inventory, store systems | On-hand, on-order, adjustments, counts |
| Warehouse | WMS | Stock by lot and location, pick status |
| Transport | TMS | Routes, loads, delivery windows |
| Order management | OMS | Orders, reservations, ATP |
| Supplier collaboration | EDI, portal, API | Purchase orders, ASN, invoices, shared forecasts |
| Item and location master data | MDM | Pack hierarchy, lead times, capacities, assortment |
| Monitoring | Analytics and alerting | In-stock rates, exceptions, forecast accuracy |

Order and shipment messages commonly use EDI standards (for example ANSI X12 or UN/EDIFACT purchase order and advance ship notice messages), and item, logistic-unit, and location identification uses GS1 keys (GTIN, SSCC, GLN). The design principle that works best is a single master-data foundation (pack sizes, lead times, capacities) with replenishment parameters held as versioned configuration, plus an event stream for stock changes so inventory position is current when the order is computed.

#### SQL: Replenishment Recommendation

```sql
WITH pos AS (
    SELECT p.store_id, p.sku_id,
           ip.on_hand + ip.on_order - ip.committed AS inventory_position
    FROM inventory_position ip
    JOIN item_store p ON p.store_id = ip.store_id AND p.sku_id = ip.sku_id
),
calc AS (
    SELECT p.store_id, p.sku_id, p.inventory_position,
           f.forecast_units_protection  AS mu,       -- forecast over R+L
           f.forecast_error_sd          AS sigma,    -- error std dev over R+L
           c.service_z, c.presentation_min, c.capacity_max, c.case_pack,
           f.forecast_units_protection + c.service_z * f.forecast_error_sd AS raw_target
    FROM pos p
    JOIN forecast_protection f ON f.store_id = p.store_id AND f.sku_id = p.sku_id
    JOIN replenishment_params c ON c.store_id = p.store_id AND c.sku_id = p.sku_id
),
bounded AS (
    SELECT *,
           CASE WHEN raw_target < presentation_min THEN presentation_min
                WHEN raw_target > capacity_max     THEN capacity_max
                ELSE raw_target END AS order_up_to
    FROM calc
)
SELECT store_id, sku_id, inventory_position, order_up_to,
       CASE
         WHEN inventory_position >= order_up_to THEN 0
         ELSE CEIL((order_up_to - inventory_position) * 1.0 / case_pack) * case_pack
       END AS recommended_units
FROM bounded;
```

Table and column names are illustrative. The query assumes forecasts and error estimates are already aligned to each item's protection interval, and that rounding to case pack follows a round-up rule, which should be reviewed per item class.

#### Configuration: Policy Parameters by Item Class

```yaml
replenishment_policy:
  classes:
    - id: FAST_AMBIENT
      model: periodic_order_up_to
      review_period_days: 2
      service_level_target: 0.975       # cycle service level; tune against fill-rate goals
      safety_stock_basis: forecast_error
      rounding: case_up
      override_tolerance_pct: 20
    - id: SLOW_AMBIENT
      model: min_max
      min: presentation_min
      max_days_of_supply: 21
      rounding: case_nearest
    - id: FRESH
      model: newsvendor_daily
      critical_ratio_source: margin_and_waste_cost
      cutoff_local_time: "13:30"
      remaining_life_min_pct_on_receipt: 70
    - id: NEW_ITEM
      model: allocation_with_holdback
      holdback_pct: 30                  # illustrative placeholder
      release_trigger: weeks_of_supply_below_target
  exceptions:
    zero_sales_flag_days: 3
    phantom_stock_count_trigger: true
    order_shock_pct_vs_trailing_4wk: 50
```

All values are placeholders and should be derived from item economics, service data, and the actual delivery network.

### KPIs and Governance

| KPI | Definition | Purpose |
| --- | --- | --- |
| In-stock rate / OSA | Share of item-store-days available on shelf | Primary availability measure |
| Fill rate (DC and supplier) | Units shipped ÷ units ordered | Service from upstream |
| OTIF | Orders delivered on time and in full ÷ orders | Reliability of lead time |
| Days of supply | On-hand ÷ average daily demand | Coverage adequacy |
| Inventory turns | Cost of goods sold ÷ average inventory | Capital productivity |
| GMROI | Gross margin ÷ average inventory at cost | Margin return on inventory |
| Forecast bias and WMAPE | See formulas below | Forecast quality |
| Inventory record accuracy | Counted ÷ system units within tolerance | Trigger reliability |
| Order override rate | Share of orders changed by users | Model trust and parameter issues |
| Waste and expiry | Units or value written off ÷ receipts | Perishable control |
| Order cycle time | Hours from trigger to shelf | Lead-time performance |

$$WMAPE = \frac{\sum |A_i - F_i|}{\sum A_i}, \qquad Bias = \frac{\sum (F_i - A_i)}{\sum A_i}$$

Studies of retail shelf availability have commonly reported out-of-stock rates in the mid-to-high single-digit percentage range [Unverified; values vary by study, country, and category]. Many of these shortages are attributed to store-level ordering and shelf-execution problems rather than shortages upstream, which is why store replenishment and record accuracy receive so much attention.

Governance typically includes a parameter review cadence (service targets, lead times, capacities) per item class, override analysis (do manual overrides improve or worsen outcomes?), supplier scorecards, a forecast-value-added check against naive baselines, and a change process for algorithms and thresholds.

### Common Failure Modes

- **Wrong inventory position:** phantom stock, unrecorded damage, or unreceived deliveries produce wrong orders.
- **Stale lead times:** parameters set once and never reviewed, while actual lead times drift.
- **Safety stock on demand variability:** using raw demand deviation instead of forecast error either over-stocks or under-protects.
- **Mixing service metrics:** setting a cycle service level target but reporting fill rate, which hides the gap.
- **Ignoring constraints:** unconstrained orders that exceed shelf capacity or miss truck fill create backroom overflow and labor spikes.
- **Always-round-up packs:** systematic over-stock for slow items.
- **Over-reliance on history for promotions:** no uplift or dip modeling.
- **Censored-demand loop:** stock-outs reduce recorded sales, which lowers the forecast and perpetuates stock-outs.
- **Shortage gaming:** proportional allocation rewards inflated orders.
- **Overriding the model without feedback:** frequent manual changes with no tracking of whether they helped.
- **VMI without governance:** the supplier controls replenishment with no agreed bands or exception rules, which can cause excess stock or unnoticed stock-outs.
- **Ignoring perishability:** a total-stock rule applied to items whose usable stock is a fraction of the total.

**Conclusion**

Retail replenishment is a layered control problem. Each hop from supplier to shelf needs a policy matched to the item's demand pattern, shelf life, value, and the quality of available data. The mathematics of order-up-to levels, safety stock, newsvendor trade-offs, and fair-share allocation are well established, but outcomes depend on accurate inventory positions, realistic lead times, forecasts sized to the correct protection interval, and executable orders that respect packs, capacity, and delivery calendars. Collaborative models such as VMI and CRP extend the same logic across company boundaries by moving the decision to the party with the best information, provided that governance and incentives are aligned.

**Related Topics**

- Safety stock optimization and service-level trade-offs
- Multi-echelon inventory optimization and risk pooling
- Distribution requirements planning and allocation engines
- Demand sensing and probabilistic forecasting
- Vendor-managed inventory and consignment agreements
- Collaborative planning, forecasting, and replenishment
- Inventory record accuracy, cycle counting, and RFID
- Perishable inventory models and dynamic markdown
- Store-level execution: planogram compliance and shelf-gap detection
- Omnichannel inventory allocation and available-to-promise
- Promotion forecasting and post-promotion demand dips
- Order amplification (bullwhip) measurement and mitigation