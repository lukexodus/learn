## Integrated Business Planning


### Definition and Purpose

**Integrated Business Planning (IBP)** is a cross-functional management process that connects strategy, portfolio decisions, demand, supply, and finance into one governed plan. It runs on a monthly rolling cycle over a long horizon, typically 24 to 36 months (some organizations use 18 to 36). It is generally described as an evolution of **Sales and Operations Planning (S&OP)**, the monthly process that reconciles aggregate demand, supply capability, and inventory targets into one approved volume plan. IBP keeps that reconciliation and adds three things:

1. **Portfolio and product management**, covering launches, phase-outs, and the demand and supply consequences of each.
2. **Full financial integration**, covering revenue, margin, cash, and working capital reconciled to the budget.
3. **Strategic linkage**, covering how long-range goals, capital investments, and risks translate into operating constraints and decisions.

Definitions vary across practitioners, and the terms S&OP and IBP are sometimes used interchangeably. The distinction here is one of scope: the extended process spans the whole business, not only the volume balance between demand and supply.

IBP answers six recurring questions:

1. Which products and services will the business offer, launch, or retire over the horizon?
2. What demand does the market offer, and with what range of uncertainty?
3. What can the supply network deliver, given capacity, materials, and lead times?
4. What are the financial consequences of each demand and supply option?
5. Does the combined plan deliver the strategy and budget, and if not, what closes the gap?
6. Which decisions need executive authority, and who owns each action?

**Key Points**

- IBP is a decision process. Software supports it, but its value comes from governance, accountability, and a single agreed set of numbers.
- It operates at aggregate level (product family, region, resource group, business unit). Item-level detail belongs to lower planning layers.
- It translates strategy and financial targets into constraints on lower planning layers, and returns execution actuals upward as feedback.
- The central output is one approved plan, expressed in volumes, revenue, margin, cash, and capacity.

### Position in the Planning Architecture

IBP sits between strategic planning and detailed supply planning. Three lower layers receive its output:

- **Master Production Schedule (MPS):** the time-phased plan of end-item production quantities.
- **Materials Requirements Planning (MRP):** the calculation that explodes the MPS through the Bill of Materials into component requirements.
- **Distribution Requirements Planning (DRP):** the same netting-and-offsetting logic applied to a network of stocking locations.

| Layer | Horizon | Granularity | Typical owner |
| --- | --- | --- | --- |
| Strategic planning and network design | 3 to 10 years | Portfolio, network, capacity, markets | Executive leadership and board |
| Integrated Business Planning | 24 to 36 months, rolling | Family, region, business unit, resource group | Cross-functional leadership |
| MPS and DRP | Weeks to months | End item, location | Master scheduler, supply planner |
| MRP and supplier scheduling | Weeks to months | Component, raw material | Material planner, buyer |
| Execution (shop floor, warehouse, transport) | Hours to weeks | Order, shipment | Operations and logistics |

```mermaid
flowchart TD
    STRAT["Strategy, portfolio ambition, capital plan"] --> IBP["IBP: integrated plan across demand, supply, product, finance"]
    FC["Statistical forecast and market intelligence"] --> IBP
    FIN["Budget and financial targets"] --> IBP
    IBP --> MPS["MPS and DRP"]
    MPS --> MRP["MRP and supplier schedules"]
    MRP --> EXEC["Execution: production, procurement, logistics"]
    EXEC -->|"actuals: sales, output, inventory, lead times, cost"| IBP
    IBP -->|"plan versus target gap and decisions needed"| STRAT
    IBP -->|"revenue, margin, cash, capacity needs"| FIN
```

### How IBP Extends S&OP

| Dimension | S&OP | IBP |
| --- | --- | --- |
| Primary focus | Balancing volume demand and supply | Aligning strategy, portfolio, demand, supply, and finance |
| Typical horizon | 12 to 18 months | 24 to 36 months with a strategic link |
| Product and portfolio | Treated as a demand input | A formal step with its own review and decisions |
| Financial integration | Volume converted to revenue and margin | Full reconciliation to budget, cash, and working capital |
| Scenario use | Limited, mostly capacity cases | Routine, with named scenarios, triggers, and risk register |
| Participants | Sales, operations, finance | Adds product management, strategy, risk, and often IT and R&D |
| Decisions | Volume, capacity, inventory | Adds launches, exits, investments, pricing, and sourcing strategy |

### The Monthly IBP Cycle

The cycle is commonly organized as five steps. The names and sequence differ between organizations, so the table below is a generic synthesis.

| Step | Purpose | Main output |
| --- | --- | --- |
| 1. Product management review | Review the portfolio, launches, phase-outs, and lifecycle assumptions | Approved product plan, launch and exit dates, ramp and cannibalization assumptions |
| 2. Demand review | Build the consensus unconstrained demand plan | Demand plan with ranges, assumptions, risks, and opportunities |
| 3. Supply review | Test demand against capacity, materials, and logistics | Constrained supply plan, gaps, and options with costs |
| 4. Integrated reconciliation review | Close gaps, evaluate scenarios, and reconcile to the financial plan | Recommended plan, financial view, gap to budget, open decisions |
| 5. Management business review | Decide, approve, and commit | Approved plan, decisions log, owners, and due dates |

```mermaid
flowchart LR
    A["1. Product management review"] --> B["2. Demand review"] --> C["3. Supply review"] --> D["4. Integrated reconciliation review"] --> E["5. Management business review"]
    E -->|"approved plan and decisions"| F["Release to MPS, DRP, MRP, finance, and strategy"]
    F -->|"actuals and variances"| A
```

#### Step 1: Product Management Review

- Review the status of new product introductions (NPI) against milestones such as design freeze, qualification, and launch readiness.
- Confirm phase-out and end-of-life dates, last-time-buy decisions, and remaining inventory exposure.
- Estimate demand ramps and cannibalization for launches, and confirm which supply resources they consume.
- Identify portfolio changes (rationalization, price tier changes, packaging changes) that alter demand or complexity.

#### Step 2: Demand Review

1. Generate the **baseline statistical forecast** by family from history.
2. Layer in **market intelligence**: promotions, pricing, competitor actions, customer commitments, and macroeconomic indicators.
3. Apply **forecast value added (FVA)** discipline, keeping an override only when it improves accuracy relative to the baseline.
4. Record the **unconstrained demand plan**, which is what the market would buy if supply were unlimited, together with a range.
5. Document assumptions, risks, and opportunities.

#### Step 3: Supply Review

1. Convert the demand plan into resource load (machine hours, labor hours, warehouse space, transport capacity) and material requirements.
2. Compare against available capacity, including planned maintenance, shutdowns, and labor constraints.
3. Check long-lead materials and supplier commitments.
4. Generate options for any gap and cost each one. Options include overtime, subcontracting, pre-build, alternate sourcing, expedite, allocation, and demand shaping.

#### Step 4: Integrated Reconciliation Review

- Compare scenarios side by side in volume, revenue, margin, cash, and service.
- Reconcile the operating plan to the budget and compute the **gap to plan**.
- Resolve disagreements that do not need executive authority.
- Prepare the recommendation and a short list of decisions that need executive authority.

#### Step 5: Management Business Review

- Review performance, key risks, and the recommended plan.
- Approve, redirect, or choose between scenarios.
- Record decisions, owners, and due dates, and publish the approved plan as the binding plan for the next cycle.

**Typical calendar (illustrative).** The sequence is more important than the exact days.

| Working day | Activity |
| --- | --- |
| 1 to 3 | Close the period, load actuals, refresh forecasts and master data |
| 4 to 5 | Product management review |
| 6 to 7 | Demand review |
| 8 to 9 | Supply review |
| 10 to 12 | Integrated reconciliation review and financial reconciliation |
| 13 to 15 | Management business review and release of the approved plan |

### Planning Horizons and Time Fences

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 310" width="640" height="310" role="img">
<title>IBP Planning Horizons and Time Fences (svg_diagram)</title>
<rect width="640" height="310" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222222">IBP Planning Horizons and Time Fences (svg_diagram)</text>
<g stroke="#333333" stroke-width="1.5">
<rect x="40" y="50" width="120" height="90" fill="#fee2e2" />
<rect x="160" y="50" width="180" height="90" fill="#fef9c3" />
<rect x="340" y="50" width="160" height="90" fill="#dcfce7" />
<rect x="500" y="50" width="100" height="90" fill="#dbeafe" />
</g>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">
<text x="100" y="88" font-weight="bold">Frozen</text>
<text x="100" y="106">changes need</text>
<text x="100" y="121">executive approval</text>
<text x="250" y="88" font-weight="bold">Firm</text>
<text x="250" y="106">changes within limits</text>
<text x="250" y="121">and trade-offs</text>
<text x="420" y="88" font-weight="bold">Flexible</text>
<text x="420" y="106">capacity and sourcing</text>
<text x="420" y="121">can still be adjusted</text>
<text x="550" y="88" font-weight="bold">Strategic</text>
<text x="550" y="106">assumptions</text>
<text x="550" y="121">and scenarios</text>
</g>
<g stroke="#555555" stroke-width="1.5">
<line x1="40" y1="150" x2="600" y2="150" />
<line x1="40" y1="145" x2="40" y2="155" />
<line x1="160" y1="145" x2="160" y2="155" />
<line x1="340" y1="145" x2="340" y2="155" />
<line x1="500" y1="145" x2="500" y2="155" />
<line x1="600" y1="145" x2="600" y2="155" />
</g>
<g font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">
<text x="40" y="170">0</text>
<text x="160" y="170">3 months</text>
<text x="340" y="170">12 months</text>
<text x="500" y="170">24 months</text>
<text x="600" y="170">36+ months</text>
</g>
<g stroke="#333333" stroke-width="1">
<rect x="40" y="185" width="300" height="26" fill="#e5e7eb" />
<rect x="40" y="220" width="560" height="26" fill="#c7d2fe" />
<rect x="340" y="255" width="260" height="26" fill="#fde68a" />
</g>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">
<text x="190" y="203">MPS, DRP, and MRP detailed planning</text>
<text x="320" y="238">IBP monthly rolling cycle</text>
<text x="470" y="273">Strategic and capital planning</text>
</g>
<text x="320" y="302" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Boundaries are illustrative and not to scale. They depend on actual lead times.</text>
</svg>

| Zone | Typical definition | Change policy |
| --- | --- | --- |
| Frozen | Inside the longest manufacturing, procurement, or transport lead time | Changes cause real cost and need executive-level approval |
| Firm | Beyond the frozen zone, inside the time needed to change capacity | Changes allowed within agreed limits and with documented trade-offs |
| Flexible | Beyond the capacity adjustment lead time | Changes accepted routinely as assumptions evolve |
| Strategic | Beyond the longest capital or network decision lead time | Planned through scenarios and strategic assumptions |

The key design rule is that each boundary sits at the lead time of the corresponding decision. If adding a production line takes 18 months, then any demand increase that needs the line is only actionable if it is identified more than 18 months ahead. The horizon of the cycle must therefore exceed the longest capacity or sourcing lead time.

### Portfolio and Product Management

IBP includes the product lifecycle in the demand and supply balance, because launches and exits change demand, capacity use, material needs, and working capital at the same time.

#### New Product Introduction

New products lack history, so their demand plans rely on analogs, market sizing, and explicit ramp assumptions. A common formal model for adoption is the **Bass diffusion model**. The cumulative fraction of the market that has adopted by time $t$ is:

$$F(t)=\frac{1-e^{-(p+q)t}}{1+\frac{q}{p}e^{-(p+q)t}}$$

where $p$ is the coefficient of innovation (adoption independent of prior adopters) and $q$ is the coefficient of imitation (adoption driven by prior adopters). With a total addressable market $m$, period sales are $m \cdot (F(t)-F(t-1))$. The period with the highest sales occurs at:

$$t^{*}=\frac{\ln(q/p)}{p+q}$$

**Example:** With $p=0.03$ and $q=0.38$, $t^{*}=\ln(12.67)/0.41 \approx 6.2$ periods. Parameters are usually taken from analogous launches and are uncertain, so planners treat the resulting curve as a range, not a point [Inference].

Launch decisions that IBP evaluates:

- **Supply readiness:** whether capacity, qualified suppliers, and launch inventory will exist on the launch date.
- **Pipeline fill:** initial stocking of distribution channels, which creates a one-time demand spike above steady-state consumption.
- **Ramp risk:** the cost of underestimating (lost sales) versus overestimating (inventory and obsolescence).

#### Cannibalization

When a new product takes volume from an existing product, the net effect on the business differs from the new product's gross sales. With a new product selling $V_N$ units, cannibalization rate $c$, and unit margins $m_N$ and $m_E$ for the new and existing products:

$$\Delta Volume = V_N(1-c)$$



$$\Delta Margin = V_N \cdot m_N - c \cdot V_N \cdot m_E$$

**Example:** A new product sells 400 units per month with a unit margin of $28. 25\% of its volume comes from an existing product with a unit margin of $20.

- Net incremental volume: $400 \times (1-0.25) = 300$ units.
- Margin change: $400 \times 28 - 0.25 \times 400 \times 20 = 11{,}200 - 2{,}000 = \$9{,}200$ per month.

#### Phase-Out and End of Life

| Decision | Considerations |
| --- | --- |
| Last-time buy | Cover remaining demand for the product's service life against the risk of excess |
| Run-out timing | Align the final production with the depletion of components to avoid orphan stock |
| Substitution | Plan the demand transfer to the successor product and confirm supply of it |
| Obsolescence reserve | Estimate the financial exposure from unsold finished goods and components |

### Demand and Supply Integration

#### Unconstrained and Constrained Views

| Concept | Definition |
| --- | --- |
| Unconstrained demand | The demand the market would place if supply were unlimited |
| Constrained plan | The portion the network can deliver, given capacity, materials, and policy |
| Backlog or lost sales | The difference, which is either deferred or lost |

Keeping the views separate prevents the plan from promising what supply cannot deliver. It also preserves true demand history, because historical shipments understate demand in periods of shortage.

#### Aggregate Capacity Check

For resource $r$ in period $t$, with family demand $D_{f,t}$ and hours per unit $h_{f,r}$:

$$Load_{r,t}=\sum_{f}D_{f,t}\cdot h_{f,r} \qquad U_{r,t}=\frac{Load_{r,t}}{Cap_{r,t}}$$

A utilization above 1 means the demand plan exceeds capacity. Closing the gap uses a defined option from the supply review (overtime, subcontracting, pre-build, alternate sourcing, or demand shaping) or a revised demand plan.

#### Margin-Maximizing Allocation of a Scarce Resource

When capacity cannot cover the demand plan, the integrated plan should prioritize the use of the constrained resource by its contribution per unit of the constraint, not by revenue or by margin per unit. For a single binding resource, the optimal allocation fills products in descending order of margin per resource hour until the resource or the demand limits are exhausted.

The linear program is:

$$\max \sum_i m_i x_i \quad \text{subject to} \quad \sum_i h_i x_i \le Cap, \quad 0 \le x_i \le D_i$$

where $m_i$ is margin per unit, $h_i$ is resource hours per unit, $x_i$ is planned quantity, and $D_i$ is the demand limit.

**Example:** A resource has 1,000 hours. Product A earns $40 per unit, uses 2 hours, and has demand of 400 units. Product B earns $30 per unit, uses 1 hour, and has demand of 700 units.

| Product | Margin per unit | Hours per unit | Margin per hour | Demand cap |
| --- | --- | --- | --- | --- |
| A | $40 | 2 | $20 | 400 |
| B | $30 | 1 | $30 | 700 |

- B ranks first. Plan $x_B = 700$, which uses 700 hours.
- The remaining 300 hours go to A. Plan $x_A = 150$.
- Total margin: $700 \times 30 + 150 \times 40 = 21{,}000 + 6{,}000 = \$27{,}000$.
- Comparison: prioritizing A by unit margin gives $x_A = 400$ (800 hours) and $x_B = 200$, for $16{,}000 + 6{,}000 = \$22{,}000$.

The **shadow price** of the constraint is the margin of the marginal product per hour, here $20. Any added hour of capacity (such as overtime) that costs less than $20 per hour improves margin, until A reaches its demand cap of 400 units. That cap is reached at $700 + 800 = 1{,}500$ hours, so up to 500 extra hours have value at that rate.

### Financial Integration

IBP converts the volume plan into financial statements so that every operational option can be compared in monetary terms.

#### From Volume to Value

$$NetRevenue_t=\sum_{f}D_{f,t}\cdot P^{list}_{f,t}\cdot(1-d_{f,t}-r_{f,t})$$



$$GrossMargin_t=NetRevenue_t-COGS_t$$



$$EBIT_t=GrossMargin_t-Opex_t$$

Here $P^{list}$ is list price, $d$ is the discount rate, and $r$ is the rebate rate. The difference between list and net revenue is the **gross-to-net** adjustment.

| Financial view | Derived from |
| --- | --- |
| Net revenue | Volume, price, discounts, rebates, mix |
| Cost of goods sold | Volume times standard cost, plus option costs (overtime, expedite, freight premiums) |
| Operating expense | Selling, general, administrative, and R&D plans |
| Inventory value | Projected inventory units times unit cost, less obsolescence reserve |
| Cash flow | Operating results plus working capital movement and capital spending |

#### Working Capital and Cash

The **cash conversion cycle (CCC)** links the operating plan to cash. With days inventory outstanding ($DIO$), days sales outstanding ($DSO$), and days payables outstanding ($DPO$):

$$CCC = DIO + DSO - DPO$$

**Example:** $DIO=60$, $DSO=45$, $DPO=30$ gives $CCC=75$ days. If the integrated plan lowers $DIO$ by 5 days on annual COGS of $365 million, cash released is $\frac{365}{365}\times 5 = \$5$ million, since each day of COGS is worth $1 million.

#### Reconciliation to Budget and Gap to Plan

The integrated plan is compared with the **budget** (the annual operating plan) and with the prior approved plan. The **gap to plan** is the projected result minus the budget.

| Measure ($M) | Budget | Projected plan | Gap |
| --- | --- | --- | --- |
| Net revenue | 120.0 | 114.0 | -6.0 |
| Gross margin | 42.0 | 38.0 | -4.0 |
| Gross margin % | 35.0% | 33.3% | -1.7 points |
| Operating expense | 28.0 | 28.0 | 0.0 |
| EBIT | 14.0 | 10.0 | -4.0 |
| EBIT % | 11.7% | 8.8% | -2.9 points |

Gap-closing options are costed and compared:

| Option | EBIT effect ($M) | Risk or trade-off |
| --- | --- | --- |
| Targeted price increase of about 1% | +1.1 | Volume loss if elasticity is higher than assumed |
| Operating expense deferral | +1.5 | Delays to initiatives with future benefit |
| Mix shift toward higher-margin families | +0.9 | Needs sales alignment and capacity for those families |
| **Total identified** | **+3.5** | Residual gap of $0.5M remains |

The residual gap is a decision for the management business review: close it with further actions, accept it, or revise the target.

#### Price, Volume, and Mix Variance

Variance analysis separates why revenue differs from plan. For products $i$ with budget price $P_{b,i}$, actual price $P_{a,i}$, actual units $Q_{a,i}$, total budget units $Q_b$, total actual units $Q_a$, and budget average price $\bar P_b$:

$$Price=\sum_i (P_{a,i}-P_{b,i})\,Q_{a,i}$$



$$Volume=(Q_a-Q_b)\,\bar P_b$$



$$Mix=\sum_i P_{b,i}\,Q_{a,i}-Q_a\,\bar P_b$$

The three effects add up to the total revenue variance.

**Example:** Budget: product X sells 1,000 units at $50, product Y sells 500 units at $100. Actual: X sells 900 units at $52, Y sells 650 units at $98.

- Budget revenue: $50{,}000 + 50{,}000 = \$100{,}000$. Actual revenue: $46{,}800 + 63{,}700 = \$110{,}500$. Total variance: +$10,500.
- Budget average price: $100{,}000/1{,}500 = \$66.67$.
- Price: $(2)(900) + (-2)(650) = 1{,}800 - 1{,}300 = +\$500$.
- Volume: $(1{,}550 - 1{,}500)\times 66.67 = +\$3{,}333$.
- Mix: $(50\times 900 + 100\times 650) - 1{,}550\times 66.67 = 110{,}000 - 103{,}333 = +\$6{,}667$.
- Check: $500 + 3{,}333 + 6{,}667 = \$10{,}500$.

The result shows that most of the beat came from a shift toward the higher-priced product, not from price realization. Conventions for mix variance differ between finance teams, so the definitions should be agreed before use.

#### Sensitivity and Operating Leverage

Sensitivity analysis shows which assumptions move the result most. Using the projected plan above, assume variable COGS of $70M, fixed COGS of $6M, and fixed operating expense of $28M. Contribution margin (net revenue minus variable cost) is $114 - 70 = $44$M, and EBIT is $44 - 6 - 28 = $10$M.

| Assumption change | EBIT effect ($M) | Basis |
| --- | --- | --- |
| Price +1% (no volume loss) | +1.14 | 1% of net revenue |
| Volume +1% (price constant) | +0.44 | 1% of contribution margin |
| Variable cost +1% | -0.70 | 1% of variable cost |

$$DOL=\frac{CM}{EBIT}=\frac{44}{10}=4.4$$

A degree of operating leverage of 4.4 means a 1% volume change shifts EBIT by about 4.4%, which is why the demand range matters so much to the financial result.

### Scenario Planning and Risk Management

A plan holds only one set of assumptions. IBP therefore carries a base case plus a small set of named alternatives, each with a quantified effect and a pre-agreed response.

| Scenario type | Examples |
| --- | --- |
| Demand | Promotion uplift or failure, competitor entry, channel shift, launch delay |
| Supply | Supplier failure, plant outage, capacity loss, transport disruption |
| Cost | Commodity, energy, labor, or freight price movements |
| Policy and macro | Tariffs, regulation, currency movements, trade restrictions |
| Strategic | Acquisition, divestment, new market entry, network restructuring |

**Probability-weighted outcomes.** For scenarios with probabilities $p_s$ and outcomes $v_s$:

$$E[V]=\sum_s p_s v_s \qquad \sigma=\sqrt{\sum_s p_s\,(v_s-E[V])^2}$$

**Example:** EBIT is $10M in the base case (probability 50\%), $13M in the upside case (25%), and $5M in the downside case (25%).

- $E[EBIT] = 0.5(10) + 0.25(13) + 0.25(5) = 9.5$
- $\sigma = \sqrt{0.5(0.25)+0.25(12.25)+0.25(20.25)} = \sqrt{8.25} \approx 2.87$

The probabilities are judgments and not measured frequencies, so the expected value is a planning reference and not a forecast guarantee [Inference].

**Trigger-based response.** A response agreed before an event shortens decision time when the event occurs.

```mermaid
flowchart TD
    M["Monitor leading indicators"] --> T{"Trigger threshold breached?"}
    T -- No --> M
    T -- Yes --> S["Select pre-agreed scenario response"]
    S --> Q["Quantify volume, margin, cash, and service impact"]
    Q --> D{"Within delegated authority?"}
    D -- Yes --> X["Execute response and log decision"]
    D -- No --> E["Escalate to management business review"]
    X --> M
    E --> M
```

**Risk register elements:** the risk event and probability, impact on volume, margin, cash, and service, an early-warning indicator with a threshold, mitigation and contingency actions, and an owner.

### Strategic Integration and Capital Decisions

IBP is the forum in which strategy meets operating reality. Strategic initiatives such as new markets, acquisitions, and capacity expansions are tested for operational feasibility and financial effect before they are committed.

| Strategic input | How IBP uses it |
| --- | --- |
| Market and portfolio ambition | Translated into family-level demand ranges and launch timing |
| Network and sourcing strategy | Tested against capacity, lead time, and landed cost |
| Capital plan | Compared against the capacity and investment the demand plan requires |
| Financial targets | Compared against the projected result to size the gap |
| Risk appetite | Sets inventory, capacity flexibility, and supplier diversification policy |

**Capacity investment screening.** The **net present value (NPV)** of an investment with cash flows $CF_t$ at discount rate $r$ is:

$$NPV=\sum_{t=0}^{T}\frac{CF_t}{(1+r)^t}$$

**Example:** An investment of $2.0M in capacity adds $0.6M of annual margin for 5 years. At $r=10\%$:

- Annuity factor: $\sum_{t=1}^{5}1.1^{-t}=3.7908$
- $NPV = -2.0 + 0.6\times 3.7908 = +\$0.274$M

The result is positive but thin. A volume shortfall of about 12% in the extra margin would remove it, so the demand range from the plan feeds directly into the decision. Real evaluations also include taxes, working capital, and the option to expand or delay.

### Demand Signal Flow Across Tiered Structures

In a tiered supply structure, each company runs its own planning cycle. The output of one tier's IBP, such as its volume forecast and capacity needs, becomes an input to the next tier's cycle. Each tier's MRP releases also reach its supplier as independent demand, even though they were derived from the buyer's own dependent demand calculation. That reclassification is a source of signal distortion.

```mermaid
flowchart LR
    MKT["Market demand and customer commitments"] --> OEM["OEM IBP: integrated demand, supply, and financial plan"]
    OEM -->|"rolling volume forecast, ranges, launch timing"| T1["Tier-1 IBP"]
    T1 -->|"derived material and capacity forecast"| T2["Tier-2 IBP"]
    T2 -->|"derived material and capacity forecast"| T3["Tier-3 and raw material suppliers"]
    T3 ==>|"materials"| T2
    T2 ==>|"components"| T1
    T1 ==>|"parts and modules"| OEM
    OEM ==>|"product"| MKT
```

**Sources of distortion between tiers**

- **Different horizons:** a tier whose lead time exceeds its customer's forecast horizon must plan against a signal that does not yet exist.
- **Different aggregation:** a family forecast must be disaggregated by the supplier using assumptions the customer may not share.
- **Padding and gaming:** buyers may inflate forecasts to secure supply, and shift between suppliers in shortages.
- **Misaligned calendars:** monthly cycles at different tiers run on different dates and can delay signal propagation by up to one cycle per tier.
- **Hidden portfolio changes:** launches and phase-outs at the customer shift component demand without a visible history.

The **bullwhip effect** is the growth of order variability as signals move upstream:

$$BWE=\frac{Var(O)}{Var(D)}$$

where $O$ is the order stream placed on the upstream tier and $D$ is the demand stream received from the downstream tier. A value above 1 indicates amplification.

**Practices that improve cross-tier signal quality**

- Share rolling forecasts with explicit frozen, firm, and forecast horizons and confidence ranges.
- Share launch and phase-out schedules with strategic suppliers.
- Share consumption or point-of-sale data, not only orders.
- Agree on **flexibility bands**: for example, the customer commits to a base volume and the supplier guarantees supply of a stated percentage above or below it with a defined notice period.
- Align the planning calendar so that the approved plan is available to suppliers before their own supply review.
- Track supplier-side accuracy of customer forecasts by horizon, and size capacity buffers from it.

**Example of forecast-based capacity buffering.** A supplier receives a customer forecast of 1,000 units for a month three cycles ahead. Historical error at that lag has a coefficient of variation of 0.15. For a 90% cycle service level ($z\approx 1.28$), planned capacity is:

$$Cap = F\,(1+z\,CV)=1000\,(1+1.28\times 0.15)=1{,}192 \text{ units}$$

This assumes roughly normal, unbiased error. Real behavior varies with product, customer, and the presence of bias.

### Interfaces with Lower Planning Layers

| Downstream process | What it receives from IBP | What it returns to IBP |
| --- | --- | --- |
| MPS and DRP | Approved family volumes by period, disaggregated by mix, plus inventory and service targets | Feasibility, attainment versus plan, stock position |
| MRP and supplier scheduling | Long-lead material commitments and supplier forecasts | Supplier performance, material shortages, lead-time changes |
| Demand Driven planning (buffer-based replenishment from net flow position) | Aggregate demand ranges, positioning policy, budget limits | Buffer performance, adjustment needs |
| Capacity planning | Resource load by period | Capacity attainment, bottleneck alerts |
| Financial planning | Volume, revenue, cost, inventory, and cash plan | Budget variance, forecast revisions |
| Product development | Launch timing and supply readiness requirements | Milestone status, specification and cost changes |

**Plan-to-MPS consistency check.** The sum of MPS quantities across a family should match the approved family total within a tolerance $\tau$:

$$\left|\frac{\sum_{i\in F}MPS_{i,t}-IBP_{F,t}}{IBP_{F,t}}\right|\le\tau$$

Persistent breaches indicate that the detailed plan is drifting from the approved plan, or that the mix assumptions have become stale.

**Disaggregation.** Family quantities are split into items by mix share:

$$D_{i,t}=D_{F,t}\cdot m_i \qquad \sum_i m_i=1$$

### Governance, Roles, and Decision Rights

| Role | Responsibility |
| --- | --- |
| Executive sponsor (often CEO or COO) | Chairs the management business review, resolves conflicts, enforces the process |
| Process owner | Runs the cycle, maintains the calendar, ensures preparation and data quality |
| Demand planning lead | Owns the consensus demand plan and forecast process |
| Supply planning lead | Owns supply feasibility, capacity analysis, and options |
| Product and portfolio lead | Owns launch and phase-out plans and their assumptions |
| Finance partner | Reconciles to budget, validates financial scenarios, owns the financial view |
| Sales and marketing leaders | Commit to demand assumptions and market actions |
| Procurement and logistics leaders | Represent supplier and transport capability |
| Strategy or risk lead | Owns scenario definitions and risk register |

**Decision rights example (RACI, where R is responsible, A is accountable, C is consulted, I is informed)**

| Decision | Process owner | Demand lead | Supply lead | Finance | Executive sponsor |
| --- | --- | --- | --- | --- | --- |
| Consensus demand plan | C | A, R | C | C | I |
| Supply plan and option selection | C | C | A, R | C | I |
| Launch or exit date change | C | C | C | C | A |
| Capacity investment | C | C | R | C | A |
| Approval of the integrated plan | R | C | C | C | A |

**Governance mechanisms**

- A fixed calendar with the same sequence each month.
- An **assumptions register** that records price, currency, lead time, capacity, and launch assumptions with owners and review triggers.
- Time fences and change thresholds that define who can alter the plan and by how much.
- Version control that separates the budget, the prior approved plan, the current plan, and actuals.
- A decisions and actions log carried between cycles.

### Performance Metrics

| Category | Metric | Purpose |
| --- | --- | --- |
| Demand | Forecast accuracy (WMAPE), bias, forecast value added | Quality of the demand plan |
| Supply | Plan attainment, schedule adherence, capacity utilization | Delivery against the approved plan |
| Service | Fill rate, on-time-in-full (OTIF) | Customer outcome |
| Inventory | Days of supply, turns, excess and obsolete stock | Working capital efficiency |
| Financial | Revenue, margin, and EBIT versus plan, cash conversion cycle | Business outcome |
| Portfolio | Launch on-time rate, ramp versus plan, share of revenue from new products | Quality of product planning |
| Process | Meeting adherence, data submission on time, decisions closed on time, plan stability | Health of the process |

$$WMAPE=\frac{\sum_{t}\lvert A_t-F_t\rvert}{\sum_{t}A_t}\times 100 \qquad Bias=\frac{\sum_{t}(F_t-A_t)}{\sum_{t}A_t}\times 100$$



$$Attainment=\frac{ActualOutput}{PlannedOutput}\times 100 \qquad OTIF=\frac{OrdersOnTimeInFull}{TotalOrders}\times 100$$

Here $A_t$ is actual and $F_t$ is forecast. With this sign convention, positive bias means over-forecasting. OTIF definitions vary by customer agreement (time window and quantity tolerance), so each report should state its definition.

### Maturity Model

| Stage | Characteristics |
| --- | --- |
| 1. Reactive | No formal process, functions plan independently, firefighting dominates |
| 2. Standard S&OP | Monthly meetings exist but focus on reporting, silos persist |
| 3. Enhanced S&OP | Cross-functional reconciliation, constraints considered, basic scenarios |
| 4. Integrated | Product and financial integration, strategic decisions, scenario governance |
| 5. Advanced | Continuous planning, embedded analytics and optimization, extension to partners |

Stage labels and counts vary across frameworks, so this table is a generic synthesis.

### Technology Architecture

IBP can run in spreadsheets, but larger organizations typically use planning platforms. A common architecture includes:

| Component | Function |
| --- | --- |
| Data integration layer | Pulls sales, shipments, inventory, orders, cost, and master data from ERP, CRM, and finance systems |
| Statistical forecasting engine | Baseline forecasts, hierarchy reconciliation, accuracy tracking |
| Product lifecycle workspace | Launch and phase-out plans, analog selection, ramp curves |
| Constraint and optimization engine | Capacity checks, product mix optimization, scenario solving |
| Financial planning module | Converts volumes to revenue, cost, margin, cash, and balance sheet effects |
| Scenario manager | Stores and compares alternative plans and assumptions |
| Collaboration workspace | Captures overrides, assumptions, approvals, and decisions with an audit trail |
| Dashboards and reporting | KPIs, exceptions, executive packs |
| Execution interfaces | Publishes the approved plan to MPS, DRP, MRP, and financial systems |

Vendor product names and module boundaries vary and change over time, so selection should follow the process requirements and data architecture of each organization.

**Data requirements**

- One shared product hierarchy, customer hierarchy, and calendar across demand, supply, and finance.
- Consistent units of measure and conversion rules between volume and monetary values.
- Version control so each approved plan can be reproduced and compared with actuals.
- Separation of unconstrained demand, constrained plan, budget, and actuals.

### Reference Implementation

The following Python sketch implements the scenario statistics, margin-maximizing allocation of a single scarce resource, NPV, cash conversion cycle, gap to plan, price-volume-mix variance, and operating leverage calculations from the worked examples.

**Example**

```python
from math import sqrt

SCENARIOS = {"base": (0.50, 10.0), "upside": (0.25, 13.0), "downside": (0.25, 5.0)}
PRODUCTS = {"A": (40.0, 2.0, 400.0), "B": (30.0, 1.0, 700.0)}  # margin, hours, demand cap
BUDGET = {"revenue": 120.0, "gross_margin": 42.0, "ebit": 14.0}
PROJECTED = {"revenue": 114.0, "gross_margin": 38.0, "ebit": 10.0}
PVM_BUDGET = {"X": (1000.0, 50.0), "Y": (500.0, 100.0)}  # units, price
PVM_ACTUAL = {"X": (900.0, 52.0), "Y": (650.0, 98.0)}


def scenario_stats(scenarios):
    ev = sum(p * v for p, v in scenarios.values())
    var = sum(p * (v - ev) ** 2 for p, v in scenarios.values())
    return ev, sqrt(var)


def best_mix(products, capacity):
    """Optimal for a single binding resource with demand caps (fractional
    knapsack): fill products in descending margin per resource hour."""
    plan, remaining, total = {}, capacity, 0.0
    ranked = sorted(products.items(), key=lambda kv: kv[1][0] / kv[1][1], reverse=True)
    for name, (margin, hours, cap) in ranked:
        qty = float(min(cap, remaining / hours))
        plan[name] = qty
        remaining -= qty * hours
        total += qty * margin
    return plan, total, remaining


def npv(rate, cashflows):
    return sum(cf / (1 + rate) ** t for t, cf in enumerate(cashflows))


def ccc(dio, dso, dpo):
    return dio + dso - dpo


def cash_release(annual_cogs, delta_days):
    return annual_cogs / 365 * delta_days


def gap_to_plan(budget, projected):
    return {k: round(projected[k] - budget[k], 1) for k in budget}


def pvm(budget, actual):
    qb = sum(q for q, _ in budget.values())
    qa = sum(q for q, _ in actual.values())
    avg_pb = sum(q * p for q, p in budget.values()) / qb
    price = sum((actual[k][1] - budget[k][1]) * actual[k][0] for k in actual)
    volume = (qa - qb) * avg_pb
    mix = sum(budget[k][1] * actual[k][0] for k in actual) - qa * avg_pb
    return price, volume, mix


def operating_leverage(contribution_margin, ebit):
    return contribution_margin / ebit


if __name__ == "__main__":
    ev, sd = scenario_stats(SCENARIOS)
    print(f"Expected EBIT: {ev:.2f}  Std dev: {sd:.2f}")

    plan, margin, left = best_mix(PRODUCTS, 1000.0)
    print(f"Mix: {plan}  Margin: {margin:.0f}  Unused hours: {left:.0f}")

    print(f"NPV ($M): {npv(0.10, [-2.0] + [0.6] * 5):.3f}")
    print(f"CCC: {ccc(60, 45, 30)} days -> {ccc(55, 45, 30)} days")
    print(f"Cash release ($M): {cash_release(365.0, 5):.1f}")
    print("Gap to budget:", gap_to_plan(BUDGET, PROJECTED))

    price, volume, mix = pvm(PVM_BUDGET, PVM_ACTUAL)
    print(f"PVM: price={price:.2f} volume={volume:.2f} mix={mix:.2f} "
          f"total={price + volume + mix:.2f}")
    print(f"Operating leverage: {operating_leverage(44.0, 10.0):.1f}x")
```

**Output**



```
Expected EBIT: 9.50  Std dev: 2.87
Mix: {'B': 700.0, 'A': 150.0}  Margin: 27000  Unused hours: 0
NPV ($M): 0.274
CCC: 75 days -> 70 days
Cash release ($M): 5.0
Gap to budget: {'revenue': -6.0, 'gross_margin': -4.0, 'ebit': -4.0}
PVM: price=500.00 volume=3333.33 mix=6666.67 total=10500.00
Operating leverage: 4.4x
```

This sketch is illustrative. The greedy allocation is optimal only for a single binding resource with independent demand caps. Real IBP tools solve multi-resource, multi-period models with solvers, and add hierarchies, constraints, and version management. Exact behavior varies by product and configuration.

### Implementation Roadmap

1. **Assess and baseline:** record current forecast accuracy, service, inventory, margin, and the state of any existing planning process.
2. **Define scope and hierarchy:** choose families, regions, and the shared product, customer, and calendar hierarchies.
3. **Set governance:** name the sponsor and process owner, define decision rights, time fences, and the monthly calendar.
4. **Build the data foundation:** integrate sales, supply, cost, and finance data, and agree on units and conversion rules.
5. **Design the cycle:** define the five steps, their inputs, outputs, templates, and attendance.
6. **Add financial integration:** build the volume-to-value bridge and the reconciliation to budget.
7. **Add scenarios and risk:** define named scenarios, triggers, and the risk register.
8. **Pilot and tune:** run a limited scope for several cycles, and adjust the process and metrics.
9. **Scale and extend:** add families and regions, and extend shared planning to key suppliers and customers.

### Failure Modes and Limitations

| Failure mode | Symptom | Corrective action |
| --- | --- | --- |
| Meetings become status reports | No decisions and no plan changes | Require a recommendation and a decision list at every executive meeting |
| Finance disconnected | Volume plan and budget disagree and nobody owns the gap | Include finance in reconciliation and require a gap-to-plan view |
| Unconstrained and constrained views mixed | The plan promises volume supply cannot deliver | Keep the views separate and visible |
| Forecast gaming | Sales inflate or sandbag to protect targets | Track bias and FVA by contributor, and decouple forecast metrics from compensation |
| Portfolio decisions made elsewhere | Launches and exits surprise supply | Make product management review a formal first step |
| Scenarios without triggers | Responses are improvised after events | Pre-agree triggers, owners, and responses |
| Plan ignored by execution | MPS and MRP diverge from the approved plan | Monitor the plan-to-MPS consistency check |
| Excess detail | Meetings drift into item-level debate | Keep the process at family level and delegate detail |
| Horizon shorter than capacity lead time | Capacity decisions arrive too late | Extend the horizon beyond the longest capacity or sourcing lead time |
| Spreadsheet sprawl | Several versions and no audit trail | Use a controlled data model and versioned plans |

**Limitations**

- **Aggregate accuracy can hide item-level problems.** A family can meet its total while individual items are out of stock or overstocked.
- **Monthly cadence can be slow in volatile conditions.** Many organizations add event-triggered reviews and shorter-horizon demand sensing.
- **Models simplify.** Probability-weighted scenarios, linear cost assumptions, and fixed cost splits are approximations.
- **Behavior dominates tooling.** Incentives, trust, and executive engagement determine outcomes more than software does.
- **Reported benefits vary.** Published claims about improvements in margin, inventory, and service from IBP depend heavily on baseline maturity and implementation quality, and independent evidence strength varies [Unverified].

**Key Points**

- IBP is a monthly, cross-functional process that integrates product, demand, supply, and finance into one approved plan, and links it to strategy over a 24 to 36 month rolling horizon.
- It extends S&OP with a product management review, full financial reconciliation, routine scenarios, and strategic decision-making.
- The five-step cycle is product management review, demand review, supply review, integrated reconciliation review, and management business review.
- Constrained resources should be allocated by margin per unit of the constraint, and the shadow price of the constraint guides decisions on overtime and investment.
- Financial integration converts volume to revenue, margin, cash, and working capital, and compares the result to budget through gap-to-plan and variance analysis.
- Scenarios carry quantified effects, probabilities, triggers, and pre-agreed responses, which shortens decision time.
- In tiered structures, each tier's plan becomes an input to the next tier's. Shared horizons, ranges, flexibility bands, and aligned calendars reduce distortion.
- Governance (fixed calendar, decision rights, assumptions register, version control) determines whether the process produces decisions.

**Conclusion**

Integrated Business Planning is the management layer that turns strategy, portfolio choices, demand, supply capability, and financial targets into one committed plan. It does this by keeping the unconstrained market view separate from what supply can deliver, by quantifying options and scenarios in volume, margin, and cash, and by assigning every decision to an owner with defined authority. Within a tiered supply structure it is the point where demand signals become capacity and material commitments, so the quality of shared horizons, ranges, and calendars between tiers influences how much variability travels upstream. Its results depend as much on disciplined behavior and executive engagement as on the quality of its models and tools.

**Related Topics**

- Sales and Operations Planning and the monthly consensus cycle
- Statistical forecasting, hierarchical reconciliation, and forecast value added
- Product lifecycle management and new product introduction planning
- Aggregate planning optimization and linear programming
- Capacity planning and constraint management
- Master Production Schedule development and time fences
- Materials Requirements Planning and multilevel BOM explosion
- Distribution Requirements Planning and multi-echelon replenishment
- Demand Driven Planning and buffer positioning
- Supply chain scenario planning and risk management
- Financial planning, working capital management, and variance analysis
- Collaborative planning with suppliers and customers (extended IBP, CPFR)
- Bullwhip effect measurement and mitigation
- Planning performance metrics and governance