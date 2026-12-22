## Materials Requirements Planning and Multilevel BOM Explosion


### Foundations and Purpose

**Materials Requirements Planning (MRP)** is a time-phased, logic-driven planning method that converts a schedule of finished-goods demand into precise requirements for the sub-assemblies, components, and raw materials needed to build them. It answers three questions for every item in a product structure:

1. **What** is needed?
2. **How many** are needed?
3. **When** must each be ordered or produced so that the parent item is available on its due date?

MRP rests on the distinction between two kinds of demand:

- **Independent demand** originates outside the planning system: customer orders, forecasts, service-parts orders, and inter-plant transfers. It is forecast or committed, not calculated.
- **Dependent demand** is derived from the planned production of a parent item through the Bill of Materials. It is calculated deterministically, not forecast.

Because dependent demand is a mathematical consequence of the parent's plan, MRP computes it with a netting-and-explosion procedure, which avoids statistical forecasting of component demand.

**Multilevel Bill of Materials (BOM) explosion** is the procedure that walks the product structure level by level, converting the planned order releases of each parent into gross requirements for its components. Together, netting, lot sizing, lead-time offsetting, and explosion form the MRP calculation engine.

**Key Points**

- MRP is a deterministic calculation. Given identical inputs it produces identical outputs, which makes data accuracy the dominant success factor.
- Parent plan quantities and timing drive component requirements.
- Lead-time offsetting is what makes the output time-phased.
- In its classic form MRP assumes infinite capacity and fixed lead times.

### Position in the Planning Architecture

MRP sits between top-level planning (demand planning, Sales and Operations Planning, and the Master Production Schedule) and execution (shop-floor control and purchasing).

- **Master Production Schedule (MPS):** the time-phased plan of end-item quantities the plant commits to build. It is the main source of independent demand at BOM level 0.
- **Rough-Cut Capacity Planning (RCCP):** a coarse validation of the MPS against critical resources, performed before MRP runs.
- **MRP:** explodes the MPS through the BOM and generates planned orders.
- **Capacity Requirements Planning (CRP) and scheduling:** validate that planned orders are feasible against detailed work-center capacity.
- **Execution:** planned production orders become released shop orders, and planned purchase orders become purchase requisitions and supplier schedule releases.

```mermaid
flowchart TD
    MPS["Master Production Schedule and independent demand"] --> L0["Level 0: gross requirements"]
    BOM["Multilevel BOM and item master"] --> LLC["Compute low-level codes"]
    LLC --> ORDER["Process items in ascending low-level code order"]
    L0 --> ORDER
    INV["Inventory records and scheduled receipts"] --> NET
    ORDER --> NET["Net: gross - on hand - scheduled receipts + safety stock"]
    NET --> LOT["Apply lot-sizing rule, scrap, and yield"]
    LOT --> OFFSET["Offset by lead time to get planned order releases"]
    OFFSET --> EXPLODE["Explode releases through BOM into component gross requirements"]
    EXPLODE --> MORE{"More items or levels?"}
    MORE -- Yes --> ORDER
    MORE -- No --> OUT["Outputs: planned orders, action messages, purchase requisitions"]
```

### Required Inputs

MRP needs three primary inputs plus supporting planning parameters.

| Input | Content | Typical Source |
| --- | --- | --- |
| Demand (MPS and independent demand) | Quantity and due date of end items and service parts | MPS, sales orders, forecasts |
| Bill of Materials | Parent-component relationships with quantity per parent | Engineering and manufacturing master data |
| Inventory status | On-hand balance, allocations, scheduled receipts (open orders), and quality holds | Inventory and order management records |
| Planning parameters | Lead time, lot-sizing rule, safety stock, scrap and yield factors, planning time fence, and order modifiers | Item master |

**Planning parameter definitions**

- **Lead time ($L$):** the time between order release and receipt. Manufactured items typically combine queue, setup, run, move, and wait time. Purchased items use supplier lead time plus transit.
- **Safety stock ($SS$):** a buffer quantity that netting tries to preserve.
- **Scheduled receipt ($SR$):** an already-released order (production or purchase) with a committed due date.
- **Order modifiers:** minimum order quantity, maximum, and rounding multiples.

### Bill of Materials Structures

A **Bill of Materials** is a structured list of the components required to make a parent item, with the quantity of each per one unit of parent.

**BOM representations**

| Form | Description | Use |
| --- | --- | --- |
| Single-level BOM | Immediate components of one parent only | Master data storage unit |
| Indented (multilevel) BOM | Full hierarchy with level indentation | Visualization, costing, review |
| Summarized BOM | Total quantity of each component across all levels | Rough costing, purchasing estimates |
| Where-used (implosion) | Parents that consume a given component | Engineering change impact analysis, pegging |

**BOM types by purpose**

- **Engineering BOM (EBOM):** reflects design intent.
- **Manufacturing BOM (MBOM):** reflects how the item is built, including process-related items such as consumables and packaging.
- **Planning BOM (super or percentage BOM):** uses planning percentages to plan product options or families.
- **Modular BOM:** organizes configurable products into option modules, which supports assemble-to-order strategies.
- **Phantom BOM:** a transient assembly that is never stocked. MRP passes through it by treating its components as direct components of the parent, using a zero lead time and lot-for-lot sizing.
- **Co-product and by-product BOMs:** a process outputs several items. By-products are commonly modeled with negative quantities.

**BOM attributes that affect MRP**

- **Quantity per parent:** the quantity of component consumed to make one parent.
- **Component scrap percentage or assembly yield:** inflate the gross requirement to cover expected losses.
- **Effectivity:** date, lot, or serial ranges during which a component line is valid, driven by Engineering Change Orders.
- **Alternates and substitutes:** permitted replacement components.
- **Offset (lead-time offset within the parent):** a component needed later in the parent's lead time than the release date.

**Example: indented BOM for end item A**



```
Level  Item  Qty per parent
0      A     -
.1     B     1
..2    C     2
..2    D     1
...3   E     3
.1     C     2
..2    E     3
```

Items C and E appear at more than one level. This is the situation that makes low-level coding necessary.

### Multilevel BOM Explosion

**Explosion** is the conversion of a parent's planned order releases into time-phased gross requirements for each component. In a multilevel structure the process repeats, since each component that is itself an assembly has its own components.

The structure used throughout this reference is shown below. Qty labels show quantity per parent.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 400" width="560" height="400" role="img">
<title>Multilevel BOM Tree for Product A (svg_diagram)</title>
<rect width="560" height="400" fill="#ffffff" />
<text x="280" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222222">Multilevel BOM Tree for Product A (svg_diagram)</text>
<g stroke="#555555" stroke-width="1.5" fill="none">
<line x1="280" y1="80" x2="160" y2="130" />
<line x1="280" y1="80" x2="400" y2="130" />
<line x1="160" y1="170" x2="80" y2="230" />
<line x1="160" y1="170" x2="240" y2="230" />
<line x1="400" y1="170" x2="400" y2="230" />
<line x1="80" y1="270" x2="80" y2="330" />
</g>
<g font-family="sans-serif" font-size="12" fill="#222222">
<text x="205" y="100">x1</text>
<text x="350" y="100">x2</text>
<text x="110" y="200">x2</text>
<text x="210" y="200">x1</text>
<text x="415" y="205">x3</text>
<text x="95" y="305">x3</text>
</g>
<g stroke="#333333" stroke-width="1.5">
<rect x="225" y="40" width="110" height="40" rx="6" fill="#dbeafe" />
<rect x="105" y="130" width="110" height="40" rx="6" fill="#dcfce7" />
<rect x="345" y="130" width="110" height="40" rx="6" fill="#fef9c3" />
<rect x="25" y="230" width="110" height="40" rx="6" fill="#fef9c3" />
<rect x="185" y="230" width="110" height="40" rx="6" fill="#fef9c3" />
<rect x="345" y="230" width="110" height="40" rx="6" fill="#fee2e2" />
<rect x="25" y="330" width="110" height="40" rx="6" fill="#fee2e2" />
</g>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">
<text x="280" y="57" font-weight="bold">A</text><text x="280" y="72">LLC 0</text>
<text x="160" y="147" font-weight="bold">B</text><text x="160" y="162">LLC 1</text>
<text x="400" y="147" font-weight="bold">C</text><text x="400" y="162">LLC 2</text>
<text x="80" y="247" font-weight="bold">C</text><text x="80" y="262">LLC 2</text>
<text x="240" y="247" font-weight="bold">D</text><text x="240" y="262">LLC 2</text>
<text x="400" y="247" font-weight="bold">E</text><text x="400" y="262">LLC 3</text>
<text x="80" y="347" font-weight="bold">E</text><text x="80" y="362">LLC 3</text>
</g>
<text x="280" y="392" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">C appears at BOM levels 1 and 2 so LLC = 2; E appears at levels 2 and 3 so LLC = 3</text>
</svg>

#### Low-Level Coding

The **low-level code (LLC)** of an item is the deepest level at which it appears in any BOM. MRP processes items in ascending LLC order so that all gross requirements for an item have accumulated before that item is netted.

$$LLC(i) = \begin{cases} 0 & \text{if } P(i) = \emptyset \\ 1 + \max_{p \in P(i)} LLC(p) & \text{otherwise} \end{cases}$$

Here $P(i)$ is the set of parents that use item $i$.

Without low-level coding, item C in the tree above would be netted when first encountered at level 1 (as a component of A). Its additional requirement from B, which sits at level 1 and generates C demand at level 2, would then arrive after C had already been netted. The result would be duplicate or inconsistent planned orders, and netting against on-hand stock would be done at the wrong point.

#### Explosion Equation

The gross requirement of component $c$ in period $t$ is its own independent demand plus the quantity-per-parent multiple of every parent's planned order release in that period:

$$GR_{c,t} = IND_{c,t} + \sum_{p \in P(c)} q_{p,c} \cdot PORel_{p,t}$$

where $q_{p,c}$ is the quantity of $c$ per unit of $p$, and $PORel_{p,t}$ is the planned order release quantity of parent $p$ in period $t$. The release quantity drives the component requirement because the component is consumed when the parent order starts, not when it completes. Some systems apply a component-specific offset when consumption occurs later in the parent's lead time.

#### Scrap and Yield Adjustments

When a component line has a scrap percentage $s$, the effective quantity per parent increases:

$$q^{eff}_{p,c} = \frac{q_{p,c}}{1 - s}$$

When an assembly has a process yield $y$ (the fraction of started units that are good), the quantity started must exceed the net requirement:

$$Q_{start} = \frac{Q_{net}}{y}$$

Conventions for rounding, and whether scrap applies at the component or parent level, vary by ERP configuration.

#### Cumulative Lead Time

The **cumulative lead time (CLT)** is the longest path of lead times down the BOM. It indicates how far in advance the full chain must start to meet an end-item due date, if nothing is on hand.

$$CLT(i) = L_i + \max_{c \in C(i)} CLT(c)$$

where $C(i)$ is the set of components of $i$. For the example structure with $L_A = 1$, $L_B = 2$, $L_C = 1$, $L_D = 3$, $L_E = 2$:

- $CLT(C) = 1 + 2 = 3$
- $CLT(D) = 3$
- $CLT(B) = 2 + \max(CLT(C), CLT(D)) = 2 + 3 = 5$
- $CLT(A) = 1 + \max(CLT(B), CLT(C)) = 1 + 5 = 6$ weeks

An end-item demand in week 7 must therefore begin its deepest-path activity no later than week 1 when no stock is available to absorb part of the path.

#### Implosion (Where-Used)

**Implosion** reverses the explosion: for a given component it identifies every parent that consumes it, recursively up to end items. It is used for:

- Engineering change impact analysis (which end items does a component change affect?).
- Shortage impact analysis.
- Multilevel pegging, which traces a requirement back to the originating demand.

### Time-Phased Netting Logic

For each item, MRP maintains a time-phased record with these rows:

| Row | Meaning |
| --- | --- |
| Gross Requirements ($GR$) | Total demand in the period (independent plus dependent) |
| Scheduled Receipts ($SR$) | Open orders due in the period |
| Projected On Hand ($POH$) | Expected ending inventory |
| Net Requirements ($NR$) | Shortfall the system must cover |
| Planned Order Receipts ($PORec$) | Planned supply arriving in the period |
| Planned Order Releases ($PORel$) | Planned order start dates, offset by lead time |

**Netting equation** (with safety stock $SS$):

$$NR_t = \max\left(0,\; GR_t + SS - \left(POH_{t-1} + SR_t\right)\right)$$

**Inventory balance:**

$$POH_t = POH_{t-1} + SR_t + PORec_t - GR_t$$

**Lead-time offset:**

$$PORel_{t-L} = PORec_t$$

The planned order receipt quantity equals the net requirement when lot-for-lot sizing is used. Other lot-sizing rules can cause $PORec_t > NR_t$ with the excess carried forward in $POH$.

### Lot-Sizing Rules

The lot-sizing rule determines the size and frequency of planned orders. It matters in a multilevel structure because order quantities at a parent become the lumpy timing of component demand.

| Rule | Logic | Characteristic |
| --- | --- | --- |
| Lot-for-Lot (L4L) | Order exactly the net requirement | No excess stock; maximizes order count |
| Fixed Order Quantity (FOQ) | Order a fixed amount whenever needed | Simple; may overshoot |
| Periodic Order Quantity (POQ) | Cover net requirements for a fixed number of periods | Consolidates orders; stock rises |
| Economic Order Quantity (EOQ) | $EOQ = \sqrt{\frac{2DS}{H}}$ using annual demand $D$, setup/order cost $S$, and holding cost per unit-year $H$ | Assumes steady demand; often poorly matched to lumpy dependent demand |
| Min/Max with multiples | Constrain quantity within bounds and rounding | Reflects supplier or process constraints |
| Part-Period Balancing, Silver-Meal, Least Unit Cost | Heuristics trading setup against holding cost | Good approximations for time-varying demand |
| Wagner-Whitin | Dynamic programming over the horizon | Cost-optimal for a single level with uncapacitated, deterministic demand |

Because lot sizes at a parent reshape component demand, optimizing each level independently does not yield a globally optimal multilevel solution.

### Worked Example

**Assumptions**

- Weekly buckets, weeks 1 to 10.
- Lot-for-lot at every item, with no safety stock, scrap, or yield loss.
- Independent demand: 100 units of A due in week 7 and 60 units of A due in week 9.
- Lead times: A = 1, B = 2, C = 1, D = 3, E = 2 weeks.
- Inventory: A = 0, B = 20, C = 50, D = 0, E = 100.
- Scheduled receipt: 40 units of C in week 2.
- BOM: A = 1 B + 2 C; B = 2 C + 1 D; C = 3 E (D and E are purchased).

Processing order by LLC: A (0), B (1), C and D (2), E (3).

**Item A (LT = 1, on hand = 0)**

| Row | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gross Req | – | – | – | – | – | – | 100 | – | 60 | – |
| Sched Rec | – | – | – | – | – | – | – | – | – | – |
| Proj On Hand | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Net Req | – | – | – | – | – | – | 100 | – | 60 | – |
| Planned Rec | – | – | – | – | – | – | 100 | – | 60 | – |
| Planned Rel | – | – | – | – | – | 100 | – | 60 | – | – |

**Item B (LT = 2, on hand = 20)**

Gross requirements are $1 \times PORel_A$.

| Row | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gross Req | – | – | – | – | – | 100 | – | 60 | – | – |
| Sched Rec | – | – | – | – | – | – | – | – | – | – |
| Proj On Hand | 20 | 20 | 20 | 20 | 20 | 0 | 0 | 0 | 0 | 0 |
| Net Req | – | – | – | – | – | 80 | – | 60 | – | – |
| Planned Rec | – | – | – | – | – | 80 | – | 60 | – | – |
| Planned Rel | – | – | – | 80 | – | 60 | – | – | – | – |

**Item C (LT = 1, on hand = 50, scheduled receipt of 40 in week 2)**

C is a component of both A (2 per A) and B (2 per B), so its gross requirement is the sum of both sources:

| Week | From A ($2 \times PORel_A$) | From B ($2 \times PORel_B$) | Total Gross |
| --- | --- | --- | --- |
| 4 | – | 160 | 160 |
| 6 | 200 | 120 | 320 |
| 8 | 120 | – | 120 |

| Row | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gross Req | – | – | – | 160 | – | 320 | – | 120 | – | – |
| Sched Rec | – | 40 | – | – | – | – | – | – | – | – |
| Proj On Hand | 50 | 90 | 90 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Net Req | – | – | – | 70 | – | 320 | – | 120 | – | – |
| Planned Rec | – | – | – | 70 | – | 320 | – | 120 | – | – |
| Planned Rel | – | – | 70 | – | 320 | – | 120 | – | – | – |

**Item D (LT = 3, on hand = 0)**

Gross requirements are $1 \times PORel_B$.

| Row | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gross Req | – | – | – | 80 | – | 60 | – | – | – | – |
| Proj On Hand | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Net Req | – | – | – | 80 | – | 60 | – | – | – | – |
| Planned Rec | – | – | – | 80 | – | 60 | – | – | – | – |
| Planned Rel | 80 | – | 60 | – | – | – | – | – | – | – |

**Item E (LT = 2, on hand = 100)**

Gross requirements are $3 \times PORel_C$.

| Row | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gross Req | – | – | 210 | – | 960 | – | 360 | – | – | – |
| Proj On Hand | 100 | 100 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Net Req | – | – | 110 | – | 960 | – | 360 | – | – | – |
| Planned Rec | – | – | 110 | – | 960 | – | 360 | – | – | – |
| Planned Rel | 110 | – | 960 | – | 360 | – | – | – | – | – |

**Reconciliation checks**

- Total C needed: $160 + 320 + 120 = 600$. Available stock and receipts cover $50 + 40 = 90$, so planned C is $600 - 90 = 510 = 70 + 320 + 120$. ✔
- Total E needed: $3 \times 510 = 1530$. On hand is 100, so planned E is $1530 - 100 = 1430 = 110 + 960 + 360$. ✔
- Critical path: A receipt in week 7 gives a release in week 6, B receipt in week 6 gives a release in week 4, C receipt in week 4 gives a release in week 3, and E receipt in week 3 gives a release in week 1. This matches $CLT(A) = 6$ weeks ($7 - 6 = 1$). The week 1 releases of D and E have no slack.

### Reference Implementation

The following Python sketch implements low-level coding, lot-for-lot netting, lead-time offsetting, and multilevel explosion for the worked example.

**Example**

```python
from collections import defaultdict
from functools import lru_cache

HORIZON = 10  # weekly buckets 1..10

# Single-level BOM: parent -> {component: quantity per parent}
BOM = {
    "A": {"B": 1, "C": 2},
    "B": {"C": 2, "D": 1},
    "C": {"E": 3},
    "D": {},
    "E": {},
}

# Item master planning parameters
ITEMS = {
    "A": {"lead_time": 1, "on_hand": 0,   "sched_receipts": {}},
    "B": {"lead_time": 2, "on_hand": 20,  "sched_receipts": {}},
    "C": {"lead_time": 1, "on_hand": 50,  "sched_receipts": {2: 40}},
    "D": {"lead_time": 3, "on_hand": 0,   "sched_receipts": {}},
    "E": {"lead_time": 2, "on_hand": 100, "sched_receipts": {}},
}

# Independent demand: item -> {week: quantity}
INDEPENDENT_DEMAND = {"A": {7: 100, 9: 60}}


@lru_cache(maxsize=None)
def low_level_code(item):
    """Deepest BOM level at which the item appears.
    Note: recurses infinitely on circular BOMs; validate BOMs first."""
    parents = [p for p, comps in BOM.items() if item in comps]
    if not parents:
        return 0
    return 1 + max(low_level_code(p) for p in parents)


def run_mrp():
    gross = {i: defaultdict(int) for i in ITEMS}
    for item, demand in INDEPENDENT_DEMAND.items():
        for week, qty in demand.items():
            gross[item][week] += qty

    results = {}
    # Ascending LLC guarantees all gross requirements are accumulated first
    for item in sorted(ITEMS, key=low_level_code):
        params = ITEMS[item]
        poh = params["on_hand"]
        receipts = defaultdict(int)
        releases = defaultdict(int)

        for week in range(1, HORIZON + 1):
            poh += params["sched_receipts"].get(week, 0)
            net = max(0, gross[item][week] - poh)   # safety stock = 0
            if net > 0:                              # lot-for-lot
                receipts[week] += net
                releases[week - params["lead_time"]] += net
                poh += net
            poh -= gross[item][week]

        # Explode planned releases into component gross requirements
        for comp, qty_per in BOM[item].items():
            for week, qty in releases.items():
                # past-due requirements collapse into the first bucket
                gross[comp][max(week, 1)] += qty * qty_per

        results[item] = {
            "llc": low_level_code(item),
            "planned_receipts": dict(sorted(receipts.items())),
            "planned_releases": dict(sorted(releases.items())),
        }
    return results


if __name__ == "__main__":
    for item, r in run_mrp().items():
        print(f"{item} (LLC {r['llc']}): releases = {r['planned_releases']}")
        late = [w for w in r["planned_releases"] if w < 1]
        if late:
            print("  WARNING: past-due releases in weeks", late)
```

**Output**



```
A (LLC 0): releases = {6: 100, 8: 60}
B (LLC 1): releases = {4: 80, 6: 60}
C (LLC 2): releases = {3: 70, 5: 320, 7: 120}
D (LLC 2): releases = {1: 80, 3: 60}
E (LLC 3): releases = {1: 110, 3: 960, 5: 360}
```

This sketch is illustrative. Production MRP engines additionally handle safety stock, lot-sizing rules, calendars, scrap and yield, phantoms, effectivity, alternates, time fences, and multi-plant structures. Exact behavior varies by ERP product and configuration.

### MRP Outputs and Exception Management

**Primary outputs**

- **Planned orders:** suggested production or purchase orders, not yet committed.
- **Order release recommendations:** which planned orders have reached their release date.
- **Action (exception) messages:** advice on existing open orders.
- **Pegging data:** links from each requirement back to its source demand.

**Common action messages**

| Message | Meaning |
| --- | --- |
| Release | The planned order's release date has arrived |
| Reschedule in (expedite) | An open order is due later than needed |
| Reschedule out (de-expedite) | An open order is due earlier than needed |
| Cancel | An open order is no longer required |
| Past due | A required release date is earlier than the current date |

**Pegging**

- **Single-level pegging** links a component requirement to the immediate parent order.
- **Multilevel (full) pegging** traces through every level to the originating customer order or forecast. It supports shortage prioritization and order-to-customer allocation.

### Run Modes and Time Fences

**Run modes**

- **Regenerative:** recompute all items from the full demand and BOM data. It is thorough but computationally heavy, so it runs periodically.
- **Net change:** recompute only items affected by changes since the last run. It is faster but can propagate errors if not occasionally followed by a regenerative run.

Some ERP products also offer in-memory, database-resident MRP runs that process large volumes quickly. For example, SAP S/4HANA provides MRP Live. Feature names and details vary by version.

**Time fences**

- **Demand time fence:** within this window, the system typically ignores forecasts and plans against firm customer orders, protecting short-term stability.
- **Planning time fence:** within this window, the system does not automatically create or reschedule planned orders. The planner must intervene, which protects the schedule from nervous changes.
- **Firm planned orders:** a planner flag that locks a planned order's quantity and date against automatic changes by subsequent MRP runs.

### MRP Across Tiered Supply Structures

#### BOM Level Versus Supplier Tier

The two concepts are often confused.

| Concept | Definition |
| --- | --- |
| BOM level | Depth of an item within the product structure of one planning entity |
| Supplier tier | Organizational and contractual distance from the OEM (Tier-1 supplies the OEM directly, Tier-2 supplies Tier-1, and so on) |

A purchased component at the OEM's BOM level 1 is typically supplied by a Tier-1 supplier. That supplier runs its own MRP on its own BOM, whose purchased components become demand on Tier-2 suppliers, and so on.

#### Demand Signal Propagation

```mermaid
flowchart LR
    CUST["End customer demand"] -->|"orders and forecasts"| OEM["OEM: MPS and MRP"]
    OEM -->|"planned releases shared as supply schedule"| T1["Tier-1 supplier: MRP"]
    T1 -->|"derived dependent demand"| T2["Tier-2 supplier: MRP"]
    T2 -->|"derived dependent demand"| T3["Tier-3 supplier: MRP"]
    T3 ==>|"materials"| T2
    T2 ==>|"components"| T1
    T1 ==>|"modules and parts"| OEM
```

Planned order releases for purchased items at one tier become the schedule signals that the next tier receives. From the receiving supplier's viewpoint, these releases arrive as **independent demand**, even though they are derived from the buyer's dependent demand. That reclassification is a source of distortion.

**Common electronic mechanisms** for transmitting these signals include:

- Planning schedule releases (EDI 830 in ANSI X12).
- Shipping schedules (EDI 862).
- Purchase orders (EDI 850).
- Advance ship notices (EDI 856).

Equivalent formats exist in other standards (for example EDIFACT, or API-based exchanges).

#### Amplification and the Bullwhip Effect

The **bullwhip effect** is the increase in order-quantity variability as signals move upstream, commonly quantified as:

$$BWE = \frac{Var(O)}{Var(D)}$$

where $O$ is the order stream placed on the upstream tier and $D$ is the demand stream received from downstream. A value above 1 indicates amplification.

MRP contributes to this amplification because of the following mechanics, visible in the worked example:

- **Consolidation:** week 5's release of 320 units of C (and the resulting 960 units of E) combines two independent demand sources into a single period.
- **Lot sizing and lead-time offsetting:** each level shifts and reshapes the timing.
- **Netting against stock:** on-hand inventory and scheduled receipts absorb or delay requirements at some levels and not others.
- **Planner overrides, safety stock, and time-fence behavior** layered on top.

In the example, an end-item demand of 160 units of A produces component release patterns in which a single week (week 3) requires 960 units of E.

#### Mitigation Practices

- Share planned releases and forecasts upstream in frozen, firm, and forecast horizons. The conventions for these zones are agreed contractually.
- Use shared visibility of end-customer demand (POS or consumption data) so that upstream tiers can plan from the original signal.
- Reduce lead-time inflation and safety lead-time padding through reliable supplier performance.
- Apply vendor-managed inventory (VMI) or consignment where appropriate.
- Smooth order releases with order-point or periodic review where the structure permits.
- Align time buckets and calendars across tiers so that signals do not shift artificially.

### Data Integrity, Limitations, and Pitfalls

**Data accuracy dependencies**

MRP output quality tracks input quality. Organizations commonly pursue very high accuracy for BOMs and inventory records (frequently cited targets are in the high 90s as a percentage), though suitable thresholds differ by industry and organization.

| Data Element | Typical Failure | Effect |
| --- | --- | --- |
| BOM | Missing component, wrong quantity, stale revision | Shortages or excess purchases |
| Lead time | Padded or outdated values | Early orders and inflated work-in-process, or late orders |
| Inventory records | Unrecorded scrap, miscounts | False availability or false shortage |
| Scheduled receipts | Wrong due date | Misleading netting |
| Low-level code | Not recalculated after structure change | Double netting or incorrect timing |

**Classic limitations**

- **Infinite capacity assumption:** MRP generates planned orders without checking resource feasibility. Capacity planning is a separate step.
- **Fixed lead times:** real lead times vary with load. Constant values can be optimistic or conservative.
- **Nervousness:** small changes at upper levels produce large changes in lower-level plans. Mitigations include time fences, firm planned orders, change thresholds, and stable lot sizing.
- **Garbage in, garbage out:** the logic is exact but unforgiving of master data errors.
- **Circular BOMs:** a component that directly or indirectly contains itself causes explosion to fail or loop. BOM validation should reject cycles.

### Extensions and Alternatives

- **Closed-loop MRP:** adds capacity planning and feedback from execution to planning.
- **MRP II (Manufacturing Resource Planning):** extends MRP into financial planning, simulation, and Sales and Operations Planning.
- **Enterprise Resource Planning (ERP):** integrates MRP with finance, procurement, and order management in a shared data platform.
- **Advanced Planning and Scheduling (APS):** adds finite-capacity scheduling and constraint-based optimization.
- **Distribution Requirements Planning (DRP):** applies MRP logic to distribution networks, using a network of stocking locations instead of a BOM.
- **Demand Driven MRP (DDMRP):** uses decoupling points, strategic buffers, and net-flow-based replenishment to limit the propagation of variability through the BOM.

**Key Points**

- MRP converts independent demand into time-phased dependent demand by gross-to-net calculation, lot sizing, lead-time offsetting, and BOM explosion.
- Low-level coding is essential when items appear at multiple BOM levels. It guarantees that each item is netted only after all of its demand has been accumulated.
- Cumulative lead time defines the minimum advance horizon for building an item from raw materials.
- Lot-sizing choices at one level directly shape component demand at the levels below.
- In tiered supply structures, each tier runs its own MRP and receives the previous tier's planned releases as demand signals. Consolidation, timing shifts, and lot sizing can amplify variability upstream.
- MRP quality is bounded by BOM, inventory, and lead-time data accuracy.

**Conclusion**

Materials Requirements Planning and multilevel BOM explosion form the calculation core of dependent-demand planning. The method is deterministic: netting against inventory, applying lot sizing, offsetting by lead time, and exploding through the BOM in low-level-code order produce a consistent time-phased plan from a master schedule. In a multi-tier supply network, the same logic runs repeatedly at each tier. The value of the plan therefore depends on accurate master data, realistic lead times, and signal-sharing practices that limit amplification as demand passes from one tier to the next.

**Related Topics**

- Master Production Schedule development and time-fence policy
- Sales and Operations Planning and demand-signal alignment
- Rough-cut and detailed capacity requirements planning
- Lot-sizing optimization (Wagner-Whitin, Silver-Meal, Part-Period Balancing)
- Safety stock and safety lead-time strategies
- Distribution Requirements Planning and multi-echelon inventory
- Demand Driven MRP and buffer positioning
- Supplier schedule collaboration (EDI 830/862, VMI, CPFR)
- Bullwhip effect measurement and mitigation
- BOM configuration management and Engineering Change Order control
- Multilevel pegging and exception-based planning workflows