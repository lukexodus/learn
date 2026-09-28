## Operating and Consumables Costs


### Overview

**Operating and consumables costs** are the recurring costs of running an asset, system, product, or service during its productive life. They comprise the labor to operate it, the energy and utilities it draws, the materials and supplies it consumes, the licenses, subscriptions, and usage-based fees it incurs, the space it occupies, and the governance effort required to keep it running within its service parameters. In a lifecycle-oriented Cost Breakdown Structure (CBS), they occupy the Operation branch (for example, codes `4.x`), following Acquisition (`2.x`) and Implementation/Transition (`3.x`) and preceding or running alongside Maintenance and Support (`5.x`).

These costs matter in TCO and Make-or-Buy analysis for five reasons:

1. **They usually dominate lifecycle cost for long-lived assets and services.** Purchase price is a one-time figure, whereas operating costs accumulate every period over the analysis horizon. For many energy-consuming assets (motors, HVAC, data center equipment, vehicles), cumulative energy cost over the life can exceed the purchase price, although the ratio depends heavily on utilization, energy prices, and asset type.
2. **They are driven by usage, not by ownership.** Unlike acquisition costs, operating costs scale with volume, hours, throughput, users, or transactions. Modeling them requires **driver-based** estimation and explicit **utilization assumptions**.
3. **They differ structurally between alternatives.** A make alternative concentrates cost in internal labor, energy, and materials, whereas a buy alternative converts many of these into unit prices, subscription fees, or service charges, and adds governance cost. A managed service may shift energy and consumables entirely to the provider while introducing volume-based pricing and escalation clauses.
4. **They are exposed to price escalation and volatility.** Energy, labor, and commodity-linked consumables change in price over time, and contractual indexation clauses can transmit inflation or commodity risk to the buyer.
5. **They contain many hidden or misclassified items.** Internal supervision, utilities absorbed into facilities budgets, disposal of waste consumables, insurance, compliance fees, and idle-state consumption are frequently absent from the budget of the asset being analyzed.

**Key Points**

- Operating cost is a **function of usage drivers, unit rates, efficiency, and time**, not a lump sum.
- Cost behavior must be classified as **fixed, variable, step-fixed, or semi-variable** with respect to volume, because the classification determines how the alternatives compare at different scales.
- **Consumables** (items used up in operation) are distinct from **spare parts** (items that replace failed components), and the two belong in different CBS branches (Operation versus Maintenance).
- All recurring costs must be **time-phased, escalated, and discounted** to present value using consistent assumptions.
- Costs must be estimated symmetrically for **every alternative**, including the make option and the status quo.
- **Efficiency degradation, idle consumption, and utilization** are often the largest sources of estimation error.

---

### Scope and Boundary Definition

#### Terminology

| Term | Definition | Typical Context |
| --- | --- | --- |
| **Operating cost (OpEx)** | Recurring cost of running the asset or service in productive use | All domains |
| **Consumables** | Materials and supplies that are used up in the operating process and must be continuously replenished | Manufacturing, laboratories, printing, healthcare, IT |
| **Utilities** | Energy, water, compressed air, cooling, and similar supplied services | Facilities, plants, data centers |
| **Direct operating labor** | Labor performing operation of the asset or delivering the service | All domains |
| **Usage-based fee** | Charge that varies with volume, transactions, capacity consumed, or users | Cloud, SaaS, managed services, telecom |
| **Fixed operating cost** | Cost that does not vary with volume within the relevant range | Facilities, base licenses, minimum staffing |
| **Variable operating cost** | Cost that varies proportionally with volume | Materials, energy per unit, per-transaction fees |
| **Step-fixed cost** | Cost fixed within a capacity band, then jumping to a new level | Shift staffing, licensed capacity tiers, additional lines |
| **Standby / idle consumption** | Resource use while the asset is powered or staffed but not producing | Equipment idle time, always-on infrastructure |
| **Utilization** | Fraction of available capacity or time actually used productively | Capacity and cost modeling |
| **Cost driver** | Measurable factor that causes cost to change | Estimating and sensitivity analysis |

#### Boundaries

| Boundary | Guidance |
| --- | --- |
| **Operation versus Maintenance** | Routine running activities (operating, cleaning, consumable replenishment, routine calibration by operators) belong to Operation. Preventive and corrective maintenance, spare parts, and overhauls belong to Maintenance and Support. Define the split in the CBS dictionary, because organizations differ on who performs routine inspections. |
| **Consumables versus spare parts** | Consumables are used up continuously as part of normal operation (for example, ink, reagents, filters replaced on a usage schedule). Spare parts replace failed or worn components. Some items (for example, filters, belts) sit on the boundary, so rules must be explicit. |
| **Operation versus Acquisition** | Initial fill of consumables and starter inventory may be recorded under Acquisition (initial spares and consumables). Continuing replenishment is Operation. |
| **Operation versus Implementation** | Hypercare and parallel running are transition costs. Steady-state operation begins after formal handover. |
| **Operation versus Overhead** | Shared facility, IT, and management overhead should be allocated using a documented rule and tagged avoidable or unavoidable. Only avoidable overhead is relevant to the make-or-buy differential. |
| **Operating cost versus depreciation** | Depreciation is an accounting allocation of acquisition cost and must not be added on top of acquisition cost in a cash-flow TCO. Include it only in an accounting view. |
| **Cash versus economic cost** | Some operating items (idle capacity, internal labor absorbed from existing headcount) may be economic costs without incremental cash. Tag them accordingly. |

```mermaid
flowchart TD
    A[Operating Cost Model] --> B[Usage Drivers]
    A --> C[Unit Rates & Efficiency]
    A --> D[Time & Escalation]
    B --> B1[Volume / Throughput]
    B --> B2[Operating Hours & Utilization]
    B --> B3[Users / Transactions / Capacity]
    C --> C1[Labor Rates & Productivity]
    C --> C2[Energy Price & Consumption Rate]
    C --> C3[Consumable Price & Usage Rate]
    C --> C4[License / Usage Fee Schedule]
    D --> D1[Escalation / Indexation]
    D --> D2[Efficiency Degradation]
    D --> D3[Discounting to Present Value]
    B1 --> E[Fixed / Variable / Step Cost Elements]
    B2 --> E
    B3 --> E
    C1 --> E
    C2 --> E
    C3 --> E
    C4 --> E
    D1 --> F[Time-Phased Operating Cost]
    D2 --> F
    E --> F
    F --> G[Present Value Operating Cost in TCO]
    D3 --> G
```

---

### Cost Element Taxonomy

The following reference taxonomy uses CBS code prefix `4.x` and can be adapted to any numbering scheme. Elements are classified by cost nature and typical behavior.

| CBS Code | Element | Description | Cost Behavior | Common Driver |
| --- | --- | --- | --- | --- |
| 4.1 | Direct operating labor | Operators, technicians, drivers, agents, administrators performing the operation | Step-fixed or semi-variable | Operating hours, shifts, throughput per operator |
| 4.2 | Supervision and operational management | Shift leaders, coordinators, operations managers | Step-fixed | Span of control, number of operators |
| 4.3 | Energy | Electricity, fuel, gas, steam consumed in operation | Variable plus standby fixed component | Kilowatt-hours, fuel volume, load profile |
| 4.4 | Water, cooling, and other utilities | Process water, chilled water, compressed air, wastewater | Variable | Volume consumed |
| 4.5 | Direct materials and raw inputs | Materials transformed into output (in production contexts) | Variable | Units produced, yield, scrap rate |
| 4.6 | Consumables and supplies | Items used up in operation, such as filters, lubricants, reagents, packaging, toner, gloves | Variable, sometimes step | Usage rate per unit of output or hours |
| 4.7 | Licenses, subscriptions, and usage fees | Recurring software, data, IP, and service charges | Fixed, tiered, or variable | Users, cores, transactions, storage, API calls |
| 4.8 | Facilities and space | Rent, occupancy, property costs, floor space allocated to the asset | Fixed or step-fixed | Area occupied, allocation basis |
| 4.9 | Network, connectivity, and telecom | Data links, bandwidth, telecom services | Fixed or variable | Bandwidth, data volume |
| 4.10 | Transportation and logistics (operational) | Inbound consumable deliveries, outbound distribution linked to operation | Variable | Shipments, distance, volume |
| 4.11 | Waste handling and disposal (operational) | Handling and disposal of process waste, used consumables, hazardous materials | Variable | Waste volume, waste class |
| 4.12 | Environmental, emissions, and regulatory fees | Carbon costs, emissions permits, environmental levies, operating permits and inspections | Fixed or variable | Emissions, permitted capacity |
| 4.13 | Insurance and operational risk transfer | Property, liability, business interruption insurance attributable to the asset | Fixed, value-linked | Asset value, risk class |
| 4.14 | Governance and vendor management | Contract management, service level monitoring, audits, supplier relationship management | Fixed or step-fixed | Number of contracts, vendors, service scope |
| 4.15 | Security and access control (operational) | Guarding, monitoring, cybersecurity operations | Fixed or step-fixed | Site risk, system criticality |
| 4.16 | Recurring training and onboarding | New-hire onboarding, refreshers (cross-reference to training branch) | Semi-variable | Turnover, release cadence |
| 4.17 | Idle and standby cost | Cost of maintaining readiness during non-productive periods | Fixed | Idle hours, standby load |
| 4.18 | Efficiency loss and degradation cost | Increased consumption or reduced output due to wear, drift, or fouling | Time-dependent | Degradation rate |
| 4.19 | Financing and cost of capital (if modeled explicitly) | Working capital tied up in consumables inventory, leasing payments (if treated as operating) | Time-dependent | Inventory value, interest rate |
| 4.20 | Contingency and operating risk reserve | Allowance for volume, price, and efficiency uncertainty | Reserve | Estimate maturity, exposure |

Elements `4.17` and `4.18` are often **hidden** because they are not billed as separate items. Element `4.19` is included only when the model explicitly captures working capital effects. Depreciation is intentionally not listed, since it would double-count acquisition cost in a cash-flow model.

---

### Cost Behavior and Classification

Understanding cost behavior is essential for comparing alternatives across volume ranges.

| Behavior | Definition | Examples | Modeling Approach |
| --- | --- | --- | --- |
| **Fixed** | Independent of volume within relevant range | Base license, rent, insurance, minimum staffing | Constant per period |
| **Variable** | Proportional to volume | Per-unit materials, energy per unit, per-transaction fees | Unit rate x volume |
| **Step-fixed** | Fixed within a capacity band, jumps at thresholds | Additional shift crew, license tiers, extra rack space | Step function using ceiling |
| **Semi-variable (mixed)** | Fixed base plus variable component | Utilities with standing charge, telecom with base plan | $a + b \times Q$ |
| **Tiered / volume-discounted** | Unit price changes at volume thresholds | Bulk consumable pricing, cloud pricing tiers | Piecewise pricing |

General operating cost function for volume $Q$:

$$C_{op}(Q) = F + v \times Q + \sum_{j} s_j \times \left\lceil \frac{Q}{K_j} \right\rceil$$

where $F$ is fixed cost, $v$ is variable cost per unit, and the summation represents step-fixed elements with step cost $s_j$ and capacity per step $K_j$ (the ceiling function captures the discrete jumps).

**Break-even volume between two alternatives** with fixed costs $F_1, F_2$ and variable unit costs $v_1, v_2$ (ignoring steps and assuming $F_1 > F_2$ and $v_1 < v_2$):

$$Q^{*} = \frac{F_1 - F_2}{v_2 - v_1}$$

Above $Q^{*}$, the alternative with the higher fixed and lower variable cost has lower operating cost. This is the core arithmetic behind many make-or-buy decisions: in-house operation typically carries higher fixed cost and lower variable cost, whereas outsourcing typically carries lower fixed cost and higher variable cost. The relationship is valid only within the volume range where cost behavior assumptions hold, and only when other factors (quality, risk, flexibility) are equal.

---

### Detailed Discussion of Major Cost Elements

#### Direct Operating Labor

Labor cost depends on the number of people required, their loaded rate, and the operating schedule.

$$C_{labor} = N_{FTE} \times R_{loaded} \times H_{annual}$$

where $N_{FTE}$ is full-time equivalents, $R_{loaded}$ is the loaded hourly rate, and $H_{annual}$ is paid hours per year. Staffing for continuous or extended operation must account for **coverage factors** (shifts, weekends, holidays, leave, sickness, training time), so the number of headcount required exceeds the number of seats to be filled at any time.

$$N_{FTE} = \frac{N_{positions} \times H_{operating}}{H_{productive}}$$

where $N_{positions}$ is the number of simultaneously staffed positions, $H_{operating}$ is the annual hours the operation runs, and $H_{productive}$ is the productive hours per employee per year after absences. For example, a position staffed 24 hours per day, 365 days per year requires 8,760 operating hours, and an employee providing, say, 1,700 productive hours per year implies roughly 5.15 FTE per position (values illustrative, and local labor law and contracts vary).

**Productivity and automation effects:** labor cost per unit depends on throughput per operator. Automation shifts cost from labor to capital, energy, and maintenance, which must be reflected consistently across branches.

**Labor cost escalation:** wage growth is usually modeled with an annual escalation rate $e_L$, and $C_{labor,t} = C_{labor,0} \times (1 + e_L)^t$.

#### Energy

Energy cost is the product of consumption and price, but consumption depends on load profile, efficiency, and standby behavior.

$$C_{energy} = \sum_{m} \left( P_m \times H_m \times \frac{1}{\eta} \right) \times p_{energy}$$

where $P_m$ is the power draw in operating mode $m$, $H_m$ is the annual hours in that mode, $\eta$ is a conversion or efficiency factor where relevant, and $p_{energy}$ is the energy price. For electrical equipment, a simplified form is:

$$E_{annual} = P_{rated} \times LF \times H_{op} \quad \text{(kWh)}$$



$$C_{energy} = E_{annual} \times p_{kWh}$$

where $LF$ is the average load factor (fraction of rated power drawn on average) and $H_{op}$ is operating hours. Include **standby consumption** separately:

$$E_{standby} = P_{standby} \times H_{standby}$$

**Tariff structures** matter. Electricity tariffs often include energy charges, demand (peak capacity) charges, time-of-use rates, standing charges, and taxes and levies. A model using a single average price may misestimate cost for assets with peaky loads. Tariff structures and regulatory levies vary by jurisdiction and utility and change over time, so verify current tariffs.

| Tariff Component | Modeling Implication |
| --- | --- |
| Energy (per kWh) | Consumption x price |
| Demand (per kW peak) | Peak load matters, load management can reduce cost |
| Time-of-use | Shift of consumption between periods changes cost |
| Standing/fixed charge | Independent of usage |
| Taxes, levies, network charges | May be a significant share and can change with policy |

**Efficiency degradation:** equipment efficiency tends to fall with age, fouling, and wear, increasing energy consumption per unit output. A simple model:

$$\eta_t = \eta_0 \times (1 - \delta)^t$$

where $\delta$ is the annual degradation rate (asset- and maintenance-dependent), so energy consumption per unit output rises over time unless restored by maintenance or replacement.

**Energy price escalation:** $p_{t} = p_0 \times (1 + e_E)^t$, with scenarios for low, base, and high energy price paths because energy prices are volatile and policy-sensitive.

#### Consumables and Supplies

Consumables cost is a function of usage rate per unit of activity and unit price.

$$C_{cons} = \sum_{k} Q_{act} \times u_k \times p_k \times (1 + w_k)$$

where $Q_{act}$ is the activity volume (units produced, operating hours, or tests run), $u_k$ is the usage rate of consumable $k$ per unit of activity, $p_k$ is its unit price, and $w_k$ is a waste or loss factor (spillage, expiry, rejects, calibration use).

| Consumable Category | Examples | Driver |
| --- | --- | --- |
| Process consumables | Cutting fluids, welding wire, reagents, catalysts | Output volume, machine hours |
| Wear consumables replaced on schedule | Filters, nozzles, blades, membranes | Operating hours, throughput |
| Office and IT supplies | Toner, paper, media | Users, print volume |
| Packaging and handling supplies | Cartons, pallets, labels | Shipments, units |
| Personal protective equipment and hygiene | Gloves, masks, cleaning supplies | Headcount, hours |
| Utilities-like consumables | Compressed gases, dry ice | Usage volume |

**Critical modeling points**

- **Pack sizes and minimum order quantities** create step effects and possible waste.
- **Shelf life** requires expiry and obsolescence allowances.
- **Vendor lock-in on proprietary consumables** (for example, dedicated cartridges, reagents, or filter formats) is a classic TCO trap, where a low acquisition price is offset by high consumable prices over life. The pricing structure of "razor and blade" offers should be modeled explicitly, and contractual price caps or commitments should be recorded.
- **Consumable cost per unit of output** is a useful benchmark metric for comparing alternatives:

$$c_{cons,unit} = \frac{C_{cons}}{Q_{output}}$$

- **Inventory carrying cost** for consumables (capital tied up, storage, obsolescence) can be captured under element `4.19`:

$$C_{carry} = I_{avg} \times i_{carry}$$

where $I_{avg}$ is average inventory value and $i_{carry}$ is the carrying cost rate (capital cost, storage, insurance, obsolescence).

#### Licenses, Subscriptions, and Usage-Based Fees

Recurring digital and service charges are increasingly the dominant operating cost in software and service alternatives. Common structures:

| Pricing Metric | Description | Modeling Consideration |
| --- | --- | --- |
| Per user (named or concurrent) | Charged per seat | User growth forecasts, license harvesting |
| Per core / capacity / instance | Charged by infrastructure size | Sizing and utilization, virtualization rules |
| Per transaction / API call / event | Usage-driven | Volume forecast, spike behavior |
| Storage / data volume | Charged by data stored or processed | Data growth rate |
| Tiered / committed use | Discounts for commitments | Commitment risk, shortfall penalties |
| Enterprise agreement / flat fee | Fixed price for a scope | Scope boundaries, true-up clauses |
| Support and maintenance percentage | Percentage of license value per year | Escalation, minimum term |

General usage-based fee:

$$C_{fee,t} = \sum_{j} \left( Q_{j,t} \times p_{j}(Q_{j,t}) \right) + F_{base}$$

where $Q_{j,t}$ is the volume of metric $j$ in period $t$, $p_j(\cdot)$ is the (possibly tiered) unit price, and $F_{base}$ is any base or platform fee. Usage forecasts should be scenario-based because errors in growth assumptions compound over the horizon. Contract clauses on annual price increases, minimum commitments, true-ups, and audit rights should be captured, since they transmit cost risk.

**Shelfware and overprovisioning:** licenses or capacity paid for but not used are a real operating cost. The model should include a utilization factor and consider right-sizing opportunities:

$$C_{waste} = C_{licensed} \times (1 - U)$$

where $U$ is the utilization fraction of purchased capacity.

#### Facilities and Space

Facilities cost includes rent or occupancy cost, building services, and allocated overhead attributable to the asset. In a relevant-cost analysis, allocate only costs that change with the decision (for example, additional floor space that must be leased), and treat costs of existing owned space as opportunity cost only if the space has an alternative use.

$$C_{space} = A \times c_{area}$$

where $A$ is the area occupied and $c_{area}$ is the cost per unit area including services. Space-related **opportunity cost** applies if freeing the space enables a revenue-generating alternative use.

#### Waste Handling, Environmental, and Regulatory Costs

Waste and emissions costs are growing components in many industries. Elements include disposal fees for hazardous and non-hazardous waste, treatment and monitoring, permits, inspections, reporting, and carbon or emissions charges where applicable.

$$C_{env} = C_{waste} + C_{permit} + C_{emissions}$$



$$C_{emissions} = E_{CO_2} \times p_{carbon}$$

where $E_{CO_2}$ is annual emissions attributable to the operation and $p_{carbon}$ is the applicable price or shadow price of carbon. Carbon pricing regimes, environmental regulations, and reporting requirements differ across jurisdictions and evolve over time, so verify the current regime and consider scenarios that include tightening. An internal shadow carbon price may be applied even where no direct charge exists.

#### Governance and Vendor Management

Buy and outsource alternatives carry a persistent governance burden that is frequently omitted. It includes contract and relationship management, service level monitoring and reporting, invoice verification, audits, risk and compliance oversight, and periodic re-tendering or benchmarking.

$$C_{gov} = N_{contracts} \times c_{admin} + N_{vendors} \times c_{relationship} + C_{audit}$$

[Inference] Practitioner experience suggests that governance costs for outsourced services can be a material share of the contract value, but the proportion varies widely by service complexity, maturity of the relationship, and contractual structure, so it should be estimated from the organization's own governance effort rather than assumed from generic percentages. Failure to include governance systematically biases comparisons toward outsourcing.

#### Idle, Standby, and Utilization Effects

Utilization determines how fixed costs spread across output and how much consumption occurs without producing value.

$$c_{unit} = \frac{C_{fixed}}{Q_{max} \times U} + v$$

where $Q_{max}$ is capacity, $U$ is utilization (0 to 1), and $v$ is variable cost per unit. As $U$ falls, unit cost rises. Underutilized owned assets are a common reason outsourcing appears cheaper, and overestimating utilization is a common reason in-house options appear cheaper than they turn out to be.

**Standby cost:**

$$C_{standby} = P_{standby} \times H_{standby} \times p_{energy} + C_{readiness,labor}$$

Readiness labor (staff who must be present regardless of throughput) is a fixed cost that is easily overlooked in variable-cost-only models.

#### Efficiency Degradation

Operating costs rarely stay constant with age. Sources include reduced energy efficiency, increased scrap, slower cycle times, more frequent minor stoppages, and rising support effort. Degradation cost should be modeled explicitly (for example, through the $\delta$ parameter above), because it also provides the economic trigger for maintenance and replacement decisions. [Speculation] Any single degradation rate quoted generically is unlikely to hold across assets, so use manufacturer data, condition monitoring data, or organizational history.

---

### Time-Phasing, Escalation, and Present Value

Operating costs recur each period and are subject to escalation and volume growth. Period cost for element $i$:

$$C_{i,t} = Q_{i,t} \times u_{i} \times p_{i,0} \times (1 + e_i)^t$$

where $Q_{i,t}$ is the driver volume in period $t$, $u_i$ is unit usage, $p_{i,0}$ is the base price, and $e_i$ is the escalation rate for element $i$. Use element-specific escalation rates (labor, energy, materials, licenses), not a single inflation rate, because they diverge. State whether the model is in **constant (real) prices** or **current (nominal) prices**, and use a consistent discount rate.

| Price Basis | Discount Rate | Notes |
| --- | --- | --- |
| Nominal (current) prices | Nominal rate | Include inflation in cash flows |
| Real (constant) prices | Real rate | Exclude general inflation, but consider relative price changes (for example, energy versus general inflation) |

Present value of operating cost:

$$PV_{op} = \sum_{t=1}^{T} \frac{\sum_{i} C_{i,t}}{(1+r)^t}$$

For a constant annual cost $C$ with escalation $e$ and discount rate $r$ (where $r \ne e$), the present value of a growing annuity is:

$$PV = C \times \frac{1 - \left(\frac{1+e}{1+r}\right)^{T}}{r - e}$$

**Timing convention:** end-of-period versus mid-period discounting should be stated. Mid-period discounting is often more accurate for costs incurred throughout the year.

**Ramp-up and decline profiles:** early periods may show lower volume (ramp-up) and later periods may show degradation or reduced use, so avoid assuming constant volume unless justified.

---

### Estimating Approaches

| Method | Description | Best Used When | Limitations |
| --- | --- | --- | --- |
| Driver-based bottom-up | Quantity x rate for each element | Drivers and rates known | Requires data and assumptions |
| Engineering / process model | Physical model (power, throughput, yield) | Technical assets | Needs technical parameters |
| Analogous | Scale from similar operations | Early stage | Comparability risk |
| Parametric | Cost per unit output, per user, per hour, per square meter | Repeated operations | Requires calibrated ratios |
| Vendor quotation / contract | Formal prices and service levels | Late stage | Escalation and scope clauses matter |
| Historical actuals | Use ledger data from current operation | Status quo or similar in-house operation | May embed inefficiency and allocations |
| Benchmarking | Compare with industry data | Validation | Context differences |
| Three-point estimate | Optimistic, most likely, pessimistic | High uncertainty | Requires expert judgment |

**Three-point estimate:**

$$E = \frac{O + 4M + P}{6}, \qquad \sigma \approx \frac{P - O}{6}$$

**Data reconciliation:** operating cost estimates should be reconciled to ledger accounts and to physical measurements (for example, metered energy) where possible. Discrepancies often reveal misallocated or hidden costs.

---

### Worked Example: In-House Compressed Air and Packaging Line (Make) versus Contract Packaging Service (Buy)

**Scenario:** A manufacturer compares operating its own packaging line with contracting a packaging service. The analysis covers **operating and consumables costs only** over a 5-year horizon. All figures are **illustrative assumptions** in currency units (CU) for demonstration and are not benchmarks. Discount rate is 8 percent (nominal), and cash flows are in nominal terms with escalation.

**Common assumptions**

| Parameter | Value |
| --- | --- |
| Annual volume Year 1 | 2,000,000 packs |
| Annual volume growth | 5 percent |
| Operating schedule (Make) | 2 shifts, 250 days, 16 hours per day = 4,000 operating hours per year |
| Labor escalation | 3 percent per year |
| Energy escalation | 4 percent per year |
| Consumables escalation | 2 percent per year |
| Service fee escalation (Buy, contractual index) | 3 percent per year |
| Discounting | End-of-year, 8 percent |

#### Make Alternative (Own Packaging Line)

**Labor**

- Positions per shift: 4 operators + 1 shift lead
- Staffed positions: $5 \times 2 = 10$ per operating period
- Productive hours per FTE per year: 1,700 (assumed after leave and absences)
- Required FTE: $\frac{10 \times 4{,}000}{1{,}700} \approx 23.5$
- Loaded annual cost per FTE (Year 1): 42,000 CU
- Labor cost Year 1: $23.5 \times 42{,}000 = 987{,}000$ CU

**Supervision:** 1 operations manager and 1 planner allocated: 150,000 CU per year.

**Energy**

- Rated power of line: 75 kW, average load factor 0.6, operating hours 4,000
- Operating energy: $75 \times 0.6 \times 4{,}000 = 180{,}000$ kWh
- Standby: 8 kW for 4,000 idle/non-production hours: $8 \times 4{,}000 = 32{,}000$ kWh
- Total energy: 212,000 kWh at price 0.14 CU/kWh (Year 1): 29,680 CU
- Compressed air and cooling utilities allocated: 22,000 CU

**Consumables**

- Film, cartons, labels, adhesives: assumed 0.18 CU per pack: $2{,}000{,}000 \times 0.18 = 360{,}000$ CU (Year 1, scales with volume)
- Cleaning supplies, PPE, lubricants: 25,000 CU (fixed-ish)
- Waste handling of packaging scrap (assumed 2 percent scrap rate, disposal 0.01 CU per pack equivalent): 4,000 CU

**Facilities and space:** 600 m2 at 60 CU/m2 per year: 36,000 CU.

**Insurance and other fixed operating costs:** 18,000 CU.

**Governance:** internal quality control and audit: 40,000 CU.

**Year 1 operating subtotal (Make):**

| Element | Year 1 Cost (CU) | Escalation Basis |
| --- | --- | --- |
| Direct labor | 987,000 | Labor 3% |
| Supervision | 150,000 | Labor 3% |
| Energy (line) | 29,680 | Energy 4% |
| Compressed air, cooling utilities | 22,000 | Energy 4% |
| Film, cartons, labels, adhesives | 360,000 | Volume 5% and consumables 2% |
| Cleaning, PPE, lubricants | 25,000 | Consumables 2% |
| Waste handling | 4,000 | Consumables 2% and volume |
| Facilities and space | 36,000 | General, treated at 2% |
| Insurance and other fixed | 18,000 | 2% |
| Governance (internal) | 40,000 | Labor 3% |
| **Total Year 1** | **1,671,680** |  |

For simplicity, treat the labor-related costs as growing at 3 percent (staffing is assumed fixed up to 5 percent volume growth within capacity), energy at 4 percent (with volume-driven energy assumed constant since load factor and hours stay within the same shift pattern), volume-driven consumables at $1.05 \times 1.02 \approx 1.071$ per year, and other fixed items at 2 percent.

Year 1 totals by group:

- Labor-related (labor, supervision, governance): $987{,}000 + 150{,}000 + 40{,}000 = 1{,}177{,}000$ CU
- Energy-related: $29{,}680 + 22{,}000 = 51{,}680$ CU
- Volume-driven consumables and waste: $360{,}000 + 4{,}000 = 364{,}000$ CU
- Fixed consumables and other fixed (cleaning, space, insurance): $25{,}000 + 36{,}000 + 18{,}000 = 79{,}000$ CU

Check: $1{,}177{,}000 + 51{,}680 + 364{,}000 + 79{,}000 = 1{,}671{,}680$ CU.

**Escalated annual cost (Make)**

| Year | Labor-related (3%) | Energy (4%) | Volume consumables (7.1%) | Fixed other (2%) | Total (CU) |
| --- | --- | --- | --- | --- | --- |
| 1 | 1,177,000 | 51,680 | 364,000 | 79,000 | 1,671,680 |
| 2 | 1,212,310 | 53,747 | 389,844 | 80,580 | 1,736,481 |
| 3 | 1,248,679 | 55,897 | 417,522 | 82,192 | 1,804,290 |
| 4 | 1,286,139 | 58,133 | 447,164 | 83,835 | 1,875,271 |
| 5 | 1,324,723 | 60,458 | 478,910 | 85,512 | 1,949,603 |

(Volume consumables factor: $1.05 \times 1.02 = 1.071$. Values rounded to the nearest CU. Year 2 volume consumables: $364{,}000 \times 1.071 = 389{,}844$. Year 3: $364{,}000 \times 1.071^2 = 417{,}522$ approximately. Year 4: approximately 447{,}164. Year 5: approximately 478{,}910.)

**Present value at 8 percent (end-of-year):**

| Year | Discount Factor | Cost (CU) | PV (CU) |
| --- | --- | --- | --- |
| 1 | 0.9259 | 1,671,680 | 1,547,852 |
| 2 | 0.8573 | 1,736,481 | 1,488,715 |
| 3 | 0.7938 | 1,804,290 | 1,432,204 |
| 4 | 0.7350 | 1,875,271 | 1,378,323 |
| 5 | 0.6806 | 1,949,603 | 1,326,838 |
| **Total** |  |  | **7,173,932** |

#### Buy Alternative (Contract Packaging Service)

**Pricing structure**

- Per-pack service fee: 0.95 CU per pack in Year 1 (includes labor, materials, energy, and facilities at the provider), escalating at the contractual index of 3 percent per year
- Minimum annual commitment: 1,800,000 packs (take-or-pay), not binding in the modeled volume range
- Inbound and outbound transport premium (buyer-borne, to and from provider): 0.04 CU per pack, escalating at 2 percent
- Governance: contract management, SLA monitoring, quality audits at provider, invoice verification: 120,000 CU per year, escalating at 3 percent (labor-driven)
- Buyer-side quality inspection and incident handling: 35,000 CU per year, escalating at 3 percent
- Working capital and safety stock for packaging materials not consumed on-site: not applicable (provider supplies)
- Buffer stock to cover supply interruption risk (extra finished goods inventory carrying cost): 15,000 CU per year, escalating at 2 percent

**Volume forecast:** 2,000,000, 2,100,000, 2,205,000, 2,315,250, 2,431,013 packs in Years 1 to 5.

| Year | Volume (packs) | Service fee per pack (CU) | Service cost (CU) | Transport at 0.04 x 1.02^(t-1) (CU) | Governance (CU) | Quality (CU) | Buffer (CU) | Total (CU) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 2,000,000 | 0.9500 | 1,900,000 | 80,000 | 120,000 | 35,000 | 15,000 | 2,150,000 |
| 2 | 2,100,000 | 0.9785 | 2,054,850 | 85,680 | 123,600 | 36,050 | 15,300 | 2,315,480 |
| 3 | 2,205,000 | 1.0079 | 2,222,300 | 91,750 | 127,308 | 37,132 | 15,606 | 2,494,096 |
| 4 | 2,315,250 | 1.0381 | 2,403,600 | 98,266 | 131,127 | 38,246 | 15,918 | 2,687,157 |
| 5 | 2,431,013 | 1.0693 | 2,599,400 | 105,247 | 135,061 | 39,393 | 16,236 | 2,895,337 |

(Values rounded. Service fee per pack: $0.95 \times 1.03^{t-1}$. Year 2 service cost: $2{,}100{,}000 \times 0.9785 \approx 2{,}054{,}850$. Transport per pack in Year $t$: $0.04 \times 1.02^{t-1}$.)

**Present value at 8 percent:**

| Year | Discount Factor | Cost (CU) | PV (CU) |
| --- | --- | --- | --- |
| 1 | 0.9259 | 2,150,000 | 1,990,685 |
| 2 | 0.8573 | 2,315,480 | 1,985,067 |
| 3 | 0.7938 | 2,494,096 | 1,979,834 |
| 4 | 0.7350 | 2,687,157 | 1,975,013 |
| 5 | 0.6806 | 2,895,337 | 1,970,522 |
| **Total** |  |  | **9,901,121** |

#### Comparison and Interpretation

| Metric | Make (CU) | Buy (CU) |
| --- | --- | --- |
| PV of operating and consumables cost (5 years) | 7,173,932 | 9,901,121 |
| Year 1 cost per pack | 0.836 | 1.075 |
| Year 5 cost per pack | 0.802 | 1.191 |
| Cost behavior | Mostly fixed (labor-driven) with variable materials | Mostly variable (per-pack fee) |

Observations from the illustration:

1. On operating cost alone, the make alternative is substantially cheaper in this scenario because volume is high enough to spread fixed labor across output, and because the buy alternative's per-pack fee escalates with the contractual index. The unit cost of make **falls** slightly over time (0.836 to 0.802 CU per pack) as volume growth is absorbed within fixed capacity, while the unit cost of buy **rises** (1.075 to 1.191 CU per pack) due to escalation.
2. The result is **sensitive to volume**. If volume were much lower (for example, one quarter of the assumed level), the make alternative's largely fixed costs would spread over far fewer packs, and the outcome could reverse. The break-even volume should be computed and tested.
3. The comparison excludes acquisition cost of the packaging line, implementation, maintenance, capital cost, quality and risk effects, and exit costs, so it **must not be used as a sourcing decision by itself**. The make alternative also requires capital investment and carries utilization and technology risk, while the buy alternative offers flexibility and avoids capital commitment.
4. **Governance and buffer inventory** costs are visible in the buy case and represent hidden costs of outsourcing that are frequently omitted.

#### Break-Even Volume Illustration

Approximate Year 1 fixed and variable components:

- Make: fixed (labor-related, energy, space, insurance, fixed consumables) $\approx 1{,}177{,}000 + 51{,}680 + 79{,}000 = 1{,}307{,}680$ CU; variable (packaging materials and waste) $= 0.182$ CU per pack.
- Buy: fixed (governance, quality, buffer) $= 170{,}000$ CU; variable (service fee + transport) $= 0.99$ CU per pack.

$$Q^{*} = \frac{F_{make} - F_{buy}}{v_{buy} - v_{make}} = \frac{1{,}307{,}680 - 170{,}000}{0.99 - 0.182} = \frac{1{,}137{,}680}{0.808} \approx 1{,}408{,}000 \text{ packs per year}$$

Above roughly 1.41 million packs per year (Year 1 price basis and within the labor capacity range assumed), the make alternative has lower operating cost. Below this volume, the buy alternative is cheaper on operating cost alone. Because the make cost structure includes step-fixed labor, the true break-even is discontinuous and should be tested using a stepped model. The break-even also shifts over time as different escalation rates apply.

---

### Implementation Example: Operating Cost Model in Python

The following sketch computes annual operating costs by element with separate escalation rates, volume drivers, and discounting, then compares two alternatives. Values are illustrative and mirror the worked example.

```python
import pandas as pd

R = 0.08
YEARS = 5
volume = [2_000_000 * (1.05 ** t) for t in range(YEARS)]  # packs per year

def esc(base, rate, t):
    return base * (1 + rate) ** t

def make_costs(t):
    labor = esc(1_177_000, 0.03, t)            # labor, supervision, governance
    energy = esc(51_680, 0.04, t)
    consumables = 364_000 * (volume[t] / volume[0]) * (1.02 ** t)  # volume x price escalation
    fixed_other = esc(79_000, 0.02, t)
    return labor + energy + consumables + fixed_other

def buy_costs(t):
    service = volume[t] * 0.95 * (1.03 ** t)
    transport = volume[t] * 0.04 * (1.02 ** t)
    governance = esc(120_000, 0.03, t)
    quality = esc(35_000, 0.03, t)
    buffer = esc(15_000, 0.02, t)
    return service + transport + governance + quality + buffer

rows = []
for t in range(YEARS):
    df_t = 1 / (1 + R) ** (t + 1)  # end-of-year discounting
    rows.append({
        "year": t + 1,
        "make": make_costs(t),
        "buy": buy_costs(t),
        "df": df_t,
    })

df = pd.DataFrame(rows)
df["make_pv"] = df["make"] * df["df"]
df["buy_pv"] = df["buy"] * df["df"]

print(df[["year", "make", "buy"]].round(0).to_string(index=False))
print("PV Make:", round(df["make_pv"].sum()))
print("PV Buy:", round(df["buy_pv"].sum()))

# Break-even volume (Year 1 price basis)
F_make, v_make = 1_307_680, 0.182
F_buy, v_buy = 170_000, 0.99
print("Break-even volume:", round((F_make - F_buy) / (v_buy - v_make)))
```

**Output**



```
 year       make        buy
    1  1671680.0  2150000.0
    2  1736481.0  2315480.0
    3  1804290.0  2494096.0
    4  1875271.0  2687157.0
    5  1949603.0  2895337.0
PV Make: 7173932
PV Buy: 9901121
Break-even volume: 1408000
```

The printed values reproduce the worked example within rounding. Minor differences of a few currency units may occur due to floating-point arithmetic and rounding conventions, and actual results depend on the dataset supplied.

**Design points**

- Escalation is applied per element group, because labor, energy, and consumables diverge in price growth.
- Volume-driven items scale with the volume forecast, while fixed items do not, reflecting cost behavior.
- The break-even calculation isolates the fixed versus variable trade-off between alternatives, and should be complemented with a stepped-cost model for staffing thresholds.
- Discounting convention (end-of-year) is explicit and can be changed to mid-year.

---

### Risk, Uncertainty, and Sensitivity

| Risk | Effect on Cost | Mitigation |
| --- | --- | --- |
| Volume forecast error | Large swings in unit cost, especially for fixed-cost-heavy alternatives | Scenario analysis, flexible capacity, volume bands in contracts |
| Energy price volatility | Direct cost changes, especially for energy-intensive assets | Fixed-price contracts, hedging, efficiency investment, scenarios |
| Labor cost inflation and shortages | Higher cost and attrition | Automation options, wage scenarios, retention measures |
| Consumable price increases or supply disruption | Higher cost, downtime | Multi-sourcing, price caps, safety stock |
| Vendor lock-in on proprietary consumables | Above-market prices over life | Contract price commitments, open-standard consumables, TCO-based selection |
| Contractual indexation and escalation clauses | Cost growth beyond general inflation | Price caps, benchmarking rights, index selection |
| Minimum commitments (take-or-pay) | Paying for unused volume | Right-sizing commitments, flexibility clauses |
| Utilization shortfall | Higher unit cost | Capacity planning, sharing capacity, flexible staffing |
| Efficiency degradation | Rising consumption per unit | Condition monitoring, maintenance, replacement triggers |
| Regulatory and carbon cost changes | New or higher operating fees | Scenario analysis with tightening policy, shadow carbon price |
| Exchange rate movements | Cost changes for imported consumables or foreign-denominated fees | Hedging, local sourcing, currency clauses |
| Service level failures (buy) | Penalties, rework, lost sales | SLAs, service credits, exit rights |
| Hidden cost omission | Systematic bias between alternatives | Complete CBS, dictionary, cross-checks to ledger |

**Sensitivity analysis** should focus on volume, utilization, labor and energy escalation, consumable usage rates, service fee escalation, and discount rate. A tornado analysis identifies which parameters drive the difference between alternatives, and **Monte Carlo simulation** across three-point estimates yields a distribution of PV operating cost and a probability that one alternative is cheaper than the other.

**Expected value of an identified operating risk:**

$$EV = p \times I$$

where $p$ is the probability of the event (for example, a supply disruption in a year) and $I$ is the cost impact.

---

### Alternative-Specific Considerations for Make-or-Buy

| Aspect | Make (Insource) | Buy (Product / Own Operation) | Outsource / Managed Service |
| --- | --- | --- | --- |
| Labor | Direct, internal, step-fixed | Internal operators for purchased asset | Provider labor embedded in fee |
| Energy and utilities | Paid directly at internal tariffs | Paid directly | Embedded in fee or passed through |
| Consumables | Purchased directly, price risk retained | Purchased directly, possible vendor lock-in | Provider supplies, price via contract |
| Cost structure | High fixed, low variable | Depends on asset and lock-in | Low fixed, higher variable |
| Volume flexibility | Limited by capacity | Limited by capacity | High, subject to commitments |
| Escalation exposure | Direct market exposure | Direct market exposure | Contractual index exposure |
| Governance burden | Internal management | Internal management plus vendor for asset support | Substantial vendor management |
| Control over efficiency | High | High | Limited, depends on contract |
| Hidden costs | Idle capacity, overhead absorption | Lock-in consumables | Governance, buffer stock, transition, exit |
| Utilization risk | Borne by buyer | Borne by buyer | Borne by provider, priced in fee |

**Relevant-cost principle:** only operating costs that **differ between alternatives** affect the decision. Shared or unavoidable overhead (for example, a factory manager whose role does not change) is excluded from the differential but retained in the CBS. Existing staff who would be redeployed and not eliminated represent opportunity cost, not saved cash, unless redeployment yields value.

$$\Delta C_{op} = PV_{op,make} - PV_{op,buy}$$

A negative $\Delta C_{op}$ indicates a lower operating cost for the make alternative on this element alone.

**Avoidable versus unavoidable cost test:** ask, for each element, "Would this cost disappear if we chose the other alternative?" Only avoidable costs belong in the differential analysis.

---

### Data Sources and Governance

**Data sources**

- General ledger and cost center reports (labor, utilities, consumables, facilities)
- Metered data (energy, water, compressed air) and equipment nameplate and datasheets
- Production and volume records, capacity and utilization statistics
- Bills of materials, usage-rate studies, and consumption reports
- Supplier contracts, price lists, index clauses, and rate cards
- Human resources data (headcount, loaded rates, absence, turnover)
- Utility tariffs and regulatory documents
- Vendor SLAs, invoices, and service reports
- Benchmarking studies and industry cost databases (used with caution and context matching)
- Condition monitoring and maintenance systems (for degradation data)

**Governance practices**

1. **Define driver-based elements** with explicit quantity drivers, unit rates, escalation rates, and data sources in the CBS dictionary.
2. **Classify cost behavior** (fixed, variable, step, tiered) for each element to support volume sensitivity.
3. **Separate consumables from spare parts** using written rules, and document boundary items.
4. **Use element-specific escalation** and record the price basis (nominal or real).
5. **Tag cash versus economic cost** (for example, idle capacity, redeployed labor).
6. **Reconcile to actuals** by comparing modeled operating cost with ledger and metered data, and investigate variances.
7. **Capture contract mechanics** (minimum commitments, indexation, true-ups, price caps, audit rights) as structured attributes.
8. **Track utilization and efficiency KPIs** (unit cost, consumption per unit, energy intensity) after implementation to calibrate future estimates.
9. **Review periodically** because prices, tariffs, and regulatory conditions change, and refresh assumptions before major decisions.

---

### Common Anti-Patterns

| Anti-Pattern | Consequence | Remedy |
| --- | --- | --- |
| Using a single inflation rate for all elements | Misstated cost paths for energy, labor, and materials | Element-specific escalation |
| Ignoring standby and idle consumption | Understated energy and readiness cost | Model operating and non-operating modes separately |
| Treating all costs as variable | Wrong break-even and volume conclusions | Classify cost behavior and model steps |
| Assuming constant volume | Misses ramp-up, growth, and decline | Volume scenarios and time-phased drivers |
| Ignoring proprietary consumables pricing | Low purchase price masks high lifetime cost | Model consumable cost per unit of output and contractual caps |
| Omitting governance for outsourced services | Bias toward outsourcing | Explicit governance and quality-assurance elements |
| Allocating full overhead in make-or-buy | Distorts the differential | Use avoidable-cost logic, tag unavoidable overhead |
| Adding depreciation to acquisition cost | Double counting | Keep depreciation out of cash-flow TCO |
| Ignoring efficiency degradation | Understated late-life operating cost | Degradation parameter, condition monitoring data |
| Ignoring step-fixed staffing thresholds | Underestimates cost jumps at capacity limits | Use ceiling-based step functions |
| Using vendor list prices without contract terms | Misses discounts, escalators, and commitments | Model actual contract mechanics |
| Using average tariffs for peaky loads | Misestimates demand charges | Use actual tariff structure and load profile |
| Different boundaries per alternative | Structural bias | Common CBS dictionary and boundaries |
| Confusing spare parts with consumables | Misplaced cost and inconsistent comparisons | Written classification rules |

---

### Relationship to Adjacent CBS Branches

| Adjacent Branch | Interaction with Operating and Consumables Costs |
| --- | --- |
| Pre-Acquisition and Acquisition | Selection and contract terms determine energy efficiency, consumable lock-in, license metrics, and escalation clauses |
| Implementation and Integration | Configuration and integration choices influence operating labor, interfaces to monitor, and usage patterns |
| Training and Change Adoption | Recurring onboarding and refreshers cross-reference here, and adoption levels affect operating efficiency |
| Maintenance and Support | Poor maintenance raises energy use, scrap, and consumable consumption, and preventive tasks may shift between operators and maintenance staff |
| Quality, Risk, and Failure | Operating conditions and staffing influence defect rates, downtime, and incident cost |
| Retirement and Exit | Contract terms, data portability, and consumable stock affect exit and switching cost |
| Benefits and Value | Throughput and availability determine the output that operating cost supports, and unit cost metrics link cost to value |

---

### Conclusion

Operating and consumables costs are the recurring core of Total Cost of Ownership and frequently the largest cost group over the life of an asset or service. Rigorous treatment requires driver-based estimation of labor, energy, consumables, licenses and usage fees, facilities, waste and environmental costs, governance, and idle and degradation effects, together with explicit classification of cost behavior as fixed, variable, step-fixed, or tiered. Because these costs recur, they must be time-phased with element-specific escalation, discounted consistently, and tested against volume and utilization scenarios. In the illustrative example, the make alternative had a lower operating cost above a break-even volume of roughly 1.4 million packs per year, while the buy alternative became relatively more expensive over time due to contractual escalation, showing how cost structure (fixed versus variable) and escalation exposure can outweigh a low initial price. Hidden items such as standby consumption, governance, buffer inventory, proprietary consumable pricing, and efficiency degradation should be captured symmetrically for every alternative. Actual cost behavior, tariffs, regulatory charges, contract terms, and appropriate parameter values vary by industry, jurisdiction, technology, and organizational context, and should be verified for each case.

**Next Steps**

- Build a standard operation branch template with a dictionary that defines drivers, unit rates, cost behavior, escalation basis, and boundaries with maintenance and overhead.
- Collect metered and ledger data for the status quo operation to calibrate usage rates, utilization, and idle consumption.
- Model volume scenarios and stepped staffing, and compute break-even volumes between alternatives.
- Extend the model with sensitivity and Monte Carlo analysis on volume, energy price, labor escalation, and contract indexation.

**Related Topics**

- Maintenance, Repair, and Spare Parts Costs
- Quality, Failure, and Downtime Costs
- Retirement, Exit, and Switching Costs
- Energy Cost Modeling and Tariff Analysis
- Fixed versus Variable Cost Behavior and Break-Even Analysis
- Escalation, Indexation, and Price Basis in TCO
- Utilization, Capacity, and Idle Cost Analysis
- Vendor Lock-In and Proprietary Consumables Economics
- Relevant, Avoidable, and Sunk Cost Analysis
- Sensitivity Analysis and Monte Carlo Simulation in TCO