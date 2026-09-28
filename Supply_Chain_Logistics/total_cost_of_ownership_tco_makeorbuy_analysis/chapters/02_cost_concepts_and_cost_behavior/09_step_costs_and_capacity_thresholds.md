## Step Costs and Capacity Thresholds

### Overview

Step costs describe a cost behavior pattern where total cost remains fixed within a defined activity range but jumps discontinuously to a new fixed level once a capacity threshold is crossed. This behavior was flagged as a boundary condition in Item "Fixed, Variable, and Semi Variable Costs" ("relevant range") and is formalized here as its own cost-behavior category, critical for TCO models that project cost across growth scenarios.

### Definition

**Step Cost** (also called stepped fixed cost or semi-fixed cost): A cost that is fixed over a specific range of activity or volume (the "relevant range") but increases in discrete jumps when activity exceeds that range's capacity, then remains fixed again at the new level until the next threshold is reached.

$$\text{Total Cost}(Q) = C_k \quad \text{for} \quad Q_{k-1} < Q \le Q_k$$

Where $C_k$ is the fixed cost level applicable within capacity band $k$, bounded by thresholds $Q_{k-1}$ and $Q_k$.

### Distinguishing Step Costs from Other Cost Behaviors

| Cost Type | Behavior Pattern |
| --- | --- |
| Fixed | Constant across the entire relevant range, no capacity threshold within scope |
| Variable | Changes continuously and proportionally with every unit of volume |
| Semi-Variable | Fixed base plus continuous proportional variable component |
| Step | Fixed within a band, then jumps discontinuously at defined capacity thresholds, then fixed again |

The key distinguishing feature of a step cost is **discontinuity**: cost does not change gradually with volume — it remains flat, then jumps, then remains flat again.

### Capacity Thresholds

A **capacity threshold** is the specific activity level at which the current fixed-cost resource is fully utilized and an additional discrete unit of capacity (e.g., another server, another shift, another leased facility) must be added to accommodate further growth.

**Characteristics of capacity thresholds**:

- Represent a hard ceiling on the current cost band — activity cannot exceed it without triggering the step
- Are typically driven by the granularity of the underlying resource (e.g., a server handles up to N concurrent users; a warehouse holds up to N units of inventory)
- Create risk of either under-provisioning (exceeding capacity, causing service degradation) or over-provisioning (adding a step before it is fully utilized, incurring cost prematurely)

### Step Width and Its Effect on Modeling Granularity

The **step width** — the size of the activity range each step covers — determines how closely a step-cost model approximates a smooth variable cost:

- **Wide steps** (e.g., cost jumps only at every 10,000 additional users) behave more like a fixed cost within typical planning horizons and are simpler to model but riskier at the threshold boundary
- **Narrow steps** (e.g., cost jumps at every 100 additional users) behave more like a variable cost when viewed at a macro level, since frequent small jumps approximate a continuous slope

$$\text{As step width} \to 0, \quad \text{Step Cost behavior} \to \text{Variable Cost behavior}$$

### Common Sources of Step Costs in Technology TCO

| Source | Threshold Driver |
| --- | --- |
| Server/compute capacity | Number of concurrent users or transactions per server instance |
| Software licensing tiers | Per-tier user count caps (e.g., "up to 50 users" pricing bands) |
| Storage infrastructure | Fixed capacity increments (e.g., each additional storage array) |
| Support staffing | Ratio of support staff to system users or ticket volume |
| Facility/data center space | Physical capacity of a leased or owned facility |

### Modeling Implications for TCO Forecasting

Step costs create forecasting risk that continuous fixed or variable cost models do not capture:

1. **Threshold-crossing risk**: A TCO model projecting linear or smooth growth may fail to flag the specific point at which a costly step will be triggered, leading to underestimated cost at that point in the horizon.
2. **Timing sensitivity**: Because the entire step cost is incurred at once rather than gradually, the *exact period* in which projected growth crosses a threshold materially affects year-by-year cost distribution, even if total multi-year volume is unchanged.
3. **Capacity planning trade-off**: Provisioning a step slightly early (before the threshold is reached) trades a period of underutilized capacity for reduced risk of service degradation; provisioning exactly at the threshold minimizes cost but maximizes operational risk.

### Illustrative Diagram: Step Cost Behavior vs. Volume (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Step Cost vs. Activity Volume (svg_diagram)</text>
<line x1="70" y1="340" x2="600" y2="340" stroke="#333" stroke-width="2" />
<line x1="70" y1="340" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="335" y="375" text-anchor="middle" font-size="13" fill="#333">Activity Volume (Q)</text>
<text x="30" y="195" text-anchor="middle" font-size="13" fill="#333" transform="rotate(-90 30 195)">Total Cost</text>
<line x1="70" y1="300" x2="220" y2="300" stroke="#dc2626" stroke-width="3" />
<line x1="220" y1="300" x2="220" y2="220" stroke="#999" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="220" y1="220" x2="370" y2="220" stroke="#dc2626" stroke-width="3" />
<line x1="370" y1="220" x2="370" y2="140" stroke="#999" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="370" y1="140" x2="520" y2="140" stroke="#dc2626" stroke-width="3" />
<line x1="520" y1="140" x2="520" y2="70" stroke="#999" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="520" y1="70" x2="600" y2="70" stroke="#dc2626" stroke-width="3" />
<line x1="220" y1="340" x2="220" y2="345" stroke="#333" stroke-width="1" />
<text x="220" y="358" text-anchor="middle" font-size="10" fill="#666">Q1</text>
<line x1="370" y1="340" x2="370" y2="345" stroke="#333" stroke-width="1" />
<text x="370" y="358" text-anchor="middle" font-size="10" fill="#666">Q2</text>
<line x1="520" y1="340" x2="520" y2="345" stroke="#333" stroke-width="1" />
<text x="520" y="358" text-anchor="middle" font-size="10" fill="#666">Q3</text>

<text x="145" y="290" text-anchor="middle" font-size="10" fill="#666">Band 1</text>

<text x="295" y="210" text-anchor="middle" font-size="10" fill="#666">Band 2</text>

<text x="445" y="130" text-anchor="middle" font-size="10" fill="#666">Band 3</text>

</svg>

### Illustrative Diagram: Capacity Threshold Decision Process (svg_diagram)

```mermaid
flowchart TD
    A[Forecast Activity Growth Over Horizon] --> B[Identify Current Capacity Threshold]
    B --> C{Projected volume crosses threshold within horizon?}
    C -->|No| D[Model cost as flat within current band]
    C -->|Yes| E[Determine period in which threshold is crossed]
    E --> F[Insert full step cost at that period in the model]
    F --> G{Provision early, at threshold, or reactively?}
    G -->|Early| H[Accept underutilized capacity cost for lower operational risk]
    G -->|At threshold| I[Minimize idle cost but accept tighter capacity margin]
    G -->|Reactive| J[Risk service degradation before capacity is added]
```

**Example**

A document management platform's hosting infrastructure supports up to 500 concurrent users per server instance at a fixed monthly cost of $800. Beyond 500 users, a second server instance must be provisioned, another $800/month, supporting users 501–1,000.

If an organization's projected user growth is 420 users in Year 1, 540 users in Year 2, and 950 users in Year 3, a naive linear TCO model might apply a smooth per-user cost rate and understate Year 2's cost, since the 540-user mark crosses the 500-user threshold and triggers the full second-server step cost ($800/month) starting in Year 2 — not a proportional $8/month increase. Correct TCO modeling must identify the exact period in which each threshold is crossed and insert the full step cost at that point, rather than smoothing it across the horizon.

**Key Points**

- Step costs remain fixed within a capacity band and jump discontinuously at defined thresholds, then remain fixed again at the new level
- Step width determines whether a step cost behaves more like a fixed cost (wide steps) or approximates a variable cost (narrow steps)
- TCO forecasts must identify the specific period in which projected growth crosses a capacity threshold, since the full step cost is incurred at that point rather than smoothed across the horizon
- Capacity provisioning timing (early, at-threshold, or reactive) trades cost efficiency against operational risk

**Related Topics**

- Fixed, Variable, and Semi Variable Costs
- Capacity Planning and Utilization Forecasting
- Software Licensing Tier Structures and Threshold Pricing
- Infrastructure Scaling Strategies in Cloud vs. On-Premise TCO
- Break-Even Analysis Using Fixed and Variable Cost Components
- Tiered and Volume-Discount Pricing Models in Cloud TCO