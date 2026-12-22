## Order Promising and Allocation


### Overview

**Order promising** is the process of answering "when can you deliver this quantity?" at the moment a customer, or the next tier up the supply chain, places or changes an order. The answer is a **promise date** (and quantity) backed by projected supply, capacity, and transit time. **Allocation** is the set of rules that divides scarce supply among competing customers, channels, regions, or tiers when requested demand exceeds what can be supplied.

The two functions are linked. Promising decides what a single order can have. Allocation decides how much of the total supply each demand segment may draw on. In a tiered supply chain, a promise made by one tier depends on the confirmed promises of the tiers behind it, so promising quality determines how reliable the whole chain's commitments are.

**Terminology used here:**

- **Master Production Schedule (MPS)**: the plan of end items to be produced or received, by period.
- **Booked (committed) orders**: customer orders already promised against supply.
- **Available-to-Promise (ATP)**: the quantity of planned supply and inventory not yet committed to customer orders.
- **Capable-to-Promise (CTP)**: ATP extended to include quantities that could be produced using uncommitted capacity and materials.
- **Constraint**: the resource (machine, line, labor pool, carrier lane, supplier) that limits system throughput.
- **Fill rate**: allocated or shipped quantity divided by requested quantity.
- **Time fence**: a boundary in the planning horizon that separates periods where changes are restricted from periods where they are free.

### Promising Fundamentals

#### Three dates on every order line

| Date | Meaning | Owner |
| --- | --- | --- |
| Requested date | What the customer asked for | Customer |
| Promised (confirmed) date | What the supplier commits to after checking supply | Supplier |
| Actual date | When the goods were received or shipped | Execution |

The promise date should be derived from supply and capacity data, not copied from the requested date or from a static lead time. A promise made without a supply check is a forecast of customer satisfaction, not a commitment.

#### Promising methods

| Method | Checks | Typical use |
| --- | --- | --- |
| Static lead-time quote | Fixed lead time from master data | Low-volume, non-critical items |
| Discrete ATP | Uncommitted supply per MPS interval | Make-to-stock with a master schedule |
| Cumulative ATP with look-back and look-ahead | Running balance of uncommitted supply over time | Make-to-stock with multiple planned receipts |
| Component-level (multi-level) ATP | Availability of components for assemble-to-order items | Configurable products |
| CTP | Free capacity and materials in addition to stock | Make-to-order, constrained resources |
| Global ATP (gATP) | Stock and supply across several locations with sourcing rules | Multi-node networks |
| Profitable-to-Promise | Order profitability against the opportunity cost of scarce supply | Scarce supply, differentiated customers |
| Allocated ATP | ATP reserved by customer segment or channel | Shortage and channel management |

[Inference] Most production systems combine several of these: allocated, location-aware ATP for stocked items and CTP for items that are built on request. Terminology and exact behavior vary by planning system.

### Available-to-Promise Logic

#### Discrete ATP

Discrete ATP computes uncommitted supply for each interval that begins with a supply receipt. Let $B_\tau$ be booked orders in period $\tau$, $OH$ the current on-hand inventory, and $t_1 < t_2 < \dots$ the periods in which supply arrives (the first interval always starts at period 1):

$$ATP_{t_1} = OH + MPS_{t_1} - \sum_{\tau=t_1}^{t_2-1} B_\tau$$



$$ATP_{t_k} = MPS_{t_k} - \sum_{\tau=t_k}^{t_{k+1}-1} B_\tau, \qquad k > 1$$

Orders are charged against the interval in which they fall, up to the next receipt. Periods without a receipt carry no ATP value of their own.

#### Cumulative ATP

Cumulative ATP is the running total of discrete ATP:

$$CATP_{t_k} = \sum_{j \le k} ATP_{t_j}$$

A new request for quantity $q$ due in period $d$ can be met on time if $CATP$ at or before $d$ is at least $q$. Supply arriving after $d$ gives a late promise date. A negative discrete ATP means that interval is over-committed. It is normally resolved by consuming earlier intervals' ATP first (look-back).

#### Consumption order

| Step | Rule | Rationale |
| --- | --- | --- |
| 1 | Consume ATP in the requested interval | Match supply to need |
| 2 | Look back to earlier intervals, nearest first | Earlier supply can still be held for the date |
| 3 | Look forward to later intervals | Produces a late promise or a partial promise |
| 4 | Report any unpromised remainder | Backorder or escalation |

Some systems consume earliest-first instead, which preserves later ATP for later requests but can tie up early stock. The choice is a policy decision.

**Example**

Eight weeks of supply and demand. On-hand is 20 units. MPS receipts are 40 (week 1), 50 (week 4), and 50 (week 7). Booked orders by week are 30, 15, 10, 20, 25, 5, 10, 0. A new order for 30 units arrives with a requested date of week 5.

```python
on_hand = 20
mps = [40, 0, 0, 50, 0, 0, 50, 0]          # planned receipts, weeks 1-8
booked = [30, 15, 10, 20, 25, 5, 10, 0]    # orders already committed
n = len(mps)

# Intervals start at week 1 and at every later week with a receipt
anchors = [0] + [t for t in range(1, n) if mps[t] > 0]
atp = [None] * n
for k, t in enumerate(anchors):
    nxt = anchors[k + 1] if k + 1 < len(anchors) else n
    supply = mps[t] + (on_hand if k == 0 else 0)
    atp[t] = supply - sum(booked[t:nxt])

print(f"{'Week':>4}{'MPS':>7}{'Booked':>8}{'ATP':>6}{'CumATP':>8}")
cum = 0
for t in range(n):
    if atp[t] is None:
        a = c = "-"
    else:
        cum += atp[t]
        a, c = atp[t], cum
    print(f"{t + 1:>4}{mps[t]:>7}{booked[t]:>8}{a:>6}{c:>8}")


def promise(qty, due_idx, atp):
    """Consume ATP from the due interval backward, then forward."""
    work = list(atp)
    plan, remaining = [], qty
    back = [t for t in range(due_idx, -1, -1) if work[t] is not None]
    fwd = [t for t in range(due_idx + 1, len(work)) if work[t] is not None]
    for t in back + fwd:
        take = min(remaining, work[t])
        if take > 0:
            plan.append((t + 1, take))
            work[t] -= take
            remaining -= take
        if remaining == 0:
            break
    return plan, remaining, work


print()
due_week, qty = 5, 30
plan, short, left = promise(qty, due_week - 1, atp)
print(f"New order: {qty} units requested for week {due_week}")
for week, q in plan:
    status = "on time" if week <= due_week else f"{week - due_week} wk late"
    print(f"{q:>3} units from week {week} supply ({status})")
print(f"Unpromised: {short}")
print("Remaining ATP:", {t + 1: left[t] for t in range(n) if left[t] is not None})
```

**Output**

```text
Week    MPS  Booked   ATP  CumATP
   1     40      30     5       5
   2      0      15     -       -
   3      0      10     -       -
   4     50      20     0       5
   5      0      25     -       -
   6      0       5     -       -
   7     50      10    40      45
   8      0       0     -       -

New order: 30 units requested for week 5
  5 units from week 1 supply (on time)
 25 units from week 7 supply (2 wk late)
Unpromised: 0
Remaining ATP: {1: 0, 4: 0, 7: 15}
```

**Reading the result:** Cumulative ATP through week 5 is only 5 units, because the week-4 receipt is fully consumed by booked orders in weeks 4 to 6. The system can promise 5 units on time and the other 25 in week 7, which is the first interval with free supply. As a consistency check, the ending projected inventory (20 + 140 receipts - 115 booked = 45) equals cumulative ATP through week 7.

#### ATP safety buffers

Channels with volatile demand or imperfect inventory accuracy often publish less than the computed ATP:

$$ATP^{pub}_t = \max\left(0,\; ATP_t - \beta_t\right)$$

where $\beta_t$ is a buffer held back for inventory inaccuracy, returns uncertainty, or priority customers. The buffer trades some lost promises for fewer broken ones.

### Multi-Level (Component) ATP

For an assemble-to-order item, finished-goods ATP is limited by the scarcest component. With $u_c$ units of component $c$ per finished unit and $CATP_c$ the component's cumulative ATP:

$$ATP_{FG} = \min\left( ATP_{own},\; \min_{c} \left\lfloor \frac{CATP_c}{u_c} \right\rfloor \right)$$

**Example**

A finished unit needs 2 of component X and 1 of component Y. Finished-goods stock and assembly capacity support 60 units. $CATP_X = 90$ and $CATP_Y = 50$.

$$ATP_{FG} = \min(60,\; \lfloor 90/2 \rfloor,\; \lfloor 50/1 \rfloor) = \min(60, 45, 50) = 45$$

Component X is the limiting item. Promising 60 units based on assembly capacity alone would overpromise by 15 units.

### Capable-to-Promise

CTP adds capability to stock. Let $F_\tau = \max(0, C_\tau - L_\tau)$ be free capacity at the constraint in period $\tau$ (capacity minus already planned load), $a$ the constraint units consumed per finished unit, $\ell$ the time needed after the constraint (finishing, packing, transit), and $M(d)$ the quantity that materials allow by the due date $d$. The capable quantity for due date $d$ is:

$$Q^{cap}(d) = \min\left( \frac{1}{a} \sum_{\tau \le d - \ell} F_\tau,\; M(d) \right)$$

The total promise for a request is available stock (ATP) plus $Q^{cap}(d)$.

**Example**

A new order for 60 units is due in week 4. There is no finished stock (ATP = 0). The constraint processes one unit per unit of capacity ($a = 1$), has a rated capacity of 100 units per week, and the post-constraint lead time is $\ell = 1$ week. Materials are not limiting.

| Week | Capacity | Planned load | Free capacity | Cumulative free |
| --- | --- | --- | --- | --- |
| 1 | 100 | 90 | 10 | 10 |
| 2 | 100 | 85 | 15 | 25 |
| 3 | 100 | 70 | 30 | 55 |
| 4 | 100 | 60 | 40 | 95 |

Production for a week-4 delivery must finish at the constraint by week 3, so $Q^{cap}(4) = 10 + 15 + 30 = 55$. The first 55 units can be promised for week 4. The remaining 5 units can be produced in week 4 and become available in week 5. The options are to promise 55 units for week 4 and 5 units for week 5, to add overtime of at least 5 units in weeks 1 to 3, or to decline the date.

**Key Points**

- CTP is only as accurate as the rated capacity and planned load behind it. Capacity measured at nameplate rather than at demonstrated or effective levels produces overpromises.
- Promising against free capacity consumes that capacity, so the capacity reservation must be recorded immediately or concurrent requests will double count it.
- Where several resources are near their limits, check each in sequence, and check materials in parallel.

### Multi-Location (Global) Promising

When several nodes can serve an order, promising must choose the source, and possibly split the order, using **sourcing rules**.

#### Common sourcing rules

| Rule | Selection logic | Tradeoff |
| --- | --- | --- |
| Nearest first | Lowest transit time | Fast, can strand inventory elsewhere |
| Lowest landed cost | Cheapest freight plus handling | May miss the requested date |
| Earliest date | First node able to meet the date | Can raise cost |
| Inventory balancing | Prefer nodes with excess stock | Protects service at tight nodes |
| Ship-complete | Single node must cover the whole order | Fewer shipments, later dates |
| Split allowed | Multiple nodes cover parts | More shipments and cost, better dates |

**Example**

A customer orders 100 units due in 5 days.

| Node | ATP | Transit | Arrival if shipped today |
| --- | --- | --- | --- |
| DC-East | 60 | 2 days | Day 2 |
| DC-Central | 70 | 4 days | Day 4 |
| DC-West | 100 | 7 days | Day 7 |

- **Ship-complete from one node:** only DC-West covers 100 units. The order arrives on day 7, 2 days late.
- **Split shipment:** 60 units from DC-East (day 2) plus 40 units from DC-Central (day 4) completes the order by day 4, on time, with two shipments and two freight bills.
- **Choice:** the right answer depends on whether the customer accepts partial shipments and on the freight cost difference. The promising engine should evaluate both options and apply the customer's shipping policy.

### Promise Propagation Across Tiers

A node's promise for an item that depends on upstream supply cannot be better than the upstream promise plus transit and processing time. For a serial chain, let $T_k$ be the earliest ship date from tier $k$, $R_k$ the earliest date at which tier $k$'s own resources (capacity, other components, tooling) are ready, $\ell_{k+1}$ the transit time from tier $k+1$ to tier $k$, and $p_k$ the processing time at tier $k$:

$$T_k = \max\left(R_k,\; T_{k+1} + \ell_{k+1}\right) + p_k$$

**Example**

Tier 3 ships raw material on day 0. All days are counted from order entry.

| Node | Own readiness $R_k$ | Inbound arrival $T_{k+1}+\ell_{k+1}$ | Start | Processing $p_k$ | Ship date $T_k$ |
| --- | --- | --- | --- | --- | --- |
| Tier 3 | 0 | n/a | 0 | 0 | 0 |
| Tier 2 | 3 | 0 + 2 = 2 | 3 | 5 | 8 |
| Tier 1 | 6 | 8 + 1 = 9 | 9 | 4 | 13 |
| OEM | 10 | 13 + 2 = 15 | 15 | 1 | 16 |

With a customer transit time of 2 days, delivery is on day 18. If the OEM promised based only on its own readiness ($R_0 = 10$), it would ship on day 11 and deliver on day 13, which understates the true date by 5 days. The binding path is the upstream chain, and the OEM's own resources are not the constraint for this order.

**Implications for architecture:**

- Each tier must return **confirmed quantities and dates**, not just acknowledgments, so the tier above can compute a defensible promise.
- A tier that cannot confirm in time should return a partial confirmation and the reason (capacity, material, or lead time), so the shortfall is visible.
- Promises on long chains are inherently less certain than on short ones. Where uncertainty is material, include a confidence indicator or a date range rather than a single date.

### Allocation

#### Why allocation exists

If supply covers all requests, no allocation is needed and promising simply processes orders first-come, first-served. When requested demand exceeds supply, which can happen in launches, shortages, disruptions, or seasonal peaks, first-come, first-served rewards whoever orders earliest or largest. Allocation replaces that default with an explicit, documented rule.

#### Allocation hierarchy

Allocation is typically set at several levels, each narrowing the one above:

| Level | Example dimension | Typical cadence |
| --- | --- | --- |
| Product | Product family to SKU | Planning cycle |
| Segment | Channel (retail, online, wholesale), customer class | Planning cycle |
| Region | Country, sales organization | Planning cycle |
| Customer | Named account | Planning cycle |
| Order | Individual order line | Real time, consumed against the buckets above |

#### Allocation rules

| Rule | Mechanism | Strength | Weakness |
| --- | --- | --- | --- |
| Proportional to request | Same fill fraction for everyone | Simple, perceived as fair | Rewards order inflation |
| Proportional to history | Share based on past purchases | Resists gaming | Disadvantages growing customers |
| Max-min fair | Raise everyone's allocation equally, capping each at its request | Protects small requesters | Can shortchange large strategic customers |
| Strict priority | Serve highest tier first | Protects strategic customers | Can leave low tiers with nothing |
| Floors plus pro-rata | Guaranteed minimums, then share the rest of unmet requests | Combines protection and sharing | Needs accurate contracts and floors |
| Value-based | Highest value per scarce unit first | Maximizes throughput or margin | Can look unfair, relationship risk |
| Hybrid | Floors, then priority tiers, then pro-rata within a tier | Flexible | Complex to explain and maintain |

**Example**

Supply is 950 units. Four customers request 500 (A), 300 (B), 200 (C), and 100 (D), a total of 1,100. Historical shares of past shipments are 40%, 30%, 20%, and 10%. Contractual floors are 200, 100, 0, and 50. Priority order is A, B, C, D.

```python
requests = {"A": 500, "B": 300, "C": 200, "D": 100}
history = {"A": 0.40, "B": 0.30, "C": 0.20, "D": 0.10}
floors = {"A": 200, "B": 100, "C": 0, "D": 50}
priority = ["A", "B", "C", "D"]
supply = 950.0


def proportional(req, s):
    total = sum(req.values())
    return {k: v * min(1.0, s / total) for k, v in req.items()}


def weighted_fill(req, weights, s):
    """Progressive filling by weight, capping each customer at its request."""
    alloc = {k: 0.0 for k in req}
    active = set(req)
    remaining = s
    while remaining > 1e-9 and active:
        wsum = sum(weights[k] for k in active)
        capped = [k for k in active
                  if req[k] - alloc[k] <= remaining * weights[k] / wsum + 1e-9]
        if not capped:
            for k in active:
                alloc[k] += remaining * weights[k] / wsum
            remaining = 0.0
        else:
            for k in capped:
                give = req[k] - alloc[k]
                alloc[k] += give
                remaining -= give
                active.remove(k)
    return alloc


def strict_priority(req, order, s):
    alloc = {}
    for k in order:
        alloc[k] = min(req[k], s)
        s -= alloc[k]
    return alloc


def floors_then_prorata(req, fl, s):
    base = {k: min(req[k], fl[k]) for k in req}
    if sum(base.values()) > s:                      # floors alone exceed supply
        scale = s / sum(base.values())
        return {k: v * scale for k, v in base.items()}
    s -= sum(base.values())
    unmet = {k: req[k] - base[k] for k in req}
    scale = min(1.0, s / sum(unmet.values()))
    return {k: base[k] + unmet[k] * scale for k in req}


rules = {
    "Proportional to request": proportional(requests, supply),
    "Historical share": weighted_fill(requests, history, supply),
    "Max-min fair": weighted_fill(requests, {k: 1.0 for k in requests}, supply),
    "Strict priority": strict_priority(requests, priority, supply),
    "Floors + pro-rata": floors_then_prorata(requests, floors, supply),
}

print(f"{'Rule':<26}" + "".join(f"{k:>9}" for k in requests) + f"{'Total':>9}")
for name, alloc in rules.items():
    row = "".join(f"{alloc[k]:>9.1f}" for k in requests)
    print(f"{name:<26}{row}{sum(alloc.values()):>9.1f}")
```

**Output**

```text
Rule                              A        B        C        D    Total
Proportional to request       431.8    259.1    172.7     86.4    950.0
Historical share              380.0    285.0    190.0     95.0    950.0
Max-min fair                  350.0    300.0    200.0    100.0    950.0
Strict priority               500.0    300.0    150.0      0.0    950.0
Floors + pro-rata             440.0    260.0    160.0     90.0    950.0
```

Fill rates (allocation divided by request) for the same results:

| Rule | A | B | C | D |
| --- | --- | --- | --- | --- |
| Proportional to request | 86.4% | 86.4% | 86.4% | 86.4% |
| Historical share | 76.0% | 95.0% | 95.0% | 95.0% |
| Max-min fair | 70.0% | 100.0% | 100.0% | 100.0% |
| Strict priority | 100.0% | 100.0% | 75.0% | 0.0% |
| Floors + pro-rata | 88.0% | 86.7% | 80.0% | 90.0% |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Allocation of 950 Units Under Five Rules (svg_diagram)</text>
<text x="380" y="46" text-anchor="middle" font-size="11" fill="#374151">Requests: A 500, B 300, C 200, D 100 (total 1,100). Bar width is proportional to units allocated.</text>
<rect x="250" y="56" width="12" height="12" fill="#60a5fa" stroke="#1d4ed8" />
<text x="268" y="66" font-size="11" fill="#111827">Customer A</text>
<rect x="340" y="56" width="12" height="12" fill="#34d399" stroke="#047857" />
<text x="358" y="66" font-size="11" fill="#111827">Customer B</text>
<rect x="430" y="56" width="12" height="12" fill="#fbbf24" stroke="#b45309" />
<text x="448" y="66" font-size="11" fill="#111827">Customer C</text>
<rect x="520" y="56" width="12" height="12" fill="#f87171" stroke="#b91c1c" />
<text x="538" y="66" font-size="11" fill="#111827">Customer D</text>

<text x="160" y="112" text-anchor="end" font-size="12" fill="`#111827`">Proportional to request</text>

<rect x="170" y="90" width="254.5" height="34" fill="`#60a5fa`" stroke="`#1d4ed8`" />

<text x="297.3" y="112" text-anchor="middle" font-size="11" fill="`#111827`">432</text>

<rect x="424.5" y="90" width="152.7" height="34" fill="`#34d399`" stroke="`#047857`" />

<text x="500.9" y="112" text-anchor="middle" font-size="11" fill="`#111827`">259</text>

<rect x="577.2" y="90" width="101.8" height="34" fill="`#fbbf24`" stroke="`#b45309`" />

<text x="628.1" y="112" text-anchor="middle" font-size="11" fill="`#111827`">173</text>

<rect x="679" y="90" width="51" height="34" fill="`#f87171`" stroke="`#b91c1c`" />

<text x="704.5" y="112" text-anchor="middle" font-size="11" fill="`#111827`">86</text>

<text x="160" y="164" text-anchor="end" font-size="12" fill="`#111827`">Historical share</text>

<rect x="170" y="142" width="224" height="34" fill="`#60a5fa`" stroke="`#1d4ed8`" />

<text x="282" y="164" text-anchor="middle" font-size="11" fill="`#111827`">380</text>

<rect x="394" y="142" width="168" height="34" fill="`#34d399`" stroke="`#047857`" />

<text x="478" y="164" text-anchor="middle" font-size="11" fill="`#111827`">285</text>

<rect x="562" y="142" width="112" height="34" fill="`#fbbf24`" stroke="`#b45309`" />

<text x="618" y="164" text-anchor="middle" font-size="11" fill="`#111827`">190</text>

<rect x="674" y="142" width="56" height="34" fill="`#f87171`" stroke="`#b91c1c`" />

<text x="702" y="164" text-anchor="middle" font-size="11" fill="`#111827`">95</text>

<text x="160" y="216" text-anchor="end" font-size="12" fill="`#111827`">Max-min fair</text>

<rect x="170" y="194" width="206.3" height="34" fill="`#60a5fa`" stroke="`#1d4ed8`" />

<text x="273.2" y="216" text-anchor="middle" font-size="11" fill="`#111827`">350</text>

<rect x="376.3" y="194" width="176.8" height="34" fill="`#34d399`" stroke="`#047857`" />

<text x="464.7" y="216" text-anchor="middle" font-size="11" fill="`#111827`">300</text>

<rect x="553.1" y="194" width="117.9" height="34" fill="`#fbbf24`" stroke="`#b45309`" />

<text x="612.1" y="216" text-anchor="middle" font-size="11" fill="`#111827`">200</text>

<rect x="671" y="194" width="59" height="34" fill="`#f87171`" stroke="`#b91c1c`" />

<text x="700.5" y="216" text-anchor="middle" font-size="11" fill="`#111827`">100</text>

<text x="160" y="268" text-anchor="end" font-size="12" fill="`#111827`">Strict priority (D = 0)</text>

<rect x="170" y="246" width="294.7" height="34" fill="`#60a5fa`" stroke="`#1d4ed8`" />

<text x="317.4" y="268" text-anchor="middle" font-size="11" fill="`#111827`">500</text>

<rect x="464.7" y="246" width="176.8" height="34" fill="`#34d399`" stroke="`#047857`" />

<text x="553.1" y="268" text-anchor="middle" font-size="11" fill="`#111827`">300</text>

<rect x="641.5" y="246" width="88.5" height="34" fill="`#fbbf24`" stroke="`#b45309`" />

<text x="685.8" y="268" text-anchor="middle" font-size="11" fill="`#111827`">150</text>

<text x="160" y="320" text-anchor="end" font-size="12" fill="`#111827`">Floors + pro-rata</text>

<rect x="170" y="298" width="259.4" height="34" fill="`#60a5fa`" stroke="`#1d4ed8`" />

<text x="299.7" y="320" text-anchor="middle" font-size="11" fill="`#111827`">440</text>

<rect x="429.4" y="298" width="153.3" height="34" fill="`#34d399`" stroke="`#047857`" />

<text x="506.1" y="320" text-anchor="middle" font-size="11" fill="`#111827`">260</text>

<rect x="582.7" y="298" width="94.3" height="34" fill="`#fbbf24`" stroke="`#b45309`" />

<text x="629.9" y="320" text-anchor="middle" font-size="11" fill="`#111827`">160</text>

<rect x="677" y="298" width="53" height="34" fill="`#f87171`" stroke="`#b91c1c`" />

<text x="703.5" y="320" text-anchor="middle" font-size="11" fill="`#111827`">90</text>

<text x="170" y="350" text-anchor="middle" font-size="10" fill="`#374151`">0</text>

<text x="730" y="350" text-anchor="middle" font-size="10" fill="`#374151`">950</text>

</svg>

#### Gaming and incentive effects

Rules that scale with the quantity requested reward over-ordering. If customer A raises its request from 500 to 800 while the others stay unchanged, total requests become 1,400 and the proportional fill fraction falls to $950/1400 \approx 0.679$:

| Customer | Allocation at request 500 | Allocation at request 800 |
| --- | --- | --- |
| A | 431.8 | 542.9 |
| B | 259.1 | 203.6 |

A gains about 111 units, and B loses about 55 units for behavior that has nothing to do with real need. Under the historical-share rule, A's allocation stays at 380 whatever it requests, so the incentive to inflate disappears. Historical rules do have a cost: they lock in past shares and are slow to recognize growth, so many organizations use floors or growth allowances alongside them.

#### Fairness measurement

The Jain fairness index applied to fill rates $x_i$ across $n$ customers is:

$$J = \frac{\left(\sum_{i=1}^{n} x_i\right)^2}{n \sum_{i=1}^{n} x_i^2}$$

$J = 1$ means identical fill rates. In the example, proportional allocation gives $J = 1.000$, max-min gives about $0.981$, and strict priority gives about $0.738$. A low index is not automatically a defect, because strict priority is intentionally unequal, but the index shows how much equality is being traded for protection of high-tier customers.

#### Value-based allocation

When customers differ in the value of a unit of scarce supply, allocation can be framed as a linear program. With supply $S$, value per unit $v_i$, minimum $f_i$, and request $d_i$:

$$\max \sum_i v_i x_i \quad \text{subject to} \quad \sum_i x_i \le S,\;\; f_i \le x_i \le d_i$$

The solution serves all floors first and then fills the remaining supply in descending order of $v_i$. If customers consume different amounts $a_i$ of a bottleneck resource per unit, rank by $v_i / a_i$ (value per unit of the scarce resource) rather than by $v_i$. A shadow price on the supply constraint then gives the marginal value of one more unit. This is a decision aid, and relationship, contractual, and reputational factors often override a purely financial ranking.

#### Releasing unused allocation

Allocation that is never consumed wastes supply. Common release mechanisms:

- **Use-it-or-lose-it with a release fence**: unconsumed allocation returns to a shared pool a set number of periods before supply arrives.
- **Reallocation cycles**: allocation is re-run on a regular cadence using the latest consumption.
- **Borrowing rules**: a segment may draw on another segment's unused allocation, in a defined order, with or without payback.
- **Overflow to open ATP**: after the release fence, any customer may consume remaining ATP.

### Allocation and ATP Together

Allocated ATP divides the ATP time series into buckets by segment. A request consumes from its own bucket first, and rules decide whether it may borrow.

| Step | Action |
| --- | --- |
| 1 | Identify the request's allocation bucket (customer, segment, region) |
| 2 | Check ATP in the bucket by the consumption order described earlier |
| 3 | If insufficient, check borrowing rules (peer buckets, shared pool) |
| 4 | If still insufficient, promise a later date, a partial quantity, or decline |
| 5 | Record the consumption against the bucket and the underlying ATP |

Keeping the two layers explicit helps with audits: the allocation layer answers "who is entitled to what," and the ATP layer answers "what supply exists and when."

### Real-Time Promising Architecture

```mermaid
flowchart TD
    A["Order request: item, quantity, date, ship-to, customer"] --> B["Resolve allocation bucket and priority"]
    B --> C["Select candidate sources by sourcing rules"]
    C --> D{"Stock-based ATP sufficient by date?"}
    D -- yes --> G["Build promise from ATP"]
    D -- no --> E{"Capable-to-promise enabled for item?"}
    E -- yes --> F["Check free constraint capacity and materials"]
    F --> H{"Capability covers shortfall?"}
    H -- yes --> G
    H -- no --> I["Partial promise, later date, or backorder"]
    E -- no --> I
    G --> J["Reserve supply and capacity with expiry timer"]
    I --> J
    J --> K["Return promise and confidence to caller"]
    K --> L{"Customer accepts?"}
    L -- yes --> M["Commit reservation and book order"]
    L -- no --> N["Release reservation"]
```

#### Reservation lifecycle

```mermaid
sequenceDiagram
    autonumber
    participant C as Customer or Upstream Tier
    participant P as Promising Service
    participant S as Supply and Capacity Store
    participant U as Upstream Supplier
    C->>P: Request quantity and date
    P->>S: Read ATP, allocation, capacity
    S-->>P: Snapshot with version
    P->>S: Reserve (conditional on version, with expiry)
    S-->>P: Reservation confirmed
    P->>U: Request confirmation for dependent supply
    U-->>P: Confirmed quantity and date, or shortfall
    P-->>C: Promise (quantity, date, confidence)
    C->>P: Accept
    P->>S: Commit reservation
    S-->>P: Order booked
    Note over P,S: Unaccepted reservations expire and release supply
```

| Reservation state | Meaning | Release trigger |
| --- | --- | --- |
| Quote (no hold) | Information only, nothing consumed | None |
| Soft reservation | Supply held for a short time | Expiry timer or explicit cancel |
| Hard commit | Supply consumed by a booked order | Order cancel or change |
| Released | Supply returned to ATP | n/a |

#### Logical components

| Component | Responsibility |
| --- | --- |
| Promising API | Single entry point for quote, reserve, commit, and release calls |
| Supply and demand store | Inventory, planned receipts, booked orders, ATP buckets, versioned for concurrency control |
| Allocation service | Maintains buckets, priorities, floors, and release fences |
| Sourcing engine | Evaluates candidate nodes, lead times, calendars, and cost |
| Capacity model | Free constraint capacity, calendars, setup assumptions for CTP |
| Upstream confirmation adapter | Requests and receives supplier confirmations (EDI, API, portal) |
| Re-promising engine | Reschedules open orders when supply or priority changes |
| Exception manager | Flags unfulfillable orders, expiring reservations, and broken promises |
| Analytics | Promise reliability, accuracy, stability, and allocation metrics |

**Design considerations:**

- **Concurrency**: simultaneous requests can both see the same free ATP. Use versioned or conditional updates, or serialize consumption per item and location, so supply is never promised twice.
- **Idempotency**: retries of the same request must not consume supply twice. Use request identifiers.
- **Staleness**: promising from a cached snapshot raises the oversell risk. [Inference] Interactive channels often accept bounded staleness for quotes but require authoritative checks at reserve and commit.
- **Time zones and calendars**: promise dates must respect node calendars, holidays, and cutoff times.

### Re-Promising and Exception Handling

Supply and demand change after orders are booked. Re-promising recalculates promise dates for open orders.

| Trigger | Typical response |
| --- | --- |
| Supply delay (receipt slips) | Re-run promises for affected orders in priority order, notify customers |
| Supply increase | Pull promise dates earlier where customers accept early delivery |
| Higher-priority order arrives | Reallocate supply, push lower-priority orders ("bumping") within policy |
| Customer change | Release prior reservation, re-promise the new request |
| Capacity loss at constraint | Re-load constraint, recompute CTP-based promises |
| Upstream shortfall | Propagate constrained date or quantity to the next tier and the customer |

**Promise stability** matters as much as promise accuracy. Constantly shifting dates erode trust and trigger customer-side buffer building. Common safeguards are a frozen window in which dates change only on explicit approval, a minimum change threshold before a customer is notified, and a rule that limits bumping to orders that fall below a priority threshold.

### Standards and Interfaces

| Domain | Message | Purpose |
| --- | --- | --- |
| ANSI X12 EDI | 850 (Purchase Order) | Order request |
| ANSI X12 EDI | 855 (Purchase Order Acknowledgment) | Supplier confirmation with line-level dates and quantities |
| ANSI X12 EDI | 860 (Purchase Order Change Request, buyer initiated) | Buyer change |
| ANSI X12 EDI | 865 (Purchase Order Change Acknowledgment/Request, seller initiated) | Supplier-initiated change or re-promise |
| ANSI X12 EDI | 870 (Order Status Report) | Status updates |
| ANSI X12 EDI | 846 (Inventory Inquiry/Advice) | Inventory availability visibility |
| UN/EDIFACT | ORDERS, ORDRSP, ORDCHG | Order, order response, order change |
| RosettaNet | Purchase order and availability Partner Interface Processes | XML-based order and confirmation exchange in electronics (verify specific PIP numbers against current RosettaNet documentation) |
| Modern APIs | REST with webhooks, or event streaming | Real-time availability checks and confirmations |

Segment usage and status codes vary by trading partner implementation guides, so each relationship should confirm mapping rules, particularly for partial confirmations and date changes.

### Metrics

| Metric | Definition | What it reveals |
| --- | --- | --- |
| Promise reliability | Lines delivered on or before the promised date / lines promised | Credibility of promises |
| Promise accuracy to request | Lines where promised date ≤ requested date / lines | How often requests can be met |
| Average promise slip | Mean of (actual date - promised date) for late lines | Severity of misses |
| Promise stability | Lines whose promise date changed after confirmation / lines | Schedule nervousness |
| Fill rate | Quantity shipped / quantity requested | Service level |
| ATP accuracy | Promised-from-ATP quantity actually available at fulfillment / promised quantity | Data and inventory integrity |
| Oversell rate | Quantity promised beyond physical or planned supply / quantity promised | Concurrency and data errors |
| Allocation utilization | Consumed allocation / granted allocation | Whether buckets are sized well |
| Allocation fairness | Jain index on fill rates, plus per-tier fill rate | Distribution of shortage |
| Reservation expiry rate | Expired soft reservations / soft reservations | Hold-time sizing, lost promises |
| Quote-to-promise response time | Time to return a promise | Usability |
| Backorder aging | Distribution of days a line stays unpromised or late | Unresolved shortage |
| Re-promise frequency | Re-promise events per open order | Plan volatility |

### Failure Modes and Mitigations

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Double promising | Concurrent requests consume the same ATP | Versioned reservations, per-item serialization |
| Promises ignoring upstream | Node promises from its own stock and capacity only | Include upstream confirmations in the promise calculation |
| Static lead-time quotes | No supply or capacity check | Move to ATP or CTP for key items |
| Overstated capacity in CTP | Nameplate used instead of effective capacity | Use demonstrated or effective capacity, refresh from actuals |
| Order inflation under shortage | Rules scaled to request size | History- or contract-based allocation, cancellation penalties |
| Stranded allocation | Buckets not consumed and not released | Release fences, periodic reallocation |
| Stale ATP data | Slow inventory or receipt updates | Event-driven updates, authoritative check at commit |
| Priority bumping chaos | Frequent reallocation | Frozen windows, bumping thresholds, notification rules |
| Partial promises not propagated | Shortfall known locally but not communicated | Mandatory confirmation messages with reasons |
| Split-shipment cost surprise | Splits chosen without cost evaluation | Include freight cost in sourcing rules, customer-level policy |
| Calendar errors | Holidays and cutoffs ignored | Node-specific calendars, cutoff-aware date calculation |
| Over-conservative buffers | Large ATP buffers hide sellable stock | Size buffers from measured inaccuracy and return rates |

### Implementation Checklist

1. Inventory the items, nodes, and channels that need promising, and classify them as make-to-stock, assemble-to-order, or make-to-order.
2. Choose the promising method per class (discrete or cumulative ATP, component ATP, CTP) and define consumption order.
3. Define sourcing rules, split-shipment policy, and customer shipping preferences.
4. Establish allocation hierarchy, rules, floors, release fences, and borrowing policy, and document them for partners.
5. Define the reservation lifecycle with expiry times and concurrency control.
6. Integrate upstream confirmations so promises incorporate dependent supply and constrained dates.
7. Set re-promising triggers, frozen windows, and customer notification thresholds.
8. Instrument the metrics above and baseline promise reliability and stability.
9. Pilot with one product family and one channel, then extend.
10. Review allocation rules after each shortage episode for gaming and fairness effects.

**Key Points**

- A promise is a commitment backed by supply and capacity data, and it should never be a copy of the requested date.
- Discrete and cumulative ATP charge booked orders against the interval they fall in, and consumption order (own interval, then look-back, then look-ahead) determines what remains for later requests.
- Component-level ATP is limited by the scarcest component, expressed as $\min_c \lfloor CATP_c / u_c \rfloor$.
- CTP is only as reliable as the effective capacity and the recorded load, and it requires immediate reservation of the capacity it uses.
- Promises on multi-tier chains depend on upstream confirmed dates, as in $T_k = \max(R_k, T_{k+1}+\ell_{k+1}) + p_k$.
- Allocation rules shape customer ordering behavior. Rules proportional to the quantity requested invite inflation, and rules tied to history or contracts resist it at some cost to growing customers.
- Reservations with expiry and conditional updates prevent double promising in concurrent environments.
- Numerical results here depend on the stated assumptions, and actual behavior varies by supply chain, policy, and system configuration.

**Conclusion**

Order promising turns the plan into commitments that customers and upstream tiers can rely on, and allocation decides who is entitled to scarce supply when the plan cannot cover every request. Sound design uses the right promising method for each item class, checks promises against supply, capacity, and upstream confirmations, and uses explicit, documented allocation rules instead of first-come, first-served during shortages. Operationally, the system needs concurrency-safe reservations, careful re-promising, and metrics that track reliability, stability, and fairness. Together these reduce overpromising, lower expediting, and give each tier a more accurate view of what the chain can deliver.

**Related Topics**

- Available-to-promise and capable-to-promise logic in advanced planning systems
- Global ATP, sourcing rules, and split-shipment optimization
- Profitable-to-promise and margin-aware order acceptance
- Allocation under shortage: fairness, gaming, and rationing mechanisms
- Reservation, concurrency control, and inventory consistency in order management
- Re-promising, order priority rules, and schedule stability
- Time fences, frozen windows, and planning nervousness
- Capacity constraint modeling for CTP and finite scheduling
- Supplier order confirmation and exception messaging (EDI 855/865, ORDRSP)
- Channel inventory management and ATP buffering
- Promise confidence, probabilistic delivery dates, and service-level commitments
- Multi-echelon inventory positioning to support promising