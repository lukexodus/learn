## Reorder Point and Periodic Review Policies


### Overview

A **replenishment policy** answers two questions for every stocked item: *when* to order and *how much* to order. **Reorder point (continuous review) policies** watch inventory continuously and trigger an order when a threshold is crossed. **Periodic review policies** inspect inventory only at fixed intervals and order at those moments. Both families are built on the same logic. Stock must cover demand during a *protection interval* (the time during which no new order can arrive to help), and safety stock buffers uncertainty during that interval.

In multiechelon (tiered) supply chains, each node (supplier, plant, distribution center, store) runs one of these policies. How well the policies are parameterized, and how they are coordinated across tiers, determines where inventory sits, how much of it exists, and how much demand variability is amplified upstream.

**Key Points**

- The reorder decision uses **inventory position** (on-hand plus on-order minus backorders), not on-hand stock, so orders already in transit are not double-counted.
- The protection interval is the lead time $L$ for continuous review and the review period plus lead time $R+L$ for periodic review. The longer interval raises safety stock by about $\sqrt{(R+L)/L}$ under independent demand.
- Safety stock is $z\,\sigma$ over the protection interval, where $z$ comes from a cycle service level, a fill rate, or a cost trade-off.
- Cycle service level and fill rate are different. When order quantities are large relative to lead-time demand, a high fill rate can coexist with a modest cycle service level.
- The $(s,S)$ family is optimal for a single item with fixed ordering cost, and base-stock policies are optimal when the fixed cost is zero, under standard convexity assumptions.
- In multiple tiers, the lead time seen by a downstream node includes delay caused by upstream stockouts, and downstream orders form the (lumpier, more variable) demand of the upstream node.

### Core Concepts

#### Inventory Position and Net Inventory

$$IP = OH + OO - BO, \qquad NI = OH - BO$$

Here $OH$ is on-hand stock, $OO$ is on-order (in transit) quantity, $BO$ is backorders, $IP$ is inventory position, and $NI$ is net inventory. Orders are triggered by $IP$ because an order already placed will arrive and should not be reordered. Net inventory is what the customer experiences.

#### Protection Interval

The **protection interval** is the span of time during which demand must be met from stock that is already on hand or already on order.

| Review mode | Protection interval | Reason |
| --- | --- | --- |
| Continuous | $L$ | A new order can be placed the instant the position hits the trigger, and it arrives $L$ later |
| Periodic with review period $R$ | $R + L$ | An order placed at one review can only be corrected at the next review, then takes $L$ to arrive |

#### Demand Statistics over the Protection Interval

For independent, identically distributed per-period demand with mean $d$ and standard deviation $\sigma_d$, over $n$ periods:

$$\mu_n = n\,d, \qquad \sigma_n = \sigma_d\sqrt{n}$$

If lead time is random with mean $\bar L$ and standard deviation $\sigma_{LT}$, independent of demand:

$$\sigma_L^2 = \bar L\,\sigma_d^2 + d^2\,\sigma_{LT}^2$$

When demand is forecast, $\sigma_d$ should be replaced by the standard deviation of **forecast error** measured at the forecast horizon equal to the protection interval. For normally distributed errors, $\sigma \approx 1.25 \times \text{MAD}$ (mean absolute deviation).

#### Service Level Definitions

| Metric | Definition | Typical use |
| --- | --- | --- |
| Type 1: cycle service level (CSL) | Probability of no stockout during a replenishment cycle | Simple target, direct from $z=\Phi^{-1}(\text{CSL})$ |
| Type 2: fill rate | Fraction of demand satisfied immediately from stock | Contractual and customer-facing target |
| Type 3: ready rate | Fraction of time with positive on-hand stock | Operational availability reporting |
| Cost-based | Trade-off of holding cost against a shortage penalty $\pi$ or $b$ | Item-level optimization when shortage costs are known |

### Policy Taxonomy

| Policy | Review | Trigger | Order quantity | Typical use |
| --- | --- | --- | --- | --- |
| $(s,Q)$ | Continuous | $IP \le s$ | Fixed $Q$ | Steady demand, order cost dominated by lot size |
| $(s,S)$ | Continuous | $IP \le s$ | $S - IP$ | Lumpy demand where $IP$ can fall well below $s$ |
| $(S-1,S)$ | Continuous | Each demand unit | 1 unit (restore to $S$) | Slow-moving, expensive, repairable items |
| $(R,S)$ | Periodic | Every $R$ | $S - IP$ | Coordinated deliveries, shared transport |
| $(R,s,S)$ | Periodic | Every $R$ if $IP \le s$ | $S - IP$ | Periodic reviews with a fixed ordering cost |
| Two-bin / Kanban | Visual | Empty bin | One bin (fixed $Q$) | Low-value items, an $(s,Q)$ approximation with no system overhead |

```mermaid
flowchart TD
    A["Compute inventory position: on hand plus on order minus backorders"] --> B{"Review type"}
    B -->|"Continuous: after every transaction"| C{"Position at or below s?"}
    B -->|"Periodic: at every R time units"| D{"Policy variant"}
    C -->|"Yes"| E["Order fixed Q for s Q, or order up to S for s S"]
    C -->|"No"| F["Do nothing until the next transaction"]
    D -->|"R S"| G["Always order S minus position"]
    D -->|"R s S"| H{"Position at or below s?"}
    H -->|"Yes"| I["Order S minus position"]
    H -->|"No"| J["Skip until the next review"]
```

### Continuous Review: Reorder Point Policies

#### The $(s,Q)$ Policy

Monitor inventory position continuously. When $IP \le s$, order a fixed quantity $Q$. The order arrives after lead time $L$. With unit-sized demand transactions, position hits $s$ exactly, so at most one order is outstanding per cycle when $Q > s - $ (lead-time demand).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 356" width="640" height="356" role="img" aria-labelledby="sqTitle">
<title id="sqTitle">(s,Q) Policy Inventory Cycle (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">(s,Q) Policy Inventory Cycle (svg_diagram)</text>
<line x1="70" y1="50" x2="70" y2="260" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="260" x2="610" y2="260" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="146" x2="600" y2="146" stroke="#E8794C" stroke-width="1.5" stroke-dasharray="6 4" />
<line x1="70" y1="222" x2="600" y2="222" stroke="#4CAF50" stroke-width="1.5" stroke-dasharray="6 4" />
<polyline points="70,70 230,222 230,70 390,222 390,70 550,222 550,70 600,117.5" fill="none" stroke="#4C9BE8" stroke-width="2.5" />
<circle cx="150" cy="146" r="4" fill="#E8794C" />
<circle cx="310" cy="146" r="4" fill="#E8794C" />
<circle cx="470" cy="146" r="4" fill="#E8794C" />
<line x1="150" y1="146" x2="150" y2="260" stroke="currentColor" stroke-width="1" stroke-dasharray="2 3" />
<line x1="230" y1="222" x2="230" y2="260" stroke="currentColor" stroke-width="1" stroke-dasharray="2 3" />
<text x="64" y="74" text-anchor="end" font-size="12" fill="currentColor">Q + SS</text>
<text x="64" y="150" text-anchor="end" font-size="12" fill="currentColor">s</text>
<text x="64" y="226" text-anchor="end" font-size="12" fill="currentColor">SS</text>
<text x="64" y="264" text-anchor="end" font-size="12" fill="currentColor">0</text>
<text x="224" y="104" text-anchor="end" font-size="11" fill="currentColor">+Q on receipt</text>
<text x="156" y="276" text-anchor="end" font-size="11" fill="currentColor">order placed</text>
<text x="224" y="276" font-size="11" fill="currentColor">order arrives</text>
<line x1="150" y1="288" x2="230" y2="288" stroke="currentColor" stroke-width="1.5" />
<line x1="150" y1="283" x2="150" y2="293" stroke="currentColor" stroke-width="1.5" />
<line x1="230" y1="283" x2="230" y2="293" stroke="currentColor" stroke-width="1.5" />
<text x="190" y="306" text-anchor="middle" font-size="12" fill="currentColor">lead time L</text>
<text x="604" y="264" font-size="12" fill="currentColor">time</text>
<line x1="70" y1="326" x2="100" y2="326" stroke="#4C9BE8" stroke-width="2.5" />
<text x="106" y="330" font-size="12" fill="currentColor">On-hand inventory</text>
<line x1="260" y1="326" x2="290" y2="326" stroke="#E8794C" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="296" y="330" font-size="12" fill="currentColor">s: reorder point, compared with inventory position</text>
<line x1="70" y1="344" x2="100" y2="344" stroke="#4CAF50" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="106" y="348" font-size="12" fill="currentColor">SS: safety stock, the expected on-hand level when an order arrives</text>
</svg>

#### Reorder Point and Safety Stock

$$s = \mu_L + z\,\sigma_L, \qquad SS = z\,\sigma_L, \qquad z = \Phi^{-1}(\text{CSL})$$

Under this rule, the probability that lead-time demand $X_L$ exceeds $s$ is $1 - \text{CSL}$.

#### Order Quantity

The **Economic Order Quantity (EOQ)** balances ordering cost $K$ per order against holding cost $h$ per unit per year at annual demand $D$:

$$Q^{EOQ} = \sqrt{\frac{2KD}{h}}$$

The EOQ cost curve is flat near the optimum. If the actual order quantity is $Q = r\,Q^{EOQ}$, the ordering-plus-holding cost is multiplied by $\tfrac12\left(r + \tfrac1r\right)$. For $r = 1.2$ the penalty is about 1.7%, and for $r = 0.5$ or $2$ it is 25%. This tolerance is why rounding to case packs, pallets, or truckloads is usually inexpensive.

#### Cost-Optimal Joint $(Q, s)$

With a shortage penalty $\pi$ per unit short (backorder case) and $n(s) = E[(X_L - s)^+]$ the expected shortage per cycle, the Hadley-Whitin conditions are:

$$Q^* = \sqrt{\frac{2D\,[K + \pi\,n(s)]}{h}}, \qquad 1 - F_L(s^*) = \frac{h\,Q^*}{\pi D}$$

These two equations are solved iteratively, starting from the EOQ. The implied cycle service level is $1 - hQ^*/(\pi D)$, so a higher shortage penalty or a smaller lot size raises service.

#### Fill-Rate Targeting

For normal lead-time demand, the expected shortage per cycle is $\sigma_L L(z)$, where $L(z) = \phi(z) - z\,[1-\Phi(z)]$ is the standard normal loss function. The fill rate is approximately:

$$\beta \approx 1 - \frac{\sigma_L\,L(z)}{Q}$$

To hit a target $\beta$, solve $L(z) = (1-\beta)\,Q/\sigma_L$ for $z$ numerically. Because $Q$ appears in the denominator, large lots yield high fill rates with little safety stock.

#### Expected On-Hand Inventory

$$E[OH] \approx \frac{Q}{2} + s - \mu_L + n(s) \approx \frac{Q}{2} + SS$$

The correction term $n(s)$ is small when shortages are rare.

#### Undershoot with Discrete Demand

The formulas assume the position crosses $s$ exactly. If demand arrives in lumps or is observed in discrete steps (for example, daily), the position typically falls *below* $s$ before the order is placed. The effective trigger is lower than $s$ by the average **undershoot** (roughly half a period of demand for small transactions), which reduces the real service level. Two remedies are common: add the expected undershoot to $s$, or use an $(s,S)$ rule that orders up to $S$ so the overshoot is replenished.

#### The $(s,S)$ and $(S-1,S)$ Policies

For $(s,S)$, order $S - IP$ whenever $IP \le s$. With unit demand transactions it reduces to $(s,Q)$ with $Q = S - s$. For a single item with a fixed ordering cost and convex holding and shortage costs, an $(s,S)$ policy is optimal (Scarf, 1960, for finite horizons; Iglehart, 1963, for the infinite horizon). If the fixed cost is zero, the optimal policy is a base-stock policy with order-up-to level $S$.

For slow-moving items with unit demands, the **$(S-1,S)$ base-stock policy** orders one unit for each unit demanded, so inventory position is always $S$. For Poisson demand with backorders, the fill rate equals $P(X_L \le S - 1)$, and the cost-optimal $S$ is the smallest value satisfying $F_L(S) \ge b/(b+h)$, where $h$ is holding cost and $b$ is backorder cost per unit per unit time.

```python
import math

def pcdf(k, mu):
    return sum(math.exp(-mu) * mu**i / math.factorial(i) for i in range(k + 1)) if k >= 0 else 0.0

lam, LT = 0.5, 10                  # units/day, lead time in days
m = lam * LT                       # mean lead-time demand = 5

S = 1
while pcdf(S - 1, m) < 0.95:       # fill-rate target
    S += 1
print("S for 95% fill:", S, "fill:", round(pcdf(S - 1, m), 4))

h_, b_ = 0.02, 0.30                # per unit per day
ratio = b_ / (b_ + h_)
S2 = 0
while pcdf(S2, m) < ratio:         # cost-based critical ratio
    S2 += 1
print("ratio", round(ratio, 4), "cost-optimal S:", S2,
      "F(S-1)=", round(pcdf(S2 - 1, m), 4), "F(S)=", round(pcdf(S2, m), 4))
```

**Output**

```plaintext
S for 95% fill: 10 fill: 0.9682
ratio 0.9375 cost-optimal S: 9 F(S-1)= 0.9319 F(S)= 0.9682
```

#### Worked Example: $(s,Q)$

An item has demand of 40 units per day (250 working days per year, so $D = 10{,}000$), daily demand standard deviation 12, lead time 9 days, ordering cost $100, holding cost $2 per unit per year, and a 95% cycle service level target.

- $Q^{EOQ} = \sqrt{2 \times 100 \times 10{,}000 / 2} = 1{,}000$ units (a 25-day cycle)
- $\mu_L = 360$, $\sigma_L = 12\sqrt{9} = 36$, $z = 1.645$
- $SS = 59.2$ and $s = 419.2$ units
- Fill rate $\approx 99.92\%$, average inventory $\approx 559.2$ units, annual cost $\approx \$2{,}118$ (ordering $1,000 plus holding $1,118)
- For a **99% fill rate** instead, $z \approx 0.272$, so $SS \approx 9.8$ and $s \approx 369.8$. The implied cycle service level is only about 60.7%, illustrating that a long order cycle relative to lead-time demand makes fill-rate targets cheap compared with cycle-service-level targets.
- With a shortage penalty $\pi = \$5$ per unit short, the Hadley-Whitin iteration gives $Q^* \approx 1{,}014.7$, $s^* \approx 422.8$, and an implied cycle service level of 95.9%.

### Periodic Review Policies

#### The $(R,S)$ Order-Up-To Policy

Every $R$ time units, observe the inventory position and order enough to bring it back to the **order-up-to level** $S$:

$$q_t = S - IP_t, \qquad S = \mu_{R+L} + z\,\sigma_{R+L}$$

Because orders replace exactly the demand since the last review, the order size varies with demand while the order interval is fixed. Key approximations for independent demand:

$$E[OH] \approx \frac{d\,R}{2} + z\,\sigma_{R+L}, \qquad \beta \approx 1 - \frac{\sigma_{R+L}\,L(z)}{d\,R}$$

The fill-rate expression is a standard approximation that neglects carry-over backorders between cycles.

The annual cost for $\tau$ review opportunities per year and review period $R$ (in the same time unit) is:

$$C(R) = \frac{\tau\,K}{R} + h\left(\frac{d\,R}{2} + z\,\sigma_d\sqrt{R+L}\right)$$

If the fixed cost $K$ is zero, the optimal periodic policy is an order-up-to rule where the protection-interval demand distribution is stocked to the newsvendor critical ratio $b/(b+h)$ (with the exact interval convention, $R+L$ or $L+1$ in unit-period models, depending on the cost-accounting timing [Inference: convention varies by textbook]).

#### Choosing the Review Period

The review period trades off three costs:

- **Ordering and transport cost:** longer $R$ means fewer orders, so it falls.
- **Cycle stock:** longer $R$ raises the $dR/2$ term.
- **Safety stock:** longer $R$ raises $\sigma_{R+L}$, so the term $z\sigma_d\sqrt{R+L}$ grows.

In practice $R$ is often fixed by supplier delivery schedules, truck routes, or shared replenishment cycles, and a natural starting value is $R \approx Q^{EOQ}/d$.

#### The $(R,s,S)$ Policy

At each review, order up to $S$ only if $IP \le s$. This avoids tiny orders when the fixed cost is significant. The policy generalizes the others:

- $s = S$ yields $(R,S)$ (always order).
- $R \to 0$ (continuous monitoring) yields $(s,S)$.

A practical parameterization sets $s$ to cover the protection interval $R+L$ at the target service, and $S \approx s + Q^{EOQ}$. Because orders exceed $Q$ by the undershoot at the review, and because $s$ is tuned for service, the exact parameters are normally refined through simulation.

#### Comparison

| Attribute | $(s,Q)$ | $(R,S)$ | $(R,s,S)$ |
| --- | --- | --- | --- |
| Review | Continuous | Periodic | Periodic |
| Protection interval | $L$ | $R+L$ | $R+L$ |
| Order size | Fixed | Variable | Variable, only when needed |
| Safety stock (iid demand) | Lowest | Higher by $\sqrt{(R+L)/L}$ | Higher by $\sqrt{(R+L)/L}$ |
| Order timing | Variable | Predictable | Semi-predictable |
| Administrative load | High, needs continuous tracking | Low, schedulable | Moderate |
| Consolidation across items | Hard | Easy (common $R$) | Easy |

**Example**

Using the same item (40 units per day, $\sigma_d = 12$, $L = 9$ days, $100 per order, $2 per unit per year, 95% cycle service level) with $(R,S)$ at $R = 25$ days (matching the EOQ cycle):

- Protection interval $R + L = 34$ days, $\mu = 1{,}360$, $\sigma = 12\sqrt{34} \approx 69.97$
- $SS \approx 115.1$ and $S \approx 1{,}475$
- The safety stock is $\sqrt{34/9} \approx 1.94$ times the $(s,Q)$ safety stock (115.1 versus 59.2)
- Average inventory $\approx 615$ units and annual cost $\approx \$2{,}230$, about 5.3\% above the $(s,Q)$ cost of $2,118 for the same order frequency

The price of periodic review is extra safety stock, and the benefits are predictable ordering, easier consolidation, and no need for continuous monitoring.

### Numerical Evaluation

#### Analytic Calculator

```python
import math
from statistics import NormalDist

N = NormalDist()
def loss(z):                                   # standard normal loss function L(z)
    return N.pdf(z) - z * (1 - N.cdf(z))

def z_for_fill(beta, Q, sigma):                # solve sigma*L(z) = (1-beta)*Q by bisection
    target = (1 - beta) * Q / sigma
    lo, hi = -5.0, 6.0
    for _ in range(100):
        mid = (lo + hi) / 2
        if loss(mid) > target: lo = mid
        else: hi = mid
    return (lo + hi) / 2

d, sd, L, K, h, days_yr = 40.0, 12.0, 9, 100.0, 2.0, 250
D = d * days_yr
z = N.inv_cdf(0.95)

# (s,Q)
Q = math.sqrt(2 * D * K / h)
muL, sigL = d * L, sd * math.sqrt(L)
SS = z * sigL
s = muL + SS
fill = 1 - sigL * loss(z) / Q
avg_inv = Q / 2 + SS
cost = D / Q * K + h * avg_inv
print("== (s,Q) ==")
print(f"Q={Q:.1f} muL={muL:.1f} sigL={sigL:.1f} z={z:.3f} SS={SS:.1f} s={s:.1f}")
print(f"fill rate={fill:.4%} avg inventory={avg_inv:.1f} annual cost={cost:.1f}")
z99 = z_for_fill(0.99, Q, sigL)
print(f"z for 99% fill={z99:.3f} implied CSL={N.cdf(z99):.4f} SS={z99*sigL:.1f} s={muL+z99*sigL:.1f}")

# (R,S)
print("== (R,S) ==")
def rs_metrics(R):
    n = R + L
    mu, sig = d * n, sd * math.sqrt(n)
    ss = z * sig
    S = mu + ss
    avg = d * R / 2 + ss
    c = (days_yr / R) * K + h * avg
    f = 1 - sig * loss(z) / (d * R)
    return n, mu, sig, ss, S, avg, c, f
for R in [5, 10, 20, 25, 30]:
    n, mu, sig, ss, S, avg, c, f = rs_metrics(R)
    print(f"R={R:2d} n={n:2d} mu={mu:7.1f} sig={sig:6.2f} SS={ss:6.1f} S={S:7.1f} avgInv={avg:6.1f} cost={c:7.1f} fill={f:.4%}")
best = min(range(1, 80), key=lambda R: rs_metrics(R)[6])
print("best integer R:", best, "cost:", round(rs_metrics(best)[6], 1))
```

**Output**

```plaintext
== (s,Q) ==
Q=1000.0 muL=360.0 sigL=36.0 z=1.645 SS=59.2 s=419.2
fill rate=99.9248% avg inventory=559.2 annual cost=2118.4
z for 99% fill=0.272 implied CSL=0.6070 SS=9.8 s=369.8
== (R,S) ==
R= 5 n=14 mu=  560.0 sig= 44.90 SS=  73.9 S=  633.9 avgInv= 173.9 cost= 5347.7 fill=99.5310%
R=10 n=19 mu=  760.0 sig= 52.31 SS=  86.0 S=  846.0 avgInv= 286.0 cost= 3072.1 fill=99.7268%
R=20 n=29 mu= 1160.0 sig= 64.62 SS= 106.3 S= 1266.3 avgInv= 506.3 cost= 2262.6 fill=99.8312%
R=25 n=34 mu= 1360.0 sig= 69.97 SS= 115.1 S= 1475.1 avgInv= 615.1 cost= 2230.2 fill=99.8538%
R=30 n=39 mu= 1560.0 sig= 74.94 SS= 123.3 S= 1683.3 avgInv= 723.3 cost= 2279.9 fill=99.8695%
best integer R: 24 cost: 2228.4
```

The cost curve in $R$ is flat near its minimum (24 to 25 days here), so small adjustments to fit delivery schedules cost little, while very short review periods raise ordering cost sharply.

#### Hadley-Whitin Iteration

```python
import math
from statistics import NormalDist
N = NormalDist()
def loss(z): return N.pdf(z) - z * (1 - N.cdf(z))

def hadley_whitin(D, K, h, pi, muL, sigL, tol=1e-9):
    Q = math.sqrt(2 * D * K / h)                 # start from the EOQ
    for _ in range(100):
        p_stockout = min(h * Q / (pi * D), 0.999)
        z = N.inv_cdf(1 - p_stockout)
        n = sigL * loss(z)                       # expected shortage per cycle
        Qn = math.sqrt(2 * D * (K + pi * n) / h)
        if abs(Qn - Q) < tol:
            Q = Qn
            break
        Q = Qn
    return Q, muL + z * sigL, z, n, 1 - h * Q / (pi * D)

Q, s, z, n, csl = hadley_whitin(D=10000, K=100, h=2.0, pi=5.0, muL=360, sigL=36)
print(f"Q={Q:.1f} s={s:.1f} z={z:.3f} expected shortage/cycle={n:.3f} implied CSL={csl:.4f} fill={1-n/Q:.5f}")
```

**Output**

```plaintext
Q=1014.7 s=422.8 z=1.744 expected shortage/cycle=0.591 implied CSL=0.9594 fill=0.99942
```

#### Monte Carlo Simulation of Policies

Closed-form approximations ignore discrete-time effects, undershoot, and interactions between consecutive cycles, so simulation is the standard way to validate parameters. This simulation uses daily normal demand (mean 40, standard deviation 12), a 9-day lead time, full backorders, and receipts at the end of the day after demand.

```python
import numpy as np

def simulate(policy, par, d=40.0, sd=12.0, L=9, K=100.0, h=2.0, days_yr=250,
             days=500_000, warm=2_000, seed=7):
    rng = np.random.default_rng(seed)
    dem = np.maximum(rng.normal(d, sd, days), 0.0)
    arr = np.zeros(days + L + 2)                 # scheduled receipts by day
    NI = IP = par['s'] + par['Q'] if policy == 'sQ' else par['S']
    orders = arrivals = ok = 0
    sumdem = sumserved = sumoh = 0.0
    for t in range(days):
        onhand = NI if NI > 0 else 0.0           # stock available for today's demand
        dt = dem[t]
        served = min(dt, onhand)
        NI -= dt; IP -= dt                       # demand reduces net stock and position
        if arr[t] > 0:                           # receipt at end of day t
            if t >= warm:
                arrivals += 1
                ok += NI >= 0                    # no stockout before this receipt
            NI += arr[t]
        q = 0.0
        if policy == 'sQ' and IP <= par['s']:
            q = par['Q']
        elif policy == 'RS' and t % par['R'] == 0:
            q = par['S'] - IP
        elif policy == 'RsS' and t % par['R'] == 0 and IP <= par['s']:
            q = par['S'] - IP
        if q > 0:
            arr[t + L] += q; IP += q
            if t >= warm: orders += 1
        if t >= warm:
            sumdem += dt; sumserved += served; sumoh += max(NI, 0.0)
    yrs = (days - warm) / days_yr
    oh = sumoh / (days - warm)
    return dict(orders_yr=orders / yrs, avg_onhand=oh, fill=sumserved / sumdem,
                cycle_sl=ok / arrivals, cost=orders / yrs * K + h * oh)

configs = [
    ("(s,Q) s=419.2",       'sQ',  dict(s=419.2, Q=1000)),
    ("(s,Q) s=439.2",       'sQ',  dict(s=439.2, Q=1000)),
    ("(R=25,S) S=1475.1",   'RS',  dict(R=25, S=1475.1)),
    ("(R=5,s,S) s=633.9",   'RsS', dict(R=5, s=633.9, S=1633.9)),
    ("(R=5,s,S) s=600",     'RsS', dict(R=5, s=600.0, S=1600.0)),
]
for name, pol, par in configs:
    r = simulate(pol, par)
    print(f"{name:20s} orders/yr={r['orders_yr']:.2f} avgOnHand={r['avg_onhand']:.1f} "
          f"fill={r['fill']:.4%} cycleSL={r['cycle_sl']:.4f} cost={r['cost']:.1f}")
```

**Output**

```plaintext
(s,Q) s=419.2        orders/yr=10.00 avgOnHand=559.2 fill=99.6566% cycleSL=0.8357 cost=2118.8
(s,Q) s=439.2        orders/yr=10.00 avgOnHand=579.2 fill=99.8809% cycleSL=0.9304 cost=2158.8
(R=25,S) S=1475.1    orders/yr=10.00 avgOnHand=634.8 fill=99.8524% cycleSL=0.9493 cost=2269.6
(R=5,s,S) s=633.9    orders/yr=9.09 avgOnHand=743.4 fill=99.9899% cycleSL=0.9935 cost=2396.1
(R=5,s,S) s=600      orders/yr=9.09 avgOnHand=709.5 fill=99.9427% cycleSL=0.9711 cost=2328.3
```

Cost here is ordering cost plus holding cost on average on-hand stock (shortage cost is not charged, and service is reported separately). Simulation outputs vary with the random seed, run length, and time-step convention.

**Reading the results**

| Observation | Explanation |
| --- | --- |
| $(s,Q)$ with $s = 419.2$ achieves only 83.6% cycle service, not 95% | Daily demand steps cause an undershoot of about 20 units (roughly half a day's demand), so the effective trigger is below $s$. |
| Raising $s$ by about 20 lifts cycle service to 93.0% | The shift corrects most but not all of the undershoot, which is a random quantity. |
| $(R=25,S)$ matches its design target (cycle service 94.9%, fill rate 99.85%) | The order-up-to level restores position every review, so there is no undershoot problem for the position itself. |
| $(R=25,S)$ average on-hand (634.8) exceeds the analytic 615.1, and cost is about 7% above $(s,Q)$ | Discrete daily timing and receipt conventions shift average stock by roughly half a day of demand [Inference]; the safety-stock penalty of periodic review is the main driver. |
| $(R=5,s,S)$ places 9.09 orders per year versus 10 | Orders exceed $Q$ by the review undershoot (about $dR/2$), so each order is larger and less frequent. |
| $(R=5,s,S)$ with $s = 633.9$ is over-protected (cycle service 99.4%) | Setting $s$ to the $(R+L)$ fractile is conservative here. Lowering $s$ to 600 cuts cost by about 3% while keeping fill above 99.9%. |

### Parameter Estimation and Distributional Choices

- **Normal demand** is a reasonable default for fast movers with a coefficient of variation below roughly 0.3 or so. For higher variability or intermittent demand, normal approximations assign probability to negative demand and misstate tail risk.
- **Gamma or negative binomial** distributions are common for slower items, since they remain nonnegative and allow overdispersion relative to Poisson.
- **Poisson** is natural for unit-sized, low-volume demand and is the standard input to $(S-1,S)$ models.
- **Empirical or bootstrapped** lead-time demand distributions avoid parametric assumptions and can capture autocorrelation, seasonality, and promotions.
- **Intermittent demand** (many zero periods) is often forecast with methods such as Croston's, with the forecast error distribution then used for the safety-stock calculation.
- **Lead-time variability** adds the term $d^2\sigma_{LT}^2$ to the lead-time demand variance, and for long or unreliable lanes it can dominate the demand variability term.
- **Forecast-error-based safety stock** should use errors measured at the lag equal to the protection interval, because errors at shorter lags understate the uncertainty actually faced.

### Multiechelon Extensions

```mermaid
flowchart LR
    SUP["Supplier"] -->|"lead time Lw plus supplier delay"| WH["Warehouse: echelon position, review period Rw"]
    WH -->|"lead time L1 plus expected warehouse delay"| R1["Retailer 1: periodic or continuous policy"]
    WH -->|"lead time L2 plus expected warehouse delay"| R2["Retailer 2: periodic or continuous policy"]
    R1 -.->|"retailer orders become warehouse demand"| WH
    R2 -.->|"retailer orders become warehouse demand"| WH
    R1 --> D1["Customer demand 1"]
    R2 --> D2["Customer demand 2"]
```

#### Installation Stock versus Echelon Stock

- **Installation inventory position** counts only stock at and on order to a single node.
- **Echelon inventory position** for a node counts all stock at that node and everywhere downstream of it, including units in transit to downstream nodes, plus the node's own on-order quantity, minus downstream backorders. Echelon-based base-stock (order-up-to) levels are optimal for serial systems (Clark and Scarf, 1960) and provide an effective heuristic basis for more general network structures, where they are generally approximate.

#### Effective Lead Time and Upstream Delay

A downstream node's actual replenishment time is its transit time plus the *waiting time* caused when the upstream node is out of stock. By Little's Law, the expected delay equals expected backorders at the upstream node divided by the upstream demand rate:

$$L_i^{\text{eff}} = L_i + \frac{E[B_w]}{\lambda_w}$$

Here $E[B_w]$ is the expected number of backorders at the upstream warehouse and $\lambda_w$ is its total demand rate. This is the basis of Sherbrooke's METRIC approach for base-stock systems. Ignoring upstream delay understates the downstream lead time and thereby its safety stock.

#### Demand Amplification

Under order-up-to policies, the replenishment orders $q_t$ of a node have a larger variance than the demand $D_t$ it faces, because order quantities respond to forecast updates in addition to demand. For iid demand with a $p$-period moving-average forecast, one known lower bound is:

$$\frac{\mathrm{Var}(q)}{\mathrm{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

[Inference: the exact form depends on whether the lead time is counted with or without the review period]. The consequence is that upstream tiers face lumpier and more variable demand than the end customer demand, which raises their safety stock unless information is shared or smoothed order policies are used.

#### Coordinating Review Periods

- **Synchronized reviews** across tiers can reduce delays but concentrate workload and transport peaks.
- **Staggered reviews** across downstream nodes smooth upstream demand.
- **Power-of-two review intervals** (each node's review interval is a power of two times a base period) allow nested, synchronized schedules, and for one-warehouse multi-retailer problems such policies have been shown to come within a few percent of a cost lower bound (Roundy, 1985).

### Policy Selection Guide

| Situation | Suggested policy | Rationale |
| --- | --- | --- |
| High-value, steady-demand items | $(s,Q)$ or $(R,S)$ with short $R$ | Tight control keeps safety stock low |
| Slow-moving, expensive, unit-demand items | $(S-1,S)$ | Ordering cost is not the binding constraint, and each sale triggers a replacement |
| Many items from one supplier or shared trucks | $(R,S)$ or $(R,s,S)$ with a common $R$ | Orders consolidate on a schedule |
| Significant fixed cost and lumpy demand | $(s,S)$ or $(R,s,S)$ | Orders only when needed and orders up to a level |
| Low-value, high-volume items | Two-bin or Kanban $(s,Q)$ | Administrative cost dominates inventory cost |
| Limited shelf life | $(R,S)$ with $S$ capped by shelf life | Avoids stock that outlasts its usable life |
| Upstream tier facing lumpy retailer orders | Echelon base-stock with an effective-lead-time adjustment | Reflects the demand pattern and delay it actually experiences |

### Implementation Workflow

1. **Classify items** (for example, by value and volatility) and assign a policy family per class.
2. **Estimate** demand mean and error standard deviation over the protection interval, and lead-time mean and variability.
3. **Set service targets** (cycle service level, fill rate, or a shortage penalty) per class.
4. **Compute parameters**: $s$ or $S$, $Q$ or $R$, using the closed-form expressions as starting values.
5. **Adjust for constraints** such as minimum order quantities, case packs, truck capacities, and shelf life.
6. **Validate by simulation**, particularly for lumpy demand, long review periods, and multiechelon coupling.
7. **Monitor** fill rate, stockout events, inventory turns, days of supply, forecast bias, and actual lead times, and recompute parameters on a regular cadence.

### Common Pitfalls

- Triggering on on-hand stock instead of inventory position, which causes repeated ordering while an order is in transit.
- Using the review period or lead time inconsistently, so the protection interval is $L$ when it should be $R+L$.
- Using raw demand variability instead of forecast error variability measured at the protection-interval horizon.
- Treating cycle service level and fill rate as interchangeable, which can overstate or understate required safety stock substantially.
- Ignoring undershoot when demand is lumpy or observed in discrete steps, so the service level actually delivered falls short of target.
- Ignoring lead-time variability, particularly on long or unreliable lanes.
- Setting downstream safety stock using only transit time, without upstream stockout delay.
- Applying the normal distribution to intermittent or highly skewed demand.
- Rounding order quantities without checking the cost impact. The EOQ curve is flat, but extreme rounding or minimum order quantities are not free.

**Conclusion**

Reorder point and periodic review policies share one structure: cover demand over a protection interval, and size safety stock to the chosen service target. Continuous review $(s,Q)$ and $(s,S)$ policies minimize safety stock by reacting immediately, while periodic review $(R,S)$ and $(R,s,S)$ policies trade extra safety stock, about $\sqrt{(R+L)/L}$ times as much under independent demand, for predictable schedules and easier coordination. Closed-form approximations give strong starting values, but discrete demand, undershoot, and multiechelon interactions mean that final parameters should be validated by simulation. In tiered networks, the policies of different nodes interact through effective lead times and demand amplification, so each tier's parameters should be set with the behavior of its neighbors in mind. Numerical results shown here depend on the example inputs, random seeds, and modeling conventions, and behavior will vary with the demand process and system details.

**Related Topics**

- Safety stock placement and guaranteed-service models for multiechelon networks
- Clark-Scarf echelon base-stock decomposition for serial systems
- METRIC and multi-indenture models for repairable and spare-parts inventories
- Joint replenishment and coordinated ordering across items and suppliers
- Bullwhip effect measurement and mitigation through information sharing
- Intermittent demand forecasting and lumpy-demand policies
- Newsvendor and perishable inventory models
- Inventory allocation and risk pooling across tiers
- Vendor-managed inventory and consignment arrangements
- Simulation-optimization for inventory policy parameter tuning