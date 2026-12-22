## Capacity Planning and Constraint Management


### Overview

**Capacity** is the maximum rate at which a resource (a machine, line, labor pool, warehouse, carrier lane, or an entire supplier) can produce or process output over a period of time. **Capacity planning** compares the load implied by a demand plan against the capacity available and decides how to close any gap. **Constraint management** focuses on the resource that limits the throughput of the whole system, and on keeping that resource fully and wisely used.

In a tiered supply chain, capacity decisions interact with demand signals in both directions:

- **Downstream demand becomes upstream load.** Each tier's forecast is exploded into the capacity requirements of the tier behind it.
- **Upstream capacity becomes downstream supply.** A constrained Tier 2 limits what Tier 1 and the OEM can ship, whatever the end-customer demand is.
- **Utilization drives lead time.** The load a plan places on a resource determines queue time and therefore the lead time that the next tier sees.

**Terminology used here:**

- **Master Production Schedule (MPS)**: the plan of end items to be built, by period.
- **Material Requirements Planning (MRP)**: the logic that explodes the MPS through the bill of materials into planned orders for components.
- **Rough-Cut Capacity Planning (RCCP)**: a quick check of the MPS against a few critical resources.
- **Capacity Requirements Planning (CRP)**: a detailed check of MRP planned orders against every work center.
- **Sales and Operations Planning (S&OP)**: the monthly cross-functional process that balances demand, supply, and finance.
- **Advanced Planning and Scheduling (APS)**: finite-capacity planning software.
- **Throughput**: the rate at which the system generates sales (value) through the constraint.

### Capacity Measures

#### Capacity definitions

| Measure | Definition | Typical use |
| --- | --- | --- |
| Design capacity | Theoretical maximum output under ideal conditions | Strategic investment sizing |
| Scheduled (available) time | Hours the resource is planned to operate | Baseline for load calculation |
| Rated (effective) capacity | Available time reduced by utilization and efficiency losses | Planning and promising |
| Demonstrated capacity | Average output actually achieved over a recent period | Sanity check against rated value |
| Peak or surge capacity | Short-term maximum using overtime, extra shifts | Contingency |

Rated capacity is commonly computed as:

$$C^{eff} = H^{avail} \times U \times E$$

where $H^{avail}$ is scheduled hours, $U$ is utilization (the share of scheduled time the resource is actually running, after downtime, changeovers, and starvation), and $E$ is efficiency (actual output rate versus the standard rate).

**Example**

A machining center is scheduled for 2 shifts of 8 hours on 5 days, so $H^{avail} = 80$ hours per week. Utilization is 85% and efficiency is 90%.

$$C^{eff} = 80 \times 0.85 \times 0.90 = 61.2 \text{ hours per week}$$

Planning against the 80 scheduled hours would overstate usable capacity by about 31%.

#### Overall Equipment Effectiveness

A widely used diagnostic that decomposes losses is OEE:

$$OEE = A \times P \times Q$$

where $A$ is availability (run time over planned time), $P$ is performance (actual rate over ideal rate), and $Q$ is quality (good units over total units). OEE and the rated-capacity formula overlap, so use one consistently to avoid counting the same loss twice.

#### Capacity requirement for a plan

The hours a resource $j$ must supply for planned quantities $x_i$ of items $i$ in a period are:

$$H_j = \sum_{i} \left( r_{ij}\, x_i + s_{ij} \left\lceil \frac{x_i}{q_i} \right\rceil \right)$$

where $r_{ij}$ is run time per unit on resource $j$, $s_{ij}$ is setup time per lot, and $q_i$ is the lot size. The setup term shows why lot size affects capacity: small lots lower inventory but consume capacity in changeovers, which matters most at the constraint.

### Planning Hierarchy

Capacity is planned at several levels. Each level uses a coarser or finer model and a different horizon.

| Level | Horizon | Granularity | Question answered |
| --- | --- | --- | --- |
| Strategic capacity plan | 1 to 5+ years | Plant, line, supplier base | Do we build, buy, or contract capacity? |
| S&OP / aggregate plan | 3 to 18 months | Product family, aggregate hours | Can supply meet the consensus demand plan? |
| RCCP | Weeks to months | End items, critical resources | Is the MPS feasible at the bottlenecks? |
| CRP | Weeks | Work center, planned order | Is the MRP plan feasible at every work center? |
| Finite scheduling / APS | Days to weeks | Operation, machine, shift | In what sequence do we run orders? |
| Execution and dispatch | Hours to days | Job, resource | What runs next, and what do we expedite? |

```mermaid
flowchart TD
    A["Strategic capacity plan"] --> B["S&OP and aggregate plan"]
    B --> C["Master production schedule"]
    C --> D{"RCCP: critical resources feasible?"}
    D -- no --> E["Adjust MPS or add capacity"]
    E --> C
    D -- yes --> F["MRP explosion"]
    F --> G["CRP and finite scheduling"]
    G --> H{"Feasible at work center level?"}
    H -- no --> I["Reschedule, split lots, outsource, overtime"]
    I --> F
    H -- yes --> J["Release to execution"]
    J --> K["Actuals: output, downtime, queues"]
    K --> B
```

The feedback arrow from actuals back to the aggregate plan matters. Demonstrated capacity that differs persistently from rated capacity indicates stale planning parameters.

### Rough-Cut Capacity Planning

RCCP converts the MPS into load on a handful of critical resources using a **bill of resources**, a table giving the hours each end item needs on each critical resource.

**Example**

Two products (P1, P2) compete for two resources. The bill of resources, in hours per unit, is:

| Product | Machining | Assembly |
| --- | --- | --- |
| P1 | 0.5 | 0.4 |
| P2 | 0.8 | 0.3 |

Effective weekly capacity is 100 hours for Machining and 90 hours for Assembly. The MPS for four weeks is:

| Week | P1 | P2 |
| --- | --- | --- |
| 1 | 100 | 60 |
| 2 | 120 | 80 |
| 3 | 90 | 110 |
| 4 | 140 | 70 |

```python
bor = {
    "P1": {"Machining": 0.5, "Assembly": 0.4},
    "P2": {"Machining": 0.8, "Assembly": 0.3},
}
capacity = {"Machining": 100.0, "Assembly": 90.0}
mps = {
    1: {"P1": 100, "P2": 60},
    2: {"P1": 120, "P2": 80},
    3: {"P1": 90, "P2": 110},
    4: {"P1": 140, "P2": 70},
}

for resource, cap in capacity.items():
    print(resource)
    print(f"{'Week':>4} {'Load':>7} {'Cap':>7} {'Util':>8}  Status")
    total = 0.0
    for week, plan in mps.items():
        load = sum(qty * bor[p][resource] for p, qty in plan.items())
        total += load
        util = load / cap * 100
        status = "OVERLOAD" if load > cap else "ok"
        print(f"{week:>4} {load:>7.1f} {cap:>7.1f} {util:>7.1f}%  {status}")
    print(f"Four-week load = {total:.0f}, capacity = {cap * len(mps):.0f}, gap = {total - cap * len(mps):.0f}")
```

**Output**

```text
Machining
Week    Load     Cap     Util  Status
   1    98.0   100.0    98.0%  ok
   2   124.0   100.0   124.0%  OVERLOAD
   3   133.0   100.0   133.0%  OVERLOAD
   4   126.0   100.0   126.0%  OVERLOAD
Four-week load = 481, capacity = 400, gap = 81
Assembly
Week    Load     Cap     Util  Status
   1    58.0    90.0    64.4%  ok
   2    72.0    90.0    80.0%  ok
   3    69.0    90.0    76.7%  ok
   4    77.0    90.0    85.6%  ok
Four-week load = 276, capacity = 360, gap = -84
```

**Reading the result:** Machining is overloaded in weeks 2 to 4, and the four-week total load (481 hours) exceeds four-week capacity (400 hours). Load leveling alone (pre-building into week 1) cannot fix this, because week 1 has only 2 spare hours. At least 81 hours must come from added capacity (overtime, an extra shift, outsourcing) or from deferred demand. Assembly has slack in every week, so extra assembly capacity would not raise system output.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Machining Load vs. Capacity (svg_diagram)</text>
<text x="380" y="46" text-anchor="middle" font-size="11" fill="#374151">Red bars exceed effective capacity. Dashed line = 100 hours per week.</text>
<line x1="90" y1="270" x2="690" y2="270" stroke="#6b7280" stroke-width="1" />
<line x1="90" y1="90" x2="90" y2="270" stroke="#6b7280" stroke-width="1" />
<line x1="90" y1="210" x2="690" y2="210" stroke="#e5e7eb" stroke-width="1" />
<line x1="90" y1="90" x2="690" y2="90" stroke="#e5e7eb" stroke-width="1" />
<text x="82" y="274" text-anchor="end" font-size="10" fill="#111827">0</text>
<text x="82" y="214" text-anchor="end" font-size="10" fill="#111827">50</text>
<text x="82" y="154" text-anchor="end" font-size="10" fill="#111827">100</text>
<text x="82" y="94" text-anchor="end" font-size="10" fill="#111827">150</text>
<rect x="130" y="152.4" width="80" height="117.6" fill="#60a5fa" stroke="#1d4ed8" />
<text x="170" y="146" text-anchor="middle" font-size="11" fill="#111827">98</text>
<rect x="270" y="121.2" width="80" height="148.8" fill="#f87171" stroke="#b91c1c" />
<text x="310" y="115" text-anchor="middle" font-size="11" fill="#111827">124</text>
<rect x="410" y="110.4" width="80" height="159.6" fill="#f87171" stroke="#b91c1c" />
<text x="450" y="104" text-anchor="middle" font-size="11" fill="#111827">133</text>
<rect x="550" y="118.8" width="80" height="151.2" fill="#f87171" stroke="#b91c1c" />
<text x="590" y="112" text-anchor="middle" font-size="11" fill="#111827">126</text>
<line x1="90" y1="150" x2="690" y2="150" stroke="#111827" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="170" y="290" text-anchor="middle" font-size="11" fill="#111827">Week 1</text>
<text x="310" y="290" text-anchor="middle" font-size="11" fill="#111827">Week 2</text>
<text x="450" y="290" text-anchor="middle" font-size="11" fill="#111827">Week 3</text>
<text x="590" y="290" text-anchor="middle" font-size="11" fill="#111827">Week 4</text>
<text x="30" y="180" text-anchor="middle" font-size="11" fill="#111827" transform="rotate(-90 30 180)">Load (hours)</text>
</svg>

#### Options to close an overload

| Lever | Effect | Typical constraint on use |
| --- | --- | --- |
| Overtime / extra shift | Adds hours at the resource | Labor availability, cost premium, fatigue and quality risk |
| Outsourcing / subcontracting | Moves load to another tier or supplier | Qualification, lead time, margin |
| Alternate routing | Moves load to a substitute resource | Tooling, quality approval |
| Lot size changes | Frees setup time at the constraint | Inventory and flow effects |
| Pre-building | Shifts load earlier | Needs slack in earlier periods and storable product |
| Demand shaping or deferral | Reduces or moves load | Customer service impact |
| Capacity investment | Raises the long-run limit | Capital, lead time to commission |

### Utilization and Load-Dependent Lead Time

Planning systems often treat lead time as a fixed number, but lead time rises with utilization. The **Kingman approximation** is a queueing-theory estimate of mean waiting time in a single-server queue with general arrival and service variability:

$$W_q \approx \left(\frac{\rho}{1-\rho}\right)\left(\frac{c_a^2 + c_s^2}{2}\right)\bar{s}$$

where $\rho$ is utilization, $c_a$ and $c_s$ are the coefficients of variation of inter-arrival and service times, and $\bar{s}$ is mean service time. With $c_a = c_s = 1$ (exponential arrivals and service), the cycle time as a multiple of service time is $1 + \rho/(1-\rho) = 1/(1-\rho)$:

| Utilization $\rho$ | Queue wait ($\times \bar{s}$) | Cycle time ($\times \bar{s}$) |
| --- | --- | --- |
| 70% | 2.33 | 3.33 |
| 80% | 4.00 | 5.00 |
| 90% | 9.00 | 10.00 |
| 95% | 19.00 | 20.00 |

Moving a supplier from 80% to 95% utilization roughly quadruples its cycle time under these assumptions. This is a model-based approximation (single stage, stationary arrivals), and real behavior varies by shop configuration, dispatching rules, and variability.

For aggregate planning, **clearing functions** model the same effect: expected output per period is a concave, increasing function of work-in-process. A commonly cited form is:

$$f(W) = \frac{K\,W}{c + W}$$

where $K$ is maximum output per period and $c$ controls how quickly output saturates. The parameters must be estimated from the resource's own history.

**Key Points**

- Loading a resource close to 100% of rated capacity produces long, unstable lead times.
- Fixed lead times in planning master data are inconsistent with high-utilization operation.
- Protective capacity at non-constraints keeps queues short so the constraint is never starved.

### Theory of Constraints

The **Theory of Constraints (TOC)** holds that every system has at least one resource that limits its output, and that improving anything other than that constraint does not raise system throughput.

#### The five focusing steps

1. **Identify** the system constraint.
2. **Exploit** the constraint: remove waste of its time (starved, blocked, idle, producing defects, doing low-value work).
3. **Subordinate** everything else to the constraint: schedule and release other resources to serve it.
4. **Elevate** the constraint: invest (capacity, people, equipment) only after exploitation is exhausted.
5. **Repeat**: when the constraint moves, return to step 1 without letting old policies become the new limit.

```mermaid
flowchart TD
    A["1. Identify the constraint"] --> B["2. Exploit: maximize its useful output"]
    B --> C["3. Subordinate: align all other resources"]
    C --> D["4. Elevate: add capacity if needed"]
    D --> E{"Constraint broken?"}
    E -- yes --> F["5. Repeat: find the new constraint"]
    F --> A
    E -- no --> D
```

#### Identifying the constraint

Indicators, in rough order of reliability:

- The resource with the highest load-to-capacity ratio over a planning horizon (as in RCCP).
- The resource with the persistently largest queue of waiting work in front of it.
- The resource whose downtime directly reduces shipments, while downtime elsewhere does not.
- The resource that expediting efforts keep returning to.

Constraints are not always physical. Policy constraints (minimum order quantities, approval cycles, batch rules) and market constraints (demand lower than capacity) are common, and when demand is the limit the plant has internal excess capacity.

#### Throughput accounting

TOC replaces unit-cost thinking with three measures:

| Measure | Definition |
| --- | --- |
| Throughput ($T$) | Rate at which the system generates money through sales, net of truly variable costs (mainly direct materials) |
| Inventory / Investment ($I$) | Money tied up in things intended for sale |
| Operating Expense ($OE$) | Money spent turning inventory into throughput |

Product ranking at the constraint uses **throughput per constraint unit** (for example per constraint minute), not margin per unit, because the constraint's time is the scarce resource.

**Example**

Weekly constraint capacity is 2,350 minutes. Three products pass through the constraint:

| Product | Price | Material | Constraint minutes per unit | Weekly demand |
| --- | --- | --- | --- | --- |
| A | 100 | 40 | 10 | 100 |
| B | 80 | 20 | 5 | 150 |
| C | 120 | 50 | 20 | 50 |

```python
products = [
    {"name": "A", "price": 100, "material": 40, "minutes": 10, "demand": 100},
    {"name": "B", "price": 80,  "material": 20, "minutes": 5,  "demand": 150},
    {"name": "C", "price": 120, "material": 50, "minutes": 20, "demand": 50},
]
capacity = 2350

for p in products:
    p["th_unit"] = p["price"] - p["material"]
    p["th_per_min"] = p["th_unit"] / p["minutes"]

ranked = sorted(products, key=lambda p: p["th_per_min"], reverse=True)
remaining = capacity
total = 0.0

print(f"{'Item':<4} {'TH/min':>8} {'Qty':>6} {'Minutes':>8} {'TH':>8}")
for p in ranked:
    qty = min(p["demand"], remaining / p["minutes"])
    used = qty * p["minutes"]
    remaining -= used
    th = qty * p["th_unit"]
    total += th
    print(f"{p['name']:<4} {p['th_per_min']:>8.2f} {qty:>6.1f} {used:>8.0f} {th:>8.0f}")
print(f"Total throughput = {total:.0f}, unused constraint minutes = {remaining:.0f}")
```

**Output**

```text
Item   TH/min    Qty  Minutes       TH
B       12.00  150.0      750     9000
A        6.00  100.0     1000     6000
C        3.50   30.0      600     2100
Total throughput = 17100, unused constraint minutes = 0
```

Product C has the highest throughput per unit (70) but the lowest per constraint minute (3.5), so it is the first to be rationed. Total demand needs 2,750 minutes against 2,350 available, so 20 units of C go unserved.

**Marginal value of capacity:** each extra constraint minute is worth 3.5 throughput units (the rate of the marginal product C). Adding 100 minutes yields 5 more units of C and 350 more throughput. This holds only until C's demand is fully met (400 additional minutes), after which the constraint moves or disappears.

#### Drum-Buffer-Rope

**Drum-Buffer-Rope (DBR)** is the TOC scheduling method that subordinates a plant to its constraint:

| Element | Role |
| --- | --- |
| Drum | The finite schedule of the constraint; it sets the pace for the plant |
| Buffer | A time buffer ahead of the constraint (and ahead of shipping, and ahead of assembly points) to protect against disruption |
| Rope | The release mechanism that gates raw material into the plant so work-in-process stays bounded |

**Buffer management** tracks how much of each buffer's planned content has not arrived. A common convention divides each buffer into thirds (green, yellow, red). Work whose buffer penetration reaches the red zone is expedited, and recurring red-zone causes are targeted for improvement. The thirds are a convention and can be tuned.

### Constraints Across Tiers

#### System throughput is set by the tightest tier

For an end item requiring $a_j$ units of resource $j$'s capacity (after converting through bill-of-material quantities and yields), the maximum chain output is:

$$Q_{max} = \min_{j} \frac{C_j}{a_j}$$

**Example**

| Tier | Resource | Weekly capacity | Units needed per end item | Supports (end items) |
| --- | --- | --- | --- | --- |
| Tier 2 | Casting capacity | 3,000 castings | 2 | 1,500 |
| Tier 1 | Module assembly | 1,800 modules | 1 | 1,800 |
| OEM | Final assembly | 1,700 units | 1 | 1,700 |

The chain can complete at most 1,500 end items per week, set by Tier 2 castings. If the OEM plans and releases 1,700 per week, it accumulates incomplete modules and component stock (the extra 200 units per week), while shipping no more than 1,500. The OEM's apparent final-assembly capacity is not usable capacity.

#### Why the hidden constraint is often deep in the chain

- The OEM sees only Tier 1 capacity commitments and may never see Tier 2 or Tier 3 limits.
- Deep-tier assets (foundries, forgings, wafer fabs, specialty chemicals) typically have long capacity-addition lead times.
- Capacity reservations and allocation decisions made at the deep tier are invisible to downstream planners unless explicitly shared.
- [Inference] Constraints tend to shift to deep tiers when demand spikes, because those tiers have the least flexible capacity and the longest lead time to expand.

#### Multi-tier constraint patterns

| Pattern | Description | Planning response |
| --- | --- | --- |
| Single shared constraint | One sub-tier resource feeds many OEM products | Allocate across products by throughput per constraint unit |
| Common supplier across customers | A supplier serves competing OEMs | Allocation rules, capacity reservation, dual sourcing |
| Floating bottleneck | The constraint moves with product mix | Dynamic identification, mix-aware load models |
| Interactive constraints | Two near-binding resources share load | Plan both; protect against swings in mix |
| Non-capacity constraint | Material, tooling, qualification, or regulatory limit | Treat as a constraint in the planning model (finite material, certified resource lists) |

### Capacity-Constrained Signal Flow

Planning must distinguish between what is **wanted** and what is **possible**.

| Plan type | Definition | Used for |
| --- | --- | --- |
| Unconstrained demand plan | Demand as requested, ignoring supply limits | Understanding true market demand |
| Capacity-constrained supply plan | What can be produced given resource limits | Commitments to customers |
| Gap | Unconstrained minus constrained | S&OP decisions: add capacity, allocate, or defer |

**Available-to-Promise (ATP)** is the uncommitted portion of planned supply and inventory that can be promised to new orders. **Capable-to-Promise (CTP)** extends this by checking whether additional production could be scheduled on the capacity available. Both rely on a capacity model at the constraint, not just on inventory.

```mermaid
sequenceDiagram
    autonumber
    participant O as OEM Planner
    participant T1 as Tier 1 Supplier
    participant T2 as Tier 2 Supplier
    O->>T1: Forecast release (unconstrained)
    T1->>T1: Explode BOM, check Tier 1 capacity
    T1->>T2: Derived demand and capacity request
    T2->>T2: Load against constraint, apply allocation rules
    T2-->>T1: Constrained commitment and shortfall by week
    T1->>T1: Replan against constrained supply
    T1-->>O: Confirmed quantities and dates, shortfall flags
    O->>O: Re-sequence MPS, trigger S&OP escalation if gap persists
```

#### Allocation under shortage

When aggregate requests exceed capacity, a supplier needs a documented allocation rule. Common rules:

| Rule | Mechanism | Risk |
| --- | --- | --- |
| Proportional to requests | Each customer receives the same fraction of its request | Rewards order inflation |
| Proportional to historical share | Allocation based on past consumption or purchases | Disadvantages growing customers |
| Contractual floor, then pro-rata | Committed minimums first, remainder shared by unmet requests | Requires accurate contract data |
| Priority by strategic value or throughput | Highest-value uses served first | Perceived unfairness, relationship risk |

**Example**

Three customers request 600, 400, and 200 units. Capacity is 1,000. Contractual floors are 300, 300, and 100.

```python
def allocate(requests, capacity, floors=None):
    floors = floors or {k: 0 for k in requests}
    alloc = {k: min(requests[k], floors[k]) for k in requests}
    floor_total = sum(alloc.values())
    if floor_total > capacity:
        scale = capacity / floor_total
        return {k: v * scale for k, v in alloc.items()}
    remaining = capacity - floor_total
    unmet = {k: requests[k] - alloc[k] for k in requests}
    unmet_total = sum(unmet.values())
    if unmet_total <= remaining:
        return dict(requests)
    for k in requests:
        alloc[k] += remaining * unmet[k] / unmet_total
    return alloc

requests = {"X": 600, "Y": 400, "Z": 200}
capacity = 1000
floors = {"X": 300, "Y": 300, "Z": 100}

a1 = allocate(requests, capacity)
a2 = allocate(requests, capacity, floors)
print("Proportional:     ", ", ".join(f"{k}={v:.1f}" for k, v in a1.items()))
print("Floors + pro-rata:", ", ".join(f"{k}={v:.1f}" for k, v in a2.items()))
```

**Output**

```text
Proportional:      X=500.0, Y=333.3, Z=166.7
Floors + pro-rata: X=480.0, Y=360.0, Z=160.0
```

Under pure proportional allocation, a customer that inflates its request receives a larger share. This is one mechanism behind phantom demand and order gaming during shortages. Allocation tied to history or contract floors weakens that incentive.

#### Capacity information to share between tiers

- Declared available capacity by period and resource group (or by product family).
- Committed versus uncommitted capacity.
- Planned maintenance, shutdowns, and changeover windows.
- Constraint alerts, such as a shortage at a sub-tier or an equipment failure expected to exceed a threshold.
- Confirmed quantities with dates and the reason for any shortfall.

Where EDI is used, order acknowledgments (X12 855) and seller-initiated change messages (X12 865) are commonly used to return confirmations and shortfalls; confirm the implementation guide for each trading partner, since usage varies.

### Capacity Strategies

#### Timing of capacity additions

| Strategy | Description | Advantage | Risk |
| --- | --- | --- | --- |
| Lead | Add capacity ahead of expected demand | Protects service, captures growth | Idle capacity if demand falls short |
| Lag | Add capacity after demand materializes | Higher utilization, lower capital risk | Lost sales, long customer lead times |
| Match | Add capacity in small steps tracking demand | Balanced | Requires modular capacity |

#### Aggregate production strategies

| Strategy | Description | Cost drivers |
| --- | --- | --- |
| Chase | Vary output to match demand | Hiring, overtime, idle labor, capacity flexibility |
| Level | Keep output constant, build inventory in low periods | Inventory carrying, backlog or stockout cost |
| Hybrid | Level base with flexible overlay (overtime, subcontracting, temporary labor) | Mix of both |

For a stable base load with seasonal peaks, [Inference] a hybrid strategy is usually lower cost than either extreme, because inventory is cheaper than idle labor for predictable peaks and flexible capacity is cheaper than inventory for unpredictable ones.

#### Flexible capacity sources

- Overtime and extra shifts (fast, premium cost, limited by labor rules and fatigue).
- Cross-trained workers and flexible work cells.
- Multi-purpose equipment with quick changeover.
- Contract manufacturers and subcontractors.
- Capacity reservation agreements with suppliers (the buyer pays to hold capacity).
- Postponement: delay differentiation so scarce capacity is used on common intermediate parts.

### Mathematical Formulation

A constrained production plan can be posed as a linear program that maximizes throughput subject to resource and demand limits:

$$\max \sum_{i} t_i\, x_i \quad \text{subject to} \quad \sum_{i} a_{ij}\, x_i \le C_j \;\; \forall j, \qquad 0 \le x_i \le d_i$$

where $x_i$ is the quantity of item $i$, $t_i$ is throughput per unit (price minus truly variable cost), $a_{ij}$ is the load of item $i$ on resource $j$, $C_j$ is the capacity of resource $j$, and $d_i$ is demand for item $i$.

The **dual value (shadow price)** of constraint $j$ is the increase in the objective per additional unit of $C_j$, within the range where the current set of binding constraints stays optimal. A positive shadow price identifies a binding resource, so the LP gives a quantitative version of the TOC identification step. In the product-mix example above, the shadow price of the constraint minute equals 3.5, the throughput per minute of the marginal product.

For a multi-period plan with inventory, the model adds balance equations:

$$I_{i,t} = I_{i,t-1} + x_{i,t} - d_{i,t}$$

and per-period capacity constraints $\sum_i a_{ij}\, x_{i,t} \le C_{j,t}$, which let the model pre-build inventory in light periods to relieve overloaded ones.

### Capacity Contracts and Flex

Supply agreements often encode how much a buyer can flex volume against committed capacity. The values below are illustrative; actual terms are contract-specific.

| Notice period | Upside flex above forecast | Downside flex below forecast |
| --- | --- | --- |
| Under 2 weeks | 0% | 0% |
| 2 to 4 weeks | +10% | -10% |
| 5 to 8 weeks | +25% | -25% |
| Over 8 weeks | Subject to capacity availability | Non-binding |

A supplier that cannot provide the contracted upside flex has hidden capacity risk. A buyer that exceeds the agreed flex without notice shifts the cost of idle or insufficient capacity to the supplier, which usually returns later as higher prices or worse allocation priority.

**Contract elements for capacity assurance:**

- **Reserved capacity**: units or hours held for the buyer, often with a take-or-pay or reservation fee.
- **Upside flex bands**: the percentage the supplier must accommodate within a stated notice period.
- **Ramp-up commitments**: how quickly the supplier can raise capacity after a signal.
- **Priority rules**: ordering of customers in a shortage.
- **Transparency obligations**: capacity declarations and constraint alerts.

### Metrics

| Metric | Definition | What it reveals |
| --- | --- | --- |
| Capacity utilization | $\dfrac{\text{Load}}{\text{Rated capacity}}$ | How close a resource is to its limit |
| Load-to-capacity ratio by horizon | Cumulative load over cumulative capacity | Feasibility of the plan |
| OEE | $A \times P \times Q$ | Loss structure at the resource |
| Constraint uptime and starvation | Hours the constraint is idle for lack of work | Whether the constraint is protected |
| Throughput at the constraint | Output per period | System output rate |
| Schedule adherence at the constraint | Share of constraint schedule executed as planned | Reliability of the drum |
| Buffer penetration | Share of the time buffer already consumed | Early warning of disruption |
| Planned-to-demonstrated capacity gap | Rated minus demonstrated output | Staleness of capacity parameters |
| Constrained-to-unconstrained fulfillment | Constrained plan over unconstrained plan | Size of the unmet-demand gap |
| Allocation fill rate | Quantity allocated over quantity requested per customer | Fairness and shortage impact |
| Expedite frequency | Number of overrides per period | Hidden overload |
| Cumulative lead time vs. horizon | Cumulative lead time against signal horizon | Whether capacity can be added in time |

### Reference Components

| Component | Responsibility |
| --- | --- |
| Resource and calendar master | Resource definitions, shifts, holidays, planned downtime |
| Bill of resources / routings | Hours per unit by resource, setup times, alternate routings |
| Capacity model | Rated capacity with utilization and efficiency parameters, updated from actuals |
| Load calculator | RCCP and CRP loads from MPS and MRP orders |
| Finite scheduler / APS | Sequencing, constraint scheduling, DBR release logic |
| Allocation engine | Rules for rationing scarce capacity or material |
| Constraint monitor | Detects the current constraint and buffer penetration |
| Supplier capacity portal | Capacity declarations, confirmations, constraint alerts |
| Scenario engine | What-if runs for overtime, outsourcing, mix changes |
| Analytics | Utilization, OEE, throughput, adherence, gap metrics |

### Failure Modes and Mitigations

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Infinite-capacity planning | MRP releases orders without a capacity check | Add RCCP, CRP, or finite scheduling at constraints |
| Planning to scheduled hours | Rated capacity ignored in favor of nameplate or scheduled hours | Plan on demonstrated or rated capacity, refresh regularly |
| Local optimization | Non-constraints run for utilization, inflating inventory | Subordinate releases to the constraint (rope) |
| Wasted constraint time | Constraint idle for starvation, changeovers, or quality rework | Buffer ahead of the constraint, quality gates before it, setup reduction |
| Hidden sub-tier constraint | No capacity visibility below Tier 1 | Capacity declarations, multi-tier mapping, constraint alerts |
| Overload without escalation | Gap discovered but not escalated to S&OP | Formal gap review and decision rights |
| Phantom demand during shortage | Proportional allocation rewards inflated orders | History- or contract-based allocation |
| Constraint shift unnoticed | Mix change moves the bottleneck | Periodic re-identification, mix-aware load models |
| Capacity added at a non-constraint | Investment misdirected | Check shadow prices or load ratios first |
| Stale routings and setup times | Master data not maintained | Update from actual run and setup records |
| Over-buffering | Excess lead-time padding inflates cycle time | Size buffers from measured variability, monitor penetration |
| Underestimated lead time at high load | Fixed lead times at high utilization | Load-dependent lead times, utilization targets |

#### Protective capacity

TOC practice recommends deliberate spare capacity at non-constraints so they can recover from disruption faster than the constraint can be starved. The size of this protective capacity is a design choice that depends on variability and cost; [Inference] figures such as 10 to 25% above the constraint's load are rules of thumb rather than universal values, and should be validated with simulation or queueing analysis for the resource in question.

### Implementation Checklist

1. Map critical resources at each tier and the routings and bills of resources that connect them to end items.
2. Establish rated and demonstrated capacity for each critical resource, including utilization and efficiency parameters.
3. Run RCCP on the current MPS and identify overloaded periods and resources.
4. Quantify the constrained-versus-unconstrained gap and bring it to S&OP with options and costs.
5. Identify the system constraint and apply the five focusing steps, starting with exploitation.
6. Implement constraint-based scheduling (drum), time buffers, and gated release (rope) where feasible.
7. Replace fixed lead times with load-aware lead times or utilization limits for heavily loaded resources.
8. Define allocation rules and contract floors, and publish them to partners.
9. Agree on capacity declaration and constraint alert protocols with Tier 1, and where possible with deeper tiers.
10. Instrument the metrics above and review constraint location and adherence on a regular cadence.

**Key Points**

- Rated capacity is lower than scheduled time once utilization and efficiency losses are applied; plan against rated or demonstrated capacity.
- RCCP is a fast feasibility check at critical resources, and a four-week total load above four-week capacity cannot be fixed by leveling alone.
- System throughput is set by the tightest resource across all tiers, converted to end-item terms by $\min_j C_j/a_j$.
- Utilization near 100% produces nonlinearly longer and more variable lead times.
- Ranking by throughput per constraint unit, rather than unit margin, decides what to produce when the constraint is binding.
- Allocation rules shape customer ordering behavior; proportional rules can encourage order inflation.
- Capacity visibility across tiers is as important as the capacity itself, because the binding constraint is often below Tier 1.
- Numerical results depend on the stated assumptions, and actual behavior varies by operation, product mix, and system configuration.

**Conclusion**

Capacity planning and constraint management connect demand signals to the physical limits that decide what a tiered supply chain can deliver. A sound architecture checks every plan against rated capacity at progressively finer levels (S&OP, RCCP, CRP, finite scheduling), identifies and protects the true constraint, and prevents lead times from degrading as utilization rises. Across tiers, it makes capacity visible, returns constrained commitments instead of silent shortfalls, and uses documented allocation rules when demand exceeds supply. Organizations that plan this way spend capital and flexibility where the constraint actually is, instead of improving resources that do not limit output.

**Related Topics**

- Sales and operations planning (S&OP) gap resolution and decision rights
- Finite-capacity scheduling and advanced planning and scheduling (APS) design
- Drum-buffer-rope implementation and buffer management
- Queueing models and clearing functions for load-dependent lead time
- Available-to-promise (ATP) and capable-to-promise (CTP) logic
- Allocation and rationing rules during shortages
- Capacity reservation contracts and flexibility agreements
- Multi-tier capacity visibility and sub-tier constraint mapping
- Aggregate planning optimization (chase, level, hybrid)
- Postponement and flexible manufacturing for capacity pooling
- Overall equipment effectiveness (OEE) and constraint uptime improvement
- Scenario planning and digital twins for network capacity