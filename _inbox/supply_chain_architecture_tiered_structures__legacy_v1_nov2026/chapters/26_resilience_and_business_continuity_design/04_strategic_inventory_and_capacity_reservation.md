## Strategic Inventory and Capacity Reservation


### Introduction and Scope

Strategic inventory and capacity reservation are the two main **pre-positioned resilience levers** in supply chain design. Both are paid for before a disruption occurs, so they are available when a disruption does occur.

- **Strategic inventory** buys *time*. Physical stock, held deliberately beyond normal operating needs, keeps downstream operations running while the supply network recovers.
- **Capacity reservation** buys *flow rate*. Contractual or physical claims on production, processing, or logistics capacity let supply be restored or surged faster than an open-market search would allow.

Together they shrink the gap between how long operations can survive without supply and how long supply takes to recover. In a tiered supply network, where the original equipment manufacturer (OEM) depends on Tier-1 suppliers, who depend on Tier-2 and Tier-3 suppliers, these levers must be placed at the right tier. Resilience at Tier-1 does not help if a sole-source Tier-3 material is the real bottleneck.

### Foundational Concepts

#### Tiered Supply Structure (Refresher)

A **tiered supply structure** organizes suppliers by their contractual distance from the focal firm. The focal firm (OEM or brand owner) contracts directly with Tier-1 suppliers, Tier-1 suppliers buy from Tier-2, and so on down to raw materials and commodities. Visibility, bargaining power, and contractual control usually decline with each tier, so the deepest bottlenecks are often the least visible.

#### Time-to-Survive and Time-to-Recover

Two metrics frame the whole discipline:

- **Time-to-Recover (TTR)**: the time a node (supplier site, lane, or facility) takes to return to full function after a disruption.
- **Time-to-Survive (TTS)**: the time the focal firm can keep matching demand after a node fails, given its buffers.

Disruption exposure exists when $TTR > TTS$. The **resilience gap** is:

$$G = \max(0,\; TTR - TTS)$$

Strategic inventory raises TTS directly. Capacity reservation lowers effective TTR, or substitutes for the failed node's output while it recovers.

#### Buffer Taxonomy

| Buffer type | Purpose | Sized against |
| --- | --- | --- |
| Cycle stock | Supports batch ordering | Order quantity |
| Safety stock | Absorbs normal demand and lead-time variability | Service level, variability |
| Pipeline stock | In-transit and in-process inventory | Lead time × demand |
| Strategic stock | Survives rare, high-impact disruptions | TTR of critical nodes |
| Critical spares | Keeps equipment running | Failure rate, repair lead time |
| Postponement stock | Semi-finished goods held at a commonality point | Product variety, demand mix |

### Strategic Inventory

#### What Makes Inventory "Strategic"

Inventory is strategic when it satisfies all of the following:

1. It is held for **disruption cover**, not routine variability.
2. It is **sized from a disruption scenario** (TTR distribution), not a service-level formula alone.
3. It is **governed separately**: release is authorized under defined triggers, not consumed by routine planning.
4. It is **positioned** at a chosen echelon, based on where it protects the most downstream value at the lowest holding cost.

#### Item Segmentation

Not every part deserves a strategic buffer. Segmenting on criticality and supply risk keeps carrying costs in check. The matrix below adapts the Kraljic approach.

| Segment | Criticality | Supply risk | Primary lever |
| --- | --- | --- | --- |
| Bottleneck | High | High | Strategic inventory + reserved capacity + second source |
| Strategic-leverage | High | Low | Safety stock; competitive sourcing |
| Non-critical-risky | Low | High | Standardize or substitute; modest buffer |
| Routine | Low | Low | Normal replenishment |

Useful supporting filters include ABC/XYZ classification (value and demand variability), single-source or concentrated-source flags, qualification lead time for alternates, shelf-life, and the margin and contractual penalty exposure of the end products that consume the item.

#### Positioning Across Echelons

Where the buffer sits matters as much as how big it is. Common positioning principles:

- **Hold at the highest-commonality point.** A part used in many end products is cheaper to buffer than many finished variants (risk pooling).
- **Hold downstream of the chokepoint.** Stock upstream of a failed node cannot flow past it.
- **Hold where value-add is lowest.** Raw or semi-finished stock carries less capital per unit than finished goods.
- **Hold close to demand when recovery time is dominated by logistics**, and near the source when the risk is a regional supply cut.
- **Decide who carries the cost.** Buffers at a supplier site are cheaper to the buyer on paper but are only as dependable as the contract and the supplier's financial health.

Established techniques for positioning include multi-echelon inventory optimization (MEIO, with guaranteed-service or stochastic-service models) and demand-driven MRP (DDMRP) strategic decoupling points.

#### Sizing Methods

**1. Statistical safety stock (baseline, not strategic).** With demand variability $\sigma_d$, lead time mean $L$, lead-time standard deviation $\sigma_L$, mean daily demand $\bar d$, and service factor $z$:

$$SS = z\sqrt{L\,\sigma_d^2 + \bar d^2\,\sigma_L^2}$$

**2. Scenario-based strategic stock.** Size from the recovery time of the specific disruption you are insuring against:

$$I_{strategic} = \bar d \times \left(TTR_{target} - TTS_{existing}\right) \times \phi$$

where $TTR_{target}$ is a chosen percentile of the TTR distribution (for example the 80th or 95th) and $\phi \in (0,1]$ is the fraction of demand you commit to protect (often prioritized customers or products).

**3. Economic framing with the critical fractile.** For a stocking decision with underage cost $C_u$ (lost margin per unit short) and overage cost $C_o$ (carrying cost per unit held through the horizon), the optimal quantity $Q^*$ satisfies:

$$F(Q^*) = \frac{C_u}{C_u + C_o}$$

where $F$ is the cumulative distribution of disruption-driven demand for the buffer.

**4. Tail-risk sizing.** Expected-value logic alone often under-justifies strategic stock because the loss is rare and large. Many programs size against a tail measure such as the Conditional Value at Risk of annual loss, $\text{CVaR}_{95}$, or against a policy rule (for example "survive the 95th-percentile outage for A-class bottleneck items"). Which rule is appropriate is a risk-appetite decision that varies by organization.

**Example: Safety Stock Calculation**

Mean demand $\bar d = 500$ units/day, $\sigma_d = 120$, $L = 14$ days, $\sigma_L = 3$ days, service level 97.5% ($z = 1.96$):

$$SS = 1.96\sqrt{14 \times 120^2 + 500^2 \times 3^2} = 1.96\sqrt{2{,}451{,}600} \approx 3{,}069 \text{ units}$$

This covers routine variability only. It is nowhere near enough to survive a multi-week sole-source outage, which is why a separate strategic layer is needed.

**Example: Does a Strategic Buffer Pay Off?**

A sole-source sub-tier material has an estimated TTR of 12 weeks (84 days). Daily demand is 500 units, unit cost $25, contribution margin $40 per unit, and the annual carrying rate is 20%.

- Proposed buffer: 60 days of cover = 30,000 units.
- Annual carrying cost: $30{,}000 \times 25 \times 0.20 = \$150{,}000$.
- Unmitigated loss for an 84-day outage: $84 \times 500 \times 40 = \$1{,}680{,}000$.
- Loss avoided by the buffer: $60 \times 500 \times 40 = \$1{,}200{,}000$.
- At an assumed 10% annual disruption probability, expected avoided loss is $120,000, which is *less* than the $150,000 carrying cost.

On expected value alone this buffer does not pay for itself. The case rests on other factors: tail-risk tolerance, contractual penalties, permanent customer loss, brand impact, or a higher disruption probability than assumed. The decision should be made explicitly rather than by default. The probability and loss figures are illustrative assumptions [Inference].

#### Operating Policy

- **Separate stock status.** Most ERP and WMS platforms support blocked, restricted, or separate-location stock classes so strategic stock is not netted into routine MRP. Exact mechanisms vary by platform.
- **Release triggers.** Define quantified triggers (for example, supplier declared force majeure, lead time exceeds a threshold, or the supplier's on-time delivery drops below a floor) and an authorization level for each release tranche.
- **Staged release.** Release in tranches tied to the updated recovery forecast, to avoid exhausting the buffer early.
- **Rotation.** Use FEFO (first-expired, first-out) or a "stock-and-rotate" program with the supplier for shelf-life-limited items. Revolving stock is routinely consumed and replaced so it does not age out.
- **Replenishment after release.** Define a rebuild policy and priority so the buffer is restored, balanced against the risk of panic-buying into a constrained market.
- **Condition and integrity audits.** Storage conditions, cycle counts, and quality re-testing protect against phantom or degraded stock.

#### Cost and Accounting Considerations

Total holding cost per unit per year is:

$$h = c\,(r_{capital} + r_{storage} + r_{obsolescence} + r_{insurance})$$

where $c$ is unit cost and each $r$ is an annual rate. Accounting standards generally require inventory to be carried at the lower of cost and net realizable value (for example under IAS 2), so slow-moving or obsolete strategic stock can trigger write-downs. Treatment, tax implications, and rules differ across jurisdictions and standards, so finance and tax teams should be involved at design time.

### Capacity Reservation

#### What Is Being Reserved

Capacity can be reserved at several points in the network:

- **Manufacturing capacity**: lines, cells, shifts, wafer starts, batch slots, tooling.
- **Processing capacity**: refining, smelting, sterile fill-finish, heat treatment, specialty coating.
- **Logistics capacity**: ocean container allocations, air block space, trucking fleets, warehouse space, port slots.
- **Labor and expertise capacity**: certified technicians, validated operators.

#### Readiness Levels

| Level | Description | Typical activation time | Carrying cost |
| --- | --- | --- | --- |
| Hot | Alternate site already producing a minority share | Days | Highest |
| Warm | Qualified, tooled, produces periodically to stay validated | Weeks | Medium |
| Cold | Identified and pre-screened but not qualified | Months or longer | Low |
| Dormant tooling | Tooling stored or duplicated, no active site | Weeks to months | Low-medium |

The activation times are illustrative and vary widely by industry, since qualification requirements differ between a stamped-metal part and a regulated pharmaceutical [Inference].

#### Reservation Mechanisms

| Mechanism | How it works | Cost profile | Best for | Watch-outs |
| --- | --- | --- | --- | --- |
| Take-or-pay / minimum commitment | Buyer commits to a minimum volume or pays the shortfall | Pay regardless of use | Scarce capacity, long-lead processes | Locks in volume; demand-drop exposure |
| Capacity option (reservation fee + exercise price) | Pay a fee to hold capacity, pay an exercise price on use | Fee always, exercise only if used | Uncertain surge or recovery needs | Exercise windows and notice periods |
| Volume flexibility band | Contract allows ±X% around the forecast within a rolling horizon | Often priced into unit cost | Demand volatility | Frozen-horizon rules limit real flexibility |
| Dedicated line or cell | Capacity assigned to one buyer | High fixed cost | Strategic products | Underutilization risk |
| Pre-qualified alternate source | Second supplier qualified, small awarded volume | Qualification plus minimum volume | Sole-source exposure | Qualification must be kept current |
| Long-term agreement with prepayment | Customer funds capacity expansion in exchange for allocation | Capital tied up | Constrained industries | Counterparty risk on prepaid funds |
| Logistics block / allocation contract | Pre-agreed space on lanes or services | Rate plus commitment penalties | Peak and disrupted lanes | Carriers may not honor allocations under stress |
| Duplicate or mirrored tooling | Second tool set at an alternate site | Tooling cost | Long-lead tooling | Tool ownership and release rights |
| Directed-buy arrangement | Focal firm contracts sub-tier capacity directly and consigns to Tier-1 | Varies | Sub-tier chokepoints | Complex responsibilities for quality and liability |

#### Option Economics

A capacity reservation behaves like a **call option** on supply. The buyer pays a reservation fee $w_r$ per unit of reserved capacity and, if the capacity is used, an exercise price $w_e$ per unit. Compare this against an alternative price $p_s$ (spot purchase, expedite, or a lost-margin proxy when spot supply is unavailable).

For reserved quantity $R$ and uncertain need $D$, the marginal unit of reservation pays off only if $D > R$, saving $p_s - w_e$, and always costs $w_r$. Optimality requires:

$$P(D > R^*)\,(p_s - w_e) = w_r \quad\Longrightarrow\quad F(R^*) = 1 - \frac{w_r}{p_s - w_e}$$

This assumes the alternative price is known and supply is available at that price. During real disruptions spot supply may be unavailable, so $p_s$ should be replaced with a penalty reflecting lost margin and contractual damages.

**Example: Optimal Reservation Level**

Surge need over baseline is Normal with mean 20,000 units/quarter and standard deviation 6,000. Reservation fee $w_r = 8$, exercise price $w_e = 100$, alternative price $p_s = 140$ (all in USD per unit).

$$F(R^*) = 1 - \frac{8}{140-100} = 0.80, \qquad R^* = 20{,}000 + 0.8416 \times 6{,}000 \approx 25{,}050 \text{ units}$$

The buyer should reserve about 25,050 units per quarter.

#### Why Slack Capacity Matters: Utilization and Lead Time

Lead time inflates nonlinearly as utilization approaches 100%. For a single-server queue approximation (Kingman):

$$E[W_q] \approx \left(\frac{\rho}{1-\rho}\right)\left(\frac{c_a^2 + c_s^2}{2}\right)\tau$$

where $\rho$ is utilization, $c_a$ and $c_s$ are the coefficients of variation of arrivals and service, and $\tau$ is mean service time. A supplier running at 95% utilization has almost no ability to absorb a surge or a recovery backlog. Reserved slack capacity keeps $\rho$ in a range where waiting time responds proportionally to load changes. The formula is an approximation for single-station systems, and real factories with multiple stations and setups will deviate.

#### Contract Terms Checklist

Reservation agreements are effective only if their mechanics are precise. Typical terms:

- Reserved volume per period and the item or part-number scope
- Reservation fee, exercise price, and price index mechanism
- Exercise notice period and exercise window
- Roll-over versus use-it-or-lose-it rules for unused reservation
- Take-or-pay minimums and shortfall payments
- Allocation priority and pro-rata rules during force majeure
- Capacity verification, audit, and site-visit rights
- Tooling ownership, access, and release rights
- Qualification maintenance obligations (periodic runs, validation)
- Sub-tier flow-down: obligations the supplier must impose on its own suppliers
- Termination, insolvency, and step-in rights

This is a design checklist, not legal advice. Enforceability and standard terms vary by jurisdiction, and coordination among competitors on joint reserves may raise competition-law questions that require legal review.

#### Verifying That Reserved Capacity Is Real

A reservation is only as good as the capacity behind it. Failure modes include double-booking of the same capacity to several customers, nameplate capacity that exceeds demonstrated capacity, and a Tier-1 reservation that cannot be exercised because its own Tier-2 is constrained. Mitigations:

- Compare nameplate, demonstrated, and qualified capacity.
- Run periodic **exercise drills**: call a small fraction of the reservation and measure ramp time and quality.
- Request sub-tier capacity and inventory attestations.
- Track the supplier's total committed capacity across customers where disclosure is possible.

### Combining Inventory and Capacity

#### Complementary Roles

Inventory is a fast, finite resource: it is available immediately but runs out. Reserved capacity is slow to start but renewable. The two combine well because inventory covers the **ramp period** of the reservation, and the reservation extends inventory beyond its natural exhaustion point.

#### Effective Time-to-Survive with Reserved Capacity

Let cover be $C = I/\bar d$ days of inventory, reserved capacity supply a share $r$ of demand after a ramp time $\tau$ (modeled as a step), and total supply from the failed node be zero. Before $\tau$, inventory is drawn at the full rate $\bar d$. After $\tau$, it is drawn at $(1-r)\bar d$. The effective survival time is:

$$TTS_{eff} = \begin{cases} C & C \le \tau \\ \tau + \dfrac{C - \tau}{1 - r} & C > \tau,\; r < 1 \end{cases}$$

Solving for the cover needed to reach a target recovery time:

$$C_{req} = \tau + (1 - r)\,(TTR - \tau)$$

**Example: Trading Inventory for Reservation**

Continue the previous scenario: $\bar d = 500$, $TTR = 84$ days, ramp $\tau = 7$ days, reservation covers $r = 0.5$.

- Cover with no reservation: 84 days = 42,000 units.
- Cover with reservation: $7 + 0.5 \times (84 - 7) = 45.5$ days = 22,750 units.
- Inventory avoided: 19,250 units. At $25 and a 20\% carrying rate, that is $96,250 per year of avoided carrying cost.
- Reserved annual volume: $0.5 \times 500 \times 365 = 91{,}250$ units.
- Break-even reservation fee: $96{,}250 / 91{,}250 \approx \$1.05$ per reserved annual unit.

If the fee is below roughly $1.05 per reserved unit, the reservation is cheaper than holding the extra inventory, on carrying cost alone. The reservation's other benefits (flow restoration, shelf-life avoidance) and risks (capacity not materializing) are not captured in this calculation.

(svg_diagram) Illustration of the interaction:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="720" height="380" role="img" font-family="sans-serif" font-size="12">
<title>Inventory and Reserved Capacity Bridging a Disruption (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Inventory and Reserved Capacity Bridging a Disruption (svg_diagram)</text>
<line x1="60" y1="40" x2="60" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="300" x2="690" y2="300" stroke="currentColor" stroke-width="1.5" />
<text x="14" y="170" transform="rotate(-90 14 170)" text-anchor="middle" fill="currentColor">Supply rate (% of demand)</text>
<text x="700" y="304" text-anchor="end" fill="currentColor">Time</text>
<text x="55" y="104" text-anchor="end" fill="currentColor">100%</text>
<text x="55" y="184" text-anchor="end" fill="currentColor">60%</text>
<text x="55" y="304" text-anchor="end" fill="currentColor">0%</text>
<polygon points="200,100 420,100 420,180 290,180 200,300" fill="#4a90d9" fill-opacity="0.35" />
<polygon points="420,100 580,100 540,180 420,180" fill="#d9534f" fill-opacity="0.35" />
<line x1="60" y1="100" x2="680" y2="100" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<polyline points="60,100 200,100 200,300 290,180 540,180 580,100 680,100" fill="none" stroke="currentColor" stroke-width="2.5" />
<line x1="200" y1="100" x2="200" y2="318" stroke="currentColor" stroke-width="1" stroke-dasharray="2 3" />
<line x1="290" y1="180" x2="290" y2="318" stroke="currentColor" stroke-width="1" stroke-dasharray="2 3" />
<line x1="420" y1="100" x2="420" y2="318" stroke="currentColor" stroke-width="1" stroke-dasharray="2 3" />
<line x1="580" y1="100" x2="580" y2="318" stroke="currentColor" stroke-width="1" stroke-dasharray="2 3" />
<text x="330" y="136" text-anchor="middle" fill="currentColor">Gap covered by</text>
<text x="330" y="152" text-anchor="middle" fill="currentColor">strategic inventory</text>
<text x="495" y="128" text-anchor="middle" fill="currentColor">Unmet</text>
<text x="495" y="144" text-anchor="middle" fill="currentColor">shortfall</text>
<text x="415" y="200" text-anchor="middle" fill="currentColor">Reserved capacity online (60% of demand)</text>
<text x="192" y="250" text-anchor="end" fill="currentColor">Disruption begins</text>
<text x="200" y="334" text-anchor="middle" fill="currentColor">t0</text>
<text x="290" y="334" text-anchor="middle" fill="currentColor">ramp</text>
<text x="420" y="334" text-anchor="middle" fill="currentColor">Inventory exhausted</text>
<text x="580" y="334" text-anchor="middle" fill="currentColor">Primary recovered</text>
<line x1="200" y1="346" x2="420" y2="346" stroke="currentColor" stroke-width="1.5" />
<text x="310" y="342" text-anchor="middle" fill="currentColor">Effective Time-to-Survive</text>
<line x1="200" y1="368" x2="580" y2="368" stroke="currentColor" stroke-width="1.5" />
<text x="390" y="364" text-anchor="middle" fill="currentColor">Time-to-Recover</text>
</svg>

The unmet shortfall region is the remaining resilience gap. Adding inventory moves the red/blue boundary right. Raising the reserved share lifts the supply floor, shrinking both regions.

#### Layered Defense Portfolio

Resilience is rarely achieved by one lever. A typical layering from fastest and cheapest to slowest and most structural:

1. **Safety stock** for routine variability
2. **Strategic stock** for disruption cover
3. **Reserved capacity** at warm or hot alternates
4. **Qualified alternate sources and substitutable materials**
5. **Design changes** (standardization, multi-sourceable specifications)
6. **Financial transfer** (contingent business interruption insurance, parametric cover)

#### Selection Flow

```mermaid
flowchart TD
    A["Critical item identified"] --> B{"Single or concentrated source?"}
    B -- "No" --> C["Standard safety stock and multi-source policy"]
    B -- "Yes" --> D{"Time-to-Recover greater than Time-to-Survive?"}
    D -- "No" --> E["Monitor and maintain existing buffers"]
    D -- "Yes" --> F{"Alternate source qualifiable within acceptable time?"}
    F -- "Yes" --> G["Qualify second source and reserve warm capacity"]
    F -- "No" --> H{"Item shelf-stable and affordable to hold?"}
    H -- "Yes" --> I["Build strategic inventory sized to Time-to-Recover"]
    H -- "No" --> J["Redesign, substitute, or pre-negotiate allocation and insurance"]
    G --> K["Residual gap: size strategic inventory for ramp period"]
    I --> L["Define release triggers and rotation"]
    K --> L
    J --> L
    L --> M["Stress test and review on a fixed cadence"]
```

### Applying the Levers Across Tiers

#### Tier-Specific Patterns

| Tier | Typical role | Typical strategic buffer | Typical reservation lever | Visibility challenge |
| --- | --- | --- | --- | --- |
| OEM / focal firm | Final assembly, brand | Finished goods, critical components | Dedicated lines, logistics allocations | Highest visibility, lowest control of deep tiers |
| Tier-1 | Modules, sub-assemblies | Components for the OEM's programs | Reserved shifts, flex bands | Knows own suppliers; OEM may not |
| Tier-2 | Components, parts | Raw-material and intermediate stock | Foundry or process slot agreements | Often invisible to the OEM |
| Tier-3 / raw materials | Materials, commodities | Bulk material stockpiles | Long-term offtake with prepayment | Concentrated, geographically clustered |

#### Finding the Real Chokepoint

Multi-tier mapping at the bill-of-materials level reveals concentration that Tier-1 reports miss. A simple concentration measure at any tier is the Herfindahl-Hirschman Index of supplier shares:

$$HHI = \sum_{i=1}^{n} s_i^2$$

where $s_i$ is supplier $i$'s fraction of supply (range from $1/n$ to 1). Values near 1 indicate near-monopoly supply. Combine it with geographic co-location, shared upstream inputs, and qualification lead time to rank chokepoints.

#### Pass-Through and Directed Buy

A reservation at Tier-1 does not guarantee Tier-2 capacity. Options for extending coverage downstream:

- **Flow-down clauses** requiring Tier-1 to hold specified buffers or reservations at its own critical suppliers.
- **Directed buy**: the focal firm negotiates directly with a sub-tier supplier and consigns the material or capacity to its Tier-1.
- **Sub-tier buffer ownership**: the focal firm funds a buffer held at a sub-tier site or a neutral warehouse.
- **Information-sharing agreements** so Tier-1 discloses sub-tier concentration and inventory positions.

### Reference Architecture

#### Release and Exercise Workflow

```mermaid
sequenceDiagram
    participant RM as Risk Monitoring
    participant PL as Planning
    participant GOV as Crisis Governance
    participant INV as Strategic Stock
    participant SUP as Reservation Supplier
    RM->>PL: Disruption signal and severity estimate
    PL->>GOV: Exposure, days of cover, projected shortfall
    GOV->>INV: Authorize staged release
    GOV->>SUP: Exercise reservation notice
    SUP-->>PL: Confirmed ramp schedule
    PL->>GOV: Updated coverage and recovery forecast
    GOV->>INV: Adjust release rate or stand down
```

#### Core Data Model

| Entity | Key attributes |
| --- | --- |
| Item | Part number, criticality class, shelf-life, substitutability |
| Supplier-site | Tier level, location, nameplate / demonstrated / qualified capacity |
| BOM edge | Parent, child, quantity per, tier depth |
| Inventory position | Location, echelon, stock class (operational / safety / strategic), quantity, expiry date |
| Reservation contract | Supplier-site, item, reserved volume per period, fee, exercise price, notice days, take-or-pay minimum, term |
| Disruption scenario | Affected node, duration distribution, probability, affected items |
| Policy rule | Item, target cover, release trigger, authorization level, rebuild priority |

#### Example Policy Definition

```yaml
policy_id: SIP-EXAMPLE-001
item: "SPECIALTY-RESIN-A"
segment: bottleneck
criticality_class: A
protected_demand_share: 0.8          # phi: share of demand to protect
sourcing:
  primary: "Tier2-Site-North"
  alternate_status: warm
strategic_inventory:
  target_cover_days: 45
  location_echelon: "regional-hub"
  stock_class: strategic
  rotation: FEFO
  shelf_life_days: 365
  rotation_trigger_days_remaining: 120
capacity_reservation:
  supplier: "Tier2-Site-South"
  reserved_share_of_demand: 0.5
  reservation_fee_per_annual_unit: 1.00
  exercise_notice_days: 5
  expected_ramp_days: 7
release_triggers:
  - signal: "supplier_force_majeure_declared"
    action: "release_tranche_1"
    approver: "supply_chain_director"
  - signal: "lead_time_exceeds_multiple"
    threshold: 2.0
    action: "exercise_reservation"
    approver: "supply_chain_director"
review_cadence_months: 6
```

#### Scenario Simulation

The following Python script uses Monte Carlo simulation with common random numbers to compare combinations of buffer cover and reserved share. All parameters are illustrative placeholders.

**Example**

```python
import numpy as np

# ---- Illustrative parameters; replace with real data ----
D = 500.0                # average daily demand (units/day)
MARGIN = 40.0            # lost contribution margin per unit short (USD)
UNIT_COST = 25.0         # landed unit cost (USD)
HOLD_RATE = 0.20         # annual carrying rate
EVENTS_PER_YEAR = 0.10   # Poisson rate of full-loss disruptions at the primary source
DUR_MEDIAN_DAYS = 45.0   # median disruption duration (days)
DUR_SIGMA = 0.7          # lognormal shape parameter
RAMP_DAYS = 7.0          # days until reserved capacity is shipping
N_YEARS = 50_000         # simulated years


def effective_tts(cover_days, ramp_days, reserved_share):
    """Closed-form effective time-to-survive for one outage with step ramp."""
    if cover_days <= ramp_days:
        return cover_days
    if reserved_share >= 1.0:
        return float("inf")
    return ramp_days + (cover_days - ramp_days) / (1.0 - reserved_share)


def simulate(buffer_days, reserved_share, fee_per_unit, seed=7):
    """Return (mean_total_cost, mean_annual_loss, cvar95_annual_loss)."""
    rng = np.random.default_rng(seed)  # common random numbers across scenarios
    n_events = rng.poisson(EVENTS_PER_YEAR, N_YEARS)
    total = int(n_events.sum())
    T = rng.lognormal(np.log(DUR_MEDIAN_DAYS), DUR_SIGMA, total)

    # Draw on inventory: full demand before ramp, (1 - r) of demand after
    draw = (D * np.minimum(T, RAMP_DAYS)
            + (1.0 - reserved_share) * D * np.maximum(T - RAMP_DAYS, 0.0))
    shortfall_units = np.maximum(0.0, draw - buffer_days * D)

    year_idx = np.repeat(np.arange(N_YEARS), n_events)
    annual_loss = np.bincount(year_idx, weights=shortfall_units * MARGIN,
                              minlength=N_YEARS)

    holding = buffer_days * D * UNIT_COST * HOLD_RATE
    reservation = reserved_share * D * 365.0 * fee_per_unit

    k = int(np.ceil(0.95 * N_YEARS))
    cvar95 = np.sort(annual_loss)[k:].mean() if k < N_YEARS else annual_loss.max()
    return holding + reservation + annual_loss.mean(), annual_loss.mean(), cvar95


if __name__ == "__main__":
    FEE = 1.0  # USD per reserved annual unit
    print(f"{'buffer_d':>8} {'reserve':>8} {'total_cost':>12} {'exp_loss':>12} {'cvar95_loss':>12}")
    for b in (0, 15, 30, 45, 60, 90):
        for r in (0.0, 0.25, 0.5, 0.75):
            total, loss, cvar = simulate(b, r, FEE)
            print(f"{b:>8} {r:>8.2f} {total:>12,.0f} {loss:>12,.0f} {cvar:>12,.0f}")
```

**Output**

The script prints one row per (buffer days, reserved share) combination with four columns: expected total annual cost (holding plus reservation plus expected disruption loss), expected annual loss, and the 95% CVaR of annual loss. Numeric values depend entirely on the parameters. The typical pattern is that expected total cost has a shallow minimum while CVaR keeps falling as buffer or reservation increases, which illustrates why expected-value and tail-risk criteria can recommend different designs. The model treats each event as a total loss at the primary source, ignores partial outages, and assumes the reserved capacity is available on schedule, so real behavior will vary.

### Sector Patterns

| Sector | Strategic inventory pattern | Capacity reservation pattern |
| --- | --- | --- |
| Energy | Government-mandated emergency oil stocks; for example, International Energy Agency members that are net importers are required to hold stocks equal to at least 90 days of net imports | Strategic storage capacity, pipeline and tanker allocations |
| Public health | National stockpiles of medical countermeasures and protective equipment | Advance purchase agreements and "warm base" manufacturing capacity reserved by public agencies |
| Automotive | Buffers of long-lead components such as semiconductors after prior shortages; Toyota publicly described building supplier-mapping and stock programs after the 2011 earthquake | Allocation agreements and directed buy of sub-tier components |
| Semiconductors and electronics | Die banks and wafer inventory | Long-term capacity agreements, frequently with prepayment, at foundries and assembly houses |
| Aerospace | Critical spares, raw-material stockpiles for specialty alloys | Long-term agreements for castings, forgings, and specialty processing; directed buy |
| Retail and consumer goods | Seasonal pre-build, regional hubs | Container and air freight allocations, reserved warehouse space |

Descriptions are general patterns; specific company practices and figures vary and change over time.

### Governance, Metrics, and Testing

#### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Days of strategic cover | Strategic units ÷ average daily demand, by item |
| Cover-to-TTR ratio | Strategic cover days ÷ target TTR |
| Resilience gap | $\max(0, TTR - TTS_{eff})$ by item class |
| Reservation exercise rate | Exercised reserved volume ÷ reserved volume |
| Demonstrated ramp time | Measured days from exercise notice to first shipment in drills |
| Cost of resilience | (Carrying cost + reservation fees) ÷ cost of goods sold |
| Buffer integrity | Share of strategic stock passing condition and expiry audit |
| Capacity verification currency | Share of reserved suppliers verified within the last review period |

#### Governance Practices

- A cross-functional owner group spanning procurement, supply planning, finance, quality, and risk
- Annual (or event-triggered) re-segmentation of items and re-estimation of TTR distributions
- Defined authorization matrix for releasing stock and exercising reservations
- Funding model for the cost of resilience, so buffers are not cut by routine inventory-reduction targets
- Periodic exercise drills and stress tests: simulate loss of a Tier-2 site, measure TTS, test the release workflow, and exercise a fraction of reserved capacity

### Risks and Failure Modes

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Buffer at the wrong echelon | Positioned upstream of the chokepoint | Map flow and place stock downstream of the failure point |
| Obsolescence and write-off | Design changes, shelf-life expiry | Rotation programs, engineering-change alignment |
| Phantom or degraded stock | Poor audits, storage failures | Cycle counts, condition checks, re-testing |
| Reservation not honored | Capacity double-booked or unverified | Drills, audit rights, penalties, multiple smaller reservations |
| Sub-tier mismatch | Tier-1 reserved, Tier-2 constrained | Flow-down clauses, directed buy |
| Buffer released too early | Weak triggers, no staging | Quantified triggers, tranche release |
| Panic buying amplifying scarcity | Uncoordinated rebuilds during shortages | Rebuild policy, communicated priorities |
| Over-hoarding perceived as unfair practice | Stockpiling of essential goods during crises | Legal review, transparent allocation policy [Inference: regulatory treatment varies by jurisdiction] |
| Cost creep | Buffers never reviewed | Scheduled review, cost-of-resilience KPI |

### Implementation Roadmap

1. **Map the network** to at least Tier-2 for critical bills of materials, identifying single-source and concentrated nodes.
2. **Segment items** by criticality and supply risk.
3. **Quantify TTS and TTR** with distributions, not single points.
4. **Estimate exposure** in margin, penalties, and customer loss, including tail-risk measures.
5. **Select levers per item** using the selection flow, combining buffer, reservation, alternate source, and redesign.
6. **Design contracts** with explicit exercise mechanics, verification rights, and sub-tier flow-down.
7. **Position inventory** at chosen echelons with separate stock status in planning systems.
8. **Integrate into planning cycles** so strategic stock and reservations are visible in sales and operations planning and excluded from routine netting.
9. **Test** through drills and scenario simulations.
10. **Review** on a fixed cadence and after every real disruption.

**Key Points**

- Strategic inventory buys time. Capacity reservation buys flow rate. Their combination closes the gap between Time-to-Survive and Time-to-Recover.
- Size from disruption scenarios and tail risk, not only from service-level formulas.
- Expected-value economics can understate the case for buffers. Decide on risk appetite explicitly.
- Reserved capacity reduces the inventory needed: $C_{req} = \tau + (1-r)(TTR - \tau)$.
- A reservation is only valuable if the capacity is real, verified, and not constrained further down the tiers.
- Place levers at the true chokepoint tier, using multi-tier mapping, flow-down clauses, and directed buy.
- Govern release and rebuild explicitly, and test with drills.

**Conclusion**

Strategic inventory and capacity reservation convert resilience from an aspiration into a funded, measurable design property of a tiered supply network. Done well, they are targeted at the bottleneck items and nodes where TTR exceeds TTS, sized from disruption scenarios, contractually enforceable, verified through drills, and governed with clear triggers. Done poorly, they become expensive idle stock or paper capacity that fails when needed.

**Related Topics**

- Multi-tier supply chain visibility and mapping
- Supplier concentration and dual-sourcing strategy
- Time-to-Survive and Time-to-Recover analysis
- Multi-echelon inventory optimization
- Demand-driven MRP and decoupling points
- Supply risk quantification and stress testing
- Contract design for supplier flexibility and force majeure
- Postponement and design for supply resilience
- Contingent business interruption insurance
- Business continuity playbooks and crisis governance