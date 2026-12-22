## Beer Game and System Dynamics of Ordering


The **Beer Distribution Game** (Beer Game) is a role-play simulation of a four-tier serial supply chain. Each participant places weekly orders with only local information, and the chain as a whole still produces large oscillations and amplified order swings, even though end-customer demand barely changes. The game is the standard teaching vehicle for **system dynamics**, the discipline that explains behavior over time through stocks, flows, feedback loops, and delays. Its central lesson is that the structure of the ordering system, together with the decision rules operating inside it, generates the instability. Individual incompetence is not the cause.

Behavior described here is generic. Parameters, turn sequences, and results differ between game versions, software implementations, and groups of participants. All numerical results in this article come from one specific simulation with stated parameters and should not be read as universal.

### Origins and Purpose

- **Industrial Dynamics (Jay Forrester, 1961):** Forrester's work at MIT showed with simulation that a production-distribution chain amplifies small changes in retail demand into large upstream swings. The Beer Game grew out of this MIT System Dynamics tradition as an experiential version of that result.
- **Sterman (1989):** John Sterman's controlled experiments, published in *Management Science* as "Modeling Managerial Behavior: Misperceptions of Feedback in a Dynamic Decision Making Experiment", formalized participant behavior as a decision rule and estimated its parameters.
- **Bullwhip effect literature:** Lee, Padmanabhan, and Whang (1997) named the **bullwhip effect**, the amplification of order-variance as one moves upstream in a supply chain, and identified its operational causes.
- **Teaching purpose:** The game makes four ideas tangible: feedback structure, accumulation (stocks), time delays, and misperception of the supply line.

### Game Structure

#### Roles and Tiers

| Echelon | Role | Receives Orders From | Places Orders To | Ships To |
| --- | --- | --- | --- | --- |
| 1 | Retailer | End customer | Wholesaler | End customer |
| 2 | Wholesaler | Retailer | Distributor | Retailer |
| 3 | Distributor | Wholesaler | Factory | Wholesaler |
| 4 | Factory | Distributor | Production (unlimited raw material) | Distributor |

#### Typical Rules and Parameters

| Element | Typical Setting | Notes |
| --- | --- | --- |
| Order delay $\tau_o$ | 1 to 2 weeks | Time for an order to reach the supplier |
| Shipping delay $\tau_s$ | 2 weeks | Transit time from supplier to customer node; at the factory, the production delay |
| Customer demand | 4 cases per week, stepping to 8 cases per week in week 5 | Known only to the retailer |
| Initial state | 12 cases inventory per tier; pipeline filled at 4 cases per week | System starts in equilibrium |
| Holding cost | $0.50 per case per week | Applied to positive inventory |
| Backlog cost | $1.00 per case per week | Applied to unfilled orders |
| Communication | None between tiers except orders | The defining constraint |
| Horizon | Roughly 30 to 50 weeks | Players usually do not know the end date |
| Objective | Minimize total team cost | Not individual cost |

#### Weekly Turn Sequence

1. Receive the shipment that arrives from the upstream tier.
2. Receive the incoming order from the downstream tier.
3. Fill the incoming order plus any backlog from available inventory, and ship it downstream.
4. Decide and place the new order upstream.
5. Record inventory, backlog, and cost.

#### Structure Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 330" width="100%" role="img" aria-labelledby="bg1">
<title id="bg1">Beer Game Supply Chain: Material and Order Flows (svg_diagram)</title>
<rect width="960" height="330" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Beer Game Supply Chain: Material and Order Flows (svg_diagram)</text>
<rect x="20" y="70" width="120" height="120" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="80" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#7f1d1d">Factory</text>
<text x="80" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Inventory, backlog</text>
<text x="80" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Production delay</text>
<text x="80" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Tier 4</text>
<rect x="220" y="70" width="120" height="120" rx="8" fill="#fae8ff" stroke="#a21caf" stroke-width="1.5" />
<text x="280" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#701a75">Distributor</text>
<text x="280" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Inventory, backlog</text>
<text x="280" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Supply line</text>
<text x="280" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Tier 3</text>
<rect x="420" y="70" width="120" height="120" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="480" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#713f12">Wholesaler</text>
<text x="480" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Inventory, backlog</text>
<text x="480" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Supply line</text>
<text x="480" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Tier 2</text>
<rect x="620" y="70" width="120" height="120" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="680" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#14532d">Retailer</text>
<text x="680" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Inventory, backlog</text>
<text x="680" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Supply line</text>
<text x="680" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Tier 1</text>
<rect x="820" y="70" width="120" height="120" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="880" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1e3a8a">Customer</text>
<text x="880" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Demand pattern</text>
<text x="880" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">4 then 8 per week</text>
<line x1="142" y1="110" x2="218" y2="110" stroke="#1f2937" stroke-width="2" marker-end="url(#mat)" />
<line x1="342" y1="110" x2="418" y2="110" stroke="#1f2937" stroke-width="2" marker-end="url(#mat)" />
<line x1="542" y1="110" x2="618" y2="110" stroke="#1f2937" stroke-width="2" marker-end="url(#mat)" />
<line x1="742" y1="110" x2="818" y2="110" stroke="#1f2937" stroke-width="2" marker-end="url(#mat)" />
<line x1="218" y1="150" x2="142" y2="150" stroke="#b45309" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ord)" />
<line x1="418" y1="150" x2="342" y2="150" stroke="#b45309" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ord)" />
<line x1="618" y1="150" x2="542" y2="150" stroke="#b45309" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ord)" />
<line x1="818" y1="150" x2="742" y2="150" stroke="#b45309" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ord)" />
<text x="180" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">ship 2 wk</text>
<text x="380" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">ship 2 wk</text>
<text x="580" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">ship 2 wk</text>
<text x="780" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">sales</text>
<text x="180" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b45309">order 1 wk</text>
<text x="380" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b45309">order 1 wk</text>
<text x="580" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b45309">order 1 wk</text>
<text x="780" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b45309">demand</text>
<line x1="260" y1="240" x2="320" y2="240" stroke="#1f2937" stroke-width="2" marker-end="url(#mat)" />
<text x="330" y="244" font-family="Arial, sans-serif" font-size="12" fill="#1f2937">Material flow (downstream, delayed)</text>
<line x1="560" y1="240" x2="620" y2="240" stroke="#b45309" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ord)" />
<text x="630" y="244" font-family="Arial, sans-serif" font-size="12" fill="#b45309">Order flow (upstream, delayed)</text>
<text x="480" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Each tier sees only its own inventory, backlog, incoming orders, and arriving shipments</text>
</svg>

### Stock-and-Flow Model

Index the echelons $i=1$ (retailer) to $4$ (factory). For echelon $i$ in week $t$, let $D^{i}_t$ be incoming orders, $R^{i}_t$ receipts, $S^{i}_t$ shipments, $O^{i}_t$ orders placed, $I^{i}_t$ on-hand inventory, and $B^{i}_t$ backlog.

#### Accumulation Equations

$$I_t = I_{t-1} + R_t - S_t$$



$$B_t = B_{t-1} + D_t - S_t$$



$$S_t = \min\left(I_{t-1} + R_t,\ B_{t-1} + D_t\right)$$

Because shipments are limited by the smaller of available stock and owed quantity, at most one of $I_t$ and $B_t$ is positive at any time. The signed quantity is **net inventory**:

$$NI_t = I_t - B_t$$

#### Linkage Between Tiers

$$D^{i}_t = O^{i-1}_{t-\tau_o} \qquad R^{i}_t = S^{i+1}_{t-\tau_s}$$

The customer supplies $D^{1}_t$ directly. At the factory, receipts are production completions that follow the factory's own order after the order delay plus the production delay.

#### Supply Line

The **supply line** $SL$ is the quantity ordered but not yet received. It includes orders in transit upstream, the supplier's backlog against those orders, and shipments in transit. It is a stock that the placing tier cannot observe directly in the physical game, since it is spread across the order and shipping pipelines.

Define $SL_t$ at the moment of the ordering decision, after this week's receipts and before this week's order:

$$SL_{t+1} = SL_t + O_t - R_{t+1}$$

With total delay $\tau=\tau_o+\tau_s$ and steady demand $\bar d$, **Little's Law** gives the total pipeline (including the order just placed) as $\bar d\,\tau$. Under the turn sequence above, the decision-time supply line is therefore $\bar d\,(\tau-1)$. For the standard settings $\tau_o=1$, $\tau_s=2$, and $\bar d=4$, this is 8 cases at decision time and 12 cases including the new order.

#### Equilibrium

The initial state is an equilibrium: $O=D=\bar d$, $NI=NI^*$ (the desired net inventory), and $SL=\bar d(\tau-1)$ at decision time. A step in demand removes the system from this equilibrium, and the system must find a new one through its own feedback.

### Feedback Structure

The ordering system contains the following loops and cascades.

| Structure | Type | Mechanism | Dynamic Consequence |
| --- | --- | --- | --- |
| Stock adjustment | Balancing with delay | Low net inventory raises orders, which later raise receipts and net inventory | Goal-seeking, but oscillation when the delay is long and the correction aggressive |
| Supply-line correction | Balancing | Many outstanding orders reduce new orders | Damps overshoot, but only if the supply line is perceived and weighted |
| Forecast cascade | Amplifying chain | Orders raise the next tier's forecast, which raises that tier's orders | Variance growth upstream |
| Shortage escalation | Reinforcing | Shortfalls reduce receipts, lower net inventory, and trigger larger orders | Panic ordering and phantom demand |

```mermaid
flowchart LR
    DEM["Incoming orders"] -->|"+"| FC["Demand forecast"]
    FC -->|"+"| ORD["Orders placed"]
    GAP["Inventory gap: target minus net inventory"] -->|"+"| ORD
    SLG["Supply line gap: desired minus actual"] -->|"+ weight beta"| ORD
    ORD -->|"+"| SL["Supply line"]
    SL -->|"- reduces gap"| SLG
    SL -->|"+ after delay"| REC["Receipts"]
    REC -->|"+"| NI["Net inventory"]
    NI -->|"-"| GAP
    ORD -->|"+ after order delay"| UPD["Upstream incoming orders"]
    UPD -->|"+"| UPFC["Upstream forecast"]
    UPFC -->|"+"| UPORD["Upstream orders placed"]
    UPD -->|"- shortage reduces shipments"| REC
```

Reading the diagram: the stock-adjustment loop is the path from net inventory through the inventory gap and orders to the supply line, then receipts, and back to net inventory. It contains a delay (the total delay $\tau$), and delayed balancing loops are the classic source of oscillation.

### Ordering Heuristic: Anchoring and Adjustment

#### Decision Rule

Sterman's formulation treats each participant as **anchoring** on a demand forecast and **adjusting** for the stock and supply-line gaps. Demand is forecast by **exponential smoothing** (a weighted average that gives geometrically declining weight to older observations):

$$\hat{D}_t = \theta D_t + (1-\theta)\hat{D}_{t-1}$$

Orders are then placed according to:

$$O_t = \max\left(0,\ \hat{D}_t + \alpha\left[(NI^* - NI_t) + \beta\left(SL^*_t - SL_t\right)\right]\right)$$

with the desired supply line $SL^*_t=\hat{D}_t(\tau-1)$ under the timing convention above. This is algebraically equivalent to Sterman's published form $O_t=\max\left(0,\hat D_t+\alpha\left(S'-NI_t-\beta SL_t\right)\right)$ with $S'=NI^*+\beta SL^*_t$.

| Parameter | Meaning | Range | Interpretation |
| --- | --- | --- | --- |
| $\theta$ | Forecast smoothing weight | 0 to 1 | High values chase recent demand; low values respond slowly |
| $\alpha$ | Fraction of the stock gap corrected per week | 0 to 1 | Adjustment time is about $1/\alpha$ weeks |
| $\beta$ | Fraction of the supply line taken into account | 0 to 1 | $\beta=1$ is the rational benchmark; $\beta=0$ ignores outstanding orders |
| $NI^*$ | Desired net inventory | Cases | Safety stock target |

Published estimates for participants in Sterman's experiments were roughly $\theta\approx0.36$, $\alpha\approx0.26$, and $\beta\approx0.34$ [Unverified: approximate values from memory of the original study, which varied across participants]. The key finding is that $\beta$ was well below 1, so participants substantially **neglected the supply line**. The simulation below uses these magnitudes as illustrative defaults.

#### Why Supply-Line Neglect Produces Oscillation

When net inventory falls after a demand step, a participant who ignores $SL$ keeps ordering extra cases every week until the stock recovers. Because receipts lag orders by $\tau$ weeks, many corrective orders pile up in the pipeline before the first one arrives. When they all land, inventory overshoots, orders collapse toward zero, and the cycle repeats. A participant who accounts for the supply line recognizes that the corrective orders are already on the way and stops adding to them.

#### Single-Loop Stability Analysis

Consider one echelon with constant demand $d$, a fixed anchor $\hat D=d$, $\beta=0$, no stockouts, and receipts $R_t=O_{t-\tau}$. Let $x_t=NI_t-NI^*$. Then:

$$x_t = x_{t-1} - \alpha x_{t-\tau}$$

This delay difference equation is asymptotically stable if and only if:

$$0<\alpha<2\sin\left(\frac{\pi}{2(2\tau-1)}\right)$$

At the boundary, oscillation has period $2(2\tau-1)$ weeks.

| Total delay $\tau$ (weeks) | Maximum stable $\alpha$ | Boundary oscillation period (weeks) |
| --- | --- | --- |
| 1 | 2.000 | 2 |
| 2 | 1.000 | 6 |
| 3 | 0.618 | 10 |
| 4 | 0.445 | 14 |
| 5 | 0.347 | 18 |

The stable range shrinks as the delay grows. Even when this single loop is stable, the response becomes more underdamped as $\alpha$ approaches the limit. Backlog and non-negativity nonlinearities, forecast updating, and coupling between tiers shrink the effective stability margin further, so a single-loop stability check does not guarantee low amplification in the chain.

### Worked Simulation

The following model implements the rule above for all four echelons with $\tau_o=1$, $\tau_s=2$ (the factory's production delay is 2 weeks), demand stepping from 4 to 8 in week 5, $NI^*=12$, holding cost 0.5 and backlog cost 1.0 per case per week, over 40 weeks. Orders are continuous rather than integer for clarity. All tiers start at equilibrium.

**Example**

```python
import statistics as st

def simulate(T=40, theta=0.36, alpha=0.26, beta=0.34, share=False,
             od=1, sd=2, ni_star=12, d0=4, d1=8, step=5):
    N = 4                      # 0 retailer, 1 wholesaler, 2 distributor, 3 factory
    tau = od + sd
    inv = [12.0] * N
    back = [0.0] * N
    fc = [float(d0)] * N
    sl = [float(d0 * tau)] * N
    ship_pipe = [[float(d0)] * sd for _ in range(N)]    # goods en route to echelon i
    order_pipe = [[float(d0)] * od for _ in range(N)]   # orders en route to supplier of i
    hist = {k: [[] for _ in range(N)] for k in ["order", "inv", "back"]}
    cust, cost = [], [0.0] * N

    for t in range(1, T + 1):
        D = d0 if t < step else d1
        cust.append(D)
        recv = [ship_pipe[i].pop(0) for i in range(N)]
        for i in range(N):
            inv[i] += recv[i]
            sl[i] -= recv[i]
        incoming = [D] + [order_pipe[i - 1].pop(0) for i in range(1, N)]
        factory_start = order_pipe[N - 1].pop(0)        # factory begins production
        shipped = [0.0] * N
        for i in range(N):
            shipped[i] = min(inv[i], back[i] + incoming[i])
            inv[i] -= shipped[i]
            back[i] += incoming[i] - shipped[i]
        orders = [0.0] * N
        for i in range(N):
            signal = D if share else incoming[i]        # share=True: all tiers see end demand
            fc[i] = theta * signal + (1 - theta) * fc[i]
            ni = inv[i] - back[i]
            sl_star = fc[i] * (tau - 1)                 # decision-time supply line target
            o = max(0.0, fc[i] + alpha * ((ni_star - ni) + beta * (sl_star - sl[i])))
            orders[i] = o
            sl[i] += o
        for i in range(N):
            order_pipe[i].append(orders[i])
        for i in range(N - 1):
            ship_pipe[i].append(shipped[i + 1])
        ship_pipe[N - 1].append(factory_start)
        for i in range(N):
            hist["order"][i].append(orders[i])
            hist["inv"][i].append(inv[i])
            hist["back"][i].append(back[i])
            cost[i] += 0.5 * inv[i] + 1.0 * back[i]
    return cust, hist, cost

names = ["Retailer", "Wholesaler", "Distributor", "Factory"]

def report(label, **kw):
    cust, h, cost = simulate(**kw)
    sc = st.pstdev(cust)
    print("==", label)
    for i, n in enumerate(names):
        o = h["order"][i]
        print(f"{n:12s} peak {max(o):5.1f} wk{o.index(max(o)) + 1:<3d} "
              f"std {st.pstdev(o):5.2f} ratio {st.pstdev(o) / sc:5.2f} "
              f"maxBack {max(h['back'][i]):5.1f} cost {cost[i]:7.1f}")
    print("total", round(sum(cost), 1))

report("behavioral (beta=0.34)")
report("rational (beta=1.0)", beta=1.0)
report("ignore SL (beta=0)", beta=0.0)
report("shared demand", share=True)
```

**Output**

```text
== behavioral (beta=0.34)
Retailer     peak  10.5 wk11  std  1.95 ratio  1.63 maxBack   3.8 cost   201.3
Wholesaler   peak  15.2 wk13  std  4.56 ratio  3.80 maxBack  23.2 cost   386.3
Distributor  peak  23.5 wk14  std  7.59 ratio  6.32 maxBack  39.7 cost   678.6
Factory      peak  31.7 wk16  std 10.54 ratio  8.78 maxBack  36.7 cost   872.0
total 2138.3
== rational (beta=1.0)
Retailer     peak   9.7 wk8   std  1.40 ratio  1.17 maxBack   2.3 cost   164.6
Wholesaler   peak  11.9 wk10  std  1.98 ratio  1.65 maxBack  12.2 cost   251.6
Distributor  peak  14.9 wk11  std  2.86 ratio  2.38 maxBack  20.8 cost   307.8
Factory      peak  18.9 wk13  std  4.17 ratio  3.48 maxBack  19.3 cost   318.6
total 1042.5
== ignore SL (beta=0)
Retailer     peak  12.4 wk18  std  3.46 ratio  2.88 maxBack   4.9 cost   244.3
Wholesaler   peak  23.5 wk17  std  7.95 ratio  6.63 maxBack  34.0 cost   856.2
Distributor  peak  40.0 wk17  std 13.77 ratio 11.47 maxBack  62.9 cost  1775.0
Factory      peak  54.3 wk18  std 18.57 ratio 15.48 maxBack  64.7 cost  1726.0
total 4601.6
== shared demand
Retailer     peak  10.4 wk8   std  1.56 ratio  1.30 maxBack   1.3 cost   196.1
Wholesaler   peak  11.5 wk12  std  2.10 ratio  1.75 maxBack   5.4 cost   218.6
Distributor  peak  12.4 wk15  std  2.52 ratio  2.10 maxBack   9.5 cost   252.2
Factory      peak  12.4 wk17  std  2.60 ratio  2.16 maxBack   7.8 cost   234.4
total 901.3
```

#### Weekly Orders in the Behavioral Case (Weeks 1 to 20)

| Week | Customer Demand | Retailer Order | Wholesaler Order | Distributor Order | Factory Order |
| --- | --- | --- | --- | --- | --- |
| 1 | 4 | 4.0 | 4.0 | 4.0 | 4.0 |
| 2 | 4 | 4.0 | 4.0 | 4.0 | 4.0 |
| 3 | 4 | 4.0 | 4.0 | 4.0 | 4.0 |
| 4 | 4 | 4.0 | 4.0 | 4.0 | 4.0 |
| 5 | 8 | 6.7 | 4.0 | 4.0 | 4.0 |
| 6 | 8 | 8.6 | 5.9 | 4.0 | 4.0 |
| 7 | 8 | 9.9 | 8.4 | 5.3 | 4.0 |
| 8 | 8 | 10.4 | 11.1 | 7.9 | 4.9 |
| 9 | 8 | 10.4 | 13.1 | 11.6 | 7.3 |
| 10 | 8 | 10.3 | 13.9 | 15.3 | 11.5 |
| 11 | 8 | 10.5 | 14.1 | 17.9 | 16.7 |
| 12 | 8 | 10.3 | 15.1 | 19.4 | 21.8 |
| 13 | 8 | 9.9 | 15.2 | 21.9 | 25.6 |
| 14 | 8 | 10.2 | 14.5 | 23.5 | 28.9 |
| 15 | 8 | 10.0 | 15.1 | 23.5 | 31.2 |
| 16 | 8 | 9.4 | 15.1 | 22.9 | 31.7 |
| 17 | 8 | 9.8 | 14.0 | 21.3 | 30.6 |
| 18 | 8 | 9.8 | 12.4 | 18.3 | 27.9 |
| 19 | 8 | 9.0 | 10.1 | 14.1 | 23.3 |
| 20 | 8 | 7.4 | 6.8 | 8.6 | 17.0 |

#### Interpretation

- **One step, large swings:** Demand rises once, from 4 to 8. The factory's peak order of 31.7 cases is nearly four times the new demand level and almost eight times the original level.
- **Amplitude growth and phase lag:** Peaks grow from 10.5 (retailer) to 15.2, 23.5, and 31.7 at the factory, and they occur progressively later (weeks 11, 13, 14, and 16). Each tier reads the swings of its customer as real demand.
- **Boom and bust:** The distributor's net inventory falls to about -40 cases in week 15, then recovers to about +70 cases by week 24, against a target of +12. The factory shows a similar trough of about -37 and rebound to about +78. The wholesaler, distributor, and factory orders drop to zero around weeks 22 to 24 while they work off excess stock.
- **Cost concentration upstream:** Total cost grows from 201.3 at the retailer to 872.0 at the factory, so the tiers farthest from the customer bear most of the damage although they did not cause the demand change.
- **Cause:** The input was a single step. The oscillation emerges from structure (delays, stocks, and the anchoring-and-adjustment rule), not from external randomness.

### Amplification Metrics

The **bullwhip ratio** compares the variability of orders placed by an echelon with the variability of the end-customer demand it ultimately serves:

$$BR_i = \frac{\sigma\left(O^{i}\right)}{\sigma\left(D^{1}\right)}$$

A value above 1 indicates amplification. Variance-based versions square the ratio. Additional diagnostics:

| Metric | Definition | Reading |
| --- | --- | --- |
| Peak amplification | $\max_t O^{i}_t$ divided by the new steady demand level | How far orders overshoot the true need |
| Phase lag | Weeks between the demand step and the echelon's peak order | Delay in signal propagation |
| Net inventory range | $\max NI-\min NI$ | Severity of stock-outs plus excess stock |
| Cost share by echelon | Echelon cost divided by team cost | Where damage accumulates |
| Oscillation period | Time between successive order peaks | Compare with $2(2\tau-1)$ |

#### Analytic Benchmark

For a different model, a single-product supply chain where each stage uses an **order-up-to policy** (order enough to restore inventory to a target that covers expected demand over the lead time) with a $p$-period moving-average forecast, lead time $L$, and independent, identically distributed demand, Chen, Drezner, Ryan, and Simchi-Levi (2000) derived a lower bound on the order-to-demand variance ratio for one stage:

$$\frac{\operatorname{Var}(q)}{\operatorname{Var}(D)} \ge 1+\frac{2L}{p}+\frac{2L^2}{p^2}$$

For $k$ stages where each stage forecasts only from the orders it receives (decentralized information), the bound compounds multiplicatively. When every stage uses the end-customer demand (centralized information), the lead times add inside a single factor:

$$\frac{\operatorname{Var}(q^{k})}{\operatorname{Var}(D)} \ge \prod_{i=1}^{k}\left(1+\frac{2L_i}{p}+\frac{2L_i^2}{p^2}\right) \qquad \text{versus} \qquad 1+\frac{2\sum_i L_i}{p}+\frac{2\left(\sum_i L_i\right)^2}{p^2}$$

**Example**

Take four stages, each with $L=3$ weeks, and $p=5$.

- Single-stage factor: $1+\frac{6}{5}+\frac{18}{25}=2.92$.
- Decentralized bound after four stages: $2.92^4\approx72.7$.
- Centralized bound with $\sum L_i=12$: $1+\frac{24}{5}+\frac{288}{25}\approx17.3$.

Sharing end-customer demand cuts the lower bound on variance amplification by roughly a factor of four in this example, because the compounding of forecast errors across stages is removed. Treat these as bounds under the stated assumptions, not predictions for any real network.

### Scenario Experiments

The following runs use the same simulation with one change at a time. Ratios are $\sigma(O)/\sigma(D)$ over 40 weeks.

| Scenario | Retailer | Wholesaler | Distributor | Factory | Total Cost |
| --- | --- | --- | --- | --- | --- |
| Base: $\beta=0.34$, $\alpha=0.26$, $\theta=0.36$ | 1.63 | 3.80 | 6.32 | 8.78 | 2138.3 |
| Ignore supply line ($\beta=0$) | 2.88 | 6.63 | 11.47 | 15.48 | 4601.6 |
| Full supply-line accounting ($\beta=1$) | 1.17 | 1.65 | 2.38 | 3.48 | 1042.5 |
| Shared end-customer demand | 1.30 | 1.75 | 2.10 | 2.16 | 901.3 |
| Shared demand and $\beta=1$ | 1.17 | 1.32 | 1.40 | 1.45 | 648.9 |
| Shipping delay 1 week ($\tau=2$) | 1.13 | 1.59 | 2.36 | 3.29 | 912.1 |
| Gentler adjustment ($\alpha=0.10$) | 1.29 | 2.05 | 3.01 | 3.97 | 1447.0 |
| Slow forecast ($\theta=0.1$) | 1.86 | 3.99 | 6.11 | 7.20 | 2452.2 |
| Fast forecast ($\theta=0.8$) | 1.44 | 3.18 | 5.56 | 8.03 | 1679.4 |

Observations, valid for this model and these parameters only:

- Supply-line neglect is the single largest lever. Moving from $\beta=0$ to $\beta=1$ cuts the factory's ratio from 15.48 to 3.48.
- Information sharing alone (all tiers forecast from end-customer demand) removes most of the cascade effect and compresses the ratios to a narrow band across tiers.
- Combining supply-line awareness with demand visibility is the strongest result here. Amplification is nearly eliminated, and total cost drops to under a third of the base case.
- Shorter delays reduce amplification and cost, in line with the stability table.
- Forecast smoothing has mixed effects. Slower forecasting reduces some noise sensitivity but delays recognition of the step, so cost is not monotonic in $\theta$.

### Root Causes of Amplification

#### Structural Causes

Lee, Padmanabhan, and Whang (1997) identified four operational causes of the bullwhip effect:

| Cause | Mechanism |
| --- | --- |
| Demand signal processing | Each tier forecasts from the orders it receives, and updating the forecast with safety stock inflates the swing |
| Order batching | Periodic or lot-sized ordering makes upstream demand lumpier than consumption |
| Price fluctuations | Promotions and discounts encourage forward buying |
| Rationing and shortage gaming | Customers inflate orders when supply is allocated proportionally to orders |

The Beer Game removes batching, price variation, and allocation gaming by design. Orders can be any size, prices are constant, and shortages become backlogs. The amplification that remains therefore comes from delays, accumulation, and demand-signal processing combined with the ordering rule. This is the game's strongest point: amplification does not require unusual conditions.

#### Behavioral Causes

- **Misperception of feedback:** Participants underestimate the effect of delays and of their own past orders on current stock.
- **Supply-line neglect:** $\beta$ well below 1, as described above.
- **Local attribution:** Participants tend to blame customers or other tiers instead of the system structure.
- **Anchoring on recent demand:** Overreaction to the latest data points.

#### Hoarding, Phantom Orders, and Shortage Gaming

When a tier experiences shortages, it may order more than it needs in order to secure supply. The upstream tier reads this as real demand and expands production, and when shortages end, the surplus appears as cancelled or reduced orders. Sterman and Dogan (2015) analyzed such hoarding behavior in a beer-game setting. Shortage escalation is a reinforcing loop: shortage leads to larger orders, which deepen upstream shortage and delay replenishment.

### Countermeasures

| Lever | Mechanism | Beer Game Analog | Effect in the Simulation |
| --- | --- | --- | --- |
| Share end-customer demand | Remove forecast cascade between tiers | Every tier forecasts from end demand | Factory ratio 8.78 to 2.16 |
| Make the supply line visible | Increase $\beta$ | Show outstanding orders and in-transit stock | Factory ratio 8.78 to 3.48 |
| Shorten delays | Reduce $\tau$ and widen the stable range of $\alpha$ | Faster shipping and ordering | Factory ratio 8.78 to 3.29 |
| Moderate correction aggressiveness | Smaller $\alpha$ | Longer adjustment time | Factory ratio 8.78 to 3.97 |
| Stable policies and smoothing | Fewer reactive changes | Limit week-to-week order changes | Dependent on parameters [Inference] |
| Allocation by history | Remove incentive to inflate orders during shortages | Ration by past sales rather than orders | Not simulated here |
| Coordinated replenishment | One party plans multiple tiers | Vendor-managed or collaborative replenishment | Similar in effect to shared demand [Inference] |

Policy implications: the effective fixes redesign information flows and decision rules, not exhortations to be more careful. A well-informed participant working inside a structure with long delays and no visibility will still generate oscillation.

### Debrief and Analysis Framework

When running the game with real participants, collect the following data and analyze it in this order:

1. **Time series per tier:** orders, inventory, backlog, shipments, and incoming orders.
2. **Amplification:** compute $BR_i$, peak amplification, and phase lag per tier.
3. **Cost distribution:** compare team cost with the cost of a simple rational benchmark (for example, a policy with $\beta=1$).
4. **Decision-rule estimation:** fit the anchoring-and-adjustment rule to each participant's orders by nonlinear least squares, estimating $\theta$, $\alpha$, $\beta$, and $NI^*$. A low $\beta$ reveals supply-line neglect.
5. **Mental models:** ask participants what they believed about the supply line and the cause of their stock-outs.
6. **Counterfactual run:** repeat the game with shared demand or supply-line visibility and compare outcomes.

Common debrief questions concern where the oscillation originates, how much of the cost came from external events versus the system's own structure, and which information would have changed individual decisions.

### Mapping to Real Tiered Supply Chains

| Game Element | Real-World Analog |
| --- | --- |
| Customer demand | End-consumer sell-through or point-of-sale data |
| Order delay | Planning cycle and schedule-release cadence (weekly or monthly runs) |
| Shipping delay | Manufacturing lead time plus transit |
| Backlog | Open orders and past-due lines |
| Supply line | Open purchase orders, work-in-process, and in-transit inventory |
| Inventory target $NI^*$ | Safety stock and reorder-point settings |
| Smoothing weight $\theta$ | Forecast model parameters and planner overrides |
| Adjustment fraction $\alpha$ | Inventory-recovery policy (how fast gaps are closed) |
| Supply-line weight $\beta$ | Whether planning logic nets open orders when computing requirements |
| No communication | Absence of shared forecasts and capacity visibility between tiers |

In multi-tier OEM networks, each tier's forecasts and releases become the next tier's demand signal. Without visibility into end-customer demand or inventory positions, each tier re-forecasts from noisy orders, and the compounding described above can occur. Real systems add batch sizes, minimum order quantities, finite capacity, multi-product interactions, and contractual commit windows. These factors can reinforce or partly dampen the pattern, so the game is best used to build intuition rather than to predict magnitudes.

### Limitations of the Game and Model

- **Stylized structure:** A single product, one supplier per tier, fixed deterministic delays, and a serial chain.
- **No capacity or batching limits:** Real constraints add distortions the game omits.
- **Fixed cost structure:** Costs are linear and identical across tiers.
- **Parameter sensitivity:** Simulation results depend on $NI^*$, delays, and initial conditions. The numbers in this article are illustrative.
- **Participant variability:** Estimated behavioral parameters differ across groups, experience levels, and information conditions [Inference: generalizing a single parameter set to all populations is not supported].
- **Information treatment:** Experimental results on information sharing show benefits, but the size varies by design, and sharing does not remove delay-driven oscillation by itself.

**Key Points**

- The Beer Game demonstrates that supply chain instability is generated by structure: stocks, delays, and feedback loops combined with local decision rules.
- A single step in end-customer demand can produce upstream order peaks several times larger than the new demand level, with oscillation and later overshoot of inventory.
- The anchoring-and-adjustment rule with parameters $\theta$, $\alpha$, $\beta$, and $NI^*$ reproduces typical participant behavior. The critical behavioral parameter is $\beta$, the weight given to the supply line.
- Supply-line neglect is the main behavioral driver of amplification. Delays make the stock-adjustment loop prone to oscillation, and the stable range of $\alpha$ shrinks as $\tau$ grows.
- The bullwhip ratio $\sigma(O)/\sigma(D)$ measures amplification. Analytic bounds show it compounds across stages under decentralized information.
- Effective countermeasures change information flows and decision rules: shared end-customer demand, visible supply lines, shorter delays, and moderated corrections.
- Used as a model, the game illustrates mechanisms. Magnitudes in real networks depend on batching, capacity, contracts, and data quality.

**Related Topics**

- Bullwhip Effect Quantification and Mitigation
- Stock-and-Flow Modeling and Causal Loop Diagrams
- Delay Dynamics and Control Theory in Inventory Systems
- Order-Up-To Policies and Forecast Smoothing
- Multi-Echelon Inventory Optimization
- Collaborative Planning, Forecasting, and Replenishment (CPFR)
- Vendor-Managed Inventory and Demand Signal Sharing
- Sales and Operations Planning and Demand-Driven Replenishment
- Behavioral Operations Management and Experimental Methods
- Supply Chain Digital Twins and System Dynamics Simulation