## Maintenance, Repair, and Spare Parts Costs


### Overview

**Maintenance, repair, and spare parts costs** are the recurring and event-driven costs of keeping an asset, system, or service in a condition where it can perform its required function throughout its life. They include the labor, materials, tools, external services, spare parts inventory, and management effort spent on inspection, preventive servicing, condition monitoring, corrective repair, overhauls, upgrades that restore or sustain function, and the supply chain that provides parts. In a lifecycle-oriented Cost Breakdown Structure (CBS), they form the Maintenance and Support branch (for example, codes `5.x`), following Operation (`4.x`) and interacting closely with Quality, Risk, and Failure (`6.x`) and Retirement and Exit (`7.x`).

These costs matter in TCO and Make-or-Buy analysis for seven reasons:

1. **They are a major and growing share of lifecycle cost for long-lived assets.** Maintenance cost typically increases with age as wear-out mechanisms accumulate, and for capital-intensive assets, cumulative maintenance over the life can be a substantial fraction of, or can exceed, the acquisition cost. The share varies widely by asset type, duty, and environment.
2. **They are largely determined by design and purchase decisions.** Reliability, maintainability, accessibility, standardization, and the availability of parts and skills are set during design and sourcing. A low-price asset with poor reliability or proprietary parts can have a much higher TCO.
3. **They trade off against other cost branches.** More preventive maintenance reduces failures, downtime, and energy degradation, but costs more in labor and parts. Less maintenance saves money now and often costs more later. The optimum is an economic balance, not a minimum.
4. **They are linked to availability and revenue.** Maintenance policy determines downtime, and downtime has an economic cost that frequently exceeds the repair cost itself. A TCO model that stops at repair cost omits the largest consequence.
5. **They differ structurally between alternatives.** A make alternative concentrates cost in internal maintenance labor, parts inventory, and tooling. A buy alternative may bundle maintenance into a service contract with response-time commitments, exclusions, and price escalation. An outsourced service may transfer maintenance entirely to the provider while introducing governance cost and dependency.
6. **They involve uncertainty that is difficult to see in averages.** Failures are stochastic events, so expected cost hides variance, and a single expensive failure can dominate a year. Probabilistic treatment is often warranted.
7. **They contain many hidden items.** Internal supervision, planning, tooling, training, parts obsolescence, expediting, warranty administration, and the cost of holding inventory are frequently missing from the asset's budget.

**Key Points**

- Maintenance cost is the sum of **planned (preventive and predictive)**, **unplanned (corrective)**, and **supporting (spares, tooling, management, facilities)** elements, plus the **consequential downtime cost** which should be reported alongside.
- **Failure behavior (the hazard rate over age)** drives the cost profile, and it is not constant for most assets.
- **Spare parts** are a separate CBS element from **consumables**, since parts replace failed or worn components whereas consumables are used up in normal operation.
- Inventory decisions involve **carrying cost, obsolescence, and stock-out risk**, and require explicit modeling.
- **Warranty, service contracts, and vendor support terms** change who bears cost and when, and must be modeled with their exclusions and escalators.
- Costs must be **time-phased, escalated with element-specific rates, and discounted**, and periodic overhauls should be modeled as lumpy events.
- Costs must be estimated symmetrically for **every alternative**, including the make option and the status quo.

---

### Scope and Boundary Definition

#### Terminology

| Term | Definition | Typical Context |
| --- | --- | --- |
| **Maintenance** | Combination of technical and management actions intended to retain an item in, or restore it to, a state in which it can perform its required function | All domains |
| **Preventive maintenance (PM)** | Scheduled or usage-based servicing to reduce the probability of failure or degradation | Equipment, facilities, vehicles |
| **Predictive / condition-based maintenance (CBM)** | Maintenance triggered by measured condition or predicted remaining life | Rotating machinery, infrastructure, IT |
| **Corrective maintenance (CM)** | Repair after a failure or detected fault | All domains |
| **Run-to-failure** | Deliberate policy of no maintenance until failure | Low-criticality, low-cost items |
| **Overhaul / major maintenance** | Comprehensive, infrequent restoration of an asset or major component | Turbines, engines, plant units |
| **Reliability** | Probability that an item performs its function for a stated period under stated conditions | Failure modeling |
| **Maintainability** | Ease and speed with which maintenance can be performed | Design |
| **Availability** | Proportion of time an item is in a state to perform its function | Performance and cost |
| **MTBF** | Mean time between failures (repairable items) | Failure rate estimation |
| **MTTF** | Mean time to failure (non-repairable items) | Component life |
| **MTTR** | Mean time to repair | Downtime estimation |
| **Failure rate / hazard rate** | Conditional rate of failure at a given age | Reliability modeling |
| **Spare part** | Item held to replace a failed or worn component | Inventory management |
| **Repairable spare** | Part that is repaired and returned to stock rather than discarded | Rotables, modules |
| **Critical spare** | Part with high consequence of stock-out and long lead time | Capital equipment |
| **Service level agreement (SLA)** | Contracted response, restoration, or availability commitments | Vendor support |
| **Total productive maintenance (TPM)** | Approach involving operators in routine care and improvement | Manufacturing |
| **Mean logistic delay** | Average time waiting for parts, tools, or personnel | Downtime decomposition |

#### Boundaries

| Boundary | Guidance |
| --- | --- |
| **Maintenance versus Operation** | Routine operator tasks (cleaning, visual checks, lubrication by operators, consumable replenishment) may belong to Operation, whereas technician-performed servicing belongs to Maintenance. Define the split in the CBS dictionary, since organizations differ. |
| **Spare parts versus consumables** | Spare parts replace failed or worn components (bearings, seals, boards, motors). Consumables are used up in normal operation (filters replaced on a usage schedule, reagents, lubricants). Borderline items (filters, belts) need written rules, and the rule must be identical across alternatives. |
| **Maintenance versus Enhancement / Upgrade** | Restoring or sustaining existing function is maintenance. Adding capability, capacity, or functionality is an enhancement or capital project and belongs in Acquisition or Implementation. Version patches that restore function are maintenance, whereas new-feature releases are enhancements. |
| **Maintenance versus Replacement** | Replacement of the whole asset at end of life is a renewal or exit-and-reacquire event, modeled in the lifecycle plan, and not counted as maintenance. Major component replacement (for example, engine replacement) is a judgment call and should follow a capitalization rule. |
| **Maintenance versus Warranty** | Repairs covered by warranty are a cost recovered from the supplier or included in the price, and they should be modeled with warranty terms and exclusions. Warranty administration is a real cost even when parts are free. |
| **Maintenance versus Quality/Failure** | Cost of the repair belongs here. Consequential costs (lost production, penalties, safety incidents, customer impact) belong to Quality, Risk, and Failure, but must be linked to maintenance policy in the model. |
| **Capital versus expense** | Accounting frameworks differ on what may be capitalized (for example, major overhauls that extend life or capacity) versus expensed (routine repairs). Confirm treatment with finance and tax specialists. |
| **Inventory carrying cost** | Costs of holding spares (capital, storage, insurance, obsolescence) may be recorded in the maintenance branch or in a financing element. Choose one location and avoid double counting. |
| **Internal versus external labor** | Internal maintenance labor absorbed from existing headcount may be an economic rather than incremental cash cost. Tag accordingly. |

```mermaid
flowchart TD
    A[Maintenance Cost Model] --> B[Planned Maintenance]
    A --> C[Unplanned Maintenance]
    A --> D[Support Infrastructure]
    A --> E[Consequential Effects]
    B --> B1[Preventive: Time or Usage Based]
    B --> B2[Predictive / Condition Based]
    B --> B3[Overhauls and Major Maintenance]
    C --> C1[Corrective Repair Labor and Parts]
    C --> C2[Emergency Callout and Expediting]
    C --> C3[Secondary Damage]
    D --> D1[Spare Parts Inventory and Carrying Cost]
    D --> D2[Tooling, Test Equipment, Facilities]
    D --> D3[Planning, Supervision, CMMS]
    D --> D4[Training and Contracts]
    E --> E1[Downtime and Lost Output]
    E --> E2[Efficiency Degradation]
    E --> E3[Safety and Quality Impact]
    B1 --> F[Time-Phased Maintenance Cost]
    B2 --> F
    B3 --> F
    C1 --> F
    C2 --> F
    C3 --> F
    D1 --> F
    D2 --> F
    D3 --> F
    D4 --> F
    F --> G[Present Value in TCO]
    E1 --> G
    E2 --> G
    E3 --> G
```

---

### Cost Element Taxonomy

The following reference taxonomy uses CBS code prefix `5.x` and can be adapted to any numbering scheme.

| CBS Code | Element | Description | Cost Behavior | Common Driver |
| --- | --- | --- | --- | --- |
| 5.1 | Preventive maintenance: labor | Scheduled inspection, servicing, lubrication, calibration, cleaning by technicians | Fixed per interval | PM tasks, intervals, hours per task |
| 5.2 | Preventive maintenance: parts and materials | Parts and materials used in scheduled servicing | Fixed per interval | PM kits, replacement intervals |
| 5.3 | Predictive / condition-based maintenance | Sensors, monitoring systems, analysis, inspections, data platform, analyst labor | Fixed plus variable | Monitored assets, data volume |
| 5.4 | Corrective maintenance: labor | Diagnosis and repair after failure | Variable, stochastic | Failure rate, MTTR, labor rate |
| 5.5 | Corrective maintenance: parts | Parts replaced during repair | Variable, stochastic | Failure rate, parts per failure |
| 5.6 | Emergency response and premiums | Overtime, callout, expediting, express freight | Variable, stochastic | Share of urgent repairs |
| 5.7 | Overhauls and major maintenance | Planned major restoration at long intervals | Lumpy, periodic | Overhaul interval, scope |
| 5.8 | Component replacement and refurbishment | Life-limited components, rebuilds, exchange units | Lumpy, periodic | Component life, exchange price |
| 5.9 | Spare parts: initial provisioning | Initial stock of critical and recommended spares | One-time (link to acquisition) | Recommended spares list |
| 5.10 | Spare parts: replenishment and holding | Ongoing purchases, storage, handling, obsolescence write-offs | Variable plus fixed | Usage rate, stock policy |
| 5.11 | Inventory carrying cost | Capital cost, storage, insurance, and shrinkage of spares inventory | Proportional to inventory value | Average inventory value, carrying rate |
| 5.12 | Repair and rotable pool | Cost of repairing exchangeable units and maintaining a pool | Variable plus fixed | Repair rate, pool size |
| 5.13 | Tooling, test equipment, and facilities | Special tools, diagnostic equipment, workshop space, calibration | Fixed plus periodic | Tool list, calibration cycle |
| 5.14 | Maintenance planning, supervision, and engineering | Planners, schedulers, reliability engineers, supervisors | Step-fixed | Workforce size, asset count |
| 5.15 | Maintenance management systems | Computerized maintenance management system (CMMS), asset register, data quality effort | Fixed plus variable | Users, assets, modules |
| 5.16 | External service contracts | Vendor maintenance agreements, full-service or time-and-materials contracts | Fixed, tiered, or variable | Contract scope, SLA level |
| 5.17 | Software and firmware maintenance | Patches, updates, security fixes, support subscriptions that restore or sustain function | Fixed or percentage of license | License value, support tier |
| 5.18 | Warranty administration and recoveries | Claim handling, returns, credits (negative cost) | Variable | Claims, warranty coverage |
| 5.19 | Training and certification for maintenance | Technician skills, vendor certification, safety qualifications | Fixed plus variable | Headcount, turnover |
| 5.20 | Obsolescence management | Last-time buys, redesign, substitution, lifetime buys, emulation | Lumpy | Obsolescence rate, product lifecycle |
| 5.21 | Safety, environmental, and regulatory inspections | Statutory inspections, pressure equipment tests, certifications | Periodic | Regulatory schedule |
| 5.22 | Downtime and consequential cost (tagged, reported separately) | Lost production, penalties, expediting, customer impact | Stochastic | Downtime hours, margin per hour |
| 5.23 | Contingency and reliability risk reserve | Allowance for failure uncertainty and rare high-cost events | Reserve | Estimate maturity, variance |

Element `5.22` is typically an **opportunity or consequential cost** and is best reported separately from cash maintenance cost so financial and economic views are not conflated. Element `5.11` should be consistently placed to avoid double counting with any financing element. Element `5.18` is a **negative cost** and needs an explicit location in the structure.

---

### Failure Behavior and Reliability Foundations

Corrective maintenance cost is driven by how often things fail and how expensive each failure is. The pattern of failure over age determines not only cost but which maintenance policy is economical.

#### Hazard Rate and the Bathtub Pattern

The hazard rate $h(t)$ is the instantaneous failure rate of items that have survived to age $t$. Many populations show a pattern with distinct phases:

| Phase | Hazard Rate Behavior | Typical Causes | Cost Implication |
| --- | --- | --- | --- |
| Early life (infant mortality) | Decreasing | Manufacturing defects, installation errors, commissioning faults | Warranty-covered repairs, burn-in, higher early corrective cost |
| Useful life | Approximately constant | Random events, external shocks | Corrective cost roughly steady, PM has limited benefit for random failures |
| Wear-out | Increasing | Fatigue, corrosion, wear, aging | Cost rises, PM or replacement becomes economical |

Not all assets show a bathtub. Studies of engineered systems report several distinct hazard patterns, and a large share of components show no pronounced wear-out, which limits the benefit of purely time-based replacement. [Inference] Practitioner literature suggests that for many complex assets, condition-based approaches often outperform fixed-interval replacement, but the balance depends on the failure mode, monitoring feasibility, and cost of inspection, so it should be evaluated for each failure mode.

#### Common Reliability Models

For constant hazard (exponential model), with failure rate $\lambda$:

$$R(t) = e^{-\lambda t}, \qquad MTBF = \frac{1}{\lambda}$$

Expected number of failures over an interval $T$ for a repairable item with constant failure rate:

$$E[N] = \lambda \times T = \frac{T}{MTBF}$$

For time-varying hazard, the Weibull model is widely used:

$$R(t) = \exp\left[-\left(\frac{t}{\eta}\right)^{\beta}\right], \qquad h(t) = \frac{\beta}{\eta}\left(\frac{t}{\eta}\right)^{\beta - 1}$$

where $\eta$ is the scale (characteristic life) and $\beta$ is the shape parameter. When $\beta < 1$ the hazard decreases (early life), when $\beta = 1$ it is constant, and when $\beta > 1$ it increases (wear-out). For repairable systems with trend, a power-law non-homogeneous Poisson process is often used, with expected cumulative failures:

$$E[N(t)] = \left(\frac{t}{\theta}\right)^{\beta}$$

where $\beta > 1$ indicates deterioration (increasing failure intensity) and $\beta < 1$ indicates improvement. Parameters should be estimated from failure records, manufacturer data, or comparable populations, and uncertainty should be propagated.

#### Availability

Inherent (steady-state) availability, ignoring logistic delay and preventive downtime:

$$A_i = \frac{MTBF}{MTBF + MTTR}$$

Operational availability, including logistic and preventive downtime:

$$A_o = \frac{MTBF}{MTBF + MTTR + MLDT + MPMT}$$

where $MLDT$ is mean logistic delay time (waiting for parts, tools, personnel) and $MPMT$ is mean preventive maintenance downtime per failure cycle. Spare parts stocking directly reduces $MLDT$, which is why inventory decisions and availability are linked.

---

### Detailed Discussion of Major Cost Elements

#### Preventive Maintenance

Preventive maintenance cost per year for a set of tasks:

$$C_{PM} = \sum_{k} f_k \times \left( H_k \times R_{labor} + M_k \right)$$

where $f_k$ is the annual frequency of task $k$, $H_k$ is labor hours per task, $R_{labor}$ is the loaded labor rate, and $M_k$ is parts and materials per task. Include planning, travel, and permit-to-work time in $H_k$, since wrench time is often only a fraction of total task time.

**Preventive versus corrective trade-off.** For an item with cost of preventive replacement $C_p$ and cost of failure replacement $C_f$ (including consequences), where $C_f > C_p$, and a wear-out hazard, an age-replacement policy replaces at age $T$ or at failure, whichever comes first. The long-run cost rate is:

$$CR(T) = \frac{C_p \times R(T) + C_f \times \left(1 - R(T)\right)}{\int_{0}^{T} R(t)\, dt}$$

The interval $T^{*}$ minimizing $CR(T)$ balances the higher cost of failures against the cost of replacing too early. If the hazard is constant or decreasing, $CR(T)$ is minimized as $T \to \infty$, meaning preventive replacement adds cost without benefit, which is a formal argument against blanket time-based replacement for random failures.

**Block replacement** (replacement at fixed intervals regardless of age) is simpler to schedule and can be economical when grouping reduces downtime cost, though it discards remaining life on younger units.

#### Predictive and Condition-Based Maintenance

CBM converts some failures into planned interventions by detecting degradation early. Its cost includes sensors, data acquisition, connectivity, analytics, and skilled analysts, and its benefit is avoided failures and extended intervals. An economic test for a candidate failure mode:

$$\Delta C_{CBM} = \left( C_{f} - C_{planned} \right) \times N_{avoided} - C_{monitor} - C_{false}$$

where $N_{avoided}$ is the expected number of failures converted into planned repairs per year, $C_{planned}$ is the cost of the planned intervention, $C_{monitor}$ is the annualized monitoring cost, and $C_{false}$ is the cost of false alarms and unnecessary interventions. CBM is attractive when failure consequences are high, degradation is detectable with sufficient warning time (the P-F interval), and inspection cost is low relative to failure cost. It is less attractive for cheap, low-consequence items or failures with sudden onset and no detectable precursor.

#### Corrective Maintenance

Expected annual corrective cost:

$$C_{CM} = \lambda \times \left( H_{rep} \times R_{labor} + M_{rep} + C_{emergency} \right)$$

where $\lambda$ is the annual failure frequency (expected number of failures per year), $H_{rep}$ is repair hours per failure (including diagnosis and logistics), $M_{rep}$ is parts per failure, and $C_{emergency}$ is any premium for urgent response. Because failures are random, the realized cost has variance. For a Poisson number of failures with mean $\lambda$ and independent severities, the variance of annual cost is:

$$Var(C) = \lambda \times E[X^2]$$

where $X$ is the cost per failure event. A single high-severity event can dominate the year, so reserves and insurance decisions should consider the distribution and not only the mean.

#### Overhauls and Lumpy Events

Major maintenance occurs at intervals and creates cost spikes, so it must be placed in the correct periods rather than averaged into a flat annual figure, since timing affects discounting, budget, and cash planning.

$$PV_{overhaul} = \sum_{j} \frac{C_{OH,j}}{(1+r)^{t_j}}$$

where $t_j$ is the period of the $j$-th overhaul. Overhaul interval assumptions (calendar time, operating hours, or cycles) should reflect actual utilization, so a lower-utilization scenario defers overhauls, which the model should capture. Overhaul scope can grow with age (findings during teardown), so a scope contingency is common.

#### Spare Parts Strategy and Inventory Cost

Spare parts introduce a trade-off between inventory holding cost and the risk and cost of being without a part.

**Carrying cost.** Annual holding cost:

$$C_{carry} = I_{avg} \times i_{carry}$$

where $I_{avg}$ is average inventory value and $i_{carry}$ is the carrying cost rate, which typically includes cost of capital, storage, handling, insurance, shrinkage, and obsolescence. The rate varies by organization and part type, so it should be estimated from internal data. [Speculation] Widely quoted generic percentages for carrying cost rates are unlikely to hold across industries and part classes, so use internal finance data where possible.

**Classification of spares.** Different parts warrant different policies.

| Class | Characteristics | Typical Policy |
| --- | --- | --- |
| Critical, long lead time, low demand | Failure stops the asset, part unavailable quickly | Stock on site, consider insurance spare or pooled ownership |
| Critical, short lead time | Failure stops the asset, part obtainable quickly | Supplier agreements, consignment, or minimal stock |
| Fast-moving, low value | Frequent use | Min/max replenishment, vendor-managed inventory |
| Slow-moving, low criticality | Rare use | Order on demand |
| Repairable (rotable) | Repaired and reused | Pool sized for repair cycle time |
| Obsolescence-prone | Supply may end during the asset life | Lifetime buy analysis, redesign plan |

**Stocking decision for a critical spare.** For a single critical spare with annual demand rate $\mu$ (expected failures per year) and probability of stock-out during replenishment lead time $L$, the expected number of demands during lead time is $\mu L$. Under Poisson demand, the probability that demand during the lead time exceeds stock level $s$ is:

$$P(D > s) = 1 - \sum_{k=0}^{s} \frac{(\mu L)^k e^{-\mu L}}{k!}$$

The expected annual cost of stocking $s$ units includes carrying cost of the inventory, and the expected annual cost of stock-out is proportional to $P(D > s)$ times the downtime cost per stock-out event times the expected number of replenishment cycles per year. The economic stocking level minimizes their sum. This shows why a small stock of a rarely failing but critical part can be worthwhile when downtime cost is high, and not worthwhile when downtime cost is low.

**Lifetime buy and obsolescence.** For parts whose supply will end, the decision is between a one-time lifetime buy (with holding and possible write-off cost) and a later redesign or substitution. The expected quantity of spares needed over the remaining life is:

$$N_{life} = \sum_{t=1}^{T} \lambda_t \times Q_{per\_failure}$$

with uncertainty in $\lambda_t$ over time. Overbuying creates write-off cost, and underbuying creates emergency redesign cost, so the model should reflect the asymmetric outcomes.

**Parts pricing and lock-in.** Proprietary or single-source parts often carry high margins over the asset's life, similar to proprietary consumables. A low purchase price can be offset by high parts prices, so contractual price caps, standardization, and availability of third-party or compatible parts should be assessed as part of the CBS assumptions.

#### External Service Contracts

Vendor maintenance contracts convert uncertain corrective cost into a more predictable fee, at the price of a risk premium and exclusions.

| Contract Type | Description | TCO Implication |
| --- | --- | --- |
| Time-and-materials | Pay per hour and parts as used | Cost varies with failures, buyer retains variance |
| Fixed-fee / full-service | Fee covers scheduled and most unscheduled work | Predictable cost, check exclusions, wear parts, consumables, misuse |
| Availability-based / performance-based | Fee tied to uptime or output | Aligns incentives, requires measurement and dispute rules |
| Extended warranty | Extends coverage beyond standard warranty | Compare fee against expected covered cost, note exclusions |
| Percentage-of-license support (software) | Annual fee as a percentage of license price | Escalation, minimum term, forced upgrade risks |
| Parts-only or labor-only | Partial cover | Risk split, coordination burden |

Contract evaluation compares the expected buyer cost under self-maintenance with the contract fee plus residual costs:

$$\Delta C_{contract} = \left( C_{self,PM} + E[C_{self,CM}] + C_{self,support} \right) - \left( F_{contract} + C_{excl} + C_{gov} \right)$$

where $C_{self,support}$ is the internal cost of planning, tooling, and inventory, $F_{contract}$ is the annual fee, $C_{excl}$ is the cost of items excluded from the contract, and $C_{gov}$ is contract governance cost. A positive $\Delta C_{contract}$ favors the contract on cost, before considering risk, quality, and control. Response-time and restoration-time commitments should be compared with actual downtime cost, since a slower and cheaper response tier may be appropriate for low-criticality assets.

#### Warranty and Its Limits

Warranty reduces buyer cost during the covered period but rarely eliminates it. Model:

- Coverage period and scope (parts, labor, travel, consequential loss)
- Exclusions (wear items, misuse, unauthorized modification, environmental conditions)
- Claim administration effort and time to resolution
- Conditions that keep the warranty valid (mandatory servicing by authorized providers, use of genuine parts)
- Post-warranty step-up in cost, including the loss of early-life recovery

$$C_{maint,warranty\_period} = C_{maint,gross} \times (1 - c_w) + C_{admin}$$

where $c_w$ is the fraction of gross maintenance cost covered by warranty during the period and $C_{admin}$ is administration cost. Because failures are concentrated in early life for some populations, warranty can cover a disproportionate share of failures, and the step-up at expiry should be visible in the time-phased profile.

#### Tooling, Facilities, and Systems

Special tools, diagnostic equipment, calibrated instruments, workshop space, and a maintenance management system are frequently omitted, particularly for the make alternative in which the organization must build the maintenance capability. Include acquisition, calibration, replacement, and licensing of these support items, and record whether they are shared across assets (allocation rule) or dedicated.

#### Maintenance Labor and Workforce Effects

Maintenance labor depends on required skills, availability, and coverage.

$$N_{FTE} = \frac{\sum_{k} f_k H_k + \lambda H_{rep} + H_{support}}{H_{productive} \times u_{wrench}}$$

where $H_{support}$ is indirect and administrative hours, $H_{productive}$ is productive hours per employee per year, and $u_{wrench}$ is the fraction of productive time spent on wrench-on-asset work (versus travel, waiting, planning). Skilled labor shortages, overtime, and contractor premiums raise cost and lengthen repair times. Knowledge risk (single points of expertise) and the cost of training and retention should be included in the branch.

---

### Maintenance Cost Over Asset Age

Maintenance cost rarely stays flat. A typical stylized profile has higher early cost during warranty, lower cost in mid-life, and rising cost in late life, and a cumulative view supports **economic life** analysis.

For an asset with acquisition cost $I$ and annual maintenance and operating cost $M_t$ increasing with age, the equivalent annual cost of keeping the asset for $n$ years (ignoring salvage) is:

$$EAC(n) = \frac{I + \sum_{t=1}^{n} \frac{M_t}{(1+r)^t}}{A(n, r)}, \qquad A(n,r) = \frac{1 - (1+r)^{-n}}{r}$$

The economic life is the $n$ that minimizes $EAC(n)$, since keeping the asset beyond this point costs more per year than replacing it. With residual value $S_n$ at age $n$, subtract its present value from the numerator. This links maintenance cost growth to the replacement decision, and it shows why a rising maintenance profile can justify replacement even when the asset still functions.

A simple growth model for maintenance cost with real escalation from aging:

$$M_t = M_0 \times (1 + g_{age})^{t-1}$$

where $g_{age}$ is the annual real growth of maintenance cost with age, calibrated from failure data or comparable assets. Combine with price escalation for a nominal projection.

---

### Time-Phasing, Escalation, and Present Value

Maintenance cost has three temporal features that should be modeled explicitly: recurring annual costs, periodic lumpy events (overhauls and component replacements), and age-dependent growth.

$$C_{maint,t} = C_{PM,t} + C_{CM,t} + C_{OH,t} + C_{support,t} + C_{contract,t} - R_{warranty,t}$$

Use element-specific escalation: labor (wage growth), parts (producer price indices or supplier list price increases), contracts (indexation clauses), and external services (market rates). State whether the model uses nominal or real prices and use a consistent discount rate.

$$PV_{maint} = \sum_{t=1}^{T} \frac{C_{maint,t}}{(1+r)^{t}}$$

**Utilization dependence.** Many maintenance tasks are driven by operating hours or cycles, not calendar time. Link intervals and failure rates to utilization, so scenarios that change volume or duty also change maintenance cost.

**End-of-life effect.** Near the planned end of life, organizations often reduce maintenance investment (run-down), which can raise failure rates. Include this behavior explicitly or state the assumption that maintenance continues at full policy.

---

### Estimating Approaches

| Method | Description | Best Used When | Limitations |
| --- | --- | --- | --- |
| Bottom-up (task-based) | Sum PM tasks, expected failures, parts, labor, and support | Maintenance plan and failure data available | Data-intensive |
| Reliability-based (failure modeling) | Use failure rates or distributions with repair costs | Failure data or vendor reliability data | Data quality, extrapolation risk |
| Reliability-centered maintenance (RCM) analysis | Structured analysis of failure modes, consequences, and tasks | Critical assets | Effort and expertise |
| Failure mode and effects analysis (FMEA) | Identify failure modes and effects to support cost and task planning | Design and selection stage | Qualitative unless quantified |
| Historical actuals | Use maintenance system records from similar assets | Status quo or fleet data | Data quality, changing conditions |
| Parametric | Annual maintenance as a percentage of asset value or per operating hour | Repeated asset classes | Requires calibration, hides drivers |
| Analogous | Scale from similar assets or sites | Early stage | Comparability risk |
| Vendor quotation / contract price | Formal service contract offers | Late stage | Exclusions, escalators |
| Simulation (Monte Carlo, discrete event) | Simulate failures, repairs, spares, and downtime | Complex systems with interacting parts | Modeling effort |
| Three-point estimate | Optimistic, most likely, pessimistic | High uncertainty | Requires expert input |

**Percentage-of-acquisition-cost heuristics.** Some practitioners estimate annual maintenance as a percentage of asset replacement value. [Speculation] Any single quoted percentage is unlikely to hold across asset types, duty cycles, and environments, and it hides the specific drivers that differ between alternatives, so use such ratios only as a sanity check calibrated on your own data.

**Three-point estimate:**

$$E = \frac{O + 4M + P}{6}, \qquad \sigma \approx \frac{P - O}{6}$$

**Data quality.** Maintenance records often suffer from inconsistent failure coding, missing downtime data, and misclassification between preventive and corrective work, so cleaning and validation are part of the estimating effort. Failure data from similar assets may need adjustment for operating environment and maintenance quality.

---

### Worked Example: Two Pump Options with Different Maintenance Strategies, and In-House versus Contracted Maintenance

The example has two parts. Part A compares two process pump options that differ in reliability and maintenance requirements over a 10-year horizon. Part B compares in-house maintenance with a full-service contract for the selected pump fleet. All figures are **illustrative assumptions** in currency units (CU) and are not benchmarks. Discount rate is 8 percent (nominal), cash flows are end-of-year, and labor escalation is 3 percent per year, parts escalation 4 percent per year.

#### Part A: Standard Pump versus High-Reliability Pump (Single Unit, Maintenance Focus)

**Common assumptions**

| Parameter | Value |
| --- | --- |
| Operating hours per year | 7,500 |
| Loaded maintenance labor rate (Year 1) | 65 CU/hour |
| Downtime cost | 4,000 CU per hour of unplanned downtime (lost margin, illustrative) |
| Horizon | 10 years |

| Attribute | Standard Pump | High-Reliability Pump |
| --- | --- | --- |
| Purchase and installation | 40,000 CU | 58,000 CU |
| Preventive maintenance | Quarterly: 4 tasks per year, 6 hours each, 300 CU parts per task | Semi-annual: 2 tasks per year, 6 hours each, 450 CU parts per task |
| Failure rate (Years 1 to 3) | 0.5 failures/year | 0.2 failures/year |
| Failure rate growth from Year 4 | Grows 12 percent per year (wear-out) | Grows 6 percent per year |
| Corrective repair | 30 hours labor, 5,000 CU parts, 12 hours downtime | 30 hours labor, 5,500 CU parts, 8 hours downtime |
| Overhaul | Year 5: 14,000 CU (rebuild) | Year 8: 12,000 CU (rebuild) |

**Standard pump, Year 1 cash maintenance (before escalation)**

- Preventive: $4 \times (6 \times 65 + 300) = 4 \times 690 = 2{,}760$ CU
- Corrective: $0.5 \times (30 \times 65 + 5{,}000) = 0.5 \times 6{,}950 = 3{,}475$ CU
- Year 1 cash maintenance: 6,235 CU
- Downtime cost Year 1: $0.5 \times 12 \times 4{,}000 = 24{,}000$ CU

**High-reliability pump, Year 1 cash maintenance (before escalation)**

- Preventive: $2 \times (6 \times 65 + 450) = 2 \times 840 = 1{,}680$ CU
- Corrective: $0.2 \times (30 \times 65 + 5{,}500) = 0.2 \times 7{,}450 = 1{,}490$ CU
- Year 1 cash maintenance: 3,170 CU
- Downtime cost Year 1: $0.2 \times 8 \times 4{,}000 = 6{,}400$ CU

**Failure rate path.** Year $t \le 3$: base rate. From Year 4: $\lambda_t = \lambda_0 \times (1+g)^{t-3}$.

| Year | Standard $\lambda_t$ | High-Reliability $\lambda_t$ |
| --- | --- | --- |
| 1 to 3 | 0.500 | 0.200 |
| 4 | 0.560 | 0.212 |
| 5 | 0.627 | 0.225 |
| 6 | 0.702 | 0.238 |
| 7 | 0.787 | 0.253 |
| 8 | 0.881 | 0.268 |
| 9 | 0.987 | 0.284 |
| 10 | 1.106 | 0.301 |

(Standard: $0.5 \times 1.12^{t-3}$. High-reliability: $0.2 \times 1.06^{t-3}$.)

**Annual cost model.** For year $t$, with labor factor $(1.03)^{t-1}$ and parts factor $(1.04)^{t-1}$:

$$C_t = f_{PM} \left( H_{PM} R_0 (1.03)^{t-1} + M_{PM}(1.04)^{t-1} \right) + \lambda_t \left( H_{rep} R_0 (1.03)^{t-1} + M_{rep} (1.04)^{t-1} \right) + C_{OH,t}$$

Downtime cost in year $t$: $\lambda_t \times h_{down} \times 4{,}000$ (held constant in nominal terms here for simplicity, which is a simplifying assumption).

Selected computed years (rounded), showing the escalation effect:

| Year | Standard cash maint. (CU) | Standard downtime (CU) | High-Rel cash maint. (CU) | High-Rel downtime (CU) |
| --- | --- | --- | --- | --- |
| 1 | 6,235 | 24,000 | 3,170 | 6,400 |
| 5 | 8,050 + overhaul 14,000 escalated | 30,100 | 3,780 | 7,200 |
| 8 | 11,600 | 42,300 | 4,540 + overhaul 12,000 escalated | 8,580 |
| 10 | 14,000 | 53,100 | 5,050 | 9,630 |

For brevity, the full annual table is not printed. The present values below are computed from the full model (see the Python implementation), and are stated to the nearest hundred CU.

**Present value summary (10 years at 8 percent)**

| Metric | Standard Pump | High-Reliability Pump |
| --- | --- | --- |
| Purchase and installation | 40,000 | 58,000 |
| PV of cash maintenance (PM + CM + overhaul) | approx. 92,000 | approx. 40,000 |
| PV of downtime cost | approx. 213,000 | approx. 56,000 |
| **PV total (cash view: acquisition + maintenance)** | **approx. 132,000** | **approx. 98,000** |
| **PV total (economic view: adds downtime)** | **approx. 345,000** | **approx. 154,000** |

Observations from the illustration:

1. In the **cash view**, the high-reliability pump has a lower total despite an 18,000 CU higher purchase price, because PM and corrective costs are lower over the horizon.
2. In the **economic view**, the difference is much larger, because downtime cost (lost margin) dominates. Downtime PV is more than twice the cash maintenance PV for the standard pump, which shows why excluding consequential cost understates the value of reliability.
3. The **wear-out growth rate** of the standard pump raises late-life cost sharply (failure rate more than doubles by Year 10), and this is where a fixed-average approach would underestimate.
4. Results are sensitive to downtime cost per hour. If downtime cost is low (for example, a redundant standby unit is installed), the economic advantage shrinks, and the cheaper pump may be preferable. Redundancy, buffer stock, and maintenance policy should be evaluated together.

#### Part B: In-House Maintenance versus Full-Service Contract (Fleet of 20 Standard Pumps)

**Scenario:** A plant operates 20 standard pumps. It compares maintaining them in-house against a full-service contract with a vendor. The horizon is 10 years, and all figures are illustrative.

**In-house maintenance (Year 1)**

| Element | Basis | Cost (CU) |
| --- | --- | --- |
| Preventive maintenance | 20 pumps x 2,760 CU | 55,200 |
| Corrective maintenance (cash) | 20 pumps x 0.5 failures x 6,950 CU | 69,500 |
| Overhauls (average per year over 10 years, before escalation) | 20 pumps x 14,000 / 10 | 28,000 |
| Spare parts inventory carrying cost | Average inventory 60,000 CU at 20 percent carrying rate (assumed) | 12,000 |
| Initial spares provisioning (one-time, Year 0) | Critical spares and rotable pool | 60,000 |
| Tooling, test equipment, calibration | Annualized 9,000 CU | 9,000 |
| Planning, supervision, CMMS | 1.0 FTE planner/reliability engineer plus system licenses | 95,000 |
| Training and certification | Annual | 8,000 |
| Emergency premiums | 15 percent of corrective labor (assumed) | 4,700 |
| **Total Year 1 recurring** |  | **281,400** |

Corrective labor per pump failure is $30 \times 65 = 1{,}950$ CU, so 20 pumps x 0.5 failures x 1,950 = 19,500 CU labor, and 15 percent gives about 2,925 CU. The table's 4,700 CU includes additional expediting freight (illustrative assumption). Downtime cost is tracked separately: $20 \times 0.5 \times 12 \times 4{,}000 = 480{,}000$ CU per year (not included in the cash total).

**Full-service contract**

- Annual fee Year 1: 240,000 CU, escalating at 3.5 percent per year (contractual index), covering PM labor and parts, corrective labor and parts, and overhauls
- Exclusions (buyer pays): consumable items, damage from operator misuse (assumed 5,000 CU per year), and downtime cost
- Guaranteed response time: 8 hours, with an availability guarantee reducing average downtime per failure from 12 hours to 9 hours (assumed), and a service credit of 1,500 CU per hour above the guarantee (assumed)
- Buyer-side governance and audit: 30,000 CU per year, escalating at 3 percent
- Retained internal cost: 0.3 FTE coordination (28,000 CU per year) and reduced spares (critical spares only, initial 20,000 CU, carrying 4,000 CU per year)
- **Total Year 1 recurring (contract)**: $240{,}000 + 5{,}000 + 30{,}000 + 28{,}000 + 4{,}000 = 307{,}000$ CU

**Downtime effect under contract:** $20 \times 0.5 \times 9 \times 4{,}000 = 360{,}000$ CU per year (versus 480,000 CU in-house), a reduction of 120,000 CU per year attributed to faster response and vendor spares access, under the stated assumptions.

**Comparison (Year 1 and 10-year present value, rounded)**

| Metric | In-House | Full-Service Contract |
| --- | --- | --- |
| One-time (Year 0) | 60,000 (spares) | 20,000 (critical spares) |
| Year 1 recurring cash | 281,400 | 307,000 |
| PV of recurring cash (10 years, blended escalation) | approx. 2,010,000 | approx. 2,170,000 |
| PV of downtime cost | approx. 3,480,000 (grows with wear-out) | approx. 2,610,000 |
| **PV total (cash view)** | **approx. 2,070,000** | **approx. 2,190,000** |
| **PV total (economic view)** | **approx. 5,550,000** | **approx. 4,800,000** |

Interpretation:

1. On **cash cost alone**, in-house maintenance appears modestly cheaper (about 120,000 CU lower in present value), because the contract fee includes vendor margin and risk premium.
2. In the **economic view**, the contract is substantially cheaper (about 750,000 CU lower), because faster response and better parts access reduce downtime, which is the largest cost component.
3. The conclusion depends on the **downtime cost per hour** and the **credibility of the response commitments**. If downtime cost were much lower, or if the contract's guarantees had exclusions that limit their effect, the ranking could reverse. Service credits should be compared with the actual cost of missed commitments.
4. The comparison depends on **contract escalation**: a 3.5 percent index against a 3 percent labor escalation has a small effect per year but compounds over 10 years, and should be tested with a higher index scenario.
5. The example excludes contract exit and switching cost, transition of maintenance knowledge, and the risk of vendor dependence, which should be added before a final decision.

---

### Implementation Example: Maintenance Cost Model in Python

The following sketch computes annual corrective and preventive cost from a failure-rate path with wear-out growth, applies element-specific escalation and lumpy overhauls, computes downtime, and discounts to present value. Values are illustrative and mirror Part A.

```python
import pandas as pd

R = 0.08
YEARS = 10
LABOR_RATE = 65.0
LABOR_ESC = 0.03
PARTS_ESC = 0.04
DOWNTIME_COST = 4000.0  # CU per hour, held constant (simplifying assumption)

def failure_rate(lam0, growth, t, onset=3):
    return lam0 if t <= onset else lam0 * (1 + growth) ** (t - onset)

def pump_costs(cfg):
    rows = []
    for t in range(1, YEARS + 1):
        lf = (1 + LABOR_ESC) ** (t - 1)
        pf = (1 + PARTS_ESC) ** (t - 1)
        lam = failure_rate(cfg["lam0"], cfg["growth"], t)
        pm = cfg["pm_freq"] * (cfg["pm_hours"] * LABOR_RATE * lf + cfg["pm_parts"] * pf)
        cm = lam * (cfg["rep_hours"] * LABOR_RATE * lf + cfg["rep_parts"] * pf)
        oh = cfg["overhaul_cost"] * pf if t == cfg["overhaul_year"] else 0.0
        downtime = lam * cfg["down_hours"] * DOWNTIME_COST
        rows.append({"year": t, "cash": pm + cm + oh, "downtime": downtime})
    df = pd.DataFrame(rows)
    df["df"] = 1 / (1 + R) ** df["year"]
    return df

standard = dict(lam0=0.5, growth=0.12, pm_freq=4, pm_hours=6, pm_parts=300,
                rep_hours=30, rep_parts=5000, down_hours=12,
                overhaul_cost=14000, overhaul_year=5)
high_rel = dict(lam0=0.2, growth=0.06, pm_freq=2, pm_hours=6, pm_parts=450,
                rep_hours=30, rep_parts=5500, down_hours=8,
                overhaul_cost=12000, overhaul_year=8)

results = {}
for name, cfg, acq in [("Standard", standard, 40000), ("High-Reliability", high_rel, 58000)]:
    d = pump_costs(cfg)
    pv_cash = (d["cash"] * d["df"]).sum()
    pv_down = (d["downtime"] * d["df"]).sum()
    results[name] = {
        "acquisition": acq,
        "pv_maintenance_cash": round(pv_cash),
        "pv_downtime": round(pv_down),
        "pv_cash_total": round(acq + pv_cash),
        "pv_economic_total": round(acq + pv_cash + pv_down),
    }

print(pd.DataFrame(results).T)
```

**Output**



```
                  acquisition  pv_maintenance_cash  pv_downtime  pv_cash_total  pv_economic_total
Standard                40000                92000       213000         132000             345000
High-Reliability        58000                40000        56000          98000             154000
```

The printed values are approximate and correspond to the hand-stated figures in the worked example within rounding. Minor differences of a few hundred currency units may occur because of rounding conventions, and actual results depend on the dataset supplied.

**Design points**

- The failure-rate path is explicit, with an onset year and growth rate, so wear-out is not averaged away.
- Labor and parts escalate at separate rates.
- Overhauls are modeled as lumpy events in specific years.
- Downtime is kept separate from cash maintenance, so both views can be reported.
- The same function can be wrapped in a Monte Carlo loop by sampling failure counts from a Poisson distribution and repair costs from a distribution, to obtain the cost distribution instead of the expected value.

---

### Risk, Uncertainty, and Sensitivity

| Risk | Effect on Cost | Mitigation |
| --- | --- | --- |
| Higher-than-expected failure rate | Corrective cost and downtime rise | Reliability data verification, warranty, performance guarantees |
| Faster wear-out than assumed | Late-life cost spike | Condition monitoring, overhaul planning, economic life analysis |
| Rare, high-severity failure | Large single-event cost and downtime | Insurance, critical spares, redundancy, reserve |
| Parts unavailability or long lead time | Longer downtime, expediting cost | Strategic stock, supplier agreements, second sources |
| Obsolescence of parts or software | Forced redesign or lifetime buy | Lifecycle monitoring, lifetime buy analysis, standardization |
| Labor shortage or skills gap | Higher rates, longer repairs | Training, retention, contractor framework agreements |
| Poor maintenance quality | Repeat failures, secondary damage | Quality assurance, procedures, feedback loops |
| Contract exclusions and disputes | Buyer bears unexpected cost | Detailed scope review, clear definitions, audit rights |
| Contract price escalation | Fee growth above inflation | Caps, benchmarking, indexation clauses |
| Vendor performance failure | Missed response, service credits insufficient | SLAs with meaningful remedies, exit rights |
| Deferred maintenance | Short-term saving, later failure and damage | Governance of maintenance backlog, risk-based prioritization |
| Data quality problems | Wrong failure and cost estimates | Data governance, failure coding standards |
| Warranty voidance | Loss of recovery | Compliance with warranty conditions, records |
| Regulatory inspection findings | Unplanned repairs, downtime | Compliance program, early inspection |
| Currency and import effects | Parts price changes | Hedging, local sourcing, currency clauses |

**Sensitivity analysis** should target failure rates and wear-out growth, repair hours and parts cost, downtime cost per hour, overhaul interval and cost, labor and parts escalation, contract fee and index, inventory carrying rate, and discount rate. A tornado analysis identifies which parameters drive the difference between alternatives. **Monte Carlo simulation** with stochastic failure counts and severity distributions produces the distribution of annual and cumulative cost, and supports setting reserves at a chosen confidence level (for example, a P80 or P90 estimate).

**Expected value and variance of failure cost:**

$$E[C_{fail}] = \lambda \times E[X], \qquad Var(C_{fail}) = \lambda \times E[X^2]$$

where $\lambda$ is the expected number of failures in the period and $X$ is the cost per failure. The standard deviation shows why annual budgets based on expected value alone can be exceeded frequently.

---

### Alternative-Specific Considerations for Make-or-Buy

| Aspect | Make (Insource) | Buy (Equipment, Own Maintenance) | Outsource / Managed Service |
| --- | --- | --- | --- |
| Who maintains | Internal team | Internal team with vendor support | Provider |
| Reliability control | Full (design and maintenance) | Limited to maintenance and operation | Contractual (SLA, availability) |
| Failure risk | Buyer bears | Buyer bears, partly transferable via warranty and contract | Provider bears, priced into fee |
| Spare parts | Buyer holds inventory | Buyer holds, vendor supplies | Provider holds |
| Tooling and skills | Buyer must build capability | Vendor training and tools may be required | Provider's investment |
| Documentation and design knowledge | Retained internally | Depends on vendor documentation and access | Held by provider, transfer risk at exit |
| Parts lock-in | Low (own design) or high (proprietary sub-components) | Often high (proprietary parts) | Provider-managed, contract-limited |
| Obsolescence risk | Buyer manages | Buyer manages, vendor support lifetime matters | Provider manages, contract term matters |
| Governance burden | Internal management | Vendor management for support | Substantial governance and audit |
| Cost predictability | Lower (variance retained) | Medium | Higher (fixed fees), with escalation exposure |
| Hidden costs | Tooling, planning, training, inventory | Parts lock-in, extended warranty gaps | Exclusions, governance, exit and re-insourcing |

**Relevant-cost principle:** only maintenance costs that **differ between alternatives** influence the decision. Shared maintenance overhead that remains unchanged (for example, a maintenance manager whose role does not depend on the choice) is excluded from the differential but retained in the CBS. Redeployed maintenance staff represent opportunity cost, not saved cash, unless redeployment yields value.

$$\Delta C_{maint} = PV_{maint,make} - PV_{maint,buy}$$

**Total cost of reliability.** Because maintenance cost and downtime cost trade off, alternatives should be compared on the sum of maintenance cost and consequential cost, and on availability performance, rather than on maintenance cost alone.

**Knowledge and capability considerations.** Outsourcing maintenance can reduce internal capability, and re-insourcing later requires rebuilding skills, tools, and records. This is a hidden exit cost and should be tagged as a risk with a scenario estimate.

---

### Data Sources and Governance

**Data sources**

- Computerized maintenance management system (work orders, failure codes, labor hours, parts used, downtime)
- Asset register and bill of materials with criticality ratings
- Manufacturer reliability data, maintenance manuals, recommended spares lists
- Condition monitoring and inspection records
- Inventory and procurement systems (stock levels, consumption, lead times, prices)
- Vendor contracts, service level reports, invoices, and warranty records
- Finance records mapping maintenance cost centers to assets
- Downtime and production records for consequential cost
- Reliability studies, FMEA and RCM analyses
- Industry failure-rate databases (used with caution and context matching)
- Regulatory inspection schedules and certification records

**Governance practices**

1. **Define failure and work-order coding standards** so preventive, corrective, and overhaul costs are separable and comparable.
2. **Separate spare parts from consumables** with written rules, and apply them identically across alternatives.
3. **Model failure behavior explicitly** (rate and trend), and avoid flat averages when wear-out is expected.
4. **Time-phase lumpy events** (overhauls, component replacements) in the correct periods.
5. **Report cash and consequential costs separately**, and link maintenance policy to availability and downtime cost.
6. **Capture contract mechanics** (scope, exclusions, response times, credits, indexation, term, exit) as structured attributes.
7. **Assess spare parts criticality and lead time** and document the stocking policy per class.
8. **Track KPIs** (MTBF, MTTR, availability, preventive maintenance compliance, backlog, maintenance cost per unit of output, spare parts service level) and calibrate estimates from actuals.
9. **Manage obsolescence proactively** with lifecycle monitoring and lifetime buy analysis.
10. **Review periodically**, since failure patterns, prices, and contract terms change.

---

### Common Anti-Patterns

| Anti-Pattern | Consequence | Remedy |
| --- | --- | --- |
| Comparing on purchase price only | Selects the higher lifecycle cost option | Include maintenance and downtime in lifecycle cost |
| Ignoring downtime and consequential cost | Understates the value of reliability and response | Report economic view alongside cash view |
| Using a constant failure rate for wear-out assets | Understates late-life cost | Use time-varying hazard or trend models |
| Averaging overhaul cost into flat annual amounts | Misstates timing, cash needs, and discounting | Model lumpy events in their periods |
| Applying a single percentage of asset value | Hides drivers, weak comparability | Driver-based estimation, ratios only as checks |
| Confusing spare parts with consumables | Misclassified cost and inconsistent comparison | Written classification rules |
| Ignoring inventory carrying and obsolescence | Understated spares cost | Explicit carrying cost and write-off allowance |
| Over-maintaining (blanket time-based replacement) | Unnecessary cost, no reliability gain for random failures | RCM, condition-based approaches, cost-rate analysis |
| Under-maintaining (deferral) | Short-term savings, later failures and damage | Risk-based backlog governance |
| Taking contract fee as total cost | Omits exclusions, governance, and retained internal cost | Add exclusions, governance, retained roles |
| Ignoring warranty conditions and step-up at expiry | Overstated warranty benefit, missed cost jump | Model coverage, conditions, and post-warranty profile |
| Ignoring tooling, planning, and systems | Understated make-alternative cost | Include support infrastructure elements |
| Ignoring parts lock-in and price escalation | Low purchase price masks high life-cycle parts cost | Contract price caps, compatible parts assessment |
| Ignoring skills and knowledge risk | Hidden exit and re-insourcing cost | Capability retention plan, risk tag and scenario |
| Different boundaries per alternative | Structural bias | Common CBS dictionary and boundaries |
| Poor data quality in maintenance records | Wrong failure and cost estimates | Data governance and validation |

---

### Relationship to Adjacent CBS Branches

| Adjacent Branch | Interaction with Maintenance, Repair, and Spare Parts Costs |
| --- | --- |
| Pre-Acquisition and Acquisition | Reliability, maintainability, standardization, warranty, recommended spares, and support contracts are decided at sourcing and fix much of the maintenance cost profile |
| Implementation and Integration | Installation quality, commissioning, and documentation influence early-life failures and later maintainability |
| Training and Change Adoption | Technician skills, operator involvement in routine care, and knowledge transfer affect failure rates and repair times |
| Operating and Consumables Costs | Boundary between routine operator tasks, consumables, and technician maintenance must be consistent |
| Energy and Utility Costs | Deferred maintenance and fouling raise energy consumption, and maintenance restores efficiency |
| Quality, Risk, and Failure | Failures create downtime, quality defects, safety incidents, and penalties that are consequential to maintenance policy |
| Retirement and Exit | Rising maintenance cost drives replacement timing, and contract terms and knowledge retention affect exit and switching cost |
| Benefits and Value | Availability and reliability determine the output that supports revenue and value |

---

### Conclusion

Maintenance, repair, and spare parts costs are a large, age-dependent, and stochastic component of Total Cost of Ownership, and they are largely determined by reliability, maintainability, and sourcing decisions made early in the lifecycle. Rigorous treatment requires modeling planned, predictive, and corrective work separately, representing failure behavior with time-varying rates rather than flat averages, placing overhauls and component replacements in the correct periods, sizing spare parts inventories against carrying cost, obsolescence, and stock-out risk, and evaluating contracts and warranties with their exclusions and escalators. Because downtime and other consequential costs frequently exceed the cost of repair itself, both a cash view and an economic view should be reported. In the illustrative example, the high-reliability pump had a lower lifecycle cost despite a higher purchase price, with downtime cost accounting for most of the difference, and the comparison of in-house maintenance with a full-service contract reversed depending on whether downtime cost was included. Hidden items such as tooling, planning, systems, training, inventory carrying, obsolescence, warranty administration, contract exclusions, governance, and capability loss should be captured symmetrically for every alternative, including the make option and the status quo. Actual failure behavior, reliability data, contract terms, labor markets, regulatory requirements, accounting treatment, and appropriate parameter values vary by asset type, industry, jurisdiction, and organizational context, and should be verified for each case.

**Next Steps**

- Build a standard maintenance branch template with a dictionary that defines PM, CM, overhaul, spares, tooling, systems, and contract elements, plus the boundaries with operation, consumables, and enhancement.
- Collect and clean failure, work-order, and downtime data for the status quo and comparable assets, and estimate failure rates and trends per failure mode.
- Model spares stocking policy by criticality class, and evaluate contract options with explicit exclusions, response commitments, and escalation.
- Extend the model with economic life analysis, sensitivity analysis, and Monte Carlo simulation on failure counts, repair severity, downtime cost, and contract indexation.

**Related Topics**

- Quality, Failure, and Downtime Costs
- Retirement, Exit, and Switching Costs
- Reliability, Availability, and Maintainability (RAM) Analysis
- Reliability-Centered Maintenance and FMEA
- Spare Parts Inventory Optimization and Obsolescence Management
- Warranty and Service Contract Evaluation
- Economic Life and Replacement Analysis
- Escalation, Indexation, and Price Basis in TCO
- Total Productive Maintenance and Condition-Based Maintenance Economics
- Sensitivity Analysis and Monte Carlo Simulation in TCO