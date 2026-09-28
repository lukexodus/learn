## Capacity versus Demand Analysis Techniques

### Purpose and Context

Capacity versus demand analysis is the diagnostic procedure used within Constraint Theory to locate the system's binding constraint — the resource whose available capacity is less than the demand placed upon it by the market or by downstream/upstream processes. This analysis precedes the five focusing steps and provides the quantitative justification for labeling a specific resource as "the constraint" rather than relying on intuition or local efficiency metrics.

### Core Definitions

**Capacity** is the maximum output a resource can produce in a given time period, expressed in units compatible with demand (units/week, hours/week, batches/day).

**Demand** is the quantity of output required from that resource in the same period, driven either by external market orders or by the production requirements of other resources in the routing.

**Capacity Cushion** is the difference between available capacity and demand:

$$CC = C_a - D$$

where $C_a$ is available capacity and $D$ is demand. A resource with $CC \leq 0$ is a candidate constraint.

### Step 1: Establish Available Capacity

Available capacity is not nameplate/theoretical capacity. It must be net of planned and unplanned loss:

$$C_a = C_t \times U \times (1 - d)$$

- $C_t$ = theoretical capacity (e.g., 24 hrs/day × 7 days)
- $U$ = utilization factor (accounts for scheduled maintenance, changeovers, breaks)
- $d$ = downtime fraction (unplanned failures, defect rework loops)

**Example**

A CNC machining center:

- Theoretical capacity: 168 hrs/week
- Utilization factor (after shift patterns, PM schedule): 0.75
- Downtime fraction (unplanned): 0.08

$$C_a = 168 \times 0.75 \times (1 - 0.08) = 115.92 \text{ hrs/week}$$

### Step 2: Establish Demand Load

For each resource, demand load is computed by multiplying the processing time per unit by the required volume across every product routed through that resource:

$$D = \sum_{i=1}^{n} q_i \times t_i$$

- $q_i$ = required quantity of product $i$
- $t_i$ = processing time per unit of product $i$ on this resource

This must include time consumed by rework, scrap replacement, and setup/changeover time attributable to the product mix — not just "touch time."

**Example**

Three products route through the same heat-treatment oven:

| Product | Weekly Qty | Processing Time (hrs/unit) | Load (hrs) |
| --- | --- | --- | --- |
| A | 40 | 1.2 | 48 |
| B | 25 | 2.0 | 50 |
| C | 15 | 1.5 | 22.5 |

$$D = 48 + 50 + 22.5 = 120.5 \text{ hrs/week}$$

### Step 3: Compute Capacity Cushion per Resource

Tabulate $C_a$ and $D$ for every resource in the routing network, not only the ones suspected of being tight. A resource that appears loosely loaded in aggregate can still be a constraint for a specific high-margin product if its mix-weighted demand exceeds capacity.

| Resource | $C_a$ (hrs/wk) | $D$ (hrs/wk) | $CC$ (hrs/wk) | Status |
| --- | --- | --- | --- | --- |
| Cutting | 140 | 110 | +30 | Non-constraint |
| Heat Treat | 115.92 | 120.5 | −4.58 | **Constraint candidate** |
| Assembly | 160 | 95 | +65 | Non-constraint |
| Packaging | 130 | 88 | +42 | Non-constraint |

The Heat Treat oven, with a negative capacity cushion, is the system constraint under the current product mix.

### Distinguishing Resource Constraints from Market Constraints

If every resource in the routing shows $CC > 0$ against current demand, the analysis indicates a **market constraint**: capacity exceeds what the market will absorb, and the limiting factor lies outside internal production (sales volume, pricing, market saturation). In this case, Throughput improvement efforts shift from internal scheduling (Drum-Buffer-Rope) toward market-facing actions (pricing, promotion, new channels).

### Sensitivity to Product Mix

Capacity versus demand analysis is not static — it is mix-dependent. Changing the ratio of Product A to Product B can shift which resource is under-capacity, because different products consume constraint-candidate resources at different rates. This is why the analysis must be re-run whenever:

- Sales mix shifts materially
- New products are introduced
- Routing changes (e.g., a resource is added/removed from a product's process)

**Example of Mix Sensitivity**

If demand for Product B (2.0 hrs/unit on Heat Treat) increases by 10 units/week while Product A decreases by 15 units/week:

$$\Delta D = (10 \times 2.0) - (15 \times 1.2) = 20 - 18 = +2 \text{ hrs/week}$$

The Heat Treat deficit worsens from −4.58 to −6.58 hrs/week, reinforcing its status as the constraint — even though total unit volume dropped.

### Time Buckets and Aggregation Pitfalls

A common analytical error is aggregating capacity and demand over a period too coarse to reveal the constraint. A resource may show adequate weekly capacity while being severely overloaded during specific shifts or days due to batching, changeover clustering, or uneven order arrival. Finer time-bucket analysis (daily or shift-level) is required whenever:

- Setup times are sequence-dependent
- Orders arrive in large discrete batches
- The resource serves multiple product families with different changeover costs

### Data Sources for the Analysis

- Machine/resource capacity: OEE (Overall Equipment Effectiveness) records, maintenance logs
- Processing times: time studies, routing/BOM data, MES (Manufacturing Execution System) logs
- Demand: sales forecast, confirmed order backlog, master production schedule

[Inference] In practice, processing-time data pulled from ERP routing tables often reflects engineered standard times rather than actual observed times, which can understate true demand load; validation against MES or time-study data is advisable before relying on the analysis for constraint identification.

### Diagram: Capacity vs. Demand Analysis Workflow

```mermaid
flowchart TD
    A[Identify all resources in routing] --> B[Compute available capacity Ca per resource]
    B --> C[Compute demand load D per resource<br/>across full product mix]
    C --> D[Calculate capacity cushion CC = Ca - D]
    D --> E{Any resource with CC <= 0?}
    E -->|Yes| F[Resource constraint identified<br/>Proceed to Five Focusing Steps]
    E -->|No| G[Market constraint indicated<br/>Shift focus to demand generation]
    F --> H[Re-validate at finer time buckets<br/>shift/day level if batching present]
```

### Related Topics

- The Five Focusing Steps (Identify, Exploit, Subordinate, Elevate, Repeat)
- Drum-Buffer-Rope scheduling
- OEE (Overall Equipment Effectiveness) measurement
- Bottleneck vs. Capacity-Constrained Resource (CCR) distinction
- Mix optimization under a single binding constraint