## Economic Order Quantity and Lot Sizing


### Overview

A **tiered supply chain** is a network in which an anchor firm (typically an OEM or brand owner) buys from Tier 1 suppliers, who buy from Tier 2 suppliers, and so on down to raw-material producers. Every node that stores goods and replenishes them in batches makes a **lot-sizing decision**: how many units to order or produce at once, and when.

**Lot sizing** is the problem of choosing replenishment quantities and timing to minimize total relevant cost, which is usually the sum of fixed ordering or setup cost and inventory holding cost, subject to demand, capacity, and service constraints. The **Economic Order Quantity (EOQ)** is the foundational closed-form solution for the simplest case: constant, known demand and a fixed cost per order. EOQ and its extensions underpin reorder policies, supplier agreements, transport consolidation, and the cycle-stock component of multi-echelon inventory systems.

**Key Points**

- Lot size creates **cycle stock**, with average inventory of roughly half the lot size. Larger lots cut ordering cost per unit and raise holding cost.
- The EOQ cost curve is flat near the optimum, so practical rounding (pallets, truckloads, case packs) typically costs little.
- Lot-sizing decisions at one tier shape demand variability seen by the tier above it (the batching contribution to the bullwhip effect).
- Setup cost reduction is a more powerful lever than optimizing around a high setup cost.
- Real systems violate EOQ assumptions (variable demand, capacity, discounts, multiple items), which is why dynamic and constrained lot-sizing methods exist.

### Foundational Definitions

| Term | Symbol | Definition |
| --- | --- | --- |
| **Annual demand** | $D$ | Units demanded per year (constant in the basic model) |
| **Order / setup cost** | $S$ | Fixed cost per order or production run, independent of size |
| **Unit cost** | $c$ | Purchase or production cost per unit |
| **Holding cost rate** | $i$ | Annual holding cost as a fraction of unit value |
| **Holding cost per unit-year** | $h = i\,c$ | Cost of holding one unit for one year |
| **Order quantity (lot size)** | $Q$ | Units per replenishment |
| **Cycle time** | $T = Q/D$ | Time between replenishments, in years |
| **Lead time** | $L$ | Time between placing and receiving an order |
| **Reorder point** | $r$ | Inventory position that triggers an order |
| **Production rate** | $P$ | Units per year produced during a production run ($P > D$) |
| **Setup time** | $s$ | Non-productive changeover time per run |
| **Cycle stock** | $Q/2$ | Average inventory caused by batching |
| **Lot-for-lot (L4L)** |  | Policy of ordering exactly the net requirement each period |

### Cycle Stock and the Inventory Sawtooth

With constant demand and instantaneous replenishment, on-hand inventory follows a **sawtooth**: it jumps to $Q$ on receipt, declines linearly at rate $D$, and reaches zero just as the next order arrives.

```mermaid
flowchart LR
    A["Order placed at reorder point r"] --> B["Lead time L elapses"]
    B --> C["Receipt: inventory rises by Q"]
    C --> D["Demand depletes stock at rate D"]
    D --> E["Inventory reaches reorder point r"]
    E --> A
```

The sawtooth in picture form, with the cycle time $T = Q/D$ marked:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="Arial, Helvetica, sans-serif">
<rect width="700" height="330" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1f2937">EOQ Inventory Sawtooth Pattern (svg_diagram)</text>
<line x1="70" y1="50" x2="70" y2="270" stroke="#374151" stroke-width="2" />
<line x1="70" y1="270" x2="650" y2="270" stroke="#374151" stroke-width="2" />
<text x="30" y="160" font-size="12" fill="#1f2937" transform="rotate(-90 30,160)" text-anchor="middle">On-hand inventory</text>
<text x="360" y="305" text-anchor="middle" font-size="12" fill="#1f2937">Time</text>
<polyline points="100,270 100,70 260,270 260,70 420,270 420,70 580,270" fill="none" stroke="#0369a1" stroke-width="2.5" />
<line x1="70" y1="70" x2="620" y2="70" stroke="#b45309" stroke-width="1" stroke-dasharray="5 4" />
<text x="76" y="62" font-size="12" fill="#b45309">Q (maximum inventory)</text>
<line x1="70" y1="170" x2="620" y2="170" stroke="#15803d" stroke-width="1" stroke-dasharray="5 4" />
<text x="76" y="162" font-size="12" fill="#15803d">Q/2 (average inventory)</text>
<line x1="100" y1="285" x2="260" y2="285" stroke="#6d28d9" stroke-width="1.5" />
<line x1="100" y1="280" x2="100" y2="290" stroke="#6d28d9" stroke-width="1.5" />
<line x1="260" y1="280" x2="260" y2="290" stroke="#6d28d9" stroke-width="1.5" />
<text x="180" y="299" text-anchor="middle" font-size="12" fill="#6d28d9">Cycle T = Q/D</text>
<text x="180" y="130" text-anchor="middle" font-size="11" fill="#1f2937">slope = -D</text>
</svg>

**Key Points**

- Average on-hand inventory is $Q/2$, so annual holding cost is $hQ/2$.
- Number of orders per year is $D/Q$, so annual ordering cost is $SD/Q$.
- With a positive lead time, orders are placed when inventory position falls to $r = DL$ (in matching time units), so the receipt arrives exactly as stock hits zero.

### The Basic EOQ Model

#### Assumptions

1. Demand is constant, deterministic, and continuous at rate $D$.
2. Replenishment lead time is constant (or zero).
3. Ordering cost $S$ is fixed per order; holding cost $h$ is linear in inventory.
4. The entire lot arrives at once.
5. No stockouts are allowed.
6. There are no quantity discounts, and a single item is considered.
7. Parameters are stationary over the planning horizon.

#### Derivation

Annual total cost is purchase cost plus ordering cost plus holding cost:

$$TC(Q) = cD + \frac{D}{Q}S + \frac{Q}{2}h$$

The function is convex in $Q$. Setting the derivative to zero:

$$\frac{dTC}{dQ} = -\frac{DS}{Q^{2}} + \frac{h}{2} = 0$$



$$Q^{*} = \sqrt{\frac{2DS}{h}}$$

Substituting back gives the minimum cost:

$$TC(Q^{*}) = cD + \sqrt{2DSh}$$

At the optimum, annual ordering cost equals annual holding cost, each equal to $\sqrt{2DSh}/2$.

#### Derived Quantities

| Quantity | Formula |
| --- | --- |
| Orders per year | $N^{*} = D/Q^{*} = \sqrt{Dh/(2S)}$ |
| Cycle time | $T^{*} = Q^{*}/D = \sqrt{2S/(Dh)}$ |
| Average inventory | $Q^{*}/2$ |
| Reorder point (units, constant lead time $L$ in years) | $r = D\,L$ (use $r = D\,(L \bmod T^{*})$ if $L > T^{*}$, applied to inventory position) |

#### Sensitivity to Parameters

Because $Q^{*} \propto \sqrt{S/h}$ and $\sqrt{D}$:

- Quadrupling $S$ doubles $Q^{*}$.
- Quadrupling $h$ halves $Q^{*}$.
- Quadrupling $D$ doubles $Q^{*}$, which means lot size grows more slowly than demand and inventory turns improve with volume.

#### Robustness to Order-Quantity Error

The ratio of variable cost (ordering plus holding) at an arbitrary $Q$ to the optimal variable cost is:

$$\frac{TC_{\text{var}}(Q)}{TC_{\text{var}}(Q^{*})} = \frac{1}{2}\left(\frac{Q}{Q^{*}} + \frac{Q^{*}}{Q}\right)$$

| $Q / Q^{*}$ | Cost above optimum (variable cost) |
| --- | --- |
| 0.50 | 25.0% |
| 0.70 | 6.4% |
| 0.80 | 2.5% |
| 0.90 | 0.6% |
| 1.00 | 0.0% |
| 1.10 | 0.5% |
| 1.25 | 2.5% |
| 1.50 | 8.3% |
| 2.00 | 25.0% |

Order quantities within about ±20% of $Q^{*}$ cost less than 3% extra in variable cost. This flatness justifies rounding to practical units and tolerating moderate parameter estimation error, especially for $S$ and $h$, which are usually hard to measure.

#### Power-of-Two Policies

Restricting reorder intervals to $T = T_{\text{base}} \cdot 2^{k}$ (with integer $k$) limits worst-case cost to about 6% above the unconstrained optimum for the single-item case, and about 2% when the base period can be chosen freely (Roundy's classical results for joint replenishment). These policies simplify scheduling and synchronize replenishment across items and tiers.

### Worked Calculation of Basic EOQ

**Example**: $D = 24{,}000$ units/year, $S = 120$ USD per order, $c = 25$ USD per unit, $i = 0.24$, so $h = 6$ USD per unit-year.

$$Q^{*} = \sqrt{\frac{2 \times 24{,}000 \times 120}{6}} = \sqrt{960{,}000} \approx 980 \text{ units}$$

- Orders per year: $24{,}000 / 980 \approx 24.5$.
- Cycle time: $980/24{,}000 \approx 0.0408$ years, about 14.9 days.
- Annual ordering cost: $24.5 \times 120 \approx 2{,}939$ USD.
- Annual holding cost: $490 \times 6 = 2{,}940$ USD.
- Variable cost: about 5,879 USD; purchase cost: 600,000 USD.

The two variable cost components are equal, as the model predicts.

### Extensions of EOQ

#### 1. Economic Production Quantity (EPQ)

When a lot is produced gradually at rate $P > D$, inventory builds during the run at net rate $P - D$ and the maximum inventory is $Q(1 - D/P)$:

$$TC(Q) = \frac{D}{Q}S + \frac{Q}{2}\left(1 - \frac{D}{P}\right)h$$



$$Q^{*}_{\text{EPQ}} = \sqrt{\frac{2DS}{h\,(1 - D/P)}}$$

$Q^{*}_{\text{EPQ}}$ exceeds the EOQ because average inventory per unit of lot size is smaller. As $P \to \infty$, EPQ reduces to EOQ. This model fits Tier 1 and Tier 2 manufacturing runs where a line makes one product at a time.

#### 2. Planned Backorders

If shortages are backordered at cost $b$ per unit-year (assume customers wait):

$$Q^{*} = \sqrt{\frac{2DS}{h}}\sqrt{\frac{h+b}{b}}, \qquad B^{*} = Q^{*}\,\frac{h}{h+b}$$

where $B^{*}$ is the maximum backorder level. As $b \to \infty$, the formula reduces to basic EOQ. This model applies only if backordering is acceptable, which is rare in just-in-time tier relationships.

#### 3. Quantity Discounts

**All-units discount**: the price per unit applies to the entire order once the quantity reaches a break point.

Procedure:

1. For each price level $k$, compute $Q_k = \sqrt{2DS/(i\,c_k)}$.
2. If $Q_k$ lies below its price level's minimum quantity, raise it to that minimum. If it exceeds the maximum quantity of its range, discard that level.
3. Compute $TC_k = c_k D + (D/Q_k)S + (Q_k/2)\,i\,c_k$ for each feasible candidate.
4. Choose the quantity with the lowest total cost.

**Incremental discount**: each price applies only to units within its band. The total cost function has a different form and requires evaluating the cost at each band.

**Truckload and container breaks**: freight rates behave like a step discount, so $Q$ is often set at a full-load multiple. The cost of the extra stock must be weighed against freight savings.

#### 4. EOQ with Lead Time Uncertainty (the $(Q, r)$ Policy)

The EOQ determines $Q$. The reorder point adds safety stock for variability:

$$r = \mu_L + z\,\sigma_L$$

where $\mu_L$ is mean lead-time demand, $\sigma_L$ is its standard deviation, and $z$ is the standard normal quantile for the target cycle service level. Total cost adds expected shortage cost, and $Q$ and $r$ are jointly optimized. A common approximation sets $Q$ to the EOQ and chooses $r$ from the service target, which usually costs little extra.

#### 5. Finite Replenishment Window and Order Multiples

Suppliers often require order multiples (case packs, pallet layers). A practical approach evaluates $TC(Q)$ at the two multiples adjacent to $Q^{*}$ and chooses the cheaper. Because $TC$ is convex, only these two candidates need checking.

#### 6. Holding Cost Varying with Order Size and Perishability

If items perish or become obsolete with time $\tau$, an effective holding rate increases with cycle time, and the optimal lot size falls below the EOQ. Common practice is to cap cycle time at a fraction of shelf life or product life cycle.

#### 7. Joint Replenishment

When several items share a major setup cost $S_0$ (a shared truck, shared supplier order) plus item-specific minor costs $s_i$, ordering items together saves the major cost. A common heuristic orders item $i$ every $k_i$ base cycles of length $T$:

$$T^{*} = \sqrt{\frac{2\,(S_0 + \sum_i s_i/k_i)}{\sum_i h_i D_i k_i}}$$

with integers $k_i$ chosen by an iterative procedure. This is the classical **joint replenishment problem (JRP)**.

#### 8. Total Cost Including Transport and Pipeline Inventory

Order quantity also affects freight cost and in-transit inventory. Adding freight per order $F_o$ to $S$ and including the per-unit holding cost of pipeline stock in $h$ gives the total landed-cost version of EOQ. [Inference] Whether to include pipeline holding in the lot-size formula depends on whether ownership transfers at origin or destination under the applicable trade terms.

### Lot Sizing Under Time-Varying Demand

EOQ assumes stationary demand. In manufacturing environments where demand arrives as discrete, time-varying **net requirements** (for instance from a material requirements planning explosion), dynamic lot-sizing techniques apply.

#### The Dynamic Lot-Sizing Problem

Given net requirements $d_t$ for periods $t = 1, \dots, T$, setup cost $S$ per order, and holding cost $h$ per unit per period, choose order quantities $q_t \ge 0$ to minimize:

$$\sum_{t=1}^{T}\left(S\,\delta_t + h\,I_t\right) \quad \text{subject to} \quad I_t = I_{t-1} + q_t - d_t,\ \ I_t \ge 0,\ \ q_t \le M\delta_t,\ \ \delta_t \in \{0,1\}$$

where $\delta_t$ indicates whether an order is placed in period $t$ and $M$ is a large constant. This is the **uncapacitated single-item lot-sizing problem**, solved exactly by the Wagner-Whitin dynamic programming algorithm.

#### Heuristics and Exact Methods

| Method | Rule | Optimal? | Notes |
| --- | --- | --- | --- |
| **Lot-for-lot (L4L)** | Order exactly each period's requirement | Only if $S = 0$ | Zero holding cost; maximum number of setups |
| **Fixed order quantity (FOQ)** | Use EOQ whenever an order is needed | No | Simple; ignores demand pattern |
| **Fixed order period (POQ)** | Order every $n$ periods covering requirements until next order | No | $n \approx T^{*}$ from EOQ |
| **Part-Period Balancing (PPB)** | Add periods until accumulated holding cost approaches setup cost | No | Common practical heuristic |
| **Least Unit Cost (LUC)** | Extend lot while cost per unit falls | No | Can be fooled by demand patterns |
| **Silver-Meal (SM)** | Extend lot while cost per period falls | No (often within a few percent) | Widely used; stops at first rise |
| **Wagner-Whitin (WW)** | Dynamic programming over all order-period combinations | **Yes** (uncapacitated, single item) | Exact; $O(T^{2})$ with simple implementation |

#### Wagner-Whitin Recursion

Let $f(t)$ be the minimum cost to satisfy requirements in periods $1, \dots, t$, with $f(0) = 0$. If the last order is placed in period $j$ and covers periods $j, \dots, t$:

$$f(t) = \min_{1 \le j \le t}\left\{f(j-1) + S + h\sum_{k=j}^{t} (k - j)\,d_k\right\}$$

The optimal plan is recovered by tracking which $j$ achieves the minimum at each $t$. A known property (the zero-inventory ordering property) says an optimal solution orders only when inventory is zero and orders cover whole future periods.

#### Silver-Meal Rule

For an order placed in period $j$ covering $m$ periods, let $K(m)$ be the average cost per period:

$$K(m) = \frac{S + h\sum_{k=1}^{m}(k-1)\,d_{j+k-1}}{m}$$

Increase $m$ while $K(m+1) < K(m)$. Stop at the first $m$ where $K(m+1) \ge K(m)$.

#### Rolling Horizon Considerations

Wagner-Whitin assumes a known finite horizon, and the choice of horizon affects early-period decisions. In rolling-horizon practice, plans are recomputed each period using a forecast window, and only the first order is implemented. [Inference] Decisions at the end of the window are sensitive to the horizon truncation, so planners often use a window longer than the longest likely cycle.

#### Capacitated Lot Sizing

When capacity limits $C_t$ apply, the **capacitated lot-sizing problem (CLSP)** is NP-hard in general. Common formulations and methods:

| Approach | Description |
| --- | --- |
| **CLSP (big-bucket)** | Multiple items can be produced per period subject to total capacity |
| **DLSP / PLSP (small-bucket)** | At most one (or limited) setup per period; sequence-aware |
| **Setup times and carryover** | Setups consume capacity; setup state may carry between periods |
| **Mixed-integer programming** | Exact for small instances; strengthened with $(\ell, S)$ inequalities |
| **Lagrangian and heuristic methods** | Relax capacity constraints and repair feasibility |
| **Lot-size-and-scheduling methods** | Integrate sequencing with sequence-dependent setups |

### Lot Sizing Across Tiers and Echelons

#### Nested and Synchronized Lot Sizes

In a serial multi-tier chain, each stage has its own setup cost and holding cost, and downstream lot sizes determine the demand pattern upstream. Two stages that use independent EOQs generate **lumpy** upstream demand with large intervals between orders and high variance. Coordinating lot sizes reduces total cost.

**Integer-ratio (nested) policy**: the upstream order interval is an integer multiple of the downstream interval, $T_{u} = k\,T_{d}$ with integer $k$. For a two-stage serial system with echelon holding costs, a power-of-two restriction gives a cost within about 6% of the best possible stationary policy (and 2% with a free base period). Roundy's work covers multi-stage systems with the 98%-effective results mentioned above.

#### Echelon Holding Cost in Lot Sizing

In multi-stage lot sizing, setup cost at each stage is compared to the **echelon holding cost**, which is the holding cost of the value added at that stage:

$$e_j = h_j - h_{j-1}$$

where $h_j$ is the local holding cost per unit at stage $j$ and $h_{j-1}$ is the holding cost at the upstream stage (with $h_0 = 0$). Using local instead of echelon holding cost for the upstream stage double counts the value inherited from further upstream.

**Example**: a two-stage serial chain with Tier 1 local $h_1 = 3$ and OEM local $h_2 = 10$ USD per unit-year gives echelon costs $e_1 = 3$ and $e_2 = 7$ USD per unit-year. Lot sizing for the OEM stage uses $e_2$ when evaluating stage-specific holding trade-offs under an echelon view.

#### Batching and the Bullwhip Effect

Order batching is one of the established causes of the **bullwhip effect** (order variance growing upstream). If a downstream tier orders in lots of size $Q$ every $T$ periods, the upstream tier sees demand that is zero for most periods and $Q$ in the order period. This increases the variance of upstream demand relative to end-customer demand.

**Example**: end-customer demand is 100 units/week. A retailer orders every 4 weeks in lots of 400. Upstream demand across 4 weeks is $(0, 0, 0, 400)$, with mean 100 and a standard deviation of about 173 units per week, compared with near zero variability from the smooth consumption stream alone. [Inference] Staggering order timing across multiple customers can reduce the combined variability seen upstream.

Remedies:

- Reduce setup and ordering cost (electronic ordering, standing orders) so smaller lots become economical.
- Stagger order days across customers.
- Use vendor-managed inventory or shared point-of-sale data.
- Use mixed-pallet and mixed-SKU consolidation.

#### Tier Interplay: Supplier Lot Policies and Buyer Lot Policies

| Perspective | Optimizes | Typical Lot Size | Consequence |
| --- | --- | --- | --- |
| **Buyer** | Ordering + holding cost at buyer | Small relative to supplier's preference | Frequent small orders |
| **Supplier** | Setup cost at supplier | Large | Infrequent large shipments |
| **Joint (system)** | Combined setup, ordering, holding | Intermediate | Lower total cost, requires side payments |

**Joint economic lot size (JELS)** for a single buyer and single supplier with demand $D$, buyer ordering cost $S_b$, supplier setup cost $S_s$, buyer holding cost $h_b$, supplier holding cost $h_s$, using the simple integrated model where the supplier produces in lots that are an integer number of shipments and holds the same average inventory pattern:

$$Q^{*}_{\text{joint}} = \sqrt{\frac{2D\,(S_b + S_s)}{h_b + h_s}}$$

[Inference] This is the simplest form, assuming each buyer order triggers one supplier setup and no stock overlap. Models with multiple shipments per production run, such as the Goyal and Banerjee-type integrated models, give lower total cost by allowing the supplier to ship in smaller batches from a larger production lot.

**Example**: $D = 10{,}000$, $S_b = 50$, $S_s = 450$, $h_b = 4$, $h_s = 2$.

- Buyer-optimal: $\sqrt{2 \times 10{,}000 \times 50 / 4} \approx 500$.
- Supplier-optimal: $\sqrt{2 \times 10{,}000 \times 450 / 2} \approx 2{,}121$.
- Joint: $\sqrt{2 \times 10{,}000 \times 500 / 6} \approx 1{,}291$.

Total variable cost at each $Q$ with combined $h = 6$ and $S = 500$:

| Lot size | Ordering (setup) | Holding | Total |
| --- | --- | --- | --- |
| 500 (buyer-optimal) | 10,000 | 1,500 | 11,500 |
| 1,291 (joint) | 3,873 | 3,873 | 7,746 |
| 2,121 (supplier-optimal) | 2,357 | 6,364 | 8,721 |

The joint solution is the cheapest for the system, but the buyer ends up bearing higher holding cost than at its own optimum. A **side payment**, quantity discount, or cost-sharing agreement is needed to make the buyer willing to order more.

#### Coordination Mechanisms for Lot Sizes

| Mechanism | How It Works |
| --- | --- |
| **Quantity discount schedule** | Supplier offers a lower price for larger lots, designed to induce the joint optimal quantity |
| **Cost-sharing contract** | Parties share setup or holding cost to align incentives |
| **Vendor-managed inventory (VMI)** | Supplier decides replenishment timing and quantity within agreed bounds |
| **Consignment** | Supplier retains ownership, shifting holding cost to the supplier |
| **Setup-reduction co-investment** | Parties fund setup cost reductions that benefit both |
| **Fixed delivery schedule / milk runs** | Frequent scheduled small deliveries with shared transport |

### Setup Cost Reduction and Lot Size Reduction

The EOQ formula shows $Q^{*} \propto \sqrt{S}$ and $TC_{\text{var}}^{*} \propto \sqrt{S}$. Reducing setup cost by a factor of 4 halves the optimal lot size and halves the variable cost. Lean practice uses this: **single-minute exchange of dies (SMED)** methods convert internal setup tasks to external tasks, reducing changeover time and cost.

**Example**: a stamping press has $S = 800$ USD and $h = 5$ USD per unit-year with $D = 40{,}000$.

$$Q^{*} = \sqrt{\frac{2 \times 40{,}000 \times 800}{5}} = \sqrt{12{,}800{,}000} \approx 3{,}578$$

Variable cost is $\sqrt{2 \times 40{,}000 \times 800 \times 5} = \sqrt{320{,}000{,}000} \approx 17{,}889$ USD. After SMED reduces $S$ to 200 USD:

$$Q^{*} = \sqrt{\frac{2 \times 40{,}000 \times 200}{5}} = \sqrt{3{,}200{,}000} \approx 1{,}789$$

Variable cost becomes about 8,944 USD, a 50% reduction, and cycle stock falls by half.

**Key Points**

- The cost of setup should include opportunity cost of lost capacity at a bottleneck, not just labor and materials.
- At a non-bottleneck, setup time is less expensive in capacity terms than at a bottleneck, but scrap, labor, and quality risk still count.
- Smaller lots also improve flow time via Little's Law, since work-in-process equals throughput times flow time.

### Worked Implementations

#### Example 1: EOQ, EPQ, and Cost Sensitivity

This script computes EOQ and EPQ, the cost breakdown, rounding to a case-pack multiple, and robustness to errors. All inputs are illustrative.

```python
import math

D, S, c, i = 24000, 120.0, 25.0, 0.24
h = i * c
P = 60000                      # annual production rate for EPQ

def tc_var(Q, S=S, h=h, D=D):
    return D / Q * S + Q / 2 * h

eoq = math.sqrt(2 * D * S / h)
epq = math.sqrt(2 * D * S / (h * (1 - D / P)))

print(f"h = {h:.2f} USD/unit-year")
print(f"EOQ = {eoq:.1f} units, orders/year = {D / eoq:.2f}, cycle = {365 * eoq / D:.1f} days")
print(f"Variable cost at EOQ = {tc_var(eoq):,.0f} USD")
print(f"EPQ = {epq:.1f} units (D/P = {D / P:.2f})")

pack = 100
lo = (eoq // pack) * pack
hi = lo + pack
best = min((lo, hi), key=tc_var)
print(f"Case-pack multiples: {lo:.0f} -> {tc_var(lo):,.1f}, {hi:.0f} -> {tc_var(hi):,.1f}; choose {best:.0f}")

for ratio in (0.5, 0.8, 1.2, 1.5, 2.0):
    q = ratio * eoq
    print(f"Q = {ratio:.1f} x EOQ: +{tc_var(q) / tc_var(eoq) - 1:.1%}")
```

**Output**



```
h = 6.00 USD/unit-year
EOQ = 979.8 units, orders/year = 24.49, cycle = 14.9 days
Variable cost at EOQ = 5,879 USD
EPQ = 1264.9 units (D/P = 0.40)
Case-pack multiples: 900 -> 5,889.0, 1000 -> 5,880.0; choose 1000
Q = 0.5 x EOQ: +25.0%
Q = 0.8 x EOQ: +2.5%
Q = 1.2 x EOQ: +1.7%
Q = 1.5 x EOQ: +8.3%
Q = 2.0 x EOQ: +25.0%
```

The EPQ is larger than the EOQ by the factor $1/\sqrt{1 - 0.4} \approx 1.29$. Rounding to the nearest case-pack multiple adds almost nothing to the cost.

#### Example 2: All-Units Quantity Discount

This script evaluates a three-level all-units discount schedule.

```python
import math

D, S, i = 10000, 100.0, 0.20
schedule = [(1, 499, 10.00), (500, 1999, 9.50), (2000, float("inf"), 9.00)]

def total_cost(Q, c):
    return c * D + D / Q * S + Q / 2 * i * c

best = None
for lo, hi, c in schedule:
    q = math.sqrt(2 * D * S / (i * c))
    if q < lo:
        q = lo
    if q > hi:
        print(f"price {c:.2f}: EOQ {q:.0f} above range, infeasible")
        continue
    tc = total_cost(q, c)
    print(f"price {c:.2f}: candidate Q = {q:.0f}, total cost = {tc:,.0f}")
    if best is None or tc < best[1]:
        best = (q, tc, c)

print(f"Best: Q = {best[0]:.0f} at price {best[2]:.2f}, total cost = {best[1]:,.0f} USD")
```

**Output**



```
price 10.00: EOQ 1000 above range, infeasible
price 9.50: candidate Q = 725, total cost = 97,589
price 9.00: candidate Q = 2000, total cost = 92,000
Best: Q = 2000 at price 9.00, total cost = 92,000 USD
```

The lowest price requires a break-point order of 2,000 units, and the price saving of 1.00 USD per unit on 10,000 units outweighs the extra holding and lower order frequency. The calculation assumes the discount does not alter demand and that stock does not obsolesce.

#### Example 3: Wagner-Whitin Versus Silver-Meal and Lot-for-Lot

This script compares three lot-sizing approaches on a time-varying requirements pattern.

```python
d = [30, 80, 0, 60, 90, 0, 40, 70]   # net requirements by period
S, h = 150.0, 2.0                    # setup per order, holding per unit-period
T = len(d)

def plan_cost(orders):
    cost, inv = 0.0, 0
    for t in range(T):
        q = orders.get(t, 0)
        if q > 0:
            cost += S
        inv = inv + q - d[t]
        cost += h * inv
    return cost

# Wagner-Whitin
f = [0.0] * (T + 1)
choice = [0] * (T + 1)
for t in range(1, T + 1):
    best = float("inf")
    for j in range(1, t + 1):
        hold = sum((k - j) * d[k - 1] for k in range(j, t + 1))
        val = f[j - 1] + S + h * hold
        if val < best:
            best, choice[t] = val, j
    f[t] = best
ww_orders, t = {}, T
while t > 0:
    j = choice[t]
    ww_orders[j - 1] = sum(d[j - 1:t])
    t = j - 1

# Silver-Meal
sm_orders, t = {}, 0
while t < T:
    m, prev = 1, float("inf")
    while t + m <= T:
        cost = (S + h * sum(k * d[t + k] for k in range(m))) / m
        if cost > prev:
            m -= 1
            break
        prev = cost
        m += 1
    m = min(m, T - t)
    sm_orders[t] = sum(d[t:t + m])
    t += m

l4l_orders = {t: d[t] for t in range(T) if d[t] > 0}

for name, orders in [("Lot-for-lot", l4l_orders), ("Silver-Meal", sm_orders), ("Wagner-Whitin", ww_orders)]:
    plan = {k + 1: v for k, v in sorted(orders.items())}
    print(f"{name:<14} cost = {plan_cost(orders):>7,.1f}  orders (period: qty) = {plan}")
```

**Output**



```
Lot-for-lot    cost =   900.0  orders (period: qty) = {1: 30, 2: 80, 4: 60, 5: 90, 7: 40, 8: 70}
Silver-Meal    cost =   750.0  orders (period: qty) = {1: 110, 4: 150, 7: 110}
Wagner-Whitin  cost =   750.0  orders (period: qty) = {1: 110, 4: 150, 7: 110}
```

Lot-for-lot pays six setups, while consolidated lots cut cost by about 17%. Silver-Meal matches the optimum on this instance, though heuristics are not guaranteed to do so on all inputs. [Inference] Heuristic gaps typically fall within a few percent on common test data, but they can be larger on strongly lumpy demand.

### Metrics and KPIs

| Metric | Formula or Definition | Purpose |
| --- | --- | --- |
| **Cycle stock** | $Q/2$ on average | Inventory attributable to batching |
| **Order frequency** | $D/Q$ per year | Workload and transaction cost |
| **Setup cost share** | Annual setup cost ÷ total variable cost | Identifies setup reduction opportunities |
| **Lot size vs. EOQ ratio** | $Q_{\text{actual}} / Q^{*}$ | Detects chronic over- or under-ordering |
| **Inventory turns** | COGS ÷ average inventory | Capital efficiency |
| **Setup time and changeover ratio** | Changeover time ÷ available time | Capacity impact |
| **Order variance amplification** | $\operatorname{Var}(\text{orders}) / \operatorname{Var}(\text{demand})$ | Detects batching-induced bullwhip |
| **Truck/container fill rate** | Cube or weight utilization per shipment | Transport efficiency of lot sizes |
| **Time between orders** | Average and variance of order interval | Predictability for upstream tiers |

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| **Using allocated overhead as $S$ or $h$** | Distorted lot sizes | Use marginal, avoidable costs |
| **Applying EOQ to highly variable demand** | Stockouts or excess | Use $(Q, r)$ or dynamic lot sizing |
| **Ignoring capacity and setup time** | Infeasible schedules | Use capacitated models; value bottleneck time |
| **Treating lot size as a fixed constant** | Missed improvement in $S$ | Pursue setup reduction (SMED, e-ordering) |
| **Optimizing locally across tiers** | Higher system cost, lumpy upstream demand | Coordinate lot sizes, use JELS and contracts |
| **Using local instead of echelon holding cost** | Over-stocking upstream | Apply echelon holding costs |
| **Neglecting discount and freight breaks** | Missed savings | Evaluate break-point candidates |
| **Rounding naively** | Small avoidable cost increase | Evaluate adjacent feasible multiples |
| **Static parameters** | Stale lot sizes | Review $S$, $h$, $D$ periodically, especially when interest rates or freight rates shift |

### Best Practices

1. **Estimate $S$ and $h$ from marginal costs**, including freight, handling, and capacity opportunity cost at bottlenecks.
2. **Start with EOQ or EPQ as a baseline**, then adjust for order multiples, discounts, and capacity.
3. **Use dynamic methods** (Silver-Meal, Wagner-Whitin, or MIP) when requirements are time-varying.
4. **Segment items**: apply EOQ to stable, high-volume items, and simpler rules (min/max, periodic review) to low-value items.
5. **Reduce setup cost before optimizing around it**, using SMED, electronic ordering, and standing agreements.
6. **Coordinate across tiers** with joint lot sizing, power-of-two schedules, and contracts that compensate the party bearing extra cost.
7. **Stagger order timing across customers** and share demand data to limit batching-induced variance upstream.
8. **Consolidate shipments** across items and suppliers (joint replenishment) to reach full-load economics.
9. **Round to practical units** by evaluating the two adjacent feasible quantities.
10. **Monitor lot size against EOQ** and revisit parameters on a regular cycle or when conditions change.

**Conclusion**

Economic Order Quantity and lot sizing govern the cycle-stock component of inventory at every tier of a supply chain. The basic EOQ balances fixed ordering cost against holding cost and yields a flat, forgiving cost curve, which allows practical rounding and tolerates parameter error. Extensions handle finite production rates, backorders, discounts, uncertain lead times, and joint replenishment, while dynamic methods such as Silver-Meal and Wagner-Whitin address time-varying requirements. Across tiers, lot sizes shape the demand pattern seen upstream, so coordinated policies, echelon holding costs, and setup-cost reduction typically deliver more system value than isolated optimization at any single node.

**Related Topics**

- Safety Stock and Reorder Point Policies
- Joint Replenishment and Multi-Item Lot Sizing
- Capacitated Lot Sizing and Production Scheduling
- Setup Reduction and SMED
- Bullwhip Effect and Order Batching
- Quantity Discount Contracts and Supply Chain Coordination
- Vendor-Managed Inventory and Consignment
- Material Requirements Planning and Net Requirements Calculation
- Multi-Echelon Inventory Optimization
- Freight Consolidation and Milk-Run Design