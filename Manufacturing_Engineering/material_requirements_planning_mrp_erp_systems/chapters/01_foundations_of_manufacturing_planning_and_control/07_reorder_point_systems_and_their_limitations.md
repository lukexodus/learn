## Reorder Point Systems and Their Limitations


### Introduction

A **reorder point (ROP) system** is an inventory control method in which a replenishment order is triggered whenever the **inventory position** of an item falls to or below a predetermined level, the **reorder point**. It is the classical statistical inventory control technique and the practical embodiment of the continuous-review $(s, Q)$ and $(s, S)$ policies.

Reorder point systems dominated inventory management before computers made time-phased planning affordable. Their central idea is simple: **replenish when stock has fallen low enough that, on average, it will last through the replenishment lead time**. The method requires no product structure information, no master schedule, and little computation, which explains both its long-standing popularity and its role as the foil against which Orlicky's argument for MRP was made.

The method is well founded for **independent demand** (finished goods, service parts, MRO supplies), where demand is approximately continuous and forecastable only statistically. It is poorly founded for **dependent demand** (components and materials driven by a parent schedule), where demand is lumpy, time-phased, and computable. Understanding exactly why it fails there is a core prerequisite for understanding MRP.

**Key Points**

- ROP systems are **event-triggered** (inventory position reaches a level) rather than **schedule-triggered** (a plan says an order is due).
- The reorder point equals **expected lead-time demand plus safety stock**.
- The method assumes demand is **continuous, independent across time, and stationary**. These assumptions hold reasonably for independent demand and fail for dependent demand.
- Limitations include lumpiness, ignorance of known future requirements, inflated safety stock, poor coordination across items, and no integration with capacity or the master schedule.
- ROP systems remain the correct tool for many items in modern ERP systems (spares, MRO, C-items, finished goods with steady demand, and kanban-style replenishment).
- Behavior of the policies below depends on the demand distribution, lead-time variability, and data accuracy; formulas rest on stated assumptions.

---

### Definitions and Terminology

| Term | Definition |
| --- | --- |
| **On-hand inventory** | Physical units currently in stock |
| **On-order (scheduled receipts)** | Units ordered but not yet received |
| **Backorders** | Customer demand not yet filled from stock |
| **Committed or allocated stock** | Units reserved for specific orders |
| **Inventory position (IP)** | $\text{On-hand} + \text{On-order} - \text{Backorders} - \text{Committed}$ |
| **Reorder point ($s$ or ROP)** | The inventory position at which a new order is triggered |
| **Order quantity ($Q$)** | Fixed quantity ordered each time |
| **Order-up-to level ($S$)** | Target inventory position to which an order brings stock |
| **Lead time ($L$)** | Elapsed time from order placement to receipt |
| **Lead-time demand (LTD)** | Total demand during the replenishment lead time |
| **Safety stock (SS)** | Buffer held to protect against demand and lead-time variability |
| **Cycle stock** | Inventory depleted by average demand between replenishments |
| **Review period ($R$)** | Interval between inventory checks (zero for continuous review) |

**Why inventory position and not on-hand**

Triggering on on-hand inventory alone would repeatedly reorder while a prior order is still in transit. Using inventory position ensures that orders already placed are counted, so exactly one order is outstanding per trigger event (assuming $Q \ge s$ demand consumption rules below).

---

### Inventory Behavior Under a Reorder Point System

Under an $(s, Q)$ policy with constant demand and lead time, inventory follows a sawtooth pattern: it declines at the demand rate, an order is placed when the position reaches $s$, and stock is replenished $L$ time units later.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Reorder Point Inventory Cycle (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Reorder Point Inventory Cycle (svg_diagram)</text>
<line x1="90" y1="400" x2="850" y2="400" stroke="#333" marker-end="url(#ax)" />
<line x1="90" y1="400" x2="90" y2="50" stroke="#333" marker-end="url(#ax)" />
<text x="470" y="440" text-anchor="middle" font-size="12">Time</text>
<text x="50" y="230" text-anchor="middle" font-size="12" transform="rotate(-90 50 230)">On-hand inventory</text>
<line x1="90" y1="330" x2="850" y2="330" stroke="#4f9a4f" stroke-dasharray="5 4" />
<text x="860" y="334" font-size="11" fill="#4f9a4f">Safety stock</text>
<line x1="90" y1="230" x2="850" y2="230" stroke="#c0392b" stroke-dasharray="5 4" />
<text x="860" y="234" font-size="11" fill="#c0392b">ROP</text>
<polyline points="90,90 300,230 320,235 320,90" fill="none" stroke="#4a78b5" stroke-width="2" />
<polyline points="320,90 530,230 550,235 550,90" fill="none" stroke="#4a78b5" stroke-width="2" />
<polyline points="550,90 760,230 780,235" fill="none" stroke="#4a78b5" stroke-width="2" />
<line x1="300" y1="230" x2="300" y2="415" stroke="#999" stroke-dasharray="3 3" />
<line x1="320" y1="90" x2="320" y2="415" stroke="#999" stroke-dasharray="3 3" />
<text x="310" y="428" text-anchor="middle" font-size="11">Order placed | Receipt (lead time L)</text>

<text x="200" y="85" text-anchor="middle" font-size="11">Q + SS</text>

<text x="410" y="60" text-anchor="middle" font-size="11">Order quantity Q</text>

<line x1="320" y1="70" x2="320" y2="90" stroke="#333" />

</svg>

Note: the diagram is schematic. In it, the order is placed when the position reaches the ROP line, and the stock arriving after the lead time restores the level while safety stock is preserved.

**Average inventory** under constant demand:

$$\bar{I} = \frac{Q}{2} + SS$$

**Cycle time between orders**:

$$T = \frac{Q}{D}$$

where $D$ is the demand rate.

---

### The Reorder Point Formula

#### Deterministic case

With constant demand rate $d$ per period and constant lead time $L$ periods:

$$ROP = d \cdot L$$

No safety stock is needed because there is no uncertainty.

#### With safety stock

$$ROP = \mu_{LTD} + SS$$

where $\mu_{LTD}$ is the mean lead-time demand.

#### Variable demand, constant lead time

If per-period demand has mean $\bar{d}$ and standard deviation $\sigma_d$, and periods are independent and identically distributed, then lead-time demand has mean $\bar{d}L$ and standard deviation $\sigma_d\sqrt{L}$:

$$SS = z\,\sigma_d\sqrt{L}, \qquad ROP = \bar{d}L + z\,\sigma_d\sqrt{L}$$

where $z$ is the standard normal quantile corresponding to the target **cycle service level** (probability of no stockout during a lead time).

| Cycle Service Level | $z$ |
| --- | --- |
| 84% | 1.00 |
| 90% | 1.28 |
| 95% | 1.645 |
| 97.5% | 1.96 |
| 99% | 2.33 |
| 99.9% | 3.09 |

#### Variable demand and variable lead time

If lead time has mean $\bar{L}$ and standard deviation $\sigma_L$, independent of demand:

$$\sigma_{LTD} = \sqrt{\bar{L}\,\sigma_d^2 + \bar{d}^{\,2}\sigma_L^2}$$



$$SS = z\,\sigma_{LTD}, \qquad ROP = \bar{d}\bar{L} + z\,\sigma_{LTD}$$

#### Using forecast error instead of demand variability

When a forecast is used, safety stock should be based on the standard deviation of **forecast error** over the lead time, $\sigma_e$, rather than the raw variability of demand:

$$SS = z\,\sigma_e\sqrt{L}$$

with $\sigma_e$ estimated from MAD as $\sigma_e \approx 1.25\,MAD$ (a common approximation under normally distributed errors). This approximation holds for normal errors and the relationship can vary if errors are not normal.

**Example 1: constant lead time**

Weekly demand: mean 200 units, standard deviation 40. Lead time 4 weeks. Target cycle service level 95% ($z = 1.645$).

$$\sigma_{LTD} = 40\sqrt{4} = 80$$



$$SS = 1.645 \times 80 = 131.6 \approx 132$$



$$ROP = 200 \times 4 + 132 = 932 \text{ units}$$

**Example 2: variable lead time**

Same demand, but lead time averages 4 weeks with standard deviation 1 week.

$$\sigma_{LTD} = \sqrt{4 \times 40^2 + 200^2 \times 1^2} = \sqrt{6400 + 40000} = \sqrt{46400} \approx 215.4$$



$$SS = 1.645 \times 215.4 \approx 354$$



$$ROP = 800 + 354 = 1{,}154 \text{ units}$$

Lead-time variability of one week nearly triples the safety stock. This is a general property: lead-time variability is often a more powerful driver of safety stock than demand variability.

#### Service level measures

Two distinct service definitions are used and are frequently confused:

| Measure | Definition | Relationship to $z$ |
| --- | --- | --- |
| **Cycle service level (type 1)** | Probability of no stockout in a replenishment cycle | Direct: $P(Z \le z)$ |
| **Fill rate (type 2)** | Fraction of demand satisfied from stock | Requires the loss function |

**Fill rate** for an $(s, Q)$ policy with normally distributed lead-time demand:

$$FR = 1 - \frac{\sigma_{LTD}\,G(z)}{Q}$$

where $G(z)$ is the standard normal **loss function**:

$$G(z) = \phi(z) - z\left[1 - \Phi(z)\right]$$

with $\phi$ the standard normal density and $\Phi$ its cumulative distribution. Solving for the $z$ that achieves a target fill rate yields:

$$G(z) = \frac{(1 - FR)\,Q}{\sigma_{LTD}}$$

**Example**: $Q = 500$, $\sigma_{LTD} = 80$, target fill rate 98%. Then $G(z) = 0.02 \times 500 / 80 = 0.125$. From standard normal loss function tables, $G(z) = 0.125$ corresponds to $z \approx 0.72$ (approximate; use a table or numerical solver). Safety stock is $0.72 \times 80 \approx 58$ units, far lower than the 132 units needed for a 95% cycle service level in Example 1. This shows that a **cycle service level of 95% and a fill rate of 98% are different targets** with different inventory implications.

---

### Types of Reorder Point Policies

| Policy | Notation | Review | Trigger | Order Amount | Typical Use |
| --- | --- | --- | --- | --- | --- |
| **Fixed order quantity** | $(s, Q)$ | Continuous | $IP \le s$ | Fixed $Q$ | Items with high ordering cost or supplier lot constraints |
| **Min-max** | $(s, S)$ | Continuous | $IP \le s$ | $S - IP$ | Items where demand can jump by more than one unit at a time |
| **Periodic review, order-up-to** | $(R, S)$ | Every $R$ periods | Every review | $S - IP$ | Items reviewed on a schedule (grouped ordering, supplier route days) |
| **Periodic review with reorder point** | $(R, s, S)$ | Every $R$ periods | $IP \le s$ at review | $S - IP$ | Combines scheduled review with min-max ordering |
| **Two-bin system** | Visual $(s, Q)$ | Physical | Empty bin | Refill quantity equals a bin | Low-value C-items |
| **Kanban** | Signal-based | Physical/electronic | Container empty | Container quantity | Repetitive supply (see push vs pull topic) |

```mermaid
flowchart TD
    A[Demand consumes stock] --> B[Compute inventory position IP]
    B --> C{IP at or below reorder point s?}
    C -->|no| A
    C -->|yes| D{Policy type}
    D -->|s, Q| E[Order fixed quantity Q]
    D -->|s, S| F[Order S minus IP]
    E --> G[Supplier or shop delivers after lead time L]
    F --> G
    G --> H[Receipt increases on-hand]
    H --> A
```

#### $(s, S)$ policy detail

When individual transactions can exceed one unit, inventory position can overshoot the reorder point:

$$IP_{\text{after transaction}} < s$$

so a fixed $Q$ may leave the position below $s$ after ordering. The min-max form orders $S - IP$, guaranteeing that position is restored to $S$. The relationship between the two is:

$$S = s + Q \quad \text{(approximately, when overshoot is small)}$$

#### Periodic review $(R, S)$ policy

Protection is needed over the review period plus the lead time, so the order-up-to level is:

$$S = \bar{d}(R + L) + z\,\sigma_d\sqrt{R + L}$$

Safety stock is higher than under continuous review by the factor $\sqrt{(R+L)/L}$, all else equal, because the system is blind between reviews.

**Example**: $\bar{d} = 200$, $\sigma_d = 40$, $L = 4$, $R = 2$, $z = 1.645$.

$$S = 200 \times 6 + 1.645 \times 40 \times \sqrt{6} = 1200 + 161.2 \approx 1{,}361$$

Compare with continuous review ($ROP = 932$ plus average cycle stock). The periodic system carries 161 units of safety stock versus 132, the price of not monitoring continuously.

---

### Determining the Order Quantity

#### Economic Order Quantity (EOQ)

For constant demand $D$ per year, ordering (or setup) cost $S_o$ per order, and holding cost per unit per year $h$:

$$Q^{*} = \sqrt{\frac{2DS_o}{h}}$$

Total annual relevant cost:

$$TC(Q) = \frac{D}{Q}S_o + \frac{Q}{2}h + \text{(safety stock cost)} + \text{(purchase cost)}$$

At $Q^{*}$, ordering cost equals holding cost, and total relevant cost is:

$$TC(Q^{*}) = \sqrt{2DS_o h}$$

The cost curve is flat near the optimum: a 20% error in $Q$ increases relevant cost by only about 2%. This robustness is the reason EOQ is used widely despite uncertain cost inputs.

**Example**: $D = 10{,}400$ units per year (200 per week), $S_o = \$60$, $h = \$4$ per unit per year.

$$Q^{*} = \sqrt{\frac{2 \times 10{,}400 \times 60}{4}} = \sqrt{312{,}000} \approx 559 \text{ units}$$

Orders per year: $10{,}400 / 559 \approx 18.6$. Time between orders: about 2.8 weeks.

#### EOQ with finite production rate (EPQ)

When replenishment arrives gradually at production rate $p > d$:

$$Q^{*} = \sqrt{\frac{2DS_o}{h\,(1 - d/p)}}$$

#### EOQ with quantity discounts and other constraints

Practical order quantities are modified by supplier price breaks, container or pallet multiples, minimum order quantities, and shelf life. The unconstrained EOQ is then a starting point that is rounded or adjusted.

#### Lot sizing is separate from timing

In an ROP system, **when to order** (ROP) and **how much to order** ($Q$) are set independently. In MRP, timing is determined by requirements and lot sizing rules operate on **time-phased net requirements**. This distinction underlies the difference between the two approaches.

---

### Worked Example: A Full ROP Simulation

**Setup**: Weekly demand is deterministic in this simulation to show the mechanics. Policy: $(s, Q)$ with $s = 300$, $Q = 500$, lead time 2 weeks, starting on-hand 700, no orders outstanding at the start.

| Week | Start On-hand | Demand | End On-hand | On-order | Inventory Position | Action |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 700 | 150 | 550 | 0 | 550 | None |
| 2 | 550 | 180 | 370 | 0 | 370 | None |
| 3 | 370 | 160 | 210 | 0 | 210 | IP 210 is at or below 300, so order 500 (due week 5) |
| 3 (after order) |  |  | 210 | 500 | 710 |  |
| 4 | 210 | 170 | 40 | 500 | 540 | None (on order) |
| 5 | 40 + 500 = 540 | 190 | 350 | 0 | 350 | Receipt arrived at start of week 5 |
| 6 | 350 | 200 | 150 | 0 | 150 | IP 150 is at or below 300, so order 500 (due week 8) |
| 7 | 150 | 180 | -30 | 500 |  | Stockout of 30 units (backorder) |

The example shows the classic vulnerability: demand averaging about 175 per week over a lead time of 2 weeks gives lead-time demand near 350, but the reorder point was set at 300 with no allowance for variability, so a stockout occurs. With safety stock the ROP would be higher (for example, 350 plus a buffer). This illustrative simulation uses invented numbers.

---

### Assumptions Behind Reorder Point Systems

| Assumption | Meaning | Where It Holds | Where It Fails |
| --- | --- | --- | --- |
| **Independent demand** | Demand for the item is not derived from a parent's plan | Finished goods, spares, MRO | Components and materials in a manufactured product |
| **Demand is continuous and approximately uniform** | Consumption is spread smoothly over time | Retail items, spares with many small customers | Lumpy, batch-driven consumption |
| **Stationary demand** | Mean and variance stable over the horizon | Mature products | Seasonal, trending, promotional, new or obsolescent items |
| **Independence across periods** | Successive demands are uncorrelated | Many aggregate demand streams | Autocorrelated demand, project-driven demand |
| **Known distribution of lead-time demand** | Often normal | High-volume items | Slow-moving or intermittent demand (normal is a poor fit) |
| **Lead time is known and stable** | Constant or with known variance | Reliable suppliers | Volatile suppliers, congested shops |
| **Items managed independently** | No coordination across items | Uncoupled items | Items ordered together, shared capacity, kits, assemblies |
| **Unlimited capacity and supply** | Orders can always be filled in the lead time | Ample supply | Constrained shops, allocation, rationing |
| **Reasonable record accuracy** | On-hand and on-order are correct | Well-controlled stock | Poor inventory accuracy |

---

### Where Reorder Point Systems Work Well

| Item Class | Why ROP Fits |
| --- | --- |
| Finished goods with steady demand (make-to-stock, distribution) | Demand is independent and reasonably smooth |
| Service and spare parts | Demand comes from many independent customers |
| MRO supplies, tools, consumables | Not built into product; consumption is diffuse |
| C-items and low-value bulk items | Tracking through the BOM costs more than the inventory is worth; two-bin or kanban suffice |
| Retail and distribution center replenishment | Large number of items, statistical management is practical |
| Items with negligible calculation benefit | Complexity of MRP is not justified |
| Items outside the MRP scope or with no BOM linkage | No parent schedule exists to explode |

In ERP systems, these items are typically given a **reorder-point-based planning method** (as opposed to MRP-driven planning) and a reorder point that may be static (manually maintained) or dynamically calculated from consumption history and lead time. Terminology and functionality differ across vendors.

---

### Limitations of Reorder Point Systems

#### 1. Mismatch with dependent demand (the central limitation)

Component demand is generated by parent lot releases. It is **lumpy** and **time-phased**: bursts of requirements separated by periods of zero demand.

**Example**: A component with quantity-per of 2 is consumed by an end item produced in lots of 500 every fifth week. Demand for the end item is smooth (100 per week), but the component's gross requirement is:

| Week | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Component requirement | 1,000 | 0 | 0 | 0 | 0 | 1,000 | 0 | 0 | 0 | 0 |

Mean requirement is 200 per week with population standard deviation:

$$\sigma = \sqrt{\frac{(1000 - 200)^2 + 4(0 - 200)^2}{5}} = \sqrt{\frac{640{,}000 + 160{,}000}{5}} = 400$$

so the coefficient of variation is $400/200 = 2$. A ROP system sizes the safety stock and reorder point on $\bar{d}$ and $\sigma_d$, assuming that consumption is spread evenly. It therefore misrepresents the pattern:

- Between the bursts, the ROP system sees no consumption, so no order is triggered, and stock sits idle.
- When a burst arrives, stock falls abruptly far below the ROP, so the order is triggered **after** the need has already occurred, not lead time before it.

```mermaid
flowchart LR
    A[Parent lot released in week 6: 1,000 units needed] --> B[Stock falls from 1,200 to 200 in one step]
    B --> C[ROP crossed only now]
    C --> D[Order placed in week 6]
    D --> E[Receipt after lead time L]
    E --> F[Any near-term need before receipt is short]
    G[MRP alternative: needs known from parent schedule] --> H[Order placed L weeks before week 6]
    H --> I[Receipt in time for week 6]
```

#### 2. Ignores known future requirements

The parent schedule already states, in advance, exactly how many units will be needed and when. A ROP system does not use that information; it waits for stock to fall. This is throwing away certain knowledge in favor of statistical inference.

**Comparison (component with lead time 2 weeks, on-hand 450, requirements 400 in week 2 and 400 in week 6)**

| Approach | Behavior |
| --- | --- |
| ROP (for example, $s = 250$) | Reacts after week 2 consumption drops stock to 50; order arrives in week 4, plausibly in time for week 6 but only by luck of the quantity and timing; holds stock through empty weeks |
| MRP | Nets week 6 requirement of 400 against projected on-hand of 50 to give a net of 350; places a planned release in week 4 for receipt in week 6; no reorder-point stock is held |

#### 3. Excess inventory through averaging

Because the ROP is set on average and variance, stock is present at times when no demand is imminent. In multi-level product structures, safety stocks set independently at each level accumulate.

| Level | Independent Safety Stock Effect |
| --- | --- |
| End item | Buffer against forecast error |
| Subassembly | Additional buffer, though its demand is fully determined by the end-item plan |
| Component | Another buffer |
| Raw material | Another buffer |

The total buffer across levels exceeds what is needed to protect the end item, inflating inventory.

#### 4. Safety stock formula misapplied to lumpy demand

The normal approximation and $\sigma_d\sqrt{L}$ scaling assume independent, smooth, roughly symmetrical demand. For lumpy demand, the true lead-time demand distribution is highly skewed and intermittent, and the normal assumption can produce large errors, both under- and over-buffering. For intermittent items, alternative methods (Croston-type estimators, empirical distributions, or Poisson and compound Poisson models) are used. [Inference: the size of the error depends on the degree of intermittency and the service target.]

#### 5. No coordination across items

ROP treats each item separately. Products that share a parent may hit their reorder points at different times, producing **shortages of some items and excess of others** for the same assembly.

**Example**: A kit needs 1 part A and 1 part B per unit. Part A reaches its ROP and is replenished; part B's ROP is not yet reached, so B runs out at the moment of assembly and the finished kit cannot be built even though A is abundant.

MRP resolves this by time-phasing all components to the **same parent order date**.

#### 6. No link to the master schedule, priorities, or capacity

- ROP orders are generated by stock levels, not by customer or production priorities.
- When several items hit their reorder points simultaneously, the system has no notion of which is most urgent for production.
- There is no mechanism for capacity planning: orders are placed without checking whether the supplier or shop can deliver in the lead time.
- Changes in the master schedule (a customer order moved, a build canceled) are not reflected; the system continues to replenish for a demand that has vanished.

#### 7. Poor response to changing demand

ROP parameters (mean, variance, lead time) are estimated from history. When demand shifts (seasonality, promotions, new product ramp-up, obsolescence), the fixed reorder point becomes wrong until re-estimated. Forecast-based dynamic ROP mitigates this, but the underlying stationarity assumption remains.

#### 8. Lead-time variability and its compounding effect

ROP systems handle lead-time uncertainty only by inflating safety stock. As shown above, one week of lead-time standard deviation nearly tripled safety stock in Example 2. Systems with large or unstable lead times (congested shops, unreliable suppliers) hold heavy safety inventory.

#### 9. Inventory position and record accuracy sensitivity

The trigger relies on correct on-hand and on-order data. Errors (unrecorded scrap, misplaced stock, inaccurate receipts) delay or falsely trigger orders. A ROP system has no independent mechanism to detect that the record is wrong until a stockout or an audit occurs. Cycle counting mitigates this but is a separate process.

#### 10. Overshoot and discrete-demand effects

When demand transactions are large relative to $Q$ or $s$, the position can fall well below the ROP before the trigger is detected (for example, a single order for 400 units when $s = 300$ and IP was 350). With a fixed-$Q$ rule, the position after ordering may still be below $s$, requiring multiple orders or the min-max form.

#### 11. Not suited for complex, changing product structures

ROP has no notion of BOM, engineering changes, or phase-in/phase-out. When a component is superseded, ROP systems continue to reorder until manually stopped, generating obsolete stock.

#### 12. Limited visibility for suppliers

Suppliers see only orders as they arrive, not forward requirements. There is no mechanism for sharing an advance schedule, which limits supplier capacity planning and the ability to coordinate deliveries.

#### 13. Cost of a stockout is modeled crudely

Service targets (95%, 98%) are chosen without linking them to the actual cost of a shortage, which for a component may be a stopped production line whose cost far exceeds the item's price. Optimal service levels (for example, via a critical fractile approach) require cost estimates that are typically absent.

$$P(\text{no stockout}) = 1 - \frac{h Q}{\pi D}$$

is one form of the critical-ratio condition for the optimal reorder point in a lost-sales or backorder model with shortage cost $\pi$ per unit, holding cost $h$, order quantity $Q$, and annual demand $D$. The exact expression depends on the shortage cost model (per unit, per unit-time, or lost margin), so the formula above is one of several variants.

---

### Summary of Limitations and Their Mitigations

| Limitation | Consequence | Mitigation |
| --- | --- | --- |
| Dependent demand is lumpy | Wrong timing, excess or shortage | Use MRP for dependent items |
| Ignores known requirements | Reactive ordering | Time-phased planning (MRP) |
| Safety stock accumulates across levels | Inflated inventory | Buffer at end items or decoupling points; MRP with selective safety stock |
| Normal assumption fails for intermittent demand | Mis-sized buffers | Empirical or compound Poisson models; Croston-type forecasting |
| No cross-item coordination | Partial kits, imbalance | Coordinated ordering; MRP time-phasing; joint replenishment |
| No capacity or priority logic | Overload, expediting | CRP, RCCP, master scheduling |
| Parameter staleness | Drifting service and inventory | Periodic parameter review; dynamic ROP; forecast-based updates |
| Lead-time sensitivity | Heavy safety stock | Lead-time reduction, supplier development, safety lead time |
| Record inaccuracy | False or missed triggers | Cycle counting, transaction discipline |
| Supplier blindness | Poor supplier planning | Shared schedules, supplier portals, VMI |

---

### Reorder Point Versus MRP

| Dimension | Reorder Point System | MRP |
| --- | --- | --- |
| Demand type | Independent | Dependent (and independent on components) |
| Trigger | Inventory position reaches $s$ | Net requirement in a time bucket |
| Information used | Past consumption statistics | Master schedule, BOM, inventory, open orders |
| Orientation | Backward-looking (history) | Forward-looking (plan) |
| Timing precision | Approximate, statistical | Exact to the bucket |
| Order quantity | Fixed $Q$ or up-to $S$ | Lot-sizing rule on net requirements |
| Safety stock | Central (protects variability) | Selective (supply and yield uncertainty) |
| Inventory during idle periods | Held (average-based) | Low (orders timed to need) |
| Rescheduling | None (stock-driven) | Action messages (expedite, reschedule, cancel) |
| Coordination across items | None | Coordinated through BOM explosion |
| Data required | Consumption history, lead time, cost parameters | BOM, routing, lead times, inventory and order records, master schedule |
| Computational burden | Low | Higher |
| Best fit | Finished goods, spares, MRO, C-items | Manufactured products with structures |

**Orlicky's argument in brief**

Orlicky (Material Requirements Planning, 1975) argued that applying order-point logic to dependent-demand items amounted to using a technique whose assumptions (independent, continuous, uniform demand) contradicted the known facts of the situation (derived, discrete, lumpy demand), and that computation from the master schedule and BOM was the logically appropriate alternative. This argument, together with the availability of computing, motivated the rise of MRP.

```mermaid
flowchart TD
    A[Item to be planned] --> B{Is demand derived from a parent plan?}
    B -->|yes: dependent| C[MRP: gross-to-net, lot sizing, offsetting]
    B -->|no: independent| D{Is demand continuous and forecastable statistically?}
    D -->|yes| E[Reorder point or periodic review with safety stock]
    D -->|no: intermittent or project-driven| F[Make-to-order, empirical distribution, or planned demand]
    C --> G{Also has independent demand, for example service parts?}
    G -->|yes| H[Add independent requirement to gross requirements in MRP]
    G -->|no| I[Plan by MRP only]
```

---

### Enhancements and Hybrid Approaches

#### Time-phased order point (TPOP)

A hybrid that applies an order-point logic **to a forecasted, time-phased demand** rather than to historical averages. The MRP record is used with forecast demand as gross requirements, and orders are planned when projected on-hand falls below safety stock.

$$POH_t = POH_{t-1} + SR_t + PR_t - F_t$$

It is often used for independent-demand items in distribution (for example, DRP-style records for finished goods), where demand is forecast but a time-phased view of replenishment is beneficial. It provides visibility of planned orders, unlike a plain ROP.

#### Distribution Requirements Planning (DRP)

Extends MRP logic to distribution networks: each stocking location computes its time-phased net requirements and passes them upstream as dependent demand on the supplying node. This converts what would be independent (reorder-point) demand at a warehouse into dependent demand on the plant, giving the plant forward visibility.

#### Dynamic and forecast-driven reorder points

Recompute $ROP_t$ periodically using updated forecast mean and error:

$$ROP_t = \hat{d}_t L + z\,\hat{\sigma}_{e,t}\sqrt{L}$$

This adapts to trend and seasonality but does not fix dependence on stationarity within the horizon or the lumpiness issue.

#### Demand-Driven MRP (DDMRP)

Positions decoupling buffers and triggers replenishment through **net flow position** compared with buffer zones (red, yellow, green) rather than pure forecast-driven requirements. It is a hybrid that reintroduces buffer-based, consumption-triggered replenishment at strategic points while using BOM visibility to manage dependent demand and to decide where to position buffers. Published claims of benefit should be assessed case by case.

#### Kanban and two-bin systems

Pull-type visual implementations of reorder-point logic for repetitive supply and low-value items (see the topic on push versus pull).

#### Joint replenishment and coordinated ordering

For items sharing a supplier or transport, ordering is coordinated to consolidate shipments or capture discounts. A simple can-order policy $(s, c, S)$ orders item $i$ when $IP_i \le s_i$ and also includes other items with $IP_j \le c_j$ (the "can-order" level).

#### Multi-echelon inventory optimization

Sets reorder points and stock levels across a network, accounting for how upstream service affects downstream lead time. [Inference: multi-echelon models can materially reduce total inventory relative to single-echelon ROP, but results depend on network structure and data quality.]

#### Intermittent-demand methods

For slow-moving spares, use Croston's method and its variants to estimate demand size and interval separately:

$$\hat{z}_t = \alpha\,z_t + (1-\alpha)\,\hat{z}_{t-1}, \qquad \hat{p}_t = \alpha\,p_t + (1-\alpha)\,\hat{p}_{t-1}, \qquad \hat{d}_t = \frac{\hat{z}_t}{\hat{p}_t}$$

where $z_t$ is a nonzero demand size and $p_t$ is the interval since the previous nonzero demand (updated only when demand occurs). Known bias in the original form has led to corrected variants; the choice of method depends on the data.

---

### ERP and MRP Implementation Considerations

**Planning method assignment**

In ERP systems, each material master record has a planning method. Items managed by reorder point are flagged for reorder-point planning, and others for MRP-driven or forecast-based planning. A plant typically mixes both.

| Item Master Parameter | Reorder Point Items | MRP-Driven Items |
| --- | --- | --- |
| Planning method | Reorder point or min-max | Net requirements planning |
| Reorder point | Set manually or calculated from history | Not used |
| Safety stock | Sized to service target | Selective; often small |
| Lot-size procedure | Fixed order quantity, EOQ, or order-up-to | Lot-for-lot, period order quantity, others |
| Forecast model | Used to compute average demand and error | Used only for independent demand streams |
| Lead time | Replenishment lead time (planned delivery time) | Planned lead time in the planning run |
| Planning run | Triggered when stock at or below ROP, evaluated in planning run | Full net requirements calculation |

Names and mechanisms differ by vendor and version; the concepts above are general.

**Practical configuration guidance**

- Review the ROP and safety stock parameters on a regular cycle (for example, quarterly), or after a significant change in lead time or demand.
- Use ABC classification to set service targets and review frequency: tighter control and higher service for A-items, simpler rules for C-items.
- Combine ABC with XYZ (variability) classification to choose between forecast-based ROP, kanban or two-bin, and make-to-order.
- Keep independent demand on components visible in MRP (for example, service-part requirements) so that MRP nets it together with dependent demand.
- Avoid reorder-point planning for items with lumpy dependent demand unless they are C-items or bulk-issue items.

**ABC-XYZ policy selection (illustrative)**

|  | X (stable) | Y (moderate) | Z (erratic) |
| --- | --- | --- | --- |
| **A (high value)** | Continuous review, statistical ROP, tight monitoring | Statistical ROP with forecast error, frequent parameter review | Make-to-order, or buffer selectively with review by planner |
| **B (medium)** | Automated ROP | ROP with standard safety stock | Selective stocking |
| **C (low)** | Two-bin or kanban | Simple min-max | Stock minimal or buy on demand |

Thresholds and category boundaries are set by each company.

---

### Metrics for Evaluating Reorder Point Systems

| Metric | Definition | Use |
| --- | --- | --- |
| Cycle service level achieved | Fraction of replenishment cycles without a stockout | Compare against target $P(Z \le z)$ |
| Fill rate | Units shipped from stock / units demanded | Customer-facing service |
| Stockout frequency and duration | Count and length of stockouts | Buffer adequacy |
| Inventory turns | $\text{COGS} / \text{Average inventory}$ | Overall efficiency |
| Days of supply | On-hand / average daily usage | Coverage |
| Safety stock as percent of average inventory | SS / $\bar{I}$ | Balance of buffer versus cycle stock |
| Excess and obsolete stock | Inventory exceeding a coverage threshold or with no demand | Detects stale parameters and dependent-demand misuse |
| Forecast bias and error | Bias, MAD, MAPE on lead-time demand | Quality of ROP inputs |
| Parameter age | Time since ROP was last recalculated | Governance |
| Inventory record accuracy | Records within tolerance / records counted | Trigger reliability |

---

### Common Pitfalls and Misconceptions

| Pitfall | Explanation | Remedy |
| --- | --- | --- |
| Applying ROP to dependent-demand components | Lumpiness and known timing violate assumptions | Use MRP for dependent items |
| Triggering on on-hand instead of inventory position | Repeated orders while receipts are pending | Use IP including on-order and allocations |
| Ignoring lead-time variability | Safety stock understated, stockouts | Include $\sigma_L$ in $\sigma_{LTD}$; work to reduce lead-time variance |
| Confusing cycle service level with fill rate | Different targets, different safety stock | State the service measure explicitly; use loss function for fill rate |
| Static ROP with changing demand | Parameters drift out of date | Periodic review; dynamic ROP from forecast |
| Using demand variability instead of forecast error | Overstates or understates buffer when a forecast exists | Base safety stock on forecast error over the lead time |
| Assuming normality for slow, intermittent items | Poor fit produces wrong stock levels | Use empirical or compound Poisson methods |
| Setting safety stock at every level of a structure | Accumulated, redundant buffers | Buffer at decoupling points; MRP for lower levels |
| Uniform service target for all items | Over-invests in low-value items, underprotects critical ones | ABC or criticality-based service targets |
| Reordering obsolete items automatically | ROP has no BOM or engineering-change awareness | Lifecycle status flags, deactivation on supersession, review of slow movers |
| Trusting inaccurate records | False or missed triggers | Cycle counting, transaction discipline |
| Treating ROP as obsolete everywhere | Still correct for independent, continuous demand and C-items | Choose the technique by demand type |

---

**Conclusion**

Reorder point systems replenish an item when its inventory position falls to a level equal to expected lead-time demand plus safety stock. They are simple, robust, data-light, and appropriate for **independent, continuous, roughly stationary demand**: finished goods in distribution, spares, MRO items, and low-value bulk items. Their statistical foundations (average consumption, normal lead-time demand, independent items) break down for **dependent demand**, where requirements are lumpy, time-phased, and computable from the master schedule. In that setting, ROP reacts late, ignores known future needs, inflates inventory through accumulated safety stocks, cannot coordinate across components of the same assembly, and has no link to capacity or priorities. These are the limitations that motivated MRP's gross-to-net, lot-sizing, and lead-time-offset logic. In modern ERP practice the two coexist: MRP for planned, dependent items; reorder-point, kanban, or forecast-based replenishment for independent, low-value, or repetitive items; with hybrids such as time-phased order point, DRP, and demand-driven buffering bridging the gap.

---

**Related Topics**

- Dependent versus independent demand and the rationale for MRP
- Economic order quantity, EPQ, and quantity-discount models
- Safety stock, service level, fill rate, and the loss function
- Periodic review and order-up-to policies
- Forecast error measurement and its use in safety stock sizing
- Intermittent demand forecasting (Croston and variants)
- ABC and XYZ classification and differentiated inventory policies
- Time-phased order point and Distribution Requirements Planning
- Kanban, two-bin systems, and pull replenishment
- Demand-Driven MRP and decoupling buffer positioning
- Joint replenishment and multi-echelon inventory optimization
- Cycle counting and inventory record accuracy