## Beer Game and Supply Chain Simulation Sessions


### Session Overview

This lab series uses the **Beer Game** and related simulations to let participants experience, measure, and counteract the dynamics that distort demand signals across a multi-tier supply chain. The Beer Game is a role-playing simulation of a four-echelon serial chain (retailer, wholesaler, distributor, factory) in which each role sees only its own inventory and the orders from its immediate downstream neighbor.

The game originated in the system dynamics research tradition at MIT in the 1960s, associated with Jay Forrester's *Industrial Dynamics*. It was later studied experimentally by John Sterman (1989) and popularized more widely through systems-thinking literature. Details of origin vary by source, so treat the history as approximate.

The **bullwhip effect** is the phenomenon in which the variability of orders grows as one moves upstream from the end customer toward the raw-material supplier, even when end-customer demand is stable or only mildly variable. Lee, Padmanabhan, and Whang (1997) formalized four operational causes: demand signal processing, order batching, price fluctuation, and rationing and shortage gaming.

A **tiered supply chain structure** classifies suppliers by contractual distance from the buying company. Tier 1 suppliers sell directly to the buyer, Tier 2 suppliers sell to Tier 1, and so on upstream. The Beer Game is a compact laboratory for this structure because each added tier adds delay, information loss, and an additional decision-maker.

**Key Points**

- The game demonstrates that dysfunction can arise from **system structure** (delays, limited information, feedback) and human decision rules, even when every participant is competent and well-intentioned.
- The core learning outcomes are measured, not anecdotal: order variance ratios, cost distribution, and inventory and backlog oscillation are collected and compared across rounds.
- Simulation results depend on parameters, policies, and participants. Numbers in this document are illustrative and meant for calibration of the facilitation, not benchmarks.

### Learning Objectives

By the end of the sessions, participants can:

- Explain the stock-and-flow structure (inventory, backlog, supply line) and the delays that create oscillation.
- Run a facilitated Beer Game session, capture data, and compute bullwhip and cost metrics by echelon.
- Distinguish behavioral causes (misperception of feedback, supply-line neglect, gaming) from structural and operational causes (batching, price, lead time).
- Apply published quantitative bounds to estimate amplification and the value of information sharing.
- Test countermeasures (information sharing, lead-time reduction, policy changes, smaller batches) through controlled experimental rounds.
- Extend the simulation with disruption injects and a spreadsheet or code-based engine.

### Mapping the Game to Tiered Supply Chain Structures

The game is a serial chain, while real tiered networks are multi-branch. The mapping below keeps the analogy honest and prevents over-generalization.

| Game element | Tiered supply chain counterpart | Caution |
| --- | --- | --- |
| Retailer | Focal firm or channel facing end-customer demand | The retailer is the only role that sees true demand |
| Wholesaler, distributor, factory | Upstream tiers (counting upstream from the focal firm) | Real tiers often have several suppliers and customers |
| Order delay | Purchase order transmission and processing cycle (EDI, ERP batch runs, approvals) | Real delays vary by supplier |
| Shipping delay | Production, transit, and customs lead time | Real lead times are variable, not fixed |
| Backlog | Open and late orders | Real firms may cancel or substitute |
| Supply line | Open purchase orders plus in-transit goods | Often invisible in real systems |
| Hoarding or over-ordering | Phantom demand during shortages | Widely discussed in shortage episodes such as recent semiconductor supply constraints |
| Information restriction | Lack of Tier 2 and Tier 3 visibility | Real firms have partial visibility |

### Game Mechanics

#### Classic Parameters

| Parameter | Typical classic value | Notes |
| --- | --- | --- |
| Echelons | 4 | Retailer, wholesaler, distributor, factory |
| Order information delay | 2 weeks | Verify against the specific kit or software |
| Shipping delay | 2 weeks | Factory uses a production delay of similar length |
| Initial inventory | 12 cases per role |  |
| Initial pipeline | 4 cases per delay slot | Steady state at demand of 4 |
| Customer demand | 4 cases per week, stepping to 8 cases from week 5 | A single step change is the standard test signal |
| Holding cost | USD 0.50 per case per week |  |
| Backlog cost | USD 1.00 per case per week | Backlog costs twice as much as holding |
| Game length | 24 to 50 weeks, commonly about 36 |  |
| Visible information | Own inventory, backlog, and incoming orders | No communication except orders |

Because the game kit and software vary, record the parameter set used in every session.

#### Weekly Turn Sequence

```mermaid
flowchart TD
    A[Receive arriving shipment] --> B[Receive incoming order]
    B --> C[Fill order from inventory and record backlog]
    C --> D[Ship downstream]
    D --> E[Decide order quantity]
    E --> F[Place order upstream]
    F --> G[Record inventory, backlog, and cost]
    G --> H{Last week?}
    H -->|no| A
    H -->|yes| I[Data entry and debrief]
```

#### Flow of Goods and Information

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img">
<title>Beer Game Chain with Material and Order Delays (svg_diagram)</title>
<rect x="0" y="0" width="760" height="270" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Beer Game Chain with Material and Order Delays (svg_diagram)</text>
<rect x="20" y="50" width="100" height="80" rx="6" fill="#e8c4c4" stroke="#8a2a2a" />
<text x="70" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Factory</text>
<text x="70" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">upstream end</text>
<rect x="172" y="50" width="100" height="80" rx="6" fill="#f3dcc8" stroke="#a0602a" />
<text x="222" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Distributor</text>
<rect x="324" y="50" width="100" height="80" rx="6" fill="#f1ead0" stroke="#8a7a2f" />
<text x="374" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Wholesaler</text>
<rect x="476" y="50" width="100" height="80" rx="6" fill="#dcebd6" stroke="#4a7a3a" />
<text x="526" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Retailer</text>
<rect x="628" y="50" width="100" height="80" rx="6" fill="#d6e4f0" stroke="#2f5d8a" />
<text x="678" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Customer</text>
<text x="678" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">end demand</text>
<line x1="120" y1="75" x2="170" y2="75" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="272" y1="75" x2="322" y2="75" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="424" y1="75" x2="474" y2="75" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="576" y1="75" x2="626" y2="75" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="170" y1="110" x2="120" y2="110" stroke="#a03030" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arr)" />
<line x1="322" y1="110" x2="272" y2="110" stroke="#a03030" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arr)" />
<line x1="474" y1="110" x2="424" y2="110" stroke="#a03030" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arr)" />
<line x1="626" y1="110" x2="576" y2="110" stroke="#a03030" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arr)" />
<text x="20" y="172" font-family="Arial, sans-serif" font-size="12" fill="#111111">Solid arrows (to the right): material in cases. Shipping delay is typically 2 weeks per link (factory: production delay).</text>
<text x="20" y="194" font-family="Arial, sans-serif" font-size="12" fill="#111111">Dashed arrows (to the left): orders, which are information. Order delay is typically 2 weeks per link.</text>
<text x="20" y="216" font-family="Arial, sans-serif" font-size="12" fill="#111111">Each role sees only its immediate neighbors. Only the retailer observes end-customer demand.</text>
<text x="20" y="246" font-family="Arial, sans-serif" font-size="12" fill="#111111">Full order-to-receipt cycle per echelon is about 4 weeks (order delay plus shipping delay) in the classic setup.</text>
</svg>

### System Dynamics Behind the Game

Each echelon manages three coupled quantities.

| Quantity | Meaning | Update |
| --- | --- | --- |
| Inventory $I_t$ | Cases on hand | Increases with receipts, decreases with shipments |
| Backlog $B_t$ | Unfilled orders | Increases when orders exceed shipments |
| Supply line $SL_t$ | Cases ordered but not yet received | Increases with new orders, decreases with receipts |

With receipts $R_t$, incoming orders $O^{in}_t$, shipments $S_t$, and orders placed $O_t$:

$$S_t = \min\left(I_{t-1} + R_t,\ B_{t-1} + O^{in}_t\right)$$



$$I_t = I_{t-1} + R_t - S_t \qquad B_t = B_{t-1} + O^{in}_t - S_t$$



$$SL_t = SL_{t-1} + O_t - R_t$$

#### Anchoring-and-Adjustment Ordering Rule

Sterman's experimental analysis found that many participants' orders are well described by an **anchoring-and-adjustment** heuristic. The forecast of demand anchors the order, and a correction closes the gap between the desired and actual stock. In a generalized form with forecast $\hat{D}_t$, target position $S^{*}$, stock adjustment fraction $\alpha$, and supply-line weight $\beta$:

$$O_t = \max\left(0,\ \hat{D}_t + \alpha\left(S^{*} - (I_t - B_t) - \beta\, SL_t\right)\right)$$

A fully rational decision-maker accounts for everything already on order ($\beta = 1$). **Misperception of feedback** occurs when $\beta < 1$: the person underweights what is already in the pipeline, keeps ordering to correct the same shortfall, and then receives a surge of deliveries. The result is an overshoot followed by an order collapse, which amplifies oscillation as the signal moves upstream. [Inference] Published experimental fits typically show substantial underweighting of the supply line, but the magnitude varies by study and participant group.

**Key Points**

- Delays plus a decision rule that ignores the supply line generate oscillation without any external cause.
- Because backlog costs more than holding, participants are rationally motivated to over-order when they fear shortages. This interacts with the delays and worsens the amplification.
- Each echelon's orders become the next echelon's demand signal, so distortion compounds multiplicatively.

### Bullwhip Effect: Causes and Quantification

#### Causes

| Cause | Mechanism | Game or real-world signal |
| --- | --- | --- |
| Demand signal processing | Forecasts treat recent orders as demand and then add safety stock | Order spikes after a small demand rise |
| Order batching | Periodic or lot-based ordering creates lumpy orders | Weekly or monthly order cycles |
| Price fluctuation | Promotions encourage forward buying | Orders disconnect from consumption |
| Rationing and shortage gaming | Customers inflate orders to secure a larger allocation, then cancel | Phantom demand in shortages |
| Behavioral misperception | Supply-line neglect and panic reactions | Overshoot and collapse patterns |
| Long lead times | Longer delays raise the penalty for forecast changes | Amplification rises with lead time |

The 1997 analysis of a consumer-products case (commonly cited in connection with diapers at a major consumer goods company) is widely used to illustrate that order variability can far exceed consumption variability. Details of the case vary by account.

#### Measures

The **bullwhip ratio** for echelon $k$ compares the variance of orders placed with the variance of end-customer demand:

$$BW_k = \frac{\mathrm{Var}(O_k)}{\mathrm{Var}(D)}$$

A value above 1 indicates amplification. Some analyses use the coefficient of variation instead, to correct for differences in means. **Net stock amplification (NSAmp)** is a related measure commonly defined as the ratio of the standard deviation of net stock (inventory minus backlog) to the standard deviation of demand, and it captures the inventory-side effect.

#### Analytical Lower Bounds

For a simple single-stage model with independent and identically distributed demand, a moving-average forecast over $p$ observations, an order-up-to policy, and lead time $L$, Chen, Drezner, Ryan, and Simchi-Levi (2000) derived a lower bound:

$$\frac{\mathrm{Var}(q)}{\mathrm{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

For $k$ stages with decentralized demand information (each stage forecasts from the orders it receives), the bounds multiply across stages. With centralized information (every stage sees end-customer demand), the lead times add inside one expression:

$$\text{Decentralized: } \prod_{i=1}^{k}\left(1 + \frac{2L_i}{p} + \frac{2L_i^2}{p^2}\right)$$



$$\text{Centralized: } 1 + \frac{2\sum_i L_i}{p} + \frac{2\left(\sum_i L_i\right)^2}{p^2}$$

**Example: Value of information sharing**

Take $k = 4$ stages, $L_i = 2$ periods each, and $p = 5$.

- Single-stage factor: $1 + 4/5 + 8/25 = 2.12$.
- Decentralized bound: $2.12^4 \approx 20.20$.
- Centralized bound with $\sum L_i = 8$: $1 + 16/5 + 128/25 = 9.32$.
- Reduction from sharing demand information: $1 - 9.32/20.20 \approx 54\%$.

These are model-specific lower bounds under stated assumptions (stationary demand, a particular policy and forecast method). The conventions for how $L$ is counted differ across papers, so verify the definition before applying the formula to a real setting. [Inference] Real systems with capacity limits, batching, and behavioral decision rules can exceed these bounds.

### Worked Examples

#### Example 1: Cost Accounting for One Role

```python
HOLD, BACKLOG = 0.50, 1.00      # USD per case per week
trace = [(12, 0), (8, 0), (4, 0), (0, 4), (0, 10), (0, 6)]   # (inventory, backlog)

total = 0.0
for week, (inv, back) in enumerate(trace, start=1):
    cost = HOLD * inv + BACKLOG * back
    total += cost
    print(f"week {week}: inventory={inv:>2} backlog={back:>2} cost={cost:>5.2f}")
print(f"total cost = {total:.2f}")
```

**Output**



```
week 1: inventory=12 backlog= 0 cost= 6.00
week 2: inventory= 8 backlog= 0 cost= 4.00
week 3: inventory= 4 backlog= 0 cost= 2.00
week 4: inventory= 0 backlog= 4 cost= 4.00
week 5: inventory= 0 backlog=10 cost=10.00
week 6: inventory= 0 backlog= 6 cost= 6.00
total cost = 32.00
```

Notice that week 5, with no inventory at all, is the most expensive week. This illustrates why backlog, not holding, dominates costs during a demand surge.

#### Example 2: Measuring Bullwhip from Session Data

The order series below are illustrative traces of the kind frequently seen in sessions. They are not data from a real session. Each has a mean of 6 cases per week over 8 weeks, so the ratios compare variability only.

```python
from statistics import mean, pvariance

series = {
    "Customer":    [4, 4, 4, 4, 8, 8, 8, 8],
    "Retailer":    [4, 4, 4, 8, 12, 8, 4, 4],
    "Wholesaler":  [4, 4, 2, 12, 18, 8, 0, 0],
    "Distributor": [4, 2, 0, 18, 24, 0, 0, 0],
    "Factory":     [0, 0, 0, 16, 32, 0, 0, 0],
}

base = pvariance(series["Customer"])
for name, orders in series.items():
    v = pvariance(orders)
    print(f"{name:<12}mean={mean(orders):>5.1f}  var={v:>7.2f}  BW={v / base:>6.2f}")
```

**Output**



```
Customer    mean=  6.0  var=   4.00  BW=  1.00
Retailer    mean=  6.0  var=   8.00  BW=  2.00
Wholesaler  mean=  6.0  var=  35.00  BW=  8.75
Distributor mean=  6.0  var=  79.00  BW= 19.75
Factory     mean=  6.0  var= 124.00  BW= 31.00
```

Customer demand has a variance of 4 (a single step from 4 to 8). By the factory, order variance is 31 times larger. The factory also shows weeks of zero orders followed by a very large order, which is the whiplash pattern participants typically describe in the debrief.

#### Example 3: Amplification from an Order-Up-To Policy in a Two-Stage Chain

This simplified model ignores shipping and order delays, backlog, and capacity, in order to isolate the **forecast-updating** mechanism. Each stage forecasts demand with a 4-week moving average and sets an order-up-to level equal to the forecast times a protection period of 3 weeks (lead time of 2 plus one review period). Orders follow:

$$q_t = D_{t-1} + (S_t - S_{t-1}) \qquad S_t = 3\, m_t$$

where $m_t$ is the moving-average forecast. The wholesaler treats the retailer's orders as its demand.

```python
def order_up_to(demand, p=4, protection=3):
    """demand[i] is demand in week i+1. Returns {week: order} for weeks p+1 .. len(demand)+1."""
    def m(t):                                   # forecast from the p most recent observed demands
        return sum(demand[t - 1 - p : t - 1]) / p
    orders, s_prev = {}, protection * m(p + 1)  # start from a steady-state target
    for t in range(p + 1, len(demand) + 2):
        s = protection * m(t)
        orders[t] = demand[t - 2] + s - s_prev
        s_prev = s
    return orders

customer = [4, 4, 4, 4, 8, 8, 8, 8, 8, 8]        # weeks 1..10
retailer = order_up_to(customer)                  # weeks 5..11
wholesaler_demand = [4, 4, 4, 4] + [retailer[t] for t in range(5, 12)]
wholesaler = order_up_to(wholesaler_demand)       # weeks 5..12

print(f"{'week':>4} {'retailer':>9} {'wholesaler':>11}")
for t in range(5, 12):
    print(f"{t:>4} {retailer[t]:>9.2f} {wholesaler[t]:>11.2f}")
```

**Output**



```
week  retailer  wholesaler
   5      4.00        4.00
   6     11.00        4.00
   7     11.00       16.25
   8     11.00       16.25
   9     11.00       16.25
  10      8.00       16.25
  11      8.00        5.75
```

Interpretation:

- Customer demand settles at 8. The retailer's order peaks at 11 (about 1.4 times demand) for four weeks, because each forecast update raises the order-up-to level by $3 \times 1 = 3$ cases on top of demand.
- The wholesaler reacts to the retailer's surge and peaks at 16.25 (about 2.0 times end demand), then undershoots to 5.75, about 28% below end-customer demand of 8.
- The distortion arises purely from forecast updating on an upstream signal, with no human error. A longer protection period or a shorter averaging window increases the amplification. Adding delays, backlog, and human decision rules typically increases it further.

### Reference Simulation Engine

The Python engine below reproduces the four-echelon game with configurable delays and a pluggable decision rule. It uses an anchoring-and-adjustment policy with a supply-line weight $\beta$. Run it with different parameters to generate session-like data or to prepare facilitator expectations. Results depend on the parameters, the horizon, and the rounding rule, so the engine intentionally prints no fixed expected output here.

```python
from collections import deque
from statistics import pvariance

HOLD, BACK = 0.50, 1.00
NAMES = ["Retailer", "Wholesaler", "Distributor", "Factory"]

def customer_demand(week):
    return 4 if week < 5 else 8             # step from 4 to 8 in week 5

def anchor_adjust(inv, backlog, outstanding, orders_in,
                  alpha=0.5, beta=0.3, target_stock=12, cycle=4):
    """Forecast anchor plus corrections. beta < 1 underweights the supply line.
    'outstanding' is measured before this week's order is placed, so the
    steady-state pipeline target is (cycle - 1) * forecast."""
    forecast = orders_in
    stock = inv - backlog
    adjust = (alpha * (target_stock - stock)
              + alpha * beta * ((cycle - 1) * forecast - outstanding))
    return max(0, round(forecast + adjust))

def simulate(weeks=36, policy=anchor_adjust, **policy_kwargs):
    n = len(NAMES)
    inv = [12] * n
    back = [0] * n
    outstanding = [16] * n                          # 4 weeks of orders in the pipeline
    inbound = [deque([4, 4]) for _ in range(n)]     # shipments (factory: production)
    incoming = [deque([4, 4]) for _ in range(n)]    # orders from downstream (index 0 unused)
    placed = [[] for _ in range(n)]
    cost = [0.0] * n

    for week in range(1, weeks + 1):
        for i in range(n):                          # i = 0 is the retailer
            arrival = inbound[i].popleft()
            inv[i] += arrival
            outstanding[i] -= arrival
            orders_in = customer_demand(week) if i == 0 else incoming[i].popleft()
            shipped = min(inv[i], back[i] + orders_in)
            inv[i] -= shipped
            back[i] += orders_in - shipped
            if i > 0:
                inbound[i - 1].append(shipped)      # arrives after the 2-week shipping delay
            order = policy(inv[i], back[i], outstanding[i], orders_in, **policy_kwargs)
            outstanding[i] += order
            placed[i].append(order)
            if i < n - 1:
                incoming[i + 1].append(order)       # arrives after the 2-week order delay
            else:
                inbound[i].append(order)            # factory production delay
            cost[i] += HOLD * inv[i] + BACK * back[i]
    return placed, cost

if __name__ == "__main__":
    weeks = 36
    demand = [customer_demand(w) for w in range(1, weeks + 1)]
    base = pvariance(demand)
    for beta in (0.3, 1.0):
        placed, cost = simulate(weeks, beta=beta)
        print(f"beta = {beta}")
        for name, orders, c in zip(NAMES, placed, cost):
            print(f"  {name:<12} order variance ratio = {pvariance(orders) / base:6.2f}   cost = {c:8.2f}")
```

**Using the engine**

- With constant demand of 4, the system stays at its steady state of 12 cases of inventory and 4 cases per order.
- Compare the two runs ($\beta = 0.3$ against $\beta = 1.0$). Typically the larger supply-line weight reduces oscillation, but with a 4-week cycle and $\alpha = 0.5$ some oscillation can remain. Experiment with smaller $\alpha$ values and shorter delays to see the stability boundary.
- To model a mixed human-and-agent session, replace the policy for chosen echelons with human-entered orders.

### Session Design and Facilitation

#### Roles

| Role | Responsibility |
| --- | --- |
| Facilitator | Runs the clock, enforces rules, leads debrief |
| Demand dealer | Reveals customer demand cards to the retailer each week |
| Echelon players | One player per role in each chain (four per chain) |
| Observers or data recorders | Record weekly inventory, backlog, orders, and behavior without interfering |
| Analyst | Collects data and prepares charts for the debrief |

Chains of four players plus an observer work well. For larger groups, run several chains in parallel and compare outcomes between chains.

#### Materials

- Game board and tokens, or a web-based or spreadsheet implementation with equivalent mechanics.
- Customer demand deck (or a hidden demand schedule file).
- Role sheets with the cost parameters.
- Data capture template (see below).
- Projector or shared screen for charts.

#### Session Schedule (Approximately 3.5 Hours)

| Block | Duration | Activity |
| --- | --- | --- |
| 1 | 15 min | Opening, objectives, rules, and role assignment |
| 2 | 60 min | Round 1: baseline (no communication) |
| 3 | 20 min | Data entry and chart preparation |
| 4 | 35 min | Debrief of Round 1 |
| 5 | 45 min | Round 2: an intervention (for example information sharing) |
| 6 | 35 min | Comparative debrief, mitigation discussion, and takeaways |

#### Pre-Brief Rules (Facilitator Script)

1. You act as the manager of one role. You may only communicate by passing written orders to your upstream neighbor.
2. Do not look at other players' boards or sheets.
3. Make an ordering decision each week and record it before moving on.
4. Your goal is to minimize the total cost of the whole chain. Individual costs are recorded, but the system cost is the objective. [Facilitator note: some versions instead tell players to minimize their own cost, which highlights local optimization. Decide in advance and state the choice clearly.]
5. The game ends after the announced number of weeks. Do not reveal the end date until the final weeks if your design requires it, to avoid end-game effects.

### Experiment Series

Run controlled rounds that change one factor at a time and compare metrics. The expected effects below are general tendencies reported in the literature and in classroom use, and the size of each effect varies.

| Round | Intervention | Hypothesis | Typical observation |
| --- | --- | --- | --- |
| 1 | Baseline: classic rules | Amplification rises upstream | Large oscillations, high cost at upstream echelons |
| 2 | Share end-customer demand with all roles | Lower amplification | Orders track demand more closely |
| 3 | Shorten the delays (for example to 1 week) | Lower amplification and cost | Reduced oscillation |
| 4 | Replace some or all players with a base-stock policy | Compare with human behavior | Smoother orders, depends on parameters |
| 5 | Introduce case-pack batching (orders in multiples of 12) | Batching adds amplification | Lumpier orders, more inventory swings |
| 6 | Add a factory outage injection (capacity cut for 3 weeks) | Test resilience and gaming | Pronounced over-ordering and hoarding |
| 7 | Add a limited-allocation rule based on current orders versus historical sales | Test rationing and gaming | Allocation tied to orders increases inflation of orders |

**Disruption Extension: Availability Across Tiers**

For a serial chain where all tiers must function and failures are independent, availability is the product of tier availabilities:

$$A = \prod_{i} a_i$$

With three tiers of $a_i = 0.95$: $A = 0.95^3 = 0.857375$, or about 85.7%. Adding a second, independent source at the deepest tier gives that tier an availability of $1 - (1 - 0.95)^2 = 0.9975$, so the chain availability becomes $0.95 \times 0.95 \times 0.9975 = 0.90024375$, or about 90.0%.

[Inference] The independence assumption overstates the benefit when second sources share upstream suppliers, regions, or utilities. In sessions, include a shared sub-tier dependency in the scenario to demonstrate this correlation effect.

### Data Capture and Analysis

#### Weekly Data Template

| Column | Description |
| --- | --- |
| Chain ID | Team or chain identifier |
| Week | 1 to N |
| Role | Retailer, wholesaler, distributor, or factory |
| Incoming order | Orders received from downstream |
| Shipment received | Cases arriving this week |
| Shipment sent | Cases sent downstream |
| Order placed | Quantity ordered upstream |
| Ending inventory | Cases on hand |
| Ending backlog | Unfilled orders |
| Weekly cost | $0.50 \times I + 1.00 \times B$ (USD) |
| Observer notes | Rationale, emotions, communications, rule breaks |

#### Metrics

| Metric | Definition | What it reveals |
| --- | --- | --- |
| Bullwhip ratio by echelon | $\mathrm{Var}(O_k)/\mathrm{Var}(D)$ | Amplification of orders |
| Peak order ratio | Maximum order divided by steady-state demand | Size of the surge |
| NSAmp | Standard deviation of net stock divided by standard deviation of demand | Inventory and backlog swings |
| Cost by echelon | Sum of weekly costs | Distribution of the pain |
| Cumulative cost curve | Running cost by week | Timing of cost accrual |
| Order-to-demand lag | Weeks between a demand change and the peak order | Delay in recognizing change |
| Supply-line awareness | Orders placed when large shipments are already in transit | Evidence of supply-line neglect |

Plot four time series per chain: customer demand, orders by echelon, inventory and backlog (net stock) by echelon, and cumulative cost. Show them on a shared time axis to make the lag and amplification visible.

### Debrief Guide

Structure the debrief around observation, explanation, and action. Avoid assigning blame. A central message is that the **structure of the system** produces much of the behavior, and that capable people placed in the same structure behave in similar ways.

| Stage | Question | Link to concept |
| --- | --- | --- |
| Observe | What did your orders do after the demand change? | Oscillation and overshoot |
| Observe | When did you first notice demand had risen? Who told you? | Information delay |
| Explain | How much did you account for what was already on order? | Supply-line neglect, $\beta < 1$ |
| Explain | Why did you order more than you received in orders? | Safety stock, gaming, fear of backlog |
| Compare | Which echelon had the highest cost and the highest variance? | Bullwhip ratio |
| Compare | What changed in Round 2, and why? | Information sharing, shorter delays |
| Apply | Where do these dynamics appear in your real supply chains? | Transfer to practice |
| Act | Which countermeasure would you pilot first, and how would you measure it? | Mitigation planning |

### Mitigation Countermeasures

| Cause | Countermeasure | Mechanism |
| --- | --- | --- |
| Demand signal processing | Share point-of-sale or end-demand data across tiers | Removes the multi-stage forecasting chain |
| Long lead times | Reduce order-processing and production delays | Shrinks the penalty for forecast errors |
| Order batching | Smaller, more frequent orders, electronic ordering | Reduces lumpy order patterns |
| Price fluctuation | Everyday low pricing, limits on promotional forward buying | Aligns orders with consumption |
| Rationing and gaming | Allocate on historical sales rather than current orders, open information about capacity | Removes the incentive to inflate orders |
| Behavioral misperception | Visualize the supply line, train on stock-and-flow reasoning, use decision support | Raises $\beta$ toward 1 |
| Structural | Vendor-managed inventory, collaborative planning and replenishment | Shifts decisions to the party with the best information |

**Key Points**

- Countermeasures interact. Information sharing helps little if participants still ignore the supply line or if rationing rules reward over-ordering.
- Measure results with the same metrics used in the sessions (bullwhip ratio, NSAmp, cost) so that improvements are comparable.

### Beyond the Beer Game: Other Simulation Sessions

| Simulation type | Use | Examples of tools or approaches |
| --- | --- | --- |
| System dynamics | Feedback structure, policy testing | Vensim, Stella, AnyLogic |
| Discrete-event simulation | Queues, capacity, logistics flows | SimPy in Python, Simio, Arena |
| Agent-based simulation | Heterogeneous partner behavior in networks | AnyLogic and custom Python or Java models |
| Monte Carlo risk simulation | Disruption probability and impact distributions | Python or spreadsheet add-ins |
| Network design digital twin | Cost and service trade-offs across a network | Commercial network optimization tools |
| Management games | Cross-functional decisions in a manufacturer | The Fresh Connection and similar business simulations |

Select the tool by the learning objective. System dynamics is best for feedback and delay, discrete-event simulation for capacity and queueing, and Monte Carlo methods for disruption exposure.

### Assessment Rubric

| Criterion | Weight | Excellent performance |
| --- | --- | --- |
| Data quality | 15 | Complete weekly records with consistent definitions |
| Metric calculation | 20 | Correct bullwhip ratios, costs, and NSAmp with stated formulas |
| Causal explanation | 20 | Links observed patterns to structural and behavioral causes with evidence |
| Experiment design | 15 | One factor changed per round, clear hypothesis, comparable results |
| Countermeasure proposal | 15 | Mapped to causes, quantified benefit, and a measurement plan |
| Reflection and transfer | 15 | Connects session lessons to a real tiered supply chain |

### Common Pitfalls

- **Blaming individuals.** Debriefs that single out the "worst" player discourage learning. Emphasize structure and anonymize results where appropriate.
- **Unequal rules.** If one chain communicates or peeks, the comparison between chains is invalid.
- **Revealing too much early.** Explaining the bullwhip effect before Round 1 spoils the baseline.
- **Unrecorded parameters.** Without the delay, cost, and demand settings, results cannot be reproduced.
- **Over-generalizing.** The game is a deterministic serial chain with fixed delays. Real networks have variability, multiple partners, and capacity limits.
- **Ignoring emotion.** Frustration and panic are data. Observers should capture what players say and feel, since these reveal the decision rules in use.
- **Run time overruns.** Time-box each round and begin data entry promptly so the debrief receives enough time.

**Conclusion**

Beer Game sessions turn abstract feedback and delay concepts into measured experience. Participants see that amplified orders, whipsawing inventories, and uneven costs can arise from system structure combined with ordinary decision rules. The strongest sessions pair the role-play with quantitative analysis (bullwhip ratios, net stock amplification, and the published variance bounds) and test countermeasures in controlled rounds. Results vary with parameters, participants, and software, so record the configuration, compare rounds consistently, and treat each figure as a teaching illustration rather than an empirical benchmark.

**Related Topics**

- Bullwhip effect measurement and variance-ratio analysis
- System dynamics: stocks, flows, delays, and feedback loops
- Order-up-to (base-stock) policies and forecast smoothing
- Vendor-managed inventory and collaborative planning
- Information sharing and multi-tier demand visibility
- Behavioral operations management and misperception of feedback
- Discrete-event and agent-based supply chain simulation
- Supply chain disruption simulation and Monte Carlo risk analysis
- Rationing, allocation rules, and shortage gaming
- Designing and facilitating experiential learning sessions