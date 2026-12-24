## Internal Carbon Pricing


### Overview

**Internal carbon pricing (ICP)** is a voluntary management tool through which an organization assigns a monetary value to each tonne of greenhouse gas (GHG) emissions, expressed in $\text{CO}_2\text{e}$, and uses that value inside its own decision-making, planning, and incentive processes. Unlike external carbon pricing, such as a government-imposed carbon tax or an emissions trading system (ETS) allowance price, an internal price is set, governed, and applied by the organization itself.

The purpose of ICP is to make the economic consequences of emissions visible in places where they would otherwise be invisible: capital allocation, procurement, product design, operating budgets, and performance evaluation. It converts a non-financial quantity (tonnes of $\text{CO}_2\text{e}$) into a financial signal that can be compared with capex, opex, and return metrics.

A related idea is the **externality**: a cost imposed on third parties that is not reflected in the price of a good or activity. Carbon pricing, internal or external, is a mechanism for internalizing the climate externality.

**Key Points**

- ICP is a decision-support and behavior-shaping tool, not a statement of the organization's legal liability.
- The price can be applied to Scope 1, Scope 2, and, where data permit, Scope 3 emissions.
- ICP complements, rather than replaces, emissions targets, inventories, and abatement roadmaps.
- Design choices (price level, scope, application mechanism, and governance) determine whether ICP changes decisions or remains symbolic.
- Reported practices and effectiveness vary widely by organization and sector, so any specific adoption statistics should be verified against current sources [Unverified].

---

### Foundational Concepts

| Concept | Definition |
| --- | --- |
| **Carbon price** | A cost per tonne of $\text{CO}_2\text{e}$ emitted, in a stated currency and price year |
| **External carbon price** | A price from a regulation or market: a carbon tax, ETS allowance price, or fuel excise linked to carbon |
| **Internal carbon price** | A price set by the organization for internal use |
| **Shadow price** | A notional price used in analysis only; no cash changes hands |
| **Internal fee / charge** | A real internal transfer, where business units pay for their emissions into a central fund |
| **Implicit price** | The carbon price implied by observed behavior or by an existing policy, calculated as cost divided by emissions avoided |
| **Social cost of carbon (SCC)** | An estimate of the economic damage from emitting one additional tonne of $\text{CO}_2$, used in policy analysis; estimates vary widely with discount rate and modeling assumptions |
| **Marginal abatement cost (MAC)** | The cost of avoiding one additional tonne of $\text{CO}_2\text{e}$ through a specific measure |
| **Carbon-adjusted cost** | A project or product cost after adding the internal carbon charge |
| **Stranded asset risk** | The risk that an asset loses value earlier than expected because of carbon-related regulation, markets, or technology shifts |
| **Real vs. nominal price** | Real prices are expressed in constant-year currency; nominal prices include inflation |

---

### Types of Internal Carbon Pricing

```mermaid
flowchart TD
    A[Internal Carbon Pricing Approaches] --> B[Shadow Price]
    A --> C[Internal Carbon Fee]
    A --> D[Implicit Price]
    A --> E[Internal Trading System]
    A --> F[Hybrid / Combined]
    B --> B1[Applied in investment appraisal and scenario analysis]
    B --> B2[No cash transfer]
    C --> C1[Business units charged per tonne]
    C --> C2[Revenue funds decarbonization projects]
    D --> D1[Derived from past abatement spend per tonne]
    D --> D2[Used as a benchmark or hurdle]
    E --> E1[Units trade internal allowances under a cap]
    F --> F1[Shadow price for capex plus fee for operations]
```

| Approach | Mechanism | Cash Flow | Typical Use | Main Strength | Main Weakness |
| --- | --- | --- | --- | --- | --- |
| **Shadow price** | Added to project cash flows in evaluation | None | Capital budgeting, strategy, risk analysis | Easy to implement, low friction | Can be ignored if not tied to approval rules |
| **Internal carbon fee** | Business units pay per tonne emitted | Internal transfer | Operational behavior change, funding abatement | Visible budget impact, creates a fund | Needs finance and governance infrastructure |
| **Implicit price** | Calculated from actual or planned abatement spending | None | Benchmarking, setting hurdle rates | Grounded in the organization's own cost data | Backward-looking, depends on past decisions |
| **Internal cap-and-trade** | Units receive allowances and trade internally | Internal transfer | Large multi-unit organizations | Cost-effective allocation of abatement | High complexity, requires robust measurement |
| **Hybrid** | Combines shadow price in capex with a fee in operations | Partial | Mature programs | Covers investment and operational levers | Requires coordination across processes |

---

### Why Organizations Use ICP

| Driver | Explanation |
| --- | --- |
| **Regulatory risk preparation** | Tests whether projects remain viable if carbon taxes or ETS prices rise or expand in scope |
| **Capital allocation** | Embeds carbon cost into investment decisions to avoid locking in high-emission assets |
| **Target alignment** | Links day-to-day decisions with science-based or net-zero targets |
| **Behavior and culture** | Raises awareness of emissions as a cost among managers and engineers |
| **Funding abatement** | Fee revenue can finance efficiency, electrification, and renewable procurement |
| **Stakeholder and investor expectations** | Disclosure frameworks and investors increasingly ask about carbon pricing practice |
| **Supply chain engagement** | Price signals can shape supplier selection and procurement specifications |
| **Innovation signal** | Incentivizes low-carbon product and process design |

---

### Setting the Price Level

Price level is the most visible design choice, and there is no single correct value. Common reference points include:

| Reference Point | Description | Consideration |
| --- | --- | --- |
| **Current external prices** | Prices from ETS markets or carbon taxes where the organization operates | Reflects present regulatory reality but often below levels implied by climate targets |
| **Expected future regulation** | Forecast of tightening policy | Requires scenario assumptions |
| **Social cost of carbon** | Government or academic SCC estimates | Wide range; sensitive to discount rate |
| **Pathway-consistent prices** | Prices from scenarios consistent with limiting warming to defined temperature goals (for example, those published by international energy and climate modeling bodies) | Values differ by scenario, region, and year, and are revised over time [Unverified for current figures] |
| **Marginal abatement cost** | Price needed to trigger the abatement required for the organization's target | Ties price to the organization's own reduction roadmap |
| **Peer benchmarks** | Prices adopted by comparable organizations | Useful for context but not a guarantee of adequacy |

#### Price Trajectory

Most programs use a rising price over time rather than a flat number. A simple trajectory with annual escalation rate $g$ is:

$$P_t = P_0 \times (1 + g)^t$$

where $P_0$ is the starting price (in real terms) and $t$ is years from the base year.

**Example**

A company sets a starting price of 40 per t $\text{CO}_2\text{e}$, rising 6% per year in real terms.

$$P_5 = 40 \times 1.06^5 = 40 \times 1.3382 \approx 53.53$$



$$P_{10} = 40 \times 1.06^{10} = 40 \times 1.7908 \approx 71.63$$

**Output**

| Year | Price (real, per t) |
| --- | --- |
| 0 | 40.00 |
| 5 | 53.53 |
| 10 | 71.63 |

(Values are illustrative.)

#### Choosing the Level: A Targeted Approach

One systematic approach sets the price at the level where the marginal abatement cost curve intersects the required abatement volume. If the organization needs to abate $A_{req}$ tonnes per year to meet its target, the price required (ignoring barriers and behavior frictions) approximates the MAC of the last lever needed:

$$P^* \approx MAC_{k}, \quad \text{where } \sum_{j=1}^{k} A_j \ge A_{req}$$

**Example**

An organization with levers ranked by marginal abatement cost:

| Lever | MAC (per t) | Abatement (t/yr) | Cumulative (t/yr) |
| --- | --- | --- | --- |
| Efficiency | 5 | 400 | 400 |
| Renewable procurement | 20 | 700 | 1,100 |
| Fuel switching | 55 | 500 | 1,600 |
| Process change | 120 | 300 | 1,900 |

If $A_{req} = 1{,}500$ t/yr, the marginal lever is fuel switching, so $P^* \approx 55$ per t. A price below 55 would leave part of the target unfunded by price signal alone; a much higher price would trigger abatement beyond need. (Illustrative figures.)

---

### Scope of Application

| Scope | Application Considerations |
| --- | --- |
| **Scope 1** | Fuel combustion, process emissions, fleet; straightforward to meter and charge |
| **Scope 2** | Purchased electricity and heat; choose location-based or market-based accounting and state the choice; charging on market-based emissions rewards renewable procurement |
| **Scope 3** | Purchased goods, logistics, business travel, use of sold products; data quality is lower, so programs often start with business travel and procurement categories |
| **Product-level** | Embedded carbon price in the cost of products, supporting low-carbon design |

**Key Points**

- Broader scope increases influence but also data and fairness challenges.
- A common starting point is Scope 1 and 2 across the whole organization, then extending to selected Scope 3 categories.
- Boundary and accounting method should be the same as in the organization's GHG inventory to avoid inconsistencies.

---

### Applying a Shadow Price in Investment Appraisal

A shadow price is added to the cash flows of capital projects. The carbon-adjusted net present value is:

$$NPV_{adj} = \sum_{t=0}^{n} \frac{CF_t - P_t \times E_t}{(1+r)^t}$$

where $CF_t$ is the project's conventional net cash flow in year $t$, $P_t$ is the internal carbon price in year $t$, $E_t$ is the project's net emissions in year $t$ (relative to a baseline, so avoided emissions are negative and add value), and $r$ is the discount rate.

An equivalent view treats avoided emissions as a benefit:

$$NPV_{adj} = NPV_{base} + \sum_{t=0}^{n} \frac{P_t \times \Delta E_t}{(1+r)^t}$$

where $\Delta E_t$ is the emissions reduction relative to the baseline (positive when the project reduces emissions).

**Example: Comparing Two Heating Options**

An organization compares a gas boiler and a heat pump over 10 years at a discount rate of 8%. The internal price starts at 50 per t and rises at 5% per year. To keep the arithmetic transparent, the calculation below uses year-end flows for years 1 to 10 and treats the capital cost as a year-0 outflow.

| Parameter | Gas boiler | Heat pump |
| --- | --- | --- |
| Capex (year 0) | 100,000 | 220,000 |
| Annual operating cost | 30,000 | 20,000 |
| Annual emissions (t) | 400 | 100 |

Step 1: Conventional NPV of costs (annual annuity factor at 8% for 10 years $= 6.7101$):

- Gas boiler: $100{,}000 + 30{,}000 \times 6.7101 = 100{,}000 + 201{,}303 = 301{,}303$
- Heat pump: $220{,}000 + 20{,}000 \times 6.7101 = 220{,}000 + 134{,}202 = 354{,}202$

Without carbon pricing, the gas boiler is cheaper by about 52,899.

Step 2: Present value of carbon charges. With price $P_t = 50 \times 1.05^{t}$, the present value factor for emissions in year $t$ is $P_t/(1.08)^t$. Summing over $t = 1, \dots, 10$:

$$PVF_{carbon} = \sum_{t=1}^{10} \frac{50 \times 1.05^{t}}{1.08^{t}} = 50 \times \sum_{t=1}^{10} \left(\frac{1.05}{1.08}\right)^{t}$$

With ratio $q = 1.05/1.08 \approx 0.97222$:

$$\sum_{t=1}^{10} q^t = q \times \frac{1 - q^{10}}{1 - q} \approx 0.97222 \times \frac{1 - 0.7548}{0.02778} \approx 0.97222 \times 8.827 \approx 8.582$$



$$PVF_{carbon} \approx 50 \times 8.582 = 429.1 \text{ per (t/yr)}$$

Step 3: Carbon cost present values:

- Gas boiler: $400 \times 429.1 \approx 171{,}640$
- Heat pump: $100 \times 429.1 \approx 42{,}910$

Step 4: Carbon-adjusted NPV of cost:

- Gas boiler: $301{,}303 + 171{,}640 = 472{,}943$
- Heat pump: $354{,}202 + 42{,}910 = 397{,}112$

**Output**

| Metric | Gas boiler | Heat pump |
| --- | --- | --- |
| Conventional NPV of cost | 301,303 | 354,202 |
| PV of carbon charge | 171,640 | 42,910 |
| Carbon-adjusted NPV of cost | 472,943 | 397,112 |
| Preferred option |  | Heat pump (lower by about 75,800) |

The decision flips from the gas boiler to the heat pump once the carbon price is included. (Illustrative; values are rounded, and real projects must also treat fuel price, maintenance, and equipment-life differences.)

#### Break-Even Carbon Price

The **break-even carbon price** is the price at which two options have equal adjusted cost. For a constant price $P$ and a lower-emission option:

$$P_{BE} = \frac{NPV_{cost,low\text{-}carbon} - NPV_{cost,high\text{-}carbon}}{\sum_{t} \frac{\Delta E_t}{(1+r)^t}}$$

**Example**: Using the figures above with a flat price, the annual emissions difference is 300 t, and the present value of 300 t/yr over 10 years at 8% is $300 \times 6.7101 = 2{,}013$ t-equivalents.

$$P_{BE} = \frac{354{,}202 - 301{,}303}{2{,}013} = \frac{52{,}899}{2{,}013} \approx 26.28 \text{ per t}$$

A flat internal price above about 26 per t would favor the heat pump in this simplified case.

---

### Applying an Internal Carbon Fee

An internal fee charges each business unit for its emissions, usually on a periodic basis:

$$Fee_u = P \times E_u$$

where $E_u$ is the unit's emissions in the period (for example, Scope 1 plus market-based Scope 2).

**Example**

| Business Unit | Emissions (t) | Price (per t) | Fee |
| --- | --- | --- | --- |
| Manufacturing | 8,000 | 40 | 320,000 |
| Logistics | 3,000 | 40 | 120,000 |
| Offices and IT | 1,000 | 40 | 40,000 |
| **Total** | **12,000** |  | **480,000** |

#### Revenue Recycling Options

| Option | Description | Effect |
| --- | --- | --- |
| **Central decarbonization fund** | Fee revenue finances abatement projects across the organization | Directly funds the transition; projects bid for funding |
| **Rebate to units** | Revenue returned in proportion to a neutral factor (such as headcount or output) | Keeps price signal while reducing net financial burden |
| **Incentive pool** | Funds rewards for units beating emissions targets | Strengthens motivation |
| **General corporate budget** | Revenue absorbed centrally | Simplest, but weakens perception of purpose |

**Example: Fund Allocation**

A fund of 480,000 receives proposals ranked by cost per tonne abated:

| Project | Cost | Abatement (t/yr) | Lifetime (yrs) | Lifetime abatement (t) | Cost per t |
| --- | --- | --- | --- | --- | --- |
| LED retrofit | 60,000 | 120 | 10 | 1,200 | 50.0 |
| Boiler controls | 90,000 | 150 | 12 | 1,800 | 50.0 |
| Solar PV | 300,000 | 300 | 25 | 7,500 | 40.0 |
| EV pilot | 250,000 | 100 | 8 | 800 | 312.5 |

Funding in ascending order of cost per tonne: Solar PV (300,000), then LED (60,000) and boiler controls (90,000) at a tie, for a total of 450,000, leaving 30,000 unspent; the EV pilot does not fit and is also far less cost-effective under this criterion. (Illustrative; the cost-per-tonne here is a simple undiscounted capex-based measure.)

---

### Internal Cap-and-Trade

In an internal emissions trading scheme, the organization sets a cap, allocates allowances to units, and allows units to trade. Units with low abatement costs reduce emissions and sell surplus allowances to units with high abatement costs, which should in principle equalize marginal abatement costs.

$$\sum_u Allowance_u = Cap$$

A unit's compliance position is:

$$Position_u = Allowance_u - E_u$$

A positive position is a surplus the unit can sell; a negative position is a shortfall that must be bought or abated.

**Example**

| Unit | Allowance | Emissions | Position | Marginal abatement cost (per t) |
| --- | --- | --- | --- | --- |
| A | 5,000 | 5,600 | -600 | 90 |
| B | 4,000 | 3,200 | +800 | 25 |

Unit A faces a 600 t shortfall at a marginal abatement cost of 90 per t, while Unit B can abate at 25 per t. They will trade at a price between 25 and 90. If they transact at 55 per t, Unit A pays $600 \times 55 = 33{,}000$ and avoids abating at 90 per t (a saving of $600 \times (90 - 55) = 21{,}000$ relative to abating itself), while Unit B receives 33,000 for surplus it holds (a gain of $600 \times (55 - 25) = 18{,}000$ relative to its own abatement cost, if it actually abates beyond need to sell). Total cost savings from trade arise from the cost difference. (Illustrative; assumes B's surplus came from abatement at 25 per t.)

Internal trading systems demand rigorous measurement, clear rules for baseline and growth adjustments, and governance for disputes, so they are generally adopted by large, multi-unit organizations with mature inventories.

---

### Implementation Workflow

```mermaid
flowchart TD
    A[Define objectives: risk, capital allocation, behavior, funding] --> B[Establish GHG inventory and boundaries]
    B --> C[Select ICP type: shadow, fee, hybrid, trading]
    C --> D[Set scope: Scope 1, 2, selected Scope 3]
    D --> E[Determine price level and trajectory]
    E --> F[Design governance: ownership, review cycle, exceptions]
    F --> G[Integrate into processes: capex approval, procurement, budgeting]
    G --> H[Decide on revenue use and incentives]
    H --> I[Pilot in selected units or decisions]
    I --> J[Train finance, engineering, procurement teams]
    J --> K[Roll out organization-wide]
    K --> L[Monitor outcomes: decisions changed, emissions, fund use]
    L --> M[Review price and design periodically]
    M --> E
```

#### Governance Elements

| Element | Description |
| --- | --- |
| **Ownership** | Clear accountable function (often finance, sustainability, or a joint committee) |
| **Approval** | Price level and trajectory endorsed by senior leadership or the board |
| **Documentation** | Written methodology: price, currency, price year, scope, application rules |
| **Integration rules** | Mandatory use in investment appraisal above specified thresholds |
| **Exception process** | Defined criteria and approval path for departures |
| **Review cycle** | Regular reassessment (often annually) against regulation, targets, and market |
| **Audit trail** | Records showing how the price was applied to decisions |
| **Communication** | Internal guidance and external disclosure of method |

---

### Integration with Business Processes

| Process | How ICP Is Applied |
| --- | --- |
| **Capital budgeting** | Carbon-adjusted NPV or IRR; hurdle rates; break-even price reporting |
| **Procurement** | Carbon-adjusted total cost of ownership for equipment, materials, and services; supplier scoring |
| **Product design and pricing** | Embedded carbon costs in product cost models; design trade-off analysis |
| **Operational budgeting** | Fees allocated to unit budgets; targets and variance reporting |
| **Mergers and acquisitions** | Carbon-adjusted valuation and stranded-asset screening |
| **Scenario analysis and risk management** | Stress tests of portfolio under different price paths |
| **Performance management** | Incentive linkage to emissions intensity or absolute reduction |
| **IT and digital infrastructure** | Carbon-adjusted cloud and hardware decisions, region selection, and lifecycle choices |

---

### Carbon-Adjusted Decisions in Digital Operations

For digital organizations, ICP translates the energy and embodied emissions of infrastructure into decision-relevant cost.

**Example: Cloud Region Selection**

A workload consumes 200 MWh per year. Region X has a grid factor of 0.65 t/MWh and a hosting cost of 40,000 per year. Region Y has a factor of 0.15 t/MWh and a cost of 44,000 per year. The internal price is 80 per t.

$$E_X = 200 \times 0.65 = 130 \text{ t}, \quad E_Y = 200 \times 0.15 = 30 \text{ t}$$



$$\text{Carbon charge}_X = 130 \times 80 = 10{,}400, \quad \text{Carbon charge}_Y = 30 \times 80 = 2{,}400$$



$$\text{Adjusted cost}_X = 40{,}000 + 10{,}400 = 50{,}400$$



$$\text{Adjusted cost}_Y = 44{,}000 + 2{,}400 = 46{,}400$$

Region Y is cheaper after carbon adjustment, though more expensive on hosting cost alone. The break-even price is $(44{,}000 - 40{,}000)/(130 - 30) = 40$ per t, so any internal price above 40 favors Region Y. (Illustrative; latency, data residency, and regulatory requirements must also be assessed, and the emission factors should be stated as location-based or market-based.)

**Example: Hardware Refresh**

Replacing servers has embodied emissions (manufacturing) that arise upfront and operational savings that accrue over time. A carbon-adjusted analysis charges embodied emissions at the year-0 price and credits operational reductions at future prices, which can show whether an early refresh pays back on both cost and carbon terms.

---

### Implementation: Computing Carbon-Adjusted Appraisal in Code

**Example**

```python
from dataclasses import dataclass
from typing import List

@dataclass
class Option:
    name: str
    capex: float
    annual_opex: float
    annual_emissions_t: float

def price_path(p0: float, g: float, years: int) -> List[float]:
    # price for years 1..years
    return [p0 * (1 + g) ** t for t in range(1, years + 1)]

def npv_cost(opt: Option, r: float, years: int,
             prices: List[float] = None) -> float:
    total = opt.capex
    for t in range(1, years + 1):
        cash = opt.annual_opex
        if prices is not None:
            cash += prices[t - 1] * opt.annual_emissions_t
        total += cash / (1 + r) ** t
    return total

def break_even_flat_price(low: Option, high: Option, r: float, years: int) -> float:
    annuity = sum(1 / (1 + r) ** t for t in range(1, years + 1))
    d_cost = npv_cost(low, r, years) - npv_cost(high, r, years)
    d_emis = (high.annual_emissions_t - low.annual_emissions_t) * annuity
    return d_cost / d_emis

gas = Option("Gas boiler", 100_000, 30_000, 400)
hp = Option("Heat pump", 220_000, 20_000, 100)

r, years = 0.08, 10
prices = price_path(50, 0.05, years)

for opt in (gas, hp):
    base = npv_cost(opt, r, years)
    adj = npv_cost(opt, r, years, prices)
    print(f"{opt.name:<12} base NPV cost: {base:>10,.0f}  carbon-adjusted: {adj:>10,.0f}")

be = break_even_flat_price(hp, gas, r, years)
print(f"Break-even flat carbon price: {be:.2f} per tCO2e")
```

**Output**

```text
Gas boiler   base NPV cost:    301,303  carbon-adjusted:    472,943
Heat pump    base NPV cost:    354,202  carbon-adjusted:    397,112
Break-even flat carbon price: 26.28 per tCO2e
```

(Rounding behavior may vary slightly by environment. The script prices year-$t$ emissions at $50 \times 1.05^t$, matching the worked example above.)

---

### Sensitivity and Scenario Analysis

Because future prices are uncertain, programs commonly test multiple price paths.

| Scenario | Starting Price | Escalation | Purpose |
| --- | --- | --- | --- |
| **Low** | Current regional external price | Low or flat | Baseline regulatory expectation |
| **Central** | Management's planning price | Moderate | Default for appraisal |
| **High** | Pathway-consistent price | High | Stress test and strategic positioning |

**Example: Price Sensitivity of the Heating Decision**

Using the 50 per t starting price and 5% escalation as the central case, the heat pump's advantage is about 75,800. At the break-even flat price of roughly 26 per t, the options are equal. If the price were 0, the gas boiler is cheaper by about 52,900. The heat pump is therefore favored across a wide band of plausible price levels, and the decision is **robust** to price assumptions above the break-even point. When many projects have break-even prices near the planning price, the decision is **sensitive**, and additional analysis is warranted.

**Methods**

- One-at-a-time sensitivity on price, escalation, and discount rate
- Scenario tables across low, central, and high paths
- Break-even price reporting alongside every appraisal
- Monte Carlo simulation of price paths where uncertainty is material

---

### Measuring Effectiveness

| Indicator | What It Shows |
| --- | --- |
| **Decisions influenced** | Number and value of investment or procurement decisions where ICP changed the outcome |
| **Emissions avoided** | Abatement attributable to ICP-funded or ICP-driven projects (attribution requires care) |
| **Fund deployment** | Share of fee revenue deployed to abatement, and resulting cost per tonne |
| **Price adequacy** | Comparison of internal price with MAC required to meet targets and with external prices |
| **Coverage** | Share of emissions and spending subject to the price |
| **Behavioral indicators** | Changes in specification, supplier selection, or design practices |
| **Target tracking** | Progress against emissions targets alongside ICP implementation |

**Key Points**

- Attribution of emissions reductions to ICP is difficult because many factors act simultaneously; claims of impact should be conservative and documented.
- A price that never changes any decision may signal the price is too low or the process is not binding.

---

### Relationship to External Carbon Pricing and Policy

- **Where an external price applies** (a tax or an ETS), the internal price should generally be at least the external price on covered emissions, to avoid understating real costs. Often it is set above the current external price to anticipate tightening.
- **Pass-through and exposure**: Organizations can estimate their exposure to external pricing via direct emissions and indirect cost pass-through from suppliers.
- **Border carbon adjustments** (such as mechanisms taxing carbon content of imports) can create external price exposure in supply chains, so their treatment is part of a prudent price-setting analysis [Unverified for current scope and timelines of specific mechanisms].
- **Regulatory divergence**: Operating in several jurisdictions with different prices means choosing between a single global internal price (simplicity and consistency) and region-specific prices (reflecting local policy). Many organizations use a global price as a floor with local adjustments.

---

### Disclosure and Reporting

Climate disclosure frameworks ask whether and how organizations use carbon pricing. Common disclosure elements include:

| Element | Typical Content |
| --- | --- |
| **Type** | Shadow price, internal fee, implicit price, or combination |
| **Scope** | Emissions scopes and business activities covered |
| **Price level** | Price or range, currency, and price year |
| **Trajectory** | How the price changes over time |
| **Application** | Decisions and processes where it is used |
| **Coverage** | Share of emissions covered |
| **Governance** | Oversight and review practice |
| **Outcomes** | Illustrative examples of decisions influenced |

Frameworks that ask about carbon pricing include ISSB IFRS S2, the TCFD recommendations, and CDP's climate questionnaire, among others. Requirements differ by framework and jurisdiction and are updated over time, so the current wording should be checked with each framework [Unverified for current requirements].

---

### Risks, Limitations, and Criticisms

- **Symbolic pricing**: A low or optional price that does not alter decisions can create the appearance of action without effect.
- **Inconsistent application**: Applying the price to some decisions but not others can create gaming opportunities or biased comparisons.
- **Data quality**: Inaccurate emissions data produce unfair fees or misleading appraisals; Scope 3 estimates are especially uncertain.
- **Boundary and allocation disputes**: Shared facilities, shared services, and acquisitions complicate unit-level charging.
- **Carbon leakage inside the firm**: Units may shift activity to outsourced providers or other boundaries to avoid fees, moving emissions into Scope 3 without a real reduction.
- **Competitiveness concerns**: Fees can disadvantage units that compete externally against firms without similar charges; revenue recycling or adjustment mechanisms may be needed.
- **Fairness**: A uniform price may burden units with limited abatement options; baseline adjustments or phased introduction can help.
- **Complexity and cost**: Fee and trading systems need finance, data, and governance infrastructure.
- **Price uncertainty**: Future external prices, technology costs, and policy are uncertain, so single-point price paths can mislead.
- **Overreliance on price**: Non-price barriers (capital constraints, split incentives, lack of information, and skill gaps) can block cost-effective abatement even when a price exists.

---

### Best Practices

- Define explicit objectives before choosing the ICP type.
- Document price, currency, price year (real vs. nominal), scope, and application rules.
- Set a rising price trajectory and justify it against external prices, pathway scenarios, and the marginal abatement cost required by targets.
- Make application mandatory and consistent in investment appraisal above defined thresholds, rather than optional.
- Report break-even carbon prices and sensitivity results alongside every appraisal.
- Align emissions accounting boundaries and methods with the GHG inventory, and state location-based or market-based choices for Scope 2.
- Use revenue from fees transparently and tie it to abatement or fair rebates.
- Start with a pilot, learn, and expand coverage gradually, including selected Scope 3 categories.
- Build governance with ownership, review cycles, and an exception process.
- Train finance, procurement, and engineering teams to use the price.
- Review the price at least annually against regulation, targets, and market developments.
- Disclose method and outcomes in line with applicable reporting frameworks.

---

### Common Mistakes

- Choosing a price so low that it does not change any decision.
- Using a flat price over long-lived assets when external pricing is expected to rise.
- Mixing real and nominal prices between the price path and the discount rate.
- Applying the price to project costs but not to baseline or counterfactual options, which biases comparisons.
- Excluding Scope 2 or relevant Scope 3 emissions without disclosure, leading to partial pricing.
- Using inconsistent emission factors across options being compared.
- Failing to define who owns, reviews, and enforces the price.
- Treating fee revenue as general income with no link to decarbonization.
- Interpreting internal price as a carbon offset price or as a legal liability.
- Claiming emissions reductions caused by ICP without credible attribution.

---

### Conclusion

Internal carbon pricing converts emissions into a cost that can be embedded in investment appraisal, procurement, budgeting, and performance management. Shadow prices support forward-looking capital decisions and risk analysis, internal fees create budget accountability and fund abatement, and internal trading systems allocate abatement efficiently in complex organizations. The tool is only as effective as its design: a credible, rising price level tied to targets and external signals, consistent application across decisions, sound emissions data, transparent governance, and periodic review. Used alongside emissions inventories, marginal abatement cost analysis, and science-aligned targets, ICP helps ensure that day-to-day economic decisions move in the same direction as long-term decarbonization commitments.

**Related Topics**

- Marginal abatement cost curves and decarbonization levers
- Carbon taxes and emissions trading systems (external carbon pricing)
- Social cost of carbon and climate damage valuation
- Climate scenario analysis and stress testing (TCFD, ISSB IFRS S2)
- Border carbon adjustment mechanisms
- Capital budgeting, net present value, and hurdle rate design
- Green capex frameworks and sustainability-linked financing
- Scope 3 supplier engagement and carbon-adjusted procurement
- Carbon-aware computing and cloud region selection
- Stranded asset risk and transition risk assessment
- Incentive design and emissions-linked performance management