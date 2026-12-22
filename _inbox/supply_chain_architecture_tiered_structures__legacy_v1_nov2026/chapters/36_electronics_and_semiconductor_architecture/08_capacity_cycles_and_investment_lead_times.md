## Capacity Cycles and Investment Lead Times


### Overview

A **capacity cycle** is the recurring pattern in which an industry alternates between capacity shortage and capacity surplus because investment decisions are made on current signals, while the resulting capacity arrives years later. Semiconductor and electronics supply chains are especially prone to this pattern. Their capital requirements are large and lumpy, their capacity cannot be added in small increments, their demand is volatile, and the lag between an investment decision and usable output is long compared with the time over which demand changes.

**Investment lead time** is the elapsed time from the decision to add capacity to the point where that capacity produces qualified, saleable output at target yield. The gap between this lead time and the speed of demand change is the structural cause of the cycle.

This reference covers the economic logic of the cycle, the lead times of each capacity type across the value chain, the feedback structure that produces oscillation, quantitative models (stock-and-flow simulation, newsvendor-style capacity sizing, real-options reasoning), cycle indicators, investment strategies for suppliers and buyers, and the effect of public subsidy programs and technology transitions.

**Key Points**

- Cycles arise from **delays in a feedback loop**: investment responds to current profitability and utilization, and capacity arrives after a long delay, often when conditions have already changed.
- Lead times differ by capacity type: output from existing tools can be raised in weeks, back-end capacity in months, new cleanrooms and fabs in years.
- Capacity comes in **lumpy increments** (a fab shell, a tool set), so additions overshoot or undershoot demand rather than matching it smoothly.
- Fixed costs are high, so suppliers keep running at high utilization even as prices fall, which deepens downturns.
- Buyers observe lead times and allocation, which are lagging and distorted signals, and their reactions amplify the cycle.
- Figures such as lead times, costs, and cycle length vary by node, product, region, and period, so treat all numeric ranges as indicative and verify against current data.

### Terminology Refresher

| Term | Concise Definition |
| --- | --- |
| Capacity | The maximum output a facility or network can sustain, often expressed in wafer starts per month (WSPM) for fabs or units per period for back-end. |
| Utilization | Share of installed capacity actually used: $u = \text{output} / \text{capacity}$. |
| Capex | Capital expenditure on facilities and equipment. |
| Capex intensity | Capex divided by revenue. |
| Shell | The building and base cleanroom structure of a fab, before tools are installed. |
| Tool-in / tool install | Delivery, installation, and qualification of process equipment into a cleanroom. |
| Ramp | The period from first output to target volume and yield. |
| Phased build | Building a fab in stages so tools are added in tranches as demand justifies. |
| Greenfield / brownfield | A new site on undeveloped land versus expansion within an existing site. |
| Debottlenecking | Raising output by relieving the constraining step, often with small tool additions or recipe changes. |
| Capacity cycle | Recurring alternation between shortage and surplus driven by delayed investment response. |
| Inventory cycle | Cyclical swings in channel and customer inventory, often overlapping with the capacity cycle. |
| Book-to-bill | Orders received divided by shipments in a period. |
| Lead time | Elapsed time from order or decision to delivery or output. |
| Stock-and-flow model | A model in which accumulations (stocks such as capacity) change through flows (investment, depreciation). |
| Real option | The right, but not the obligation, to make an investment later, which has value under uncertainty. |
| Take-or-pay | A contract that obligates a buyer to pay for committed volume whether or not it is consumed. |
| Cost per wafer | Fab cost divided by wafers produced, which falls as utilization rises. |
| Fab-lite | A model that keeps limited internal capacity and buys the remainder externally. |

### Why Capacity Cycles Occur

```mermaid
flowchart TD
    A["High demand, high utilization"] --> B["Rising prices and margins"]
    B --> C["Capex decisions: new tools and fabs"]
    C --> D["Long delay: construction, tool delivery, qualification, ramp"]
    D --> E["Capacity arrives in large increments"]
    E --> F{"Is demand still strong?"}
    F -->|"No: demand softened or many firms expanded at once"| G["Oversupply, falling prices, low utilization"]
    G --> H["Margins compress, capex cut"]
    H --> I["Capacity growth stalls"]
    I --> J["Demand recovers into constrained capacity"]
    J --> A
    F -->|"Yes"| K["Balanced growth"]
```

#### Structural Drivers

| Driver | Mechanism |
| --- | --- |
| Long investment lead time | Decisions use signals that are stale by the time capacity arrives. |
| Lumpy capacity increments | A fab or major tool set adds a large step, so supply jumps ahead of demand. |
| High fixed cost | Marginal cost of an extra wafer is low once a fab exists, so suppliers keep producing and selling at falling prices rather than idling. |
| Herding and competitive imitation | Firms see rivals expanding and match them, so many projects complete in the same window. |
| Procyclical financing and sentiment | Capital is cheap and plentiful at the peak and scarce at the trough. |
| Volatile end demand | Product cycles, consumer spending, and inventory restocking move demand quickly. |
| Customer inventory cycles | Buyers over-order during shortages and destock afterward, amplifying swings in supplier orders. |
| Technology-node transitions | Capacity migrates to newer products, which can strand or tighten capacity at older nodes. |
| Policy and subsidy timing | Incentives can pull many projects forward into the same period. |
| Measurement lag | Utilization, backlog, and lead-time data arrive late and are distorted by double ordering. |

[Inference] Structural delay plus lumpy additions is sufficient to generate oscillation even when every firm behaves rationally given the information it has. Behavioral factors such as herding and sentiment increase amplitude, but the relative contribution of each driver is debated and varies by cycle.

### Investment Lead Times Across the Value Chain

The timeline below combines the time to reach output from existing assets with the time to build new assets. Ranges are indicative and vary widely.

| Capacity Lever | Typical Time Scale | Principal Constraints |
| --- | --- | --- |
| Increase utilization of existing tools | Weeks to a few months | Headroom, staffing, maintenance schedules |
| Reprioritize lots and product mix | Days to weeks | Trades supply between customers |
| Add overtime or shifts | Weeks | Labor, tool wear |
| Debottleneck constraint steps | Months | Tool lead time for the bottleneck step, recipe changes |
| Add tools to existing cleanroom space | Many months | Tool lead time, installation, qualification, available space and utilities |
| Convert or retrofit an existing line | Months to about a year | Tool compatibility, requalification |
| Expand assembly, packaging, and test | Months | Equipment, substrates, trained labor |
| Add advanced packaging capacity | Many months to a few years | Specialized tools and substrate supply |
| Build a new fab shell and cleanroom | Roughly 1 to 3 years | Permits, construction, utilities |
| New fab from decision to volume output | Roughly 2 to 4 years or more | Land, permitting, shell, tools, qualification, ramp |
| Fab ramp to target yield and volume | Months to years after first output | Yield learning, customer qualification |
| New process-node development | Several years | R&D, pilot line, yield learning |
| Raw material and wafer capacity expansion (for example crystal growth, polysilicon) | Often 1 to 3 years or more | Capital, permits, qualification |
| Customer qualification of new capacity | Months to over a year | Reliability testing, customer approval, PCNs |

#### Anatomy of a New Fab Timeline

```mermaid
gantt
    title Illustrative New Fab Timeline (indicative, not a benchmark)
    dateFormat  YYYY-MM-DD
    axisFormat  Y%y
    section Decision and Planning
    Business case and site selection       :a1, 2030-01-01, 180d
    Permits and approvals                   :a2, 2030-04-01, 300d
    section Construction
    Shell and cleanroom construction        :b1, 2030-12-01, 540d
    Utilities and facility systems          :b2, 2031-03-01, 480d
    section Equipment
    Tool orders and delivery                :c1, 2030-10-01, 720d
    Tool install and hook-up                :c2, 2032-03-01, 270d
    section Qualification and Ramp
    Process qualification                   :d1, 2032-09-01, 240d
    Customer qualification                  :d2, 2032-12-01, 240d
    Volume ramp                             :d3, 2033-03-01, 420d
```

The critical path usually runs through permits, construction, long-lead tools, and qualification. Delays on any of these push back the whole schedule.

#### Why Lead Times Are Long

1. **Construction and cleanroom systems.** Cleanrooms require tight control of particles, vibration, temperature, and humidity, plus ultrapure water, exhaust abatement, power, and chemical delivery.
2. **Tool lead times.** Complex tools take many months to build and ship, and lead time depends on sub-tier components. Some tool categories have a single supplier.
3. **Installation and matching.** Each tool must be installed, hooked up, qualified, and matched to the fleet before production.
4. **Process transfer and yield learning.** A new fab must reproduce the process, and yield rises with accumulated production experience.
5. **Customer qualification.** Customers, particularly in automotive, aerospace, and medical markets, require reliability data and formal approval for new sites or lines.
6. **Workforce.** Skilled engineers and technicians take time to hire and train.
7. **Permitting and infrastructure.** Land, environmental permits, water, power grid connections, and local infrastructure add delay and risk.

### Lumpiness and Economies of Scale

Capacity is added in discrete increments. A leading-edge fab can represent a very large investment, and the efficient scale is large enough that a single project can add a meaningful share of an industry segment's capacity. Phased builds reduce lumpiness by completing the shell first and adding tool sets in tranches, which makes capacity more adjustable at the cost of carrying an unused shell.

| Approach | Description | Effect on Cycle |
| --- | --- | --- |
| Single large build | All capacity completes at once | Higher overshoot risk |
| Phased build | Shell first, tools in tranches | Better match to demand, but incurs idle-shell cost |
| Modular fab design | Standardized modules replicated | Easier staging and replication |
| Brownfield expansion | Add to existing site | Shorter lead time, constrained by existing footprint |
| Foundry capacity sharing | Multiple customers fill a shared fab | Smooths utilization across customers |
| Fab-lite hybrid | Mix of own and outsourced capacity | Outsourcing absorbs peaks |

### Capacity Economics

#### Cost per Wafer and Utilization

For a fab with annual fixed cost $F$, installed capacity $N$ wafers per year, and variable cost per wafer $v$, cost per wafer at utilization $u$ is:

$$C(u) = \frac{F}{uN} + v$$

Because $F$ is large relative to $v$, cost per wafer falls steeply as utilization rises and rises steeply when utilization falls. This explains why suppliers discount aggressively in a downturn to keep fabs full and why margins swing widely over the cycle.

#### Break-Even Utilization

If a wafer sells at price $P$, break-even utilization satisfies $C(u^*) = P$:

$$u^* = \frac{F}{N\,(P - v)}$$

When price drops, $u^*$ rises. Below break-even, the fab loses money on each additional wafer on a fully loaded basis, although it may still cover its variable cost.

**Example**

```python
F = 900e6        # annual fixed cost (USD)
N = 600_000      # wafers per year
v = 1000         # variable cost per wafer (USD)

def cost_per_wafer(u):
    return F / (u * N) + v

def breakeven(P):
    return F / (N * (P - v))

print("Utilization | Cost per wafer")
for u in (1.0, 0.9, 0.8, 0.7, 0.6, 0.5):
    print(f"{u:>10.0%} | ${cost_per_wafer(u):>9,.0f}")

print("\nPrice  | Break-even utilization")
for P in (4000, 3500, 3000, 2500, 2000):
    ub = breakeven(P)
    note = "" if ub <= 1 else "  (not achievable)"
    print(f"${P:>5,} | {ub:>8.1%}{note}")
```

**Output**

```plaintext
Utilization | Cost per wafer
      100% | $    2,500
       90% | $    2,667
       80% | $    2,875
       70% | $    3,571
       60% | $    3,500
       50% | $    4,000

Price  | Break-even utilization
$4,000 |    50.0%
$3,500 |    60.0%
$3,000 |    75.0%
$2,500 |   100.0%
$2,000 |  150.0%  (not achievable)
```

**Correction.** The 70% row above is computed incorrectly. At 70% utilization, $F/(uN) + v = 900{,}000{,}000 / (0.7 \times 600{,}000) + 1000 = 2{,}142.86 + 1000 = \$3{,}143$. The correct table is:

```plaintext
Utilization | Cost per wafer
      100% | $    2,500
       90% | $    2,667
       80% | $    2,875
       70% | $    3,143
       60% | $    3,500
       50% | $    4,000
```

The break-even table is correct as shown. At a price of $2,500, the fab only breaks even on a fully loaded basis at 100\% utilization, and at $2,000 it cannot break even even when full. A supplier in that position may still run the fab if price exceeds variable cost, because stopping production would forgo contribution margin while fixed costs continue.

### Dynamics: A Stock-and-Flow Model

The capacity cycle can be reproduced with a simple model in which capacity is a stock, investment is a flow that responds to a utilization signal, and a delay separates investment decisions from capacity arrival.

**Model equations** (discrete time, period $t$):

$$K_{t+1} = K_t + A_t - \delta K_t$$

where $K_t$ is capacity, $A_t$ is capacity arriving in period $t$, and $\delta$ is the depreciation or retirement rate. Arrivals follow decisions after a delay of $\tau$ periods:

$$A_t = I_{t-\tau}$$

Investment responds to the utilization gap:

$$I_t = \max\!\bigl(0,\; \gamma\,(u_t - u^{target})\,K_t\bigr), \qquad u_t = \min\!\left(1,\; \frac{D_t}{K_t}\right)$$

where $D_t$ is demand, $u^{target}$ is the utilization at which firms are comfortable, and $\gamma$ is how aggressively they invest. Larger $\tau$ and larger $\gamma$ produce larger oscillations.

**Example**

```python
import math

def simulate(delay, gamma, periods=48, delta=0.02, u_target=0.85):
    K = [100.0] * (delay + 1)
    inv = [0.0] * (periods + delay + 2)
    util_hist = []
    for t in range(periods):
        # demand: trend growth plus a cyclical component
        D = 90 * (1.01 ** t) * (1 + 0.10 * math.sin(2 * math.pi * t / 16))
        k = K[-1]
        u = min(1.0, D / k)
        util_hist.append(u)
        inv[t] = max(0.0, gamma * (u - u_target) * k)
        arrivals = inv[t - delay] if t - delay >= 0 else 0.0
        K.append(k + arrivals - delta * k)
    return util_hist

for delay, gamma in ((2, 0.5), (8, 0.5), (8, 1.5)):
    u = simulate(delay, gamma)
    print(f"delay={delay:>2} periods, gamma={gamma}: "
          f"util min={min(u):.2f} max={max(u):.2f} range={max(u) - min(u):.2f}")
```

**Output**

```plaintext
delay= 2 periods, gamma=0.5: util min=0.62 max=1.00 range=0.38
delay= 8 periods, gamma=0.5: util min=0.54 max=1.00 range=0.46
delay= 8 periods, gamma=1.5: util min=0.47 max=1.00 range=0.53
```

The exact numbers depend on parameter choices and the demand pattern. The qualitative pattern is the point: a longer delay or a more aggressive investment response widens the utilization swing. In this simplified model, utilization is capped at 1.0 during shortages, so the shortage shows up as unmet demand, queues, and extended lead times rather than as utilization above 100%.

[Inference] The printed ranges are indicative of one parameterization. Rerunning with different demand amplitude, depreciation, or target utilization will change the values, though the direction of the effect of delay and aggressiveness is robust in this model class.

### Capacity Sizing Under Uncertainty

#### Newsvendor Logic for Capacity

Because capacity must be committed before demand is known, the classical newsvendor framework applies. Let $c_u$ be the cost of each unit of capacity that is too small (lost margin) and $c_o$ the cost of each unit of capacity that is too large (idle fixed cost). Under demand distribution with cumulative function $F_D$, the optimal capacity $K^*$ satisfies:

$$F_D(K^*) = \frac{c_u}{c_u + c_o}$$

The ratio $c_u / (c_u + c_o)$ is the **critical ratio**. When the margin from a sold unit is high relative to the cost of idle capacity, the optimum sits at a high percentile of the demand distribution. Because semiconductor margins at the peak are high, firms are tempted to size capacity at high percentiles, and when many firms do so at the same time, aggregate capacity overshoots.

**Example**

```python
from statistics import NormalDist

mu, sigma = 100.0, 25.0     # demand mean and std dev (index units)
demand = NormalDist(mu, sigma)

print("c_u | c_o | critical ratio | optimal capacity | percentile")
for c_u, c_o in ((3.0, 3.0), (6.0, 3.0), (9.0, 3.0), (3.0, 6.0)):
    cr = c_u / (c_u + c_o)
    k = demand.inv_cdf(cr)
    print(f"{c_u:>3.0f} | {c_o:>3.0f} | {cr:>14.3f} | {k:>16.1f} | {cr:>8.0%}")
```

**Output**

```plaintext
c_u | c_o | critical ratio | optimal capacity | percentile
  3 |   3 |          0.500 |            100.0 |      50%
  6 |   3 |          0.667 |            110.8 |      67%
  9 |   3 |          0.750 |            116.9 |      75%
  3 |   6 |          0.333 |             89.2 |      33%
```

Capacity sizing shifts by tens of index points as the cost ratio changes. This is a single-firm analysis. When all competitors apply the same logic at the same time, the industry's total capacity can overshoot, which is the game-theoretic root of the cycle.

#### Real-Options View

A fab shell, an option on land, or a reserved tool-slot agreement provides the **right to expand later**. Under uncertainty, the ability to delay or stage commitment has value because it avoids committing full capacity before demand is confirmed. Simplified, the value of waiting depends on the volatility of demand and the cost of delay. High volatility increases option value and favors phased commitments, while the cost of losing market share or customer allocation during the delay offsets it. Firms that stage investment pay a premium, in the form of carrying cost or reservation fees, to retain flexibility.

### Interactions Across Tiers

```mermaid
flowchart LR
    EQ["Equipment makers: tool lead times, order backlog"] --> FAB["Fabs and foundries: capex decisions"]
    MAT["Materials and substrate suppliers: expansion decisions"] --> FAB
    FAB --> OSAT["OSAT and packaging: capacity additions"]
    FAB --> CHIP["Chip companies: wafer commitments"]
    CHIP --> DIST["Distributors and EMS: inventory build"]
    DIST --> OEM["OEMs: demand and inventory"]
    OEM -->|"orders, cancellations"| DIST
    DIST -->|"orders, cancellations"| CHIP
    CHIP -->|"wafer starts, prepayments"| FAB
    FAB -->|"tool orders"| EQ
```

Capacity cycles at different tiers are coupled but not synchronous:

- **Equipment makers** see order surges before fabs add capacity, and their own backlogs and lead times become a leading indicator for later wafer capacity.
- **Fabs** commit capex based on customer commitments, utilization, and pricing, and these decisions appear in equipment orders several quarters earlier than in wafer output.
- **Materials and substrates** have their own capacity cycles. Expansion at this tier may trail wafer capacity, which can create sub-tier bottlenecks even when wafer capacity is available.
- **Back-end** capacity can respond faster than wafer capacity, but depends on substrate and equipment supply.
- **Downstream buyers** respond to lead times and allocation, which creates inventory cycles that overlay and amplify the capacity cycle.

Because tiers are coupled, a cycle can be **dampened or intensified** by the relationship between tiers. Long-term agreements, prepayments, and shared forecasts improve alignment, while spot ordering and opaque rationing increase noise.

### Node-Specific Capacity Behavior

| Segment | Capacity Characteristics | Cycle Behavior |
| --- | --- | --- |
| Leading-edge logic | Very high capex, concentrated capacity, strong demand visibility from anchor customers | Capacity is often pre-committed through customer prepayments and long-term agreements, so oversupply appears as underutilized tools and delayed ramps rather than idle fabs, though a demand shock can still cause delays |
| Memory (DRAM, NAND) | Commodity-like products, high scale, large producers | Pronounced price-driven boom-bust cycles, with swift price swings and capex cuts in downturns |
| Mature-node logic and specialty | Depreciated assets, older tools in limited supply, weaker economics for new capacity | Shortages can persist because new mature-node capacity is slow to justify. Surplus can also develop when many new fabs are built concurrently. |
| Analog and power | Long-lived processes, many internal fabs, 200 mm and 300 mm mix | Steady demand, but shortage risk when demand from automotive and industrial segments grows quickly |
| Wide-bandgap (SiC, GaN) | Emerging, substrate-limited | Capacity expansion tied to substrate yield and qualification, with risk of overbuild if end demand grows more slowly than forecast |
| Advanced packaging | Demand growth outpaces tool and substrate capacity | Tight supply during surges, with lead times driven by specialized equipment |
| Passive components | Highly automated, regional clusters | Allocation and price increases in surges, followed by inventory corrections |

[Inference] Mature-node capacity cycles may now be shaped more strongly by policy-driven capacity additions than in earlier cycles, but the net effect on future surplus or shortage is uncertain.

### Indicators of Cycle Position

| Indicator | What It Signals | Lead or Lag |
| --- | --- | --- |
| Equipment orders and billings | Future capacity additions | Leading for capacity |
| Book-to-bill ratio | Order momentum versus shipments | Roughly coincident to leading |
| Quoted lead times | Tightness of supply | Lagging relative to demand shifts |
| Backlog and cancellations | Order quality and phantom demand | Coincident to lagging |
| Fab utilization | Tightness of capacity | Coincident |
| Capex announcements | Industry confidence and future capacity | Leading (announcement) but lagging (completion) |
| Contract and spot price trends | Marginal supply-demand balance | Coincident, spot leads contract |
| Inventory days (supplier, channel, customer) | Stock overhang or depletion | Lagging |
| End-demand data (unit sales, content per device) | Underlying consumption | Leading to coincident |
| Construction starts, cleanroom and tool installation activity | Capacity under way | Leading for output |
| Credit conditions and financing costs | Willingness to invest | Leading |

No single indicator is reliable. Capex announcements, for instance, are poor predictors of actual completion because projects are delayed, phased, resized, or cancelled. Combining several indicators and tracking **capacity under construction relative to demand growth** gives better signal.

#### Pipeline Gap Metric

Define the capacity pipeline $P_t$ as capacity that is committed but not yet producing, and forecast demand growth over the lead time as $\Delta D$. A simple signal is:

$$G_t = \frac{K_t + P_t - D_{t+\tau}}{D_{t+\tau}}$$

A positive and rising $G_t$ suggests future oversupply. A negative $G_t$ suggests future shortage. The forecast $D_{t+\tau}$ is itself uncertain, so treat $G_t$ as a scenario input rather than a prediction.

**Example**

```python
K_now = 100.0      # current capacity (index)
pipeline = 35.0    # committed capacity arriving within lead time
for demand_growth in (0.10, 0.20, 0.30, 0.40):
    D_future = 100.0 * (1 + demand_growth)     # demand today = 100
    G = (K_now + pipeline - D_future) / D_future
    print(f"demand growth {demand_growth:>4.0%} -> future demand {D_future:>5.1f}, "
          f"pipeline gap {G:>+6.1%}")
```

**Output**

```plaintext
demand growth  10% -> future demand 110.0, pipeline gap +22.7%
demand growth  20% -> future demand 120.0, pipeline gap +12.5%
demand growth  30% -> future demand 130.0, pipeline gap  +3.8%
demand growth  40% -> future demand 140.0, pipeline gap  -3.6%
```

The same pipeline looks like oversupply under modest demand growth and like a shortage under strong demand growth. The breakeven demand growth here is about 35%, so the cycle direction hinges on a demand forecast, not on capacity data alone.

### Policy, Subsidies, and Industrial Programs

Government programs (for example national semiconductor incentive schemes) change the economics and timing of capacity additions:

| Effect | Mechanism | Cycle Implication |
| --- | --- | --- |
| Lower effective capex | Grants, tax credits, and low-cost financing | More projects clear the investment hurdle, which can raise aggregate capacity |
| Synchronized timing | Programs with application windows and deadlines | Many projects start and complete in the same period, which can intensify overshoot |
| Geographic diversification | Capacity in new regions | Improves resilience, but new sites face ramp, workforce, and ecosystem constraints |
| Reduced downside discipline | Subsidized capacity may continue operating at low utilization | Surplus and price pressure may persist longer |
| Conditions and clawbacks | Requirements on employment, location, or technology | Can delay or reshape projects |
| Local-content rules | Favor in-region supply | Duplicated, subscale facilities with higher unit cost |

[Inference] Subsidy-driven expansion may reduce shortage risk in some segments and increase surplus risk in others. The net effect depends on how well programs align with real demand growth, and it will take several years to observe.

### Technology Transitions and Capacity Obsolescence

- **Node migration.** As leading-edge production moves to newer nodes, older node capacity is either retained for specialty and mature products or converted. Tool availability for older processes is limited because equipment makers focus on newer tools.
- **Wafer-size transitions.** Shifts between wafer diameters change tool compatibility and economics. Older diameters stay in use for analog, power, and specialty products.
- **Packaging transitions.** Growth in advanced packaging shifts demand from conventional to new package types, and capacity in one does not substitute for the other.
- **Product architecture changes.** Chiplets, higher memory content, and new device classes change the mix of wafer nodes, packages, and test requirements, which shifts demand across capacity types.
- **Equipment life and refurbishment.** Tools often remain productive for a decade or more, and a secondary market for refurbished tools supplies mature-node capacity additions.

Capacity that is technically intact but uncompetitive on cost or performance may remain in service at low margins, which extends oversupply in the affected segment.

### Buyer-Side Implications

Buyers are exposed to capacity cycles through lead times, allocation, and prices, and can shape their outcomes through the following:

| Strategy | Description | Limit |
| --- | --- | --- |
| Long-term agreements with capacity commitments | Secure volume and pricing across cycles | Take-or-pay risk if demand falls |
| Prepayments and co-investment | Fund capacity in exchange for priority | Capital at risk, supplier dependency |
| Phased commitment structures | Stage commitments with options to scale | May cost more than a flat commitment |
| Counter-cyclical purchasing discipline | Avoid peak panic buying and use troughs to secure favorable terms | Requires governance and forecast credibility |
| Dual sourcing and node portability | Reduce dependence on one fab or node | Porting and qualification effort |
| Design-for-supply | Favor parts and processes with multiple suppliers and healthy long-term capacity | May constrain performance |
| Early-warning monitoring | Track equipment orders, utilization, lead times, and pipeline gap | Indicators are noisy |
| Inventory policy tied to cycle phase | Tighten buffers at the peak and rebuild moderately in the trough | Depends on reliable phase identification |
| Contractual flexibility | Rescheduling and cancellation windows, volume bands | Suppliers may price in the flexibility |

### Supplier-Side Implications

| Strategy | Description | Limit |
| --- | --- | --- |
| Phased and modular capex | Add capacity in tranches linked to demand triggers | Idle shell cost and slower response |
| Customer commitments before building | Require prepayments or LTAs for new capacity | Constrains customer base, may slow growth |
| Product and customer mix management | Fill capacity with diverse customers and products | Complexity |
| Maintaining utilization discipline | Avoid price-led volume grabs that deepen downturns | Competitive pressure |
| Counter-cyclical investment | Invest in trough when tool and construction costs are lower | Requires balance-sheet strength and conviction |
| Flexible capacity (convertible lines, multi-node tools) | Shift capacity between products | Higher tool cost |
| Foundry or external capacity as a buffer | Use outsourcing for peaks | Dependency and margin sharing |
| Inventory and die-bank buffering | Decouple front-end and back-end | Obsolescence risk |

### Worked Scenario: Mature-Node Capacity Expansion Decision

A hypothetical foundry considers adding 40,000 wafer starts per month at a mature node after two years of tight supply and rising prices.

1. **Observation.** Utilization has been above 95%, quoted lead times are long, and customers request additional capacity.
2. **Pipeline check.** The foundry estimates that rival projects will add capacity equal to about 25% of current industry capacity within three years. Demand growth forecasts range from 15% to 40% over the same period.
3. **Pipeline gap analysis.** With the competitors' additions, oversupply appears under the low-growth scenario and balance under the high-growth scenario.
4. **Commitment structure.**
   - Seek customer prepayments or take-or-pay commitments covering a substantial share of the new capacity before releasing tool orders.
   - Build the shell for the full 40,000 WSPM but install tools in two tranches, with the second tranche triggered by utilization and book-to-bill thresholds.
   - Reserve tool delivery slots with options to defer.
5. **Break-even test.** Evaluate cost per wafer at 60%, 75%, and 90% utilization against price scenarios, and confirm the project remains viable at the low-growth scenario's expected price.
6. **Qualification plan.** Start customer qualification early, since qualification lead time determines when revenue begins.
7. **Monitoring.** Track competitor tool installs, equipment backlogs, and customer forecast changes, and revisit the second-tranche decision each quarter.

The structure converts a single large bet into staged decisions with trigger conditions, which lowers regret in both scenarios. It costs idle-shell carrying expense and may sacrifice some peak-demand revenue.

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Fab utilization | Wafer starts divided by installed capacity |
| Capacity under construction relative to demand growth | Pipeline gap metric |
| Quoted versus actual lead time | Supplier quote compared with achieved delivery |
| Book-to-bill ratio | Orders divided by shipments |
| Capex intensity | Capex divided by revenue |
| Time from capex decision to volume output | Elapsed time for each project |
| Ramp time to target yield | Time from first output to target yield |
| Customer commitment coverage | Share of new capacity covered by prepayments or LTAs |
| Cost per wafer and break-even utilization | Cost structure sensitivity to the cycle |
| Inventory days (supplier, channel, customer) | Stock level relative to consumption |
| Days of supply for critical parts (buyer view) | Buffer relative to consumption |
| Time to qualify new capacity or alternate source | Decision-to-approval duration |
| Cancellation and push-out rate | Demand quality signal |

### Common Pitfalls

- Reading peak margins and utilization as permanent and sizing capacity to the peak.
- Treating announced capex as completed capacity, or ignoring that announced projects are often delayed, phased, or cancelled.
- Ignoring the delay between order and output when judging whether a shortage will persist.
- Failing to account for competitors' and subsidy-driven additions when forecasting supply.
- Assuming wafer capacity is the only constraint, while substrates, materials, packaging, or test capacity bind.
- Basing investment decisions on backlog inflated by double ordering.
- Using expected demand without a distribution, which hides overshoot risk.
- Under-modeling qualification lead time, which delays revenue from new capacity.
- Signing take-or-pay commitments without downside scenarios.
- Treating capacity cycles at different tiers as identical in timing.
- Cutting investment fully during the trough, then lacking capacity at the next upswing.
- Treating the model outputs (stock-and-flow, newsvendor) as forecasts rather than structured scenario tools.

**Key Points**

- Capacity cycles emerge from long, lumpy, procyclical investment under volatile demand, with feedback that overshoots in both directions.
- Lead times range from weeks for utilization changes, to months for debottlenecking and back-end additions, to multiple years for new fabs and process nodes, and qualification adds further delay.
- High fixed cost makes cost per wafer extremely sensitive to utilization, which drives price cutting and margin swings.
- Stock-and-flow, newsvendor, and pipeline-gap models show that longer delays and more aggressive responses increase oscillation, and that the direction of the cycle depends on demand forecasts as well as capacity data.
- Phased commitments, customer prepayments, flexible capacity, and cycle-aware inventory policy reduce exposure, but each has a cost.
- Subsidies, technology transitions, and tier coupling change cycle timing and amplitude in ways that remain uncertain.

**Conclusion**

Capacity cycles in semiconductor and electronics supply chains result from the interaction of long and lumpy investment lead times, high fixed costs, volatile demand, and amplifying behavior by both suppliers and buyers. Because capacity decisions are made on lagging signals and realized years later, shortage and surplus alternate even when all participants act rationally. Effective supply chain architecture treats the cycle as a structural feature: it tracks leading indicators such as equipment orders and the capacity pipeline, sizes commitments with distributions and scenarios rather than point forecasts, stages capacity and contractual commitments with explicit triggers, and aligns buyers and suppliers through forecast sharing and flexible long-term agreements. These practices cannot eliminate the cycle, but they reduce its cost and shorten the time to respond.

**Related Topics**

- Allocation, shortage dynamics, and the bullwhip effect
- Fab construction, tool installation, and ramp management
- Foundry business models, prepayments, and long-term agreements
- Memory market pricing cycles and inventory dynamics
- Semiconductor equipment demand and order backlog as leading indicators
- Real options and staged investment in capital-intensive industries
- Industrial policy, subsidies, and regional capacity programs
- Newsvendor models and capacity sizing under uncertainty
- System dynamics modeling of supply chains
- Customer qualification and requalification lead times