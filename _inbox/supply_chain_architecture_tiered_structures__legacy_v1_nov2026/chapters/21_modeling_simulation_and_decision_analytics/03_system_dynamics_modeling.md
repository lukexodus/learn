## System Dynamics Modeling


### Definition and Scope

**System dynamics (SD)** is a simulation and modeling methodology for understanding how the structure of a system, meaning its stocks, flows, feedback loops, and delays, generates its behavior over time. In supply chain architecture, SD represents a tiered network (Tier-n suppliers, ... Tier-1 suppliers, the OEM or focal firm, distributors, retailers, customers) as a set of interacting accumulations and decision rules. It is then used to explain why the network oscillates, amplifies, or collapses, and to test policies that change that behavior.

SD works at an aggregate level. It tracks continuous quantities such as inventory units, orders per week, and capacity, not individual items or agents. This suits questions about **policy design under feedback and delay**, such as:

- Why does order variability grow toward upstream tiers?
- Why do capacity and inventory swing in boom-and-bust cycles?
- How long does a disruption's effect persist after the cause is removed?
- Which information-sharing or ordering policy damps instability?

**Historical foundations**

- Jay Forrester (MIT) developed the approach in the 1950s and 1960s, applying servo-mechanism and control thinking to organizations (*Industrial Dynamics*, 1961), including multi-echelon distribution chains.
- The MIT "Beer Distribution Game" later became the standard experimental platform for showing how people misjudge feedback and delays in supply chains.
- John Sterman's *Business Dynamics* (2000) is the standard modern textbook, and it formalized the modeling process and the anchoring-and-adjustment ordering heuristic used below.
- Donella Meadows' *Thinking in Systems* popularized the stock-and-flow and loop vocabulary for general audiences.

### Core Building Blocks

| Element | Definition | Supply chain example | Notation |
| --- | --- | --- | --- |
| **Stock** | An accumulation that changes only through its flows | Inventory, supply line (orders in transit), backlog, capacity, workforce | Rectangle |
| **Flow** | A rate that fills or drains a stock | Orders placed, receipts, shipments, capacity additions | Pipe with valve |
| **Auxiliary (converter)** | An algebraic function of other variables, with no memory | Desired inventory, inventory gap, order decision | Circle or label |
| **Parameter (constant)** | A fixed input | Target cover (weeks), adjustment time | Label |
| **Source and sink (cloud)** | System-boundary stocks outside the model | Raw material source, end customer | Cloud |
| **Delay** | A lag between a cause and its effect | Production time, shipping time, forecast smoothing | First-order or $n$th-order structure |
| **Feedback loop** | A closed chain of causal links | Inventory correction, capacity chasing | Loop with polarity |

**Two kinds of delay**

- **Material (physical) delay:** a stock-and-flow lag, such as goods in transit or in production. The delayed quantity is conserved.
- **Information (perceptual) delay:** a lag in perceiving or acting on a signal, such as an exponentially smoothed demand forecast. The quantity is a belief, not a physical amount.

**Two kinds of feedback**

- **Reinforcing (positive) loop:** a change in a variable returns to amplify itself, producing exponential growth or collapse.
- **Balancing (negative) loop:** a change triggers a counteracting response aimed at a goal. Balancing loops with long delays overshoot and oscillate.

### Mathematical Foundations

**Stock accumulation.** A stock is the integral of its net flow:

$$S(t) = S(t_0) + \int_{t_0}^{t}\left[\text{inflow}(s) - \text{outflow}(s)\right]ds$$

Equivalently, $dS/dt = \text{inflow} - \text{outflow}$. Simulation software integrates this numerically. The simplest scheme is **Euler integration**:

$$S(t+\Delta t) = S(t) + \Delta t\,\left[\text{inflow}(t) - \text{outflow}(t)\right]$$

Higher-order schemes (Runge-Kutta 4) are available in most tools and allow larger steps for smooth models.

**Choosing the time step $\Delta t$.** A common guideline is to set $\Delta t$ to a fraction (about one quarter to one tenth) of the shortest time constant in the model. For $dx/dt = -x/\tau$, explicit Euler is stable only if $\Delta t < 2\tau$, and accuracy needs a much smaller step. Always check that halving $\Delta t$ does not change the results materially.

**First-order material delay.** A stock $S$ drains at a rate proportional to its level:

$$\text{outflow} = \frac{S}{\tau}, \qquad \frac{dS}{dt} = \text{inflow} - \frac{S}{\tau}$$

The average residence time is $\tau$. The step response of the outflow is $1 - e^{-t/\tau}$, which reaches about 63.2% of the new level at $t = \tau$.

**$n$th-order delay.** Cascade $n$ first-order stocks, each with time constant $D/n$. The mean delay stays $D$, and as $n$ grows the response approaches a fixed pipeline delay, which suits manufacturing and shipping better than first order.

**Information delay (exponential smoothing).** A forecast $E$ chasing an input $x$ with averaging time $\theta$:

$$\frac{dE}{dt} = \frac{x - E}{\theta}$$

**Dimensional consistency.** Every equation must balance in units. For example, units of inventory change per week equal receipts (units/week) minus shipments (units/week). Dimension checks catch many formulation errors.

### Causal Loop Diagrams (CLDs)

A **causal loop diagram** shows variables connected by arrows with polarity:

- **"+"** means both variables move in the same direction, all else equal.
- **"−"** means they move in opposite directions.
- **Loop polarity rule:** count the "−" links in a loop. An even count (including zero) gives a reinforcing loop, and an odd count gives a balancing loop.

CLDs capture the dynamic hypothesis qualitatively. They do not distinguish stocks from flows, so they are not simulatable on their own.

```mermaid
flowchart LR
    DI["Desired inventory"] -->|"+"| GAP["Inventory gap"]
    INV["Inventory"] -->|"-"| GAP
    GAP -->|"+"| ORD["Orders placed"]
    ORD -->|"+"| SL["Supply line"]
    SL -->|"+"| REC["Receipts"]
    REC -->|"+"| INV
    SL -->|"-"| SLG["Supply line gap"]
    DSL["Desired supply line"] -->|"+"| SLG
    SLG -->|"+"| ORD
    INC["Incoming orders"] -->|"+"| EXP["Expected demand"]
    EXP -->|"+"| DI
    EXP -->|"+"| DSL
    EXP -->|"+"| ORD
```

**Loop reading**

- **Inventory correction (balancing):** Inventory → Inventory gap (−) → Orders (+) → Supply line (+) → Receipts (+) → Inventory (+). One negative link, so it is balancing. The delay through the supply line makes it prone to overshoot.
- **Supply line correction (balancing):** Supply line → Supply line gap (−) → Orders (+) → Supply line (+). It restrains over-ordering when many orders are already in transit.
- **Demand signal processing:** Incoming orders → Expected demand (+) → Desired inventory (+) and Orders (+). When the incoming orders come from a downstream stage's own ordering rule, this link chain is how one stage's variability becomes the next stage's demand signal.

### Stock-and-Flow Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-label="Stock-and-flow structure of one supply chain stage (svg_diagram)">
<rect width="760" height="400" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">One Stage: Stock-and-Flow Structure (svg_diagram)</text>
<ellipse cx="65" cy="150" rx="40" ry="26" fill="#eeeeee" stroke="#777777" />
<text x="65" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Supplier</text>
<ellipse cx="715" cy="150" rx="35" ry="26" fill="#eeeeee" stroke="#777777" />
<text x="715" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Customer</text>
<g stroke="#444444" stroke-width="3" fill="none">
<line x1="105" y1="150" x2="198" y2="150" marker-end="url(#arrSD)" />
<line x1="320" y1="150" x2="448" y2="150" marker-end="url(#arrSD)" />
<line x1="570" y1="150" x2="678" y2="150" marker-end="url(#arrSD)" />
</g>
<g stroke="#444444" stroke-width="1.5" fill="#ffffff">
<circle cx="150" cy="150" r="8" />
<circle cx="385" cy="150" r="8" />
<circle cx="625" cy="150" r="8" />
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#222222" text-anchor="middle">
<text x="150" y="130">Orders placed</text>
<text x="385" y="130">Receipts</text>
<text x="625" y="130">Shipments</text>
</g>
<rect x="200" y="120" width="120" height="60" fill="#dbe9f6" stroke="#333333" stroke-width="1.5" />
<text x="260" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Supply line</text>
<text x="260" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">(on order)</text>
<rect x="450" y="120" width="120" height="60" fill="#cfe8cf" stroke="#333333" stroke-width="1.5" />
<text x="510" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Inventory</text>
<ellipse cx="150" cy="250" rx="75" ry="26" fill="#f9d9a8" stroke="#333333" />
<text x="150" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Ordering rule</text>
<rect x="300" y="300" width="180" height="40" fill="#f4e4f7" stroke="#333333" />
<text x="390" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Desired inventory S*</text>
<text x="390" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Desired supply line SL*</text>
<rect x="30" y="310" width="170" height="40" fill="#f4e4f7" stroke="#333333" />
<text x="115" y="328" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Expected demand E</text>
<text x="115" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">(smoothing time theta)</text>
<g stroke="#b03a2e" stroke-width="1.5" stroke-dasharray="5,4" fill="none">
<line x1="150" y1="224" x2="150" y2="160" marker-end="url(#arrSD)" />
<line x1="235" y1="182" x2="190" y2="228" marker-end="url(#arrSD)" />
<polyline points="510,182 510,255 228,255" marker-end="url(#arrSD)" />
<line x1="115" y1="308" x2="130" y2="274" marker-end="url(#arrSD)" />
<line x1="302" y1="320" x2="200" y2="270" marker-end="url(#arrSD)" />
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#444444">
<text x="520" y="215">Inventory and supply line levels</text>
<text x="520" y="230">are read by the ordering rule</text>
<text x="30" y="385">Legend: rectangle = stock, thick arrow with circle = flow, dashed arrow = information link, ellipse = source or sink</text>
</g>
</svg>

### The Modeling Process

Sterman's widely used process has five iterative steps:

1. **Problem articulation:** define the issue, the time horizon, and the **reference mode** (the observed or feared behavior pattern over time, such as oscillating inventory or growing order variance).
2. **Dynamic hypothesis:** propose, in terms of feedback structure and delays, why the behavior arises. Draw CLDs and decide the model boundary.
3. **Formulation:** build the stock-and-flow structure, write equations, and estimate parameters from data, interviews, and literature.
4. **Testing:** check units, extreme conditions, behavior reproduction, and sensitivity (see the testing section below).
5. **Policy design and evaluation:** change structure, parameters, or decision rules, then compare scenarios under uncertainty.

**Boundary selection for tiered networks.** A model is endogenous when its main behavior arises from feedback inside the boundary. A model of the bullwhip effect must therefore include the ordering decisions of each tier, since treating a downstream tier's orders as an external input would hide the main cause. The model should also include delays (production and shipping) and the forecasting rule at each tier.

### Formulating Supply Chain Structures

#### Inventory and Supply Line (Stock Management)

For stage $i$ with material delay $\tau_d$:

$$\frac{dI}{dt} = R - Sh, \qquad \frac{dSL}{dt} = O - R, \qquad R = \frac{SL}{\tau_d}$$

where $I$ is inventory, $SL$ the supply line, $R$ receipts, $Sh$ shipments, and $O$ orders placed. Shipments are limited by availability, so a common formulation is $Sh = \min(\text{incoming orders},\, I/\Delta t_{\min})$, which prevents negative inventory.

#### Ordering Rule: Anchoring and Adjustment

The ordering heuristic from Sterman's work is

$$O = \max\left(0,\; E + \frac{S^* - I}{\tau_I} + \beta\,\frac{SL^* - SL}{\tau_I}\right)$$

with these components:

- $E$ is expected demand, which is the anchor.
- $S^* = c\,E$ is desired inventory, where $c$ is the target cover in weeks.
- $SL^* = \tau_d E$ is the supply line needed to sustain flow at expected demand.
- $\tau_I$ is the inventory adjustment time.
- $\beta \in [0, 1]$ is the weight placed on the supply line. $\beta = 1$ means the decision maker fully accounts for goods already on order. $\beta = 0$ means the supply line is ignored.

Experimental studies of beer-game participants found $\beta$ well below 1 on average, which means people tend to under-weight orders in the pipeline. This is a documented behavioral pattern, and individual results vary.

#### Forecasting

Each stage forecasts demand from the orders it receives, typically with exponential smoothing ($\theta$ above). Because the incoming orders of an upstream stage are the outgoing orders of the downstream stage, each tier's forecast chases the variability of the tier before it.

#### Capacity and Multi-Tier Extensions

- **Capacity acquisition:** capacity is a stock increased by investment (with a construction delay) and reduced by depreciation. Investment responds to utilization or backlog, which creates the long-wave boom-and-bust patterns seen in some industries.
- **Backlog and delivery delay:** when orders exceed capacity, a backlog builds, delivery delay lengthens, and customers may order ahead, which feeds back to demand.
- **Supplier capacity coupling:** a Tier-1 supplier's lead time depends on its own Tier-2 supplier's capacity, so delays compound along the tiers.
- **Disruption modeling:** a disruption is a temporary reduction of a production or transport flow, and the model tracks how backlog, inventory, and recovery capacity respond afterward (the ripple effect).

### Stability and Oscillation Analysis

For a single stage with constant expected demand $E = D$ and an unconstrained ordering rule, deviations $i = I - S^*$ and $sl = SL - SL^*$ obey

$$\frac{di}{dt} = \frac{sl}{\tau_d}, \qquad \frac{d\,sl}{dt} = -\frac{i}{\tau_I} - \left(\frac{1}{\tau_d} + \frac{\beta}{\tau_I}\right) sl$$

This is a second-order linear system with characteristic equation

$$s^2 + \left(\frac{1}{\tau_d} + \frac{\beta}{\tau_I}\right)s + \frac{1}{\tau_I\,\tau_d} = 0$$

Its natural frequency and damping ratio are

$$\omega_n = \frac{1}{\sqrt{\tau_I\,\tau_d}}, \qquad \zeta = \frac{1}{2}\left(\sqrt{\frac{\tau_I}{\tau_d}} + \beta\sqrt{\frac{\tau_d}{\tau_I}}\right)$$

**Reading the result**

- If $\zeta < 1$, the response is **underdamped** and oscillates with damped frequency $\omega_d = \omega_n\sqrt{1-\zeta^2}$ and period $2\pi/\omega_d$.
- If $\zeta \ge 1$, the response approaches the target without overshoot.
- With $\beta = 0$, $\zeta = \tfrac{1}{2}\sqrt{\tau_I/\tau_d}$, so the stage oscillates whenever $\tau_I < 4\tau_d$. In other words, **correcting an inventory gap faster than about four times the delivery delay, while ignoring the supply line, produces oscillation.**
- Raising $\beta$ toward 1 increases damping, which is the quantitative case for supply line visibility.

**Example**

- With $\tau_d = 2$ weeks and $\tau_I = 4$ weeks: $\omega_n = 1/\sqrt{8} \approx 0.354$ rad/week.
- For $\beta = 0$: $\zeta \approx 0.707$, so $\omega_d = 0.25$ rad/week and the period is $2\pi/0.25 \approx 25.1$ weeks.
- For $\beta = 1$: $\zeta \approx 1.061$, which is overdamped.
- This linearization ignores the forecast loop, the $\max(0,\cdot)$ nonlinearity, and shipment limits, so it describes the local inventory-control loop, not the full multi-tier behavior.

### Worked Example 1: Four-Tier Chain with a Demand Step

This model chains four stages (Retailer, Wholesaler, Distributor, Factory) using the stock-and-flow and ordering structures above. Customer demand steps from 100 to 120 units/week at week 10. The model compares $\beta = 0$ (supply line ignored) with $\beta = 1$ (supply line fully accounted for).

**Parameters:** material delay $\tau_d = 2$ weeks, forecast smoothing $\theta = 4$ weeks, target cover $c = 2$ weeks, adjustment time $\tau_I = 4$ weeks, $\Delta t = 0.125$ weeks, horizon 120 weeks. Initial conditions are an equilibrium: $I = 200$, $SL = 200$, $E = 100$, orders $= 100$.

**Example**

```python
import numpy as np

def simulate(beta=1.0, n_stages=4, tau_d=2.0, theta=4.0, cover=2.0, tau_i=4.0,
             d0=100.0, d1=120.0, t_step=10.0, T=120.0, dt=0.125):
    n = int(T / dt)
    t = np.arange(n + 1) * dt
    cust = np.where(t >= t_step, d1, d0)          # customer demand: step input

    I  = np.full(n_stages, cover * d0)            # inventory stocks
    SL = np.full(n_stages, tau_d * d0)            # supply line stocks
    E  = np.full(n_stages, d0)                    # expected demand (information stocks)
    O  = np.full(n_stages, d0)                    # orders placed

    orders_hist = np.zeros((n + 1, n_stages)); orders_hist[0] = O
    inv_hist    = np.zeros((n + 1, n_stages)); inv_hist[0] = I

    for k in range(n):
        incoming = np.empty(n_stages)
        incoming[0] = cust[k]                     # retailer sees customer demand
        incoming[1:] = O[:-1]                     # each upstream stage sees downstream orders

        receipts = SL / tau_d                     # first-order material delay
        ship = np.minimum(incoming, I / dt)       # cannot ship more than on hand

        s_star = cover * E                        # desired inventory
        sl_star = tau_d * E                       # desired supply line
        O = np.maximum(0.0, E + (s_star - I) / tau_i + beta * (sl_star - SL) / tau_i)

        I  = I  + dt * (receipts - ship)          # Euler integration of stocks
        SL = SL + dt * (O - receipts)
        E  = E  + dt * (incoming - E) / theta

        orders_hist[k + 1] = O; inv_hist[k + 1] = I
    return t, cust, orders_hist, inv_hist

names = ["Retailer", "Wholesaler", "Distributor", "Factory"]
for beta in (0.0, 1.0):
    t, cust, orders, inv = simulate(beta=beta)
    print("beta", beta)
    for i, name in enumerate(names):
        pk = orders[:, i].max()
        tpk = t[orders[:, i].argmax()]
        print(f"  {name:12s} peak order {pk:7.2f} at t={tpk:6.2f}  "
              f"min inv {inv[:, i].min():8.2f}  excess/step {(pk - 100) / 20:5.2f}")
```

**Output**

```text
beta 0.0
  Retailer     peak order  133.03 at t= 15.88  min inv   152.98  excess/step  1.65
  Wholesaler   peak order  152.23 at t= 17.75  min inv   129.64  excess/step  2.61
  Distributor  peak order  180.95 at t= 19.50  min inv    94.39  excess/step  4.05
  Factory      peak order  223.95 at t= 21.12  min inv    41.83  excess/step  6.20
beta 1.0
  Retailer     peak order  129.14 at t= 16.00  min inv   152.83  excess/step  1.46
  Wholesaler   peak order  141.45 at t= 17.75  min inv   136.04  excess/step  2.07
  Distributor  peak order  158.20 at t= 19.38  min inv   112.85  excess/step  2.91
  Factory      peak order  181.08 at t= 21.00  min inv    81.21  excess/step  4.05
```

The "excess/step" column is the peak order rate above the initial 100 units/week, divided by the 20 units/week size of the demand step.

**Interpretation**

- **Amplification grows upstream.** A 20% step in customer demand produces a peak factory order rate of about 224 units/week (more than double the starting rate) when the supply line is ignored.
- **Peaks are delayed upstream.** Peak order times move later by roughly 1.5 to 2 weeks per tier, so the upstream tier sees the surge after a lag and after it has been magnified. This is the delay-and-feedback structure that makes the cause and the effect hard to connect.
- **Supply line awareness damps but does not remove amplification.** Setting $\beta = 1$ lowers every peak and keeps inventories higher at the minimum (factory minimum inventory is 81 versus 42). Amplification remains because the desired inventory $S^* = cE$ and desired supply line $SL^* = \tau_d E$ both scale with expected demand. Meeting a higher target requires building about $(c + \tau_d)\Delta E = 4 \times 20 = 80$ extra units of stock beyond the flow increase, and each tier passes that one-time surge to the next as demand.
- **Retailer inventory dips immediately.** Retail inventory falls to about 153 even though the retailer reacts promptly, because shipments rise before replenishment orders arrive.
- **Caveat:** these magnitudes depend on the parameter values, the ordering rule, and the demand pattern, and they may vary in real networks.

### Worked Example 2: Verifying the Analytical Results

This script checks the damping and period formulas against a direct simulation of a single stage with constant demand and a one-time inventory shortfall of 50 units, and verifies the first-order delay step response.

**Example**

```python
import math

tau_d, tau_i = 2.0, 4.0

def zeta(beta):
    return 0.5 * (math.sqrt(tau_i / tau_d) + beta * math.sqrt(tau_d / tau_i))

for beta in (0.0, 0.5, 1.0):
    print(f"Damping ratio beta={beta:.1f}: {zeta(beta):.4f}")

wn = 1 / math.sqrt(tau_i * tau_d)
wd = wn * math.sqrt(1 - zeta(0.0) ** 2)
print(f"Natural frequency: {wn:.4f} rad/week")
print(f"Damped frequency: {wd:.4f} rad/week")
print(f"Predicted period: {2 * math.pi / wd:.2f} weeks")

def single_stage(beta, T=200.0, dt=0.01, inv_gap=-50.0, D=100.0, cover=2.0):
    I = cover * D + inv_gap          # start 50 units below target
    SL = tau_d * D
    path = []
    for _ in range(int(T / dt)):
        receipts = SL / tau_d
        orders = D + (cover * D - I) / tau_i + beta * (tau_d * D - SL) / tau_i
        I += dt * (receipts - D)
        SL += dt * (orders - receipts)
        path.append(I)
    return path, dt

path, dt = single_stage(beta=0.0)
target = 200.0
peaks = [k for k in range(1, len(path) - 1)
         if path[k] > path[k - 1] and path[k] >= path[k + 1] and path[k] > target]
print(f"Measured period (simulation, beta=0): {(peaks[1] - peaks[0]) * dt:.2f} weeks")

x, dt1 = 0.0, 0.01
for _ in range(int(tau_d / dt1)):
    x += dt1 * (1 - x) / tau_d
print(f"Euler first-order delay at t=tau: {x:.4f} (exact {1 - math.exp(-1):.4f})")
```

**Output**

```text
Damping ratio beta=0.0: 0.7071
Damping ratio beta=0.5: 0.8839
Damping ratio beta=1.0: 1.0607
Natural frequency: 0.3536 rad/week
Damped frequency: 0.2500 rad/week
Predicted period: 25.13 weeks
Measured period (simulation, beta=0): 25.07 weeks
Euler first-order delay at t=tau: 0.6330 (exact 0.6321)
```

**Conclusion:** the simulated period (about 25.07 weeks) agrees with the closed-form prediction (about 25.13 weeks), and the Euler step reproduces the exact 63.2% step response to within about 0.001 at this time step. When a model has a tractable linear core, comparing it to analytic results is a strong verification test. Small differences come from the discrete time step.

### Common Supply Chain Archetypes

System archetypes are recurring feedback structures that explain typical problem behavior.

| Archetype | Structure | Supply chain manifestation |
| --- | --- | --- |
| **Bullwhip (amplification through ordering)** | Balancing inventory loops with delays chained across tiers, plus demand forecast chasing | Order variance grows toward upstream tiers |
| **Shortage gaming (phantom demand)** | Reinforcing loop: shortage → rationing → inflated orders → higher apparent demand → worse shortage | Customers over-order during allocation; demand collapses when supply recovers |
| **Capacity chasing (boom and bust)** | Delays in capacity construction with investment driven by current utilization | Oversupply after multiple suppliers expand simultaneously |
| **Fixes that backfire** | A quick fix with a delayed side effect | Expediting and extra safety stock raise cost and variability later |
| **Limits to growth** | Reinforcing growth constrained by a balancing limit | Growth halts when supplier capacity or logistics saturate |
| **Shifting the burden** | A symptomatic fix weakens the fundamental solution | Buffer inventory used instead of fixing lead-time variability |
| **Eroding goals** | Standards are lowered to close the gap | Service-level targets quietly relaxed after repeated shortfalls |

### Applications in Tiered Supply Chains

- **Bullwhip diagnosis:** identify which structural elements (forecasting, cover policy, batching, delays, supply line neglect) drive amplification and quantify each policy's effect.
- **Information sharing:** evaluate sharing end-customer demand with all tiers, which removes forecast chasing at upstream tiers.
- **Lead-time reduction:** assess how shorter delays raise stability margins ($\zeta$ increases as $\tau_d$ shrinks relative to $\tau_I$).
- **Vendor-managed inventory and collaborative planning:** model altered decision rules and information flows.
- **Capacity planning and boom-bust cycles:** simulate supplier capacity investment with construction delay and demand feedback.
- **Disruption and recovery:** model a temporary loss of a Tier-2 flow and the resulting backlog, stock-outs, and recovery time at downstream tiers.
- **Inventory policy design:** test target cover and adjustment-time settings before changing ERP parameters.
- **Closed-loop and circular supply chains:** represent returns, remanufacturing, and stocks of used products with their own feedback loops.

### Model Testing and Validation

SD validation emphasizes **confidence building** through multiple tests, since no single test proves a model correct.

| Test | Question |
| --- | --- |
| Structure verification | Does the model structure match known real-world structure and decision processes? |
| Parameter verification | Are parameter values consistent with data and knowledge, and do they have real-world meaning? |
| Dimensional consistency | Do all equations balance in units without arbitrary scaling constants? |
| Boundary adequacy | Does the model include the feedback loops needed for the issue, and would a wider boundary change policy conclusions? |
| Extreme conditions | Does the model behave sensibly when inputs go to zero or very large values (for example, inventory never goes negative)? |
| Integration error | Do results change when $\Delta t$ is halved or the integration method changes? |
| Behavior reproduction | Does the model reproduce the reference mode and key features (period, amplitude, phase) of historical behavior? |
| Behavior anomaly | Does the model produce unreal behavior that points to a structural flaw? |
| Sensitivity analysis | Which parameters and structural assumptions change conclusions, and are policies robust across plausible ranges? |
| Family member / surprise behavior | Does the model behave like related systems, and are surprising results explained by real structure? |

These tests build on the Forrester and Senge (1980) framework and the testing chapter of Sterman (2000).

**Sensitivity and uncertainty methods**

- One-at-a-time parameter sweeps.
- Monte Carlo sampling from parameter distributions, summarized with percentile bands.
- Latin hypercube sampling for efficient coverage of high-dimensional parameter spaces.
- Calibration by optimizing parameters to minimize error against historical time series, with care about identifiability since many parameter sets may fit equally well.

### Policy Design Levers

| Lever | Mechanism | Expected effect on dynamics |
| --- | --- | --- |
| Increase supply line weight $\beta$ | Ordering rule accounts for goods in transit | Higher damping, smaller overshoot |
| Increase inventory adjustment time $\tau_I$ | Slower, gentler correction of gaps | Lower amplification, slower recovery from shortfalls |
| Shorten material delay $\tau_d$ | Faster physical response | Higher stability margin |
| Share end-customer demand | Each tier forecasts from the same signal | Removes cascaded forecast chasing |
| Lengthen forecast averaging time $\theta$ | Smoother demand estimates | Less reaction to noise, slower response to real shifts |
| Smooth or cap order changes | Rate limiter on ordering | Less amplification, risk of stockouts during real surges |
| Fixed-quantity or allocation rules | Remove gaming incentives | Dampens phantom demand |
| Decoupling buffers at chokepoints | Inventory placed where variability enters | Shields downstream tiers, adds holding cost |

Policies should be tested together, because a change that damps one loop can strengthen another (for example, a longer $\theta$ slows the response to genuine demand shifts and may increase stockouts).

### Software Tools

| Tool | Notes |
| --- | --- |
| **Vensim** (Ventana Systems) | Widely used SD tool with CLD and stock-and-flow editors, sensitivity and optimization features |
| **Stella / iThink** (isee systems) | Visual stock-and-flow modeling with a strong teaching tradition |
| **AnyLogic** | Multi-method platform supporting SD, discrete-event, and agent-based models in one model |
| **Powersim** | Commercial SD environment |
| **Insight Maker** | Browser-based, free modeling environment |
| **PySD** (Python) | Library that translates Vensim and XMILE models into Python for analysis workflows |
| **SciPy / NumPy** | Hand-coded models using ODE solvers such as `solve_ivp` for custom analysis |
| **XMILE** | OASIS interchange standard for SD models, supporting portability across tools |

Tool features and versions change over time, so check current documentation before selecting a tool.

### Comparison with Other Simulation Approaches

| Aspect | System dynamics | Discrete-event simulation | Agent-based simulation |
| --- | --- | --- | --- |
| Unit of analysis | Aggregate stocks and rates | Individual entities moving through processes | Autonomous agents with rules |
| Time | Continuous (numerically stepped) | Event-driven | Typically stepped or event-driven |
| Strength | Feedback, delays, long-term policy effects | Queueing, resource contention, operational detail | Heterogeneity, adaptation, emergence |
| Typical question | Why does the system oscillate or amplify? | What is the throughput or waiting time? | How do local interactions produce network-level patterns? |
| Data needs | Moderate (aggregate and time-series) | High (process-level detail) | High (agent behavior and attributes) |
| Weakness | Hides individual variation and discrete events | Weak at representing soft feedback and policy loops | Calibration and validation are harder |

Hybrid models are common, for example SD for strategic capacity and demand feedback combined with discrete-event simulation for plant-level operations.

### Limitations and Common Pitfalls

- **Overly narrow boundary:** treating downstream orders or supplier performance as exogenous hides the feedback that creates the behavior.
- **Excessive detail:** adding SKU-level or agent-level detail to an SD model defeats its purpose and makes testing difficult. Match the model's resolution to the question.
- **Ignoring delays or using fixed delays carelessly:** the delay order (first order versus higher order) changes stability and oscillation, so choose it based on the actual process.
- **Time step too large:** an unstable or inaccurate integration can look like real oscillation. Always run an integration-error test.
- **Over-reliance on point estimates:** results depend on parameter values, so report sensitivity ranges.
- **Confusing correlation with structure:** a model that fits history by tuning many parameters may still have the wrong structure and mislead policy design.
- **Negative stocks:** forgetting constraints such as $\max(0,\cdot)$ on orders and availability limits on shipments yields physically impossible behavior.
- **Aggregation bias:** aggregating heterogeneous suppliers or products can hide the variability and sourcing structure that drive disruptions.
- **Modeling the plan, not the behavior:** decision rules should represent how people actually decide with the information they have, not how an optimizer would decide.
- **Behavioral caveat:** simulated amplification and oscillation results depend on assumptions about decision rules, data availability, and demand patterns, and they may vary in real supply chains.

**Key Points**

- System dynamics explains behavior over time from structure: stocks, flows, feedback loops, and delays.
- Stocks integrate net flows, and numerical simulation uses small time steps (Euler or higher-order methods) with an integration-error check.
- Balancing loops with delays oscillate, and reinforcing loops produce exponential growth or collapse. Loop polarity is determined by counting negative links.
- The anchoring-and-adjustment ordering rule, with its supply line weight $\beta$, is a standard structure for modeling stock management in supply chain tiers.
- For a single stage, the damping ratio $\zeta = \tfrac{1}{2}\left(\sqrt{\tau_I/\tau_d} + \beta\sqrt{\tau_d/\tau_I}\right)$ shows that fast inventory correction, long delays, and supply line neglect cause oscillation. Raising $\beta$ increases damping.
- In a chained four-tier example, a 20% demand step produced a factory order peak of about 224 units/week with $\beta = 0$ and about 181 with $\beta = 1$. Supply line awareness reduces but does not eliminate amplification, because targets scale with expected demand.
- SD models are validated through multiple tests (structure, units, extreme conditions, behavior reproduction, sensitivity), not a single fit measure.
- Supply chain archetypes (bullwhip, shortage gaming, capacity chasing, fixes that backfire) provide reusable dynamic hypotheses.
- SD complements discrete-event and agent-based simulation, and hybrid models combine their strengths.

**Related Topics**

- Causal loop diagram construction and loop dominance analysis
- Beer Distribution Game and misperceptions of feedback
- Bullwhip effect measurement, causes, and mitigation
- Discrete-event simulation of supply chain operations
- Agent-based modeling of supplier networks
- Hybrid simulation (system dynamics with discrete-event or agent-based models)
- Control-theoretic analysis of inventory and production policies (APIOBPCS family)
- Supply chain disruption and ripple effect modeling
- Sensitivity analysis, Monte Carlo, and calibration in SD models
- Simulation-optimization and digital twins for supply chain policy design
- PySD and Python-based SD workflows