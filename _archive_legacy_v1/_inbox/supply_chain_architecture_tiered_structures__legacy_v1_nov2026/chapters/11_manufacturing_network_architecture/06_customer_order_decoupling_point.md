## Customer Order Decoupling Point


### Overview

The **Customer Order Decoupling Point (CODP)** is the stage in a value chain (design, procurement, fabrication, assembly, distribution) where a specific customer order first affects the production and logistics flow. It is also called the **order penetration point (OPP)** or the **push-pull boundary**.

- **Upstream of the CODP**, activities are driven by forecasts, plans and stock-replenishment rules. They are speculative, so they carry forecast risk.
- **Downstream of the CODP**, activities are driven by confirmed customer orders. They are demand-pulled, so they carry lead-time and capacity-responsiveness risk.

Four canonical delivery strategies correspond to four CODP positions:

- **Make to Stock (MTS):** finished goods are built to forecast and sold from inventory.
- **Assemble to Order (ATO):** modules are built to forecast, and final assembly starts on order.
- **Make to Order (MTO):** fabrication starts on order, with materials possibly stocked.
- **Engineer to Order (ETO):** design itself starts on order.

The CODP is the single most influential strategic parameter in manufacturing network design. It determines where inventory sits, which supplier tiers work from forecasts versus orders, how many plants and stocking nodes exist, which planning logic applies on each side of the boundary, and how much working capital and obsolescence risk the network carries.

**Key Points**

- The CODP is a **position in the flow**, not necessarily a building. It may lie inside a plant, at a supplier, at a distribution center or at a postponement hub.
- Moving the CODP **downstream** (toward the customer) shortens delivery lead time but increases forecast exposure, inventory value and obsolescence risk.
- Moving the CODP **upstream** (toward raw materials and design) improves customization and lowers speculative inventory but lengthens the customer's wait.
- The usual objective is to place the CODP at the **most upstream point that still meets the customer's tolerable lead time** and the required depth of customization, at acceptable cost.
- A network rarely has one CODP. Different product families, SKU segments, regions and supply tiers typically have different ones.

### Terminology and Related Concepts

The term is commonly attributed to Hoekstra and Romme (1992). Later strategic treatments include Olhager (2003, strategic positioning of the order penetration point) and Wikner and Rudberg (2005, an engineering and production view of the CODP). [Unverified: citation details are recalled from memory and should be checked before formal citation.]

| Concept | Meaning | Relation to the CODP |
| --- | --- | --- |
| Order penetration point (OPP) | How far a customer order penetrates into the production flow | Synonym |
| Push-pull boundary | Where forecast-driven (push) flow becomes order-driven (pull) flow | Synonym, common in supply chain strategy |
| Inventory decoupling point | Any stock point that decouples adjacent stages (for example, between two plants) | A general buffer. The CODP is the special buffer where customer orders first take over |
| Information decoupling point | The point beyond which real demand information is not passed upstream, so upstream tiers plan from forecasts | Can coincide with the CODP or lie upstream of it |
| Product differentiation point | The stage where products become distinct (colour, configuration, language, packaging) | In postponement strategies, the CODP is often placed at or just upstream of it |
| Buffer position in Demand Driven MRP (DDMRP) | Strategically chosen buffer locations in a bill of materials | Related, but DDMRP uses "decoupling point" for buffer placement in general, not specifically the customer-order boundary |
| Customer order entry point | Where the order is received and recorded | Not the same. An order may be entered on day 0 but penetrate production only at final assembly |

**Common misconceptions**

- **Upstream pull is not order-driven.** A kanban or min-max replenishment loop upstream of the CODP is stock-driven. It reacts to consumption of stock, not to a specific customer order.
- **The CODP is not always one physical location.** It may be a stock of semi-finished modules, a supplier-held buffer or a regional postponement center.
- **The CODP is not static.** It can move over the product life cycle, by season, or after a redesign.

### Core Concept

Every order-fulfillment chain can be split into a forecast-driven part and an order-driven part. At the boundary, a **decoupling stock** (or an equivalent buffer of capacity or time) absorbs the mismatch between forecast-based supply and actual demand.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 340" width="860" height="340" font-family="Arial, Helvetica, sans-serif">
<rect width="860" height="340" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Customer Order Decoupling Point: Push-Pull Boundary (svg_diagram)</text>
<rect x="30" y="44" width="450" height="170" fill="#e3effb" stroke="#9bbbe0" />
<rect x="480" y="44" width="350" height="170" fill="#fdeedb" stroke="#e0b98a" />
<text x="255" y="66" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Forecast-driven (push) zone</text>
<text x="655" y="66" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Order-driven (pull) zone</text>
<rect x="45" y="92" width="100" height="60" rx="4" fill="#bcd9f5" stroke="#555555" />
<text x="95" y="127" text-anchor="middle" font-size="12" fill="#222222">Procure</text>
<rect x="165" y="92" width="100" height="60" rx="4" fill="#bcd9f5" stroke="#555555" />
<text x="215" y="127" text-anchor="middle" font-size="12" fill="#222222">Fabricate</text>
<rect x="285" y="92" width="100" height="60" rx="4" fill="#bcd9f5" stroke="#555555" />
<text x="335" y="120" text-anchor="middle" font-size="12" fill="#222222">Module</text>
<text x="335" y="136" text-anchor="middle" font-size="12" fill="#222222">assembly</text>
<polygon points="430,98 410,146 450,146" fill="#ffffff" stroke="#c0392b" stroke-width="2" />
<text x="430" y="166" text-anchor="middle" font-size="11" fill="#222222">Stock</text>
<text x="430" y="180" text-anchor="middle" font-size="11" fill="#222222">(decoupling)</text>
<rect x="520" y="92" width="100" height="60" rx="4" fill="#f9d3a3" stroke="#555555" />
<text x="570" y="120" text-anchor="middle" font-size="12" fill="#222222">Final assembly</text>
<text x="570" y="136" text-anchor="middle" font-size="12" fill="#222222">and configure</text>
<rect x="640" y="92" width="100" height="60" rx="4" fill="#f9d3a3" stroke="#555555" />
<text x="690" y="127" text-anchor="middle" font-size="12" fill="#222222">Distribute</text>
<rect x="760" y="92" width="65" height="60" rx="4" fill="#ffffff" stroke="#555555" />
<text x="792" y="127" text-anchor="middle" font-size="11" fill="#222222">Customer</text>
<line x1="145" y1="122" x2="165" y2="122" stroke="#444444" stroke-width="2" marker-end="url(#arrDark)" />
<line x1="265" y1="122" x2="285" y2="122" stroke="#444444" stroke-width="2" marker-end="url(#arrDark)" />
<line x1="385" y1="122" x2="410" y2="122" stroke="#444444" stroke-width="2" marker-end="url(#arrDark)" />
<line x1="450" y1="122" x2="520" y2="122" stroke="#444444" stroke-width="2" marker-end="url(#arrDark)" />
<line x1="620" y1="122" x2="640" y2="122" stroke="#444444" stroke-width="2" marker-end="url(#arrDark)" />
<line x1="740" y1="122" x2="760" y2="122" stroke="#444444" stroke-width="2" marker-end="url(#arrDark)" />
<line x1="480" y1="44" x2="480" y2="276" stroke="#c0392b" stroke-width="3" stroke-dasharray="6,3" />

<text x="255" y="200" text-anchor="middle" font-size="12" font-style="italic" fill="`#444444`">Forecast information drives every upstream stage</text>

<line x1="820" y1="196" x2="484" y2="196" stroke="`#1f5fa8`" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#arrBlue)" />

<text x="652" y="188" text-anchor="middle" font-size="12" fill="`#1f5fa8`">Customer order information (penetrates to the CODP)</text>

<line x1="45" y1="240" x2="480" y2="240" stroke="#222222" stroke-width="1.5" />
<line x1="45" y1="232" x2="45" y2="248" stroke="#222222" stroke-width="1.5" />
<line x1="480" y1="232" x2="480" y2="248" stroke="#222222" stroke-width="1.5" />
<text x="262" y="264" text-anchor="middle" font-size="12" fill="#222222">Forecast horizon H = cumulative upstream lead time</text>
<line x1="480" y1="240" x2="825" y2="240" stroke="#222222" stroke-width="1.5" />
<line x1="825" y1="232" x2="825" y2="248" stroke="#222222" stroke-width="1.5" />
<text x="652" y="264" text-anchor="middle" font-size="12" fill="#222222">Delivery lead time D</text>

<text x="430" y="297" text-anchor="middle" font-size="12" fill="`#222222`">Total production lead time P = H + D</text>

<text x="480" y="323" text-anchor="middle" font-size="12" font-weight="bold" fill="`#c0392b`">CODP: first stage driven by a customer order</text>

</svg>

In the diagram, the CODP lies between module assembly and final assembly, which is an ATO configuration. Moving the red line left corresponds to MTO or ETO. Moving it right corresponds to MTS.

#### What Changes at the Boundary

| Aspect | Upstream of the CODP | Downstream of the CODP |
| --- | --- | --- |
| Demand signal | Forecast, replenishment rules, plan | Actual customer orders |
| Planning logic | Master production scheduling, MRP, supplier forecasts, replenishment planning | Order-based scheduling, final assembly schedule, available-to-promise or capable-to-promise logic |
| Scheduling objective | Efficiency: large batches, level loading, low unit cost | Responsiveness: short lead time, flexible sequencing, due-date adherence |
| Primary risk | Forecast error, excess or obsolete stock, stock-outs | Capacity overload, late delivery, backlog growth |
| Inventory | Stocked, with safety stock sized for forecast error over horizon $H$ | Work-in-process only, sized for order flow |
| Supplier relationship | Blanket orders, forecast sharing, vendor-managed or consigned stock | Call-offs, just-in-time or just-in-sequence delivery, capacity reservation |
| Typical performance measures | Forecast accuracy and bias, cost per unit, utilization | Order lead time, on-time-in-full, schedule adherence |

### CODP Positions and Delivery Strategies

Let a value chain have stages indexed in flow order. If the stock (or buffer) is held at the output of stage $k$, stages $1$ to $k$ are forecast-driven and stages $k+1$ to $n$ are order-driven.

| CODP location | Strategy | What is held in stock | Where customer-specific input enters | Customer wait |
| --- | --- | --- | --- | --- |
| Design | Engineer to Order (ETO) | Nothing product-specific; design libraries and capabilities | Concept and detailed design | Longest (engineering plus everything downstream) |
| Procurement | Buy or Purchase to Order | Nothing (supplier capacity and agreements) | Material purchase | Very long |
| Fabrication | Make to Order (MTO) | Raw materials and common purchased parts | Fabrication or machining | Long |
| Final assembly | Assemble to Order (ATO) or Configure to Order | Components and modules | Final assembly and configuration | Short |
| Central finished goods | MTS from a central warehouse | Finished goods, centralized | None (predefined variants) | Very short (transit time) |
| Regional or retail stock | MTS from a forward location | Finished goods, forward-deployed | None (predefined variants) | Near zero |

#### Two Decoupling Dimensions: Engineering and Production

For products with design content, the CODP has two dimensions. [Inference: the presentation below simplifies the engineering and production CODP framework attributed to Wikner and Rudberg.]

| Engineering dimension (how much design is order-specific) | Production dimension (how far production is order-specific) |
| --- | --- |
| Design to order: new design per order | Purchase to order |
| Adapt (modify) to order: standard design is modified | Make or fabricate to order |
| Configure to order: options chosen from a pre-engineered set | Assemble to order |
| Standard design: no design per order | Ship from stock |

A product may sit at different positions in each dimension. For example, a pump family may use a standard design (no engineering per order) with fabrication on order for special materials (production CODP at fabrication). A shipbuilder may have a design CODP at "adapt to order" using a modular hull library, with fully order-driven production.

### Determinants of CODP Position

#### Lead-Time Logic: The P/D Ratio

Let the total cumulative lead time from first purchase or design activity to delivery be $P$ (production lead time). Let the customer's tolerable delivery lead time be $D^*$ (demand lead time). The ratio $P/D^*$ gives a first screening:

$$P = \sum_{s=1}^{n} L_s = H_k + D_k$$

where $L_s$ is the lead time of stage $s$, $H_k = \sum_{s \le k} L_s$ is the forecast horizon (cumulative lead time upstream of and including the stock point at stage $k$), and $D_k = \sum_{s > k} L_s$ is the delivery lead time when stock is held at stage $k$.

A feasibility condition for the CODP is:

$$D_k \le D^* \quad \Longleftrightarrow \quad H_k \ge P - D^*$$

So the stock must sit far enough downstream that the forecast-driven stages cover at least $P - D^*$ days of lead time.

| $P/D^*$ | Implication | Typical CODP |
| --- | --- | --- |
| At most 1 | The customer will wait the full production lead time | Fully order-driven (MTO, ETO, purchase to order) |
| Moderately above 1 | Part of the lead time must be pre-built | Stock materials or components (MTO) or modules (ATO) |
| Far above 1 | Almost all of the lead time must be pre-built | Stock finished goods (MTS) |

[Inference: no universal thresholds separate "moderately" from "far above"; they depend on industry, the cost of stock and the value-added profile.]

#### Factor Table

| Factor | Pushes CODP downstream (toward stock) | Pushes CODP upstream (toward order) |
| --- | --- | --- |
| Customer tolerance time | Short | Long |
| Customization depth | Low, standard variants | High, specification or design per order |
| Product variety | Low | High (combinatorial) |
| Demand volume per SKU | High | Low |
| Demand variability (coefficient of variation $CV = \sigma/\mu$) | Low | High |
| Forecast accuracy at SKU level | High | Low |
| Product life cycle | Long, stable | Short, volatile, or high obsolescence |
| Unit value and holding cost | Low-value, low-cost to hold | High-value, expensive to hold |
| Value-added profile | Value added late (stocking upstream is cheap) | Value added early (stock becomes expensive near the customer) |
| Setup and changeover cost | High (needs large batches) | Low (small batches are economical) |
| Capacity flexibility | Low | High |
| Supplier lead times | Short (stock exposure is brief) | Long (more stock exposure at every stage unless buffered upstream) |
| Component commonality | Low | High (common modules can be stocked cheaply, enabling ATO) |
| Perishability or regulatory shelf life | Low | High |

#### Product Structure and Bill of Materials Shape

The shape of the bill of materials (BOM) strongly influences where a cost-effective decoupling stock exists:

- **V-shaped products:** few raw materials expand into many finished variants (for example, refined or processed materials sold in many grades or packs). The CODP is naturally placed at the narrow part of the V (the common intermediate), with differentiation after it.
- **A-shaped products:** many components converge into few finished products (for example, large assemblies built from many parts). Stocking components can be costly in item count, and the CODP often sits at final assembly or earlier.
- **T-shaped products:** many parts or sub-assemblies converge into common platforms, then diverge into many variants at the end (for example, standard bases with many end-user options). The CODP sits at the "waist" of the product structure.

The number of distinct stocked items at each stage tends to form an **hourglass**: moderate for raw materials, large for components, small at standardized modules, then large again for finished-goods variants. The module level is often the cheapest place to hold stock for this reason, which is the economic basis of ATO.

### Quantitative Foundations

The models below are stylized. Behavior varies with demand distribution, correlation across items, policy and data quality.

#### Cumulative Lead Time and Customer-Visible Lead Time

With stage lead times $L_s$ and stock at stage $k$ (with $k=0$ meaning no stock):

$$D_k = \sum_{s=k+1}^{n} L_s, \qquad H_k = \sum_{s=1}^{k} L_s$$

#### Safety Stock at the CODP

Forecast error grows with the horizon over which production is committed. For weekly family demand with standard deviation $\sigma_f$, if the family demand variance is split evenly over $N$ independent stocked items, and production is committed $H$ weeks ahead, the total safety stock at the decoupling point is approximately:

$$SS \approx z \, \sigma_f \sqrt{N \cdot H}$$

where $z$ is the service factor for the target cycle service level (for example, $z = 1.645$ for 95 percent under normality).

This expresses two effects of CODP placement:

- **Horizon effect:** pushing the CODP downstream lengthens $H$, because more stages are committed on forecast.
- **Item-count effect:** the number of stocked items $N$ is usually lowest at standardized modules and highest at finished-goods variants. This is the risk-pooling benefit of stocking common items, and with perfectly correlated demand across items the benefit vanishes.

Annual holding cost of the decoupling stock is approximately:

$$C_{hold}(k) = h \cdot v_k \cdot SS_k$$

where $h$ is the annual holding-cost rate and $v_k$ is the accumulated value per unit at stage $k$.

#### CODP Selection as a Constrained Optimization

$$k^* = \arg\min_{k \in K} \; C(k), \qquad C(k) = h \, v_k \, SS_k + F_k$$



$$K = \{\, k : D_k \le D^*, \; k \le c - 1 \,\}$$

Here $F_k$ is the annual premium for running stages $k+1$ to $n$ in an order-driven way (smaller batches, flexible capacity, expediting), and $c$ is the first stage at which truly order-specific input must enter. If every variant is predefined and sold from stock, there is no such constraint and $c = n+1$. The second condition prevents stocking beyond the point where a customer-specific specification would be needed.

#### Value-Added Profile and Inventory Exposure

Let $v_k$ be the cumulative value per unit at the output of stage $k$ and $v_n$ the value of the finished product. The **push share of value** is:

$$\phi_k = \frac{v_k}{v_n}$$

Lower $\phi_k$ means less value is exposed to forecast risk. Because $v_k$ is typically lowest at raw materials and highest at finished goods, moving the CODP upstream reduces the value of stock at risk, but the delivery lead time $D_k$ increases.

#### Overage Cost and the Newsvendor Logic at the CODP

For a short-life item stocked at the CODP, the critical ratio is:

$$CR = \frac{C_u}{C_u + C_o}$$

where $C_u$ is the cost of one unit short (lost margin) and $C_o$ is the cost of one unit left over (stock value minus salvage or rework value).

**Example**

Sale price is $600 per unit and the unit cost accumulated at finished goods is $430, so $C_u = 170$ (lost margin). Finished goods that remain unsold can be recovered for only $150, so $C_o = 430 - 150 = 280$ and $CR = 170/450 = 0.378$. If the stock is held as modules (accumulated value $380) that can be reused in other variants and recovered for $300, then $C_o = 80$ and $CR = 170/250 = 0.68$.

Holding stock at a common module justifies a considerably higher stocking quantity (the 68th percentile of demand versus the 38th) because overage losses are smaller. This is a stylized illustration with assumed salvage values.

#### Guaranteed-Service Model View

In a multi-stage serial or tree network, each stage $j$ quotes an outbound service time $S_j$ to its customer and receives an inbound service time $SI_j$ from its supplier. Its net replenishment time and safety stock are:

$$\tau_j = SI_j + T_j - S_j$$



$$SS_j = z \, \sigma_j \sqrt{\tau_j}$$

where $T_j$ is the stage processing time and $\sigma_j$ is the per-period demand standard deviation at the stage. A stage with $S_j = SI_j + T_j$ has $\tau_j = 0$ and holds no safety stock (pass-through). Stages with shorter quoted service times hold stock. The CODP is where the network quotes the customer a service time much shorter than the cumulative upstream lead time, so safety stock concentrates there. This is a standard model for placing safety stock across echelons (commonly attributed to Graves and Willems) and assumes bounded demand and no stock-outs within the guaranteed service time.

#### Order Promising Downstream of the CODP

The due date quoted for an order depends on materials and capacity availability beyond the CODP:

$$D_{promise} = \max(T_{materials}, T_{capacity}) + L_{process} + L_{ship}$$

where $T_{materials}$ is the time until needed stock is available (available-to-promise logic on the decoupling stock) and $T_{capacity}$ is the time until capacity is free (capable-to-promise logic on the order-driven stages).

### Worked Example: Selecting the CODP by Cost and Lead Time

A configurable industrial product family has these stage lead times and accumulated values (customer-specific engineering is excluded; the design is standard).

| Stage | Lead time $L_s$ (days) | Cumulative lead time $H$ (days) | Accumulated value $v$ ($/unit) |
| --- | --- | --- | --- |
| Procure raw material | 20 | 20 | 100 |
| Fabricate components | 8 | 28 | 220 |
| Assemble modules | 5 | 33 | 380 |
| Final assembly and configure | 3 | 36 | 430 |
| Distribute (to regional stock) | 4 | 40 | 445 |

Cumulative lead time is $P = 40$ days. The customer tolerates $D^* = 10$ days, so $P/D^* = 4$ and the stock must sit where $H_k \ge P - D^* = 30$ days. Demand parameters are weekly family demand $\sigma_f = 200$ units, 95 percent cycle service ($z = 1.645$) and an annual holding rate $h = 0.25$.

The stocked item counts reflect the hourglass: 25 raw materials, 150 components, 40 modules, 480 predefined finished variants centrally, and 1,920 variants if stocked across 4 regional locations.

```python
import math

Z = 1.645            # service factor (95 percent cycle service)
SIGMA_F = 200        # weekly std dev of family demand (units)
HOLD = 0.25          # annual holding cost rate
TOLERANCE = 10       # customer tolerance time D* (days)
TOTAL_P = 40         # cumulative lead time P (days)

# (stock position, forecast horizon H in days, stocked items N, value per unit in dollars)
POSITIONS = [
    ("Order-driven from procurement", 0, 0, 0),
    ("Stock raw material", 20, 25, 100),
    ("Stock components", 28, 150, 220),
    ("Stock modules", 33, 40, 380),
    ("Stock finished goods (central)", 36, 480, 430),
    ("Stock finished goods (regional)", 40, 1920, 445),
]


def evaluate(name, horizon, n_items, value):
    delivery = TOTAL_P - horizon
    safety_units = Z * SIGMA_F * math.sqrt(n_items * horizon / 7)
    annual_cost = HOLD * value * safety_units
    return name, delivery, safety_units, annual_cost


rows = [evaluate(*p) for p in POSITIONS]
for name, d, ss, cost in rows:
    status = "feasible" if d <= TOLERANCE else "infeasible"
    print(f"{name} | D={d} d | SS={ss:,.0f} | cost=${cost/1000:,.1f}K | {status}")

best = min((r for r in rows if r[1] <= TOLERANCE), key=lambda r: r[3])
print(f"Selected: {best[0]} (D={best[1]} d, ${best[3]/1000:,.1f}K per year)")
```

**Output**

```plaintext
Order-driven from procurement | D=40 d | SS=0 | cost=$0.0K | infeasible
Stock raw material | D=20 d | SS=2,781 | cost=$69.5K | infeasible
Stock components | D=12 d | SS=8,059 | cost=$443.2K | infeasible
Stock modules | D=7 d | SS=4,518 | cost=$429.2K | feasible
Stock finished goods (central) | D=4 d | SS=16,346 | cost=$1,757.2K | feasible
Stock finished goods (regional) | D=0 d | SS=34,461 | cost=$3,833.8K | feasible
Selected: Stock modules (D=7 d, $429.2K per year)
```

**Interpretation**

- Stocking raw materials or components fails the 10-day tolerance ($D = 20$ and $D = 12$ days).
- Modules are the most upstream feasible position and also the cheapest feasible one. Despite higher accumulated value than components, they have far fewer stocked items (40 versus 150), which is the risk-pooling effect of commonality.
- Tightening the tolerance multiplies cost sharply. Going from 7 days (modules) to 4 days (central finished goods) multiplies holding cost by about 4, and going to 0 days (regional finished goods) multiplies it by about 9.

**Sensitivity to Customer Tolerance**

| Tolerance $D^*$ (days) | Selected CODP | Annual safety-stock holding cost |
| --- | --- | --- |
| 40 or more | Order-driven from procurement | $0.0K |
| 20 to 39 | Stock raw material | $69.5K |
| 7 to 19 | Stock modules | $429.2K |
| 4 to 6 | Stock finished goods (central) | $1,757.2K |
| 0 to 3 | Stock finished goods (regional) | $3,833.8K |

At tolerances of 12 to 19 days, component stock is also feasible but costs more than module stock, so the model still selects modules.

**Model limitations:** the example omits cycle stock, obsolescence, the flexibility premium $F_k$ for order-driven stages, capacity constraints and demand correlation. It assumes independent, identical item demands and a normal approximation. The ranking is therefore indicative, and results will differ with real data.

### Planning and Control Around the CODP

#### Two Planning Domains

| Domain | Typical mechanisms |
| --- | --- |
| Upstream (forecast-driven) | Sales and operations planning, family-level forecasting, master production schedule for modules or stocked items, material requirements planning, supplier forecast sharing, replenishment rules such as $(s, Q)$ or periodic order-up-to $(R, S)$ |
| Downstream (order-driven) | Final assembly schedule, finite-capacity scheduling, order release control, kanban or constant-WIP rules on the order-driven segment, available-to-promise (ATP) and capable-to-promise (CTP) order promising, backlog management |

#### The CODP in the Master Schedule

When the CODP lies at an intermediate level (ATO), planners commonly use a **two-level master schedule** with a **planning BOM**. The family forecast is exploded into modules and options using **option percentages**, and customer orders drive the **final assembly schedule (FAS)**.

Available-to-promise on stocked items is commonly computed as:

$$ATP = \text{On-hand} + \text{Scheduled receipts} - \text{Committed customer orders}$$

Planners often **overplan options** (option percentages summing above 100 percent) to protect service against mix error. The overplan level is a policy that should be tuned to mix volatility.

In ERP systems, the CODP is typically implemented through order types or planning strategies that decide whether a sales order consumes forecast and stock or triggers a production order linked (pegged) to it. Names and configuration vary by vendor.

#### Buffer Management at the CODP

The decoupling stock is monitored against target ranges:

- **Green zone:** normal stock, no action.
- **Yellow zone:** replenish.
- **Red zone:** expedite, since the risk of failing the delivery promise is rising.

DDMRP formalizes similar buffer zones, but its decoupling points are buffers in the BOM more generally.

#### Downstream Scheduling Discipline

Downstream of the CODP, a few rules prevent congestion:

- Release orders only when capacity and materials are available.
- Cap work-in-process on the order-driven segment.
- Quote lead times that reflect queues. Waiting time grows non-linearly as utilization approaches 100 percent.

### Network Architecture Implications

#### Tiered Supply Structure and the CODP

Refresher: a tiered supply structure organizes suppliers by distance from the final assembler. Tier 1 supplies modules and subsystems directly, Tier 2 supplies components to Tier 1, and Tier 3 supplies raw materials and basic inputs.

The CODP determines **which tiers receive customer-order information and which work from forecasts**:

- Tiers upstream of the CODP typically operate on forecasts, blanket orders, vendor-managed inventory or consignment stock.
- Tiers downstream of the CODP receive order-driven signals such as call-offs, just-in-time or just-in-sequence releases, and are expected to deliver within short windows.
- A single supplier can straddle the boundary: for example, a module supplier that builds standard modules to forecast (push) and delivers configured variants in sequence on order (pull).

```mermaid
flowchart LR
    subgraph PUSH["Forecast-driven (push) zone"]
        T3["Tier 3: raw materials"] --> T2["Tier 2: components"]
        T2 --> T1["Tier 1: modules"]
    end
    T1 --> STK[("Decoupling stock at the CODP")]
    subgraph PULL["Order-driven (pull) zone"]
        FA["Final assembly and configuration"] --> DL["Outbound logistics"]
    end
    STK --> FA
    DL --> C["Customer"]
    C -. "order information" .-> FA
    FA -. "replenishment signal" .-> STK
    FC["Aggregate forecast"] -. "forecast information" .-> T1
    FC -.-> T2
    FC -.-> T3
```

The diagram shows an ATO network: forecasts and replenishment signals drive the push zone, and customer orders drive the pull zone.

#### Network Design by CODP Position

| Design dimension | CODP at finished goods (MTS) | CODP at modules (ATO) | CODP at materials or components (MTO) | CODP at design (ETO) |
| --- | --- | --- | --- | --- |
| Plant footprint | Few, large, scale-focused plants | Module plants plus assembly sites near markets | Flexible regional plants or cells | Engineering centers plus fabrication yards or partner shops |
| Inventory location | Multi-echelon finished goods (central and regional distribution centers) | Module buffers at or near final assembly | Raw material and common-part buffers at the plant | Minimal; long-lead items per project |
| Tier-1 role | Component supply to forecast; vendor-managed stock common | Module supply; just-in-time or just-in-sequence into assembly | Responsive material supply; capacity reservation | Design partner; co-engineering |
| Tier-2 and Tier-3 integration | Long-term contracts, forecast sharing | Commodity and shared-component pooling | Framework and spot agreements | Specialist, qualified sources; early involvement |
| Logistics | Bulk outbound to distribution centers, then last mile | Inbound module consolidation; fast final mile | Order-specific shipments | Project logistics, heavy lift, site delivery |
| Planning systems | Advanced planning, distribution requirements planning | Planning BOM, ATP, final assembly scheduling | Order promising (CTP), finite-capacity scheduling | Product lifecycle management, project controls |
| Capacity strategy | Level, efficient | Flexible final assembly, level module production | Slack capacity for order peaks | Skilled engineering and fabrication capacity by project |
| Dominant risk | Obsolescence, stock-outs | Module shortages, option-mix error | Lead-time variability, capacity overload | Cost and schedule overrun, design change |

#### Where the CODP Sits in the Ownership Structure

The CODP may be:

- **Inside the OEM:** the OEM holds the decoupling stock at its own plant or distribution center.
- **At a supplier:** a Tier-1 supplier holds module stock (supplier-owned, consigned or in a supplier hub next to the plant).
- **At a distributor or logistics provider:** postponement or late-configuration is performed at a regional center.

When each firm in the chain chooses its CODP independently, the result is often misaligned. For example, an OEM that works strictly to order while its suppliers work to forecast pushes volatility upstream, and demand-signal distortion (the bullwhip effect) amplifies across tiers. Aligning information sharing and contracts with the CODP position reduces this.

#### Multiple CODPs in One Network

A multi-product, multi-region network typically contains several CODPs at once:

- **By product family:** fast-moving standard items run MTS while special variants run MTO.
- **By region:** forward stock in high-density markets, ATO or MTO for distant or low-volume markets.
- **By customer segment:** premium customers served from stock, standard customers served order-driven.
- **By tier:** each supplier has its own CODP relative to its customers.

### Repositioning the CODP

#### Levers

| Lever | Effect on CODP | Mechanism |
| --- | --- | --- |
| Modular design and component commonality | Enables moving the CODP upstream | Few common modules replace many unique stocked items |
| Process resequencing (differentiate last) | Enables moving the CODP upstream | Customer-specific steps (colour, labeling, firmware, packaging) happen after the common process |
| Postponement (form, time, place) | Moves the CODP downstream-neutral | Delays differentiation or shipment commitment until demand is known, so stock stays generic |
| Lead-time reduction (internal and supplier) | Moves the CODP upstream | Smaller $D_k$ at the same stock point, or the same $D^*$ with stock held further upstream |
| Flexible capacity and quick changeover | Moves the CODP upstream | Order-driven stages can handle small batches at acceptable cost |
| Demand sensing and information sharing | Reduces the cost of a downstream CODP | Shorter effective forecast horizon and lower forecast error |
| Supplier agreements (capacity reservation, vendor-managed stock) | Moves the CODP upstream | Suppliers hold buffers or guarantee short replenishment |
| Customer-expectation management (lead-time quoting, delivery windows) | Moves the CODP upstream | Raises the tolerance time $D^*$ |

#### Repositioning Process

```mermaid
flowchart TD
    S["Segment portfolio by volume, variability, and customization"] --> A["Estimate customer tolerance time D* and cumulative lead time P"]
    A --> B{"Is P at most D*?"}
    B -- "Yes" --> C1["Run order-driven from the most upstream stage (MTO, purchase to order, or ETO)"]
    B -- "No" --> E["List candidate stock points with delivery lead time Dk at most D*"]
    E --> F["Rule out points downstream of where customer-specific input enters"]
    F --> G["Compute holding, flexibility, and obsolescence cost per candidate"]
    G --> H["Select the lowest-cost feasible point"]
    H --> I{"Can product or process be redesigned?"}
    I -- "Yes" --> J["Apply modularity, postponement, or lead-time reduction and recompute"]
    J --> E
    I -- "No" --> K["Implement the CODP and align planning, suppliers, and KPIs"]
```

#### Costs and Risks of Moving

- **Moving upstream:** requires investment in design (modularity), capacity flexibility and supplier agreements. It also raises per-unit cost in order-driven stages and exposes the company to lead-time variability.
- **Moving downstream:** requires working capital and warehousing, raises obsolescence and markdown risk, and reduces customization.

[Inference] The net benefit of any shift depends on the cost of added modularity, the degree of variety and the correlation of demand across variants, so each shift should be evaluated per product family rather than network-wide.

### Hybrid, Segmented and Dynamic CODPs

#### Portfolio Segmentation

Large portfolios are usually segmented rather than assigned one CODP:

| Segment | Volume | Demand variability ($CV$) | Typical CODP |
| --- | --- | --- | --- |
| Runners | High | Low | Finished goods (MTS) with level scheduling |
| Volatile bestsellers | High | High | Finished goods with buffer, or modules (ATO) via postponement |
| Slow stable items | Low | Low | Consolidated stock (MTS) or materials stocked and built on order (MTO) |
| Tail and specials | Low | High | Materials or design (MTO or ETO) |

[Inference] Thresholds separating "low" from "high" variability (for example, $CV$ around 0.5) vary by industry and should be calibrated against the company's own demand history and service targets.

#### Dual and Layered Structures

- A **stock-and-build-to-order mix** within one family: stock the top variants, build the tail on order.
- **MTS base load with MTO peaks:** forecast-driven plants run steadily while flexible capacity absorbs spikes.
- **ATO platforms under ETO products:** pre-engineered modules and design libraries reduce per-project engineering (sometimes called modular ETO).

#### Dynamic Positioning

| Trigger | Typical CODP shift |
| --- | --- |
| Product introduction (uncertain demand) | Upstream (order-driven or limited builds) to limit obsolescence risk |
| Growth and maturity (stable demand) | Downstream (stock finished goods) for scale economies and service |
| Decline or end of life | Back upstream to avoid residual stock |
| Seasonal peaks | Temporary downstream build-ahead of stock |
| Supply disruptions | Upstream or deeper stock of critical modules to protect continuity [Inference: effect depends on supply structure] |

#### Leagile Interpretation

The CODP is often described as the interface between a **lean** upstream (stable, level-loaded, efficiency-oriented, forecast-driven) and an **agile** downstream (responsive, flexible, order-driven). Naylor, Naim and Berry (1999) and Mason-Jones, Naylor and Towill (2000) are commonly cited for this "leagile" framing [Unverified: citation details recalled from memory]. In practice, the CODP location decides how much of the chain follows each logic.

### Metrics and Diagnostics

| Category | Metric | Use |
| --- | --- | --- |
| Lead time | $P$, $H$, $D$, $P/D^*$ | Check feasibility and spot stages worth compressing |
| Positioning | Push share of value $\phi_k = v_k/v_n$ | Quantify value exposed to forecast risk |
| Positioning | Share of orders served from stock | Track how much demand actually benefits from the decoupling stock |
| Forecast | Weighted MAPE and bias at horizon $H$ and at the stocked-item level | Judge if the upstream plan is accurate enough |
| Inventory | Days of supply and inventory turns at the CODP | Track working-capital exposure |
| Inventory | Obsolescence and write-off rate | Detect stock held at too low-level a position |
| Service | Fill rate, on-time-in-full, order lead time attainment | Check promises against delivery |
| Downstream flow | Order backlog, schedule adherence, queue time | Detect congestion in the order-driven segment |
| Complexity | Variants offered versus variants stocked, component commonality index | Evaluate how well the product structure supports the CODP |
| Supplier | Schedule adherence and flexibility by tier | Check alignment of supplier behavior with the CODP |

### Common Pitfalls

- **Ignoring the lead-time constraint:** choosing the cheapest position without checking $D_k \le D^*$.
- **Single CODP for the whole portfolio:** stocking tail items inflates inventory, while running fast movers order-driven inflates cost and lead time.
- **Wrong forecasting level:** forecasting variants rather than families or modules produces avoidable error. Forecast where the stock is held, at an aggregation level that supports accuracy.
- **Treating upstream kanban as order-driven:** consumption-based replenishment is stock-driven, so forecast risk remains.
- **Underestimating downstream capacity needs:** moving the CODP upstream without adding flexibility or slack creates queues and late deliveries.
- **Supplier misalignment:** pushing forecast-based schedules to suppliers while running order-driven internally transfers volatility upstream.
- **Uncontrolled variety:** growth in options erodes commonality and shrinks the risk-pooling benefit that justified the module-level CODP.
- **Static thinking:** failing to revisit the CODP as demand, product life cycle and supply conditions change.

**Conclusion**

The Customer Order Decoupling Point is the boundary where forecast-driven flow becomes order-driven flow. It links customer lead-time requirements, product structure, demand variability, cost structure and supplier relationships into one design decision. A sound positioning rule is to place the CODP at the most upstream stage that meets the customer's tolerance time and customization needs at acceptable total cost, then align plants, inventory nodes, supplier tiers, planning systems and metrics with that position. Because tolerance times, product mix, demand patterns and supply conditions change, the CODP should be revisited and, where economic, repositioned through modular design, postponement, lead-time reduction and flexible capacity.

**Related Topics**

- Postponement and delayed differentiation strategies
- Product modularity and component commonality
- Make to Stock, Assemble to Order, Make to Order and Engineer to Order
- Safety stock placement and multi-echelon inventory optimization
- Guaranteed-service models for inventory placement
- Sales and Operations Planning and master production scheduling
- Available-to-Promise and Capable-to-Promise order promising
- Demand Driven MRP and strategic buffer positioning
- Leagile supply chain design
- Bullwhip effect and demand signal sharing across tiers
- Vendor-managed inventory, consignment and supplier hubs
- Plant focus, flexibility and manufacturing footprint design