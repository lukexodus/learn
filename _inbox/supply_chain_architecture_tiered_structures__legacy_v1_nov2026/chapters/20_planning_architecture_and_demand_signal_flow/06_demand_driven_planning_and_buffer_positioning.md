## Demand Driven Planning and Buffer Positioning


### Definition and Purpose

**Demand Driven Planning** is a planning approach that replaces forecast-driven, time-phased requirement calculations with **strategically positioned inventory buffers** that decouple supply from demand. Its best-known formalization is **Demand Driven Material Requirements Planning (DDMRP)**, developed by Carol Ptak and Chad Smith and maintained by the Demand Driven Institute. **Buffer positioning** is the decision of where in a Bill of Materials (BOM) or distribution network inventory should be held so that lead time is compressed and variability is absorbed.

The approach responds to a specific problem. **Materials Requirements Planning (MRP)** is a deterministic gross-to-net calculation. It explodes planned order releases through the BOM and offsets them by lead time, so any change in a parent order propagates to every component. In a tiered supply structure this chain of dependent calculations transmits and amplifies variability. Each tier receives the previous tier's planned releases as demand and reshapes them through lot sizing, netting, and offsetting.

Demand Driven Planning addresses this by:

1. Choosing a small number of **decoupling points** where inventory is held.
2. Sizing each buffer from average usage, decoupled lead time, and variability.
3. Generating replenishment from the buffer's **net flow position** (a position-based signal) instead of from a time-phased explosion of forecast.
4. Prioritizing execution by **buffer status**, meaning how much of the buffer remains.

**Key Points**

- A buffer's size scales with decoupled lead time, so compressing lead time shrinks inventory.
- The BOM explosion stops at each decoupling point. Demand variability on one side is not converted into a time-phased requirement on the other.
- Replenishment is triggered by net flow position, which accounts for on-hand stock, open supply, and qualified demand together.
- Buffer parameters are policy heuristics set by profile and adjusted dynamically. They are not derived from a statistical service-level model [Inference].

### Why Conventional Planning Struggles in Tiered Structures

| Mechanism | Effect on the signal |
| --- | --- |
| Forecast dependence | Forecast error at the customer edge is converted into precise-looking component requirements |
| Lot sizing and order multiples | Smooth consumption becomes lumpy releases |
| Lead-time offsetting | Releases from several parents land in the same upstream period |
| Netting against stock | Inventory absorbs demand at some levels and not others, producing inconsistent timing |
| Planner overrides and safety stock | Add independent, uncoordinated distortions per tier |

The **bullwhip effect** is the growth of order variability as signals move upstream. It is commonly measured as:

$$BWE = \frac{Var(O)}{Var(D)}$$

where $O$ is the order stream placed on the upstream tier and $D$ is the demand stream received from the downstream tier. A value above 1 indicates amplification. Demand Driven Planning aims to lower this ratio by making each tier's replenishment depend on its own buffer position and consumption rate, not on a precise copy of the downstream tier's plan.

### Position in the Planning Architecture

Demand Driven Planning is usually described as a layered operating model:

| Layer | Question answered | Typical output |
| --- | --- | --- |
| Strategic (Demand Driven or adaptive Sales and Operations Planning) | Which positioning, capacity, and policy choices fit the demand range? | Approved buffer positions, demand ranges, scenario decisions |
| Tactical (DDMRP) | How much to replenish at each buffer, and when? | Supply order recommendations, buffer status |
| Execution | Which orders need attention today? | Priority lists, alerts, expedite actions |

```mermaid
flowchart TD
    STRAT["Strategic layer: positioning, profiles, demand ranges"] --> TACT["Tactical layer: net flow position and order recommendations"]
    TACT --> EXEC["Execution layer: buffer status priorities and alerts"]
    EXEC -->|"consumption, variability, lead-time actuals"| TACT
    TACT -->|"buffer performance, adjustment needs"| STRAT
    SALES["Sales orders and forecasts"] --> TACT
    SUPPLY["Supplier and plant lead-time data"] --> STRAT
```

### The Five Components of DDMRP

| Component | Purpose |
| --- | --- |
| 1. Strategic Inventory Positioning | Decide where decoupling points go |
| 2. Buffer Profiles and Levels | Classify items and size buffer zones |
| 3. Dynamic Adjustments | Modify buffers for demand and supply changes over time |
| 4. Demand Driven Planning | Generate supply orders from net flow position and qualified demand |
| 5. Highly Visible and Collaborative Execution | Manage open orders and alerts by buffer status |

The first three components design the model. The fourth and fifth operate it daily.

### Strategic Inventory Positioning

#### Decoupling and Lead Time

A **decoupling point** is a position at which inventory is held so that the demand-facing side and the supply-facing side no longer need to move in lockstep. It acts as a shock absorber. An upstream disruption is absorbed by the buffer before it reaches the customer, and a downstream spike is met from the buffer instead of triggering a synchronized scramble upstream.

Three lead-time concepts frame the decision:

| Term | Definition |
| --- | --- |
| **Cumulative Lead Time (CLT)** | The longest path of lead times down the BOM when nothing is stocked |
| **Decoupled Lead Time (DLT)** | The longest unprotected path, from an item down to the nearest buffered component on each branch |
| **Customer Tolerance Time (CTT)** | How long customers are willing to wait for delivery |

$$CLT(i) = L_i + \max_{c \in C(i)} CLT(c)$$



$$DLT(i) = L_i + \max_{c \in C(i)} \begin{cases} 0 & \text{if } c \text{ is buffered} \\ DLT(c) & \text{otherwise} \end{cases}$$

Here $L_i$ is the lead time of item $i$ and $C(i)$ is its set of components. Placing a buffer at a component removes that branch's contribution from its parent's DLT.

#### The Six Positioning Factors

| Factor | Question | Effect on positioning |
| --- | --- | --- |
| Customer tolerance time | How long will customers wait? | If $DLT \le CTT$, a stock buffer at the end item may be unnecessary. If not, buffer the end item or compress lead time. |
| Market potential lead time (MPLT) | How much extra lead time would a customer accept in exchange for a market advantage, such as a price premium? | A longer MPLT permits fewer or later buffers. |
| Sales order visibility horizon (SOVH) | How far ahead do confirmed orders appear? | A long horizon reduces reliance on stock and forecast. A short horizon increases it. |
| External variability (demand and supply) | How erratic are demand spikes, supplier reliability, and transit? | Place buffers where variability would otherwise propagate. |
| Inventory leverage and flexibility | Is this a point where one item serves many parents, or where product configuration diverges? | Divergence and commonality points give high leverage per unit of inventory. |
| Critical operation protection | Is there a constrained or scarce resource, or a quality-critical step? | Buffer ahead of constraints so they never starve. |

**Typical candidate positions**

- **End items or distribution nodes** when $CLT > CTT$.
- **Divergence points** in the BOM where a common intermediate feeds many variants (postponement positions).
- **Long-lead purchased items**, since their DLT would otherwise dominate the parent path.
- **Components from unreliable suppliers.**
- **Inputs to constrained resources.**
- **Interfaces between supplier tiers** where lead time or reliability varies widely.

```mermaid
flowchart TD
    A["Compute CTT, MPLT and SOVH for the product family"] --> B{"Is CLT of the end item within CTT?"}
    B -- Yes --> C["Plan end item without a stock buffer; apply lead-time-managed or non-buffered logic"]
    B -- No --> D["Candidate buffer at end item or distribution node"]
    D --> E["Review BOM for divergence, commonality and long-lead items"]
    E --> F["Assess demand and supply variability at each candidate"]
    F --> G["Check constraints and critical operations"]
    G --> H["Compute DLT for each candidate set"]
    H --> I{"Does DLT meet the target response time at acceptable inventory?"}
    I -- No --> E
    I -- Yes --> J["Approve decoupling points"]
```

#### Worked Example of Decoupled Lead Time

**Assumptions:** A finished good FG is built from a sub-assembly SA (one per FG) and a purchased part C3 (two per FG). SA is built from purchased parts C1 and C2. Lead times in days are FG = 2, SA = 3, C1 = 20, C2 = 5, C3 = 7. Customer tolerance time for FG is 5 days.

| Buffered set | Calculation | DLT of FG |
| --- | --- | --- |
| None (this is the CLT) | $2 + \max(3 + \max(20, 5),\; 7) = 2 + 23$ | 25 days |
| FG, C1, C3 | $2 + \max(3 + \max(0, 5),\; 0) = 2 + 8$ | 10 days |
| FG, SA, C1, C3 | $2 + \max(0, 0)$ | 2 days |

Buffering C1 and C3 compresses FG's path from 25 days to 10 days, a 60% reduction. Adding a buffer at SA reduces it to 2 days, which is within the 5-day tolerance if FG itself were not stocked. Each added buffer is a stocking commitment, so the choice balances compression against inventory carried and the variability at each point.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 430" width="640" height="430" role="img">
<title>Buffer Zone Structure and Net Flow Position (svg_diagram)</title>
<rect width="640" height="430" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222222">Buffer Zone Structure and Net Flow Position (svg_diagram)</text>
<g stroke="#333333" stroke-width="1.5">
<rect x="220" y="45" width="100" height="70" fill="#bbf7d0" />
<rect x="220" y="115" width="100" height="140" fill="#fef08a" />
<rect x="220" y="255" width="100" height="70" fill="#fca5a5" />
<rect x="220" y="325" width="100" height="35" fill="#f87171" />
</g>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">
<text x="270" y="84">Green 250</text>
<text x="270" y="190">Yellow 500</text>
<text x="270" y="294">Red base 250</text>
<text x="270" y="347">Red safety 125</text>
</g>
<g stroke="#555555" stroke-width="1" stroke-dasharray="4 3">
<line x1="320" y1="45" x2="390" y2="45" />
<line x1="320" y1="115" x2="390" y2="115" />
<line x1="320" y1="255" x2="390" y2="255" />
<line x1="320" y1="360" x2="390" y2="360" />
</g>
<g font-family="sans-serif" font-size="12" fill="#222222">
<text x="396" y="49">TOG = 1125</text>
<text x="396" y="119">TOY = 875</text>
<text x="396" y="259">TOR = 375</text>
<text x="396" y="364">0</text>
</g>
<g stroke="#1d4ed8" stroke-width="2">
<line x1="130" y1="242" x2="220" y2="242" />
</g>
<g stroke="#7c3aed" stroke-width="2">
<line x1="130" y1="276" x2="220" y2="276" />
</g>
<g font-family="sans-serif" font-size="12">
<text x="30" y="246" fill="#1d4ed8">NFP 420</text>
<text x="30" y="280" fill="#7c3aed">On hand 300</text>
</g>
<text x="320" y="400" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Example: ADU 50/day, DLT 10 days, LTF 50%, VF 50%, MOQ 200, order cycle 5 days</text>
<text x="320" y="418" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Orders are recommended when net flow position is at or below TOY</text>
</svg>

### Buffer Types and Profiles

#### Buffered and Non-Buffered Item Classes

| Class | Description | Typical use |
| --- | --- | --- |
| Replenished | Standard stock buffer replenished from net flow position | Most stocked items |
| Replenished-override | Replenished with manually fixed zone sizes | Items needing fixed policy values or for which ADU is unreliable |
| Min-max | Fixed minimum and maximum, replenished when stock falls to the minimum | Low-value, stable consumables |
| Lead-time-managed (non-stocked) | No stock held. A protective time window and alerts govern synchronization | Expensive or custom items with long visibility |
| Non-buffered | Planned conventionally from demand | Cheap, short-lead items, phantom or pass-through items |

#### Buffer Profiles

A **buffer profile** groups items with similar characteristics. It is defined by three attributes:

| Attribute | Values |
| --- | --- |
| Part type | Manufactured, intermediate, purchased, distributed |
| Lead time category | Short, medium, long (relative to the part type and organization) |
| Variability category | Low, medium, high |

Each profile fixes two factors:

| Factor | Short lead time | Medium | Long |
| --- | --- | --- | --- |
| Lead time factor (LTF) | 61 to 100% | 41 to 60% | 20 to 40% |

| Factor | Low variability | Medium | High |
| --- | --- | --- | --- |
| Variability factor (VF) | 0 to 40% | 41 to 60% | 61 to 100% |

These ranges follow commonly published Demand Driven Institute guidance. Organizations tune them to their data, and exact thresholds vary by source and version.

The inverse relationship for lead time reflects the intent that long-lead items carry proportionally less red base, because the yellow zone already covers a large lead-time quantity.

### Buffer Sizing

#### Average Daily Usage

**Average Daily Usage (ADU)** is the consumption rate used to size zones. It may be calculated from history, from forecast, or from a blend:

$$ADU_{past} = \frac{\sum_{t=1}^{H} U_t}{H} \qquad ADU_{forward} = \frac{\sum_{t=1}^{H} F_t}{H}$$



$$ADU_{blend} = w \cdot ADU_{past} + (1 - w) \cdot ADU_{forward}$$

Here $U_t$ is actual usage on day $t$, $F_t$ is forecast on day $t$, $H$ is the horizon in days, and $w$ is a blending weight. Horizon length matters. A short horizon reacts faster but is noisier, and a long horizon is stable but slow to reflect real shifts. Common practice sets $H$ relative to the item's DLT, although the best choice varies by demand pattern [Inference].

For a buffered component, ADU is derived from its parents' consumption, either from actual component usage or by projecting parent ADU through the BOM.

#### Zone Equations

The buffer has three zones, with the red zone split into a base and a safety portion:

$$Yellow = ADU \cdot DLT$$



$$RedBase = ADU \cdot DLT \cdot LTF$$



$$RedSafety = RedBase \cdot VF$$



$$Red = RedBase \cdot (1 + VF)$$



$$Green = \max\left(MOQ,\; ADU \cdot OC,\; ADU \cdot DLT \cdot LTF\right)$$

where $MOQ$ is the minimum order quantity and $OC$ is the desired order cycle in days. The three thresholds are:

$$TOR = Red \qquad TOY = Red + Yellow \qquad TOG = Red + Yellow + Green$$

| Zone | Role |
| --- | --- |
| Yellow | Covers expected demand during the decoupled lead time |
| Red base | Covers short-term lead-time-related risk |
| Red safety | Covers variability in demand and supply |
| Green | Sets order frequency and size |

#### Worked Example

**Inputs:** $ADU = 50$ units/day, $DLT = 10$ days, $LTF = 0.5$, $VF = 0.5$, $MOQ = 200$, $OC = 5$ days.

| Quantity | Calculation | Result |
| --- | --- | --- |
| Yellow | $50 \times 10$ | 500 |
| Red base | $50 \times 10 \times 0.5$ | 250 |
| Red safety | $250 \times 0.5$ | 125 |
| Red | $250 + 125$ | 375 |
| Green | $\max(200,\; 50 \times 5 = 250,\; 250)$ | 250 |
| TOR |  | 375 |
| TOY | $375 + 500$ | 875 |
| TOG | $875 + 250$ | 1125 |

#### Expected Inventory Heuristic

A common Demand Driven heuristic approximates average on-hand inventory as the red zone plus half the green zone, on the assumption that on-hand cycles between those levels:

$$\overline{OH} \approx Red + \frac{Green}{2}$$

For the example, this gives $375 + 125 = 500$ units, which is 10 days of ADU. Actual average inventory depends on supply timing, demand pattern, and execution discipline.

#### Comparison with Statistical Safety Stock

A conventional safety stock for normally distributed demand error is:

$$SS = z \cdot \sigma_d \cdot \sqrt{L + R}$$

where $z$ is the service factor, $\sigma_d$ is the standard deviation of per-period forecast error, $L$ is lead time, and $R$ is the review period. DDMRP's red zone plays a similar protective role, but it is set from profile factors instead of a stated service level. Teams sometimes compare the two as a sanity check when calibrating profiles. Because red-zone sizing does not reference a probability model directly, the achieved service level must be verified empirically.

### Dynamic Adjustments

Static buffers become wrong when conditions shift. Dynamic adjustments recalculate them on a schedule.

| Adjustment | Mechanism |
| --- | --- |
| **Recalculated ADU** | Refresh ADU regularly (daily or weekly) from the chosen horizon |
| **Demand Adjustment Factor (DAF)** | Multiply ADU by a planned factor for seasonality, promotions, or launches |
| **Lead Time Adjustment Factor (LTAF)** | Modify the DLT or red base for known lead-time changes |
| **Zone Adjustment Factor (ZAF)** | Scale individual zones for planned events, such as extra green for transport consolidation |
| **Profile reassignment** | Move an item to another profile when lead time or variability class changes |

$$ADU_{adj} = ADU \cdot DAF$$

**Example:** A planned promotion is expected to raise demand by 30% for four weeks. Setting $DAF = 1.3$ in that window raises $ADU$ from 50 to 65. Yellow becomes $65 \times 10 = 650$ and the other zones scale accordingly. The buffer then grows ahead of the event. After the window, $DAF$ returns to 1.0 and zones shrink back through consumption without waste being forced.

### Demand Driven Planning: Net Flow and Order Generation

#### Qualified Demand and Net Flow Position

Replenishment is driven by **net flow position (NFP)**, a single number that combines inventory, supply, and demand:

$$NFP = OH + OO - QD$$

where $OH$ is on-hand stock, $OO$ is on-order supply (open supply orders not yet received), and $QD$ is **qualified demand**.

**Qualified demand** includes only demand the system treats as real and near-term:

- Past-due and due-today demand.
- **Qualified spikes**: individual orders due inside the **spike horizon** whose size meets or exceeds the **spike threshold**.

Demand beyond the spike horizon, or below the threshold, is not subtracted. It is expected to be covered by buffer cycling. A common convention sets the spike horizon equal to the item's DLT and the spike threshold to 50% of the red zone. Both vary by implementation.

#### Order Generation Rule

$$Q_{order} = \begin{cases} \left\lceil \dfrac{TOG - NFP}{m} \right\rceil \cdot m & \text{if } NFP \le TOY \\[2mm] 0 & \text{otherwise} \end{cases}$$

where $m$ is the order multiple. The order is sized to restore NFP to the top of green. It is not triggered by a fixed schedule or a forecast, but by the net flow position falling to the top of yellow.

#### Planning Priority

$$PP = \frac{NFP}{TOG} \times 100\%$$

A low percentage ranks a buffer higher in the planner's work list. Zone color follows position: NFP at or below TOR is red, at or below TOY is yellow, and above is green.

#### Worked Example

Using the buffer above (TOR 375, TOY 875, TOG 1125, spike horizon 10 days, spike threshold $0.5 \times 375 = 187.5$):

**Inputs:** On-hand 300, on-order 400, order multiple 50. Open sales demand:

| Due (day offset) | Quantity | Qualified? |
| --- | --- | --- |
| 0 (today) | 80 | Yes: due today |
| 6 | 200 | Yes: inside 10-day horizon and $\ge 187.5$ |
| 8 | 60 | No: below spike threshold |
| 15 | 300 | No: beyond spike horizon |

- $QD = 80 + 200 = 280$
- $NFP = 300 + 400 - 280 = 420$
- $NFP = 420 \le TOY = 875$, so an order is recommended.
- $Q_{order} = \lceil (1125 - 420) / 50 \rceil \times 50 = \lceil 14.1 \rceil \times 50 = 750$
- $PP = 420 / 1125 = 37.3\%$, in the yellow zone.

The 300-unit order on day 15 does not immediately trigger a purchase. It will enter qualified demand once it comes inside the spike horizon.

#### Truncated BOM Explosion

In MRP, a parent's planned orders are exploded through every level into time-phased component requirements. In DDMRP, the explosion is **truncated at each decoupling point**:

- A supply order at a buffered parent creates a requirement on its components.
- If a component is non-buffered, the requirement passes through to its own components, as in MRP.
- When the path reaches a buffered component, it stops. The requirement becomes **consumption** of that buffer, appearing in its ADU and, where applicable, its qualified demand. The buffer then replenishes according to its own NFP.

For buffered components, qualified demand typically includes requirements from released orders that are due or past due, and may include spikes from planned parent orders. Handling varies by system configuration.

### Execution and Buffer Status

Execution uses **on-hand buffer status** to prioritize open orders and flag risk. It looks at actual stock, whereas planning looks at NFP.

| Alert type | Trigger |
| --- | --- |
| **Current on-hand alert** | On-hand falls into red, commonly flagged when on-hand is below a set fraction of TOR (often 50%) |
| **Projected on-hand alert** | Projected on-hand (including expected receipts and qualified demand) falls into red before the next receipt |
| **Lead-time alert** | A lead-time-managed item's order is late relative to its protective window |
| **Synchronization alert** | Components for a lead-time-managed or non-buffered order are not aligned |

**Priority convention.** Buffer status is expressed either as a zone color or as a percentage, such as on-hand divided by TOG, or on-hand divided by TOR for alert purposes. Conventions differ by source and implementation.

In the example above, on-hand is 300, which is below TOR (375). The on-hand status is red, but at $300 / 375 = 80\%$ of TOR it is above the 50% alert level. Open supply (400 on order) is already covering the gap, so the planner focuses on the receipt date of that order.

**Expediting logic.** Open orders are expedited because of buffer penetration, not because of a due date alone. An order for a buffer sitting in red with a projected stock-out is a higher priority than one for a buffer in green, even if the second is nominally more overdue.

### Demand Signal Flow Across Tiered Structures

In a tiered supply structure, each buffered node turns its own consumption and net flow position into a replenishment signal to the tier above it. The signal does not carry the full shape of the downstream order stream.

```mermaid
flowchart LR
    CUST["Customer orders and qualified spikes"] --> FG["Finished goods buffer: NFP falls"]
    FG -->|"replenishment order when NFP <= TOY"| PLANT["Plant production order"]
    PLANT -->|"consumes buffered components"| COMP["Component buffer at plant: NFP falls"]
    COMP -->|"replenishment order when NFP <= TOY"| T1["Tier-1 supplier"]
    T1 -->|"consumes its own buffered inputs"| T1B["Tier-1 input buffer"]
    T1B -->|"replenishment order"| T2["Tier-2 supplier"]
    T2 ==>|"material"| T1B
    T1 ==>|"parts"| COMP
    COMP ==>|"components"| PLANT
    PLANT ==>|"product"| FG
    FG ==>|"product"| CUST
```

**Why decoupling dampens amplification [Inference]:** a buffer's replenishment quantity is bounded by its own geometry. The order quantity is $TOG - NFP$, which is driven by cumulative consumption since the last order and not by the timing of an individual downstream release. A single downstream spike below the threshold, or beyond the horizon, does not change the order at all. A qualified spike produces an order sized to restore the buffer, not to mirror the spike's timing. Each decoupling point thus acts as a low-pass filter on the signal, although this effect depends on the settings and on demand patterns, so it must be measured and not assumed.

**Collaboration across tiers.** Buffer positioning is most effective when it is shared:

- Suppliers receive both orders and visibility of the buyer's buffer status, so they can see the true consumption rate.
- A buffer can be physically located at the supplier or the buyer. Vendor-managed inventory and consignment are common arrangements.
- Positioning decisions are made jointly where a tier's lead time or reliability dominates the chain's DLT.
- Aligned calendars and consistent buffer rules reduce artificial shifts between tiers.

**Distribution networks.** The same logic applies to multi-echelon distribution. A central distribution center holds a larger buffer and replenishes regional buffers. Regional buffers carry shorter DLT and absorb local demand variation, and the central buffer pools risk across regions.

### Comparison with Other Replenishment Methods

| Dimension | MRP | Reorder point | Kanban | Demand Driven Planning |
| --- | --- | --- | --- | --- |
| Trigger | Time-phased net requirement | On-hand reaches a fixed point | Empty container signal | NFP at or below top of yellow |
| Demand basis | Forecast and orders, exploded through BOM | Average demand rate | Actual consumption | ADU plus qualified demand |
| Variability handling | Safety stock per item, set independently | Fixed safety stock | Fixed card count | Profile-based red zone, dynamically adjusted |
| Propagation through BOM | Full explosion | None | Local to each loop | Truncated at decoupling points |
| Sizing basis | Lot-sizing and safety stock rules | Demand during lead time plus safety | Card count | ADU, DLT, factors, MOQ, order cycle |
| Adaptation | Re-run with new data | Manual re-parameterization | Manual card changes | Scheduled dynamic adjustments |
| Execution priority | Due date | Not defined | Visual signal | Buffer penetration |

### Reference Implementation

The following Python sketch computes decoupled lead time for the example BOM, buffer zones, qualified demand, net flow position, and an order recommendation.

**Example**

```python
import math

BOM = {"FG": ["SA", "C3"], "SA": ["C1", "C2"], "C1": [], "C2": [], "C3": []}
LT = {"FG": 2, "SA": 3, "C1": 20, "C2": 5, "C3": 7}


def dlt(item, buffered):
    """Longest unprotected path; the search stops at buffered components.
    Note: recurses infinitely on circular BOMs; validate BOMs first."""
    longest = max(
        (0 if c in buffered else dlt(c, buffered) for c in BOM[item]),
        default=0,
    )
    return LT[item] + longest


def zones(adu, dlt_days, ltf, vf, moq, order_cycle):
    red_base = adu * dlt_days * ltf
    red = red_base * (1 + vf)
    yellow = adu * dlt_days
    green = max(moq, adu * order_cycle, red_base)
    toy = red + yellow
    return {"red": red, "yellow": yellow, "green": green,
            "TOR": red, "TOY": toy, "TOG": toy + green}


def qualified_demand(orders, spike_horizon, spike_threshold):
    total = 0.0
    for due_day, qty in orders:
        if due_day <= 0:
            total += qty                      # past due or due today
        elif due_day <= spike_horizon and qty >= spike_threshold:
            total += qty                      # qualified spike
    return total


def zone_of(x, z):
    return "red" if x <= z["TOR"] else "yellow" if x <= z["TOY"] else "green"


def recommend(z, on_hand, on_order, qd, multiple):
    nfp = on_hand + on_order - qd
    qty = 0.0
    if nfp <= z["TOY"]:
        qty = math.ceil((z["TOG"] - nfp) / multiple) * multiple
    return nfp, qty


if __name__ == "__main__":
    scenarios = [("no buffers", set()),
                 ("FG, C1, C3", {"FG", "C1", "C3"}),
                 ("FG, SA, C1, C3", {"FG", "SA", "C1", "C3"})]
    for label, buf in scenarios:
        print(f"DLT(FG) with buffers [{label}] = {dlt('FG', buf)}")

    z = zones(adu=50.0, dlt_days=10, ltf=0.5, vf=0.5, moq=200.0, order_cycle=5)
    print("Zones:", {k: round(v, 1) for k, v in z.items()})

    orders = [(0, 80.0), (6, 200.0), (8, 60.0), (15, 300.0)]
    qd = qualified_demand(orders, spike_horizon=10,
                          spike_threshold=0.5 * z["red"])
    on_hand, on_order = 300.0, 400.0
    nfp, qty = recommend(z, on_hand, on_order, qd, multiple=50.0)

    print(f"Qualified demand: {qd:.1f}")
    print(f"Net flow position: {nfp:.1f}")
    print(f"Planning priority: {100 * nfp / z['TOG']:.1f}% ({zone_of(nfp, z)})")
    print(f"Order recommendation: {qty:.1f}")
    print(f"On-hand status: {zone_of(on_hand, z)}, "
          f"alert={on_hand < 0.5 * z['TOR']}")
```

**Output**



```
DLT(FG) with buffers [no buffers] = 25
DLT(FG) with buffers [FG, C1, C3] = 10
DLT(FG) with buffers [FG, SA, C1, C3] = 2
Zones: {'red': 375.0, 'yellow': 500.0, 'green': 250.0, 'TOR': 375.0, 'TOY': 875.0, 'TOG': 1125.0}
Qualified demand: 280.0
Net flow position: 420.0
Planning priority: 37.3% (yellow)
Order recommendation: 750.0
On-hand status: red, alert=False
```

This sketch is illustrative. Production implementations add calendars, per-item profiles, dynamic adjustment factors, supply-order tracking, multi-level ADU derivation, and exception workflows. Exact behavior varies by software product and configuration.

### Required Data and Parameters

| Data element | Purpose |
| --- | --- |
| Item part type and buffer class | Determine profile and logic |
| BOM with lead times | Compute CLT and DLT |
| Usage history and forecast | Compute ADU |
| Lead time factor and variability factor | Size red zone |
| Minimum order quantity, order multiple, order cycle | Size green zone and round orders |
| Spike horizon and spike threshold | Define qualified demand |
| Adjustment factors (DAF, LTAF, ZAF) | Apply planned changes |
| On-hand, on-order, and open demand by date | Compute NFP and alerts |
| Customer tolerance time, market potential lead time, order visibility horizon | Support positioning decisions |

### Governance and Performance Metrics

**Governance cadence**

| Cadence | Activity |
| --- | --- |
| Daily | Review order recommendations, on-hand alerts, and priorities |
| Weekly or monthly | Recalculate ADU, apply planned adjustment factors |
| Quarterly | Review profile assignments, positioning, and demand ranges |
| On change | Reassess positioning after supplier, product, or network changes |

**Metrics**

| Metric | Meaning |
| --- | --- |
| Service level or fill rate | Share of demand served on time from the buffer |
| Distribution of buffers by zone | How many buffers sit in red, yellow, and green over time |
| Time in red and stock-out days | Persistent red indicates under-sizing, unreliable supply, or ADU error |
| Excess time in green | Persistent top-of-green indicates over-sizing or ADU decline |
| Inventory turns and average inventory | Efficiency of inventory investment |
| Number of expedited orders | Indicator of buffer design problems or execution failure |
| Lead-time compression achieved | Reduction in DLT versus CLT |
| Bullwhip ratio | $Var(O)/Var(D)$ at each tier |

### Implementation Roadmap

1. **Scope and baseline:** choose product families, record current service level, inventory, and lead times.
2. **BOM and network analysis:** map multilevel BOM and sourcing, compute CLT, identify divergence, commonality, and long-lead items.
3. **Positioning analysis:** evaluate the six factors, compute DLT for candidate sets, and approve decoupling points.
4. **Profile design:** define part types, lead time and variability categories, and associated factors.
5. **Parameter setup:** configure ADU method and horizon, MOQ, order cycle, spike rules, and adjustment factors.
6. **System configuration:** implement NFP logic, truncated explosion, priority, and alerts.
7. **Pilot and tune:** run a limited scope, compare buffer behavior against reality, and adjust factors.
8. **Scale and govern:** extend to more families, establish cadence, ownership, and metrics.
9. **Extend across tiers:** share buffer visibility and positioning decisions with key suppliers and customers.

### Limitations and Pitfalls

- **Positioning errors dominate outcomes.** Buffers in the wrong place add inventory without compressing the lead time that matters.
- **Heuristic parameters.** Lead time and variability factors are set by judgment and tuned empirically. They do not give an explicit service-level guarantee [Inference].
- **ADU sensitivity.** Short horizons produce noisy buffers, and long horizons lag real shifts. Poor ADU feeds directly into zone sizes.
- **Data quality.** Lead times, BOMs, and inventory accuracy remain critical, as in any planning method.
- **Capacity.** Net flow logic does not by itself check capacity. Constrained resources need separate protection.
- **Intermittent, project, and highly custom demand.** Stock buffers fit poorly. Lead-time-managed or non-buffered treatment is more suitable.
- **Evidence base.** Published results on inventory and service improvement vary by industry and implementation. The strength of independent, peer-reviewed comparisons against alternative methods is [Unverified] and should be assessed against the specific context.
- **Change management.** Moving from forecast-driven order releases to buffer-driven priorities changes planner roles, performance metrics, and supplier conversations.
- **Behavior varies by system.** Qualified-demand handling, ADU derivation for components, and alert definitions differ across software implementations.

**Key Points**

- Demand Driven Planning decouples supply from demand by holding inventory at strategically chosen points, and sizes each buffer from ADU, decoupled lead time, and variability.
- Decoupled lead time is the longest unprotected path. Placing buffers on long or unreliable branches compresses it and reduces required inventory.
- Six factors guide positioning: customer tolerance time, market potential lead time, sales order visibility horizon, external variability, inventory leverage and flexibility, and critical operation protection.
- Buffer zones are green, yellow, and red, with red split into base and safety. The thresholds TOR, TOY, and TOG define buffer status and order size.
- Replenishment is triggered when net flow position, which equals on-hand plus on-order minus qualified demand, falls to the top of yellow, and orders restore position to the top of green.
- BOM explosion is truncated at decoupling points, so downstream variability does not become a time-phased requirement upstream.
- Execution is prioritized by buffer penetration and on-hand alerts, not by due date alone.
- Dynamic adjustments keep buffers aligned with seasonality, promotions, and lead-time changes.

**Conclusion**

Demand Driven Planning treats inventory as a designed instrument for protecting flow and compressing lead time. Buffer positioning chooses where that instrument sits, and buffer sizing and dynamic adjustment keep it matched to demand and supply conditions. In a tiered structure, each decoupling point converts consumption into a bounded replenishment signal, which limits the transmission of variability from one tier to the next. The approach performs best when positioning reflects real lead-time and variability data, when parameters are verified against observed service and inventory outcomes, and when buffer visibility is shared across trading partners.

**Related Topics**

- Materials Requirements Planning and multilevel BOM explosion
- Distribution Requirements Planning and multi-echelon replenishment
- Demand Driven Sales and Operations Planning and adaptive planning ranges
- Strategic decoupling and postponement strategies
- Lead-time compression and matrix BOM analysis
- Safety stock theory and service-level modeling
- Multi-Echelon Inventory Optimization
- Theory of Constraints and critical operation protection
- Vendor-Managed Inventory, consignment, and collaborative replenishment
- Bullwhip effect measurement and mitigation
- Kanban and pull-based replenishment systems
- Buffer governance, metrics, and continuous improvement