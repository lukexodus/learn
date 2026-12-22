## Margins and Design Reserves


### Overview

A **margin** is the difference between a system's capability and the demand placed on it, expressed so that it can be tracked and managed. A **design reserve** (also called contingency, growth allowance, or management reserve, depending on the organization) is a deliberately held quantity of a resource that is not yet allocated to any specific item, kept to absorb estimate growth, requirement changes, and unforeseen problems. Together they protect a design against the fact that early numbers are estimates, that requirements evolve, and that integration reveals interactions no one predicted.

In Systems Architecture & Design for robotics and automation, margins and reserves apply to physical resources (mass, power, energy, thermal headroom, torque, speed, payload), timing resources (latency, control-loop phase margin, processor utilization, bandwidth), structural and reliability quantities (safety factors, stress margins, derating), functional performance (accuracy, reach, throughput), and programmatic resources (schedule and cost).

**Key Points**

- Margin is a *managed quantity*: it is defined against a stated requirement, sized from the uncertainty of the underlying estimate, consumed according to a policy, and tracked over the program.
- Margin, safety factor, derating, and reserve are related but distinct concepts. Mixing them up leads to double counting or to gaps in protection.
- Excess margin is not free: it costs mass, power, cost, and schedule, and can mask a design that is not converging. Insufficient margin converts small estimate errors into failures or redesign.
- Specific margin percentages, safety factors, and derating values are set by organizational policy, industry practice, and applicable standards; the numbers used below are illustrative and must be replaced by values from the governing source.

---

### Terminology and Relationships

| Term | Meaning | Typical owner |
| --- | --- | --- |
| Requirement (limit) | Maximum or minimum value the system must satisfy | System engineering |
| Allocation | Portion of the limit assigned to a subsystem or item | Subsystem lead |
| Current best estimate (CBE) | Best available value for an item at a given time | Item owner |
| Maximum expected value (MEV) | CBE plus item-level growth allowance | Item owner, reviewed by systems |
| Contingency / growth allowance | Item-level reserve reflecting estimate uncertainty | Item owner |
| System margin | Reserve held above the sum of MEVs against unknown unknowns and requirement growth | Program or chief engineer |
| Design margin | Capability above the requirement built into a design (for example a stronger motor than strictly needed) | Design engineer |
| Safety factor | Ratio of capacity to expected load, covering uncertainty in load, material, and analysis | Structural or component engineer |
| Derating | Operating a component below its rated limit to improve life and reliability | Reliability engineer |
| Management reserve | Cost or schedule held at program level, outside baseline allocations | Program manager |

Terminology differs between organizations and standards. For example, some programs call item-level growth "contingency" and system-level reserve "margin," while others reverse or merge these terms. A project should define its terms in a margin policy document and use them consistently.

#### Core Formulas

For an upper-limited resource (mass, power, latency, utilization):

$$\text{Margin} = \text{Limit} - \sum_i \text{MEV}_i, \qquad
\text{Margin}_{\%} = \frac{\text{Limit} - \sum_i \text{MEV}_i}{\text{Limit}} \times 100$$



$$\text{MEV}_i = \text{CBE}_i \, (1 + g_i)$$

where $g_i$ is the growth fraction for item $i$.

For a lower-limited quantity (minimum torque, minimum accuracy, minimum battery capacity), margin is measured on the capability side:

$$\text{Margin}_{\%} = \frac{\text{Capability} - \text{Requirement}}{\text{Requirement}} \times 100$$

The two forms use different denominators. State which convention is in use, since a "20% margin" means different things depending on whether it is relative to the limit or to the requirement.

**Example**

A joint must deliver a required output torque of 40 N·m, and the selected actuator provides 52 N·m continuous:

$$\text{Margin}_{\%} = \frac{52 - 40}{40} \times 100 = 30\%$$

If the same actuator provides 52 N·m against a maximum requirement that later grows to 48 N·m (payload increase), the margin drops to $(52-48)/48 = 8.3\%$. This illustrates how requirement growth, not just estimate error, erodes margin.

---

### Sources of Uncertainty That Margin Must Cover

```mermaid
flowchart TD
    U["Total uncertainty to be covered"] --> A["Estimate uncertainty: immature mass, power, timing values"]
    U --> B["Model uncertainty: simplified physics, unvalidated models"]
    U --> C["Parameter variation: tolerances, manufacturing spread, aging"]
    U --> D["Environmental and operational variation: temperature, payload, terrain"]
    U --> E["Requirement growth: scope added after baseline"]
    U --> F["Integration effects: coupling, interference, unmodeled interactions"]
    U --> G["Unknown unknowns"]
    A --> H["Item-level growth allowance"]
    B --> H
    C --> I["Tolerance stack-up and derating"]
    D --> J["Worst-case scenario or percentile design"]
    E --> K["System margin and reserve"]
    F --> K
    G --> K
```

Different uncertainty sources call for different mechanisms. Estimate maturity is covered by item-level growth allowances, parameter variation by tolerance analysis and derating, environmental variation by scenario definition, and requirement growth and unknown unknowns by system-level reserve. Applying a single blanket percentage obscures which risk is being covered and encourages misuse.

---

### Maturity-Based Growth Allowances

Growth allowances should shrink as estimates are replaced by better evidence.

| Estimate maturity | Basis | Illustrative growth $g_i$ |
| --- | --- | --- |
| Concept | Analogy or parametric estimate | 20% to 30% |
| Preliminary design | Calculation or model | 10% to 20% |
| Detailed design | CAD, schematic, vendor datasheet | 5% to 10% |
| Off-the-shelf, datasheet only | Vendor specification | 3% to 8%, verify by measurement |
| Measured on hardware | Weighed, metered, or timed | Measurement uncertainty only |

[Unverified: these ranges are illustrative conventions; use the values from your organization's policy or the governing standard.]

**Example**

A mobile manipulator's mass roll-up with a 45 kg limit:

| Item | CBE (kg) | Maturity | $g_i$ | MEV (kg) |
| --- | --- | --- | --- | --- |
| Chassis and drivetrain | 12.00 | Detailed | 10% | 13.20 |
| Battery pack | 8.00 | Datasheet | 5% | 8.40 |
| Arm | 6.50 | Preliminary | 15% | 7.48 |
| Compute and enclosure | 1.80 | Datasheet | 5% | 1.89 |
| Sensors | 1.40 | Datasheet | 5% | 1.47 |
| Cabling and fasteners | 1.50 | Concept | 25% | 1.88 |
| Payload | 5.00 | Requirement | 0% | 5.00 |
| **Total** | **36.20** |  |  | **39.32** |

$$\text{Margin}_{\%} = \frac{45 - 39.32}{45} \times 100 = 12.6\%$$

The system margin of 12.6% remains after every item has already been inflated to its MEV, so it functions as reserve against everything not captured item by item.

---

### Statistical Treatment of Margin

Adding worst-case growth to every item is conservative because it is unlikely that all items grow to their maximum simultaneously. When item uncertainties are independent, a root-sum-square (RSS) combination gives a less conservative estimate of total uncertainty than a straight sum.

For item $i$ with uncertainty half-range $\delta_i$ (roughly a bounding value):

$$\delta_{sum} = \sum_i \delta_i, \qquad
\delta_{RSS} = \sqrt{\sum_i \delta_i^{2}}$$

The sum treats all errors as perfectly aligned; RSS assumes independence. Real projects are usually between the two, because growth is often correlated (a common cause such as a requirement change or a shared estimating bias pushes many items the same way). RSS is therefore optimistic when correlation is present.

**Example**

Four items each with a growth allowance of 1.0 kg:

$$\delta_{sum} = 4.0\ \text{kg}, \qquad \delta_{RSS} = \sqrt{4 \times 1.0^2} = 2.0\ \text{kg}$$

The RSS reserve is half the linear-sum reserve. Whether the smaller value is defensible depends on how independent the estimate errors truly are.

For a more general treatment, Monte Carlo simulation samples each item from an assessed distribution and reports a percentile of the total, for example the mass not exceeded with 90% or 95% confidence.

```python
import numpy as np

rng = np.random.default_rng(seed=0)
N = 50000

# (low, mode, high) triangular distributions in kg (illustrative)
items = {
    "chassis":  (11.5, 12.0, 14.0),
    "battery":  (7.9, 8.0, 8.6),
    "arm":      (6.3, 6.5, 8.0),
    "compute":  (1.75, 1.8, 2.0),
    "sensors":  (1.35, 1.4, 1.6),
    "cabling":  (1.3, 1.5, 2.3),
    "payload":  (5.0, 5.0, 5.0),
}

total = np.zeros(N)
for lo, mode, hi in items.values():
    if hi > lo:
        total += rng.triangular(lo, mode, hi, N)
    else:
        total += lo

limit = 45.0
print("mean total:", total.mean().round(2), "kg")
print("P90 total:", np.percentile(total, 90).round(2), "kg")
print("P(total > limit):", (total > limit).mean().round(4))
```

This sketch treats inputs as independent. If growth is correlated, sample with a shared common-cause factor or a copula, otherwise the spread of the total will be understated. The triangular parameters are assumptions to be replaced with evidence-based ranges.

---

### Safety Factors, Derating, and Design Margin

These mechanisms cover different concerns from resource margin and should not be combined arbitrarily.

#### Safety Factor and Margin of Safety

A safety factor is the ratio of capacity to applied load:

$$SF = \frac{\text{Capacity}}{\text{Applied load}}$$

The **margin of safety** is commonly defined as:

$$MS = \frac{\text{Allowable}}{SF_{req} \cdot \text{Applied load}} - 1 \;\ge\; 0$$

where $SF_{req}$ is the required factor of safety from the governing standard or program policy. A non-negative $MS$ indicates the requirement is met. The required factor depends on failure mode (yield versus ultimate versus fatigue), consequence of failure, test verification, and applicable standards, so it should be taken from the governing source rather than assumed.

**Example**

A bracket has an allowable stress of 250 MPa, an applied stress of 100 MPa, and a required factor of 2.0 (illustrative):

$$MS = \frac{250}{2.0 \times 100} - 1 = 1.25 - 1 = 0.25$$

The margin of safety is +0.25, meaning the bracket satisfies the requirement with 25% additional capacity beyond the required factor.

#### Derating

Derating limits operating stress on a component relative to its rating to extend life and lower failure rate.

$$\text{Derating ratio} = \frac{\text{Operating value}}{\text{Rated value}}$$

Typical targets exist for electrical parts (voltage, current, power, junction temperature), motors (continuous versus peak torque, winding temperature), gearboxes (rated torque and life), and batteries (depth of discharge, discharge rate). Derating factors come from component manufacturers, reliability handbooks, and organizational standards, and should be applied per part class and application.

**Example**

A motor has a rated continuous torque of 2.0 N·m. A derating policy of 70% of continuous rating (illustrative) limits the design continuous torque to $0.70 \times 2.0 = 1.4$ N·m. Torque requirements above that would require a larger motor or gearing change, regardless of how the motor performs briefly in a bench test.

#### Avoiding Double Counting

A common error is to stack multiple conservative layers on the same uncertainty: a conservative load estimate, then a growth allowance on it, then a safety factor, then derating, then a system margin. Each layer should cover a *distinct* source of uncertainty, and the policy should state which layer covers which. Conversely, omitting a layer leaves a gap. Documenting the coverage map (see the table below) makes both problems visible.

| Uncertainty source | Covered by | Not covered by |
| --- | --- | --- |
| Item mass estimate immaturity | Item growth allowance | System margin (intended for other risks) |
| Material property scatter | Safety factor or design allowables | Growth allowance |
| Component life and wear-out | Derating | Safety factor |
| Requirement increase | System margin or management reserve | Item growth allowance |
| Model form error | Model validation and discrepancy allowance | Safety factor alone |

---

### Margins Across Resource Types

#### Mass and Power

Covered in the roll-up and growth-allowance sections above. Two additional points for power:

- **Peak versus average**: energy margin (battery capacity) is set against average consumption over a duty cycle, whereas peak power margin (converters, connectors, battery current) is set against coincident peaks. Both need margins, and they can be sized by different scenarios.
- **Capacity degradation**: usable battery energy declines with temperature, discharge rate, and aging, so end-of-life margin, not beginning-of-life margin, is the relevant one for long-lived systems.

$$E_{usable,EOL} = E_{nominal} \cdot k_{temp} \cdot k_{rate} \cdot k_{age}$$

where each $k \le 1$ comes from cell data and testing.

#### Latency and Timing

Latency margin compares the sum of worst-case stage latencies with the allowed limit:

$$\text{Margin}_{\%} = \frac{L_{limit} - \sum_s L_s^{worst}}{L_{limit}} \times 100$$

Time-critical margin should be based on tail or worst-case values, not means, and should account for jitter. For control loops, delay reduces phase margin approximately by $\omega_c \tau$ radians at crossover, so a delay margin can be derived from the phase margin available:

$$\tau_{max} \approx \frac{PM_{avail}}{\omega_c}$$

with $PM_{avail}$ in radians. This is a linear-analysis approximation valid near crossover for constant delay.

**Example**

A loop has a phase margin of 45° at a crossover of 100 rad/s. Converting: $45° = 0.785$ rad, so $\tau_{max} \approx 0.785/100 = 7.9$ ms of additional delay would drive the phase margin to zero in this approximation. A design allowance would keep the actual delay well below this value, since zero phase margin is the edge of instability.

#### Control Stability Margins

Classical stability margins quantify robustness to model error:

| Margin | Definition |
| --- | --- |
| Gain margin | Factor by which loop gain can increase before instability |
| Phase margin | Additional phase lag at gain crossover that would cause instability |
| Delay margin | Additional time delay tolerated before instability |
| Sensitivity peak $M_s = \lVert S \rVert_\infty$ | Maximum of the sensitivity function; smaller values indicate greater robustness |

Commonly used design targets (for example, phase margin in the range of roughly 30° to 60° and gain margin of a few dB or more) are conventions that trade robustness against response speed, and the appropriate values depend on model uncertainty and application. [Unverified: these ranges are widely quoted heuristics rather than universal requirements.]

#### Compute and Schedulability

Processor utilization margin is the headroom below a schedulability bound. For rate-monotonic scheduling with $n$ tasks, a sufficient bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

Margin below the bound covers WCET measurement uncertainty, cache and memory contention, and future feature growth. Measured maxima are lower bounds on true worst-case execution time, so a reserve on processor utilization is customary. Memory and bandwidth also need reserve, since fragmentation, peak buffering, and added sensors consume them over a product's life.

#### Thermal

Thermal margin is the difference between the maximum allowed temperature of a component and its predicted operating temperature under worst-case dissipation and ambient conditions:

$$\text{Thermal margin} = T_{max,allowed} - \left( T_{ambient,max} + P_{diss}\, R_{th} \right)$$

Steady-state lumped estimates are simplifications; transient loads, solar heating, enclosure sealing, and airflow degradation (clogged filters, fan failure) should be considered.

#### Performance and Accuracy

Functional margins apply to positioning accuracy, repeatability, reach, speed, and detection range. Accuracy budgets combine independent error sources, often by RSS:

$$\sigma_{total} = \sqrt{\sum_i \sigma_i^{2}}$$

The requirement is then compared against a multiple of $\sigma_{total}$ (for example $3\sigma$) chosen according to the acceptable violation probability. Systematic (bias) errors add linearly rather than in quadrature and should be budgeted separately.

**Example**

A manipulator's tip position error sources (1σ, in mm): encoder quantization 0.05, gear backlash 0.10, link deflection 0.15, calibration residual 0.12:

$$\sigma_{total} = \sqrt{0.05^2 + 0.10^2 + 0.15^2 + 0.12^2} = \sqrt{0.0025 + 0.0100 + 0.0225 + 0.0144} = \sqrt{0.0494} \approx 0.222\ \text{mm}$$

For a $3\sigma$ criterion this is about 0.67 mm. Against a 1.0 mm accuracy requirement, the margin is $(1.0 - 0.67)/1.0 \approx 33\%$, provided errors are independent, Gaussian, and unbiased, which should be checked.

#### Tolerance Stack-Up

Dimensional margin accounts for manufacturing variation. Worst-case and statistical stack-ups compare as:

$$T_{wc} = \sum_i t_i, \qquad T_{RSS} = \sqrt{\sum_i t_i^{2}}$$

Worst-case guarantees fit but is costly; statistical stacking accepts a small nonconformance probability and relies on process capability and independence.

#### Reliability and Redundancy

Reliability margin can be expressed as the difference between achieved and required reliability or as the degree of redundancy provided. Redundancy adds mass, power, and complexity, and only helps when failures are independent and detected, since common-cause failures defeat redundant channels.

#### Schedule and Cost

Schedule and cost reserves are held at program level. A commonly used approach sizes reserve from a probabilistic estimate, such as a percentile of a Monte Carlo schedule or cost model, rather than a flat percentage. The confidence level chosen for the reserve is a management decision. Reserve consumption should be tracked against milestones, with release authority defined.

---

### Margin Allocation and Ownership

Margin can be held at several levels.

| Level | Holder | Release authority |
| --- | --- | --- |
| Item growth allowance | Item owner | Decreases automatically as maturity improves |
| Subsystem reserve | Subsystem lead | Subsystem lead, reported to systems |
| System margin | Chief engineer or system engineer | Change control board |
| Program reserve (cost, schedule) | Program manager | Program governance |

Holding some reserve at higher levels prevents each team from quietly spending its own margin and allows the program to shift resources to where problems actually arise. It also creates an incentive problem: teams may hide their own padding. A transparent policy, where allowances are declared, justified by maturity, and reviewed, is more reliable than informal padding.

```mermaid
flowchart TD
    L["System limit"] --> A["Sum of item MEVs"]
    L --> M["System margin (held by systems engineering)"]
    A --> I1["Subsystem 1: CBE + growth"]
    A --> I2["Subsystem 2: CBE + growth"]
    A --> I3["Subsystem 3: CBE + growth"]
    M --> R["Released via change control when trigger conditions are met"]
    I1 --> T["Growth allowance shrinks as estimates mature"]
    I2 --> T
    I3 --> T
```

---

### Margin Tracking and Trigger Points

Margin is tracked as a time series across design reviews, and the trend is as informative as the current value.

| Phase | Typical evidence | Margin behavior |
| --- | --- | --- |
| Concept | Parametric, analogy | Largest reserve held |
| Preliminary design | Models and calculations | Item allowances reduced as models replace analogies |
| Detailed design | CAD, schematics, datasheets | Allowances reduced further |
| Build and integration | Measurements | Allowance approaches measurement uncertainty |
| Operations | Field data | Margin covers degradation and change |

**Trigger points** are predefined thresholds that initiate action. Examples include a system margin dropping below a defined fraction at a milestone, a margin decreasing over consecutive reviews, or a single item consuming more than a set share of the reserve. Actions include a trade study, a descope, a requirements review, or an allocation change.

```python
from dataclasses import dataclass, field
from typing import List

@dataclass
class MarginRecord:
    review: str
    limit: float
    sum_mev: float

    @property
    def margin_pct(self) -> float:
        return (self.limit - self.sum_mev) / self.limit * 100.0

@dataclass
class MarginTracker:
    name: str
    min_margin_pct: float                 # policy trigger for this phase
    history: List[MarginRecord] = field(default_factory=list)

    def add(self, rec: MarginRecord):
        self.history.append(rec)

    def status(self):
        if not self.history:
            return "no data"
        cur = self.history[-1].margin_pct
        trend = None
        if len(self.history) >= 2:
            trend = cur - self.history[-2].margin_pct
        flags = []
        if cur < self.min_margin_pct:
            flags.append("BELOW POLICY THRESHOLD")
        if trend is not None and trend < 0:
            flags.append("MARGIN DECREASING")
        return {"current_pct": round(cur, 1),
                "trend_pct_points": None if trend is None else round(trend, 1),
                "flags": flags}

t = MarginTracker("mass", min_margin_pct=10.0)
t.add(MarginRecord("PDR", 45.0, 38.0))
t.add(MarginRecord("CDR", 45.0, 39.3))
print(t.status())
```

The threshold and trend logic are simple policy checks; the appropriate thresholds by phase come from the program's margin policy.

---

### Margin and Coupled Budgets

Margins interact because the underlying resources are coupled. Adding mass to recover a structural margin can reduce power margin through higher actuator load and battery size; adding compute headroom raises power and thermal load; adding redundancy raises mass, power, and cost. A change that improves one margin should trigger re-evaluation of the others.

**Example**

A design team raises compute headroom by moving to a faster module. Power increases by 15 W in the active mode. At a duty-averaged rate of 12 W over an 8 h shift with $\text{DoD}\cdot\eta_{pack} = 0.76$:

$$\Delta E_{battery} = \frac{12 \times 8}{0.76} = 126.3\ \text{Wh}$$

At an assumed 150 Wh/kg pack-level specific energy, that adds about 0.84 kg of battery, which uses part of the mass margin and slightly raises drive power. The processor margin gain therefore has a measurable cost in the mass and energy margins, which should be accounted for in the same trade.

---

### Trade Study Considerations

Margin choices themselves are subject to trade studies.

- **Cost of margin**: each additional unit of margin costs mass, power, money, or schedule. The marginal benefit falls as margin grows, because the probability of the covered event being the binding one declines.
- **Cost of insufficient margin**: late-stage redesign, failed verification, field failures, or safety violations. These costs usually grow sharply the later they occur.
- **Value of information**: measuring or prototyping a high-uncertainty item can allow its growth allowance to be reduced, releasing margin at lower cost than carrying the allowance. This is where sensitivity analysis identifies which items are worth reducing uncertainty on.
- **Asymmetric consequences**: safety-critical functions justify higher margins than convenience functions, and the policy should differentiate by criticality.
- **Requirements pressure**: margins are often eroded by requirement growth. A change-control process that requires an assessment of margin impact before accepting new requirements protects the reserve.

```python
import numpy as np

def expected_total_cost(margin_pct, cost_per_pct=1.0, failure_cost=100.0,
                        sigma_pct=8.0, mean_shortfall_pct=0.0):
    """Illustrative: expected cost = cost of carrying margin
    + failure_cost * P(demand growth exceeds margin), with growth ~ Normal."""
    from math import erf, sqrt
    z = (margin_pct - mean_shortfall_pct) / sigma_pct
    p_exceed = 0.5 * (1 - erf(z / sqrt(2)))
    return cost_per_pct * margin_pct + failure_cost * p_exceed

margins = np.arange(0, 41, 2.0)
costs = [expected_total_cost(m) for m in margins]
best = margins[int(np.argmin(costs))]
print("Illustrative cost-minimizing margin (%):", best)
```

This toy model assumes normally distributed demand growth and a linear carrying cost; it illustrates the shape of the trade rather than providing a recommended margin, and real distributions are typically skewed with heavier upper tails.

---

### Margin Policy Template

| Element | Content |
| --- | --- |
| Scope | Resources and quantities covered (mass, power, latency, compute, thermal, accuracy, structural, schedule, cost) |
| Definitions | Terms, formulas, and denominators used |
| Maturity classes | Criteria for assigning estimate maturity |
| Growth allowances | Allowance by maturity class and resource, with source |
| System margin | Required levels by program phase |
| Safety factors and derating | Values by failure mode and part class, referencing governing standards |
| Ownership | Holder and release authority at each level |
| Tracking | Cadence, metrics, and trend reporting |
| Trigger points | Thresholds and required actions |
| Change control | Margin impact assessment for requirement or design changes |
| Verification | How estimates are replaced by measurements |

---

### Common Pitfalls

- **Ambiguous definitions**: "20% margin" measured against different denominators or with different terminology across teams.
- **Blanket percentage**: one margin figure for all items regardless of maturity or uncertainty source.
- **Double counting**: stacking conservative estimates, growth allowance, safety factor, derating, and system margin on the same uncertainty.
- **Gaps in coverage**: assuming a safety factor covers wear-out or that item growth covers requirement growth.
- **Silent consumption**: using margin without logging or approval until none remains at integration.
- **Padding as concealment**: teams hiding private reserves, which distorts system-level decisions.
- **Assuming independence**: using RSS when errors are correlated, which understates required reserve.
- **Mean-based timing margin**: computing latency margin from averages rather than tail or worst-case values.
- **Beginning-of-life margins**: ignoring battery aging, wear, and degradation over the service life.
- **Margin as verification**: treating positive margin on paper as proof that the requirement is met.
- **Ignoring coupling**: recovering one margin at the expense of another without re-evaluation.
- **Excess margin without cost awareness**: over-designing, which raises mass, power, and cost and can hide a design that is not converging.
- **Erosion through requirement creep**: accepting scope changes without assessing margin impact.
- **Stale growth allowances**: not reducing allowances as measurements arrive, which wastes capacity that could be released.

---

### Documentation Template

1. Requirement and source for each margined quantity.
2. Margin definition, formula, and denominator convention.
3. Allocation hierarchy and ownership.
4. Item CBE, growth allowance, MEV, maturity class, and basis of estimate.
5. Statistical method used to combine uncertainties, with independence assumptions stated.
6. Safety factors, derating, and design allowables with governing references.
7. Coverage map showing which layer covers which uncertainty source.
8. Current margins, trend across reviews, and policy thresholds.
9. Trigger points and the actions they initiate.
10. Verification plan, measured values, and measurement uncertainty.
11. Coupled-budget impacts of margin changes.
12. Change-control log of margin consumption and releases.

---

### Related Topics

- Mass, Power, Latency and Compute Budgets
- Sensitivity and Uncertainty Analysis
- Design Space Exploration
- Decision Analysis and Multi Criteria Methods
- Make versus Buy Analysis
- Tolerance Analysis and Statistical Tolerancing
- Derating and Reliability Engineering
- Control Stability and Robustness Margins
- Real-Time Scheduling and Worst-Case Execution Time Analysis
- Requirements Management and Change Control