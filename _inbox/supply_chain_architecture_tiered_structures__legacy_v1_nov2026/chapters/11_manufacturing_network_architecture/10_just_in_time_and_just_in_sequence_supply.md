## Just in Time and Just in Sequence Supply


### Overview

**Just in Time (JIT)** supply delivers materials to the point of use when they are needed, in the quantity needed, with minimal intermediate inventory. **Just in Sequence (JIS)** supply extends JIT. Parts arrive at the right time and quantity, and also in the exact order the consuming line will assemble them, matched to a specific vehicle or product identified by a unique build ID.

Both strategies reshape how tiered supply networks are designed. Original Equipment Manufacturers (OEMs) sit at the top of the structure. Tier 1 suppliers deliver modules and systems to the OEM. Tier 2 suppliers deliver components to Tier 1, and Tier 3 suppliers deliver raw materials and standard parts further upstream. The closer a tier is to the final assembly line, the tighter its time, quantity, and sequence obligations become.

**Key Points**

- JIT is consumption-driven and quantity-based. JIS is order-driven and identity-based, with one delivered unit matched to one specific product on the line.
- JIS is chosen when variant counts are high, parts are bulky or valuable, and line-side space cannot hold every variant.
- Both strategies trade inventory buffers for information accuracy, logistics reliability, and supplier discipline.
- Upstream tiers usually run on leveled forecasts and kanban, while only the last tiers before final assembly run in sequence.
- Lower inventory exposes the network to disruption, so mature programs add targeted buffers for critical items.

### Origins and Philosophy

JIT originated in the Toyota Production System. Kiichiro Toyoda articulated the idea of producing only what is needed, when it is needed. Taiichi Ohno developed it into an operating system for production and supply from the 1950s onward. The system rests on two pillars:

- **JIT flow:** pull-based replenishment, leveled production, and continuous flow.
- **Jidoka:** automation with human intelligence, where equipment stops itself on abnormalities so defects are not passed downstream.

JIT targets the seven classic wastes (overproduction, waiting, transportation, over-processing, inventory, motion, and defects). Inventory is treated as both a waste and a mask for other problems such as unreliable transport, poor quality, and long changeovers. Reducing inventory deliberately exposes those problems so they can be fixed.

JIS emerged as the practical answer to growing product variety. German practice calls it production-synchronous procurement (*produktionssynchrone Beschaffung*), and some North American programs use the term in-line vehicle sequencing (ILVS). The common principle is that when a line builds a different variant every cycle, the supplier must deliver a different variant every cycle, in order.

### Foundational Concepts

#### Takt Time

**Takt time** is the pace of production required to meet customer demand:

$$T_{\text{takt}}=\frac{T_{\text{available}}}{D_{\text{customer}}}$$

**Example:** A plant runs two shifts of 7.5 hours (15 hours, or 54,000 seconds, per day) and must build 900 vehicles per day. Takt time is $54000/900=60$ seconds, equivalent to 60 jobs per hour (JPH). Every JIT and JIS delivery is paced to this rhythm.

#### Pull Systems and Kanban

In a **pull system**, a downstream process signals consumption and the upstream process replenishes only what was consumed. **Kanban** is the signaling mechanism, using cards, bins, electronic messages, or empty-container returns.

#### Heijunka

**Heijunka** (production leveling) smooths volume and mix over time so that upstream suppliers see a stable demand pattern rather than spikes. Leveled schedules are a prerequisite for small-lot JIT, because suppliers cannot hold low inventory if demand swings wildly.

#### Frozen Horizon

A **frozen horizon** is the time window in which the production schedule or sequence is not allowed to change. Supplier lead times in JIT and JIS programs must fit inside the frozen horizon, otherwise suppliers build against a plan that later changes.

#### Customer Order Decoupling Point

The **customer order decoupling point (CODP)** is the location in the chain where upstream activity is forecast-driven and downstream activity is order-driven. In JIS networks the CODP typically sits at the Tier 1 sequencing step, which is the last point where a part is configured for a specific vehicle.

#### Enablers of Small Lots

- **Single-Minute Exchange of Die (SMED):** reduces changeover time so frequent small batches are economical.
- **Standard Pack Quantity (SPQ):** a fixed container or rack quantity that standardizes ordering and handling.
- **Standard work and level loading:** make material handler routes predictable.

### JIT, JIS, and Just in Case Compared

| Dimension | JIT | JIS | Just in Case (JIC) |
| --- | --- | --- | --- |
| Trigger | Consumption signal (kanban) or short-horizon schedule | Individual build event with vehicle or product ID | Forecast and safety stock policy |
| Delivery granularity | Container or pack quantity | One unit or set per product, in line order | Pallet or truckload |
| Typical signal horizon | Hours to days | Minutes to hours | Weeks |
| Line-side stock | Small bins per variant | A few sequenced racks, near zero per variant | Large per-variant stock |
| Information needed | Schedule, kanban status | Per-unit configuration and sequence number | Forecast |
| Typical parts | Fasteners, brackets, standard components | Seats, cockpit modules, bumpers, wheels, headliners, exhaust systems | Long-lead or volatile critical components |
| Failure impact | Shortage of a part type | Missing or mismatched unit, which can stop the line | Capital tied up, obsolescence |

### Tiered Structure Alignment

#### Roles and Replenishment Modes

| Tier | Typical Role | Dominant Replenishment Mode | Signal Horizon | Buffer Posture |
| --- | --- | --- | --- | --- |
| OEM | Final assembly | Receives JIT and JIS flows at the line side | Build sequence, hours to days | Minutes to hours of line-side supply |
| Tier 1 | Modules and systems | JIS or JIT to OEM; call-offs and kanban upstream | Hours | Sequencing buffer plus short finished-goods stock |
| Tier 2 | Components and sub-assemblies | Kanban or scheduled JIT to Tier 1 | Hours to days | Supermarket stock of days or less |
| Tier 3 | Raw materials, standard parts | Min-max, vendor-managed inventory (VMI), forecast-based | Days to weeks | Often weeks of stock |

#### Flow Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" role="img" aria-labelledby="t1">
<title id="t1">Tiered JIT and JIS Material and Information Flow (svg_diagram)</title>
<rect x="0" y="0" width="900" height="430" fill="#ffffff" stroke="#cbd5e1" />
<text x="450" y="32" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Tiered JIT and JIS Material and Information Flow (svg_diagram)</text>
<rect x="30" y="100" width="160" height="120" rx="8" fill="#f1f5f9" stroke="#334155" stroke-width="1.5" />
<text x="110" y="128" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Tier 3</text>
<text x="110" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Raw materials</text>
<text x="110" y="172" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Min-max / VMI</text>
<text x="110" y="192" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Forecast-driven</text>
<rect x="250" y="100" width="160" height="120" rx="8" fill="#e0f2fe" stroke="#334155" stroke-width="1.5" />
<text x="330" y="128" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Tier 2</text>
<text x="330" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Component supplier</text>
<text x="330" y="172" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Kanban pull</text>
<text x="330" y="192" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Small lots</text>
<rect x="470" y="100" width="160" height="120" rx="8" fill="#dcfce7" stroke="#334155" stroke-width="1.5" />
<text x="550" y="128" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Tier 1</text>
<text x="550" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Module supplier</text>
<text x="550" y="172" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Sequencing step</text>
<text x="550" y="192" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Build-to-sequence</text>
<rect x="690" y="100" width="160" height="120" rx="8" fill="#fef3c7" stroke="#334155" stroke-width="1.5" />
<text x="770" y="128" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">OEM</text>
<text x="770" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Final assembly line</text>
<text x="770" y="172" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Line-side delivery</text>
<text x="770" y="192" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Takt-paced</text>
<line x1="190" y1="165" x2="246" y2="165" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="410" y1="165" x2="466" y2="165" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="630" y1="165" x2="686" y2="165" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<text x="220" y="156" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f172a">Replenish</text>
<text x="440" y="156" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f172a">JIT</text>
<text x="660" y="156" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f172a">JIS</text>
<path d="M 740 220 L 740 275 L 580 275 L 580 226" fill="none" stroke="#9a3412" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrInfo)" />
<text x="660" y="267" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#9a3412">JIS call-off (sequence)</text>
<path d="M 520 220 L 520 320 L 360 320 L 360 226" fill="none" stroke="#9a3412" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrInfo)" />
<text x="440" y="312" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#9a3412">Kanban or JIT call-off</text>
<path d="M 300 220 L 300 365 L 140 365 L 140 226" fill="none" stroke="#9a3412" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrInfo)" />
<text x="220" y="357" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#9a3412">Replenishment signal</text>
<line x1="30" y1="408" x2="70" y2="408" stroke="#334155" stroke-width="2" />
<text x="78" y="412" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Material flow</text>
<line x1="200" y1="408" x2="240" y2="408" stroke="#9a3412" stroke-width="2" stroke-dasharray="6 4" />
<text x="248" y="412" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Information flow (demand signal)</text>
</svg>

#### Lead-Time Stack

The cumulative lead time across tiers determines how far upstream the network can respond to actual orders:

$$L_{\text{total}}=\sum_{i=1}^{n}L_i$$

**Example:** Tier 3 materials need 5 days, Tier 2 processing needs 2 days, and Tier 1 module build needs 4 hours. The OEM sequence freezes only a few hours before assembly, so Tier 3 and Tier 2 cannot react to individual vehicle orders. They run on leveled forecasts and kanban, while Tier 1 runs in sequence. Inventory buffers therefore sit upstream of the decoupling point, and configuration happens downstream of it.

#### Demand Visibility

When each tier forecasts from the orders it receives rather than from end-customer demand, order variability grows as it moves upstream. This is the **bullwhip effect**. JIT and JIS programs counter it by sharing the OEM's schedule and sequence with lower tiers (demand sharing), by shortening lead times, and by leveling the production plan with heijunka.

### JIT Supply Mechanics

#### Kanban

Kanban types commonly used in supply networks:

- **Withdrawal (conveyance) kanban:** authorizes the movement of a container from the supplier or supermarket to the consumer.
- **Production kanban:** authorizes the supplier process to produce a replenishment quantity.
- **Signal kanban:** triggers production when stock drops to a defined trigger point, often used for batch processes.
- **Supplier kanban:** a withdrawal kanban that crosses the company boundary to an external supplier.
- **e-Kanban:** electronic signals generated by scanning, sensors, or ERP events instead of physical cards.

The classic operating rules are:

1. The downstream process withdraws only what it needs.
2. The upstream process produces only what was withdrawn.
3. Defective parts are never sent downstream.
4. The number of kanbans is minimized.
5. Kanbans fine-tune small demand fluctuations.
6. The process is stabilized and rationalized continuously.

**Kanban sizing:**

$$N=\frac{D\cdot L\cdot(1+\alpha)}{C}$$

where $D$ is the demand rate, $L$ is the full replenishment loop time (processing, waiting, and transit), $\alpha$ is the safety factor, and $C$ is the container capacity. The result is rounded up.

**Example:** Demand is 120 pieces/hour, the loop time is 4 hours, the safety factor is 0.15, and each container holds 40 pieces:

$$N=\frac{120\times4\times1.15}{40}=13.8\approx14\text{ kanbans}$$

Each kanban represents one container in circulation. Removing cards exposes problems, because the loop has less slack to absorb them.

#### Two-Bin Systems

For low-value C-class parts such as fasteners, a two-bin system is often cheaper than card-based kanban. When the first bin empties, it is the signal to replenish while the second bin supplies the line.

#### Milk Runs and Direct Delivery

A **milk run** is a scheduled route in which one truck collects from several suppliers (inbound) or delivers to several stations (internal) on a fixed cycle. It converts many partial truckloads into frequent, consolidated, predictable deliveries. Direct delivery suits high-volume or bulky parts that fill a truck by themselves.

Truck utilization on a route:

$$U=\frac{\sum_i q_i}{Q_{\text{cap}}}$$

where $q_i$ is the volume collected from supplier $i$ and $Q_{\text{cap}}$ is the vehicle capacity.

#### Consignment and Vendor-Managed Inventory

In **consignment** stock, the supplier owns inventory held at or near the customer until it is consumed. In **VMI**, the supplier monitors the customer's stock and decides replenishment within agreed minimum and maximum levels. Both shift inventory ownership and planning responsibility upstream, and both rely on accurate consumption data sharing.

#### Supermarkets and Material Handlers

A **supermarket** is a small controlled store near the line that holds a limited quantity of each part. A **material handler** (often called a water spider or *mizusumashi*) circulates on a standard route, collects kanban signals, and replenishes line-side locations at fixed intervals. Standard routes and fixed intervals make line-side supply predictable.

### JIS Supply Mechanics

#### Sequence Lifecycle

A JIS flow follows the build progress of each vehicle through the plant:

1. **Order and schedule release:** the OEM schedules a vehicle into a build slot.
2. **Sequence stabilization:** the build order is locked once it is unlikely to change. In many automotive plants this is commonly after the paint shop, because paint processes (color batching, rework) can reorder vehicles. Exact freeze points vary by plant.
3. **JIS call-off:** the OEM sends the supplier the vehicle ID, variant configuration, and sequence number.
4. **Supplier build:** the supplier assembles the module in call-off order.
5. **Loading and shipping:** sequenced racks are loaded in a defined order and shipped with an Advanced Shipping Notice.
6. **Line-side delivery:** racks are presented at the point of use, scanned, and verified against the build sequence.
7. **Consumption:** operators fit the parts as vehicles arrive at the station, with no selection decisions required.

```mermaid
sequenceDiagram
    participant S as OEM Scheduler
    participant M as OEM MES
    participant T as Tier 1 Plant
    participant C as Carrier
    participant L as OEM Line-side
    S->>M: Release frozen build sequence
    M->>T: JIS call-off with vehicle ID, variant, sequence number
    T->>T: Build and sequence modules
    T->>C: Load sequenced racks
    T->>M: Send ASN with rack IDs and sequence range
    C->>L: Deliver racks to line-side dock
    L->>M: Scan rack and verify sequence
    M->>L: Release rack for assembly
```

#### Time Budget

The sequence call must be issued early enough for the supplier to finish the job:

$$T_{\text{call}}\ge T_{\text{build}}+T_{\text{transit}}+T_{\text{handling}}+T_{\text{buffer}}$$

The OEM's frozen window must be at least as long as the call lead time, and the number of vehicles committed inside that window is:

$$N_{\text{frozen}}=\text{JPH}\times\frac{T_{\text{freeze}}}{60}$$

with $T_{\text{freeze}}$ in minutes. Operationally, JIS call lead times are commonly a few hours, often in the range of roughly 2 to 6 hours [Inference]. Actual values depend on supplier location, build complexity, and plant policy.

**Example:** Supplier build 45 min, transit 60 min, line-side handling 15 min, safety buffer 30 min. Then $T_{\text{call}}\ge150$ minutes. At 60 JPH, $N_{\text{frozen}}=60\times150/60=150$ vehicles. The supplier is building seats for vehicles that are 150 positions ahead of the one currently being assembled.

#### Sequencing Models

| Model | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| In-line at Tier 1 plant | Supplier builds modules directly in call-off order | Shortest handling chain, lowest damage risk | Needs proximity and flexible assembly capability |
| Remote sequencing center | Suppliers ship in bulk to a center near the OEM, which sorts parts into sequence | Lets distant or multiple suppliers feed one sequence | Extra handling, added space and labor |
| OEM in-plant sequencing area | Logistics team picks parts into sequence racks inside the OEM plant | Close control of sequence integrity | Consumes OEM floor space, adds handling |
| Co-located supplier or modular consortium | Supplier operates in or adjacent to the OEM plant and installs modules on the line | Minimal transit time, fastest recovery | Requires deep partnership and long-term commitments |

#### Typical JIS Parts

JIS is applied where variant counts are high and parts are large or valuable. Typical examples are seats, cockpit and instrument panel modules, door trim, bumpers, headliners, wheels and tires, exhaust systems, and in some plants engines, transmissions, and glass.

#### Disturbance Handling

Sequence disruptions are the principal risk in JIS. Common causes and standard responses:

- **Vehicle resequencing at paint or rework:** use a re-sort buffer, a resequencing process, or a delayed sequence lock.
- **Vehicle removed from the line:** cancel the associated call-off and hold or scrap the rack position.
- **Defective supplier module:** build a replacement from a spare buffer or pre-built contingency module.
- **Mislabeled or misplaced rack:** scan every rack at the dock and again at line-side with automatic comparison to the build order.
- **Late truck:** use a contingency stock of safety modules, expedited freight, or a nearby backup supplier.

### Variant Complexity and Strategy Selection

#### Variant Explosion

The number of possible variants of a module is the product of option counts:

$$V=\prod_{i=1}^{n}m_i$$

**Example:** A seat has 4 fabrics, 6 colors, 2 heating options, 2 memory options, and 3 headrest styles:

$$V=4\times6\times2\times2\times3=288\text{ variants per side}$$

Holding one container of each variant line-side at an assumed 1.2 m² per container requires $288\times1.2=345.6$ m² of floor space. A sequenced rack system presents only the next few units in order and may occupy a small fraction of that area. The figures are illustrative.

#### Decision Flow

```mermaid
flowchart TD
    A[Part or module] --> B{High variant count?}
    B -- No --> C[JIT with kanban or line-side bins]
    B -- Yes --> D{Bulky or high value and line-side space limited?}
    D -- No --> E[JIT with variant bins and heijunka leveling]
    D -- Yes --> F{Supplier can build within sequence lead time?}
    F -- Yes --> G[JIS direct from Tier 1 plant]
    F -- No --> H[JIS via nearby sequencing center]
```

#### Selection Criteria

| Criterion | Favors JIT | Favors JIS |
| --- | --- | --- |
| Variants per part family | Few | Many |
| Part size and value | Small or low value | Bulky or high value |
| Line-side space | Adequate | Constrained |
| Supplier proximity | Moderate distance acceptable | Short transit time required [Inference: often within 1 to 2 hours of drive time] |
| Demand stability | Stable or leveled | Volatile mix tolerated because supplier follows the actual sequence |
| Quality risk | Standard checks | Zero-defect with fast containment |

#### ABC-XYZ Segmentation

Parts are classified by value (A, B, C) and demand variability (X stable, Y moderate, Z erratic). The class guides the strategy.

| Segment | Characteristics | Typical Strategy |
| --- | --- | --- |
| AX | High value, stable demand | JIT or JIS, minimal buffer |
| AY | High value, moderate variability | JIT with calibrated safety stock and frequent schedule sync |
| AZ | High value, erratic demand | Build to order, flexible capacity, or strategic buffer |
| BX, BY | Medium value | Kanban with min-max levels |
| CX, CY, CZ | Low value, high volume | Two-bin or VMI, accept higher stock |

### Quantitative Models

#### Little's Law and Pipeline Inventory

$$WIP=TH\times CT$$

Work in process equals throughput times cycle time.

**Example:** At 120 units/hour and a 4-hour loop, 480 units are in the pipeline. Shortening the loop to 1.5 hours reduces pipeline stock to 180 units without changing throughput.

#### Safety Stock under Demand and Lead-Time Variability

$$SS=z\sqrt{\bar{L}\sigma_d^2+\bar{d}^2\sigma_L^2}$$

where $z$ is the service-level factor, $\bar{L}$ the mean lead time, $\sigma_d$ the demand standard deviation per period, $\bar{d}$ the mean demand per period, and $\sigma_L$ the lead-time standard deviation.

**Example:** $\bar{d}=1000$ units/day, $\sigma_d=100$, $\bar{L}=2$ days, $\sigma_L=0.25$ days, $z=1.65$ (about 95% cycle service level):

$$SS=1.65\sqrt{2(100)^2+(1000)^2(0.25)^2}=1.65\sqrt{82500}\approx474\text{ units}$$

#### Lot Size, Order Cost, and Delivery Frequency

$$Q^*=\sqrt{\frac{2DS}{H}},\qquad n^*=\frac{D}{Q^*}$$

where $D$ is annual demand, $S$ is the cost per order or delivery, and $H$ is the annual holding cost per unit. JIT programs reduce $S$ through consolidation, milk runs, electronic ordering, and shorter changeovers, which shrinks $Q^*$ and raises delivery frequency.

**Example:** $D=120{,}000$ units/year and $H=\$6$ per unit-year. With $S=\$150$ per delivery, $Q^*\approx2449$ units and $n^*\approx49$ deliveries per year. Reducing $S$ to $15 gives $Q^*\approx775$ units and $n^*\approx155$ deliveries per year. A tenfold reduction in delivery cost shrinks the optimal lot by $\sqrt{10}\approx3.16$.

#### Total Cost View

$$TC=C_{\text{hold}}+C_{\text{transport}}+C_{\text{handling}}+C_{\text{expedite}}+C_{\text{disruption}}$$

Holding cost can be approximated as $C_{\text{hold}}=\bar{I}\times v\times h$, with average inventory $\bar{I}$, unit value $v$, and annual holding rate $h$. Commonly cited rule-of-thumb holding rates range from about 15% to 30% of inventory value per year [Unverified; firm-specific].

Expected disruption cost can be modeled as $E[C_{\text{disruption}}]=p\times t\times c$, where $p$ is the probability of a supply-caused stop, $t$ is the stop duration, and $c$ is the cost per minute.

**Example (assumptions, not benchmarks):** If 0.5% of shifts experience a 20-minute stop at an assumed $20,000 per minute, expected loss is $0.005\times20\times20000=\$2000$ per shift. This quantity is weighed against the inventory cost of a protective buffer.

#### Bullwhip Amplification

For a single stage with an order-up-to policy, independent and identically distributed demand, and a $p$-period moving-average forecast, order variance relative to demand variance satisfies the lower bound (Chen, Drezner, Ryan, and Simchi-Levi, 2000):

$$\frac{\text{Var}(q)}{\text{Var}(D)}\ge1+\frac{2L}{p}+\frac{2L^2}{p^2}$$

**Example:** With $L=2$ and $p=5$, the ratio is at least $1+0.8+0.32=2.12$. When each stage in a multi-stage chain forecasts from the orders it receives, the bound compounds multiplicatively, so three such stages yield roughly $2.12^3\approx9.5$. This simplified model shows why shorter lead times and shared demand data reduce amplification. Real behavior varies with policy and demand structure.

#### Reference Implementation

The following Python script computes kanban count, safety stock, JIS call and ship times, and a sequence verification check. It is illustrative; real MES, ERP, and WMS behavior and timing rules vary by vendor and plant.

```python
import math
from dataclasses import dataclass
from datetime import datetime, timedelta


def kanban_count(demand_per_hr, lead_time_hr, container_qty, safety_factor):
    """N = D * L * (1 + alpha) / C, rounded up."""
    return math.ceil(demand_per_hr * lead_time_hr * (1 + safety_factor) / container_qty)


def safety_stock(mean_d, sd_d, mean_lt, sd_lt, z):
    """Safety stock under demand and lead-time variability."""
    sigma = math.sqrt(mean_lt * sd_d ** 2 + (mean_d ** 2) * sd_lt ** 2)
    return z * sigma


@dataclass
class Vehicle:
    seq: int
    vin: str
    seat_variant: str
    trim_entry: datetime


LEAD = {"supplier_build": 45, "load_and_transit": 60, "unload_and_present": 15, "buffer": 30}
TOTAL_LEAD = timedelta(minutes=sum(LEAD.values()))  # 150 minutes
SHIP_OFFSET = timedelta(
    minutes=LEAD["load_and_transit"] + LEAD["unload_and_present"] + LEAD["buffer"]
)  # 105 minutes


def build_call_offs(vehicles):
    return [
        {
            "seq": v.seq,
            "vin": v.vin,
            "variant": v.seat_variant,
            "call_time": v.trim_entry - TOTAL_LEAD,
            "ship_time": v.trim_entry - SHIP_OFFSET,
        }
        for v in vehicles
    ]


def verify_sequence(expected, scanned):
    """Return (index, expected_id, scanned_id) for every mismatch."""
    return [(i, e, s) for i, (e, s) in enumerate(zip(expected, scanned)) if e != s]


print("Kanban cards:", kanban_count(120, 4, 40, 0.15))
print("Safety stock:", round(safety_stock(1000, 100, 2, 0.25, 1.65), 1))

base = datetime(2026, 11, 5, 8, 0)
fleet = [
    Vehicle(101, "VIN0001", "LEATHER_HEATED_LH", base),
    Vehicle(102, "VIN0002", "CLOTH_BASE_LH", base + timedelta(minutes=1)),
    Vehicle(103, "VIN0003", "LEATHER_SPORT_LH", base + timedelta(minutes=2)),
]
for c in build_call_offs(fleet):
    print(
        f"seq={c['seq']} vin={c['vin']} variant={c['variant']} "
        f"call={c['call_time']:%H:%M} ship={c['ship_time']:%H:%M}"
    )

print(
    verify_sequence(
        ["VIN0001", "VIN0002", "VIN0003", "VIN0004"],
        ["VIN0001", "VIN0003", "VIN0002", "VIN0004"],
    )
)
```

**Output**

```text
Kanban cards: 14
Safety stock: 473.9
seq=101 vin=VIN0001 variant=LEATHER_HEATED_LH call=05:30 ship=06:15
seq=102 vin=VIN0002 variant=CLOTH_BASE_LH call=05:31 ship=06:16
seq=103 vin=VIN0003 variant=LEATHER_SPORT_LH call=05:32 ship=06:17
[(1, 'VIN0002', 'VIN0003'), (2, 'VIN0003', 'VIN0002')]
```

### Information Systems and Data Exchange

#### Signal Hierarchy

Planning signals tighten as delivery approaches, and different message types carry each stage.

| Horizon | Purpose | ANSI X12 | UN/EDIFACT | Typical Cadence |
| --- | --- | --- | --- | --- |
| Long range | Capacity planning and forecast | 830 Planning Schedule | DELFOR | Weekly to monthly |
| Short term | Firm release for shipment | 862 Shipping Schedule | DELJIT | Daily |
| JIT call-off | Hours-ahead replenishment trigger | 862 or e-Kanban | DELJIT | Hourly or event-driven |
| JIS sequence | Per-unit build order | 866 Production Sequence | DELJIT (sequence use) | Event-driven |
| Shipment notice | Content and timing of shipment | 856 Ship Notice/Manifest | DESADV | Per shipment |
| Receiving advice | Confirmation of receipt | 861 Receiving Advice | RECADV | Per receipt |

German automotive practice also uses VDA message standards such as VDA 4905 (delivery schedule) and VDA 4913 (despatch advice). Message usage and field conventions vary by OEM and program.

#### Example JIS Call-Off Payload

The payload below is illustrative; production systems use EDI, VDA, or proprietary interface formats.

```json
{
  "messageType": "JIS_CALL_OFF",
  "version": "1.0",
  "plant": "OEM-PLANT-01",
  "supplier": "TIER1-SEATS-07",
  "partFamily": "FRONT_SEAT_SET",
  "sequenceNumber": 48213,
  "vehicleId": "VIN0000000000001",
  "bodyNumber": "B-77120",
  "variantCode": "LEATHER_HEATED_LH_RH",
  "lineSideLocation": "TRIM-ST12",
  "requiredAtLineSide": "2026-11-05T08:00:00Z",
  "frozen": true,
  "revision": 1
}
```

#### System Components

- **ERP and MRP:** demand planning, purchasing, and supplier scheduling.
- **MES:** real-time vehicle tracking, sequence generation, and line status.
- **WMS and TMS:** warehouse operations, route planning, and dock appointments.
- **Supplier portals and EDI gateways:** secure exchange of schedules, call-offs, and notices.
- **Identification:** barcode, QR, or RFID labels tied to rack and vehicle IDs. Common label standards include AIAG B-10 and Odette Global Transport Label, with GS1-128 barcodes.
- **Event streaming:** modern architectures may publish call-offs and scans as events to a message broker so every party sees the same sequence state in near real time.

### Packaging, Handling, and Line-Side Presentation

- **Returnable packaging:** standardized racks, totes, and containers reduce waste and damage and support high-frequency exchange. A closed-loop container pool needs tracking and a return process.
- **Sequence racks:** sequenced racks hold parts in vehicle order, with positions numbered and labeled so operators take parts in the stated order.
- **Ergonomic presentation:** racks present parts at the right height and orientation, which reduces non-value-added motion and picking errors.
- **Kitting and pick-to-light:** assisted picking at sequencing areas supports accuracy when many small parts are combined into a vehicle set.
- **Automated guided vehicles and autonomous mobile robots:** can move racks between docks, supermarkets, and line-side locations on a defined schedule.
- **Dock-to-line time:** short, standardized travel from truck unloading to point of use limits handling points where sequence can be disturbed.

### Transportation and Logistics Design

- **Route design:** fixed-frequency milk runs and dedicated shuttles reduce variability. Time windows are narrow, so drivers and docks must be synchronized.
- **Cross-dock and consolidation hubs:** merge shipments from many suppliers into a few frequent trucks, which reduces dock congestion and handling.
- **Buffer in the transport plan:** schedules include a time reserve for traffic, weather, and border or customs variability.
- **Proximity and co-location:** supplier parks near the OEM plant shorten transit and increase delivery reliability. Co-located modular models place supplier operations directly on or beside the line.
- **Contingency transport:** pre-agreed premium freight, alternate routes, and spare capacity for recovery after a delay.
- **Frequency trade-off:** more frequent deliveries reduce inventory but raise transport cost per unit and emissions, so the optimum balances both and consolidation reduces the penalty.

### Quality and Compliance

JIT and JIS leave little room for sorting or reworking incoming material, so quality must be built in at the source.

- **Quality management systems:** automotive suppliers commonly operate under IATF 16949 and use PPAP (Production Part Approval Process) for new-part approval.
- **Poka-yoke:** error-proofing at the supplier prevents wrong configuration, missing components, and mislabeling.
- **Traceability:** each sequenced module is linked to its vehicle ID and component lot data, which enables targeted containment.
- **Supplier scorecards:** track defect rates, delivery performance, sequence accuracy, and responsiveness to corrective actions.
- **Containment:** a rapid response plan for suspect material, including quarantine of in-transit racks and replacement builds.

### Performance Metrics

| Metric | Meaning | Use |
| --- | --- | --- |
| On-Time In-Full (OTIF) | Share of delivery lines on time and complete | Core supplier delivery measure |
| Sequence accuracy | Share of units delivered in correct build order | Primary JIS integrity measure |
| Line-side stock in minutes of supply | Inventory divided by consumption rate | Checks that buffers match policy |
| Inventory turns | Cost of goods sold divided by average inventory | Overall inventory efficiency |
| Supply-caused line stop minutes | Production time lost to material issues | Direct impact of supply failures |
| Premium freight ratio | Expedite cost relative to total freight | Indicator of planning stability |
| Frozen-window stability | Share of sequence positions unchanged after freeze | Measures OEM schedule discipline |
| Kanban cycle time | Time for a card or container to complete the loop | Detects drift and hidden delay |
| Forecast accuracy | Error between forecast and actual (for example WAPE) | Upstream planning quality |

Key formulas:

$$\text{Sequence accuracy}=\frac{N_{\text{correct}}}{N_{\text{total}}}\times100\%$$



$$\text{Minutes of supply}=\frac{Q_{\text{on hand}}}{D_{\text{per minute}}}$$



$$\text{Inventory turns}=\frac{\text{COGS}}{\bar{I}}$$

### Risk, Disruption, and Resilience

#### Exposure

Low inventory shortens the time a network can survive a failure. Documented events show how fragile tightly coupled supply chains can be:

- A 1997 fire at a brake-valve supplier forced Toyota to halt production across its Japanese assembly plants for days.
- The 2011 Tohoku earthquake and tsunami damaged a major microcontroller facility, disrupting global automotive production.
- The 2011 Thailand floods interrupted electronics, automotive, and storage supply chains.
- The 2020 to 2022 semiconductor shortage constrained vehicle output worldwide.
- The 2021 grounding of a container ship in the Suez Canal delayed global shipping.

#### Mitigation Strategies

- **Hybrid inventory policy:** keep JIT and JIS flow for stable, low-risk parts and hold strategic buffers for single-source, long-lead, or geopolitically exposed items.
- **Multi-tier visibility:** map suppliers beyond Tier 1 to find hidden concentrations, such as many Tier 1 suppliers depending on the same Tier 3 source.
- **Dual or regional sourcing:** qualify alternates, and keep tooling and validation current.
- **Time-to-Recover and Time-to-Survive:** **Time-to-Recover (TTR)** is how long a node takes to return to full function after a disruption. **Time-to-Survive (TTS)** is how long the chain can keep matching supply to demand without that node. Risk is concentrated where TTR exceeds TTS.
- **Control tower and monitoring:** real-time dashboards of shipments, supplier status, and external risk signals.
- **Flexible capacity and postponement:** delay configuration until late so common modules can serve multiple demands.
- **Contingency drills:** rehearse recovery procedures for late trucks, line stops, and supplier outages.

### Contractual and Governance Model

JIT and JIS depend on clear commitments from both sides.

- **Frozen horizons and flexibility corridors:** the OEM commits to the schedule within defined limits, and the supplier commits to meet volume changes within agreed bands.
- **Service level agreements:** delivery windows, sequence accuracy targets, response times, and escalation paths.
- **Cost recovery clauses:** responsibility for premium freight, line-stop costs, and idle capacity.
- **Capacity reservation:** agreement on how much spare capacity a supplier maintains and who pays for it.
- **Collaborative planning:** joint forecasting and replenishment practices such as CPFR (Collaborative Planning, Forecasting, and Replenishment).
- **Open-book costing:** transparent cost structures that support fair pricing and continuous improvement.

Illustrative flexibility corridors (placeholder values; actual contracts vary):

| Horizon | Status | Illustrative Volume Flexibility |
| --- | --- | --- |
| Hours (JIS window) | Frozen sequence | None; changes only by exception |
| 1 to 5 days | Firm | Up to ±5% |
| 1 to 4 weeks | Semi-firm | Up to ±15% |
| 1 to 3 months | Forecast | Up to ±30% |
| Beyond 3 months | Planning | Non-binding |

### Implementation Roadmap

1. **Map the value stream:** document material and information flows, lead times, inventory points, and delays for each part family.
2. **Classify parts:** use ABC-XYZ analysis and variant counts to assign JIT, JIS, or buffered strategies.
3. **Level the schedule:** apply heijunka and stabilize the production mix so upstream signals are smooth.
4. **Standardize packaging and labeling:** define SPQ, containers, racks, and label formats.
5. **Select and develop suppliers:** assess proximity, capability, quality systems, and financial health. Run readiness audits before go-live.
6. **Integrate systems:** connect MES, ERP, WMS, and supplier systems. Test message flows and error handling end to end.
7. **Pilot:** start with a limited part family, with extra buffer and daily review, then reduce buffers as performance proves out.
8. **Scale and govern:** extend to more parts and suppliers, and institute KPI reviews and escalation rules.
9. **Improve continuously:** use kaizen to reduce lead times, loop sizes, and variability, and keep each buffer reduction deliberate and measured.

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| Sequence mismatch at line-side | Wrong rack loading order, mislabeled rack, scan skipped | Dual scan checks, rack position labels, supplier poka-yoke |
| Late or missed delivery | Traffic, breakdown, dock congestion, unrealistic schedule | Time-window management, contingency routes, buffer time |
| Frequent resequencing | Paint rework, shop floor changes, unstable schedule | Resequencing buffer, later sequence lock, root cause on rework |
| Supplier cannot meet call-off | Insufficient capacity, long upstream lead time | Capacity review, Tier 2 visibility, flex agreements |
| Kanban cards lost or inflated | Poor discipline, unclear ownership | Card audits, e-Kanban, clear loop ownership |
| Growing expedite cost | Forecast error, unstable plan, thin buffer | Demand sharing, targeted safety stock, planning review |
| Data latency or message errors | Interface failures, batch-based exchange | Event-driven messaging, monitoring, acknowledgments |
| Defect found after sequencing | Weak supplier quality control | End-of-line checks, traceability, quick replacement builds |

### Applications Beyond Automotive

- **Heavy trucks and equipment:** JIS for cabs, axles, and engines with many configurations.
- **Electronics and build-to-order computing:** JIT delivery of components against configured orders.
- **Appliances and furniture:** JIT for high-volume parts, JIS for variants such as finishes and fittings.
- **Retail and distribution:** JIT replenishment through cross-docking and frequent small shipments.
- **Healthcare:** stockless or JIT supply programs to wards and operating rooms, with the added need to protect critical items.
- **Construction:** just-in-time delivery of materials to the site to limit storage and handling.
- **Aerospace:** low-rate, high-value production uses JIT selectively, with more buffering for long-lead items.
- **Food and pharmaceuticals:** shelf life, cold chain, and regulatory traceability limit how aggressive JIT can be.

### Emerging Practices

- **Event-driven integration:** publishing call-offs, scans, and shipment events to shared streams so all tiers see current state.
- **Industry data spaces:** initiatives such as Catena-X aim to enable secure data sharing across automotive tiers for visibility and traceability [Inference: adoption and capabilities vary by participant].
- **Real-time tracking:** RFID, IoT sensors, and GPS to monitor racks, trucks, and inventory continuously.
- **Digital twins and simulation:** models of the supply network to test buffer levels, routes, and disruption scenarios before changing live operations.
- **AI-assisted planning:** forecasting, sequence optimization, and anomaly detection. Benefits depend on data quality and process integration [Speculation: results differ widely by implementation].
- **Autonomous material movement:** AGVs and robots for line-side replenishment.
- **Resilience-oriented JIT:** retaining flow discipline while adding visibility, regional redundancy, and strategic buffers for critical items.

**Conclusion**

JIT and JIS supply align material flow with the pace and order of production, replacing inventory buffers with information, discipline, and tight logistics. JIT governs most parts through kanban and scheduled deliveries. JIS handles high-variant, bulky, or valuable modules by delivering them in exact build order, usually from a Tier 1 supplier or a sequencing center near the OEM. Tiered networks succeed when each tier's replenishment mode fits its lead time, demand signals are shared across tiers, and the contracts, systems, and quality controls support the frozen windows involved. Because lean flow lowers tolerance for disruption, resilient programs combine JIT and JIS with visibility, targeted buffers, and recovery planning.

**Related Topics**

- Kanban Loop Design and Card Calculation
- Heijunka and Production Leveling
- Bullwhip Effect and Demand Signal Distortion
- Vendor-Managed Inventory and Consignment Models
- Milk Run Routing and Cross-Dock Design
- Supplier Parks and Modular Consortium Models
- EDI, VDA, and Event-Driven Supply Chain Integration
- Customer Order Decoupling Point and Postponement
- Supply Chain Risk Mapping and Multi-Tier Visibility
- Time-to-Recover and Time-to-Survive Analysis
- Inventory Policy Optimization and Safety Stock
- Supplier Quality Management and PPAP