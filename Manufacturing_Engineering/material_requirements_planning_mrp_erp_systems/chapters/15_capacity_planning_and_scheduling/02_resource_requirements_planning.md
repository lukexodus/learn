## Resource Requirements Planning


### Overview

**Resource Requirements Planning (RRP)** is the **highest-level capacity planning step** in the manufacturing planning and control hierarchy. It translates the aggregate **Production Plan** (produced by Sales & Operations Planning, S&OP) into **long-range requirements for key resources**, such as labor hours, machine hours, floor space, warehouse capacity, tooling, and critical suppliers, so that management can decide whether the plan is feasible **before** committing to detailed schedules.

Where lower-level techniques answer *"Can we build this specific set of orders this week?"*, RRP answers *"Do we have, or can we acquire in time, the resources needed to support this year's aggregate plan?"*

Because many resources (buildings, heavy equipment, skilled workforce, supplier agreements) have **long acquisition lead times**, RRP is the mechanism that surfaces these needs early enough to act.

**Key Points**

- RRP operates at the **product-family (aggregate) level**, in **monthly or quarterly buckets**, over a horizon typically spanning **6 to 36 months** (varies by industry and resource lead times).
- It is the capacity counterpart of the **Production Plan**, just as Rough-Cut Capacity Planning (RCCP) is the counterpart of the **Master Production Schedule (MPS)**, and Capacity Requirements Planning (CRP) is the counterpart of **MRP**.
- Output is **not a schedule**; it is a set of load-versus-capacity profiles that drive decisions such as hiring, capital investment, subcontracting agreements, and plan revisions.
- Terminology follows APICS/ASCM conventions (Resource Requirements Planning, Rough-Cut Capacity Planning, Capacity Requirements Planning). Product-specific ERP naming differs [Unverified: vendor-specific module names].

---

### Position in the Planning Hierarchy

(svg_diagram) Capacity Planning Hierarchy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>(svg_diagram) Capacity Planning Hierarchy</title>
<text x="410" y="24" text-anchor="middle" font-size="16" font-weight="bold">(svg_diagram) Capacity Planning Hierarchy</text>

<rect x="30" y="50" width="330" height="60" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="195" y="76" text-anchor="middle" font-weight="bold">Production Plan (S&amp;OP)</text>
<text x="195" y="96" text-anchor="middle">Product families | months/quarters</text>
<rect x="30" y="140" width="330" height="60" rx="6" fill="#fef7e0" stroke="#f9ab00" />
<text x="195" y="166" text-anchor="middle" font-weight="bold">Master Production Schedule (MPS)</text>
<text x="195" y="186" text-anchor="middle">End items | weeks</text>
<rect x="30" y="230" width="330" height="60" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="195" y="256" text-anchor="middle" font-weight="bold">Material Requirements Planning (MRP)</text>
<text x="195" y="276" text-anchor="middle">Components | days/weeks</text>
<rect x="30" y="320" width="330" height="60" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="195" y="346" text-anchor="middle" font-weight="bold">Shop-Floor Control</text>
<text x="195" y="366" text-anchor="middle">Operations | hours/days</text>

<rect x="460" y="50" width="330" height="60" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="625" y="76" text-anchor="middle" font-weight="bold">Resource Requirements Planning (RRP)</text>
<text x="625" y="96" text-anchor="middle">Long-range key resources</text>
<rect x="460" y="140" width="330" height="60" rx="6" fill="#fef7e0" stroke="#f9ab00" />
<text x="625" y="166" text-anchor="middle" font-weight="bold">Rough-Cut Capacity Planning (RCCP)</text>
<text x="625" y="186" text-anchor="middle">Bottleneck work centers</text>
<rect x="460" y="230" width="330" height="60" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="625" y="256" text-anchor="middle" font-weight="bold">Capacity Requirements Planning (CRP)</text>
<text x="625" y="276" text-anchor="middle">All work centers</text>
<rect x="460" y="320" width="330" height="60" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="625" y="346" text-anchor="middle" font-weight="bold">Input/Output Control, Dispatching</text>
<text x="625" y="366" text-anchor="middle">Daily execution</text>
<line x1="360" y1="80" x2="460" y2="80" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="360" y1="170" x2="460" y2="170" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="360" y1="260" x2="460" y2="260" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="360" y1="350" x2="460" y2="350" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
</svg>

| Planning Level | Demand Side | Capacity Side | Typical Bucket | Typical Horizon |
| --- | --- | --- | --- | --- |
| Strategic / aggregate | Production Plan | **Resource Requirements Planning** | Month / quarter | 6-36 months |
| Master scheduling | MPS | Rough-Cut Capacity Planning | Week | 3-12 months |
| Material planning | MRP | Capacity Requirements Planning | Day / week | Weeks to months |
| Execution | Dispatch list | Input/output control | Day / shift | Days to weeks |

---

### Inputs to RRP

| Input | Description |
| --- | --- |
| **Production Plan** | Aggregate output by product family and period, from S&OP |
| **Bills of Resources (BOR)** or **resource profiles** | Per-unit resource consumption for each product family |
| **Resource availability** | Current capacity of each key resource by period |
| **Planned capacity changes** | Approved hiring, equipment, shift, or facility changes with effective dates |
| **Lead times for acquiring capacity** | Time to hire and train, buy and install equipment, qualify a supplier |
| **Product mix assumptions** | Family-level mix used to compute average resource profiles |
| **Cost data** | Overtime premium, subcontracting cost, capital cost, used to compare options |

---

### Bill of Resources (BOR)

#### Definition

A **Bill of Resources** (also *resource profile* or *bill of capacity*) lists, for **one unit of a product or product family**, the amount of each key resource required. At the family level, it is an **average** weighted by the expected product mix.

#### Formal Representation

Let there be $F$ product families and $R$ resources. Define:

- $b_{r,f}$ = units of resource $r$ required per unit of family $f$ (e.g., labor hours per unit)
- $x_{f,t}$ = planned production of family $f$ in period $t$

Then the **required load** on resource $r$ in period $t$ is:

$$L_{r,t} = \sum_{f=1}^{F} b_{r,f} \cdot x_{f,t}$$

In matrix form, with $\mathbf{B} \in \mathbb{R}^{R \times F}$, $\mathbf{x}_t \in \mathbb{R}^{F}$:

$$\mathbf{L}_t = \mathbf{B}\,\mathbf{x}_t$$

#### Deriving Family-Level Coefficients

For a family with member items $i$ and mix proportions $p_i$ (where $\sum p_i = 1$), the family coefficient is the weighted average of item-level coefficients:

$$b_{r,f} = \sum_{i \in f} p_i \cdot b_{r,i}$$

Item-level $b_{r,i}$ comes from routings and standard times, summed across all operations using resource $r$ over the full BOM (including purchased and manufactured components where relevant):

$$b_{r,i} = \sum_{o \in \text{ops}(i)} \left( t_{\text{run},o} + \frac{t_{\text{setup},o}}{Q_{\text{lot}}} \right) \cdot \mathbb{1}[\text{res}(o) = r]$$

**Key Points**

- The BOR assumes a **stable product mix**. If the actual mix shifts, the aggregate profile becomes inaccurate.
- Setup time is amortized across lot size $Q_{\text{lot}}$; changing lot sizes changes the effective profile.
- A BOR can include **non-labor resources** such as floor space, tooling, cash, or supplier capacity.

---

### Resource Categories

| Category | Examples | Typical Acquisition Lead Time |
| --- | --- | --- |
| **Labor** | Direct labor hours by skill (machinists, assemblers, welders) | Weeks to months (hiring, training, certification) |
| **Machine capacity** | CNC hours, furnace hours, press tonnage | Months to years (capital purchase, installation) |
| **Facilities / space** | Floor area, warehouse pallet positions, cold storage | Months to years |
| **Tooling / fixtures** | Dies, molds, jigs | Weeks to months |
| **Materials / suppliers** | Supplier capacity for critical materials | Months (contracts, qualification) |
| **Financial** | Working capital, capex budget | Budget cycle dependent |
| **Utilities** | Power, compressed air, water treatment | Long, often infrastructure-dependent |

---

### The RRP Calculation Procedure

```mermaid
flowchart TD
    A[Obtain Production Plan by Product Family and Period] --> B[Retrieve or Build Bills of Resources]
    B --> C[Compute Load per Resource per Period: L = B x X]
    C --> D[Determine Available Capacity per Resource per Period]
    D --> E[Compare Load vs Capacity]
    E --> F{Feasible?}
    F -->|Yes| G[Approve Production Plan]
    F -->|No| H[Evaluate Options]
    H --> H1[Adjust Capacity: hire, overtime, equipment, subcontract]
    H --> H2[Adjust Plan: level, shift, reduce volume]
    H1 --> I[Re-run RRP with Revised Assumptions]
    H2 --> I
    I --> E
    G --> J[Release Plan to MPS and Trigger Capacity Actions]
```

#### Step-by-Step

1. **Take the production plan** (units per family per period) from the S&OP process.
2. **Obtain resource profiles** (BOR) for each family, reflecting current routings and expected mix.
3. **Compute load**: multiply plan quantities by BOR coefficients per resource per period.
4. **Establish capacity**: use rated or demonstrated capacity per resource per period, adjusted for approved changes.
5. **Compare**: compute utilization and gaps per resource per period.
6. **Identify constraints**: resources whose load exceeds capacity or approaches an internal threshold.
7. **Generate options**: adjust capacity, adjust the plan, or combine both.
8. **Re-evaluate** until a feasible and economically acceptable plan is found.
9. **Feed back to S&OP** for approval and release to master scheduling.

---

### Capacity Side: Determining Available Resource

For a resource $r$ in period $t$, the **planning capacity** is:

$$C_{r,t} = N_{r,t} \times H_{r,t} \times U_r \times E_r$$

where $N$ = number of units of the resource (machines or people), $H$ = available hours per unit per period, $U$ = utilization factor, and $E$ = efficiency factor. This mirrors the rated-capacity relationship used at lower planning levels, but at RRP the factors are often **coarser and more conservative** because of long horizons and product-mix uncertainty.

**Load-versus-capacity ratio and gap:**

$$\rho_{r,t} = \frac{L_{r,t}}{C_{r,t}}, \qquad G_{r,t} = C_{r,t} - L_{r,t}$$

A negative $G_{r,t}$ (or $\rho > 1$) signals a shortfall to be resolved.

---

### Worked Example

**Scenario**: A manufacturer plans three product families over the next four quarters. Two key resources are analyzed: assembly labor (hours) and CNC machine time (hours).

**Production Plan (units per quarter)**

| Family | Q1 | Q2 | Q3 | Q4 |
| --- | --- | --- | --- | --- |
| Family A | 1,000 | 1,200 | 1,400 | 1,600 |
| Family B | 800 | 800 | 900 | 1,000 |
| Family C | 500 | 600 | 600 | 700 |

**Bill of Resources (hours per unit)**

| Resource | Family A | Family B | Family C |
| --- | --- | --- | --- |
| Assembly labor | 2.0 | 3.0 | 4.5 |
| CNC machine | 1.5 | 0.5 | 2.0 |

**Step 1: Compute load** using $L_{r,t} = \sum_f b_{r,f}\,x_{f,t}$.

Assembly labor, Q1:

$$L_{\text{asm},1} = 2.0(1000) + 3.0(800) + 4.5(500) = 2000 + 2400 + 2250 = 6650 \ \text{h}$$

Assembly labor, Q2:

$$L_{\text{asm},2} = 2.0(1200) + 3.0(800) + 4.5(600) = 2400 + 2400 + 2700 = 7500 \ \text{h}$$

Assembly labor, Q3:

$$L_{\text{asm},3} = 2.0(1400) + 3.0(900) + 4.5(600) = 2800 + 2700 + 2700 = 8200 \ \text{h}$$

Assembly labor, Q4:

$$L_{\text{asm},4} = 2.0(1600) + 3.0(1000) + 4.5(700) = 3200 + 3000 + 3150 = 9350 \ \text{h}$$

CNC machine, Q1:

$$L_{\text{cnc},1} = 1.5(1000) + 0.5(800) + 2.0(500) = 1500 + 400 + 1000 = 2900 \ \text{h}$$

CNC machine, Q2:

$$L_{\text{cnc},2} = 1.5(1200) + 0.5(800) + 2.0(600) = 1800 + 400 + 1200 = 3400 \ \text{h}$$

CNC machine, Q3:

$$L_{\text{cnc},3} = 1.5(1400) + 0.5(900) + 2.0(600) = 2100 + 450 + 1200 = 3750 \ \text{h}$$

CNC machine, Q4:

$$L_{\text{cnc},4} = 1.5(1600) + 0.5(1000) + 2.0(700) = 2400 + 500 + 1400 = 4300 \ \text{h}$$

**Step 2: Determine capacity**

- Assembly: 15 workers × 480 h/quarter (≈ 12 weeks × 40 h) × 0.90 utilization × 0.95 efficiency:

$$C_{\text{asm}} = 15 \times 480 \times 0.90 \times 0.95 = 6156 \ \text{h/quarter}$$

- CNC: 4 machines × 1,000 h/quarter (two shifts, ≈ 12 weeks) × 0.85 utilization × 1.0 efficiency:

$$C_{\text{cnc}} = 4 \times 1000 \times 0.85 \times 1.0 = 3400 \ \text{h/quarter}$$

**Step 3: Compare load and capacity**

| Resource | Metric | Q1 | Q2 | Q3 | Q4 |
| --- | --- | --- | --- | --- | --- |
| Assembly | Load (h) | 6,650 | 7,500 | 8,200 | 9,350 |
| Assembly | Capacity (h) | 6,156 | 6,156 | 6,156 | 6,156 |
| Assembly | $\rho$ | 1.080 | 1.218 | 1.332 | 1.519 |
| Assembly | Gap (h) | −494 | −1,344 | −2,044 | −3,194 |
| CNC | Load (h) | 2,900 | 3,400 | 3,750 | 4,300 |
| CNC | Capacity (h) | 3,400 | 3,400 | 3,400 | 3,400 |
| CNC | $\rho$ | 0.853 | 1.000 | 1.103 | 1.265 |
| CNC | Gap (h) | +500 | 0 | −350 | −900 |

**Output (interpretation)**

- **Assembly labor** is short in every quarter, and the shortfall grows to 3,194 hours by Q4 (about 52% over capacity).
- **CNC** is feasible in Q1-Q2 (Q2 fully loaded with zero slack), then becomes a constraint in Q3-Q4.

**Step 4: Evaluate options for assembly labor**

Additional workers required (Q4 gap) at the same planning factors:

$$\Delta N = \frac{3194}{480 \times 0.90 \times 0.95} = \frac{3194}{410.4} \approx 7.8 \ \text{workers}$$

So roughly **8 additional workers** are needed by Q4, and about 1.2 by Q1 ($494 / 410.4 \approx 1.2$). Because hiring and training may take one to two quarters, action is needed immediately. Alternatives:

| Option | Effect | Considerations |
| --- | --- | --- |
| Hire and train | Permanent capacity | Lead time, training cost, workforce commitment |
| Overtime | Short-term relief | Premium cost, fatigue, limits (often 10-20% of regular hours) |
| Subcontract assembly | Flexible volume | Quality, IP, supplier capacity |
| Add a second shift | Structural capacity | Supervision, facility availability |
| Level or reduce plan | Reduces load | Lost sales, service level impact |
| Process improvement | Lowers $b_{r,f}$ | Engineering effort, uncertain timing |

**Conclusion**

RRP reveals that the aggregate plan is **not feasible** as drafted. The decision cannot wait for MPS or MRP, because the required hiring lead time exceeds the time until the first shortfall.

---

### Code Example: Automating an RRP Check

The following Python sketch computes load, gaps, and required capacity additions from a production plan and a BOR. It is illustrative, not production code.

```python
import numpy as np
import pandas as pd

families = ["A", "B", "C"]
periods  = ["Q1", "Q2", "Q3", "Q4"]
resources = ["Assembly", "CNC"]

# Production plan X: (families x periods)
X = np.array([[1000, 1200, 1400, 1600],
              [ 800,  800,  900, 1000],
              [ 500,  600,  600,  700]], dtype=float)

# Bill of resources B: (resources x families), hours per unit
B = np.array([[2.0, 3.0, 4.5],   # Assembly
              [1.5, 0.5, 2.0]])  # CNC

# Load L = B @ X -> (resources x periods)
L = B @ X

# Planning capacity per period (hours)
cap_asm = 15 * 480 * 0.90 * 0.95
cap_cnc = 4 * 1000 * 0.85 * 1.00
C = np.array([[cap_asm] * 4,
              [cap_cnc] * 4])

rho = L / C
gap = C - L

print("Load (h):\n", pd.DataFrame(L, index=resources, columns=periods).round(1))
print("\nUtilization ratio:\n", pd.DataFrame(rho, index=resources, columns=periods).round(3))
print("\nGap (h):\n", pd.DataFrame(gap, index=resources, columns=periods).round(1))

# Additional assembly workers required per period
hours_per_worker = 480 * 0.90 * 0.95
extra_workers = np.maximum(0, -gap[0]) / hours_per_worker
print("\nExtra assembly workers needed:", np.round(extra_workers, 1))
```

**Output** (abridged)



```
Utilization ratio:
           Q1     Q2     Q3     Q4
Assembly  1.080  1.218  1.332  1.519
CNC       0.853  1.000  1.103  1.265

Extra assembly workers needed: [1.2 3.3 5.0 7.8]
```

---

### Load Profile Visualization

(svg_diagram) Assembly Labor Load vs Capacity

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>(svg_diagram) Assembly Labor Load vs Capacity</title>
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold">(svg_diagram) Assembly Labor Load vs Capacity</text>
<line x1="70" y1="40" x2="70" y2="280" stroke="#333" />
<line x1="70" y1="280" x2="600" y2="280" stroke="#333" />

<text x="60" y="284" text-anchor="end">0</text>

<text x="60" y="224" text-anchor="end">2,500</text>

<text x="60" y="164" text-anchor="end">5,000</text>

<text x="60" y="104" text-anchor="end">7,500</text>

<text x="60" y="52" text-anchor="end">10,000</text>



<rect x="110" y="120.4" width="60" height="159.6" fill="#3367d6" />
<rect x="220" y="100" width="60" height="180" fill="#3367d6" />
<rect x="330" y="83.2" width="60" height="196.8" fill="#3367d6" />
<rect x="440" y="55.6" width="60" height="224.4" fill="#3367d6" />

<line x1="80" y1="132.3" x2="590" y2="132.3" stroke="#d93025" stroke-width="2" stroke-dasharray="6,4" />
<text x="592" y="136" font-size="11" fill="#d93025">Capacity 6,156</text>

<text x="140" y="298" text-anchor="middle">Q1</text>

<text x="250" y="298" text-anchor="middle">Q2</text>

<text x="360" y="298" text-anchor="middle">Q3</text>

<text x="470" y="298" text-anchor="middle">Q4</text>

<rect x="200" y="314" width="14" height="10" fill="#3367d6" />
<text x="220" y="323">Required load (h)</text>
<line x1="340" y1="319" x2="366" y2="319" stroke="#d93025" stroke-width="2" stroke-dasharray="6,4" />
<text x="372" y="323">Available capacity (h)</text>
</svg>

---

### RRP, RCCP, and CRP Compared

| Aspect | **RRP** | **RCCP** | **CRP** |
| --- | --- | --- | --- |
| Source of load | Production Plan (family level) | MPS (end-item level) | MRP planned and open orders |
| Resources examined | Key/long-lead resources (labor, plant, equipment, suppliers) | Critical / bottleneck work centers | All work centers |
| Time bucket | Month / quarter | Week | Day / week |
| Horizon | Long (6-36 months) | Medium (weeks to a year) | Short to medium |
| Load basis | Bill of Resources (family avg.) | Bill of Capacity / resource profile (item) | Routings and lead-time-offset operations |
| Considers WIP and existing orders | Typically no | Typically no | Yes |
| Decisions supported | Capital, hiring, facility, supplier agreements | MPS feasibility, overtime, mix | Load leveling, dispatching, shop schedules |
| Accuracy | Low precision, long-range | Moderate | Highest |

**Key Points**

- RRP is intentionally **coarse**. Precision at this level is spurious because product mix and demand are uncertain.
- Each level **validates** the level above; failures at CRP may indicate that RRP or RCCP assumptions (BOR, mix, factors) need revision.

---

### Handling Product Mix Uncertainty

Because the BOR is a weighted average, mix shifts change the load even if total units are unchanged. A simple sensitivity test recomputes load under alternative mixes.

For a family with two items, 1 and 2, and BOR coefficients $b_1 = 2.0$ h and $b_2 = 6.0$ h:

$$b_f = p\,b_1 + (1-p)\,b_2$$

| Mix $p$ (share of item 1) | $b_f$ (h/unit) |
| --- | --- |
| 0.80 | 2.8 |
| 0.60 | 3.6 |
| 0.40 | 4.4 |

A shift from 80% to 40% of the lighter item raises the family coefficient by about 57% (2.8 to 4.4) with no change in unit volume. Approaches to manage this risk:

- Maintain **separate BORs** for sub-families with distinct resource profiles.
- Run **scenario cases** (low, base, high mix).
- Track **BOR accuracy** against actuals and revise periodically.
- Use **rolling updates** of the BOR whenever routings or engineering standards change.

---

### Cost Trade-offs in Resolving Shortfalls

Options should be compared using an economic lens. For a per-period capacity gap $g$ (hours), consider the cost of each source $j$ with unit cost $k_j$ and availability limit $a_j$:

$$\min \sum_j k_j\, y_j \quad \text{s.t.} \quad \sum_j y_j \ge g,\quad 0 \le y_j \le a_j$$

Illustrative unit costs (assumed for demonstration): regular labor $30/h, overtime $45/h (limit 10% of regular hours), subcontracting $60/h. For a 1,344-hour Q2 gap, the least-cost mix uses the cheapest sources first up to their limits, then more expensive ones. In practice, this becomes a **linear program** or a spreadsheet-based trade-off, and it must consider **fixed costs** (hiring, training, capital) and **lead times**, which pure per-hour comparisons omit.

Note that currency amounts in prose must be escaped in Markdown math environments; here dollar signs are escaped ($) so they render as text.

---

### Data Model in ERP Systems

| Object | Key Fields | Purpose |
| --- | --- | --- |
| **Product family / planning material** | Family ID, description, mix proportions | Aggregation unit for the production plan |
| **Bill of Resources** | Family ID, Resource ID, quantity per unit, unit of measure, validity dates | Load coefficients |
| **Resource master** | Resource ID, type, unit of measure, calendar | Defines key resources |
| **Resource capacity record** | Resource ID, period, available quantity, planning factors | Time-phased capacity |
| **Capacity change plan** | Resource ID, effective date, quantity change, approval status | Planned hires, equipment, shifts |
| **Planning version** | Version ID, scenario description | Supports what-if RRP runs |
| **Load vs capacity result** | Resource, period, load, capacity, $\rho$ | Output for review |

Many ERP systems implement RRP-like functionality through **long-term planning with planning versions**, **rough-cut planning profiles**, or **S&OP capacity views**; the specifics vary widely [Unverified: product-specific implementations].

---

### Governance and Process Integration

- **S&OP cycle**: RRP results are reviewed in the supply review meeting; gaps and proposals go to the executive S&OP meeting for decisions.
- **Ownership**: Typically shared by operations planning, manufacturing, HR (labor), and finance (capital).
- **Frequency**: Monthly with the S&OP cycle; ad hoc reruns for major demand, product, or supplier events.
- **Change control**: Capacity commitments (hiring, capex) require approvals and are documented with version IDs and assumptions.
- **Feedback loop**: Compare planned versus actual resource consumption to recalibrate BORs and planning factors.

---

### Common Pitfalls

- **Ignoring lead times to add capacity**: identifying a shortage that cannot be fixed in time turns RRP into a report of failures rather than a decision tool.
- **Stale or inaccurate BORs**: outdated routings or mix assumptions distort load.
- **Planning at 100% of capacity**: no buffer for variability, breakdowns, or mix shifts.
- **Overlooking non-labor resources**: floor space, tooling, utilities, and supplier capacity often become the binding constraint.
- **Treating RRP output as precise**: results are directional; false precision misleads decisions.
- **Failing to close the loop**: capacity actions decided but not reflected in the next planning cycle.
- **Isolated analysis**: RRP performed without finance and HR input misses cost and workforce constraints.
- **Ignoring seasonality and ramp profiles**: quarterly averages can hide monthly peaks that overload resources [Inference].

---

### Implementation Checklist

- Define the **key resources** whose lead times justify long-range planning.
- Build and validate **Bills of Resources** per family (from routings and mix data).
- Establish **capacity records** with realistic utilization and efficiency factors.
- Set **planning horizon and bucket size** consistent with acquisition lead times.
- Configure **planning versions** for baseline and scenario runs.
- Standardize **load-vs-capacity reports** and exception thresholds (for example, flag $\rho > 0.95$).
- Integrate results into **S&OP** with clear decision rights and approval workflows.
- Track **actual vs planned consumption** to refine BORs.
- Maintain an **assumption register** (mix, factors, lead times, planned capacity changes).
- Review and update **on a fixed cadence** aligned with the S&OP calendar.

---

**Next Steps**

- Rough-Cut Capacity Planning (RCCP) techniques: capacity planning using overall factors (CPOF), bill of capacity, and resource profile approaches
- Capacity Requirements Planning (CRP) and load leveling
- Aggregate planning strategies: chase, level, and hybrid workforce strategies
- Sales and Operations Planning (S&OP) processes and gap analysis
- Long-term planning and simulation runs
- Linear programming formulations for aggregate capacity and workforce planning
- Capacity strategy: lead, lag, and match approaches
- Bottleneck analysis and Theory of Constraints
- Workforce planning, skills matrices, and cross-training
- Capital budgeting for capacity expansion (NPV, payback, break-even analysis)