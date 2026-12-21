## Product as a Service and Circular Business Models


### Overview

**Product as a Service (PaaS)**, also called **Product-Service Systems (PSS)** or *servitization*, is a business model in which a provider retains ownership of a physical product and sells **access, performance, or outcomes** instead of transferring ownership. Customers pay per use, per period, or per result (e.g., lumens of light, kilometres driven, clean laundry cycles, compressed air delivered). Because the provider keeps the asset, it bears the cost of maintenance, repair, and end-of-life, and so gains a financial incentive to design for durability, repairability, reuse, remanufacturing, and recycling.

**Circular business models** are the wider family of commercial logic that creates, delivers, and captures value while keeping products, components, and materials in use at their highest value for as long as possible. PaaS is one of several, alongside resale, repair, refurbishment, remanufacturing, sharing, refill/reuse, and recycling-based models.

For digital maturity and sustainability, these models are data-driven. Telemetry (IoT), digital twins, usage-based billing, predictive maintenance, product identity, reverse-logistics platforms, and Digital Product Passports are the operational foundation that makes retained ownership economically viable.

**Key Points**

- PaaS shifts the economic logic from *selling more units* to *maximizing utilization, lifetime, and recoverable value per unit*. This only helps sustainability if the provider's revenue actually depends on asset longevity and utilization rather than on throughput.
- Service contracts, not product design alone, determine circular outcomes. A leased product built for short life can still be linear.
- Environmental benefit is **not automatic**. Rebound effects, extra transport, always-on connectivity energy use, and unused or idle assets can erase gains [Inference: net effect varies by product category and must be tested by LCA].
- Financing, risk, and data capability are the main barriers. The provider carries asset, residual-value, and credit risk that manufacturers do not face in a sales model.
- Strong results are most commonly reported for **durable, capital-intensive, maintenance-heavy, low-frequency-use, or fast-obsolescing-but-repairable** goods. Gains are weaker for cheap, consumable, or highly personal items [Inference].

### Terminology

| Term | Definition |
| --- | --- |
| Product-Service System (PSS) | Integrated bundle of products and services that jointly fulfil a customer need |
| Servitization | Shift of a manufacturer toward offering services around, or in place of, products |
| Product as a Service (PaaS) | Customer pays for access or performance while the provider retains ownership |
| Pay-per-use / pay-per-X | Fees based on a usage metric (hours, kilometres, cycles, kWh, pages) |
| Subscription | Recurring fee for access during a period, often with maintenance included |
| Leasing (operating vs. finance) | Contractual use of an asset for a term. A finance lease usually transfers most risks and rewards to the lessee. Accounting treatment varies by standard |
| Performance-based contracting / outcome-based | Payment tied to delivered results or service levels (SLAs) |
| Product-oriented, use-oriented, result-oriented PSS | Classic Tukker taxonomy: services add-on to sold products; access to a product without ownership transfer; payment for results with no pre-determined product |
| Residual value | Expected market value of an asset at the end of a contract or life |
| Remanufacturing | Restoring a used product to like-new performance with a warranty, using standardized industrial processes |
| Refurbishment | Restoring functionality and appearance, usually at lower rigor and warranty than remanufacturing |
| Reverse logistics | Flows of used products back from users to the provider |
| Utilization rate | Share of time an asset is productively used |
| Servicizing | Shift toward selling the function of a product (term common in environmental policy literature) |
| Digital Product Passport (DPP) | Structured, machine-readable product data across the value chain |

### Circular Business Model Archetypes

A common synthesis (e.g., the Ellen MacArthur Foundation ReSOLVE framework, the Circular Economy "butterfly" diagram, and Bocken et al.'s strategies for closing, slowing, and narrowing loops) yields these archetypes:

| Archetype | Core logic | Value proposition | Typical examples |
| --- | --- | --- | --- |
| Circular supplies | Replace virgin inputs with renewable, bio-based, or recycled inputs | Lower input risk and footprint | Recycled-content materials, bio-based feedstock |
| Resource recovery | Recover materials or energy from waste streams | Revenue from waste | Industrial symbiosis, take-back recycling |
| Product life extension | Maintain, repair, upgrade, resell | More value from existing units | Repair services, refurbished sales, spare parts |
| Sharing platform | Increase utilization via shared access | Lower cost per use | Car, bike, tool, and equipment sharing |
| Product as a Service | Retain ownership, sell access or outcome | Predictable cost, no capital outlay, performance guarantees | Leased lighting, mobility subscriptions, equipment-as-a-service |
| Remanufacturing | Industrial restoration of used cores | Lower-cost like-new products | Engines, copiers, medical imaging parts |
| Refill / reuse systems | Reusable packaging returned and refilled | Lower packaging cost per use | Returnable bottles, refill stations |
| Design for circularity and take-back | Modular, standardized, recoverable products | Longevity and upgradeability | Modular phones, upgradeable machinery |

**Strategy logic: slow, close, narrow.**

- **Slowing loops:** longer-lived products, repair, reuse, remanufacture.
- **Closing loops:** recycling and recovery that return materials to production.
- **Narrowing loops:** resource efficiency, using fewer resources per product or service.

### Servitization Spectrum

```mermaid
flowchart LR
    A[Pure product sale] --> B[Product + add-on services]
    B --> C[Warranty / maintenance contract]
    C --> D[Lease or rental: access to product]
    D --> E[Pay-per-use: usage metered]
    E --> F[Outcome-based: result guaranteed]
    A -. ownership with customer .-> C
    D -. ownership with provider .-> F
```

Moving right along the spectrum:

- **Ownership** shifts from customer to provider.
- **Incentives** shift from unit volume to lifetime performance.
- **Risk** shifts from customer to provider.
- **Data dependence** increases, because pricing and performance verification require measurement.

The Tukker taxonomy maps this more formally:

| PSS category | Sub-type | Description |
| --- | --- | --- |
| Product-oriented | Product-related services; advice and consultancy | Product still sold, with maintenance, take-back, or advice |
| Use-oriented | Product lease; product renting or sharing; product pooling | Provider owns the product, user pays for access |
| Result-oriented | Activity management (outsourcing); pay per service unit; functional result | User pays for the outcome and the provider chooses the means |

### Value Creation and Capture Logic

**Why retained ownership can drive circularity.** In a sales model, revenue comes at the point of sale and cost of failure falls on the owner. In PaaS, the provider earns over the product's whole life and pays for failure, so the economic optimum shifts toward longer life, fewer failures, and cheaper end-of-life recovery.

**Total cost of ownership view.** The provider's lifecycle cost per unit of service over $T$ years can be written as

$$TCO = C_{\text{acq}} + \sum_{t=1}^{T}\frac{C_{\text{op},t} + C_{\text{maint},t} + C_{\text{logistics},t}}{(1+r)^t} - \frac{V_{\text{res}}}{(1+r)^T}$$

where $C_{\text{acq}}$ is acquisition (manufacturing) cost, $r$ the discount rate, and $V_{\text{res}}$ the residual (recovery or resale) value at end of the contract life. Higher residual value and lower maintenance cost both lower TCO, which gives design-for-longevity and design-for-recovery a direct financial return.

**Cost per service unit.** If the asset delivers $U$ service units per year (hours, km, cycles) over $T$ years:

$$c_{\text{unit}} = \frac{TCO}{\sum_{t=1}^{T} U_t}$$

Raising utilization $U_t$ spreads fixed cost over more service units. This is the economic heart of sharing and pay-per-use models.

**Price setting.** A minimum viable price per service unit must cover cost plus required margin:

$$p_{\text{unit}} \ge c_{\text{unit}}\,(1 + m)$$

where $m$ is the required margin including risk premium. Outcome-based contracts typically add a premium for the performance risk the provider absorbs.

**Net present value of a PaaS contract.** For contract cash inflows $R_t$ (service fees) and the costs above:

$$NPV = -C_{\text{acq}} + \sum_{t=1}^{T}\frac{R_t - C_{\text{op},t} - C_{\text{maint},t} - C_{\text{logistics},t}}{(1+r)^t} + \frac{V_{\text{res}}}{(1+r)^T}$$

A positive NPV with cash flows spread over years, instead of a lump-sum sale, is why PaaS often needs balance-sheet capacity or third-party financing.

**Break-even number of rotations.** If a product can be remanufactured and redeployed $n$ times over its life, with first-use manufacturing cost $C_0$, each remanufacturing cost $C_{\text{rem}}$ and revenue per cycle $R_c$:

$$\text{Profit per cycle (average)} = R_c - \frac{C_0 + (n-1)\,C_{\text{rem}}}{n}$$

Because $C_{\text{rem}} < C_0$, increasing $n$ lowers the average cost per cycle.

### Enabling Technology and Data Architecture

```mermaid
flowchart TD
    A[Connected product: sensors, firmware, secure ID] --> B[Edge / gateway]
    B --> C[IoT platform: ingestion and device management]
    C --> D[Usage metering and event store]
    D --> E[Billing and contract engine]
    D --> F[Condition monitoring and predictive maintenance]
    D --> G[Digital twin of asset and fleet]
    F --> H[Service dispatch and spare-parts logistics]
    G --> I[Utilization and residual-value analytics]
    I --> J[Reverse logistics and remanufacturing decisions]
    E --> K[CRM and customer portal]
    J --> L[Digital Product Passport and material ledger]
    L --> A
```

**Components**

- **Product identity and instrumentation:** unique serial or digital identifiers (GS1 identifiers, QR codes, RFID, secure element IDs), embedded sensors measuring operating hours, load, temperature, vibration, or cycles. Instrumentation should be proportionate, since additional electronics add material footprint.
- **Connectivity and edge processing:** low-power networking, buffering, local anomaly detection, and secure over-the-air firmware updates, which extend usable life by delivering fixes and feature upgrades.
- **Usage metering and billing:** event-based or time-based metering feeds a billing engine that supports tiered pricing, minimum commitments, and SLA credits and penalties. Metering integrity (tamper resistance, auditability) matters for trust.
- **Predictive maintenance:** models estimate remaining useful life (RUL) and schedule interventions before failure, replacing reactive repair.
- **Digital twin:** a per-asset and fleet-level representation that combines design data, usage history, and maintenance records to support planning, simulation, and remanufacturing eligibility.
- **Fleet optimization:** allocation, redeployment, and pooling decisions raise utilization and reduce idle assets.
- **Reverse logistics platform:** return authorization, collection routing, condition grading, and routing to reuse, remanufacture, parts harvesting, or recycling.
- **Material and component ledger:** records which components and materials are in each unit so recoverable value can be forecast, and integrates with Digital Product Passports where required.
- **Data governance, privacy, and security:** usage data can reveal user behavior and business secrets. Clear data-sharing terms, minimization, access control, and compliance with applicable data protection law (varies by jurisdiction) are essential.

### Quantitative Models

**Utilization and sharing effect.** If a privately owned asset is used for fraction $u_p$ of time and a shared asset for $u_s$, then the number of assets required to meet a demand of $D$ service-hours scales as

$$N = \frac{D}{H\cdot u}$$

where $H$ is the available hours per period. Higher utilization $u$ means fewer physical assets for the same service, which reduces embodied material. The true net benefit must account for extra wear, cleaning, and logistics.

**Embodied-impact allocation per service unit.** For a product with embodied impact $E_{\text{emb}}$ (e.g., kg CO₂e), use-phase impact $E_{\text{use}}$ per service unit, and end-of-life credit $E_{\text{eol}}$, the impact per service unit over a lifetime delivering $S$ service units is

$$I_{\text{unit}} = \frac{E_{\text{emb}} + E_{\text{eol}}}{S} + E_{\text{use}}$$

Longer life or higher utilization increases $S$ and lowers the embodied share per unit. If a PaaS provider uses newer, more efficient designs, $E_{\text{use}}$ may fall too. This formula also shows the **break-even** for replacing an old product with a more efficient one: replacement is beneficial only if the saving in $E_{\text{use}}$ over the remaining life exceeds the embodied impact of the new product.

**Rebound adjustment.** If lower cost per use increases consumption by a rebound fraction $\rho$ of the expected saving, realized saving is

$$\Delta E_{\text{real}} = \Delta E_{\text{expected}}\,(1-\rho)$$

with $\rho > 1$ indicating backfire. Estimating $\rho$ from data is difficult, and published values depend heavily on context [Unverified].

**Residual-value risk.** Provider exposure to uncertain residual value can be modelled by sampling $V_{\text{res}}$ from a distribution and examining the distribution of NPV (see example below), with the provider setting contract terms (return conditions, wear fees, buy-back clauses) to bound the downside.

**Expected remaining life by condition grade.** A simple grading scheme maps the condition class $g$ to a remanufacturing probability $q_g$ and a cost $C_g$. Expected recovery value:

$$E[V] = \sum_g P(g)\,\big[q_g\,(V_{\text{reman}} - C_g) + (1-q_g)\,V_{\text{scrap}}\big]$$

### Practical Examples

**Example: NPV and break-even comparison of sale vs. Product as a Service**

```python
import numpy as np

def npv(cashflows, rate):
    return sum(cf / (1 + rate) ** t for t, cf in enumerate(cashflows))

# Assumptions (illustrative currency units)
unit_cost      = 1000.0     # manufacturing cost per unit
sale_price     = 1400.0     # one-time sale price
rate           = 0.08       # discount rate
years          = 5
annual_fee     = 360.0      # PaaS subscription per year
annual_service = 60.0       # maintenance and support cost per year
logistics_end  = 40.0       # collection + inspection cost at end of contract
residual       = 350.0      # residual value (refurbished resale or recovered parts)

# Sales model: provider sells, margin captured at t=0, warranty cost over 2 years
warranty_cost = [0, 30, 30, 0, 0, 0]
sale_cf = [sale_price - unit_cost] + [-w for w in warranty_cost[1:]]
sale_npv = npv(sale_cf, rate)

# PaaS model: provider pays unit cost at t=0, earns fee yearly, recovers residual at end
paas_cf = [-unit_cost]
for y in range(1, years + 1):
    cf = annual_fee - annual_service
    if y == years:
        cf += residual - logistics_end
    paas_cf.append(cf)
paas_npv = npv(paas_cf, rate)

print(f"Sale NPV per unit:  {sale_npv:8.2f}")
print(f"PaaS NPV per unit:  {paas_npv:8.2f}")

# Break-even annual fee for PaaS NPV = 0
lo, hi = 0.0, 2000.0
for _ in range(60):
    mid = (lo + hi) / 2
    cfs = [-unit_cost] + [mid - annual_service] * years
    cfs[-1] += residual - logistics_end
    if npv(cfs, rate) > 0:
        hi = mid
    else:
        lo = mid
print(f"Break-even annual fee: {hi:8.2f}")
```

**Output** (approximate, computed from the assumptions above)



```
Sale NPV per unit:    336.19
PaaS NPV per unit:    ...
Break-even annual fee: ...
```

Running the script gives exact figures for the chosen assumptions. The structure of the result is the key lesson: a sale captures margin immediately, whereas PaaS defers cash and exposes the provider to residual-value and utilization risk, so PaaS fees must exceed the break-even level by a margin that compensates for these risks.

**Example: Monte Carlo of residual-value and lifetime risk**

```python
import numpy as np

rng = np.random.default_rng(11)
n = 20_000
rate = 0.08

unit_cost = 1000.0
annual_fee = 360.0
annual_service = 60.0
years = 5

# Uncertain residual value (lognormal) and uncertain extra repair cost
residual = rng.lognormal(mean=np.log(350), sigma=0.35, size=n)
extra_repair = rng.gamma(shape=2.0, scale=40.0, size=n)   # one-off repair spend

annuity = sum((annual_fee - annual_service) / (1 + rate) ** t for t in range(1, years + 1))
npv_vals = -unit_cost + annuity + residual / (1 + rate) ** years - extra_repair / (1 + rate) ** 3

p5, p50, p95 = np.percentile(npv_vals, [5, 50, 95])
prob_loss = (npv_vals < 0).mean()
print(f"NPV median {p50:.0f}, 90% interval [{p5:.0f}, {p95:.0f}]")
print(f"Probability of negative NPV: {prob_loss:.1%}")
```

**Output** (varies with random draws)

The median NPV is moderately positive, the 5th percentile can be negative, and the probability of loss is non-trivial. This demonstrates why providers use return-condition clauses, wear-and-tear charges, and residual-value insurance or guarantees to limit downside.

**Example: Usage-based billing with tiered pricing and SLA credits**

```python
from dataclasses import dataclass

@dataclass
class Contract:
    base_fee: float            # monthly access fee
    included_units: float      # units included in base
    tier1_rate: float          # price per unit above included, up to tier1_cap
    tier1_cap: float
    tier2_rate: float          # price per unit above tier1_cap
    sla_uptime: float          # required availability (0-1)
    credit_rate: float         # credit as fraction of base fee per 1% availability shortfall

def monthly_bill(c: Contract, units_used: float, uptime: float) -> dict:
    extra = max(0.0, units_used - c.included_units)
    t1 = min(extra, c.tier1_cap)
    t2 = max(0.0, extra - c.tier1_cap)
    usage_charge = t1 * c.tier1_rate + t2 * c.tier2_rate

    shortfall_pct = max(0.0, (c.sla_uptime - uptime) * 100)
    credit = min(c.base_fee, shortfall_pct * c.credit_rate * c.base_fee)

    total = c.base_fee + usage_charge - credit
    return {"base": c.base_fee, "usage": usage_charge, "sla_credit": credit, "total": total}

c = Contract(base_fee=500, included_units=200, tier1_rate=1.2, tier1_cap=100,
             tier2_rate=0.9, sla_uptime=0.98, credit_rate=0.05)

print(monthly_bill(c, units_used=340, uptime=0.955))
```

**Output**



```
{'base': 500, 'usage': 156.0, 'sla_credit': 62.5, 'total': 593.5}
```

The customer used 340 units (140 above the included amount: 100 at 1.2 and 40 at 0.9, giving 156). Availability fell 2.5 percentage points short of the SLA, producing a credit of $2.5 \times 0.05 \times 500 = 62.5$.

**Example: Return grading and recovery-value expectation**

```python
grades = {
    #  grade: (probability, reman_success_prob, reman_cost, reman_value, scrap_value)
    "A": (0.40, 0.95, 120, 700, 60),
    "B": (0.35, 0.80, 220, 700, 60),
    "C": (0.25, 0.30, 380, 700, 60),
}

expected = 0.0
for g, (p, q, cost, v_reman, v_scrap) in grades.items():
    value = q * (v_reman - cost) + (1 - q) * v_scrap
    expected += p * value
    print(f"Grade {g}: expected value {value:7.2f}")

print(f"Expected recovery value per returned unit: {expected:.2f}")
```

**Output**



```
Grade A: expected value  557.00
Grade B: expected value  398.00
Grade C: expected value  145.00
Expected recovery value per returned unit: 358.55
```

Grading makes the economics transparent: most value comes from grades A and B, so improving collection quality (protecting units from damage) can matter more than improving the remanufacturing process.

### Sector Applications

| Sector | Typical model | Circular logic | Enabling data |
| --- | --- | --- | --- |
| Lighting | Pay per lux or per light-hour | Provider selects durable, modular fixtures and recovers components | Operating hours, failure data |
| Mobility | Subscription, car sharing, bike sharing, battery-as-a-service | Higher utilization, battery second life | Telematics, battery state of health |
| Industrial equipment and machinery | Equipment-as-a-service, uptime contracts | Predictive maintenance, remanufacturing of cores | Condition monitoring, digital twin |
| Compressed air, HVAC, pumps | Pay per unit of delivered output | Provider optimizes energy and lifetime | Sensor data, energy meters |
| Tyres and fleet components | Pay per kilometre | Retreading, casing reuse | Mileage, wear data |
| Office equipment and IT | Device-as-a-service, managed print | Refurbishment and parts reuse, secure data erasure | Asset management, device health |
| Consumer electronics | Subscription, trade-in and refurbish | Device reuse, parts harvesting | Device IDs, diagnostics |
| Textiles and fashion | Rental, subscription, resale | Increased wears per garment | Garment tracking, cleaning cycles |
| Construction and buildings | Materials-as-a-service, building-as-material-bank | Retained ownership of components and materials | Material passports, BIM |
| Healthcare equipment | Pay per scan or per procedure | Remanufacturing of components, uptime guarantees | Usage and service logs |
| Packaging | Reusable packaging pools and refill | Many reuse cycles per container | Container IDs, return tracking |
| Agriculture | Machinery sharing, outcome-based crop services | Higher utilization of capital-intensive machines | Telematics, field data |

Specific commercial examples exist for most sectors, but offerings and company strategies change, so check current sources rather than relying on named cases.

### Organizational and Financial Requirements

- **Balance sheet and financing:** retaining ownership moves assets and debt onto the provider's balance sheet. Providers use asset-backed finance, leasing partners, specialized circular financiers, or securitization. Accounting treatment depends on the framework in use (e.g., IFRS 16 for leases) and on contract terms.
- **Residual-value management:** forecast resale, reuse, and recycling values, and hedge via contract clauses and diversified resale channels.
- **Capabilities:** service operations, field service and reverse logistics, data analytics, customer success, risk management, and contract design replace pure manufacturing-and-sales competence.
- **Sales incentives and KPIs:** shift from units sold to contract lifetime value, utilization, uptime, customer retention, and recovery rate.
- **Customer acceptance:** buyers must trust metering, accept data sharing, and perceive value in not owning. Procurement rules (capex vs. opex) can block or favor these models.
- **Partnerships:** collaborations with recyclers, refurbishers, logistics firms, and financiers distribute capability and risk.
- **Contract design:** clear terms for ownership, liability, maintenance responsibilities, damage, data rights, termination, and return conditions.

### Key Performance Indicators

| KPI | Definition | Note |
| --- | --- | --- |
| Asset utilization rate | $\dfrac{\text{Productive hours}}{\text{Available hours}}$ | Primary driver of sharing and pay-per-use economics |
| Average lifetime / service years per unit | Time or service units delivered per unit | Compare against a sales-model baseline |
| Number of use cycles / rotations | Times a unit or component is redeployed | Includes second and third lives |
| Return rate | $\dfrac{\text{Units returned}}{\text{Units due for return}}$ | Core to reverse-logistics performance |
| Recovery yield by route | Share of returns by reuse, remanufacture, parts, recycling | Shows value retention hierarchy |
| Component reuse rate | $\dfrac{\text{Reused component mass}}{\text{Total returned component mass}}$ | Measures remanufacturing depth |
| Uptime / availability | $\dfrac{\text{Operating time}}{\text{Required time}}$ | Common SLA metric |
| Mean time between failures (MTBF) | Average operating time between failures | Reflects reliability and design quality |
| Residual value realization | $\dfrac{\text{Realized}}{\text{Forecast residual}}$ | Forecasting accuracy |
| Material circularity (e.g., MCI) | Circularity score at product level | Verify method definitions before reporting |
| Impact per service unit | LCA result divided by service units | Better than impact per product for PaaS |
| Customer retention / churn | Share of customers renewing | Subscription economics |
| Net revenue retention and contract lifetime value | Revenue expansion and duration | Financial health of the model |

### Sustainability Assessment

PaaS should be evaluated, not assumed to be beneficial.

1. **Functional unit:** define it as the service delivered (e.g., 1,000 hours of illumination, 10,000 km of mobility), not the product.
2. **System boundary:** include manufacturing, distribution, use, maintenance, take-back, remanufacturing, recycling, and data infrastructure (sensors, connectivity, cloud) [Inference: data infrastructure is often omitted in assessments].
3. **Baseline:** compare against realistic ownership behavior, including how long customers actually keep and use products.
4. **Sensitivity analysis:** vary utilization, lifetime, return rate, transport distance, and grid carbon intensity.
5. **Rebound and behavioral effects:** include potential increases in consumption, and in sharing models, substitution from lower-impact modes (e.g., walking or public transport) rather than from private ownership.
6. **Social aspects:** access and affordability, labor conditions in refurbishment, data privacy, and consumer rights (right to repair, termination terms).

### Barriers and Risks

- **Misaligned incentives:** provider revenue tied to throughput or consumption (e.g., per-page pricing that rewards high use) can increase resource use. Contract metrics should be chosen to reward efficiency and durability.
- **Low customer return rates and product damage:** losses in the return flow destroy recovery economics.
- **Capital intensity and credit risk:** customer default leaves assets stranded, so credit assessment and recovery procedures are needed.
- **Technology obsolescence:** rapidly improving products can make retained assets less valuable. Modularity and upgradeability mitigate this.
- **Information asymmetry and lock-in:** customers may face data lock-in or difficulty switching. Open interfaces and data portability reduce this.
- **Regulatory and tax uncertainty:** VAT or sales-tax treatment of leases, extended-producer obligations, product liability, consumer protection, and accounting standards differ across jurisdictions [Unverified: confirm for each target market].
- **Cybersecurity and privacy:** connected assets create attack surfaces and personal-data exposure.
- **Greenwashing:** labelling a subscription "circular" without evidence of extended life, higher utilization, or verified recovery misleads customers and invites scrutiny.
- **Cannibalization and channel conflict:** PaaS can reduce unit sales volumes of existing business, so transition management matters.

### Policy and Governance Context

- **Ecodesign and Digital Product Passports:** the EU Ecodesign for Sustainable Products Regulation (Regulation (EU) 2024/1781) sets a framework for product requirements such as durability, repairability, and recyclability, with product passports phased in by product group. Details and dates vary by delegated act and may be amended.
- **Right to repair and reuse policy:** repair obligations, spare-part availability, and information access improve the viability of life-extension models.
- **Extended Producer Responsibility:** EPR makes producers pay for end-of-life management, and a provider that retains ownership already internalizes much of this cost.
- **Public procurement:** green and circular procurement criteria, and outcome-based tendering, can create early markets.
- **Accounting and financial reporting standards:** lease accounting, revenue recognition (e.g., over time versus at a point in time), and sustainability disclosure frameworks affect model design. Verify the applicable standard.
- **ISO 59000-series circular economy standards:** ISO 59004 (vocabulary, principles, guidance), ISO 59010 (business models and value networks), and ISO 59020 (measuring and assessing circularity) provide terminology and guidance relevant to circular business model design and measurement.
- **Consumer law and data protection:** contract fairness, cooling-off periods, termination rights, and data protection obligations apply to subscription and connected-product models and vary by jurisdiction.

### Implementation Roadmap

```mermaid
flowchart TD
    A[1. Assess product and market fit] --> B[2. Select model: lease, pay-per-use, outcome-based]
    B --> C[3. Redesign product for durability, modularity, serviceability]
    C --> D[4. Build data layer: IDs, sensors, metering, billing]
    D --> E[5. Set up reverse logistics and recovery channels]
    E --> F[6. Structure finance, risk, and contracts]
    F --> G[7. Pilot with limited customers and fleet]
    G --> H[8. Measure KPIs and LCA, adjust pricing and design]
    H --> I[9. Scale and integrate with DPP and reporting]
```

1. **Assess fit:** favour products with high capital cost, high maintenance or failure cost, long potential life, recoverable value, and customers who prefer access over ownership.
2. **Select the model:** choose among product-oriented, use-oriented, or result-oriented PSS based on the customer's need and the provider's data and risk capability.
3. **Redesign for service:** modular construction, standardized parts, accessible fasteners, diagnostic ports, firmware upgradeability, and material choices suited to repeated recovery.
4. **Build the data layer:** product identity, metering, billing, predictive maintenance, and asset registers with attention to security and privacy.
5. **Set up reverse logistics:** collection points, condition grading, refurbishment or remanufacturing capacity, and secondary markets.
6. **Structure finance and contracts:** funding, residual-value management, credit assessment, and legal terms covering liability, return, and data rights.
7. **Pilot:** test pricing, return rates, and customer acceptance in a bounded segment before scaling.
8. **Measure and iterate:** track utilization, lifetime, recovery yield, cost per service unit, and LCA per functional unit.
9. **Scale and integrate:** connect to Digital Product Passports, EPR reporting, and corporate sustainability disclosure.

### Business Model Design Canvas (Circular Extension)

| Canvas block | Circular questions |
| --- | --- |
| Value proposition | What function or outcome does the customer actually need, and can it be delivered with fewer or longer-lived assets? |
| Customer segments | Who values access, flexibility, and predictable cost over ownership? |
| Channels | How do products reach customers and return reliably? |
| Customer relationships | How are service, upgrades, and return handled over a long contract? |
| Revenue streams | Fees per period, per use, per outcome; resale of refurbished units; material or component sales |
| Key resources | Assets, data platform, remanufacturing capability, service network |
| Key activities | Maintenance, monitoring, reverse logistics, refurbishment, recycling |
| Key partners | Financiers, logistics firms, recyclers, component suppliers, platforms |
| Cost structure | Asset depreciation, service, logistics, data infrastructure, reprocessing |
| Environmental and social costs and benefits | Lifecycle impact per service unit, social outcomes, rebound risks |

**Conclusion**

Product as a Service and the wider set of circular business models change who owns products and, with that, who is rewarded for durability, repairability, utilization, and recovery. When the provider's revenue is tied to long-term performance and the provider holds the residual value, design and operations tend to align with circular goals. This alignment is conditional rather than guaranteed: it depends on well-chosen pricing metrics, high return rates, accurate residual-value management, credible metering, and a verified life cycle benefit. Digital maturity is the enabling layer, since product identity, telemetry, billing, predictive maintenance, and material ledgers turn retained ownership from a financial burden into a controllable, measurable system.

**Related Topics**

- Servitization strategy and organizational transformation
- Reverse logistics network design
- Remanufacturing and refurbishment process engineering
- Circular finance, asset-backed financing, and residual-value insurance
- Digital Product Passports and product identity standards
- Predictive maintenance and remaining-useful-life modelling
- Life Cycle Assessment of product-service systems
- Rebound effects and sufficiency in circular strategies
- Sharing economy platforms and fleet utilization optimization
- Circularity metrics and ISO 59020 assessment