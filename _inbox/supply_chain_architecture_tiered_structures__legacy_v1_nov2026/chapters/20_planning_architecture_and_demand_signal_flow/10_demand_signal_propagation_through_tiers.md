## Demand Signal Propagation Through Tiers

### Overview

A **demand signal** is any information that tells a supply chain node how much of an item will be needed, where, and by when. In a tiered supply chain, the end-customer demand that originates at the consumer-facing node must be translated, node by node, into requirements for every upstream tier. Propagation is the mechanism by which that information travels, transforms, and ages as it moves from the point of consumption to the deepest sub-tier supplier.

**Tier terminology used here:**

- **End customer**: the consumer or final buyer, who generates actual consumption.
- **Tier 0 (OEM or retailer)**: the brand-owning node that plans against end demand.
- **Tier 1**: suppliers that sell directly to the OEM, such as modules and subassemblies.
- **Tier 2**: suppliers that sell components to Tier 1.
- **Tier 3 and below**: suppliers of sub-components and raw materials.

Three properties of propagation determine whether a tiered chain is efficient or fragile:

1. **Fidelity**: how closely the signal at tier $k$ reflects true end demand.
2. **Latency**: how long it takes a change at the customer to become visible at tier $k$.
3. **Horizon**: how far into the future the signal extends relative to the lead times at that tier.

### Foundational Concepts

**Independent vs. dependent demand.** Independent demand originates outside the planning system (end-customer orders, forecasts). Dependent demand is derived from the plans of a higher-level item through a bill of materials (BOM). Only the OEM faces mostly independent demand. Every upstream tier faces mostly dependent demand derived from its customer's plans.

**Signal vs. transaction.** A transaction commits (a purchase order), while a signal informs (a forecast, a schedule, a consumption report). Tiers need both. Signals provide the horizon, and transactions provide the commitment.

**Pull vs. push propagation.** In push propagation, the upstream tier acts on a forecast or schedule sent by the customer. In pull propagation, the upstream tier acts only when consumption triggers replenishment (kanban, vendor-managed inventory). Most real chains mix the two.

### Anatomy of a Demand Signal

#### Signal taxonomy

| Signal type | Origin | Typical horizon | Commitment | Typical use |
| --- | --- | --- | --- | --- |
| POS / sell-through | Retail checkout, channel data | Past and real time | None (observation) | Demand sensing, forecast correction |
| Sell-in / shipment history | Distributor or OEM shipments | Past | None | Baseline statistical forecast |
| Consensus forecast | Planning team | Weeks to months | Soft | Capacity and material planning |
| Planned (forecast) release | OEM to supplier | Weeks to months | Soft or bounded by flex bands | Supplier planning |
| Firm order / shipping schedule | OEM to supplier | Days to weeks | Hard | Execution |
| Consumption signal | VMI or consignment stock | Real time | Triggers replenishment | Pull replenishment |
| Kanban card or e-kanban | Production line | Hours to days | Hard | Pull replenishment |
| Capacity reservation | Contract | Months to years | Contractual | Strategic supply assurance |
| Supply feedback | Upstream tier | Varies | Informational | Constraint-aware replanning |

#### Essential attributes of a well-formed signal

A signal that can be propagated safely carries more than a quantity:

- **Identity and version**: so receivers can detect superseded versions.
- **Item, location, unit of measure**: normalized identifiers.
- **Time buckets and calendar**: the grain (day or week) and the calendar basis.
- **Status**: firm, planned, or informational.
- **Uncertainty**: a confidence band or forecast error estimate.
- **Lineage**: references to the parent signals it was derived from, so a receiver does not double count the same demand.

**Example** (illustrative message structure; field names are not a published standard):

```json
{
  "signalId": "SIG-2026-W45-000187",
  "version": 3,
  "supersedes": "SIG-2026-W44-000162",
  "signalType": "FORECAST_RELEASE",
  "sender": {"node": "OEM-PLANT-01", "tier": 0},
  "receiver": {"node": "SUP-T1-0457", "tier": 1},
  "item": {"customerPartNo": "A-1000", "uom": "EA"},
  "calendar": {"grain": "WEEK", "firstBucket": "2026-W46"},
  "buckets": [
    {"bucket": "2026-W46", "qty": 400, "status": "FIRM"},
    {"bucket": "2026-W47", "qty": 420, "status": "FIRM"},
    {"bucket": "2026-W48", "qty": 380, "status": "PLANNED", "lowQty": 340, "highQty": 440},
    {"bucket": "2026-W52", "qty": 500, "status": "INFORMATIONAL", "lowQty": 300, "highQty": 700}
  ],
  "lineage": {
    "rootSignal": "FCST-OEM-2026-11-02",
    "hops": 1,
    "derivedFromEndDemand": true
  }
}
```

### Propagation Mechanisms

#### 1. Order-driven propagation

Each tier places purchase orders on its supplier when its own inventory policy triggers (reorder point, min/max, or order-up-to level). The upstream tier sees only the orders, not the demand behind them. This is the simplest mechanism, and the one most prone to distortion, because every tier adds its own forecasting, batching, and buffering decisions.

#### 2. Schedule- and forecast-driven propagation

The customer sends a rolling forecast and a shorter firm schedule. The supplier uses the forecast for material and capacity planning and the firm schedule for execution. This is common in automotive and electronics, and is typically supported by EDI planning and shipping schedule messages.

#### 3. Consumption-driven propagation (VMI and consignment)

The supplier sees the customer's inventory and consumption directly and replenishes against agreed min/max levels. The supplier is effectively planning against actual consumption rather than the customer's orders.

#### 4. Pull propagation (kanban)

A physical or electronic card authorizes replenishment of a fixed quantity. The number of kanban cards in circulation for an item is commonly sized as:

$$k = \left\lceil \frac{D \,(L_r + S_t)}{C} \right\rceil$$

where $D$ is the demand rate, $L_r$ is the replenishment lead time, $S_t$ is a safety time allowance, and $C$ is the container quantity.

#### 5. Collaborative planning (CPFR-style)

Trading partners jointly produce and reconcile a single forecast, then manage exceptions where their numbers diverge beyond an agreed tolerance. The Collaborative Planning, Forecasting, and Replenishment (CPFR) model was originally developed under the Voluntary Interindustry Commerce Standards (VICS) body. It is most valuable at the OEM-to-Tier-1 interface, where volumes justify the coordination cost.

#### 6. Event-driven propagation

Demand changes (a large order, a cancellation, a forecast revision) are published as events on a message bus or via webhooks. Subscribers (supplier portals, planning engines) react as events arrive, instead of waiting for the next batch cycle. This reduces latency but requires strict versioning and idempotent handling.

#### Mechanism comparison

| Mechanism | Fidelity to end demand | Latency | Integration effort | Best fit |
| --- | --- | --- | --- | --- |
| Order-driven | Low | Medium to high | Low | Commodity items, low-volume suppliers |
| Schedule/forecast-driven | Medium | Medium | Medium | Direct production materials |
| VMI / consignment | High | Low | Medium to high | High-volume, stable-demand parts |
| Kanban | High (local) | Very low | Medium | Repetitive manufacturing, short loops |
| CPFR-style | High | Medium | High | Strategic partners |
| Event-driven | Depends on source | Very low | High | Digitally mature networks |

### Signal Transformation at Each Tier

At every tier the incoming signal is transformed into an outgoing signal. Because each transformation is an opportunity for error, it helps to be explicit about each step.

#### Gross-to-net and BOM explosion

For component $c$ in period $t$, the gross requirement is derived from the planned order releases of its parents:

$$GR_{c,t} = \sum_{p \in \text{parents}(c)} \frac{u_{p,c}}{y_{p,c}} \cdot POR_{p,t}$$

where $u_{p,c}$ is the quantity of $c$ per unit of parent $p$, $y_{p,c}$ is the yield factor, and $POR_{p,t}$ is the parent's planned order release in period $t$.

The net requirement accounts for stock and scheduled receipts:

$$NR_{c,t} = \max\bigl(0,\; GR_{c,t} + SS_c - SR_{c,t} - POH_{c,t-1}\bigr)$$

where $SS_c$ is safety stock, $SR_{c,t}$ is scheduled receipts, and $POH_{c,t-1}$ is projected on-hand inventory at the end of the prior period.

Planned receipts are then shifted earlier by the item's lead time $LT_c$ to produce the order release that becomes the signal to the next tier:

$$POR_{c,\,t-LT_c} = PR_{c,t}$$

#### Worked example: three-tier explosion

**Example**

Assumptions: lot-for-lot ordering, no safety stock, no scheduled receipts, no yield loss. All three items use weekly buckets.

- Item A (OEM assembly): lead time 1 week, on hand 60.
- Item B (Tier 1): 2 per A, lead time 2 weeks, on hand 100.
- Item C (Tier 2): 3 per B, lead time 3 weeks, on hand 200.
- End demand for A, weeks 1 to 6: 50, 50, 80, 120, 80, 60.

A dot (·) means no value.

**Item A (OEM)**

| Row | W-3 | W-2 | W-1 | W0 | W1 | W2 | W3 | W4 | W5 | W6 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gross requirement | · | · | · | · | 50 | 50 | 80 | 120 | 80 | 60 |
| Net requirement | · | · | · | · | 0 | 40 | 80 | 120 | 80 | 60 |
| Planned receipt | · | · | · | · | 0 | 40 | 80 | 120 | 80 | 60 |
| Planned order release | · | · | · | · | 40 | 80 | 120 | 80 | 60 | 0 |

**Item B (Tier 1)**

| Row | W-3 | W-2 | W-1 | W0 | W1 | W2 | W3 | W4 | W5 | W6 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gross requirement | · | · | · | 0 | 80 | 160 | 240 | 160 | 120 | 0 |
| Net requirement | · | · | · | 0 | 0 | 140 | 240 | 160 | 120 | 0 |
| Planned receipt | · | · | · | 0 | 0 | 140 | 240 | 160 | 120 | 0 |
| Planned order release | · | · | · | 140 | 240 | 160 | 120 | 0 | 0 | 0 |

**Item C (Tier 2)**

| Row | W-3 | W-2 | W-1 | W0 | W1 | W2 | W3 | W4 | W5 | W6 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gross requirement | · | · | · | 420 | 720 | 480 | 360 | 0 | 0 | 0 |
| Net requirement | · | · | · | 220 | 720 | 480 | 360 | 0 | 0 | 0 |
| Planned receipt | · | · | · | 220 | 720 | 480 | 360 | 0 | 0 | 0 |
| Planned order release | 220 | 720 | 480 | 360 | 0 | 0 | 0 | 0 | 0 | 0 |

**Reading the result:** Item C's planned order releases fall in weeks -3 to 0. Those are past-due or due-now actions. The Tier 2 supplier needed to start work before the OEM's demand became visible to it. The cumulative lead time along the chain is $1 + 2 + 3 = 6$ weeks, and the signal horizon is shorter than that. This is the central planning problem of tiered supply chains: **the signal horizon must exceed the cumulative lead time of the chain, or the deep tiers must hold buffer stock or capacity to compensate.**

The example also omits lot sizes, safety stock, and yield. Each of these would further reshape (usually amplify) the outgoing signal.

### Timing: Horizons, Fences, and Latency

#### Time fences

Planning systems commonly divide the horizon into zones with different change rules. Terminology and exact behavior vary by system.

| Zone | Typical meaning | Change policy |
| --- | --- | --- |
| Frozen / firm zone | Inside the demand time fence | Changes require explicit approval or incur cost |
| Slushy / trade-off zone | Between the demand and planning time fences | Changes allowed within negotiated flex bands |
| Liquid / free zone | Beyond the planning time fence | Forecast may change freely |

#### Flex bands

Many supply agreements bind the customer to a forecast only within bands. The values below are illustrative; actual terms are contract-specific.

| Weeks out | Status | Allowed deviation from last forecast |
| --- | --- | --- |
| 1 to 2 | Frozen | 0% |
| 3 to 4 | Firm with flex | ±10% |
| 5 to 8 | Planned | ±25% |
| 9 to 13 | Informational | ±50% |
| 14+ | Strategic | Non-binding |

#### Cumulative signal latency

The delay between a demand change at the customer and its visibility at tier $k$ is approximately:

$$\Lambda_k = \sum_{i=1}^{k} \left( \tau^{proc}_i + \tau^{tx}_i + \tfrac{1}{2}\Delta_i \right)$$

where $\tau^{proc}_i$ is the processing time at tier $i$, $\tau^{tx}_i$ is the transmission time, and $\Delta_i$ is the planning cycle length (the average wait for the next planning run is half the cycle). A weekly planning cycle at each of three tiers contributes about 1.5 weeks of latency before any processing or transmission delay is counted.

**Key Points**

- Latency is additive across tiers; batch planning cycles dominate it.
- Reducing the planning cycle at the OEM helps every tier downstream of it.
- Event-driven publication removes the $\tfrac{1}{2}\Delta$ term for the hops that adopt it.

### Signal Distortion and the Bullwhip Effect

#### Definition

The **bullwhip effect** is the amplification of order variability as one moves upstream from the end customer. A common metric for tier $k$ is:

$$BWE_k = \frac{\mathrm{Var}(O_k)}{\mathrm{Var}(D)}$$

where $O_k$ is the order quantity placed by the node that supplies tier $k$ with demand, and $D$ is end-customer demand. Values above 1 indicate amplification.

#### Four classic causes

The widely cited analysis by Lee, Padmanabhan, and Whang identified four causes:

1. **Demand signal processing**: each tier forecasts from its customer's orders, which already carry distortion, and adds safety stock proportional to forecast error.
2. **Rationing and shortage gaming**: when supply is scarce, customers inflate orders to secure allocations, and then cancel when supply recovers.
3. **Order batching**: periodic or lot-sized ordering concentrates demand into spikes.
4. **Price fluctuations**: promotions and discounts encourage forward buying, decoupling orders from consumption.

#### Quantifying amplification from lead time and forecasting

For a single stage using an order-up-to policy with a $p$-period moving-average forecast and lead time $L$, under independent and identically distributed demand, Chen, Drezner, Ryan, and Simchi-Levi derived the lower bound:

$$\frac{\mathrm{Var}(q)}{\mathrm{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

For $k$ stages with independent (decentralized) forecasting, the bounds multiply:

$$\frac{\mathrm{Var}(q^k)}{\mathrm{Var}(D)} \ge \prod_{i=1}^{k}\left(1 + \frac{2L_i}{p} + \frac{2L_i^2}{p^2}\right)$$

If every stage plans directly from end-customer demand (centralized information), the amplification is limited to a single factor using the summed lead time:

$$\frac{\mathrm{Var}(q^k)}{\mathrm{Var}(D)} \ge 1 + \frac{2\sum_{i=1}^{k} L_i}{p} + \frac{2\left(\sum_{i=1}^{k} L_i\right)^2}{p^2}$$

These are model-based lower bounds under stated assumptions (i.i.d. demand, order-up-to policy, moving-average forecasting, deterministic lead times). Real chains with different policies, lot sizes, and correlated demand will deviate.

**Example**

Compute the bound for three upstream stages with lead time $L = 2$ periods each, a moving-average window $p = 5$, and end-demand standard deviation $\sigma_D = 10$ units. Stage 1 is the OEM ordering from Tier 1, stage 2 is Tier 1 ordering from Tier 2, and stage 3 is Tier 2 ordering from Tier 3.

```python
def stage_ratio(lead_time: float, window: int) -> float:
    """Lower bound on Var(order)/Var(demand) for one stage (Chen et al., 2000)."""
    return 1 + 2 * lead_time / window + 2 * lead_time ** 2 / window ** 2


def decentralized_ratio(lead_times, window):
    ratio = 1.0
    for lt in lead_times:
        ratio *= stage_ratio(lt, window)
    return ratio


def centralized_ratio(lead_times, window):
    return stage_ratio(sum(lead_times), window)


lead_times = [2, 2, 2]
window = 5
sigma_demand = 10.0

for i, tier in enumerate(["Tier 1", "Tier 2", "Tier 3"], start=1):
    r = decentralized_ratio(lead_times[:i], window)
    print(f"{tier} sees: variance ratio >= {r:.4f}, std dev >= {sigma_demand * r ** 0.5:.2f}")

d = decentralized_ratio(lead_times, window)
c = centralized_ratio(lead_times, window)
print(f"Centralized: variance ratio >= {c:.4f}, std dev >= {sigma_demand * c ** 0.5:.2f}")
print(f"Variance reduction from sharing end demand: {(1 - c / d) * 100:.2f}%")
```

**Output**

```text
Tier 1 sees: variance ratio >= 2.1200, std dev >= 14.56
Tier 2 sees: variance ratio >= 4.4944, std dev >= 21.20
Tier 3 sees: variance ratio >= 9.5281, std dev >= 30.87
Centralized: variance ratio >= 6.2800, std dev >= 25.06
Variance reduction from sharing end demand: 34.09%
```

The Tier 3 supplier faces at least a 9.5× variance amplification (about 3.1× in standard deviation) relative to what consumers actually do. Sharing end-customer demand with all tiers reduces the bound to 6.28, a 34.09% reduction in the variance ratio, but does not eliminate it, because lead times still force each tier to forecast over a lead-time window.

#### Why amplification is costly

Safety stock at a tier is commonly sized proportional to the standard deviation of demand over lead time, for example $SS = z\,\sigma\sqrt{L}$. A larger observed $\sigma$ at upstream tiers therefore translates directly into higher inventory, more capacity buffer, and more expediting.

### Multi-Tier Visibility Patterns

Most OEMs have contractual relationships only with Tier 1. Tier 2 and below often cannot see end demand, yet they carry the highest amplification. Common patterns for extending visibility:

#### Pattern A: Cascaded release (hop-by-hop)

Each tier derives and releases its own forecast to the next tier. This is simple and respects contractual boundaries but compounds latency and distortion at each hop.

#### Pattern B: Broadcast of end-demand view

The OEM publishes a common end-demand forecast (often aggregated or masked) to all tiers in parallel. Each tier explodes it through its own BOM knowledge. This reduces compounding, but sub-tier suppliers need an authoritative mapping from their parts to OEM end items.

#### Pattern C: Network control tower

A shared platform ingests signals from multiple tiers, maintains a single network-level demand and supply model, and exposes tier-appropriate views. It enables detection of cross-tier conflicts and propagation of exceptions, but requires data-sharing agreements and a governance model.

#### Pattern D: Demand-sensing overlay

Near-real-time signals (POS, web orders, weather, event calendars) correct the short-term forecast before it is released, improving fidelity at the source so that every downstream tier benefits.

| Pattern | Compounding error | Latency | Contractual complexity | Typical adopter |
| --- | --- | --- | --- | --- |
| Cascaded release | High | High | Low | Most chains by default |
| Broadcast end-demand | Medium | Medium | Medium | Automotive, aerospace |
| Control tower | Low | Low | High | Mature, strategic networks |
| Demand-sensing overlay | Reduces source error | Low | Low (internal) | Consumer goods, retail |

### Reference Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Demand Signal Cascade Across Tiers (svg_diagram)</text>
<text x="380" y="48" text-anchor="middle" font-size="11" fill="#374151">Blue arrows: demand signals move upstream. Orange arrows: supply feedback moves back.</text>
<rect x="15" y="70" width="110" height="60" rx="6" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="70" y="96" text-anchor="middle" font-size="12" font-weight="bold" fill="#111827">End Customer</text>
<text x="70" y="114" text-anchor="middle" font-size="11" fill="#111827">Consumption</text>
<rect x="170" y="70" width="110" height="60" rx="6" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="225" y="96" text-anchor="middle" font-size="12" font-weight="bold" fill="#111827">OEM / Retailer</text>
<text x="225" y="114" text-anchor="middle" font-size="11" fill="#111827">Tier 0</text>
<rect x="325" y="70" width="110" height="60" rx="6" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="380" y="96" text-anchor="middle" font-size="12" font-weight="bold" fill="#111827">Tier 1</text>
<text x="380" y="114" text-anchor="middle" font-size="11" fill="#111827">Modules</text>
<rect x="480" y="70" width="110" height="60" rx="6" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="535" y="96" text-anchor="middle" font-size="12" font-weight="bold" fill="#111827">Tier 2</text>
<text x="535" y="114" text-anchor="middle" font-size="11" fill="#111827">Components</text>
<rect x="635" y="70" width="110" height="60" rx="6" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="690" y="96" text-anchor="middle" font-size="12" font-weight="bold" fill="#111827">Tier 3</text>
<text x="690" y="114" text-anchor="middle" font-size="11" fill="#111827">Raw materials</text>
<line x1="127" y1="88" x2="168" y2="88" stroke="#0369a1" stroke-width="2" marker-end="url(#arrR)" />
<line x1="282" y1="88" x2="323" y2="88" stroke="#0369a1" stroke-width="2" marker-end="url(#arrR)" />
<line x1="437" y1="88" x2="478" y2="88" stroke="#0369a1" stroke-width="2" marker-end="url(#arrR)" />
<line x1="592" y1="88" x2="633" y2="88" stroke="#0369a1" stroke-width="2" marker-end="url(#arrR)" />
<line x1="168" y1="112" x2="127" y2="112" stroke="#b45309" stroke-width="2" stroke-dasharray="4 3" marker-end="url(#arrL)" />
<line x1="323" y1="112" x2="282" y2="112" stroke="#b45309" stroke-width="2" stroke-dasharray="4 3" marker-end="url(#arrL)" />
<line x1="478" y1="112" x2="437" y2="112" stroke="#b45309" stroke-width="2" stroke-dasharray="4 3" marker-end="url(#arrL)" />
<line x1="633" y1="112" x2="592" y2="112" stroke="#b45309" stroke-width="2" stroke-dasharray="4 3" marker-end="url(#arrL)" />

<text x="70" y="152" text-anchor="middle" font-size="11" fill="`#111827`">POS /</text>

<text x="70" y="166" text-anchor="middle" font-size="11" fill="`#111827`">sell-through</text>

<text x="225" y="152" text-anchor="middle" font-size="11" fill="`#111827`">Forecast + firm</text>

<text x="225" y="166" text-anchor="middle" font-size="11" fill="`#111827`">orders (MPS)</text>

<text x="380" y="152" text-anchor="middle" font-size="11" fill="`#111827`">Planning and</text>

<text x="380" y="166" text-anchor="middle" font-size="11" fill="`#111827`">shipping schedules</text>

<text x="535" y="152" text-anchor="middle" font-size="11" fill="`#111827`">Derived component</text>

<text x="535" y="166" text-anchor="middle" font-size="11" fill="`#111827`">schedules</text>

<text x="690" y="152" text-anchor="middle" font-size="11" fill="`#111827`">Raw material</text>

<text x="690" y="166" text-anchor="middle" font-size="11" fill="`#111827`">orders</text>

<text x="380" y="205" text-anchor="middle" font-size="12" font-weight="bold" fill="`#111827`">Variance ratio of the signal emitted by each node (lower bound, L=2, p=5)</text>

<line x1="30" y1="340" x2="730" y2="340" stroke="#6b7280" stroke-width="1" />
<rect x="50" y="328" width="40" height="12" fill="#60a5fa" stroke="#1d4ed8" />
<text x="70" y="322" text-anchor="middle" font-size="11" fill="#111827">1.00</text>
<rect x="205" y="315" width="40" height="25" fill="#60a5fa" stroke="#1d4ed8" />
<text x="225" y="309" text-anchor="middle" font-size="11" fill="#111827">2.12</text>
<rect x="360" y="286" width="40" height="54" fill="#60a5fa" stroke="#1d4ed8" />
<text x="380" y="280" text-anchor="middle" font-size="11" fill="#111827">4.49</text>
<rect x="515" y="226" width="40" height="114" fill="#60a5fa" stroke="#1d4ed8" />
<text x="535" y="220" text-anchor="middle" font-size="11" fill="#111827">9.53</text>

<text x="690" y="335" text-anchor="middle" font-size="11" fill="`#111827`">n/a</text>

<text x="70" y="358" text-anchor="middle" font-size="11" fill="`#111827`">Customer</text>

<text x="225" y="358" text-anchor="middle" font-size="11" fill="`#111827`">OEM orders</text>

<text x="380" y="358" text-anchor="middle" font-size="11" fill="`#111827`">Tier 1 orders</text>

<text x="535" y="358" text-anchor="middle" font-size="11" fill="`#111827`">Tier 2 orders</text>

<text x="690" y="358" text-anchor="middle" font-size="11" fill="`#111827`">(end of chain)</text>

</svg>

#### Signal flow with feedback

```mermaid
sequenceDiagram
    autonumber
    participant C as End Customer
    participant O as OEM or Retailer
    participant T1 as Tier 1 Supplier
    participant T2 as Tier 2 Supplier
    participant T3 as Tier 3 Supplier
    C->>O: Purchases (POS / sell-through)
    O->>O: Consensus forecast, net against inventory
    O->>T1: Forecast release and firm orders
    T1->>T1: Explode BOM, apply yield and lead time
    T1->>T2: Derived forecast and firm orders
    T2->>T2: Net against stock, apply lot sizes
    T2->>T3: Derived raw material orders
    T3-->>T2: Order confirmation and constraints
    T2-->>T1: Confirmed dates and shortfalls
    T1-->>O: Confirmed dates and shortfalls
    O-->>O: Replan against constrained supply
```

#### Per-tier processing pipeline

Each node should implement the same logical pipeline, even if the tooling differs.

```mermaid
flowchart TD
    A[Receive upstream signal] --> B{Validate schema, version, calendar}
    B -- invalid --> X[Reject and notify sender]
    B -- valid --> C[Normalize units, SKUs, time buckets]
    C --> D[Net against inventory and scheduled receipts]
    D --> E[Apply policies: safety stock, lot size, yield]
    E --> F[Explode BOM into dependent demand]
    F --> G[Offset by lead time]
    G --> H[Tag lineage and confidence]
    H --> I[Publish signal to next tier]
    I --> J[Receive confirmation and constraints]
    J --> D
```

#### Logical components

| Component | Responsibility |
| --- | --- |
| Signal ingestion | Receives EDI, API, file, or event inputs; authenticates and validates them |
| Canonical data model | Maps partner-specific item, location, UoM, and calendar codes to internal identifiers |
| Planning engine | Netting, BOM explosion, lead-time offsetting, constraint checks |
| Signal registry | Stores versions and lineage so superseded or duplicate signals are detectable |
| Publication service | Generates outbound releases per partner contract and cadence |
| Exception manager | Flags past-due releases, out-of-band changes, and confirmation shortfalls |
| Analytics | Computes accuracy, bias, amplification, and latency metrics |

### Standards and Interfaces

| Domain | Standard or message | Purpose |
| --- | --- | --- |
| ANSI X12 EDI | 830 (Planning Schedule with Release Capability) | Rolling forecast and material release |
| ANSI X12 EDI | 862 (Shipping Schedule) | Short-horizon firm shipping requirements |
| ANSI X12 EDI | 850 / 855 (Purchase Order / PO Acknowledgment) | Firm order and supplier acceptance |
| ANSI X12 EDI | 856 (Advance Ship Notice) | Shipment notification |
| ANSI X12 EDI | 852 (Product Activity Data) | Sales and inventory position reporting |
| UN/EDIFACT | DELFOR, DELJIT | Delivery forecast and just-in-time delivery schedule |
| UN/EDIFACT | SLSRPT, INVRPT | Sales data and inventory reporting |
| RosettaNet | Forecasting-related Partner Interface Processes | XML-based forecast exchange in electronics (verify specific PIP numbers against current RosettaNet documentation) |
| Modern APIs | REST with webhooks, or event streaming | Low-latency signal and confirmation exchange |

Behavior of specific segments and qualifiers varies by trading partner implementation guides, so each relationship should confirm its mapping rules.

### Governance: Signal Contracts

A signal contract between adjacent tiers should state:

1. **Cadence**: how often releases are published (for example, weekly on a fixed day, or on event).
2. **Horizon**: how many periods ahead the signal extends, relative to the supplier's lead time.
3. **Status definitions**: what firm, planned, and informational mean.
4. **Flex bands and fences**: the permitted deviation by horizon zone.
5. **Cost of change**: who bears inventory or capacity cost when the customer breaches bands.
6. **Feedback obligations**: how quickly the supplier confirms or reports constraints.
7. **Lineage rules**: how derived signals reference their parents so demand is not double counted.
8. **Data quality SLAs**: acceptable error rates for identifiers, units, and calendars.

### Measuring Propagation Quality

| Metric | Formula or definition | What it reveals |
| --- | --- | --- |
| Weighted MAPE | $\dfrac{\sum_t \lvert A_t - F_t\rvert}{\sum_t A_t}$ | Forecast accuracy at the signal's source |
| Bias | $\dfrac{\sum_t (F_t - A_t)}{\sum_t A_t}$ | Systematic over- or under-forecasting |
| Bullwhip ratio | $\dfrac{\mathrm{Var}(O_k)}{\mathrm{Var}(D)}$ or the ratio of coefficients of variation | Amplification at tier $k$ |
| Signal latency | Time from customer change to visibility at tier $k$ | Responsiveness of the chain |
| Forecast churn | Week-over-week change in the same target bucket | Planning nervousness |
| Horizon coverage | Signal horizon divided by supplier lead time | Whether the supplier can plan on time |
| Inside-fence change rate | Share of changes made inside the frozen zone | Discipline of the customer |
| Cancellation or phantom-order rate | Cancelled quantity divided by ordered quantity | Evidence of shortage gaming |
| Sub-tier visibility coverage | Share of critical parts with line of sight to end demand | Reach of the visibility model |

### Failure Modes and Mitigations

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Double counting | Safety buffers or the same demand applied at several tiers | Lineage tags; explicit buffer ownership |
| Phantom demand | Order inflation during shortages | Allocation based on historical share; penalties for cancellations |
| Stale signals | Batch cycles and slow publication | Event-driven publication; shorter cycles at the OEM |
| Calendar or bucket mismatch | Weekly vs. daily grain; differing week definitions | Canonical calendar; explicit bucket metadata |
| Unit or SKU mismatch | Different part numbering and units | Canonical data model with maintained cross-references |
| Aggregation mismatch | Family-level forecast vs. SKU-level requirement | Disaggregation rules agreed in the contract |
| Version conflict | Out-of-order delivery of updates | Version numbers; idempotent processing |
| Lead-time blindness | Horizon shorter than cumulative lead time | Share longer-range forecasts; hold strategic buffers at deep tiers |
| No feedback loop | Supplier constraints never reach the planner | Mandatory confirmation and constraint messages |
| Lot-size amplification | Large minimum batches upstream | Smaller lots, consolidated ordering, shared logistics |

#### Mitigation strategy summary

- **Share end demand** as far upstream as contracts allow.
- **Shorten lead times** and **planning cycles**, since both appear directly in the amplification bound.
- **Reduce batching** through smaller or more frequent orders.
- **Stabilize pricing** to reduce forward buying.
- **Use allocation rules** tied to history, not to order size, during shortages.
- **Adopt VMI or consumption signals** where consumption is stable and visible.
- **Align contracts and metrics** so tiers are rewarded for stable, accurate signals.

### Implementation Checklist

1. Map the multi-tier network: items, nodes, lead times, and cumulative lead time per critical path.
2. Identify where signals are order-driven today and where forecast, schedule, or consumption signals are available.
3. Define a canonical signal schema with version, status, uncertainty, and lineage.
4. Agree on cadence, horizon, fences, and flex bands with each Tier 1 partner.
5. Choose a visibility pattern (cascade, broadcast, control tower) per product family.
6. Instrument the metrics above and baseline amplification by tier.
7. Pilot on one product family, then expand.

**Key Points**

- Demand signals are transformed at every tier, and each transformation can distort them.
- The signal horizon must exceed the cumulative lead time along the chain, or deep tiers will be planning late.
- Amplification grows multiplicatively with the number of independent forecasting stages and with lead time.
- Sharing end-customer demand reduces amplification but does not remove it.
- Lineage, versioning, and contracts are as important as the technical transport.
- Specific numeric results here depend on model assumptions, and actual behavior varies by chain, policy, and system configuration.

**Conclusion**

Demand signal propagation is the connective tissue of a tiered supply chain. The quality of the signal at each tier is determined by how it is derived (end demand versus orders), how fast it travels (latency), how far ahead it looks (horizon), and how it is governed (contracts, fences, lineage). Chains that treat propagation as a designed system, with canonical data, explicit horizons, shared end-demand views, and measured amplification, carry less buffer inventory and respond faster to change than chains that rely on order passing alone.

**Related Topics**

- Bullwhip effect: modeling and simulation under different inventory policies
- Collaborative planning, forecasting, and replenishment (CPFR) process design
- Demand sensing and short-horizon forecast correction
- Time fences, frozen horizons, and planning nervousness
- Vendor-managed inventory and consignment stock design
- Kanban sizing and e-kanban integration across tiers
- Multi-tier visibility and sub-tier supplier mapping
- Supply control towers and network digital twins
- EDI 830 / 862 and EDIFACT DELFOR / DELJIT implementation
- Allocation and rationing rules during shortages
- Safety stock placement across multi-echelon networks
- Signal contracts, flex bands, and risk-sharing mechanisms