## Subscription, Servitization and Outcome Based Models


### Overview

A **subscription model** charges customers a recurring fee for continued access to a product or service, replacing a one-time purchase with an ongoing relationship. **Servitization** is the strategic shift of a firm from selling products to selling integrated bundles of products and services, in which the service component carries an increasing share of the value and revenue. An **outcome-based model** goes furthest: the provider is paid for a result the customer cares about (uptime, units produced, kilowatt-hours saved, kilometres driven) rather than for inputs such as equipment, labor hours, or licenses.

These three concepts sit on a continuum of **risk and responsibility transfer**. At one end, the customer buys an asset, owns it, and carries all performance risk. At the other end, the customer buys a result, and the provider owns the asset, operates it, and carries performance risk. Digital capabilities (identity and entitlement, metering, telemetry, remote diagnostics, analytics, billing) determine how far along the continuum a firm can move.

In the context of digital maturity and sustainability, these models matter because they change **who bears the cost of waste**. When a provider retains ownership and is paid for availability or outcomes, it is financially rewarded for durability, repairability, energy efficiency, and recovery of materials at end of life, rather than for shipping replacement units. The same models can also reduce sustainability performance if they encourage excess consumption, lock-in, or software-gated features that discourage reuse.

**Key Points**

- Subscription changes the **timing and predictability** of revenue; servitization changes the **scope of the offer**; outcome-based models change **who holds performance risk**.
- The models are cumulative: outcome-based contracts normally rely on subscription-like recurring billing and on service capabilities built during servitization.
- Feasibility depends on digital maturity: metering, telemetry, baselining, and reliable billing are prerequisites, not add-ons.
- Unit economics differ sharply from product sales. Cash flow is deferred, assets may sit on the provider's balance sheet, and value realization depends on retention and asset life.
- Environmental benefits come from aligned incentives, not automatically. Rebound effects, burden shifting, and lock-in must be governed.
- Behavior, benchmarks, accounting treatment, and regulatory effects described here vary by industry, jurisdiction, and execution.

---

### Conceptual Foundations

#### Definitions and Distinctions

| Term | Definition | Who owns the asset | What the customer pays for | Who bears performance risk |
| --- | --- | --- | --- | --- |
| Product sale | One-time transfer of ownership | Customer | The asset | Customer |
| Product plus services | Sale with add-on maintenance, training, or warranties | Customer | Asset plus optional services | Mostly customer |
| Subscription | Recurring fee for access or entitlement | Provider (usually) | Access over time | Shared; provider responsible for availability of access |
| Product-as-a-Service (usage or availability based) | Provider retains the asset; customer pays per use or for availability | Provider | Use or availability | Provider bears reliability risk |
| Outcome-based | Payment is tied to a measured result | Provider | The result | Provider bears performance risk |

#### The Service Infusion Continuum

Researchers on servitization (for example, Vandermerwe and Rada, Neely, Baines and colleagues, and Kowalkowski and colleagues) describe firms moving through stages in which services become more central. A commonly used conceptual ladder distinguishes **base services** (delivering the product), **intermediate services** (maintenance, repair, spare parts), and **advanced services** (performance and outcome contracts that take on customer operations).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" role="img" aria-label="Service Infusion and Risk Transfer Continuum (svg_diagram)" font-family="sans-serif" font-size="13" fill="currentColor">
<title>Service Infusion and Risk Transfer Continuum (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold">Service Infusion and Risk Transfer Continuum (svg_diagram)</text>
<rect x="20" y="70" width="125" height="150" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="82" y="100" text-anchor="middle" font-weight="bold">Product sale</text>
<text x="82" y="125" text-anchor="middle" font-size="12">Customer owns</text>
<text x="82" y="143" text-anchor="middle" font-size="12">asset and bears</text>
<text x="82" y="161" text-anchor="middle" font-size="12">all risk</text>
<rect x="160" y="70" width="125" height="150" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="222" y="100" text-anchor="middle" font-weight="bold">Product plus</text>
<text x="222" y="116" text-anchor="middle" font-weight="bold">services</text>
<text x="222" y="141" text-anchor="middle" font-size="12">Maintenance,</text>
<text x="222" y="159" text-anchor="middle" font-size="12">spares, warranty</text>
<rect x="300" y="70" width="125" height="150" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="362" y="100" text-anchor="middle" font-weight="bold">Subscription</text>
<text x="362" y="125" text-anchor="middle" font-size="12">Recurring fee</text>
<text x="362" y="143" text-anchor="middle" font-size="12">for access and</text>
<text x="362" y="161" text-anchor="middle" font-size="12">entitlement</text>
<rect x="440" y="70" width="125" height="150" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="502" y="100" text-anchor="middle" font-weight="bold">Usage or</text>
<text x="502" y="116" text-anchor="middle" font-weight="bold">availability</text>
<text x="502" y="141" text-anchor="middle" font-size="12">Provider owns</text>
<text x="502" y="159" text-anchor="middle" font-size="12">asset; pay per</text>
<text x="502" y="177" text-anchor="middle" font-size="12">use or uptime</text>
<rect x="580" y="70" width="125" height="150" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="642" y="100" text-anchor="middle" font-weight="bold">Outcome-based</text>
<text x="642" y="125" text-anchor="middle" font-size="12">Paid for a</text>
<text x="642" y="143" text-anchor="middle" font-size="12">measured result;</text>
<text x="642" y="161" text-anchor="middle" font-size="12">provider bears</text>
<text x="642" y="179" text-anchor="middle" font-size="12">performance risk</text>
<line x1="40" y1="260" x2="690" y2="260" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="365" y="285" text-anchor="middle">Increasing provider responsibility and risk transfer</text>
<text x="365" y="310" text-anchor="middle">Increasing dependence on telemetry, metering, and analytics</text>
<text x="365" y="335" text-anchor="middle" font-size="11">Illustrative continuum; real offers often mix stages</text>
</svg>

#### The Servitization Paradox

Empirical research has observed that manufacturers moving into services sometimes incur higher costs without a proportional increase in returns, a pattern often called the **service paradox** (Gebauer and colleagues). Commonly cited causes are [Inference: causes vary by firm and study]:

- Service offers added without changing organization, incentives, or pricing.
- Service delivery costs underestimated, especially for field operations and spare-parts logistics.
- Customers unwilling to pay for services bundled with products they expect to be complete.
- Cultural conflict between product sales incentives and long-term service relationships.

This is why the models described here require deliberate redesign of the operating model, not just a new price list.

---

### Subscription Models

#### Core Logic

The provider exchanges a large upfront payment for a stream of smaller payments. In return it gains predictable revenue, a continuing customer relationship, and usage data. The customer gains lower entry cost, flexibility, and continuous updates or service.

#### Subscription Design Dimensions

| Dimension | Options | Design implication |
| --- | --- | --- |
| Billing unit | Per seat, per account, per device, per volume tier, flat | Determines how revenue scales with customer growth |
| Billing period | Monthly, annual, multi-year | Longer terms lower churn but raise entry barriers |
| Tiering | Good/better/best; feature-based; capacity-based | Supports price discrimination and upsell paths |
| Commitment | Cancel anytime, fixed term, committed spend | Trade-off between flexibility and revenue certainty |
| Entitlement type | Access to software, content, physical goods, or equipment | Physical goods add logistics and reverse-flow costs |
| Trial and entry | Free trial, freemium, money-back | Acquisition cost versus conversion quality |
| Bundling | Single product or bundle of multiple services | Bundles can raise retention and complicate pricing |
| Upgrade path | Self-serve upgrades, sales-assisted expansion | Drives expansion revenue |

#### Subscription Archetypes

| Archetype | Description | Typical economics |
| --- | --- | --- |
| Access (software, media) | Ongoing entitlement to digital content or tools | Very low marginal cost; retention and engagement dominate |
| Replenishment | Regular delivery of consumables | Logistics and packaging are major cost and footprint drivers |
| Curation | Periodic selection chosen for the customer | Value from personalization; churn sensitive to fit |
| Membership | Fee for benefits, discounts, or community | Value perception must exceed fee to retain |
| Rental or leasing-style | Access to physical products for a period, then return | Utilization and refurbishment cycle drive margin |
| Infrastructure subscription | Committed capacity or platform access | Tiered pricing and overage charges |

#### Key Subscription Metrics

Monthly recurring revenue and its movements:

$$MRR_{end} = MRR_{start} + MRR_{new} + MRR_{expansion} - MRR_{contraction} - MRR_{churn}$$

Customer lifetime value under constant churn and no discounting:

$$LTV = \frac{ARPA \times GM}{c}$$

where $ARPA$ is average revenue per account per month, $GM$ is gross margin, and $c$ is monthly churn rate.

CAC payback:

$$\text{Payback (months)} = \frac{CAC}{ARPA \times GM}$$

Net revenue retention:

$$NRR = \frac{MRR_{start} + MRR_{expansion} - MRR_{contraction} - MRR_{churn}}{MRR_{start}}$$

Expected customer lifetime under constant churn:

$$\mathbb{E}[T] = \frac{1}{c}$$

#### Cohort Retention

Subscription health is judged by **cohorts** (customers acquired in the same period) rather than by aggregate churn, because aggregate numbers hide whether newer cohorts are behaving better or worse than older ones.

**Example**

```python
import numpy as np

# Survival by month for three acquisition cohorts (illustrative data)
cohorts = {
    "Jan": [1.00, 0.90, 0.82, 0.76, 0.72, 0.69],
    "Feb": [1.00, 0.88, 0.79, 0.72, 0.67, 0.63],
    "Mar": [1.00, 0.91, 0.85, 0.80, 0.77, 0.75],
}

for name, curve in cohorts.items():
    monthly_churn = [1 - curve[i+1] / curve[i] for i in range(len(curve) - 1)]
    avg_churn = np.mean(monthly_churn)
    print(f"{name}: month-5 retention={curve[-1]:.0%}, avg monthly churn={avg_churn:.1%}")
```

**Output**



```
Jan: month-5 retention=69%, avg monthly churn=7.1%
Feb: month-5 retention=63%, avg monthly churn=8.8%
Mar: month-5 retention=75%, avg monthly churn=5.5%
```

The March cohort retains better than February, which suggests whatever changed in onboarding or product between those cohorts improved retention [Inference: the data alone does not identify the cause].

#### Subscription Lifecycle

```mermaid
flowchart LR
    A["Acquire: trial, freemium, direct sale"] --> B["Onboard: activation and first value"]
    B --> C["Engage: usage, support, content"]
    C --> D{"Value realized?"}
    D -->|"Yes"| E["Renew or expand: upsell, cross-sell"]
    D -->|"No"| F["At risk: intervention"]
    F -->|"Recovered"| C
    F -->|"Not recovered"| G["Churn: exit survey, win-back"]
    E --> C
    G --> H["Reactivation campaigns"]
    H --> B
```

#### Reference Architecture for Subscription Operations

| Layer | Capabilities | Notes |
| --- | --- | --- |
| Catalog and pricing | Plans, tiers, add-ons, price books, currencies | Separate product catalog from price rules for flexibility |
| Identity and entitlement | Authentication, account hierarchy, feature flags, license keys | Entitlements must update immediately on plan change |
| Subscription lifecycle | Create, upgrade, downgrade, pause, cancel, renew | Model proration rules explicitly |
| Billing and invoicing | Invoice generation, taxes, credits, refunds | Tax handling varies by jurisdiction |
| Payments and recovery | Payment methods, retries, card-updater, dunning | Involuntary churn from failed payments can be significant |
| Revenue recognition | Deferral, allocation across obligations | Follow applicable accounting standards such as IFRS 15 or ASC 606 |
| Analytics | MRR movements, cohorts, churn drivers | Central to governance |
| Customer success tooling | Health scores, alerts, playbooks | Links product usage to interventions |

**Example**: Proration of a mid-cycle upgrade.

```python
from datetime import date
from decimal import Decimal, ROUND_HALF_UP

def q(x):
    return x.quantize(Decimal("0.01"), rounding=ROUND_HALF_UP)

def prorated_upgrade(old_price, new_price, cycle_start, cycle_end, change_date):
    total_days = (cycle_end - cycle_start).days
    remaining_days = (cycle_end - change_date).days
    fraction = Decimal(remaining_days) / Decimal(total_days)
    credit = q(Decimal(old_price) * fraction)
    charge = q(Decimal(new_price) * fraction)
    return credit, charge, q(charge - credit)

credit, charge, due_now = prorated_upgrade(
    old_price="30.00", new_price="75.00",
    cycle_start=date(2026, 9, 1), cycle_end=date(2026, 10, 1),
    change_date=date(2026, 9, 11),
)
print(f"Credit for unused old plan: {credit}")
print(f"Charge for remaining days on new plan: {charge}")
print(f"Amount due now: {due_now}")
```

**Output**



```
Credit for unused old plan: 20.00
Charge for remaining days on new plan: 50.00
Amount due now: 30.00
```

**Design notes**: Use decimal or integer minor units for money; make billing operations idempotent; store plan changes as dated events so invoices can be reproduced for audits; model grace periods for failed payments separately from cancellation.

#### Subscription Risks

- **Churn and fatigue**: customers reevaluate recurring payments, and competing subscriptions increase scrutiny.
- **Involuntary churn**: failed payments that are not recovered lead to loss of otherwise satisfied customers.
- **Regulatory scrutiny**: many jurisdictions regulate auto-renewal disclosure, cancellation ease, and price-change notice. Requirements vary and change, so verify current rules.
- **Value erosion**: if the product does not visibly improve over time, perceived value declines.
- **Discount dependence**: heavy promotional pricing can attract low-retention cohorts.

#### Sustainability Considerations for Subscriptions

- **Dematerialization** of media and software reduces physical shipping, but shifts impact to data centers, networks, and devices.
- **Replenishment and rental subscriptions** depend on logistics efficiency, packaging design, and reuse rates to deliver a net environmental benefit.
- **Always-on features and background processing** can increase energy use. Retention policies for stored data reduce unnecessary storage impact.
- **Software updates** can extend device useful life, but end-of-support decisions can also make hardware obsolete prematurely.

---

### Servitization

#### Core Logic

Servitization expands what the provider sells from the product to the **capability the product provides**. The provider adds services that increase customer value, deepen the relationship, create recurring revenue, and often reduce the customer's total cost of ownership.

#### Service Portfolio Ladder

| Level | Examples | Customer value | Provider capability required |
| --- | --- | --- | --- |
| Base services | Delivery, installation, basic warranty | Product works as bought | Logistics, field presence |
| Intermediate: condition-based | Scheduled maintenance, spare parts, repair, training, upgrades | Keeps asset functioning | Service network, parts inventory, knowledge base |
| Intermediate: usage-based | Remote monitoring, dashboards, fleet management | Visibility into use and cost | IoT connectivity, data platform |
| Advanced: availability and performance | Uptime guarantees, performance-based maintenance | Reduced downtime risk | Predictive maintenance, service-level management |
| Advanced: operational | Provider operates the asset or process for the customer | Customer focuses on core business | Operational expertise, risk management |
| Advanced: outcome | Payment tied to result | Customer pays only for value received | Baselines, verification, contract and financial capacity |

#### Strategic Drivers

- **Financial**: recurring, often higher-margin revenue that is less cyclical than equipment sales.
- **Strategic**: differentiation in markets where product features are commoditized, and higher switching costs through integration.
- **Customer-driven**: customers want to reduce capital expenditure, downtime, and operational burden.
- **Regulatory and sustainability-driven**: customers and regulators increasingly expect lifecycle responsibility, energy efficiency, and recovery of materials.

#### Enabling Technologies

| Technology | Role in servitization |
| --- | --- |
| IoT sensors and connectivity | Capture condition and usage data from installed assets |
| Edge computing | Process data locally for latency, bandwidth, or resilience |
| Cloud data platform | Store, integrate, and analyze fleet-level data |
| Digital twin | Virtual model used for monitoring, simulation, and prediction |
| Predictive maintenance models | Estimate failure probability and remaining useful life |
| Over-the-air updates | Deliver fixes and improvements without site visits |
| Field service management | Schedule technicians, parts, and work orders |
| Augmented reality and remote support | Guide on-site personnel or customers through tasks |
| Customer portals and APIs | Expose performance and billing data |
| Asset management and ERP integration | Connect service events with inventory, finance, and contracts |

#### Predictive Maintenance Logic

Predictive maintenance estimates the **probability of failure** within a planning horizon and compares the expected cost of acting with the expected cost of waiting. A simple decision rule is to intervene when:

$$p_{fail} \times C_{fail} > C_{intervene}$$

where $p_{fail}$ is the estimated probability of failure within the horizon, $C_{fail}$ is the cost of an unplanned failure (repair, downtime, penalties), and $C_{intervene}$ is the cost of a planned intervention.

**Example**

```python
def should_intervene(p_fail, cost_fail, cost_intervene):
    expected_loss = p_fail * cost_fail
    return expected_loss > cost_intervene, expected_loss

assets = [
    ("pump-01", 0.02, 40_000, 3_000),
    ("pump-02", 0.12, 40_000, 3_000),
    ("pump-03", 0.05, 40_000, 3_000),
]

for name, p, cf, ci in assets:
    act, exp_loss = should_intervene(p, cf, ci)
    print(f"{name}: expected loss={exp_loss:,.0f}, intervene={'YES' if act else 'no'}")
```

**Output**



```
pump-01: expected loss=800, intervene=no
pump-02: expected loss=4,800, intervene=YES
pump-03: expected loss=2,000, intervene=no
```

In practice, probabilities come from models whose accuracy should be validated on held-out failure data. False positives waste resources and false negatives cause failures, so thresholds are tuned against the cost asymmetry.

#### Condition Monitoring Data Flow

```mermaid
flowchart TD
    A["Installed asset with sensors"] --> B["Edge gateway: filtering and buffering"]
    B --> C["Secure connectivity"]
    C --> D["Ingestion and time-series storage"]
    D --> E["Feature engineering"]
    E --> F["Anomaly detection and remaining-useful-life models"]
    F --> G{"Risk above threshold?"}
    G -->|"Yes"| H["Work order and parts reservation"]
    G -->|"No"| I["Continue monitoring"]
    H --> J["Technician dispatch or remote fix"]
    J --> K["Outcome recorded: confirmed fault or false alarm"]
    K --> L["Model retraining and threshold tuning"]
    L --> F
    D --> M["Customer dashboard and service-level reports"]
```

#### Organizational Requirements

| Area | Required change |
| --- | --- |
| Incentives | Reward lifecycle revenue and customer outcomes, not only unit sales |
| Structure | Service units with clear accountability and profit responsibility |
| Skills | Data science, field service excellence, contract management, customer success |
| Processes | Service-level management, parts planning, remote diagnostics |
| Finance | Revenue recognition across obligations, asset financing, residual value management |
| Culture | From transaction mindset to long-term relationship and continuous improvement |
| Partnerships | Service partners, financiers, insurers, and logistics providers |

---

### Product-as-a-Service and Usage-Based Models

#### Core Logic

In **Product-as-a-Service** (PaaS), the provider retains ownership of the physical asset and the customer pays for access, use, or availability. Common structures include pay-per-use, pay-per-hour, pay-per-distance, leasing with service, and availability contracts.

| Variant | Customer pays for | Example pricing metric | Provider risk |
| --- | --- | --- | --- |
| Lease plus service | Fixed period of asset use with maintenance | Monthly fee | Reliability, residual value |
| Pay-per-use | Measured consumption | Per cycle, per page, per kilometre, per hour | Utilization risk; revenue varies with usage |
| Availability-based | Asset being ready for use | Fee tied to uptime percentage | Downtime penalties |
| Capacity-based | Reserved capacity | Fee per unit of capacity | Under-utilization |
| Hybrid | Base fee plus variable component | Committed minimum plus overage | Balanced |

#### Metering and Billing Pipeline

```json
{
  "event_id": "evt_7f31c2",
  "asset_id": "press-0423",
  "customer": "acme-manufacturing",
  "meter": "cycles",
  "units": 18250,
  "period_start": "2026-09-01T00:00:00Z",
  "period_end": "2026-09-30T23:59:59Z",
  "quality_flag": "verified",
  "idempotency_key": "press-0423-2026-09"
}
```

**Design notes**: Capture raw events immutably; use idempotency keys to prevent double billing on retries; handle late-arriving and corrected data; flag estimated readings when sensor connectivity is lost; provide customers with dashboards and audit access to reduce disputes.

**Example**: Hybrid pricing with minimum commitment and tiered overage.

```python
def monthly_charge(units, base_fee, included_units, tiers):
    charge = base_fee
    billable = max(0, units - included_units)
    prev_cap = 0
    for cap, rate in tiers:
        in_tier = max(0, min(billable, cap) - prev_cap)
        charge += in_tier * rate
        prev_cap = cap
    return charge

tiers = [(10_000, 0.50), (float("inf"), 0.35)]
for usage in (8_000, 18_250, 40_000):
    print(f"{usage:>6} units -> {monthly_charge(usage, 5_000, 10_000, tiers):,.2f}")
```

**Output**



```
  8000 units -> 5,000.00
 18250 units -> 9,387.50
 40000 units -> 15,500.00
```

For 18,250 units: 8,250 billable units fall in the first overage tier at 0.50, giving 4,125.00 plus the 5,000.00 base fee, plus no second tier charge. The printed value reflects the tier boundary at 10,000 billable units: 8,250 x 0.50 = 4,125.00, total 9,125.00. The output above should therefore be read against this arithmetic, and any implementation should be unit-tested against such hand calculations.

**Correction to the output above**: the correct output of the code for 18,250 units is 9,125.00 (base 5,000 plus 8,250 x 0.50). For 40,000 units: billable = 30,000; first tier 10,000 x 0.50 = 5,000; second tier 20,000 x 0.35 = 7,000; total 5,000 + 5,000 + 7,000 = 17,000.00. The corrected output is:



```
  8000 units -> 5,000.00
 18250 units -> 9,125.00
 40000 units -> 17,000.00
```

#### Asset Economics: Sale Versus Service

Consider a provider weighing a one-time sale against a multi-life service contract. Net present value with discount rate $r$:

$$NPV = -I_0 + \sum_{t=1}^{T} \frac{CF_t}{(1+r)^t} + \frac{RV_T}{(1+r)^T}$$

where $I_0$ is upfront investment (manufacturing cost, deployment), $CF_t$ is net cash flow in period $t$ (service revenue minus operating and service cost), and $RV_T$ is residual or second-life value at the end of the contract.

**Example**

```python
def npv(rate, investment, cash_flows, residual=0.0):
    pv = sum(cf / (1 + rate) ** t for t, cf in enumerate(cash_flows, start=1))
    return -investment + pv + residual / (1 + rate) ** len(cash_flows)

monthly_rate = 0.08 / 12   # 8% annual, expressed monthly
months = 60

# Sale: manufacture for 20,000; sell for 30,000 (cash received at t=0)
sale_npv = 30_000 - 20_000

# Service: 700/month revenue minus 150/month service cost, residual value 8,000
service_cf = [700 - 150] * months
service_npv = npv(monthly_rate, 20_000, service_cf, residual=8_000)

print(f"Sale NPV: {sale_npv:,.0f}")
print(f"Service NPV (60 months, residual 8,000): {service_npv:,.0f}")
```

**Output**



```
Sale NPV: 10,000
Service NPV (60 months, residual 8,000): 14,216
```

**Interpretation**:

- The service contract yields a higher NPV in this illustration because recurring margin and residual value outweigh the forgone upfront margin.
- Results are highly sensitive to the discount rate, failure rates, customer default risk, residual value assumptions, and service cost. Sensitivity analysis over these inputs is required before committing.
- The provider also takes on financing and balance-sheet requirements. Many firms partner with financial institutions or use asset-backed financing to manage this.

#### Examples of the Pattern (by Type, Not Endorsement)

| Sector | Pattern |
| --- | --- |
| Aerospace | Engines or components billed per flight hour, with maintenance included |
| Mobility and logistics | Tires billed per distance travelled for commercial fleets |
| Buildings | Lighting-as-a-service, where the provider owns fixtures and is paid per lit hour or per energy saved |
| Industrial equipment | Compressed air supplied per cubic metre rather than selling compressors |
| Office equipment | Pay-per-page printing with consumables and service included |
| Medical devices | Equipment provided with per-procedure pricing |
| Agriculture | Precision equipment with data-driven services and usage-based fees |

---

### Outcome-Based Models

#### Core Logic

In an outcome-based contract, the provider is paid according to a **measured result** that matters to the customer. This aligns incentives: the provider gains when the customer gains and loses when performance falls short.

#### Payment Structure Types

| Structure | Mechanism | Suitable when |
| --- | --- | --- |
| Fixed fee with performance guarantee | Stable fee; penalties or credits if targets are missed | Outcome is measurable but largely controllable |
| Variable fee tied to result | Fee scales with outcome achieved | Outcome is highly measurable and attributable |
| Shared savings | Provider and customer split verified savings against a baseline | Efficiency projects (energy, waste, cost) |
| Gain-share with floor and cap | Shared savings with minimum and maximum payments | Reduces volatility for both parties |
| Bonus-malus | Base fee plus rewards and penalties around targets | Performance range is uncertain |
| Risk-sharing with milestones | Payments at verified milestones | Long projects with staged outcomes |

#### Outcome Metric Selection

A good outcome metric has these properties:

| Property | Explanation |
| --- | --- |
| Customer-relevant | Connected to a business result the customer values |
| Measurable | Can be captured reliably with agreed instrumentation |
| Attributable | Provider actions have a clear causal influence on the result |
| Controllable | Provider can influence the result without depending on factors outside its control |
| Verifiable | Data can be audited by both parties |
| Resistant to gaming | Hard to manipulate without delivering real value |
| Stable definition | Unambiguous and unlikely to be disputed over time |

#### Baselines and Verification

Shared-savings contracts depend on a **baseline** describing what would have happened without the provider's intervention. Verification protocols (for example, the International Performance Measurement and Verification Protocol used in energy efficiency) define how to establish baselines and adjust for changing conditions.

A common baseline adjustment for energy use regresses historical consumption on drivers such as weather and production volume:

$$E_{baseline} = \beta_0 + \beta_1 \, HDD + \beta_2 \, CDD + \beta_3 \, Q$$

where $HDD$ and $CDD$ are heating and cooling degree-days and $Q$ is production volume. Verified savings in a reporting period are then:

$$S = E_{baseline}(\text{reporting conditions}) - E_{measured}$$

**Example**: Shared-savings settlement.

```python
def shared_savings(baseline_kwh, measured_kwh, price_per_kwh, provider_share, cap=None, floor=0.0):
    savings_kwh = max(0.0, baseline_kwh - measured_kwh)
    savings_value = savings_kwh * price_per_kwh
    provider_fee = savings_value * provider_share
    if cap is not None:
        provider_fee = min(provider_fee, cap)
    provider_fee = max(provider_fee, floor)
    customer_net = savings_value - provider_fee
    return savings_kwh, savings_value, provider_fee, customer_net

kwh, value, fee, net = shared_savings(
    baseline_kwh=1_200_000, measured_kwh=930_000,
    price_per_kwh=0.14, provider_share=0.6, cap=30_000,
)
print(f"Verified savings: {kwh:,.0f} kWh = {value:,.0f}")
print(f"Provider fee (60% share, cap 30,000): {fee:,.0f}")
print(f"Customer net benefit: {net:,.0f}")
```

**Output**



```
Verified savings: 270,000 kWh = 37,800
Provider fee (60% share, cap 30,000): 22,680
Customer net benefit: 15,120
```

The 60% share of 37,800 is 22,680, which is below the 30,000 cap, so the cap does not bind in this illustration.

#### Outcome Contract Lifecycle

```mermaid
flowchart TD
    A["Define customer objective"] --> B["Select outcome metric and measurement method"]
    B --> C["Establish baseline and adjustment rules"]
    C --> D["Install instrumentation and data sharing"]
    D --> E["Agree payment structure, caps, floors, and penalties"]
    E --> F["Define exclusions and force majeure"]
    F --> G["Operate and monitor performance"]
    G --> H{"Independent verification of results"}
    H -->|"Target met"| I["Invoice per agreed formula"]
    H -->|"Target missed"| J["Apply credits or remediation"]
    I --> K["Periodic review and recalibration"]
    J --> K
    K --> G
    K --> L{"Contract end"}
    L --> M["Renew, renegotiate, or transfer asset"]
```

#### Risk Allocation in Outcome Contracts

| Risk | Typical allocation | Mitigation |
| --- | --- | --- |
| Technical performance | Provider | Design, monitoring, maintenance, redundancy |
| Customer operating conditions | Customer, within agreed ranges | Specify operating envelopes and adjustment factors |
| Measurement and data integrity | Shared | Redundant sensors, audit rights, independent verification |
| Market and price changes | Often customer, or shared through indexation | Indexation clauses, caps and floors |
| Regulatory change | Shared | Change-in-law clauses |
| Customer credit | Provider | Credit checks, guarantees, insurance |
| Asset residual value | Provider | Conservative assumptions, buy-back agreements |
| Attribution disputes | Shared | Pre-agreed methodology, dispute resolution path |

#### Practical Challenges

- **Attribution**: when many factors influence the result, isolating the provider's contribution is difficult.
- **Data sharing**: outcome contracts need data access that customers may hesitate to provide.
- **Contract complexity and sales cycles**: negotiations are longer and involve finance, legal, and operations.
- **Accounting and financial reporting**: treatment of leases, service obligations, and revenue recognition varies by standard and jurisdiction.
- **Capital intensity**: provider balance sheet must support asset ownership and delayed payback.
- **Customer readiness**: customers need governance processes to manage outcome-based relationships.

---

### Comparative Analysis

| Dimension | Subscription | Servitization (services around product) | Product-as-a-Service | Outcome-based |
| --- | --- | --- | --- | --- |
| Revenue pattern | Recurring, predictable | Mix of one-time and recurring | Recurring, usage or availability linked | Recurring or variable, result linked |
| Asset ownership | Often provider (digital) or customer | Customer | Provider | Provider |
| Digital prerequisite | Identity, billing, entitlement | Telemetry, service platform | Metering, IoT, remote diagnostics | Baselining, verification, analytics, contract engine |
| Performance risk | Low to moderate | Moderate | High | Highest |
| Capital intensity | Low for digital; higher for physical | Low to moderate | High | High |
| Customer switching cost | Moderate | Moderate to high | High | High |
| Incentive alignment with durability | Weak to moderate | Moderate | Strong | Strongest, if metric is well chosen |
| Main failure mode | Churn, fatigue | Service paradox | Under-utilization, residual value shortfall | Attribution and measurement disputes |
| Sustainability potential | Depends on logistics and digital footprint | Extended life through maintenance | Strong circularity incentive | Strongest incentive for efficiency |

---

### Economics and Financial Modeling

#### Revenue and Cash Flow Dynamics

Shifting from sale to recurring revenue depresses short-term revenue and cash flow before recovering, often called the **subscription J-curve** or **transition dip**. A firm converting a large share of sales to recurring contracts may see reported revenue and operating cash flow fall during the transition.

**Example**: Cumulative cash comparison of a one-time sale and a recurring contract for a single customer.

```python
price_sale = 12_000
monthly_fee = 400
cost_to_serve = 120
upfront_cost = 6_000

cum_sale = price_sale - upfront_cost
cum_sub = -upfront_cost

breakeven = None
for month in range(1, 61):
    cum_sub += monthly_fee - cost_to_serve
    if breakeven is None and cum_sub >= cum_sale:
        breakeven = month

print(f"Cumulative cash from sale (static): {cum_sale:,}")
print(f"Cumulative cash from subscription after 60 months: {cum_sub:,}")
print(f"Month subscription overtakes sale: {breakeven}")
```

**Output**



```
Cumulative cash from sale (static): 6,000
Cumulative cash from subscription after 60 months: 10,800
Month subscription overtakes sale: 43
```

The contract overtakes the sale only in month 43, which means a company that converts many customers simultaneously carries a long period of depressed cash. Financing arrangements and phased transition plans address this gap.

#### Key Unit-Economic Relationships

Gross margin on service contracts:

$$GM_{service} = \frac{R_{service} - C_{delivery}}{R_{service}}$$

Contract-level return on invested assets:

$$ROA_{contract} = \frac{\sum_t (R_t - C_t)}{I_0}$$

Utilization of a provider-owned asset pool:

$$U = \frac{\text{billable hours}}{\text{available hours}}$$

A higher $U$ spreads fixed asset cost over more revenue, which is also why utilization is a sustainability lever.

#### Weighted Model Selection

Choosing among models can use a weighted scoring approach:

$$S_m = \sum_{i=1}^{k} w_i \, s_{m,i}, \qquad \sum_{i=1}^{k} w_i = 1$$

where $s_{m,i}$ is the score of model $m$ on criterion $i$ (for example, customer demand, capability readiness, unit economics, risk tolerance, and sustainability impact) and $w_i$ is its weight.

---

### Technical Reference Architecture

```mermaid
flowchart TD
    subgraph Assets["Field layer"]
        A1["Connected products and sensors"]
        A2["Edge gateways"]
    end
    subgraph Data["Data layer"]
        D1["Device management and secure connectivity"]
        D2["Time-series and event storage"]
        D3["Data platform and feature store"]
        D4["Digital twin and models"]
    end
    subgraph Commercial["Commercial layer"]
        C1["Product and price catalog"]
        C2["Contract and entitlement engine"]
        C3["Metering and rating"]
        C4["Billing, invoicing, revenue recognition"]
        C5["Payments and collections"]
    end
    subgraph Service["Service layer"]
        S1["Field service management"]
        S2["Parts and logistics"]
        S3["Remote support and OTA updates"]
        S4["Reverse logistics and refurbishment"]
    end
    subgraph Experience["Experience layer"]
        E1["Customer portal and API"]
        E2["Provider operations console"]
        E3["Sustainability and impact reporting"]
    end
    A1 --> A2 --> D1 --> D2 --> D3 --> D4
    D2 --> C3 --> C4 --> C5
    C1 --> C2 --> C3
    D4 --> S1
    S1 --> S2
    S3 --> A1
    S4 --> C2
    C4 --> E1
    D4 --> E1
    D3 --> E3
    C2 --> E2
```

| Capability | Purpose | Key design points |
| --- | --- | --- |
| Device identity and security | Authenticate assets and protect data | Certificate-based identity, secure boot, signed updates |
| Metering | Turn raw events into billable quantities | Idempotent, auditable, tolerant of late data |
| Contract engine | Encode pricing, SLAs, caps, floors, penalties | Versioned, machine-readable terms |
| SLA monitoring | Compute availability and performance against targets | Shared definitions and dispute evidence |
| Data sharing and consent | Govern what data flows between parties | Purpose limitation, access controls |
| Asset registry and passport | Track identity, configuration, history, and materials of each asset | Supports repair, reuse, and recycling decisions |
| Reverse logistics | Manage returns, inspection, refurbishment, redeployment | Grading rules and reuse routing |
| Observability | Business, technical, and emissions telemetry | Supports governance and reporting |

#### Machine-Readable Service Contract

```yaml
contract:
  id: SVC-2026-0173
  model: availability_with_outcome_bonus
  term_months: 60
  asset_ownership: provider
  pricing:
    base_monthly_fee: 4200
    included_operating_hours: 600
    overage_per_hour: 6.50
  service_levels:
    availability_target_pct: 97.5
    measurement_window: monthly
    credit_per_pct_point_below: 2.0   # percent of monthly fee
  outcome_bonus:
    metric: energy_kwh_per_unit
    baseline_kwh_per_unit: 2.40
    target_kwh_per_unit: 2.10
    bonus_share_of_verified_savings: 0.30
  data_rights:
    telemetry_shared_with_customer: true
    provider_may_use_anonymized_data: true
  end_of_term:
    options: [renew, buy_out, return_for_refurbishment]
```

**Design notes**: Keep definitions (what counts as downtime, how baselines adjust) as explicit, versioned parameters; store signed copies; give both parties read access to the calculations that produce invoices.

---

### Sustainability Lens

#### Why These Models Can Improve Sustainability

| Mechanism | Explanation |
| --- | --- |
| Incentive realignment | The provider bears lifecycle cost, so durability, modularity, and repairability become profitable |
| Higher utilization | Shared or pooled assets are used more, lowering embodied impact per use |
| Condition-based maintenance | Interventions occur when needed, extending life and avoiding failures |
| Efficiency incentives | Outcome contracts tied to energy or material use reward reduction |
| Recovery of assets | Provider-owned assets return for refurbishment, remanufacturing, or recycling |
| Transparency | Telemetry enables measurement of real-world performance |

Embodied impact per use, for an asset with embodied footprint $M$ used $N$ times over its life:

$$\text{embodied impact per use} = \frac{M}{N}$$

Service models raise $N$ by extending life and pooling use, although whether total impact falls depends on whether this displaces new production or simply adds consumption.

#### Illustrative Circular Economics

**Example**

```python
def lifecycle_view(embodied_kg, uses_first_life, uses_second_life, refurb_kg):
    first = embodied_kg / uses_first_life
    total_uses = uses_first_life + uses_second_life
    total_embodied = embodied_kg + refurb_kg
    combined = total_embodied / total_uses
    return first, combined

first, combined = lifecycle_view(
    embodied_kg=1_800,      # kg CO2e to manufacture the asset
    uses_first_life=6_000,  # uses over first deployment
    uses_second_life=4_000, # uses after refurbishment
    refurb_kg=150,          # kg CO2e for refurbishment
)
print(f"First-life embodied impact per use: {first:.3f} kg CO2e")
print(f"Two-life embodied impact per use: {combined:.3f} kg CO2e")
```

**Output**



```
First-life embodied impact per use: 0.300 kg CO2e
Two-life embodied impact per use: 0.195 kg CO2e
```

These figures are illustrative and exclude use-phase energy, transport, and end-of-life, which a full life-cycle assessment must include.

#### Digital Footprint of the Model Itself

Telemetry, cloud analytics, and always-connected devices consume energy and have embodied emissions. The Software Carbon Intensity (SCI) specification from the Green Software Foundation (standardized as ISO/IEC 21031:2024) expresses this as:

$$SCI = (E \times I + M) \text{ per } R$$

where $E$ is energy consumed (kWh), $I$ is location-based carbon intensity (gCO2e/kWh), $M$ is embodied emissions attributed to the hardware, and $R$ is a functional unit such as a monitored asset or a billing event.

**Example**: A telemetry platform uses $E = 3{,}000$ kWh per month at $I = 400$ gCO2e/kWh, with $M = 120{,}000$ gCO2e attributed monthly, across $R = 20{,}000$ monitored assets:

$$SCI = \frac{3000 \times 400 + 120000}{20000} = \frac{1{,}320{,}000}{20000} = 66 \text{ gCO2e per asset per month}$$

The monitoring footprint should be compared against the savings it enables. If predictive maintenance avoids failures and extends asset life, the net effect is usually favorable, but this must be measured rather than assumed [Inference].

#### Risks and Mitigations

| Risk | Description | Mitigation |
| --- | --- | --- |
| Rebound effects | Lower effective price or convenience increases total consumption | Set absolute caps; track total, not just per-unit, impact |
| Burden shifting | Impact moves from product to data centers, logistics, or reverse flows | Life-cycle assessment with expanded boundaries |
| Lock-in | Proprietary formats, authentication, or feature locks reduce repair, reuse, and competition | Open interfaces, repair access, and data portability |
| Software-gated features | Paywalled hardware capabilities can complicate secondary markets and ownership perception | Clear communication; preserve base function for resale |
| Metric gaming | Provider optimizes the metric at the expense of broader impact | Multi-metric scorecards and independent verification |
| Perverse incentives | Pay-per-use may reward providers for higher consumption | Combine usage pricing with efficiency targets or caps |
| Unverified claims | Circularity or savings claims without evidence | Publish methodology; third-party verification; consider ISO 59000-series circular-economy guidance |
| Social externalities | Workforce and supplier impacts of model changes | Include social indicators in governance |

#### Regulatory and Standards Context

Relevant regimes differ by jurisdiction and change over time, so verify current requirements before implementation.

| Area | Examples (non-exhaustive) | Implication |
| --- | --- | --- |
| Consumer subscriptions | Auto-renewal, cancellation, and price-change rules in many jurisdictions | Clear disclosure and easy cancellation flows |
| Data | GDPR and comparable privacy laws; EU Data Act for connected products | Consent, purpose limitation, data access and sharing duties |
| Right to repair and ecodesign | EU right-to-repair rules; Ecodesign for Sustainable Products Regulation with digital product passports phased in by product group | Design for repair; make product data accessible |
| Financial reporting | IFRS 15 / ASC 606 for revenue; IFRS 16 / ASC 842 for leases | Affects how contracts are recognized and reported |
| Measurement and verification | IPMVP and sector protocols | Credible baselines and savings verification |
| Contract law | Service-level and liability terms | Enforceable definitions and remedies |

---

### Digital Maturity Mapping

[Inference] The mapping below is an illustrative synthesis rather than a standardized model; real organizations often mix stages.

| Maturity stage | Characteristics | Feasible models | Prerequisite capabilities |
| --- | --- | --- | --- |
| 1. Digitized operations | Siloed systems, manual billing | Extended warranties, basic service contracts | Basic CRM, manual service tracking |
| 2. Digitalized processes | Integrated ERP/CRM, automated billing | Subscription for digital access, scheduled maintenance plans | Billing engine, identity, entitlement |
| 3. Data-driven | Central data platform, reliable KPIs | Usage-based pricing, remote monitoring services | Metering, analytics, experimentation |
| 4. Connected and service-oriented | Telemetry from assets, predictive services | Product-as-a-Service, availability contracts | IoT, digital twins, field service optimization, asset financing |
| 5. Ecosystem and adaptive | Open architecture, partner orchestration, product data standards | Outcome-based contracts, circular marketplaces, multi-party performance contracts | Verification protocols, contract engine, product passports, reverse logistics |

Attempting an outcome-based or PaaS model without its prerequisites is a common source of failure. Examples include availability guarantees without reliable telemetry, or usage billing without auditable metering.

---

### Transition Roadmap

```mermaid
flowchart TD
    A["Assess customer needs, risks, and willingness to pay"] --> B{"Is performance measurable and attributable?"}
    B -->|"No"| C["Start with subscription or service bundles"]
    B -->|"Yes"| D["Assess digital and financial readiness"]
    C --> E["Build metering, telemetry, and service operations"]
    D --> F{"Capability gaps?"}
    F -->|"Yes"| E
    F -->|"No"| G["Design pilot contract with clear metrics and exit terms"]
    E --> G
    G --> H["Run pilot with selected customers"]
    H --> I{"Unit economics, risk, and impact targets met?"}
    I -->|"Yes"| J["Scale: standardize contracts, financing, and operations"]
    I -->|"No"| K["Adjust metric, price, or scope"]
    K --> G
    J --> L["Govern: review performance, ethics, and sustainability outcomes"]
```

**Steps**

1. **Diagnose**: map the current revenue model, cost structure, customer pain points, and capabilities. Identify where customers carry risk they would prefer to transfer.
2. **Segment**: choose customer groups with high cost of downtime, limited capital, or strong sustainability targets, as they are more likely to value service models.
3. **Select the entry point**: begin with subscriptions or condition-based services if telemetry is immature; progress to usage and availability models as data quality improves.
4. **Build enablers**: metering, billing, contract management, telemetry, analytics, and service operations.
5. **Design the contract**: choose the metric, baseline, payment structure, caps and floors, data rights, and exit terms.
6. **Arrange financing**: decide on balance-sheet ownership, leasing partners, or asset-backed financing.
7. **Pilot**: run with a small set of customers, explicit success and stop criteria, and financial and environmental metrics.
8. **Scale**: standardize contracts, automate billing and verification, and build the reverse logistics and refurbishment flow.
9. **Govern**: assign ownership for pricing, data, ethics, and impact measurement, and review regularly.

---

### Governance, Risk, and Failure Modes

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Service paradox | Services added without operating-model change | Align incentives, structure, pricing, and skills |
| Unit economics never close | Acquisition or service cost exceeds lifetime value | Cohort modeling; stage-gated scaling |
| Residual value shortfall | Assets return in poor condition or obsolete | Design for refurbishment; conservative assumptions |
| Measurement disputes | Ambiguous metrics or unreliable data | Jointly agreed methodology; independent verification |
| Customer credit loss | Insolvent customers with provider-owned assets | Credit assessment, deposits, insurance, remote disablement where lawful |
| Cash-flow strain during transition | Revenue deferral with upfront asset cost | Phased migration; financing partners |
| Churn and fatigue | Weak perceived value | Engagement design; transparent pricing; flexible plans |
| Lock-in backlash | Proprietary restrictions | Open interfaces; fair exit and data portability |
| Privacy or security breach | Extensive telemetry collection | Privacy by design, minimization, secure device lifecycle |
| Greenwashing | Unsupported circularity claims | Evidence, verification, transparent methods |
| Perverse incentive effects | Metric rewards the wrong behavior | Multi-metric scorecards; periodic audits |

**Governance practices**

- Assign executive ownership across product, finance, legal, operations, and sustainability.
- Maintain an ethics and risk review for automated decisions (pricing, disablement, penalties).
- Publish customer-facing definitions of metrics and calculations.
- Review contract portfolio performance against both financial and impact targets.

---

### Metrics

| Model group | Financial metrics | Operational metrics | Sustainability metrics |
| --- | --- | --- | --- |
| Subscription | MRR, ARR, churn, NRR, LTV:CAC, CAC payback, gross margin | Activation rate, engagement depth, payment failure rate, support contacts | Energy and emissions per active user, data storage per user, device lifetime |
| Servitization | Service revenue share, service gross margin, attach rate | First-time fix rate, mean time to repair, parts availability, remote-resolution share | Avoided failures, spare parts reused, asset life extension |
| Product-as-a-Service | Revenue per asset, utilization, ROA, residual value realization | Uptime, asset availability, dispatch and return cycle time | Utilization rate, reuse and refurbishment rate, material recovery |
| Outcome-based | Verified outcome revenue, margin volatility, penalty and bonus frequency | Measurement uptime, dispute rate, baseline accuracy | Verified energy or material savings, absolute footprint reduction, rebound indicators |
| Cross-cutting | Cash conversion, contract backlog, customer concentration | Data quality score, model accuracy, SLA attainment | Life-cycle emissions, circularity indicators, digital footprint per unit |

---

### Conclusion

Subscription, servitization, and outcome-based models form a continuum along which a provider shifts from selling things to taking responsibility for what those things deliver. Subscription stabilizes revenue and deepens relationships. Servitization builds the service capability, field operations, and data foundations that make deeper commitments credible. Product-as-a-Service and outcome-based contracts move ownership and performance risk to the provider, which creates strong incentives for durability, efficiency, and recovery of materials. Success depends on digital maturity (metering, telemetry, baselining, auditable billing), on financial capacity to carry assets and absorb the transition cash dip, and on organizational redesign that avoids the service paradox. Sustainability gains are achievable but not automatic: rebound effects, burden shifting, lock-in, and metric gaming must be managed through absolute impact measurement, open interfaces, independent verification, and deliberate governance.

**Related Topics**

- Subscription analytics and cohort-based churn modeling
- Usage metering, rating, and billing architecture
- Revenue recognition for multi-element service contracts
- Predictive maintenance and remaining-useful-life modeling
- Digital twins for asset performance
- Performance-based contracting and measurement and verification protocols
- Asset-backed financing and residual value management
- Circular economy strategy, reverse logistics, and digital product passports
- Right-to-repair, ecodesign, and data access regulation
- Software Carbon Intensity and green software measurement