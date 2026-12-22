## Service Parts and Aftermarket Networks


### Overview

A hospital's MRI scanner stops at 2 a.m. because a cooling pump has failed. The pump is a low-volume part that perhaps a few dozen units worldwide need each year. The hospital loses revenue and delays patient care for every hour the scanner is down. Whether a replacement pump can reach the site in four hours or four days depends on how the manufacturer's **service parts network** is designed.

A service parts and aftermarket network is the set of facilities, inventories, transport links, repair capabilities, contracts, and partner tiers that keep products working after the sale. It differs from a production or finished-goods network in demand pattern, service-level logic, lifecycle length, and the need to move failed items back through the network for repair.

**Key Points**

- Service parts demand is triggered by **failures and maintenance events** on an installed base, not by consumer purchasing.
- The cost of a stockout is often the customer's **downtime**, so service levels are tied to criticality and response time rather than a single fill-rate target.
- Networks are **multi-echelon**, with deep pooled stock upstream and fast-moving stock close to the customer. Repairable items also form a **closed loop** back through repair depots.
- The product lifecycle drives planning, from initial provisioning through supersession and last-time buys to end of service life.

---

### Prerequisites

We need these four ideas first, because every later design decision in service parts networks is built from them.

| Prerequisite | Why we need it first | Concise refresher |
| --- | --- | --- |
| **Echelon (tier)** | Service networks are defined by layers of stocking points. | An echelon is one stage in the stocking hierarchy, for example a central warehouse feeding regional warehouses that feed local sites. |
| **Service level / fill rate** | Every inventory trade-off is measured against a service target. | Fill rate is the fraction of requested units supplied immediately from stock. |
| **Safety stock and pooling** | Consolidating stock lowers total inventory, but at the cost of distance. | Safety stock buffers demand and lead-time uncertainty. Pooling combines the uncertainty of several locations so that it partly cancels out. |
| **Poisson (count) demand** | Slow-moving parts are modeled as random event counts, not smooth averages. | For a Poisson-distributed count, the variance equals the mean. It models rare, independent events such as part failures. |

**Checkpoint (answer before continuing)**

1. If a part is demanded 0, 0, 3, 0, 0, 1 units in six months, why would a simple moving average mislead a planner?
2. Why does holding stock in one central location usually need less total safety stock than holding it in ten locations?

Both questions are answered in the sections that follow.

---

### Core Definitions and Taxonomy

#### Key Terms

- **Installed base:** the population of products currently in the field that may need service. Every unit has a serial number, configuration, location, age, and contract or warranty status.
- **Service parts (spare parts):** items stocked to repair or maintain installed-base products.
- **Aftermarket:** all commercial activity after the original sale, including parts, repair, maintenance, upgrades, and consumables. It includes the OEM's own channels and independent ones.
- **OEM (Original Equipment Manufacturer):** the company that designed and sold the product.
- **IAM (Independent Aftermarket):** non-OEM suppliers and service firms that sell compatible parts or repair services.
- **Downtime:** the period during which the customer's equipment cannot perform its function.

#### Part Classes

| Class | Definition | Typical Examples | Planning Implication |
| --- | --- | --- | --- |
| **Consumable (expendable)** | Replaced, then discarded, so there is no return flow | Filters, seals, fasteners, fluids | Standard replenishment; forecasting by usage or schedule |
| **Repairable (rotable)** | High-value item that is repaired and returned to stock | Circuit boards, pumps, avionics units | Closed-loop planning with repair turnaround time and condemnation rates |
| **LRU (Line-Replaceable Unit)** | Module swapped at the point of use | Printer engine module, network card | Stocked forward so first-visit repair is possible |
| **SRU (Shop-Replaceable Unit)** | Sub-component repaired or swapped at a repair shop | Chip, sensor within an LRU | Stocked at depots, not at customer sites |
| **Kit** | Bundle of parts for a defined maintenance event | Annual service kit | Demand follows the maintenance schedule |

#### Criticality Classes (VED)

A common maintenance-spares scheme classifies parts as **Vital** (equipment stops or safety is at risk), **Essential** (performance degrades), or **Desirable** (little operational impact). It is usually combined with value-based (ABC) and demand-variability (XYZ) segmentation to assign stocking rules.

---

### How Service Supply Chains Differ from Production Chains

| Dimension | Production / Finished-Goods Chain | Service Parts Chain |
| --- | --- | --- |
| Demand driver | Orders, promotions, seasonality | Failures, scheduled maintenance, installed-base age |
| Demand pattern | Relatively continuous | Intermittent, often lumpy, with many zero-demand periods |
| SKU count | Number of products | Typically far more, because each product contains many replaceable parts |
| Service-level logic | Cost-balanced fill rate | Driven by downtime cost, criticality, and contractual response time |
| Lifecycle | Ends at product end-of-life | Continues for years, sometimes decades, after production ends |
| Returns | Exception flow | Core flow for repairables |
| Inventory economics | Higher turns, cycle stock dominant | Low turns, insurance stock dominant |
| Supplier relationship | Active production supplier | Supplier may discontinue the part, forcing last-time buys or redesign |

Ranges for the quantities in this table (SKU counts, turns, margins) vary widely by industry and company, so no universal figure is given. Industry commentary often reports that aftermarket margins exceed new-equipment margins [Unverified], and the magnitude varies by sector.

---

### Network Architecture

#### The Echelon Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="100%" role="img" aria-labelledby="svgt svgd">
<title id="svgt">Service Parts Echelon Network (svg_diagram)</title>
<desc id="svgd">Five stocking echelons from suppliers to customer-site stock, with a closed repair loop returning through a repair depot.</desc>
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Service Parts Echelon Network (svg_diagram)</text>
<rect x="10" y="50" width="140" height="100" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="80" y="82" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Suppliers</text>
<text x="80" y="102" text-anchor="middle" font-size="11" fill="currentColor">Tier-1, Tier-2,</text>
<text x="80" y="118" text-anchor="middle" font-size="11" fill="currentColor">repair vendors</text>
<rect x="172" y="50" width="140" height="100" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="242" y="82" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Central DC (CDC)</text>
<text x="242" y="102" text-anchor="middle" font-size="11" fill="currentColor">Deep pooled stock</text>
<text x="242" y="118" text-anchor="middle" font-size="11" fill="currentColor">slow, critical parts</text>
<rect x="334" y="50" width="140" height="100" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="404" y="82" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Regional DC (RDC)</text>
<text x="404" y="102" text-anchor="middle" font-size="11" fill="currentColor">Mid-depth stock</text>
<text x="404" y="118" text-anchor="middle" font-size="11" fill="currentColor">next-day coverage</text>
<rect x="496" y="50" width="140" height="100" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="566" y="82" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Forward Stocking</text>
<text x="566" y="98" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Location (FSL)</text>
<text x="566" y="118" text-anchor="middle" font-size="11" fill="currentColor">fast movers, hours SLA</text>
<rect x="658" y="50" width="140" height="100" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="728" y="82" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Trunk / Customer</text>
<text x="728" y="98" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Site Stock</text>
<text x="728" y="118" text-anchor="middle" font-size="11" fill="currentColor">first-visit fix</text>
<line x1="150" y1="100" x2="170" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="312" y1="100" x2="332" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="474" y1="100" x2="494" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="636" y1="100" x2="656" y2="100" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="300" y="225" width="170" height="60" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="385" y="250" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Repair Depot</text>
<text x="385" y="268" text-anchor="middle" font-size="11" fill="currentColor">test, repair, certify</text>
<path d="M 728 150 L 728 255 L 472 255" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="600" y="246" text-anchor="middle" font-size="11" fill="currentColor">failed units / cores</text>
<path d="M 300 255 L 242 255 L 242 152" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="232" y="205" text-anchor="end" font-size="11" fill="currentColor">repaired units</text>
<line x1="12" y1="310" x2="796" y2="310" stroke="currentColor" stroke-width="1.2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="12" y="302" font-size="11" fill="currentColor">Fewer locations, more pooling</text>
<text x="796" y="302" text-anchor="end" font-size="11" fill="currentColor">More locations, faster response</text>
</svg>

**Role of each echelon**

| Echelon | Primary Role | Typical Stock Profile |
| --- | --- | --- |
| Supplier tier | Production and post-production supply; contract repair | Tier-1 suppliers often serve both production and aftermarket |
| Central DC (CDC) | Strategic pool, with the broadest range and deepest stock | Slow-moving, high-value, critical parts |
| Regional DC (RDC) | Next-day regional coverage | Medium-velocity parts |
| Forward Stocking Location (FSL) | Hours-level response near concentrations of customers | Fast movers and critical parts with short-SLA exposure |
| Trunk stock (vehicle stock) | Parts carried by the field technician | High-probability repair parts, to raise first-visit fix |
| Customer-site / consigned stock | Parts held at the customer's premises, owned by the OEM until used | Critical spares where downtime is intolerable |
| Repair depot | Repairs and tests repairables | Cores awaiting repair, repaired units pending release |

Other nodes appear in specific industries:

- **Dealer / distributor stock** in automotive and agricultural equipment.
- **Pooled or shared inventory** among airlines or operators.
- **Third-party logistics (3PL) forward stocking facilities** near air hubs.
- **Bonded or free-trade-zone hubs** for cross-border service parts, where customs treatment varies by jurisdiction.

#### The Fulfillment Waterfall

When a failure is reported, the request is satisfied from the nearest feasible source that meets the SLA. This "waterfall" routing logic is a core capability of service parts order management:

```mermaid
flowchart TD
    A["Failure reported and diagnosed"] --> B{"Part on technician trunk stock?"}
    B -- "Yes" --> C["Repair on first visit"]
    B -- "No" --> D{"Part at an FSL within SLA reach?"}
    D -- "Yes" --> E["Dispatch from FSL"]
    D -- "No" --> F{"Part at RDC and next-day acceptable?"}
    F -- "Yes" --> G["Ship from RDC"]
    F -- "No" --> H{"Part at CDC?"}
    H -- "Yes" --> I["Expedite from CDC by premium transport"]
    H -- "No" --> J["Emergency options: supplier expedite, cannibalization, loaner unit"]
    E --> K["Schedule technician visit"]
    G --> K
    I --> K
    J --> K
```

Real systems also weigh cost, so a slightly slower source may be chosen if the SLA is still met. Routing logic is configured differently in each order-management or service-parts-planning tool.

---

### Network Design Decisions

#### Pooling and the Square Root Law

Consolidating stock reduces total safety stock because demand variations at different locations partly offset each other. Under the standard assumptions (independent, identically distributed demand at each location, equal lead times, equal service level, normal approximation), total safety stock scales with the **square root of the number of locations**:

$$\frac{SS_{\text{consolidated}}}{SS_{\text{decentralized}}} = \frac{1}{\sqrt{n}}$$

where $n$ is the number of locations consolidated into one.

**Example**

Nine regional locations each face lead-time demand with standard deviation $\sigma = 30$ units. The target is a 95% cycle service level, so $z \approx 1.65$.

- Decentralized: $9 \times 1.65 \times 30 = 445.5$ units of safety stock in total.
- Consolidated: combined $\sigma = \sqrt{9} \times 30 = 90$, so safety stock is $1.65 \times 90 = 148.5$ units.
- Ratio: $148.5 / 445.5 = 1/3 = 1/\sqrt{9}$.

**Limits of the rule** [Inference, based on standard theory]

- Positive correlation of demand across locations weakens the pooling benefit.
- Slow-moving parts with intermittent demand are not well approximated by a normal distribution, so Poisson-based methods (see Inventory Policy) are preferred.
- Consolidation lengthens delivery distance, which can violate response-time SLAs and raises transport cost.

#### Coverage Models for Locating Stocking Points

The **Location Set Covering Problem (LSCP)** finds the cheapest set of facilities such that every customer zone can be reached within a time limit $T$.

Let $y_j \in \{0,1\}$ indicate whether candidate site $j$ is opened, $f_j$ be its fixed cost, and $N_i = \{j : t_{ij} \le T\}$ be the sites that can reach zone $i$ within $T$:

$$\min \sum_{j} f_j y_j \quad \text{subject to} \quad \sum_{j \in N_i} y_j \ge 1 \;\; \forall i$$

The **Maximal Covering Location Problem (MCLP)** is the budget-constrained variant. It opens at most $p$ facilities and maximizes the demand covered within $T$.

**Example**

Four customer zones A, B, C, D and four candidate sites, each with the zones it reaches within the SLA window:

| Candidate Site | Zones Reached |
| --- | --- |
| X | A, B |
| Y | B, C |
| Z | C, D |
| W | A, D |

Opening X and Z covers A, B, C, D with two sites. No single site covers all four zones, so two is the minimum.

#### Stock-Forward Break-Even

Stocking a part near the customer saves premium transport but costs holding expense. For a single unit, a simple break-even usage rate is:

$$d^{*} = \frac{h \cdot c}{\Delta t}$$

where $h$ is the annual holding-cost rate, $c$ is the unit cost, and $\Delta t$ is the extra transport cost per use of fulfilling from upstream rather than from the forward location.

**Example**

- Unit cost $800 and holding rate 20\% give annual holding cost $160 per unit.
- Premium air from the central site costs $120 per shipment, while ground from the forward site costs $15, so $\Delta t = \$105$.
- $d^{*} = 160 / 105 \approx 1.52$ uses per year.

If expected usage at that location exceeds about 1.5 uses a year, stocking forward is cheaper on transport grounds alone. The model ignores customer downtime cost, which lowers the break-even further, and it ignores pooling effects on multi-unit stock levels.

#### Total Cost View

Network designs are compared on total cost, with a service constraint or a penalty for shortfalls:

$$C = hI + c_tT + \pi B + F$$

- $I$: average inventory investment
- $T$: transport volume, with $c_t$ the cost per unit moved (including premium modes)
- $B$: backorders or downtime hours, with $\pi$ the penalty per unit
- $F$: facility and handling fixed costs

---

### Demand Characterization and Forecasting

#### Intermittent Demand

**Intermittent demand** has many periods with zero demand, followed by occasional positive demand. A part with monthly demand 0, 0, 3, 0, 0, 0, 1, 0, 0, 2, 0, 4 has an average of about 0.83 per month, but no month actually looks like the average. A moving average therefore tells the planner little about when stock is needed.

**Syntetos-Boylan classification** uses two statistics:

- **ADI** (average demand interval): average number of periods between non-zero demands.
- **CV²**: squared coefficient of variation of the non-zero demand sizes.

The commonly cited cut-offs are ADI = 1.32 and CV² = 0.49:

|  | CV² < 0.49 | CV² ≥ 0.49 |
| --- | --- | --- |
| **ADI < 1.32** | Smooth | Erratic |
| **ADI ≥ 1.32** | Intermittent | Lumpy |

#### Installed-Base-Driven Demand

When a reliable failure model exists, demand can be derived from the installed base rather than from past sales alone:

$$\lambda = N \cdot u \cdot \frac{q}{MTBF} \cdot k$$

- $N$: number of installed units
- $u$: annual operating hours per unit
- $q$: quantity of this part per unit
- $MTBF$: mean time between failures of the part, in operating hours (constant failure rate assumed)
- $k \ge 1$: removal factor accounting for **no-fault-found (NFF)** events, where parts are removed that are not truly failed

**Example**

- $N = 5000$, $u = 2000$ h/year, $q = 1$, $MTBF = 20{,}000$ h, $k = 1.2$.
- Expected failures: $5000 \times 2000 / 20000 = 500$ per year.
- Expected removals: $500 \times 1.2 = 600$ per year, about 50 per month.

If wear-out dominates, a constant failure rate is inappropriate. A Weibull model $F(t) = 1 - e^{-(t/\eta)^{\beta}}$ with $\beta > 1$ represents increasing failure rate with age, so demand rises as the installed base ages and then declines as units retire.

#### Croston's Method and Variants

Croston's method (1972) forecasts the demand size and the demand interval separately. Let $\alpha$ be the smoothing constant, $x_t$ the observed demand when positive, and $q$ the number of periods since the last demand. When a non-zero demand occurs:

$$z_t = \alpha x_t + (1-\alpha) z_{t-1}$$



$$p_t = \alpha q + (1-\alpha) p_{t-1}$$

and the forecast per period is:

$$\hat{y}_t = \frac{z_t}{p_t}$$

When demand is zero, $z$ and $p$ are unchanged. The **Syntetos-Boylan Approximation (SBA)** corrects the known positive bias of the original by multiplying the forecast by $(1 - \alpha/2)$.

**Example**

- Current estimates: $z = 2$, $p = 3$, $\alpha = 0.1$.
- A demand of size 4 arrives after an interval of 2 periods:
  - $z = 0.1 \times 4 + 0.9 \times 2 = 2.2$
  - $p = 0.1 \times 2 + 0.9 \times 3 = 2.9$
  - Croston forecast: $2.2 / 2.9 \approx 0.7586$ per period
  - SBA forecast: $0.7586 \times 0.95 \approx 0.7207$ per period

```python
def croston(demand, alpha=0.1, sba=False):
    z = p = None
    q = 1
    out = []
    for d in demand:
        if z is None:                      # initialise at first non-zero demand
            if d > 0:
                z, p, q = float(d), float(q), 1
                out.append(z / p * ((1 - alpha / 2) if sba else 1))
            else:
                q += 1
                out.append(0.0)
            continue
        if d > 0:
            z = alpha * d + (1 - alpha) * z
            p = alpha * q + (1 - alpha) * p
            q = 1
        else:
            q += 1
        out.append(z / p * ((1 - alpha / 2) if sba else 1))
    return out

series = [0, 0, 3, 0, 0, 0, 1, 0, 0, 2, 0, 4]
print([round(f, 3) for f in croston(series)])
print([round(f, 3) for f in croston(series, sba=True)])
```

**Output**



```
[0.0, 0.0, 1.0, 1.0, 1.0, 1.0, 0.903, 0.903, 0.903, 0.88, 0.88, 0.955]
[0.0, 0.0, 0.95, 0.95, 0.95, 0.95, 0.858, 0.858, 0.858, 0.836, 0.836, 0.908]
```

Initialization conventions differ between software implementations, so results may vary from tool to tool. Point forecasts are only one input, because inventory decisions require the full demand distribution during lead time.

**Checkpoint**

1. Why does Croston's method update only when demand occurs?
2. If the installed base is shrinking, why might a history-only forecast overstate future demand?

---

### Inventory Policy for Service Parts

#### One-for-One Base-Stock and the Poisson Model

For slow-moving parts, orders are typically placed **one-for-one**: each unit consumed triggers a replenishment order, so stock is held at a fixed **base-stock level** $S$ (inventory on hand plus on order, less backorders). If demand is Poisson with rate $\lambda$ and replenishment lead time is $L$, the number of units in the replenishment pipeline in steady state is Poisson with mean:

$$\mu = \lambda L$$

(This holds when replenishment time is independent of stock level, a property related to Palm's theorem.) Two key measures follow:

$$\text{Fill rate} = P(X \le S-1) \qquad EBO(S) = \sum_{x=S+1}^{\infty} (x-S)\,P(X=x)$$

where $X \sim \text{Poisson}(\mu)$ and $EBO$ is the **expected number of backorders** at a random point in time.

**Example**

Mean pipeline $\mu = 3$ (for instance, $\lambda = 2$ failures per month and a 1.5-month repair-and-resupply cycle):

| Base stock $S$ | Cumulative $P(X \le S-1)$ | $EBO(S)$ | Reduction from previous $S$ |
| --- | --- | --- | --- |
| 3 | 0.4232 | 0.672 | n/a |
| 4 | 0.6472 | 0.319 | 0.353 |
| 5 | 0.8153 | 0.135 | 0.184 |
| 6 | 0.9161 | 0.051 | 0.084 |
| 7 | 0.9665 | 0.017 | 0.034 |

To reach a 95% fill rate, $S = 7$ is needed, since $S = 6$ gives only about 91.6%. Each additional unit buys a smaller reduction in backorders, so there are diminishing returns. The EBO values can be reproduced with:

```python
import math

def poisson_pmf(k, mu):
    return math.exp(-mu) * mu**k / math.factorial(k)

def ebo(s, mu, kmax=80):
    return sum((x - s) * poisson_pmf(x, mu) for x in range(s + 1, kmax + 1))

for s in range(3, 8):
    print(s, round(ebo(s, 3.0), 3))
```

**Output**



```
3 0.672
4 0.319
5 0.135
6 0.051
7 0.017
```

#### Multi-Echelon Inventory Optimization and METRIC

**Multi-Echelon Inventory Optimization (MEIO)** sets stock levels at all echelons jointly, instead of optimizing each location in isolation. The classic reference model is **METRIC** (Multi-Echelon Technique for Recoverable Item Control, Sherbrooke, 1968), designed for repairable items in a depot-and-bases structure.

Its central idea is that a field location's effective resupply time depends on whether the upstream depot has stock:

- Depot demand rate: $\lambda_0 = \sum_j \lambda_j$, the sum of field-location demand rates.
- Expected depot delay per request: $\delta = \dfrac{EBO_0(s_0)}{\lambda_0}$, where $EBO_0$ is the depot's expected backorders for its own pipeline (mean $\lambda_0 \times$ repair time).
- Field-location pipeline mean: $\mu_j = \lambda_j (O_j + \delta)$, where $O_j$ is the depot-to-location transit time.

METRIC uses a mean-value approximation of the depot delay. Commercial MEIO engines differ in how they extend this basic structure (multi-indenture, demand variability, budget constraints), and their outputs vary by vendor and configuration.

#### Segmentation Matrix for Stocking Policy

| Segment | Typical Policy [Inference, general practice] |
| --- | --- |
| Fast-moving, any criticality | Stock forward at FSL/RDC; min/max or base-stock with regular replenishment |
| Slow-moving, vital | Stock centrally, with possibly one forward copy near large installed-base clusters; premium transport on demand |
| Slow-moving, desirable | Central stock or drop-ship from supplier on demand |
| Very low-volume, high-value | Pooled or shared stock, no stock, or build-to-order; consider repair-on-demand |

#### Operational Availability

For equipment owners, the outcome that matters is **operational availability**:

$$A_o = \frac{MTBM}{MTBM + MDT}$$

where $MTBM$ is the mean time between maintenance and $MDT$ is the mean downtime, which includes logistics delay (waiting for parts) as well as repair time. For example, $MTBM = 500$ h and $MDT = 50$ h give $A_o = 500/550 \approx 0.909$. Reducing parts-delay time raises $A_o$ even when repair time is unchanged.

---

### Repairables and Closed-Loop Flows

Repairable items circulate: a failed unit is returned, repaired, and restocked, so the network manages a population of units rather than a stream of consumed ones.

```mermaid
flowchart LR
    C["Customer site: failed unit"] --> R["Core return / RMA"]
    R --> T["Triage and grading"]
    T -->|"Repairable"| D["Depot repair"]
    T -->|"Beyond economic repair"| S["Scrap, recycle, harvest components"]
    D --> Q["Test and certification"]
    Q --> SS["Serviceable stock"]
    SS --> F["Forward stocking locations"]
    F --> C
    S --> P["Replenishment buy from supplier"]
    P --> SS
```

**Key Concepts**

- **Core (core return):** the failed unit returned in exchange for a replacement. A **core charge** or deposit is often billed until the core arrives.
- **Advance exchange:** the replacement ships before the failed unit is received, which shortens downtime but exposes the OEM to non-return risk.
- **RMA (Return Merchandise Authorization):** the identifier that authorizes and tracks a return.
- **Repair turnaround time (TAT):** time from receipt of the failed unit to the unit being serviceable again. It drives the pipeline size: $\text{pipeline} = \lambda \times (\text{transport} + \text{queue} + \text{repair time})$.
- **BER (Beyond Economic Repair) or condemnation rate:** the fraction of returned units scrapped. With BER rate $b$, the network must buy about $b\lambda$ new units per unit time to maintain the population.
- **Disposition options:** repair, refurbish, cannibalize (take parts from one unit to fix another), harvest components, recycle, or scrap.
- **Grading:** classification of returned items (for example grades A/B/C) that determines the disposition path.

**Example**

A depot handles 600 returned units a year with a BER rate of 10%. About 60 units a year must be replaced by new purchases (or harvested components) to keep the serviceable-plus-pipeline population constant.

---

### Lifecycle Management

#### Phases

| Phase | Planning Challenge |
| --- | --- |
| **Initial provisioning** | Stock before field failure data exists; use design reliability estimates, similar-product history, and installed-base ramp |
| **Growth and maturity** | Demand follows installed base and ageing; forecasting and MEIO dominate |
| **Decline / end-of-production** | Suppliers may stop making parts; plan last-time buys or redesign |
| **End of service life (EOSL)** | Contractual end of support; wind-down inventory and offer replacement or upgrade paths |

#### Supersession

A **part supersession** occurs when a newer part number replaces an older one that is functionally compatible (fit, form, function). Chains can form: A is superseded by B, then B by C. Key rules:

- Aggregate demand history across the supersession chain, or the forecast of the old part will collapse while the new one lacks history.
- Track **interchangeability** as one-way (new replaces old but not vice versa) or two-way, since this determines which stock can cover which requests.
- Use effective dates and serial-number ranges where the change applies only to units built after some point.

#### Last-Time Buy (LTB) Sizing

When a supplier ends production, the OEM buys once to cover the remaining service horizon. This is a **newsvendor problem**. Let $C_u$ be the cost of each unit short and $C_o$ the net cost of each unit left over (purchase cost less salvage value). The optimal quantile is the **critical ratio**:

$$CR = \frac{C_u}{C_u + C_o}$$

**Example**

- Expected failures over the remaining five years: $120 + 100 + 80 + 60 + 40 = 400$ units, treated as Poisson with mean 400 (standard deviation $\approx 20$ under a normal approximation).
- Shortage cost $C_u = \$900$ (redesign, expedited sourcing, or lost contract performance) and overage cost $C_o = \$100$, so $CR = 900/1000 = 0.9$ and $z \approx 1.2816$.
- Buy quantity $\approx 400 + 1.2816 \times 20 \approx 426$ units.

Real LTB decisions also account for uncertainty in the installed-base forecast, storage and ageing risk for the parts, and the option to redesign or substitute.

#### Obsolescence and Excess

- **E&O (excess and obsolete) inventory:** stock exceeding foreseeable demand. Disposition options include selling to independent aftermarket buyers, returning to the vendor, reusing in other products, price reductions, donation, or scrapping. Accounting treatment (write-downs) varies by jurisdiction and policy.
- **DMSMS (Diminishing Manufacturing Sources and Material Shortages):** the term used in defense and aerospace for the obsolescence-management discipline, covering monitoring, mitigation planning, and redesign.
- **Additive manufacturing (3D printing) for spare parts:** an active area of exploration for on-demand production of low-volume parts. Economic and qualification viability varies by part, material, and regulatory context [Unverified].

---

### Aftermarket Channel Structures and Tiers

#### Channel Patterns

| Channel | Structure | Notes |
| --- | --- | --- |
| **OEM direct** | OEM-owned depots and field service force serve end customers | Maximum control; capital-intensive |
| **Authorized dealer / distributor network** | OEM → distributor → dealer → customer | Common in automotive, agricultural, and construction equipment; dealers hold local stock |
| **Traditional independent aftermarket (automotive)** | Manufacturer → warehouse distributor → jobber/retailer → installer or do-it-yourself consumer | Multi-step distribution; consolidation and e-commerce are shortening the chain in many markets |
| **Third-party maintenance (TPM) / MRO providers** | Independent firms repair and maintain equipment, buying parts from OEM or IAM | Common in IT hardware and aviation (Maintenance, Repair, Overhaul) |
| **Online marketplaces** | Direct-to-consumer or direct-to-business sales | Raises counterfeit and gray-market risks; requires authenticity controls |

#### Supplier-Tier Interactions

Service parts networks extend the supplier tier structure into the aftermarket:

- **Dual-role suppliers:** a Tier-1 supplier may supply the OEM's production line and also sell the same component (or a branded equivalent) into aftermarket channels. Packaging, pricing, forecast cadence, and quality documentation often differ between the two flows.
- **Post-production support agreements:** contracts in which suppliers commit to supply parts, repair services, or documentation for a defined period after production ends. They set price schedules, lead times, minimum-order terms, and last-time-buy notice periods.
- **Allocation during shortages:** when supply is scarce, the OEM needs rules for allocating parts between production and service demand, and between customers with different contractual priority.
- **Traceability and authenticity:** aviation requires documented part provenance and certification. For example, FAA PMA (Parts Manufacturer Approval) parts are non-OEM parts approved for use under US aviation rules. Other sectors rely on serialization and authorized-channel programs to combat counterfeits.
- **Regulatory context:** right-to-repair legislation and block-exemption rules shape which parts, tools, and diagnostic data independent providers can access. These frameworks differ by jurisdiction and sector, so verify the current rules locally.

---

### Service Contracts and Business Models

| Model | Description | Network Implication |
| --- | --- | --- |
| **Break-fix / time and materials** | Customer pays per repair event | Variable demand; service levels often best effort |
| **Preventive maintenance contract** | Scheduled visits and part replacement | Predictable, kit-based demand |
| **SLA-based support** | Contractual response or restoration times (for example a 4-hour response) | Response time sets forward stocking requirements |
| **Performance-based / outcome-based contract** | Payment tied to uptime or availability, such as performance-based logistics in defense or power-by-the-hour in aviation | OEM bears inventory risk and optimizes network for availability |
| **Pay-per-use / servitization** | Customer pays for output, while the provider retains ownership | Provider's incentive shifts toward reliability and efficient maintenance |

The SLA structure, together with the installed-base geography, is the main input to network design. Contracts with short response windows for large installed-base clusters justify forward stock. Contracts with relaxed windows can be served from central or regional pools.

---

### Transportation and Time-Definite Logistics

- **Modes:** ground, next-day and same-day courier, next-flight-out (NFO) air, and dedicated or hot-shot delivery for critical cases.
- **Order cut-off times:** the latest time an order can be placed for same-day or next-day dispatch. Cut-off design affects effective SLA coverage.
- **Hub-based stocking:** locating forward stock near air or courier hubs extends the overnight cut-off and widens the reachable customer set.
- **Cost versus inventory trade-off:** premium transport can substitute for forward inventory when part value and usage are low. Forward stock wins when usage is higher or downtime cost is high (see Stock-Forward Break-Even).
- **Cross-border considerations:** customs clearance, bonded warehousing, and temporary-import rules for repairables returned to the manufacturer can add lead time.

---

### Field Service Interface

- **First-Time Fix Rate (FTFR):** the fraction of jobs completed on the first visit. Parts availability on the technician's vehicle is a major driver.
- **Trunk stock replenishment:** technicians' vehicle stock is typically managed with min/max levels and replenished from an FSL or RDC after each job or on a schedule.
- **Parts recommendation:** diagnostic data or historical job records can suggest which parts to bring to a visit. The effectiveness of such analytics depends on data quality and has been claimed to improve first-visit fix rates [Unverified].
- **Kitting for scheduled jobs:** parts for planned maintenance are pulled and packaged before the visit.
- **Customer self-service:** pick-up lockers, customer-replaceable units (CRUs), and mailed replacements can reduce technician visits for simple parts.

---

### Data and Systems Architecture

#### Key Master Data

- **Part master:** class (consumable, repairable), criticality, unit cost, lifecycle stage.
- **Service BOM (as-maintained structure):** which parts a given serial-numbered unit contains, which can differ from the original design BOM after repairs and upgrades.
- **Installed base records:** serial number, configuration, location, install date, warranty and contract status.
- **Supersession and interchangeability tables.**
- **Location hierarchy:** which stocking points replenish which others.
- **Failure and removal history:** supports MTBF estimation and NFF analysis.

#### System Landscape

| System | Function |
| --- | --- |
| ERP | Orders, inventory valuation, purchasing |
| Service parts planning / MEIO | Forecasting and stock-level optimization |
| Field service management (FSM) | Scheduling, dispatch, work orders, technician stock |
| WMS / TMS | Warehouse operations and transport execution |
| Depot repair system | Core receipt, repair routing, test results |
| PLM | Engineering changes feeding supersession and service BOMs |
| IoT / telemetry platform | Condition data to trigger predictive maintenance demand |

#### Illustrative Schema

```sql
-- PostgreSQL-style; syntax varies by dialect
CREATE TABLE part (
  part_id          TEXT PRIMARY KEY,
  description      TEXT,
  part_class       TEXT CHECK (part_class IN ('CONSUMABLE','REPAIRABLE')),
  criticality      TEXT CHECK (criticality IN ('VITAL','ESSENTIAL','DESIRABLE')),
  unit_cost        NUMERIC(12,2),
  lifecycle_stage  TEXT
);

CREATE TABLE part_supersession (
  old_part_id        TEXT REFERENCES part(part_id),
  new_part_id        TEXT REFERENCES part(part_id),
  interchangeability TEXT CHECK (interchangeability IN ('ONE_WAY','TWO_WAY')),
  effective_date     DATE,
  PRIMARY KEY (old_part_id, new_part_id)
);

CREATE TABLE stocking_location (
  location_id        TEXT PRIMARY KEY,
  echelon            TEXT CHECK (echelon IN ('CDC','RDC','FSL','TRUNK','CUSTOMER_SITE','DEPOT')),
  parent_location_id TEXT REFERENCES stocking_location(location_id),
  region             TEXT
);

CREATE TABLE stock_policy (
  part_id        TEXT REFERENCES part(part_id),
  location_id    TEXT REFERENCES stocking_location(location_id),
  base_stock_qty INTEGER,
  PRIMARY KEY (part_id, location_id)
);

CREATE TABLE installed_unit (
  serial_no           TEXT PRIMARY KEY,
  model               TEXT,
  customer_id         TEXT,
  install_date        DATE,
  warranty_end        DATE,
  service_contract_id TEXT
);

CREATE TABLE work_order (
  work_order_id TEXT PRIMARY KEY,
  serial_no     TEXT REFERENCES installed_unit(serial_no),
  opened_at     TIMESTAMP,
  closed_at     TIMESTAMP,
  first_visit_fix BOOLEAN
);

CREATE TABLE work_order_part (
  work_order_id TEXT REFERENCES work_order(work_order_id),
  part_id       TEXT REFERENCES part(part_id),
  qty           INTEGER,
  PRIMARY KEY (work_order_id, part_id)
);
```

---

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| **Fill rate** | $\frac{\text{units supplied from stock on request}}{\text{units requested}}$ |
| **Parts availability at first visit** | Share of jobs where all required parts are on hand at the first visit |
| **First-time fix rate** | $\frac{\text{jobs completed on first visit}}{\text{total jobs}}$ |
| **SLA attainment** | Share of requests meeting the contractual response or restoration time |
| **Backorder rate and age** | Open backorders per period and days outstanding |
| **Repair turnaround time** | Days from core receipt to serviceable status |
| **Core return rate** | Share of exchanged units actually returned |
| **Inventory turns** | $\frac{\text{annual cost of goods sold}}{\text{average inventory value}}$, typically lower than in production chains, with ranges varying by industry |
| **E&O percentage** | Excess and obsolete stock as a share of total inventory value |
| **Cannibalization rate** | Share of repairs that use parts taken from other units |
| **Operational availability** | $A_o = MTBM / (MTBM + MDT)$ |

---

### Industry Patterns

These are general descriptions, and practices vary by company.

| Industry | Characteristic Features |
| --- | --- |
| **Automotive** | Large dealer networks, regional parts distribution centers, strong independent aftermarket, high SKU counts, supersession-heavy |
| **Aerospace and aviation** | Rotables pools, MRO providers, strict traceability and certification, availability-based contracts |
| **IT hardware / data center** | Short SLAs (hours), forward stocking at hubs, third-party maintenance providers, rapid product turnover |
| **Industrial machinery / heavy equipment** | Dealer stock, long product lives, installed-base ageing curves drive demand |
| **Medical devices** | Regulatory control over parts and repair, high downtime cost, field service engineers with specialized kits |
| **Defense** | Performance-based logistics, depot-level repair, DMSMS management, very long support horizons |

---

### Common Pitfalls

- **Using sales history as the sole demand signal:** ignores the installed base size, age, and failure physics.
- **Forecasting each part number separately across supersessions:** fragments demand history.
- **One service-level target for all parts:** over-invests in non-critical parts and under-protects vital ones.
- **Ignoring the repair pipeline:** repairable stock needs the pipeline plus buffer, and TAT variability can matter more than the average.
- **Treating NFF as true demand:** inflates stock and distorts failure estimates.
- **Optimizing locations independently:** produces redundant stock at multiple echelons. Joint (multi-echelon) optimization avoids this.
- **Neglecting end-of-life planning:** leads to costly emergency buys or write-offs.

---

### Conclusion

Service parts and aftermarket networks apply supply chain architecture to a different problem from the one production chains solve: intermittent, failure-driven demand, long lifecycles, high downtime cost, and closed repair loops. Good designs match the stocking echelon and policy for each part to its criticality and demand pattern, and extend supplier-tier agreements into post-production support. They also apply probability-based inventory methods and manage lifecycle events actively.

**Checkpoint Answers**

1. A moving average blurs a "mostly zero, occasionally positive" pattern into a small steady number, which hides the timing of demand spikes and underestimates the stock needed to cover them.
2. Demand variability at different locations partly cancels out when combined, so total safety stock grows only with the square root of the number of locations, not linearly.
3. Croston's method updates only when demand occurs because zero periods carry information about the interval between demands but not about demand size, so the interval estimate is updated using the count of periods since the last event.
4. If the installed base is shrinking, history reflects a larger past population, so a history-only forecast overstates future failures.

**Related Topics**

- Multi-echelon inventory optimization methods
- Spare parts classification (ABC, XYZ, VED)
- Reverse logistics and remanufacturing
- Predictive and condition-based maintenance replenishment
- Field service scheduling and dispatch
- Performance-based and outcome-based contracting
- Supplier post-production support agreements
- Additive manufacturing for spare parts
- Right-to-repair regulation and aftermarket access
- Bonded and free-trade-zone hubs for cross-border service parts