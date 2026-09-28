## Revenue and Growth Impacts


### Definition and Scope

Revenue and growth impacts refer to the category of TCO/Make-or-Buy benefit analysis that quantifies how a technology or system investment affects top-line revenue generation and the organization's capacity to scale, as distinct from internal cost-and-efficiency benefits. Where productivity and efficiency gains reduce or reallocate input cost, revenue and growth impacts increase output value — new sales, retained customers, expanded market reach, or accelerated scaling capacity.

This category is inherently harder to isolate and attribute than cost-side or efficiency-side benefits because revenue is influenced by many concurrent factors (market conditions, competition, pricing, macroeconomic cycles). Rigorous TCO/Make-or-Buy analysis therefore requires explicit attribution methodology, not just observed correlation.

### Taxonomy of Revenue and Growth Impacts

**1. Revenue Protection (Defensive)**

Value derived from preventing revenue loss that would otherwise occur — e.g., avoiding customer churn due to system outages, avoiding compliance penalties that would halt operations, or preventing competitive displacement.

**2. Revenue Expansion (Offensive)**

Value derived from directly enabling new or larger revenue streams — e.g., a system that enables a new service line, supports higher transaction volume, or opens a new customer segment.

**3. Growth Enablement (Capacity-Based)**

Value derived from removing a scaling constraint — e.g., a system architecture that allows the organization to serve 10x the current volume without proportional cost or headcount increase (see Scalability below).

**4. Market Responsiveness (Speed-Based)**

Value derived from reduced time-to-market for new offerings, enabling the organization to capture revenue opportunities competitors cannot yet address.

### Core Formulas

**Incremental revenue attribution**

$$\Delta R = R_{post} - R_{baseline} - R_{market}$$

Where $R_{post}$ is observed post-implementation revenue, $R_{baseline}$ is the counterfactual "no-change" revenue projection, and $R_{market}$ isolates revenue movement attributable to external market factors (to avoid over-attributing organic or market-driven growth to the system investment).

**Churn-avoidance value**

$$V_{churn} = C_{customers} \times \Delta\%_{churn} \times ARPU \times L$$

Where $C_{customers}$ is the customer base size, $\Delta\%_{churn}$ is the reduction in churn rate attributable to the investment, $ARPU$ is average revenue per user, and $L$ is the average remaining customer lifetime in periods.

**Growth-capacity value (scalability premium)**

$$V_{scale} = (Cap_{new} - Cap_{old}) \times M_{unit} - C_{incremental}$$

Where $Cap$ represents maximum sustainable throughput/capacity, $M_{unit}$ is marginal value per additional unit of capacity, and $C_{incremental}$ is the incremental cost required to realize that capacity (infrastructure, staffing).

**Time-to-market value**

$$V_{ttm} = \Delta t \times R_{rate}$$

Where $\Delta t$ is the reduction in time-to-market (in periods) and $R_{rate}$ is the revenue rate per period the faster launch captures that would otherwise have been foregone or captured later by a competitor.

### Attribution Methodology

Because revenue impacts are confounded by external variables, defensible attribution typically uses one or more of the following designs:

- **Difference-in-differences (DiD)**: compares revenue change in a unit that received the system change against a comparable control unit (e.g., one LGU office/branch with the new system vs. one without), isolating the treatment effect from market-wide trends.
- **Interrupted time series**: uses pre-implementation trend extrapolation as the counterfactual baseline, then measures deviation after the implementation date.
- **Customer cohort analysis**: tracks retention/spend behavior of customer cohorts exposed to the new system/process versus cohorts that were not.
- **Expert elicitation / Delphi method**: used when quantitative baseline data is unavailable; structured expert judgment produces a defensible range estimate, explicitly flagged as lower-confidence than empirical attribution.

**[Inference]** The choice of attribution method involves a tradeoff between rigor and feasibility; difference-in-differences and interrupted time series require data infrastructure that many organizations — particularly early-stage digitalization efforts in the public sector — may not yet have in place, making expert elicitation a common practical fallback despite its lower evidentiary strength.

### Illustrative SVG: Revenue Impact Decomposition (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Revenue Impact Decomposition (svg_diagram)</text>
<rect x="60" y="60" width="640" height="40" fill="#34495e" />
<text x="380" y="85" text-anchor="middle" font-size="13" fill="#fff">Observed Post-Implementation Revenue</text>
<line x1="380" y1="100" x2="380" y2="130" stroke="#333" />
<polygon points="374,130 386,130 380,140" fill="#333" />
<rect x="60" y="145" width="300" height="40" fill="#2980b9" />
<text x="210" y="170" text-anchor="middle" font-size="12" fill="#fff">Market-Driven Movement</text>
<rect x="400" y="145" width="300" height="40" fill="#27ae60" />
<text x="550" y="170" text-anchor="middle" font-size="12" fill="#fff">Attributable Impact</text>
<line x1="550" y1="185" x2="550" y2="215" stroke="#333" />
<polygon points="544,215 556,215 550,225" fill="#333" />
<rect x="410" y="230" width="140" height="35" fill="#58d68d" />
<text x="480" y="252" text-anchor="middle" font-size="11" fill="#000">Revenue Protection</text>
<rect x="560" y="230" width="140" height="35" fill="#2ecc71" />
<text x="630" y="252" text-anchor="middle" font-size="11" fill="#000">Revenue Expansion</text>
<rect x="410" y="280" width="140" height="35" fill="#a9dfbf" />
<text x="480" y="302" text-anchor="middle" font-size="11" fill="#000">Growth Enablement</text>
<rect x="560" y="280" width="140" height="35" fill="#d5f5e3" />
<text x="630" y="302" text-anchor="middle" font-size="11" fill="#000">Market Responsiveness</text>
</svg>

### Growth Enablement and Scalability Analysis

For Make-or-Buy decisions specifically, growth enablement is frequently the deciding factor even when short-term TCO favors one option over another. Key sub-dimensions to evaluate:

- **Horizontal scalability ceiling**: can the option absorb transaction volume growth (e.g., 3x citizen-service requests) without architectural rework or degraded performance?
- **Multi-tenancy / multi-branch extensibility**: can the system extend to additional offices, branches, or jurisdictions without a proportional re-implementation cost?
- **API and integration surface**: does the option expose extensibility points that allow new revenue-generating services to be layered on without core rework?
- **Vendor roadmap dependency** (Buy option specific): growth capacity may be gated by vendor release cycles rather than internal engineering capacity — a material risk factor distinct from raw technical scalability.

### Process Flow: Revenue Impact Assessment

```mermaid
flowchart TD
    A[Establish Revenue Baseline] --> B[Identify Impact Channels]
    B --> C{Impact Type}
    C -->|Defensive| D[Estimate Churn/Loss Avoidance]
    C -->|Offensive| E[Estimate New Revenue Streams]
    C -->|Capacity| F[Model Scalability Premium]
    C -->|Speed| G[Model Time-to-Market Value]
    D --> H[Apply Attribution Method]
    E --> H
    F --> H
    G --> H
    H --> I[Isolate Market-Driven Variance]
    I --> J[Net Attributable Revenue Impact]
    J --> K[Integrate into TCO/ROI Model]
```

### Common Pitfalls

- **Over-attribution**: crediting the full observed revenue increase to the system change without isolating market or seasonal effects.
- **Ignoring cannibalization**: a new revenue channel enabled by the system may partially cannibalize existing revenue rather than representing pure net-new growth.
- **Static capacity assumptions**: modeling growth enablement value using current demand projections without sensitivity analysis for higher-growth or lower-growth scenarios.
- **Conflating correlation with causation** when revenue rises after implementation for reasons unrelated to the system (e.g., concurrent marketing campaign, policy change, seasonal demand).
- **Omitting downside scenarios**: growth impact estimates presented only as upside case, without a conservative/base/optimistic range, understating estimation uncertainty.

### Application to Make-or-Buy Decisions

| Dimension | "Make" Consideration | "Buy" Consideration |
| --- | --- | --- |
| Revenue-model fit | Can be purpose-built to directly support a specific revenue mechanism | May require workaround if vendor model doesn't natively support the mechanism |
| Time-to-market | Slower initial delivery may delay revenue capture | Faster deployment can capture revenue opportunity sooner |
| Scalability control | Internal team controls scaling roadmap directly | Growth may be bounded by vendor's own scaling architecture/pricing tiers |
| Customization for new markets | High — can be extended for jurisdiction-specific revenue models (e.g., new LGU fee schedules) | Limited by vendor configurability; may require costly custom development requests |

**[Inference]** As with productivity gains, these directional tendencies are illustrative rather than universal; the actual revenue and growth impact of "make" versus "buy" depends heavily on vendor maturity, internal engineering capacity, and the specific revenue mechanism under consideration.

### Key Points

- Revenue and growth impacts split into defensive (protection), offensive (expansion), capacity (growth enablement), and speed (market responsiveness) categories.
- Rigorous attribution (DiD, interrupted time series, cohort analysis) is required to separate system-driven revenue impact from market-driven movement.
- Growth enablement and scalability ceiling are often the deciding factor in Make-or-Buy decisions even when near-term TCO favors the opposite choice.
- Estimates should always be presented as a range (conservative/base/optimistic), not a single point value, given the inherent attribution uncertainty.

**Related Topics**

- Difference-in-Differences and Interrupted Time Series Methods for Benefit Attribution
- Customer Lifetime Value (CLV) Modeling
- Scalability and Architecture Ceiling Analysis
- Opportunity Cost in Make-or-Buy Analysis
- Multi-Criteria Decision Analysis (MCDA) Weighting Methods
- Sensitivity and Scenario Analysis for Benefit Estimation