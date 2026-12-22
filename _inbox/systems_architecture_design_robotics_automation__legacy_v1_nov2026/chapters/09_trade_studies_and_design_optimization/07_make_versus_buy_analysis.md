## Make versus Buy Analysis


### Overview

Make versus buy analysis (also called build versus buy, or sourcing analysis) is the structured comparison of developing a capability internally against acquiring it from an external supplier. The decision applies to hardware (actuators, gearboxes, sensors, compute modules, end-effectors), software (perception libraries, motion planners, fleet management, middleware), and services (integration, testing, certification, maintenance). A third option is often available and should be included: **hybrid** approaches such as buying a commercial base and customizing it, licensing with source access, co-development with a supplier, or open-source adoption with in-house support.

In Systems Architecture & Design for robotics and automation, typical make-versus-buy questions include:

- Custom joint actuator versus a commercial modular actuator.
- In-house motion planner versus a commercial or open-source planning library.
- Custom mobile base versus an off-the-shelf platform.
- Proprietary perception stack versus a vendor SDK.
- In-house safety controller versus a certified safety-rated component.
- Internal integration versus contracted system integration.

**Key Points**

- The decision is a trade study over *total cost of ownership, risk, capability fit, and strategic value*, not a comparison of purchase price against development effort.
- Strategic criteria (does this capability differentiate the product or organization?) often outweigh cost, and should be assessed before detailed costing.
- Hard requirements (safety certification, interface compatibility, export or regulatory constraints, security) act as pass/fail screens, not weighted criteria.
- Most cost and schedule inputs are uncertain estimates, so results should be tested with sensitivity and uncertainty analysis.
- The decision is revisitable: supplier changes, volume growth, and technology maturity can flip the best choice.

---

### Decision Workflow

```mermaid
flowchart TD
    A["Define capability, requirements, and interfaces"] --> B["Assess strategic value: core or non-core?"]
    B --> C["Identify options: make, buy, hybrid, open source, co-develop"]
    C --> D["Screen hard constraints (pass/fail)"]
    D --> E["Estimate lifecycle costs per option"]
    E --> F["Assess risks and capability fit"]
    F --> G["Aggregate: cost model plus MCDA"]
    G --> H["Sensitivity and uncertainty analysis"]
    H --> I{"Decision robust?"}
    I -- "No" --> J["Refine estimates, add options, or gather data"]
    J --> E
    I -- "Yes" --> K["Decide, contract or plan, define exit triggers"]
```

---

### Strategic Assessment

Begin by classifying the capability, since this frames how much weight cost should receive.

| Factor | Favors making | Favors buying |
| --- | --- | --- |
| Competitive differentiation | Capability is a core differentiator or source of intellectual property | Capability is a commodity |
| Internal expertise | Team has deep, current expertise | Expertise is absent and slow to acquire |
| Market maturity | No suitable product exists | Multiple mature suppliers |
| Volume | High, stable volume amortizes development cost | Low or uncertain volume |
| Control need | Tight control over performance, roadmap, or data is essential | Standard performance is adequate |
| Time to market | Schedule allows development | Schedule is tight |
| Integration depth | Capability is tightly coupled to proprietary architecture | Well-defined standard interface exists |
| Supply security | Supplier risk is unacceptable | Multiple qualified sources exist |

A common framing separates **core competencies** (build and protect), **important but non-differentiating capabilities** (buy or partner with attention to lock-in), and **commodities** (buy). This is a heuristic; the classification itself is a judgment that should be documented and reviewed.

---

### Screening Hard Constraints

Apply these as pass/fail before scoring, because compensatory scoring would otherwise let cost advantages mask a disqualifying weakness:

- Safety and regulatory certification obligations (for example, whether a safety-rated component must carry a certification the organization cannot obtain itself).
- Mechanical, electrical, and software interface compatibility.
- Cybersecurity and data-handling requirements, including supply-chain provenance.
- Export-control, sanctions, or procurement-policy restrictions.
- Licensing terms incompatible with the product's distribution model (for example, copyleft obligations).
- Minimum supplier viability and support duration.

Certification and licensing conclusions depend on the applicable standards and legal terms, which should be verified with the relevant specialists rather than assumed.

---

### Lifecycle Cost Modeling

Compare options on **total cost of ownership (TCO)** over the planning horizon, not on acquisition cost alone.

#### Cost Elements

| Element | Make | Buy |
| --- | --- | --- |
| Non-recurring | Design, prototyping, tooling, test equipment, certification, software development | Evaluation, integration engineering, qualification testing, licensing setup, possible customization fees |
| Recurring | Materials, manufacturing labor, quality assurance | Unit price, subscription or per-seat or per-device royalties |
| Support | Internal maintenance staff, spares, documentation | Support contract, warranty, spares |
| Risk and contingency | Schedule overrun, redesign, yield loss | Price escalation, supplier failure, lead-time disruption, lock-in |
| Opportunity cost | Engineering capacity diverted from other work | Reduced control, reduced learning |
| End of life | Obsolescence management, redesign | Last-time buy, migration cost |

#### Net Present Value

Because costs occur at different times, discount them. For cost stream $C_t$ in year $t$ over horizon $T$ with discount rate $r$:

$$PV = \sum_{t=0}^{T} \frac{C_t}{(1 + r)^t}$$

The discount rate should be set by the organization's finance policy; results should be checked across a range of rates.

#### Unit Cost and Break-Even Volume

Let the make option have fixed cost $F_m$ and unit variable cost $v_m$, and the buy option have fixed cost $F_b$ and unit price $v_b$. Total cost for volume $Q$:

$$TC_m(Q) = F_m + v_m Q, \qquad TC_b(Q) = F_b + v_b Q$$

The break-even volume, when the options cost the same, is:

$$Q^{*} = \frac{F_m - F_b}{v_b - v_m}, \qquad \text{valid when } F_m > F_b \text{ and } v_b > v_m$$

Above $Q^{*}$ making is cheaper on this simple model; below it buying is cheaper. The model ignores time value, learning-curve effects, and risk.

**Example**

A team compares a custom joint actuator with a commercial modular actuator (all figures illustrative).

- Make: $F_m = \$400{,}000$ (design, tooling, qualification), $v_m = \$450$ per unit.
- Buy: $F_b = \$40{,}000$ (integration and qualification), $v_b = \$900$ per unit.

$$Q^{*} = \frac{400{,}000 - 40{,}000}{900 - 450} = \frac{360{,}000}{450} = 800 \text{ units}$$

Below about 800 units the commercial actuator is cheaper; above it the custom design is cheaper, before accounting for schedule, risk, and discounting. If forecast volume is uncertain (for example 300 to 2,000 units), the decision hinges on the volume forecast, and that input should be examined by sensitivity analysis.

#### Learning Curve

Unit cost for manufactured items often falls as cumulative volume grows. A standard model with learning rate $b$ gives unit cost for the $n$th unit:

$$c_n = c_1 \, n^{\log_2(\text{LR})}, \qquad \text{LR} \in (0,1]$$

where LR is the learning-curve ratio (for example 0.9 means cost falls 10% per doubling of cumulative volume). The applicable ratio is industry- and process-specific, and should come from historical data rather than a default assumption.

```python
import numpy as np

def present_value(cash_flows, rate):
    """cash_flows[t] is the cost in year t (t = 0 is now)."""
    t = np.arange(len(cash_flows))
    return float(np.sum(np.asarray(cash_flows) / (1.0 + rate) ** t))

def break_even_volume(Fm, vm, Fb, vb):
    if vb <= vm or Fm <= Fb:
        return None  # no crossover under this simple model
    return (Fm - Fb) / (vb - vm)

def tco_make(volume_per_year, years, dev_cost, unit_cost, support_per_year, rate):
    flows = [dev_cost + volume_per_year[0] * unit_cost]
    for y in range(1, years):
        flows.append(volume_per_year[y] * unit_cost + support_per_year)
    return present_value(flows, rate)

def tco_buy(volume_per_year, years, integ_cost, unit_price, support_per_year, rate):
    flows = [integ_cost + volume_per_year[0] * unit_price]
    for y in range(1, years):
        flows.append(volume_per_year[y] * unit_price + support_per_year)
    return present_value(flows, rate)

print(break_even_volume(400_000, 450, 40_000, 900))   # 800.0
```

The functions above encode a simplified cost structure; real models add escalation, yield, and contingency terms.

---

### Risk Assessment

| Risk category | Make | Buy |
| --- | --- | --- |
| Technical | Performance shortfall, immature design | Product does not meet edge-case requirements |
| Schedule | Development overrun | Lead-time volatility, allocation constraints |
| Supplier | Component sub-supplier failure | Supplier bankruptcy, acquisition, product discontinuation |
| Lock-in | Low (owned design) | Proprietary interfaces, data formats, licensing changes |
| Intellectual property | Owns IP; infringement risk in own design | Indemnification terms, license limits, IP leakage to supplier |
| Quality | Internal process maturity | Supplier process control, incoming inspection |
| Security | Owned code and review | Opaque firmware or binaries, supply-chain compromise |
| Regulatory | Own certification burden | Reliance on supplier certification and its scope |

Risk is commonly quantified as expected cost of risk events:

$$E[\text{Risk Cost}] = \sum_{k} p_k \, c_k$$

where $p_k$ is the estimated probability and $c_k$ the consequence cost of risk event $k$. These probabilities are usually subjective, so they should be recorded with their basis and varied in sensitivity tests.

**Mitigation options**

- **Dual sourcing** or qualified alternates for bought items.
- **Source-code escrow** or design-data escrow for critical vendor software or hardware.
- **Interface abstraction**, so a bought component can be replaced without redesigning neighbors.
- **Last-time-buy and obsolescence planning** for long-lived products.
- **Prototype or proof-of-concept** before committing to a full make program.
- **Contractual protections**: service levels, price caps, indemnification, continuity clauses.

---

### Multi-Criteria Evaluation

Cost is only one dimension. Use an MCDA method (weighted scoring, AHP, or TOPSIS) to combine cost with non-monetary criteria after hard-constraint screening.

| Criterion class | Example criteria |
| --- | --- |
| Cost | TCO, non-recurring cost, unit cost at forecast volume |
| Schedule | Time to first article, time to production |
| Performance | Fit to requirements, margin, upgrade path |
| Risk | Technical, supplier, lock-in, regulatory |
| Strategic | Differentiation, IP ownership, capability building |
| Operational | Maintainability, support quality, documentation |

**Example**

Weighted scoring on a 1 to 5 scale (5 = best) for a motion-planning capability, with weights elicited before scoring:

| Criterion | Weight | Make (in-house) | Buy (commercial) | Hybrid (open source + in-house extensions) |
| --- | --- | --- | --- | --- |
| Lifecycle cost | 0.25 | 2 | 3 | 4 |
| Time to market | 0.20 | 2 | 5 | 4 |
| Performance fit | 0.20 | 5 | 3 | 4 |
| Supplier and lock-in risk | 0.15 | 5 | 2 | 4 |
| Strategic value / IP | 0.20 | 5 | 2 | 3 |

Totals:

- Make: $0.25(2) + 0.20(2) + 0.20(5) + 0.15(5) + 0.20(5) = 0.50 + 0.40 + 1.00 + 0.75 + 1.00 = 3.65$
- Buy: $0.25(3) + 0.20(5) + 0.20(3) + 0.15(2) + 0.20(2) = 0.75 + 1.00 + 0.60 + 0.30 + 0.40 = 3.05$
- Hybrid: $0.25(4) + 0.20(4) + 0.20(4) + 0.15(4) + 0.20(3) = 1.00 + 0.80 + 0.80 + 0.60 + 0.60 = 3.80$

**Conclusion**

The hybrid ranks first, followed closely by make. The gap between hybrid and make (0.15 on a 5-point scale) is small relative to scoring uncertainty, so the ranking is not decisive on its own. The scores are illustrative, and the recommended next step is sensitivity analysis on the weights, particularly strategic value and time to market, which pull in opposite directions.

---

### Uncertainty and Sensitivity Analysis

Make-versus-buy inputs (development effort, volume, supplier price trajectory, failure probabilities) are uncertain. Test whether the decision survives plausible variation.

- **Break-even sensitivity**: vary forecast volume, development cost, and unit prices; report how $Q^{*}$ shifts.
- **Monte Carlo TCO**: sample uncertain inputs from assessed distributions and report the probability that each option has the lowest TCO.
- **Weight sensitivity**: find switch points for MCDA weights.
- **Scenario analysis**: evaluate under distinct futures, such as supplier price increase, supply disruption, or volume surge.

```python
import numpy as np

rng = np.random.default_rng(seed=0)
N = 20000

# Illustrative uncertain inputs (triangular: low, mode, high)
volume   = rng.triangular(300, 900, 2000, N)              # units
dev_cost = rng.triangular(300_000, 400_000, 700_000, N)   # make non-recurring, $
unit_m   = rng.triangular(400, 450, 550, N)               # make unit cost, $
integ    = rng.triangular(30_000, 40_000, 80_000, N)      # buy integration, $
unit_b   = rng.triangular(800, 900, 1100, N)              # buy unit price, $

tco_make = dev_cost + unit_m * volume
tco_buy  = integ + unit_b * volume

p_make_cheaper = (tco_make < tco_buy).mean()
print("P(make has lower TCO):", round(p_make_cheaper, 3))
print("Median TCO make / buy:", np.median(tco_make).round(0), np.median(tco_buy).round(0))
```

This sketch omits discounting, support cost, and risk terms, and treats the inputs as independent; correlations (for example, development overrun and unit-cost growth) would change the result. The distributions are assumptions to be replaced with evidence-based ranges.

---

### Hybrid and Partnership Models

| Model | Description | Considerations |
| --- | --- | --- |
| Buy and customize | Purchase a base product and adapt it | Check supplier permission and warranty effects; dependency on base product roadmap |
| Open-source adoption | Use community software with in-house maintenance | No license fee but nonzero support cost; license obligations; community health matters |
| Licensing with source access | Vendor provides source under license | Enables modification; adds maintenance responsibility |
| Co-development | Joint development with a supplier or partner | Shared cost and risk; requires clear IP and interface agreements |
| Contract manufacturing | Own design, outsourced production | Retains design IP; depends on manufacturer quality and capacity |
| Modular architecture | Buy commodity modules, build differentiating ones | Depends on stable interfaces between them |

Open-source components require review of license terms and of the health of the project (maintenance activity, security response) before adoption. These evaluations should be documented rather than assumed.

---

### Robotics-Specific Considerations

- **Safety-rated functions**: certified components (safety controllers, safety-rated sensors, emergency-stop hardware) shift certification effort to the supplier, but the integrator retains responsibility for the overall system safety case. Details depend on the applicable standards and jurisdiction.
- **Compute platforms**: buying modules speeds development, but thermal, power, and long-term availability constraints should be checked against the product lifecycle.
- **Perception and planning software**: commercial SDKs may accelerate delivery, but opaque behavior can complicate verification and debugging; assess access to logs, parameters, and failure information.
- **Middleware and interfaces**: standardized interfaces (for example, widely used robotics middleware and fieldbus protocols) lower switching cost and reduce lock-in.
- **Simulation and digital twin assets**: buying or reusing models affects the fidelity and validation evidence available for trade studies.
- **Long lifecycles**: industrial robots and automation cells often outlive component product lines, which raises the importance of obsolescence planning and support commitments.

---

### Contract and Supplier Evaluation

For buy and hybrid options, evaluate suppliers on:

| Dimension | Questions |
| --- | --- |
| Technical fit | Does documented performance meet requirements with margin, and is it verifiable through test data? |
| Quality and process | Certifications, defect history, change-control practices |
| Financial and organizational health | Viability over the product lifecycle |
| Support | Response times, documentation, field support, training |
| Roadmap | Alignment with product plans, deprecation policy |
| Commercial terms | Price structure, volume tiers, escalation caps, exclusivity |
| Legal | IP indemnification, liability limits, escrow, termination and transition assistance |

Perform incoming inspection or qualification testing on bought items rather than relying solely on datasheet values.

---

### Common Pitfalls

- **Comparing purchase price to development labor only**: omitting integration, qualification, support, obsolescence, and opportunity costs.
- **Underestimating development effort**: internal estimates commonly run optimistic; apply reference-class data and contingency.
- **Overestimating supplier fit**: assuming a product meets requirements from datasheets without testing, especially at edge conditions.
- **Ignoring lock-in**: selecting a proprietary interface without an exit plan or interface abstraction.
- **"Not invented here" bias**: preferring to build despite adequate commodity solutions.
- **"Shiny product" bias**: preferring to buy despite the capability being strategically differentiating.
- **Treating cost as compensatory against safety or compliance**: use pass/fail screening for hard requirements.
- **Static analysis**: not revisiting the decision when volume, supplier terms, or technology change.
- **Ignoring integration cost of bought items**: bought does not mean plug-and-play.
- **Single-point estimates**: presenting one TCO number without ranges or sensitivity analysis.
- **Undocumented rationale**: making it impossible to audit or revisit the decision later.

---

### Decision Record Template

1. Capability, requirements, interfaces, and decision owner.
2. Strategic classification (core, important, commodity) with rationale.
3. Options considered, including hybrid options, and any excluded with reasons.
4. Hard-constraint screening results.
5. Lifecycle cost model: assumptions, horizon, discount rate, volume forecast, sources.
6. Risk register for each option with probabilities, consequences, and mitigations.
7. MCDA criteria, weights (set before scoring), scores, and method.
8. Sensitivity and uncertainty results, including break-even and switch points.
9. Decision, contract or development plan, and exit or revisit triggers (for example, volume threshold, supplier change, requirement change).

---

### Related Topics

- Decision Analysis and Multi Criteria Methods
- Pugh Matrices and Weighted Scoring
- Analytic Hierarchy Process
- Sensitivity and Uncertainty Analysis
- Life Cycle Cost and Total Cost of Ownership Modeling
- Supplier Selection and Qualification
- Obsolescence and Supply Chain Risk Management
- Open Source Software Licensing and Governance
- Interface Standardization and Modular Architecture
- Technology Readiness Levels and Risk-Informed Selection