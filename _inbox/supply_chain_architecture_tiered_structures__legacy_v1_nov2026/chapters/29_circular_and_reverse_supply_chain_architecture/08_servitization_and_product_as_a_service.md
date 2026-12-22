## Servitization and Product as a Service


### Introduction and Definitions

**Servitization** is the strategic transformation of a manufacturer or supplier from selling physical goods to selling integrated bundles of goods and services, and ultimately outcomes. The term was introduced by Vandermerwe and Rada (1988) and later developed by Neely, Baines, Lightfoot, and others.

**Product as a Service (PraaS)** is a specific business model within servitization where the **provider retains ownership** of the physical asset and the customer pays for access, usage, availability, or a delivered outcome. This document uses "PraaS" to avoid confusion with Platform as a Service, a cloud computing term that shares the abbreviation.

A **Product-Service System (PSS)** is a marketable set of products and services that jointly fulfill a user's need. PSS is the umbrella concept, servitization is the organizational journey, and PraaS is the ownership-retaining end of that journey.

| Concept | Scope | Ownership of Asset |
| --- | --- | --- |
| Servitization | Strategic and organizational shift toward services | Varies |
| Product-Service System (PSS) | Offering design (product plus service bundle) | Varies |
| Product as a Service (PraaS) | Business model where access or outcome is sold | Provider retains |

### Relevance to Circular and Reverse Supply Chain Architecture

In a sales model, title transfers at the point of sale. The asset leaves the manufacturer's supply chain, and end-of-life recovery depends on the customer, municipal systems, or third-party recyclers. In PraaS, the provider keeps title, so the provider:

- **Controls the return flow.** Reverse logistics becomes a planned, schedulable process instead of an uncertain inflow of used products.
- **Internalizes end-of-life cost and value.** Residual value, remanufacturing yield, and recycling cost enter the provider's own profit-and-loss calculation.
- **Gains incentives for longevity.** Revenue comes from usage or uptime, so durability, maintainability, modularity, and remanufacturability reduce cost-to-serve.
- **Gets data on the asset.** Telemetry makes returned-asset condition more predictable, which improves reuse, repair, and remanufacture decisions.

Circular benefits are not automatic. Added reverse transport, idle capacity in underutilized fleets, and rebound effects can offset environmental gains. Outcomes vary by product category, utilization, and network design.

### The Servitization Spectrum

Baines and Lightfoot describe a progression of service sophistication, and Oliva and Kallenberg (2003) describe the transition from product-centric to service-centric firms.

| Stage | Offering Type | Typical Services | Revenue Basis |
| --- | --- | --- | --- |
| 0 | Pure product | None | Unit sales |
| 1 | Base services | Delivery, installation, warranty | Unit sales plus fees |
| 2 | Intermediate services | Maintenance, repair, spare parts, upgrades | Service contracts |
| 3 | Advanced services | Capability, availability, usage-based contracts | Usage or availability |
| 4 | Outcome and PraaS | Provider owns and operates asset, sells result | Per outcome or per use |

### Product-Service System Typology

Tukker (2004) classifies PSS into three main categories.

| Category | Sub-type | Ownership | Example |
| --- | --- | --- | --- |
| Product-oriented | Product-related service, advice and consultancy | Customer | Maintenance contract, usage training |
| Use-oriented | Product lease, renting or sharing, product pooling | Provider | Equipment rental, shared tool fleets |
| Result-oriented | Activity management, pay per service unit, functional result | Provider | Pay per page, compressed air per cubic meter, lighting outcome |

Use-oriented and result-oriented types are the PraaS family, since ownership remains with the provider. A commonly cited framework of circular business models also lists "Product as a Service" alongside circular supplies, resource recovery, product life extension, and sharing platforms.

### Product as a Service Business Models and Pricing Metrics

| Model | Customer Pays For | Primary Provider Risk | Data Requirement | Typical Metric |
| --- | --- | --- | --- | --- |
| Lease or rental | Access over a fixed period | Residual value, maintenance cost | Low to moderate | Per month |
| Subscription with service bundle | Access plus maintenance and replacement | Failure rate, repair cost | Moderate | Per month per asset |
| Pay-per-use | Metered consumption | Utilization variability, under-recovery of fixed cost | High (metering) | Per hour, per page, per kilometer |
| Pooling or sharing | Access to a shared fleet | Fleet sizing vs. availability | High | Per booking, per day |
| Availability-based | Guaranteed uptime | Downtime penalties, spare parts delay | High (condition data) | Percent availability |
| Outcome-based | Delivered result | Whole-system performance | Very high | Per lumen-hour, per cubic meter, per cleaned area |

Moving down the table, revenue becomes more tightly coupled to asset performance. Provider risk, data requirements, and supply chain responsiveness requirements all increase.

### Reference Implementations

The following publicly documented offerings illustrate the pattern. Offerings, pricing, and contract terms change over time.

| Provider (Offering) | What Is Sold | Circular and Supply Chain Implication |
| --- | --- | --- |
| Rolls-Royce (TotalCare, derived from "power by the hour") | Engine maintenance charged per flight hour | Engine overhaul, spares pools, and component repair become provider-managed networks |
| Michelin Fleet Solutions | Truck tires charged per kilometer | Tire monitoring, retreading, and regrooving extend the casing life |
| Hilti Fleet Management | Tool access for a monthly fee, with repair and replacement | Tool fleets are repaired, refurbished, and redeployed by the provider |
| Kaeser (Sigma Air Utility) | Compressed air billed by volume | Provider owns, operates, and maintains compressors |
| Signify (Light as a Service) | Lighting outcome for a fee | Luminaires and modules designed for swap and refurbishment |
| Managed print providers (e.g., Xerox, Ricoh) | Per-page pricing with service | Device and cartridge take-back, remanufacturing |
| Mud Jeans (lease model) | Garment access | Returned garments are recycled into new material |

### Supply Chain Architecture Under Servitization

#### The Four Flows

| Flow | Traditional Sales Model | Product as a Service Model |
| --- | --- | --- |
| Title and ownership | Transfers to customer at sale | Remains with provider for the full lifecycle |
| Physical | Forward only; end of life leaves the chain | Forward, service loop, and reverse loop under provider control |
| Financial | One-time revenue; aftermarket for spares | Recurring revenue; provider carries capital and residual risk |
| Information | Sparse after point of sale | Continuous telemetry on usage and condition |

#### Tiered Structure Shifts

A **tier** is a position in the supplier network, with Tier-1 supplying the OEM directly, Tier-2 supplying Tier-1, and so on. Servitization changes what each tier is paid for and what it must provide.

| Tier or Actor | Traditional Role | Role Under PraaS | Key Architecture Requirement |
| --- | --- | --- | --- |
| Tier-3 (materials) | Sells virgin material by volume | Competes with recovered material streams | Material passports, secondary material contracts |
| Tier-2 (components) | Sells components per unit | Designs for disassembly and reuse; may supply components as a service | Take-back terms, core credit mechanisms |
| Tier-1 (modules) | Sells modules per unit | Co-owns or services modules in reman loops | Warranty alignment, data sharing, repair capability |
| OEM / provider | Manufactures and sells | Owns assets, operates service network, sells outcomes | Asset register, contract engine, capital planning |
| Distributor / channel | Resells and ships | Becomes installer, depot operator, and last-mile and reverse partner | Service-level agreements, serialized tracking |
| Customer | Owns and operates | Uses and is billed by metric | Usage conditions, return obligations |
| Enablers | Peripheral | Core: financier, insurer, IoT vendor, 3PL or 4PL, refurbisher, recycler | Standard interfaces and data exchange |

A **core** is a used unit returned for remanufacture. In a core-credit mechanism, a supplier or provider issues credit or deposit refunds when used units are returned.

#### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 870 470" width="870" height="470" font-family="Arial, Helvetica, sans-serif">
<title>Servitized Circular Supply Chain Architecture (svg_diagram)</title>
<rect x="0" y="0" width="870" height="470" fill="#ffffff" />
<text x="435" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Servitized Circular Supply Chain Architecture (svg_diagram)</text>
<text x="20" y="52" font-size="12" font-weight="bold" fill="#1f4e79">FORWARD AND USE FLOW (left to right)</text>
<rect x="20" y="60" width="150" height="70" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="95" y="90" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Tier-3 Materials</text>
<text x="95" y="110" text-anchor="middle" font-size="11" fill="#111111">virgin and recovered</text>
<rect x="190" y="60" width="150" height="70" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="265" y="90" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Tier-2 Components</text>
<text x="265" y="110" text-anchor="middle" font-size="11" fill="#111111">design for reman</text>
<rect x="360" y="60" width="150" height="70" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="435" y="90" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Tier-1 Modules</text>
<text x="435" y="110" text-anchor="middle" font-size="11" fill="#111111">swappable, serialized</text>
<rect x="530" y="60" width="150" height="70" rx="6" fill="#fff2cc" stroke="#7f6000" />
<text x="605" y="90" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">OEM / Provider</text>
<text x="605" y="110" text-anchor="middle" font-size="11" fill="#111111">owns asset, sells outcome</text>
<rect x="700" y="60" width="150" height="70" rx="6" fill="#fce4d6" stroke="#843c0c" />
<text x="775" y="90" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Customer Site</text>
<text x="775" y="110" text-anchor="middle" font-size="11" fill="#111111">use phase, metered</text>
<line x1="170" y1="95" x2="190" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#sca)" />
<line x1="340" y1="95" x2="360" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#sca)" />
<line x1="510" y1="95" x2="530" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#sca)" />
<line x1="680" y1="95" x2="700" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#sca)" />
<text x="20" y="220" font-size="12" font-weight="bold" fill="#38761d">REVERSE AND SERVICE FLOW (right to left)</text>
<rect x="700" y="230" width="150" height="70" rx="6" fill="#e2f0d9" stroke="#38761d" />
<text x="775" y="260" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Return and Swap</text>
<text x="775" y="280" text-anchor="middle" font-size="11" fill="#111111">reverse logistics, 3PL</text>
<rect x="530" y="230" width="150" height="70" rx="6" fill="#e2f0d9" stroke="#38761d" />
<text x="605" y="260" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Triage and Grading</text>
<text x="605" y="280" text-anchor="middle" font-size="11" fill="#111111">condition, data, value</text>
<rect x="360" y="230" width="150" height="70" rx="6" fill="#e2f0d9" stroke="#38761d" />
<text x="435" y="260" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Refurbish / Reman</text>
<text x="435" y="280" text-anchor="middle" font-size="11" fill="#111111">hubs and partner shops</text>
<rect x="190" y="230" width="150" height="70" rx="6" fill="#e2f0d9" stroke="#38761d" />
<text x="265" y="260" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Harvest and Spares</text>
<text x="265" y="280" text-anchor="middle" font-size="11" fill="#111111">rotable parts pool</text>
<rect x="20" y="230" width="150" height="70" rx="6" fill="#e2f0d9" stroke="#38761d" />
<text x="95" y="260" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Recycle / Recover</text>
<text x="95" y="280" text-anchor="middle" font-size="11" fill="#111111">material recovery</text>
<line x1="700" y1="265" x2="680" y2="265" stroke="#333333" stroke-width="1.5" marker-end="url(#sca)" />
<line x1="530" y1="265" x2="510" y2="265" stroke="#333333" stroke-width="1.5" marker-end="url(#sca)" />
<line x1="360" y1="265" x2="340" y2="265" stroke="#333333" stroke-width="1.5" marker-end="url(#sca)" />
<line x1="190" y1="265" x2="170" y2="265" stroke="#333333" stroke-width="1.5" marker-end="url(#sca)" />
<line x1="775" y1="130" x2="775" y2="230" stroke="#333333" stroke-width="1.5" marker-end="url(#sca)" />
<text x="781" y="185" font-size="10" fill="#111111">return or swap</text>
<line x1="605" y1="230" x2="605" y2="130" stroke="#333333" stroke-width="1.5" marker-end="url(#sca)" />
<text x="611" y="185" font-size="10" fill="#111111">redeploy</text>
<line x1="435" y1="230" x2="435" y2="130" stroke="#333333" stroke-width="1.5" marker-end="url(#sca)" />
<text x="441" y="185" font-size="10" fill="#111111">reman modules</text>
<line x1="265" y1="230" x2="265" y2="130" stroke="#333333" stroke-width="1.5" marker-end="url(#sca)" />
<text x="271" y="185" font-size="10" fill="#111111">recovered parts</text>
<line x1="95" y1="230" x2="95" y2="130" stroke="#333333" stroke-width="1.5" marker-end="url(#sca)" />
<text x="101" y="185" font-size="10" fill="#111111">recovered material</text>
<line x1="95" y1="300" x2="95" y2="340" stroke="#333333" stroke-width="1.2" stroke-dasharray="4 3" />
<line x1="435" y1="300" x2="435" y2="340" stroke="#333333" stroke-width="1.2" stroke-dasharray="4 3" />
<line x1="775" y1="300" x2="775" y2="340" stroke="#333333" stroke-width="1.2" stroke-dasharray="4 3" />
<rect x="20" y="340" width="830" height="100" rx="6" fill="#f2f2f2" stroke="#595959" />
<text x="435" y="362" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">ENABLEMENT LAYER</text>
<text x="123" y="392" text-anchor="middle" font-size="11" fill="#111111">IoT telemetry</text>
<text x="123" y="408" text-anchor="middle" font-size="11" fill="#111111">and metering</text>
<text x="330" y="392" text-anchor="middle" font-size="11" fill="#111111">Digital product passport</text>
<text x="330" y="408" text-anchor="middle" font-size="11" fill="#111111">and asset register</text>
<text x="538" y="392" text-anchor="middle" font-size="11" fill="#111111">Asset financing and</text>
<text x="538" y="408" text-anchor="middle" font-size="11" fill="#111111">residual value</text>
<text x="745" y="392" text-anchor="middle" font-size="11" fill="#111111">Contracts, SLAs</text>
<text x="745" y="408" text-anchor="middle" font-size="11" fill="#111111">and analytics</text>
<text x="435" y="460" text-anchor="middle" font-size="11" font-style="italic" fill="#111111">Data, finance, and contracts bind every tier to the asset lifecycle</text>
</svg>

#### Forward, Service, and Reverse Networks

A servitized network combines three physical networks with different design drivers.

| Network | Purpose | Primary Design Driver | Typical Nodes |
| --- | --- | --- | --- |
| Forward | Produce and deploy assets | Cost, lead time | Factories, DCs, installers |
| Service | Keep assets running | Response time, availability | Field service bases, regional depots, spares stockpoints |
| Reverse | Recover value at end of use | Return density, core quality variance, transport cost | Collection points, triage centers, reman hubs, recyclers |

Common network design decisions include:

- **Centralized vs. regional remanufacturing.** Central hubs benefit from scale and specialized equipment. Regional depots shorten turnaround for availability-critical contracts.
- **Co-location of forward and reverse flows.** Backhauling returns on outbound delivery vehicles reduces empty miles.
- **Cross-border movement.** Whether a returned unit is classified as a used product or as waste can determine regulatory treatment (for example, under the Basel Convention for transboundary waste movement). Classification rules vary by jurisdiction.

### Asset Lifecycle Management

The provider manages each serialized asset through a lifecycle with defined states. The state machine below is a typical model.

```mermaid
stateDiagram-v2
    [*] --> Provisioned
    Provisioned --> Deployed: install and commission
    Deployed --> InUse: metering starts
    InUse --> Monitored: telemetry stream
    Monitored --> InUse: healthy
    Monitored --> Serviced: fault or predicted failure
    Serviced --> InUse: repaired on site
    Serviced --> Returned: swap out unit
    InUse --> Returned: contract end or upgrade
    Returned --> Triage
    Triage --> Redeploy: grade A
    Triage --> Refurbished: grade B
    Triage --> Remanufactured: grade C
    Triage --> Harvested: grade D
    Triage --> Recycled: end of life
    Redeploy --> Deployed
    Refurbished --> Provisioned
    Remanufactured --> Provisioned
    Harvested --> [*]
    Recycled --> [*]
```

**Return disposition routes**

| Route | Description | Typical Trigger |
| --- | --- | --- |
| Reuse (redeploy) | Clean, test, and send to a new customer | Low wear, current specification |
| Refurbish | Repair or replace worn components, restore function | Moderate wear |
| Remanufacture | Disassemble to component level, rebuild to a specified performance standard | High-value assets with robust cores |
| Harvest (cannibalize) | Extract working parts as spares | Obsolete or damaged assets |
| Recycle | Recover materials | No functional or economic recovery path |

### Data and Metering Architecture

Usage-based and outcome-based billing, SLA enforcement, and predictive maintenance all depend on trustworthy asset data.

```mermaid
flowchart LR
    A["Asset sensors and edge gateway"] --> B["Message broker"]
    B --> C["Time-series store"]
    C --> D["Metering and rating engine"]
    D --> E["Billing and invoicing"]
    E --> F["ERP and revenue accounting"]
    C --> G["Condition monitoring and prognostics"]
    G --> H["Service work orders"]
    H --> I["Spare parts and rotable planning"]
    I --> J["Field service and repair depots"]
    J --> K["Return and reman flow"]
    K --> L["Asset register and digital passport"]
    L --> D
    G --> M["Contract KPI and SLA engine"]
    M --> E
```

Architectural considerations include:

- **Meter integrity.** Billing disputes arise when meters drift, go offline, or are tampered with. Tamper detection, signed telemetry, and estimation rules for data gaps should be written into the contract.
- **Data ownership and access.** The contract should specify who owns operational data, who may use it for product improvement, and what the customer may export.
- **Digital product passport.** Regulatory initiatives such as the EU Ecodesign for Sustainable Products Regulation introduce digital product passports, which give recyclers and repairers structured information on composition and repairability. Scope and timing vary by product group.
- **Cybersecurity.** Connected assets expand the attack surface, so device identity, over-the-air update control, and network segmentation are part of the service design.

### Quantitative Foundations

#### Levelized Price per Usage Unit

The provider must recover the net cost of the asset over its contract life. A levelized price discounts costs and usage to present value:

$$p = \frac{\left(C_{acq} + \sum_{t=1}^{T}\frac{C_{ops,t}}{(1+r)^t} - \frac{V_{res}}{(1+r)^T}\right)(1+m)}{\sum_{t=1}^{T}\frac{U_t}{(1+r)^t}}$$

Where:

- $p$ is the price per usage unit.
- $C_{acq}$ is the acquisition or manufacturing cost.
- $C_{ops,t}$ is the cost to operate, maintain, and transport in period $t$.
- $V_{res}$ is the net residual value at contract end after recovery costs.
- $r$ is the discount rate (cost of capital).
- $m$ is the target margin rate.
- $U_t$ is the expected usage in period $t$.
- $T$ is the contract term.

Residual value is a key lever. Higher $V_{res}$, driven by design for remanufacture, reduces the price needed to recover cost, which is a direct financial link between circular design and commercial competitiveness.

#### Customer Break-Even Utilization

Let $F$ be the customer's fixed annual ownership cost (depreciation, capital cost, insurance), $v$ the variable cost per usage unit when owning, and $p$ the service price per unit. When $p > v$, the break-even usage is:

$$U^{*} = \frac{F}{p - v}$$

Customers with annual usage below $U^{*}$ are better off with the service on cost alone. For example, with $F = \$18{,}000$ per year, $v = \$4$ per hour, and $p = \$17$ per hour, $U^{*} = 18000/13 \approx 1385$ hours per year. This simple model ignores risk transfer, flexibility, and financing benefits, which typically favor the service further.

#### Operational Availability

For availability-based contracts, operational availability is:

$$A_o = \frac{MTBF}{MTBF + MTTR + MLDT}$$

Where $MTBF$ is mean time between failures, $MTTR$ is mean time to repair, and $MLDT$ is mean logistics delay time (waiting for parts, technicians, or transport). With $MTBF = 400$ h, $MTTR = 6$ h, and $MLDT = 14$ h, $A_o = 400/420 \approx 95.2\%$. Positioning spares closer to the asset and reducing $MLDT$ to 4 h gives $A_o = 400/410 \approx 97.6\%$. In many availability contracts, logistics delay is the biggest controllable term.

#### Rotable Pool Sizing

A **rotable** is a repairable component that cycles between installed use, repair, and stock. The number of units in the repair pipeline equals failure rate times cycle time (Little's Law, which states that average items in a system equal arrival rate times average time in system):

$$\mu = \lambda \cdot T_{cycle}$$

Under standard assumptions (Poisson failures and ample repair capacity), the number of units in the pipeline is Poisson-distributed with mean $\mu$ (a result related to Palm's theorem). The pool size $S$ for a target fill probability $\alpha$ is the smallest $S$ such that:

$$\sum_{k=0}^{S}\frac{e^{-\mu}\mu^{k}}{k!} \ge \alpha$$

For $\lambda = 0.5$ failures per day and $T_{cycle} = 4$ days, $\mu = 2$ and a 95% target requires $S = 5$ units. If repair and transit turnaround is cut to 2 days, $\mu = 1$ and $S = 3$. Reducing repair turnaround time is often the cheapest way to shrink the pool and the capital tied up in it. For multi-location networks, the classical multi-echelon approach (the METRIC family of models) extends this logic across depots and bases.

#### Risk Pooling

When $n$ customers or sites with independent, identically distributed demand (standard deviation $\sigma$ each) share a pooled stock, required safety stock scales with the square root of $n$:

$$SS_{pooled} = z\,\sigma\sqrt{n} \qquad \text{vs.} \qquad SS_{separate} = n\,z\,\sigma$$

With $n = 9$, $z = 1.65$, and $\sigma = 10$ units, separate stock is 148.5 units and pooled stock is 49.5 units, a reduction of about 67%. [Inference] Real reductions are usually smaller when demand is correlated across sites (for example, from shared weather or seasonality) or when transfer times between sites are long.

#### End-of-Life Route Selection

For a returned asset in quality grade $g$, choose the route $k$ that maximizes net recovery value:

$$k^{*} = \arg\max_{k \in \{reuse,\,refurbish,\,reman,\,harvest,\,recycle\}} \left(V_{k}(g) - C_{k}(g)\right)$$

Where $V_k(g)$ is the value realized through route $k$ and $C_k(g)$ is its processing cost. Telemetry-informed grading improves the accuracy of $g$ before disassembly.

### Worked Scenario

**Example**

An industrial lighting provider moves from selling luminaires to selling illumination for a monthly fee.

1. **Design.** Luminaires are modular, with a replaceable driver, LED engine, and optic. Each module carries a serial number linked to a digital record.
2. **Contract.** The customer pays per month with a performance floor (minimum illumination level and fixture availability). The provider owns all fixtures and takes them back.
3. **Operation.** Telemetry reports operating hours, temperature, and driver health. A rising driver temperature trend triggers a predictive work order.
4. **Service.** A technician swaps the driver from a regional rotable pool instead of replacing the whole fixture. The failed driver enters the repair loop.
5. **Reverse flow.** At contract end or relamping, fixtures return to a hub. Triage grades them by operating history and test results. Good units are redeployed, worn ones get new LED engines, and unrecoverable ones are harvested or recycled.
6. **Supplier alignment.** The driver supplier (a Tier-2 supplier) receives returned cores under a core-credit agreement and provides refurbished drivers back to the pool.

### Practical Pricing and Billing Calculator

**Example**

The following Python code implements a levelized price calculation, a monthly rating function with an availability SLA credit, and a rotable pool sizing function.

```python
import math

def levelized_price(acq_cost, residual_value, annual_ops_cost,
                    annual_usage, years, discount_rate, margin_rate):
    pv_cost = acq_cost
    pv_usage = 0.0
    for t in range(1, years + 1):
        df = 1.0 / (1.0 + discount_rate) ** t
        pv_cost += annual_ops_cost * df
        pv_usage += annual_usage * df
    pv_cost -= residual_value / (1.0 + discount_rate) ** years
    return pv_cost * (1.0 + margin_rate) / pv_usage

def monthly_invoice(hours_used, min_commit_hours, rate_per_hour,
                    base_fee, uptime_pct, sla_target_pct,
                    credit_pct_per_point, credit_cap_pct):
    billable = max(hours_used, min_commit_hours)
    gross = base_fee + billable * rate_per_hour
    shortfall = max(0.0, sla_target_pct - uptime_pct)
    credit_pct = min(shortfall * credit_pct_per_point, credit_cap_pct)
    credit = round(gross * credit_pct / 100.0, 2)
    return {
        "billable_hours": billable,
        "gross_charge": round(gross, 2),
        "sla_credit": credit,
        "net_invoice": round(gross - credit, 2),
    }

def rotable_pool_size(failure_rate_per_day, cycle_time_days, target_fill):
    mu = failure_rate_per_day * cycle_time_days
    cumulative, k = 0.0, 0
    while True:
        cumulative += math.exp(-mu) * mu ** k / math.factorial(k)
        if cumulative >= target_fill:
            return k
        k += 1

price = levelized_price(
    acq_cost=100_000, residual_value=30_000, annual_ops_cost=8_000,
    annual_usage=2_000, years=5, discount_rate=0.08, margin_rate=0.15,
)
print(f"Levelized price per machine-hour: {price:.2f}")

# Contract rate set above the levelized price to cover risk buffer
print(monthly_invoice(
    hours_used=140, min_commit_hours=150, rate_per_hour=17.00,
    base_fee=500.0, uptime_pct=97.5, sla_target_pct=99.0,
    credit_pct_per_point=2.0, credit_cap_pct=20.0,
))

print("Rotable pool at 4-day repair cycle:", rotable_pool_size(0.5, 4, 0.95))
print("Rotable pool at 2-day repair cycle:", rotable_pool_size(0.5, 2, 0.95))
```

**Output**

```text
Levelized price per machine-hour: 16.06
{'billable_hours': 150, 'gross_charge': 3050.0, 'sla_credit': 91.5, 'net_invoice': 2958.5}
Rotable pool at 4-day repair cycle: 5
Rotable pool at 2-day repair cycle: 3
```

The code is a simplified illustration. Real contracts add escalation clauses, usage tiers, damage and misuse fees, force majeure terms, and data-gap estimation rules, so behavior varies by contract design.

### Incentive Alignment and Design Principles

| Design Objective | Sales Model Incentive | PraaS Incentive |
| --- | --- | --- |
| Durability | Longer life can reduce repeat sales | Longer life lowers cost per usage unit |
| Maintainability | Often secondary, since repair revenue accrues from the aftermarket | Lowers cost-to-serve and downtime |
| Modularity and standardization | Optional | Supports swap, upgrade, and reman |
| Remanufacturability | Rarely priced in | Raises $V_{res}$ directly |
| Data capture | Optional feature | Required for billing, SLAs, and planning |

**Design for Servitization principles**

- **Design for disassembly and reman.** Use reversible fasteners, standardized interfaces, and wear parts that can be replaced independently of the core structure.
- **Design for instrumentation.** Embed sensors and secure communications from the start.
- **Design for upgradability.** Software and modular hardware upgrades keep deployed assets competitive without new unit sales.
- **Identify and serialize.** Track at asset and critical-component level so lifecycle state and history are traceable.

**Moral hazard and customer behavior.** Because customers do not own the asset, they may under-maintain it or use it harshly. Typical mitigations are telemetry-based usage tiers, misuse and damage clauses, operating condition limits, and training.

### Risks and Failure Modes

| Risk | Description | Mitigation |
| --- | --- | --- |
| Servitization paradox | Firms invest heavily in services but see costs rise faster than revenue (Gebauer et al., service paradox research) | Phased transition, cost-to-serve tracking, pricing discipline |
| Capital intensity | Provider carries the asset on its balance sheet | Asset-backed financing, special-purpose vehicles, finance partners |
| Residual value risk | Actual end-of-life value falls below plan (technology change, market glut) | Conservative estimates, buy-back guarantees, redeployment options |
| Utilization risk | Under-used assets fail to recover fixed cost | Minimum commitments, base fees, pooled deployment |
| Credit risk | Customers fail to pay or become insolvent | Credit assessment, remote disablement where legal, asset recovery clauses |
| Return leakage | Assets are lost, damaged, or delayed in return | Track and trace, return deposits, contractual penalties |
| Service network underinvestment | Parts or technicians are not available when SLAs require them | Spares modeling, depot design, partner networks |
| Data and cyber risk | Connected assets are compromised or data disputes arise | Security by design, clear data rights |
| Rebound effects | Lower access cost raises overall consumption [Inference: magnitude varies by category] | Usage caps, outcome-based metrics tied to efficiency |

### Contractual, Financial, and Regulatory Considerations

- **Contract structure.** Typical elements are term, usage or outcome metric, minimum commitment, SLA definitions, measurement and dispute rules, maintenance responsibilities, customer duties, return and inspection conditions, damage fees, data rights, and termination or buy-out terms.
- **Back-to-back supplier agreements.** Provider commitments (availability, repair turnaround) should be mirrored in performance-based terms with Tier-1 and Tier-2 suppliers, including warranty pass-through, core credits, and consignment or vendor-managed stock of spares.
- **Accounting.** Lease classification and revenue recognition for mixed lease-and-service contracts can follow lease accounting standards (such as IFRS 16 or ASC 842 for lessors) and revenue standards (such as IFRS 15 or ASC 606). Treatment depends on contract specifics and jurisdiction, so qualified advisors should review it.
- **Regulation.** Relevant regimes include extended producer responsibility, waste electrical and electronic equipment rules, right-to-repair requirements, ecodesign rules, and transboundary waste controls. Requirements differ by country and change over time.
- **Insurance.** Provider-owned assets at customer sites need coverage for loss, damage, and liability, with clear allocation in the contract.

### KPIs and Performance Management

| Category | KPI | Definition |
| --- | --- | --- |
| Commercial | Contract NPV, revenue per asset | Discounted contract margin; recurring revenue per deployed asset |
| Utilization | Asset utilization rate | Productive hours divided by available hours |
| Reliability | MTBF, MTTR, $A_o$ | Failure interval, repair time, operational availability |
| Service logistics | Repair turnaround time, first-time fix rate, parts fill rate | Cycle time for repairs; share of jobs fixed in one visit; share of parts requests met from stock |
| Reverse logistics | Return rate, core recovery rate, return cycle time | Share of assets returned on schedule; share of cores recovered; time from end of use to triage |
| Recovery | Reman yield, residual value realization | Share of returned assets rebuilt successfully; actual vs. planned residual value |
| Circularity | Reuse rate, material recovery rate | Share of assets redeployed; share of material recovered |
| Customer | SLA compliance, churn, dispute rate | Percentage of SLA targets met; customer attrition; billing disputes |

Residual value retention is a useful ratio: $RVR = V_{res,actual}/C_{acq}$. Comparing it to the planned figure shows how well design and recovery assumptions hold up.

For a standardized circularity measure, the Material Circularity Indicator (from the Ellen MacArthur Foundation) scores products between 0 and 1. In simplified form it is $MCI = 1 - LFI \cdot F(X)$, where $LFI$ is the linear flow index and $F(X) = 0.9/X$ depends on a utility factor $X$ that reflects lifetime and intensity of use relative to an industry average. The published methodology defines the full inputs and bounds.

### Implementation Roadmap

**Maturity stages**

1. **Product plus service.** Add installation, warranty, and spare parts offerings.
2. **Service contracts.** Offer maintenance and repair under fixed-price or time-and-materials contracts.
3. **Lease or rental.** Retain ownership and offer fixed-term access with bundled service.
4. **Usage- or availability-based.** Meter usage or measure uptime and price accordingly.
5. **Outcome-based.** Sell the result and take responsibility for whole-system performance.
6. **Ecosystem orchestration.** Coordinate suppliers, financiers, and service partners through shared data and standards.

**Transition steps**

1. Assess product and customer segments for fit. Favor high-value assets, uneven customer utilization, high maintenance burden, and recoverable core value.
2. Model unit economics with the levelized price approach and test sensitivity to utilization, failure rate, and residual value.
3. Instrument a pilot fleet, with serialization and telemetry, before scaling contracts.
4. Design the service and reverse network, including depots, rotable pools, triage, and reman capacity or partners.
5. Rework supplier agreements to include core credits, take-back, and performance clauses.
6. Build or integrate billing, metering, and asset register systems.
7. Secure financing and insurance for the asset base.
8. Pilot with selected customers, monitor KPIs, and refine pricing and network design before scaling.

### Key Points and Conclusion

**Key Points**

- Servitization is the strategic shift from selling goods to selling goods plus services and outcomes, and PraaS is the ownership-retaining form of that shift.
- Retaining ownership aligns provider economics with durability, maintainability, and remanufacturability, and turns reverse logistics into a core capability.
- Tier structures shift: suppliers are drawn into take-back, core-credit, and performance-based arrangements, and channel partners become service and reverse logistics nodes.
- Three networks (forward, service, and reverse) must be designed together, supported by a data, finance, and contract layer.
- Levelized pricing, operational availability, rotable pool sizing, and risk pooling are the core quantitative tools.
- Principal risks are capital intensity, residual value, utilization, return leakage, and the servitization paradox, and each needs explicit mitigation.

**Conclusion**

Servitization and Product as a Service change a supply chain from a linear chain that ends at the point of sale into a closed-loop system managed around the asset's whole lifecycle. The provider's balance sheet, service network, reverse logistics, and data platform become integrated parts of one architecture. Success depends on matching contract models to product characteristics and customer behavior, designing assets for service and recovery, and sizing spares and repair capacity to meet commitments at acceptable cost. Circular outcomes follow from these choices and are not guaranteed by the business model alone.

**Related Topics**

- Product-Service System design and modular product architecture
- Design for disassembly, remanufacturing, and refurbishment
- Core acquisition and core management
- Multi-echelon spare parts inventory optimization
- Reverse logistics network design
- Asset-backed financing and residual value management
- IoT metering, digital twins, and predictive maintenance
- Digital product passports and material traceability
- Extended producer responsibility and right-to-repair regulation
- Circularity measurement (Material Circularity Indicator and related metrics)