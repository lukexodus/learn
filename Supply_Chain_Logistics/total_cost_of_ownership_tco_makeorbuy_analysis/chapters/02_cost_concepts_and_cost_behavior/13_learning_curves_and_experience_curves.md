## Learning Curves and Experience Curves

### Overview

Learning curves and experience curves describe how per-unit cost declines as cumulative production or activity volume grows, driven not by scale at a point in time (Item "Economies of Scale and Scope") but by accumulated experience over time. This distinction matters for TCO forecasting of any option involving repeated production, development iterations, or operational tasks, since a naive model using a constant per-unit cost across an entire multi-year horizon will systematically overstate early costs relative to later ones — or, if calibrated to early costs, understate the efficiency gains realized later.

### Definitions

**Learning Curve**: A mathematical relationship describing how the time or labor cost required to complete a repetitive task decreases as cumulative output of that task increases, driven primarily by direct labor efficiency gains (workers becoming faster and more skilled through repetition).

**Experience Curve**: A broader concept than the learning curve, describing how *total* cost per unit (not just labor cost) declines with cumulative production, incorporating learning-curve labor effects alongside other cumulative-experience-driven efficiencies such as process improvements, better tooling, supply chain optimization, and organizational knowledge accumulation.

### The Learning Curve Formula

The most common formulation is the power-law (Wright's Law / cumulative average) model:

$$Y_x = Y_1 \times x^{b}$$

Where:

- $Y_x$ = cost (or time) required for the $x$-th unit
- $Y_1$ = cost (or time) required for the first unit
- $x$ = cumulative unit number
- $b = \frac{\ln(\text{learning rate})}{\ln(2)}$, a negative exponent derived from the learning rate

**Learning Rate**: Typically expressed as a percentage representing the proportion of prior cost retained each time cumulative volume doubles. An "80% learning curve" means that each doubling of cumulative volume reduces the per-unit cost to 80% of its value before the doubling (i.e., a 20% reduction per doubling).

### Worked Numerical Example

Given an 80% learning curve and a first-unit cost of 100 hours:

| Cumulative Units | Cost per Unit (hours) | Cumulative Doublings |
| --- | --- | --- |
| 1 | 100.0 | — |
| 2 | 80.0 | 1st doubling |
| 4 | 64.0 | 2nd doubling |
| 8 | 51.2 | 3rd doubling |
| 16 | 41.0 | 4th doubling |

Each doubling of cumulative output multiplies the per-unit cost by the learning rate (0.80 in this example), producing a rapidly diminishing but never-zero cost floor.

### Distinguishing Learning Curve from Experience Curve

|  | Learning Curve | Experience Curve |
| --- | --- | --- |
| Scope | Direct labor time/cost specifically | Total unit cost (labor, materials, overhead, process) |
| Primary mechanism | Worker skill and speed improvement through repetition | Learning-curve effects plus process, tooling, and supply-chain improvements |
| Typical application | Manufacturing labor-hours, repetitive task time estimation | Strategic cost forecasting, pricing strategy, competitive cost positioning |

### Relevance to TCO Forecasting

#### 1. In-House Development Cost Projection

When an organization builds a system in-house, early development and configuration tasks (e.g., initial module builds, deployment setup) often cost more per unit of output than later, similar tasks, as the team gains familiarity with the codebase, tooling, and domain. A TCO model using a flat average cost per feature/module across the entire build risks overstating later-phase costs if calibrated to early-phase actuals, or understating early costs if calibrated to a mature-team run rate.

#### 2. Vendor Cost Structure Implications

A vendor's ability to price competitively (connecting to the scale economics in Item "Economies of Scale and Scope") is often reinforced by experience-curve effects accumulated across many prior implementations for other customers — the vendor has already moved down its experience curve for common configuration and deployment tasks, while an organization building an equivalent capability in-house starts at the top of its own curve.

#### 3. Multi-Phase or Multi-Site Rollout Planning

For organizations deploying a system across multiple departments, sites, or phases, the learning curve predicts that later rollout phases will cost less per unit (per site, per department) than the first phase, since organizational learning accumulates. TCO models for phased rollouts should apply a declining per-phase cost rather than a flat average, to avoid overstating total rollout cost.

### Limitations of Learning Curve Application

1. **Task repetitiveness assumption**: Learning curves apply most reliably to genuinely repetitive tasks; highly novel or one-off tasks show weaker or unpredictable learning effects
2. **Plateau effect**: Learning curve improvement typically flattens after sufficient cumulative volume, approaching a cost floor rather than continuing to decline indefinitely, as modeled by the mathematical asymptote of the power-law formula
3. **Staff turnover risk**: Accumulated learning is embodied in specific personnel; significant staff turnover can reset some portion of the learning curve's accumulated gains
4. **Data requirement**: Applying a specific learning rate requires either historical data from comparable prior tasks or an industry-benchmark learning rate, both of which introduce estimation uncertainty

[Unverified] The applicability and typical learning-rate ranges (often cited as 70-90% across various manufacturing and technical contexts) vary significantly by task type and industry; a specific learning rate should be validated against the organization's own historical data where available rather than assumed from general benchmarks.

### Illustrative Diagram: Learning Curve Cost Decline (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Per-Unit Cost vs. Cumulative Volume: 80% Learning Curve (svg_diagram)</text>
<line x1="70" y1="340" x2="600" y2="340" stroke="#333" stroke-width="2" />
<line x1="70" y1="340" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="335" y="375" text-anchor="middle" font-size="13" fill="#333">Cumulative Units Produced</text>
<text x="30" y="195" text-anchor="middle" font-size="13" fill="#333" transform="rotate(-90 30 195)">Cost per Unit</text>
<path d="M 90 80 Q 150 200 250 260 Q 350 295 450 310 Q 520 318 590 322" stroke="#0891b2" stroke-width="3" fill="none" />
<circle cx="90" cy="80" r="4" fill="#0891b2" />
<text x="95" y="70" font-size="10" fill="#666">Unit 1: 100 hrs</text>
<circle cx="250" cy="260" r="4" fill="#0891b2" />
<text x="255" y="250" font-size="10" fill="#666">Unit 8: 51.2 hrs</text>
<circle cx="450" cy="310" r="4" fill="#0891b2" />
<text x="455" y="300" font-size="10" fill="#666">Unit 32: ~26 hrs</text>
</svg>

**Example**

An organization plans a phased in-house rollout of a document management system across 8 department sites, with the first site's implementation estimated at 400 person-hours based on a pilot.

Applying an assumed 85% learning curve (a moderate rate for configuration-heavy, semi-repetitive technical rollout work) [Inference — the specific rate should be validated against the organization's own historical rollout data rather than assumed], the cumulative-average cost formula projects that hours per site decline as cumulative sites double: site 2 might require roughly 340 hours, site 4 roughly 289 hours, and site 8 roughly 246 hours, rather than a flat 400 hours per site. A TCO model using a flat 400-hour estimate for all 8 sites would substantially overstate total rollout labor cost — the learning-curve-adjusted total across 8 sites would be meaningfully lower than 8 × 400 hours, though the exact savings depend on the actual, empirically observed learning rate for this specific type of work.

**Key Points**

- The learning curve describes declining direct labor cost/time with cumulative repetition; the experience curve broadens this to total unit cost including process and tooling improvements
- Cost per unit declines by a consistent percentage (the learning rate) with each doubling of cumulative volume, following a power-law relationship, and approaches a floor rather than declining indefinitely
- Flat average-cost TCO models for repetitive in-house development or multi-phase rollouts risk materially overstating total cost by ignoring predictable cost decline across cumulative volume
- Vendor cost advantages in make-or-buy comparisons are partly explained by vendors having already moved further down their own experience curve across many prior implementations

**Related Topics**

- Economies of Scale and Scope
- Phased TCO Modeling for Multi-Stage Transitions
- Wright's Law and Power-Law Cost Forecasting Models
- Vendor Pricing Structures and Multi-Tenant Cost Amortization
- Staff Turnover Impact on Organizational Knowledge Retention
- Multi-Site Rollout Planning and Sequencing Strategy