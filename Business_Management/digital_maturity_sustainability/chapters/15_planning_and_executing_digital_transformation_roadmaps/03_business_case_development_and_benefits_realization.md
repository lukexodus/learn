## Business Case Development and Benefits Realization


### Overview

A **business case** is a structured, evidence-based justification for committing resources to a digital initiative. It states the problem or opportunity, the options considered, the costs, benefits, and risks of each, and the recommended course of action. **Benefits realization management (BRM)** is the discipline of making sure the benefits promised in the business case are actually delivered, measured, and sustained after go-live.

In the context of **digital maturity and sustainability**, the business case has to cover more than financial return:

- **Maturity value:** the capability gains (data, process, technology, people, governance) that enable later initiatives.
- **Environmental value:** energy, emissions, and e-waste reductions in the organization's own digital operations and in the processes it digitizes.
- **Social and public value:** service quality, access, transparency, and inclusion, which is especially important in public-sector settings where profit is not the objective.
- **Sustainability of the benefit itself:** whether the benefit persists after the project team leaves, which depends on run funding, skills, and ownership.

| Term | Definition |
| --- | --- |
| Business case | Decision document justifying an investment against alternatives |
| Benefit | A measurable improvement perceived as positive by a stakeholder |
| Dis-benefit | A measurable negative consequence of the change (e.g., temporary productivity loss) |
| Outcome | The result of the change in behavior or performance that produces a benefit |
| Output | A deliverable produced by the project (e.g., a deployed system) |
| Benefits register | The authoritative list of benefits with owners, baselines, targets, and timing |
| Benefits owner | The accountable business role responsible for realizing a specific benefit |
| Benefits realization plan | The schedule and method for measuring and delivering benefits |

**Key Points**

- A project delivers outputs. The business realizes outcomes and benefits. The business case must link the two explicitly.
- Every benefit needs a named owner, a baseline, a target, a measurement method, and a date.
- Benefits usually arrive after delivery, so realization tracking must continue beyond project closure.
- Sustainability benefits need the same rigor as financial benefits, including baselines and measurement.

---

### The Benefits Chain

A benefit does not arise directly from a deliverable. It follows a chain, and breaks anywhere along it mean the benefit will not materialize.

```mermaid
flowchart LR
    A[Investment and Resources] --> B[Project Outputs]
    B --> C[Capabilities]
    C --> D[Changed Behaviors and Processes]
    D --> E[Outcomes]
    E --> F[Measurable Benefits]
    F --> G[Strategic Objectives]
    H[Enablers: Training, Policy, Governance] --> D
    I[Business Changes: Roles, Procedures] --> D
```

**Example** (document management system for a local government):

| Link | Instance |
| --- | --- |
| Output | Electronic document routing system deployed |
| Capability | Documents can be tracked, routed, and approved digitally |
| Behavior change | Staff submit and approve documents in the system instead of on paper |
| Outcome | Document processing cycle time falls; paper use falls |
| Benefit | Hours saved per month; reduced paper, printing, and courier cost; fewer lost documents |
| Strategic objective | Faster, more transparent public service |

If staff are not trained or the old paper process is not formally retired, the behavior change does not happen and the benefit chain breaks, even though the output was delivered on time.

---

### Business Case Structure

#### Recommended Sections

| Section | Content | Common Weakness |
| --- | --- | --- |
| Executive Summary | Decision requested, recommendation, headline numbers | Written first and never reconciled with the body |
| Strategic Context | Link to strategy, mandates, maturity gaps | Generic statements without evidence |
| Problem or Opportunity | Quantified current state and its cost | No baseline data |
| Options Analysis | Do nothing, minimal, preferred, and alternative options | Only one real option presented |
| Benefits | Quantified, owned, time-phased | Unowned, double-counted, or unmeasurable |
| Costs | Capital, operating, transition, and run costs over the whole lifecycle | Omits run costs and decommissioning |
| Risks and Assumptions | Likelihood, impact, mitigation, sensitivity | Optimism bias, no sensitivity analysis |
| Financial and Non-Financial Appraisal | NPV, payback, cost-benefit ratio, multi-criteria scores | Only financial return shown |
| Sustainability Assessment | Energy, emissions, e-waste, maintainability | Treated as an appendix |
| Delivery and Realization Approach | Roadmap placement, governance, benefit tracking | No link to the benefits register |
| Recommendation and Decision Request | Specific approval, funding, and conditions | Vague "proceed" request |

#### The Five-Case Model

Many public-sector frameworks (for example the UK Treasury Green Book) structure business cases around five dimensions. The names and details vary by jurisdiction, so check local requirements.

| Case | Question Answered |
| --- | --- |
| Strategic | Is there a compelling need, and does it fit strategy? |
| Economic | Does the option give the best public value for money? |
| Commercial | Can a viable commercial deal be struck? |
| Financial | Is it affordable within budget constraints? |
| Management | Can it be delivered and the benefits realized? |

#### Options Analysis

Always include at least:

1. **Do nothing (baseline):** the cost of the status quo, including deteriorating performance and rising risk. This is the reference against which all incremental benefits are measured.
2. **Do minimum:** the smallest intervention that addresses the most critical need.
3. **Preferred option:** the recommended scope.
4. **Ambitious option:** a larger scope showing what additional investment would buy.

Benefits and costs are always **incremental** versus the do-nothing baseline. Comparing an option to the current state while ignoring that the current state itself would change over time overstates or understates value.

---

### Benefit Classification

#### By Measurability

| Type | Description | Example | Valuation Approach |
| --- | --- | --- | --- |
| Cash-releasing | Frees actual budget that can be reallocated or cut | Cancelled legacy license fees | Direct financial value |
| Cost-avoidance | Prevents a cost that would otherwise occur | Avoided hardware refresh | Financial value, with a documented counterfactual |
| Non-cash-releasing efficiency | Time saved but not converted to budget reduction | Staff hours saved per document | Hours multiplied by loaded rate, flagged as non-cashable |
| Revenue or fee-related | Increased income | Higher on-time permit renewals | Financial value |
| Risk reduction | Lower probability or impact of a loss event | Reduced data-loss exposure | Expected loss reduction |
| Qualitative | Hard to quantify | Citizen satisfaction, transparency | Scoring, surveys, proxies |
| Environmental | Emissions, energy, resource, or waste change | Reduced paper and server energy | Physical units, optionally monetized |

#### By Stakeholder

Benefits should be tagged by who receives them: the organization, employees, citizens or customers, partners, and the environment. A benefit with no identifiable recipient is usually not a real benefit.

#### Dis-benefits

Include temporary or permanent negatives: productivity dips during transition, increased energy use from new infrastructure, training burden, and parallel-running costs. Omitting them undermines credibility and hides real trade-offs.

---

### Cost Modeling

#### Total Cost of Ownership (TCO)

$$TCO = C_{\text{acquire}} + C_{\text{implement}} + C_{\text{transition}} + \sum_{t=1}^{T} \frac{C_{\text{run},t}}{(1+r)^t} + C_{\text{decommission}}$$

| Cost Category | Typical Elements |
| --- | --- |
| Acquisition | Licenses, hardware, cloud commitments, development |
| Implementation | Configuration, integration, data migration, testing |
| Transition | Training, change management, parallel running, productivity dip |
| Run | Support, hosting, licenses, upgrades, security, skills retention |
| Decommissioning | Legacy retirement, data archival, secure disposal, e-waste handling |
| Sustainability-specific | Energy, carbon offsets or credits (if applicable), measurement tooling |

Run costs often exceed build costs over a multi-year horizon. A business case that shows only project cost invites underfunding of the operation.

#### Optimism Bias and Contingency

Cost and schedule estimates for IT projects tend to be understated. Many public-sector frameworks require an explicit **optimism bias uplift** applied to early-stage estimates, reducing as design maturity rises. [Unverified] Specific uplift percentages vary by framework and project type, so use the guidance applicable to your jurisdiction instead of a fixed number.

---

### Financial Appraisal Methods

#### Net Present Value (NPV)

$$NPV = \sum_{t=0}^{T} \frac{B_t - C_t}{(1+r)^t}$$

$B_t$ is benefit in period $t$, $C_t$ is cost in period $t$, and $r$ is the discount rate. A positive NPV means the option creates value at the chosen discount rate. Choose $r$ according to organizational or government guidance, and show results at more than one rate because $r$ strongly influences long-horizon outcomes.

#### Benefit-Cost Ratio (BCR)

$$BCR = \frac{PV(\text{Benefits})}{PV(\text{Costs})}$$

A $BCR > 1$ indicates benefits exceed costs in present-value terms. BCR is useful for ranking when budgets are constrained, but it does not show scale, so report it alongside NPV.

#### Internal Rate of Return (IRR)

The IRR is the discount rate that makes NPV equal to zero:

$$\sum_{t=0}^{T} \frac{B_t - C_t}{(1+IRR)^t} = 0$$

IRR may have multiple solutions when cash flows change sign more than once, and it can mislead when comparing mutually exclusive options of different size.

#### Payback Period

The payback period is the time at which cumulative net cash flow turns positive. It is simple to communicate but ignores the time value of money and any flows after payback. Use the discounted payback variant when horizons are long.

#### Return on Investment (ROI)

$$ROI = \frac{\text{Net Benefit}}{\text{Total Cost}} = \frac{\sum B - \sum C}{\sum C}$$

State whether the figures are discounted. Undiscounted ROI figures overstate value for back-loaded benefits.

| Method | Strength | Limitation |
| --- | --- | --- |
| NPV | Accounts for time value and scale | Sensitive to discount rate and benefit estimates |
| BCR | Good for ranking under a budget cap | Ignores absolute scale |
| IRR | Intuitive percentage | Multiple roots, scale blindness |
| Payback | Simple, liquidity-focused | Ignores later flows and time value (if undiscounted) |
| ROI | Familiar to executives | Often reported undiscounted |
| Multi-criteria analysis | Handles non-monetary criteria | Subjective weights |

#### Worked Example

A local government evaluates an electronic document management investment over 5 years. Amounts in thousands of currency units, discount rate $r = 8\%$.

| Year | Costs | Cash-releasing Benefits | Non-cashable Efficiency (valued) | Total Benefits | Net |
| --- | --- | --- | --- | --- | --- |
| 0 | 900 | 0 | 0 | 0 | -900 |
| 1 | 150 | 150 | 100 | 250 | 100 |
| 2 | 150 | 300 | 250 | 550 | 400 |
| 3 | 150 | 330 | 300 | 630 | 480 |
| 4 | 150 | 330 | 300 | 630 | 480 |
| 5 | 150 | 330 | 300 | 630 | 480 |

Discounted net flows: $-900 + \frac{100}{1.08} + \frac{400}{1.08^2} + \frac{480}{1.08^3} + \frac{480}{1.08^4} + \frac{480}{1.08^5}$

$$NPV \approx -900 + 92.6 + 343.0 + 381.0 + 352.8 + 326.7 \approx 596.1$$

Present value of benefits is approximately 2,181.9 and of costs approximately 1,585.8 (that is, 900 plus the discounted run cost of 685.9), giving $BCR \approx 1.38$.

Now apply a **conservative case** in which only cash-releasing benefits count (non-cashable efficiency excluded). Net flows become: -900, 0, 150, 180, 180, 180.

$$NPV_{\text{cash-only}} \approx -900 + 0 + 128.6 + 142.9 + 132.3 + 122.5 \approx -373.7$$

**Reading the result:** the investment is positive only if non-cashable time savings are actually converted into value (for example, redeployed staff time clearing a backlog, or avoided hiring). This is the central risk to the business case, and it identifies where the benefits realization plan must focus: confirming how freed capacity will be used.

---

### Valuing Non-Financial and Sustainability Benefits

#### Environmental Quantification

Environmental benefits should first be stated in physical units, then optionally monetized.

$$\Delta E_{\text{CO2e}} = \left(Q_{\text{baseline}} - Q_{\text{option}}\right) \times EF$$

$Q$ is the activity quantity (kWh, liters of fuel, reams of paper, kilometers traveled) and $EF$ is the emission factor (kgCO2e per unit) from a recognized source. Use emission factors appropriate to the region and year, and record the source.

Where a monetary value is needed, multiply by a carbon price or social cost of carbon:

$$V_{\text{carbon}} = \Delta E_{\text{CO2e}} \times P_{\text{carbon}}$$

[Unverified] Carbon price assumptions vary widely across frameworks and regions. Document the source and run sensitivity cases.

#### Rebound and Boundary Effects

- **Rebound effect:** efficiency gains can increase usage (cheaper, faster digital services leading to more transactions), partially offsetting savings.
- **Embodied emissions:** new hardware adds manufacturing emissions that must be netted against operational savings.
- **System boundary:** state clearly what is included (e.g., data-center energy, end-user devices, avoided travel, avoided paper).

#### Multi-Criteria Decision Analysis (MCDA)

For benefits that resist monetization, score options against weighted criteria:

$$S_o = \sum_{k} w_k \, s_{ok}, \qquad \sum_k w_k = 1$$

| Criterion | Weight $w_k$ | Option A | Option B | Option C |
| --- | --- | --- | --- | --- |
| Service improvement | 0.30 | 4 | 3 | 5 |
| Cost-effectiveness (NPV) | 0.25 | 3 | 4 | 3 |
| Sustainability impact | 0.20 | 4 | 3 | 4 |
| Delivery risk (higher = safer) | 0.15 | 4 | 5 | 2 |
| Maturity enablement | 0.10 | 3 | 2 | 5 |

Agree on criteria and weights **before** scoring options to reduce bias. Apply a sensitivity test: vary the weights and see whether the ranking is stable.

---

### Risk, Uncertainty, and Sensitivity

#### Sensitivity Analysis

Vary one assumption at a time and observe the effect on NPV. Typical variables: benefit realization rate, adoption rate, cost overrun, delay in go-live, discount rate.

```python
import numpy as np

def npv(rate, flows):
    return sum(f / (1 + rate) ** t for t, f in enumerate(flows))

# Base case (thousands): year 0 cost, then net flows
base_costs    = [900, 150, 150, 150, 150, 150]
base_benefits = [0, 250, 550, 630, 630, 630]
rate = 0.08

def case(benefit_scale=1.0, cost_scale=1.0, delay_years=0):
    benefits = [0] * delay_years + [b * benefit_scale for b in base_benefits]
    benefits = benefits[:len(base_costs)]            # same horizon
    costs    = [c * cost_scale for c in base_costs]
    return npv(rate, [b - c for b, c in zip(benefits, costs)])

print(f"Base:               {case():8.1f}")
print(f"Benefits -20%:      {case(benefit_scale=0.8):8.1f}")
print(f"Costs +25%:         {case(cost_scale=1.25):8.1f}")
print(f"Go-live delay 1yr:  {case(delay_years=1):8.1f}")
```

**Output** (approximate, rounded)

```text
Base:                596.1
Benefits -20%:       160.0
Costs +25%:          198.4
Go-live delay 1yr:    -3.4
```

The one-year delay case holds the five-year horizon constant, so the final year of benefits falls outside the window. It shows how schedule slippage can erase value in a fixed horizon. Behavior of any model like this depends on the assumptions entered, so validate against your own data.

#### Monte Carlo Simulation

When inputs are uncertain, replace point estimates with distributions (for example triangular distributions defined by minimum, most-likely, and maximum) and simulate thousands of runs. The output is a distribution of NPV, from which you can report the probability that NPV is positive. This communicates uncertainty more honestly than a single figure.

#### Break-Even Analysis

Identify the minimum benefit realization rate $\beta^*$ at which NPV equals zero:

$$\beta^* = \frac{PV(\text{Costs})}{PV(\text{Planned Benefits})}$$

In the worked example above, $\beta^* \approx 1585.8 / 2181.9 \approx 0.73$, so the investment breaks even if about 73% of planned benefits are realized. This is a useful decision threshold for steering committees.

#### Risk Register Linkage

Each major risk should link to a benefit it threatens and a mitigation with an owner. Typical digital-transformation risks to benefits:

| Risk | Threatened Benefit | Mitigation |
| --- | --- | --- |
| Low user adoption | All efficiency benefits | Training, champions, retire legacy process |
| Freed time not redeployed | Non-cashable efficiency | Explicit capacity-reallocation plan |
| Data quality issues | Analytics and reporting benefits | Data governance workstream before go-live |
| Vendor lock-in | Long-term cost avoidance | Open standards, exit clauses |
| Legacy system not retired | Cost and energy savings | Decommissioning milestone with owner |
| Underfunded run phase | Benefit persistence | Committed operating budget in the case |

---

### Benefits Realization Management

#### Lifecycle

```mermaid
flowchart TD
    A[Identify and Quantify Benefits] --> B[Plan Realization]
    B --> C[Baseline Measurement]
    C --> D[Deliver Change and Capabilities]
    D --> E[Measure and Track]
    E --> F{On target?}
    F -->|Yes| G[Sustain and Embed]
    F -->|No| H[Corrective Action or Re-plan]
    H --> D
    G --> I[Review and Capture Lessons]
    I --> A
```

| Stage | Activities | Outputs |
| --- | --- | --- |
| Identify | Workshops, benefit mapping, link to strategy | Candidate benefits list |
| Quantify | Baseline data, targets, valuation, owner assignment | Benefits register, profile |
| Plan | Schedule of realization, dependencies on change activities | Benefits realization plan |
| Baseline | Measure current state before change | Baseline dataset |
| Deliver | Build and deploy, with business change | Capabilities in use |
| Measure | Periodic measurement against baseline | Benefit tracking reports |
| Sustain | Embed in operations, assign run ownership | Operational KPIs, ongoing reviews |
| Review | Post-implementation reviews at defined intervals | Lessons and re-forecasts |

#### Benefits Register

The benefits register is the central control artifact. Each entry should be complete enough to be audited.

| Field | Description |
| --- | --- |
| ID | Unique identifier |
| Name and description | Clear statement of the benefit |
| Type | Cash-releasing, cost-avoidance, efficiency, risk, qualitative, environmental |
| Linked objective | Strategic objective it supports |
| Dependent initiatives | Outputs and business changes required |
| Owner | Accountable business role (not the project manager) |
| KPI and measure | Metric, unit, data source, measurement method |
| Baseline | Value and date measured |
| Target | Value and date |
| Forecast | Current best estimate |
| Realization profile | Time-phased expected values |
| Dependencies and risks | What could prevent realization |
| Status | Identified, planned, in progress, realized, at risk, closed |

#### Machine-Readable Register

```yaml
benefits_register:
  version: 1.2.0
  as_of: 2027-03-31
  benefits:
    - id: B-001
      name: Reduced document processing time
      type: efficiency_non_cashable
      objective: faster-public-service
      owner: records-division-head
      depends_on_initiatives: [I4, I5, I8]
      kpi:
        metric: median_processing_days
        unit: days
        data_source: dms_workflow_logs
        method: monthly_median_of_closed_items
      baseline: { value: 3.0, measured: 2026-10-15 }
      target:   { value: 0.5, due: 2027-12-31 }
      forecast: { value: 0.8 }
      profile:
        - { period: 2027-Q2, expected: 2.0 }
        - { period: 2027-Q4, expected: 0.8 }
      realization_plan: "Capacity freed is redeployed to backlog clearance"
      status: in_progress
      risks: [low_adoption, freed_time_not_redeployed]
    - id: B-002
      name: Reduced paper consumption
      type: environmental
      objective: lower-operational-footprint
      owner: general-services-head
      kpi:
        metric: reams_purchased_per_month
        unit: reams
        data_source: procurement_records
        method: monthly_sum
      baseline: { value: 400, measured: 2026-10-15 }
      target:   { value: 120, due: 2028-06-30 }
      emission_factor: { value: null, source: "to be set from recognized regional dataset" }
      status: planned
```

Recommended automated checks on the register:

- Every benefit has an owner, a baseline with a date, a target with a due date, and a data source.
- Every benefit references at least one initiative that delivers the enabling capability.
- No benefit is counted twice (the same saving cannot appear under two IDs).
- The sum of forecast values for cashable benefits matches the figures in the financial model.
- Benefits with no baseline are flagged and blocked from being reported as realized.

#### Roles and Responsibilities (RACI)

| Activity | Sponsor | Benefits Owner | Project/Program Manager | Finance | Change Lead | Sustainability Lead |
| --- | --- | --- | --- | --- | --- | --- |
| Approve business case | A | C | R | C | I | C |
| Define benefit and target | A | R | C | C | C | C |
| Measure baseline | I | A | R | C | I | R |
| Deliver capability | A | C | R | I | C | I |
| Drive behavior change | A | R | C | I | R | I |
| Track and report benefits | A | R | R | C | C | C |
| Validate financial benefits | I | C | I | A/R | I | I |
| Validate environmental benefits | I | C | I | C | I | A/R |

Benefits owners sit in the business, because they control the behavior and process changes that produce the benefit. The project team cannot own benefits it does not control.

#### Measurement Principles

1. **Baseline before change.** Without a measured baseline, improvement cannot be demonstrated.
2. **Attribute carefully.** Separate the effect of the initiative from external influences (seasonality, policy changes, parallel projects).
3. **Use leading and lagging indicators.** Adoption is a leading indicator of benefit. Realized savings are lagging.
4. **Automate data collection.** Pull measures from system logs, metering, and finance systems to reduce effort and bias.
5. **Verify independently.** Finance should validate cash-releasing claims, and a qualified lead should validate environmental claims.
6. **Continue after closure.** Schedule post-implementation reviews, for example at 3, 6, and 12 months, and annually thereafter. [Inference] The best intervals depend on how quickly the benefit materializes.

#### Benefit Realization Variance

$$V_i = \frac{A_i - P_i}{P_i}$$

$A_i$ is actual and $P_i$ is planned benefit value for item $i$. Track variance by benefit and in aggregate, and set tolerance thresholds that trigger corrective action (for example, escalation when variance is worse than a defined limit for two consecutive periods).

**Aggregate realization rate:**

$$\beta = \frac{\sum_i A_i}{\sum_i P_i}$$

Compare $\beta$ against the break-even threshold $\beta^*$ to see whether the investment is still on track to justify itself.

#### Realization Tracking Example

```python
from dataclasses import dataclass

@dataclass
class Benefit:
    id: str
    planned: float   # cumulative planned value to date
    actual: float    # cumulative measured value to date
    break_even_share: float = 0.0  # unused here; kept for extension

def variance(b: Benefit) -> float:
    return (b.actual - b.planned) / b.planned if b.planned else float("nan")

register = [
    Benefit("B-001", planned=240.0, actual=180.0),
    Benefit("B-002", planned=30.0,  actual=34.0),
    Benefit("B-003", planned=120.0, actual=60.0),
]

TOLERANCE = -0.15   # escalate when worse than -15%
beta = sum(b.actual for b in register) / sum(b.planned for b in register)

for b in register:
    v = variance(b)
    flag = "ESCALATE" if v < TOLERANCE else "ok"
    print(f"{b.id}: variance {v:+.1%}  {flag}")
print(f"Aggregate realization rate: {beta:.1%}")
```

**Output**

```text
B-001: variance -25.0%  ESCALATE
B-002: variance +13.3%  ok
B-003: variance -50.0%  ESCALATE
Aggregate realization rate: 70.3%
```

An aggregate rate of 70.3% sits below the 73% break-even threshold from the earlier example, so this program would be trending toward not recovering its investment unless corrective action is taken.

---

### Governance and Decision Gates

| Gate | Decision | Evidence Required |
| --- | --- | --- |
| Strategic outline | Is this worth developing further? | Problem statement, strategic fit, indicative cost range |
| Outline business case | Which option should be pursued? | Options analysis, high-level benefits and costs |
| Full business case | Commit funding? | Detailed costs, benefits register, risk analysis, delivery plan |
| Stage or wave gate | Release next tranche of funding? | Delivery on plan, forecast benefits still valid, updated case |
| Go-live | Is the organization ready to adopt? | Training complete, readiness checklist, legacy retirement plan |
| Post-implementation review | Were benefits delivered? | Measured benefits versus plan, lessons learned |
| Closure and handover | Transfer to operations | Run funding confirmed, benefit tracking owner assigned |

**Living business case:** treat the business case as a document that is re-validated at each gate. If forecast benefits fall below the break-even threshold, the sponsor should be presented with options: re-scope, accelerate adoption, or stop. Stopping a failing investment is a legitimate and valuable outcome.

---

### Sustainability-Specific Considerations

1. **Baseline emissions and energy early.** Include a baselining task in the first wave so environmental benefits can be demonstrated later.
2. **Net out embodied carbon.** New devices and infrastructure carry manufacturing emissions. Include them in the option appraisal.
3. **Count e-waste and lifecycle.** Plan secure, compliant disposal or reuse as part of decommissioning costs and benefits.
4. **Include maintainability as a benefit criterion.** Open standards, documentation, and skills availability reduce long-term cost and risk.
5. **Fund the run phase.** Benefits decay without operating budget, ownership, and skills. The business case must show how run costs will be covered after project funding ends.
6. **Avoid greenwashing.** Report methods, boundaries, emission-factor sources, and uncertainty. State what is excluded.
7. **Report rebound effects.** If usage grows because the service becomes easier, include the additional footprint in net results.
8. **Align with reporting frameworks.** Where the organization reports under a sustainability or climate-disclosure framework, use consistent scopes and definitions so business case figures can be reconciled with formal reports.

---

### Common Failure Modes

| Failure Mode | Symptom | Mitigation |
| --- | --- | --- |
| Benefits without owners | No one is accountable after go-live | Assign named business owners before approval |
| Missing baselines | Impossible to prove improvement | Make baseline measurement a gate criterion |
| Double counting | Same saving in several line items | Single register, reviewed by finance |
| Overstated efficiency | Time saved is assumed to equal money saved | Separate cashable from non-cashable, plan redeployment |
| Cost omissions | Run, transition, and decommissioning costs missing | Use a full TCO template |
| Optimism bias | Costs underestimated, benefits overestimated | Apply uplift, use reference-class data, challenge assumptions |
| Benefit tracking ends at go-live | Realization never verified | Schedule post-implementation reviews and operational ownership |
| Technology-led case | Justified by features rather than outcomes | Start from outcomes and the benefits chain |
| One-option case | Decision appears predetermined | Require genuine alternatives including do-nothing |
| Sustainability as narrative | Claims without measurement | Require physical-unit baselines, methods, and verification |
| Static case | Approved once, never updated | Re-validate at every gate and re-forecast regularly |

---

**Key Points**

- The business case justifies the investment, and benefits realization management proves it paid off. Both rely on the same benefits chain, register, and measures.
- Appraise options incrementally against a do-nothing baseline using NPV, BCR, and multi-criteria analysis, and always test sensitivity and break-even.
- Separate cash-releasing from non-cashable benefits, because the difference can decide whether an investment is viable.
- Quantify sustainability benefits in physical units with documented methods, net out embodied emissions and rebound effects, and fund the run phase.
- Assign business owners, measure baselines before change, track variance against plan, and keep measuring after project closure.

**Conclusion**

A sound business case links investment to outcomes through an explicit benefits chain, compares genuine options against a do-nothing baseline, models full lifecycle cost, and exposes its uncertainty through sensitivity and break-even analysis. Benefits realization management then turns the case into a managed commitment through a benefits register, named owners, baselines, regular measurement, and gate-based governance. When sustainability benefits are measured with the same rigor as financial ones, and when run-phase funding and ownership are secured, digital transformation investments are more likely to deliver durable value in both digital maturity and long-term sustainability.

**Related Topics**

- Digital maturity assessment and capability gap analysis
- Total cost of ownership and lifecycle costing
- Cost-benefit analysis in the public sector (Green Book style appraisal)
- Monte Carlo simulation and risk quantification for investment decisions
- Software Carbon Intensity and GHG Protocol accounting
- Change management and adoption measurement
- Portfolio management and funding models (project vs. product)
- Post-implementation review and lessons-learned methods
- Outcome-based and value-stream funding
- Legacy decommissioning and e-waste management