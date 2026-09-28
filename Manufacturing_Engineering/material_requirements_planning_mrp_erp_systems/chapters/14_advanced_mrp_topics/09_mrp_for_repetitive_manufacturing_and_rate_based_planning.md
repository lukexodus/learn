## MRP for Repetitive Manufacturing and Rate Based Planning


### Overview

**Repetitive manufacturing** is a production mode in which the same or very similar products are made continuously, in high volume, on dedicated production lines or flow cells, with stable routings and short, uniform cycle times. Examples include consumer electronics, automotive components, packaging, appliances, FMCG, and semiconductor back-end lines.

**Rate-based planning** (also called *rate-based scheduling* or *flow scheduling*) replaces discrete, lot-based production orders with a **production rate** (units per time period) assigned to a **line** over a **time interval**. Planning answers the question "how many units per day/shift does this line run over the next N weeks?" rather than "when does lot 4711 start and finish?"

Classic discrete MRP assumes that supply is expressed as individual orders with start and finish dates, each order having its own cost collector, routing, and confirmation. In repetitive environments this creates heavy administrative overhead:

- Thousands of short-lived production orders per week.
- Frequent partial confirmations and backflush corrections.
- Order-level costing that adds little information because every unit costs approximately the same.
- Planning reacts poorly to smooth, continuous flow; lot-based rounding creates artificial peaks.

**Key Points**

- Repetitive manufacturing plans and reports at the **line, product, and period** level, using **run schedule quantities** or **rate-based production plans** instead of one order per lot.
- Component supply is driven by the **rate**, supported by **pull replenishment** (Kanban, JIT calls, consignment) rather than order-by-order material staging.
- Cost is collected on a **product cost collector** (per material, line, and period) and settled periodically instead of per order.
- Terminology and behavior vary by ERP (SAP Repetitive Manufacturing REM, Oracle Flow Manufacturing/Lean Manufacturing, Dynamics 365 lean manufacturing/production flows, Infor, IFS, Odoo). Verify exact behavior against vendor documentation and release.

---

### Discrete MRP vs. Repetitive / Rate-Based Planning

| Aspect | Discrete (lot-based) MRP | Repetitive / Rate-Based Planning |
| --- | --- | --- |
| Supply element | Production order (lot with start/finish) | Run schedule quantity or line rate over a date range |
| Planning unit | Order | Line × product × period |
| Lot sizing | Explicit (EOQ, fixed, lot-for-lot) | Implicit (continuous rate; small or no lots) |
| Confirmation | Per order operation | Backflush at line/reporting point, in aggregate |
| Costing | Order-level cost collector | Product cost collector per period |
| Material staging | Order-specific picking/kitting | Pull, supermarket, line-side replenishment |
| Typical volume | Low to medium, higher variety | High volume, low variety |
| Flexibility to change mix | High per order | Limited by line balance and changeover |
| Scheduling detail | Operation-level, finite or infinite | Rate and takt-driven, line-level |

---

### Core Concepts

#### 1. Production Line and Line Capacity

A **production line** is a sequence of work centers (or a flow of stations) that produces one or more products with a common routing. Line capacity is generally expressed as a rate.

**Takt time** is the time available divided by customer demand:

$$T_{takt} = \frac{T_{available}}{D_{period}}$$

where $T_{available}$ is the net production time in the period and $D_{period}$ is the demand in the same period.

**Required line rate** for a period:

$$R_{req} = \frac{D_{period}}{T_{available}} = \frac{1}{T_{takt}}$$

The line's **maximum rate** is governed by the **bottleneck station** cycle time $CT_{max}$:

$$R_{max} = \frac{1}{CT_{max}}$$

The line is feasible for the demand only if $R_{req} \le R_{max}$ (accounting for utilization losses).

**Effective rate with availability and efficiency losses:**

$$R_{eff} = R_{max} \times A \times P \times Q$$

where $A$ is availability, $P$ is performance efficiency, and $Q$ is quality yield (the components of OEE).

**Example**

| Parameter | Value |
| --- | --- |
| Available time per shift | 450 min |
| Shifts per day | 2 |
| Daily demand | 1,800 units |
| Takt time | $\frac{900}{1800} = 0.5$ min/unit (30 s) |
| Bottleneck cycle time | 0.4 min/unit |
| Max rate | 2.5 units/min (150 units/h) |
| OEE | 85% |
| Effective rate | 127.5 units/h |

With 15 productive hours per day (two 450-min shifts), effective output is about $127.5 \times 15 = 1{,}912$ units/day, which covers the 1,800 units of demand with roughly 6% headroom.

#### 2. Run Schedule Quantity (RSQ)

A **run schedule quantity** (RSQ) is a planned quantity for a product on a line over a defined period. It plays the role of the production order in repetitive manufacturing but without individual order-level tracking.

| Attribute | Description |
| --- | --- |
| Material | Finished or semi-finished product |
| Production line | The line that runs the product |
| Period/date range | Start and end of the run |
| Quantity/rate | Planned quantity or rate per period |
| Version | Production version (BOM and routing combination) |
| Status | Planned, released, closed |

#### 3. Planning Table (Line-Loading View)

A **planning table** (or *line loading board*) displays the sequence of products on a line across time buckets with load and capacity indicators. Planners adjust quantities per period rather than editing individual orders.

| Product | Mon | Tue | Wed | Thu | Fri | Total |
| --- | --- | --- | --- | --- | --- | --- |
| Model A | 800 | 800 | 400 | 0 | 0 | 2,000 |
| Model B | 0 | 0 | 400 | 800 | 800 | 2,000 |
| **Daily total** | 800 | 800 | 800 | 800 | 800 | 4,000 |
| **Capacity** | 900 | 900 | 900 | 900 | 900 | 4,500 |
| **Utilization** | 89% | 89% | 89% | 89% | 89% | 89% |

Note the changeover on Wednesday: mixed production reduces the effective capacity of that day unless changeover time is modeled explicitly.

#### 4. Product Cost Collector

Instead of collecting costs on each production order, a **product cost collector** (PCC) accumulates costs for a material-line-version combination over a period (typically a month). At period close:

$$C_{unit,actual} = \frac{C_{material} + C_{labor} + C_{overhead}}{Q_{yield}}$$

where $Q_{yield}$ is the total good quantity produced in the period. Variance is computed against standard cost and settled to variance accounts or inventory.

---

### Planning Workflow

```mermaid
flowchart TD
    A[Demand: forecast and sales orders] --> B[MPS / rate-based master plan]
    B --> C[MRP run: net requirements for finished product]
    C --> D[Planned run schedule quantities on lines]
    D --> E[Line loading and capacity check via planning table]
    E --> F{Overloaded?}
    F -- Yes --> G[Level load: shift volume, add shifts, change sequence]
    G --> E
    F -- No --> H[Release run schedule]
    H --> I[Dependent requirements for components at line rate]
    I --> J[Pull replenishment: Kanban / JIT / supplier schedules]
    J --> K[Production and reporting points]
    K --> L[Backflush confirmations]
    L --> M[Period-end costing and settlement]
```

**Steps**

1. **Demand and master plan:** Aggregate forecast and customer orders into a rate-based master plan by line and period.
2. **MRP netting:** Net finished-product requirements against stock and open supply; unlike discrete MRP, planned supply is expressed as line rates or run schedule quantities.
3. **Line loading:** Compare required rate to line capacity in the planning table; level the load across periods to maintain smooth flow.
4. **Release:** Release the run schedule; the system creates dependent requirements for components at the appropriate consumption points on the line.
5. **Component supply:** Components are replenished through pull signals, supplier scheduling agreements, or consignment stock rather than order-specific picking.
6. **Execution and reporting:** Production is reported at defined reporting points, and component consumption is backflushed automatically.
7. **Costing and closing:** Costs accumulate on the product cost collector; period-end settlement and variance analysis follow.

---

### Rate-Based Planning Mathematics

#### Rate and Quantity Relationship

Planned quantity over an interval of $n$ working days at daily rate $r$:

$$Q_{plan} = r \times n$$

Time to produce a quantity $Q$ at rate $r$ (hours per unit-rate basis $r_h$ in units/hour):

$$T_{prod} = \frac{Q}{r_h}$$

#### Component Requirement at Rate

If the finished good runs at rate $r_{FG}$ and component $c$ has BOM quantity $q_c$ per unit and scrap factor $s_c$:

$$r_c = r_{FG} \times q_c \times (1 + s_c)$$

**Example**

| Item | BOM Qty/Unit | Scrap | FG Rate (units/day) | Component Rate (per day) |
| --- | --- | --- | --- | --- |
| Screw M4 | 8 | 1% | 1,800 | $1800 \times 8 \times 1.01 = 14{,}544$ |
| PCB | 1 | 0.5% | 1,800 | $1800 \times 1 \times 1.005 = 1{,}809$ |
| Housing | 1 | 0% | 1,800 | 1,800 |

#### Level Loading (Heijunka) Target

To smooth production across periods, target rate is the average demand over a leveling horizon of $H$ periods:

$$r_{level} = \frac{\sum_{t=1}^{H} D_t}{H}$$

Inventory buffer needed to absorb demand variation while producing at the level rate can be evaluated by cumulative difference:

$$B_t = \sum_{i=1}^{t} (r_{level} - D_i), \qquad B_{req} = -\min_t B_t$$

where a negative cumulative balance means demand has run ahead of production and a stock buffer is needed.

**Example**

| Day | Demand | Level Rate (1,000) | Daily Diff | Cumulative $B_t$ |
| --- | --- | --- | --- | --- |
| 1 | 1,200 | 1,000 | -200 | -200 |
| 2 | 900 | 1,000 | +100 | -100 |
| 3 | 1,100 | 1,000 | -100 | -200 |
| 4 | 800 | 1,000 | +200 | 0 |
| 5 | 1,000 | 1,000 | 0 | 0 |

The minimum cumulative value is -200, so a buffer stock of 200 units is required to run at the level rate without shortages.

#### Kanban Card Calculation

For pull replenishment of a component with daily consumption $d$, replenishment lead time $L$ (days), safety factor $\alpha$, and container size $C$:

$$N_{kanban} = \left\lceil \frac{d \times L \times (1 + \alpha)}{C} \right\rceil$$

**Example:** $d = 1{,}800$ units/day, $L = 0.5$ day, $\alpha = 0.10$, $C = 100$:

$$N_{kanban} = \left\lceil \frac{1800 \times 0.5 \times 1.10}{100} \right\rceil = \lceil 9.9 \rceil = 10$$



---

### Line Balancing

Rate-based planning depends on a balanced line. Poor balance creates a bottleneck that governs the actual rate.

**Line efficiency (balance efficiency):**

$$E_{balance} = \frac{\sum_{i=1}^{n} T_i}{n \times CT_{max}}$$

where $T_i$ is the work content at station $i$, $n$ is the number of stations, and $CT_{max}$ is the longest station time.

**Balance delay:**

$$D_{balance} = 1 - E_{balance}$$

**Example**

| Station | Work Content (s) |
| --- | --- |
| 1 | 28 |
| 2 | 30 |
| 3 | 24 |
| 4 | 29 |
| 5 | 22 |

Sum of work content is $133$ s, $n = 5$, $CT_{max} = 30$ s:

$$E_{balance} = \frac{133}{5 \times 30} = 0.887 \;(88.7\%)$$

```mermaid
flowchart LR
    S1["Station 1: 28 s"] --> S2["Station 2: 30 s (bottleneck)"]
    S2 --> S3["Station 3: 24 s"]
    S3 --> S4["Station 4: 29 s"]
    S4 --> S5["Station 5: 22 s"]
    S5 --> OUT[Finished unit]
```

---

### Mixed-Model Sequencing

Many repetitive lines build multiple variants on the same line. Sequencing controls the order of variants to keep component consumption and line load smooth.

A common heuristic (Goal Chasing / Toyota-style) minimizes the deviation between actual cumulative production of each model and its ideal proportional share. For model $j$ with demand share $p_j$ and cumulative production $x_{j,k}$ after $k$ units:

$$\min \sum_{k=1}^{N} \sum_{j} \left( x_{j,k} - k \, p_j \right)^2$$

**Example: 5 units of A, 3 of B, 2 of C in a 10-unit cycle**

| Position | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Model | A | B | A | C | A | B | A | C | A | B |

The pattern distributes each model as evenly as possible, avoiding runs like AAAAA BBB CC that spike component usage.

---

### Data Model Sketch

```sql
-- Illustrative relational model for rate-based repetitive planning (not vendor-specific)
CREATE TABLE production_line (
    line_id        VARCHAR(20) PRIMARY KEY,
    plant_id       VARCHAR(10) NOT NULL,
    description    VARCHAR(100),
    max_rate_uph   NUMERIC(12,3) NOT NULL,   -- units per hour
    oee_target     NUMERIC(5,4) NOT NULL
);

CREATE TABLE line_product_assignment (
    line_id        VARCHAR(20) REFERENCES production_line(line_id),
    item_id        VARCHAR(40) NOT NULL,
    rate_uph       NUMERIC(12,3) NOT NULL,   -- product-specific standard rate
    changeover_min NUMERIC(8,2) DEFAULT 0,
    PRIMARY KEY (line_id, item_id)
);

CREATE TABLE run_schedule (
    rs_id          BIGINT PRIMARY KEY,
    line_id        VARCHAR(20) NOT NULL REFERENCES production_line(line_id),
    item_id        VARCHAR(40) NOT NULL,
    start_date     DATE NOT NULL,
    end_date       DATE NOT NULL,
    planned_qty    NUMERIC(14,3) NOT NULL,
    status         VARCHAR(10) NOT NULL CHECK (status IN ('PLANNED','RELEASED','CLOSED'))
);

-- Line load per day vs. capacity
SELECT rs.line_id,
       d.calendar_date,
       SUM(rs.planned_qty / NULLIF((rs.end_date - rs.start_date + 1), 0)) AS daily_qty,
       pl.max_rate_uph * :hours_per_day * pl.oee_target                   AS daily_capacity
FROM run_schedule rs
JOIN production_line pl ON pl.line_id = rs.line_id
JOIN calendar d ON d.calendar_date BETWEEN rs.start_date AND rs.end_date
GROUP BY rs.line_id, d.calendar_date, pl.max_rate_uph, pl.oee_target;
```

---

### Line Loading and Leveling Algorithm (Python)

The following simplified sketch distributes demand across days at a leveled rate and checks the result against capacity.

```python
from dataclasses import dataclass
from typing import List

@dataclass
class DayPlan:
    day: int
    demand: float
    produced: float = 0.0
    buffer_end: float = 0.0

def level_load(demand: List[float], capacity_per_day: float, opening_stock: float = 0.0):
    """Level production at the average demand rate; report buffer and capacity check."""
    horizon = len(demand)
    level_rate = sum(demand) / horizon
    if level_rate > capacity_per_day:
        raise ValueError(f"Level rate {level_rate:.1f} exceeds capacity {capacity_per_day:.1f}")

    plans, stock = [], opening_stock
    for i, d in enumerate(demand, start=1):
        stock += level_rate - d
        plans.append(DayPlan(day=i, demand=d, produced=level_rate, buffer_end=stock))
    min_stock = min(p.buffer_end for p in plans)
    required_opening = max(0.0, -min_stock + opening_stock)
    return plans, level_rate, required_opening

demand = [1200, 900, 1100, 800, 1000]
plans, rate, needed = level_load(demand, capacity_per_day=1150, opening_stock=0)

print(f"Level rate: {rate:.0f} units/day")
for p in plans:
    print(f"Day {p.day}: demand={p.demand:.0f} produced={p.produced:.0f} stock_end={p.buffer_end:.0f}")
print(f"Minimum opening stock required: {needed:.0f}")
```

**Output**

```text
Level rate: 1000 units/day
Day 1: demand=1200 produced=1000 stock_end=-200
Day 2: demand=900 produced=1000 stock_end=-100
Day 3: demand=1100 produced=1000 stock_end=-200
Day 4: demand=800 produced=1000 stock_end=0
Day 5: demand=1000 produced=1000 stock_end=0
Minimum opening stock required: 200
```

Negative end-of-day stock indicates unmet demand unless an opening buffer of at least 200 units exists. This matches the cumulative-buffer calculation shown earlier.

---

### Backflushing and Reporting Points

**Backflush** posts component consumption automatically when finished output is reported, using BOM quantities and scrap assumptions instead of manual issues.

| Reporting Point Type | Description | Trade-off |
| --- | --- | --- |
| Finished-goods reporting point | Consume all components when the final product is reported | Simple; delayed visibility of WIP |
| Intermediate reporting point | Consume components at specific line stages | Better WIP accuracy; more transactions |
| Time-based backflush | Periodic posting based on line rate and elapsed time | Low effort; depends on rate accuracy |

Backflush consumption for component $c$ after reporting $Q_{good}$ good units and $Q_{scrap}$ scrap units:

$$Q_{consume,c} = q_c \times (Q_{good} + Q_{scrap})$$

**Key Points**

- Backflush accuracy depends on BOM accuracy, yield assumptions, and disciplined reporting.
- Inventory record errors accumulate silently if scrap and rework are not reported; periodic cycle counts at line-side and supermarket locations are essential.
- Some systems support **reversal of reported quantities** and **correction of backflush** for adjustments.

---

### Component Supply in Repetitive Environments

```mermaid
flowchart LR
    SUP[Supplier] -->|Scheduling agreement / JIT call| DC[Receiving dock]
    DC --> SM[Supermarket / line-side buffer]
    SM -->|Kanban card released| LINE[Production line]
    LINE -->|Backflush at reporting point| ERP[ERP inventory update]
    ERP -->|Rate-based requirement| SUP
    LINE -->|Empty container signal| SM
```

| Replenishment Method | Trigger | Best For |
| --- | --- | --- |
| **Kanban (pull)** | Consumed container/card | Stable, high-runner components |
| **JIT/JIS call-off** | Line rate or sequence signal | Bulky, variant-specific parts (seats, bumpers) |
| **Scheduling agreement** | MRP rate-based forecast | Regular supplier shipments |
| **Consignment / VMI** | Consumption at line | Supplier-owned stock at the plant |
| **Min-max replenishment** | Stock at reorder point | Low-value C-class items |

---

### Capacity Planning and Scheduling

Repetitive capacity planning is usually rate- and time-bucket-based, not operation-level.

**Line utilization:**

$$U_{line} = \frac{\sum_{i} (Q_i / r_i) + \sum_{i} CO_i}{T_{available}}$$

where $Q_i$ is quantity of product $i$, $r_i$ its standard rate, and $CO_i$ the changeover time for switching to product $i$.

**Example**

| Product | Qty | Rate (units/h) | Run Time (h) | Changeover (h) |
| --- | --- | --- | --- | --- |
| A | 900 | 150 | 6.0 | 0.5 |
| B | 600 | 120 | 5.0 | 0.5 |
| C | 300 | 100 | 3.0 | 1.0 |
| **Total** | 1,800 |  | 14.0 | 2.0 |

Total time required is $14 + 2 = 16$ h against, say, 15 h available, giving $U_{line} = 16 / 15 = 106.7\%$. The line is overloaded and the plan must be leveled, extended with overtime, or shifted to another line.

**Overload responses**

| Action | Effect | Consideration |
| --- | --- | --- |
| Extend shift/overtime | Increases $T_{available}$ | Cost and labor rules |
| Shift volume to adjacent period | Reduces peak load | Inventory or lateness impact |
| Move product to another line | Balances load | Line qualification, cost differences |
| Reduce changeovers via sequencing | Frees time | May increase inventory of certain models |
| Reduce cycle time (engineering) | Raises rate | Capital and validation effort |

---

### Costing and Settlement

```mermaid
flowchart TD
    A[Component backflush] --> PCC[Product cost collector]
    B[Activity confirmation: labor and machine] --> PCC
    C[Overhead allocation] --> PCC
    PCC --> D[Period close]
    D --> E[Compare to standard: material, price, usage, efficiency variances]
    E --> F[Settlement to inventory / variance accounts / COGS]
```

Period-end unit cost and variance:

$$C_{actual,unit} = \frac{C_{PCC}}{Q_{good}}$$



$$V_{total} = C_{PCC} - Q_{good} \times C_{standard,unit}$$

**Example:** Standard unit cost is 40.00, produced good quantity is 38,000, and the cost collector accumulated 1,562,000.

$$C_{actual,unit} = \frac{1{,}562{,}000}{38{,}000} = 41.11$$



$$V_{total} = 1{,}562{,}000 - 38{,}000 \times 40.00 = 42{,}000 \text{ (unfavorable)}$$

Work in process at period end can be calculated from partially completed units using equivalent-unit methods, and WIP handling differs by system configuration.

---

### ERP Implementation Patterns

| System | Typical Mechanism | Notes |
| --- | --- | --- |
| SAP ERP / S/4HANA | Repetitive Manufacturing (REM): production versions, production lines, planning table, run schedule quantities, product cost collector, REM backflush; planning strategy and repetitive manufacturing indicator on material master | Behavior and available transactions depend on release; verify in your system |
| Oracle EBS / Fusion | Flow Manufacturing / Lean Manufacturing: production lines, line rates, flow schedules, mixed-model map, kanban, line scheduling workbench | Naming and modules vary by version |
| Microsoft Dynamics 365 SCM | Lean manufacturing: production flows, activities, kanban rules, flow-based backflush and cost accounting | Production flow versioning and kanban rule configuration determine behavior |
| Infor / IFS / QAD | Repetitive or rate-based production modules with line scheduling and backflush | Depth varies by module |
| Odoo | Standard manufacturing orders with work centers; repetitive behavior typically approximated with planned orders and Kanban-like replenishment rules | Limited native rate-based planning [Inference] |

[Unverified] Specific transaction names, table names, and module labels commonly cited for each vendor can change between releases. Confirm against current vendor documentation before implementation.

---

### Implementation Guidance

**Master data prerequisites**

- Materials flagged for repetitive manufacturing (or the equivalent rate-based indicator) with valid production versions.
- Accurate BOMs with realistic scrap and yield assumptions, since backflush relies on them.
- Line definitions with rates, capacity, and available time calendars.
- Routings or line-specific process descriptions with reporting points identified.
- Cost collector and settlement configuration aligned with finance.

**Configuration checklist**

1. Select products that qualify: stable demand, standardized routing, high volume.
2. Define lines and their capacity in units per time period, including changeover times.
3. Configure MRP to generate run schedule quantities (or rate-based planned supply) instead of discrete orders.
4. Establish reporting points and backflush rules; set up correction and reversal processes.
5. Configure pull replenishment (Kanban, JIT, scheduling agreements) for high-runner components.
6. Set up period costing, variance categories, and settlement rules.
7. Implement exception reporting: line overload, negative stock due to backflush, missing reporting.

**Testing scenarios**

| Scenario | Expected Result |
| --- | --- |
| Line load exceeds capacity in a week | Planning table shows overload; leveling options available |
| Backflush with scrap reported | Component consumption reflects good plus scrap quantity |
| Reported quantity reversed | Component consumption and finished stock reverse correctly |
| Product changeover on mixed line | Changeover time reduces effective capacity |
| Period close with incomplete units | WIP calculated and variances posted per configuration |
| Supplier delay affects component | Rate-based requirements highlight coverage gap by day |

---

### Performance and Data Governance Considerations

- **Transaction volume:** Backflush at every reporting point can generate very large numbers of material documents; aggregation or periodic backflush can reduce load, at the cost of timeliness [Inference].
- **Inventory accuracy:** Backflush shifts the burden from issue transactions to BOM and yield accuracy; inaccurate scrap assumptions produce phantom inventory.
- **Master data ownership:** Production versions, line rates, and reporting points require joint ownership by planning, production engineering, and cost accounting.
- **Change control:** BOM and rate changes must respect effectivity dates so that run schedules and backflush use the correct version.
- **Auditability:** Retain history of rate changes, run schedule adjustments, and backflush corrections to support cost and quality investigations.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Applying repetitive planning to low-volume or highly variable products | Poor line utilization, excessive changeovers | Use discrete MRP for low-volume or engineered items |
| Ignoring changeover time in line capacity | Overloaded plans that cannot be executed | Model changeover explicitly in the planning table |
| Inaccurate BOM scrap/yield | Phantom stock, negative inventory, false shortages | Regular yield audits and cycle counts |
| Unbalanced line | Bottleneck limits real rate below plan | Line balancing studies; rate based on bottleneck |
| No leveling (heijunka) | Peaks and troughs in demand for components and labor | Level the master plan across a horizon |
| Backflush without disciplined reporting | Inventory divergence from reality | Enforce reporting at defined points; periodic reconciliation |
| Weak supplier alignment | Line stoppages from component shortages | Share rate-based forecasts, use scheduling agreements and Kanban |
| Costing at order level in a flow environment | Administrative overhead with little information gain | Use product cost collectors and period settlement |

---

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Overall Equipment Effectiveness (OEE) | Availability × Performance × Quality |
| Schedule adherence | % of planned quantity produced in the period |
| Line utilization | Load time divided by available time |
| Changeover time ratio | Changeover hours divided by total scheduled hours |
| First-pass yield | Good units on first attempt divided by units started |
| Inventory accuracy (line-side) | % of locations within tolerance at cycle count |
| Kanban stockout frequency | Number of empty-card or line-stop events per period |
| Cost variance | Actual vs. standard cost per unit |

OEE:

$$OEE = A \times P \times Q$$

Schedule adherence:

$$Adherence = \frac{Q_{produced}}{Q_{planned}} \times 100\%$$



---

### Conclusion

MRP for repetitive manufacturing replaces order-by-order control with **rate-based, line-oriented planning**: production is expressed as a rate or run schedule quantity per line and period, components are replenished through **pull mechanisms**, consumption is recorded through **backflush**, and costs accumulate on **period-based product cost collectors**. The approach reduces transaction volume and supports smooth, level flow, but it depends on **balanced lines**, **accurate BOMs and yields**, **disciplined reporting**, and **effective leveling**. Because vendors implement these concepts differently, map the conceptual model to the target ERP's production line, planning table, backflush, and costing structures before configuration, and reserve discrete MRP for products that do not fit the repetitive profile.

---

### Related Topics

- Lean Manufacturing, Kanban Design, and Supermarket Sizing
- Heijunka (Production Leveling) and Mixed-Model Sequencing
- Line Balancing and Takt-Time Analysis
- Just-in-Time (JIT) and Just-in-Sequence (JIS) Supplier Integration
- Backflush Accounting and Inventory Accuracy Management
- Product Cost Collectors and Period-End Variance Analysis
- Overall Equipment Effectiveness (OEE) and Changeover Reduction (SMED)
- Scheduling Agreements and Supplier Release Management
- Finite Capacity Scheduling vs. Rate-Based Load Leveling
- Hybrid Planning: Combining Discrete and Repetitive Production in One Plant