## Rough Cut Capacity Planning Methods

### Overview

Rough Cut Capacity Planning (RCCP) is a mid-level capacity validation process that checks whether a proposed Master Production Schedule (MPS) is feasible against key resources before it is released to detailed Material Requirements Planning (MRP). It sits between long-range Resource Requirements Planning (RRP) and short-term Capacity Requirements Planning (CRP) in the manufacturing planning hierarchy, trading precision for speed so planners can quickly validate or reject an MPS scenario.

RCCP focuses only on **critical resources** (bottleneck work centers, key labor pools, critical tooling, or key vendor capacity) rather than every resource in the plant, which is what distinguishes it from the far more granular CRP performed after MRP explosion.

### Position in the Planning Hierarchy

```mermaid
flowchart TD
    A[Sales and Operations Planning S&OP] --> B[Resource Requirements Planning RRP]
    B --> C[Master Production Schedule MPS]
    C --> D[Rough Cut Capacity Planning RCCP]
    D -->|Feasible| E[Material Requirements Planning MRP]
    D -->|Not Feasible| C
    E --> F[Capacity Requirements Planning CRP]
    F -->|Feasible| G[Production Activity Control / Shop Floor]
    F -->|Not Feasible| E
```

### Objectives of RCCP

- **Key Points**
  - Validate that the MPS is achievable given known constraints on critical resources
  - Detect gross overloads or underloads early, before detailed planning consumes planning cycles
  - Provide fast feedback loops for MPS planners (hours, not days)
  - Identify which resources need attention (overtime, subcontracting, alternate routings) before commitment
  - Bridge the gap between aggregate S&OP-level capacity and detailed shop-floor CRP

### Inputs to RCCP

- Master Production Schedule (planned order quantities and due dates by end item)
- Bills of Resources (BOR) or Rough Cut Bills, linking end items to critical resource consumption rates
- Time-phased capacity data for critical work centers or resource pools (available hours per period)
- Routing data (for routing-based methods) at a summarized level
- Planning horizon and time bucket definitions (typically weekly or monthly buckets for RCCP, vs. daily/shift-level for CRP)

### Core RCCP Methods

There are three widely recognized methods for performing RCCP, differing in the data they require and the precision of the resulting capacity load estimate.

#### 1. Capacity Planning Using Overall Factors (CPOF)

CPOF is the simplest and least data-intensive method. It uses historical ratios between total product output and the capacity consumed at each critical work center, applying those ratios directly to the MPS quantities.

**Key Points**

- Requires only historical labor/machine-hour percentages by work center, not detailed routings
- Fast to compute and easy to maintain
- Assumes the historical product mix and resource-consumption ratios remain stable
- Least accurate of the three methods; best suited for high-level, aggregate feasibility checks

**Calculation logic:**

$$C_{wc} = \left(\frac{H_{wc}}{H_{total}}\right) \times P_{MPS}$$

Where:

- $C_{wc}$ = capacity load allocated to work center $wc$
- $H_{wc}$ = historical hours consumed at work center $wc$
- $H_{total}$ = total historical hours across all work centers for the product family
- $P_{MPS}$ = total planned hours implied by the current MPS (derived from standard hours per unit × MPS quantity)

**Example**

A plant's historical data shows that of the total 10,000 standard labor hours consumed last quarter to build Product Family A, Work Center 100 (CNC Machining) consumed 3,000 hours (30%), and Work Center 200 (Assembly) consumed 7,000 hours (70%).

The MPS for the next period calls for output requiring 4,000 total standard hours.

- Work Center 100 load = 0.30 × 4,000 = 1,200 hours
- Work Center 200 load = 0.70 × 4,000 = 2,800 hours

If Work Center 100 has only 1,000 hours of available capacity in that period, RCCP flags a 200-hour overload requiring action.

#### 2. Bill of Labor / Bill of Resources (BOL/BOR) Approach

This method uses a **Bill of Resources**, a summarized, product-level record that lists the standard hours required at each critical resource per unit of end item, independent of the detailed routing sequence.

**Key Points**

- More accurate than CPOF because it ties consumption to the specific end item, not an aggregate ratio
- Does not require full routing/operation-sequence detail, only critical-resource totals per item
- Bill of Resources is maintained similarly to a Bill of Materials (BOM), but the "components" are resource-hours instead of parts
- Commonly implemented in ERP systems as a **rough-cut routing** or **capacity profile** attached to the item master

**Calculation logic:**

$$C_{wc} = \sum_{i=1}^{n} \left( Q_i \times R_{i,wc} \right)$$

Where:

- $Q_i$ = MPS quantity of end item $i$
- $R_{i,wc}$ = resource hours required at work center $wc$ per unit of item $i$ (from the Bill of Resources)

**Example**

| End Item | MPS Qty | Hours/Unit at WC 100 | Hours/Unit at WC 200 |
| --- | --- | --- | --- |
| Product A | 500 | 0.5 | 1.0 |
| Product B | 300 | 0.8 | 0.6 |

- WC 100 load = (500 × 0.5) + (300 × 0.8) = 250 + 240 = 490 hours
- WC 200 load = (500 × 1.0) + (300 × 0.6) = 500 + 180 = 680 hours

These loads are then compared period-by-period against available capacity at WC 100 and WC 200.

#### 3. Resource Profile (Time-Phased BOR / Routing-Based RCCP)

The Resource Profile method extends the BOR approach by adding **time-phasing** — it accounts for lead time offsets, so resource consumption is spread across the periods in which work actually occurs (e.g., machining happens 2 weeks before assembly), rather than assuming all load hits in the period the MPS quantity is due.

**Key Points**

- Most accurate of the three RCCP methods
- Uses lead-time-offset data from routings to place load in the correct time bucket
- Computationally heavier, but still uses summarized (not fully detailed) routing/operation data
- Closest in spirit to CRP, but still excludes non-critical resources and detailed scheduling logic (no finite scheduling, no queue/move time simulation)

**Example**

Product A (500 units, due in Week 10) has a rough-cut resource profile of:

- WC 100 (Machining): 0.5 hr/unit, performed in Week 8 (2-week offset)
- WC 200 (Assembly): 1.0 hr/unit, performed in Week 10 (0-week offset)

Time-phased load:

- Week 8, WC 100: 500 × 0.5 = 250 hours
- Week 10, WC 200: 500 × 1.0 = 500 hours

This prevents the CPOF/BOR pitfall of assuming both machining and assembly load land in Week 10, which would misrepresent the actual capacity bottleneck timing.

### Comparison of the Three Methods

| Method | Data Required | Accuracy | Time-Phased | Typical Use Case |
| --- | --- | --- | --- | --- |
| CPOF | Historical aggregate ratios | Low | No | Quick, high-level MPS sanity check |
| Bill of Labor/Resources | Item-level resource hours | Medium | No (single-period load) | Standard RCCP in most ERP systems |
| Resource Profile | Item-level hours + lead-time offsets | High | Yes | Detailed pre-MRP validation for critical bottlenecks |

### RCCP Output and Load-vs-Capacity Analysis

RCCP output is typically presented as a **load report** or **load profile**, comparing time-phased required capacity against available (rated) capacity per critical work center.

**Output**

```mermaid
xychart-beta
    title "RCCP Load vs Capacity - Work Center 200 (svg_diagram)"
    x-axis [Week6, Week7, Week8, Week9, Week10]
    y-axis "Hours" 0 --> 800
    bar [400, 550, 620, 700, 680]
    line [600, 600, 600, 600, 600]
```

Where the bar series represents required (loaded) hours and the line series represents available capacity per week. Weeks where the bar exceeds the line indicate an overload requiring resolution.

Load percentage is commonly expressed as:

$$Utilization\% = \left(\frac{Required\ Hours}{Available\ Hours}\right) \times 100$$

Utilization figures significantly above 100% signal infeasibility; figures well below 100% signal underutilized capacity that may indicate an opportunity to pull work forward or accept additional orders.

### Resolving RCCP Overloads

When RCCP identifies an infeasible MPS, planners typically apply one or a combination of the following levers:

- **Demand-side adjustments**: shift MPS quantities to earlier/later periods, split large orders across periods
- **Capacity-side adjustments**: authorize overtime, add shifts, temporary labor, or subcontract/outsource overflow work
- **Alternate routings**: shift load to underutilized equivalent work centers where technically feasible
- **Rescheduling**: pull in or push out planned order due dates within customer tolerance
- **Recycle to S&OP**: if the gap is too large to resolve tactically, escalate back to Sales & Operations Planning to revise the demand plan or approve capital capacity investment

### RCCP vs. CRP (Capacity Requirements Planning)

| Aspect | RCCP | CRP |
| --- | --- | --- |
| Timing | Before MRP explosion, validates MPS | After MRP explosion, validates planned/open orders |
| Resources covered | Critical/bottleneck resources only | All work centers |
| Data granularity | Summarized (Bill of Resources) | Full routing, operation-by-operation |
| Time buckets | Usually weekly/monthly | Usually daily/shift-level |
| Purpose | Fast go/no-go feasibility check | Detailed finite/infinite load scheduling |
| Computational cost | Low | High |

### RCCP in ERP Systems

Most Tier 1 and Tier 2 ERP systems (SAP ECC/S4HANA PP-CRP, Oracle E-Business Suite/Fusion, Infor, Microsoft Dynamics 365 SCM) implement RCCP through:

- A **Bill of Resources** or **rough-cut routing** object linked to the item master, distinct from the detailed manufacturing routing
- A designated set of **key/critical resources** or **bottleneck work centers** flagged for RCCP evaluation (not all work centers are RCCP-relevant)
- Periodic (often weekly) or on-demand simulation runs tied to MPS changes
- Load reports comparing simulated load against a **capacity calendar** (shift patterns, planned downtime, efficiency/utilization factors)

[Inference] Exact terminology and configuration objects (e.g., SAP's "Rate Routing" vs. "Rough-Cut Planning Profile") vary by ERP vendor and version, so implementation details should be verified against the specific system's current documentation.

### Common Pitfalls

- Treating RCCP output as a firm schedule rather than a feasibility indicator — RCCP does not sequence operations or account for queue/move time
- Using stale Bill of Resources data that no longer reflects current process yields or cycle times
- Applying CPOF in environments with highly variable product mix, where historical ratios no longer hold
- Ignoring time-phasing (using CPOF/BOR instead of Resource Profile) in environments with long lead-time offsets between operations, causing bottlenecks to be missed or misdated
- Failing to designate the correct critical resources, causing RCCP to validate non-bottleneck capacity while missing the true constraint

**Next Steps**

- Capacity Requirements Planning (CRP) and finite vs. infinite loading
- Bill of Resources (BOR) construction and maintenance
- Master Production Schedule (MPS) stabilization and time fences
- Theory of Constraints (TOC) and bottleneck identification techniques
- Available-to-Promise (ATP) and Capable-to-Promise (CTP) logic
- Demand Time Fence and Planning Time Fence concepts in MPS
- Work center capacity calendars and efficiency/utilization factor setup