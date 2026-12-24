## Gap Analysis and Target State Definition


### Overview

**Gap analysis** is a structured comparison between an organization's **current state** (the as-is baseline, established through assessment and evidence) and its **target state** (the to-be position needed to achieve strategic objectives). The difference between the two, the **gap**, becomes the input for prioritization, investment decisions, and roadmap planning.

In digital maturity work, gap analysis converts raw assessment scores into action. A maturity score of 2 out of 5 on Data says nothing about whether that is acceptable. It only becomes meaningful once a defined target (for example 4 out of 5 within 24 months) shows how far the organization must travel and how urgent the journey is.

**Key Points**

- A gap is only as valid as its two endpoints. An unreliable baseline or a vague target produces a misleading gap.
- Targets should be **fit-for-purpose**. Not every capability needs to reach the highest maturity level, and over-investment is itself a form of waste.
- Gap size alone does not determine priority. Criticality, urgency, effort, dependencies, and risk all matter.
- A target state is a decision, made by leadership against strategy. It is not a number to be derived mechanically from benchmarks.
- Gap analysis is iterative. Targets, baselines, and priorities should be revisited when strategy, technology, or regulation changes.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| Current state (baseline) | Evidence-based description of present capabilities, performance, and maturity |
| Target state | Specified future capability, performance, or maturity level, with a time horizon |
| Gap | The measurable difference between target and current state |
| Shortfall (positive gap) | Current state is below target; investment or change is needed |
| Surplus (negative gap) | Current state exceeds target; possible over-investment or a signal to re-examine the target |
| Threshold target | Minimum acceptable level (a "floor") |
| Aspirational target | Stretch level that signals ambition without being mandatory |
| Horizon | Time frame for reaching the target (for example 12, 24, or 36 months) |
| Transition state | Intermediate target between baseline and final target |
| Gap closure | Movement of current state toward target over time |

### The Gap Analysis Lifecycle

```mermaid
flowchart TD
    A[Clarify Strategic Objectives and Scope] --> B[Define Assessment Framework<br/>dimensions, levels, KPIs]
    B --> C[Establish Current State Baseline<br/>evidence-based]
    A --> D[Define Target State<br/>by dimension and horizon]
    C --> E[Measure Gaps<br/>per capability and dimension]
    D --> E
    E --> F[Analyze Root Causes]
    F --> G[Prioritize Gaps<br/>criticality, urgency, effort, dependencies]
    G --> H[Design Initiatives and Transition States]
    H --> I[Build Roadmap and Business Case]
    I --> J[Execute and Track Gap Closure]
    J --> K{Strategy or context changed?}
    K -- Yes --> A
    K -- No --> L[Reassess Baseline on Cadence]
    L --> C
```

### Step 1: Scope and Strategic Alignment

Gap analysis begins with scope, because a gap measured against the wrong objectives yields wasted effort.

- **Strategic anchors**: business strategy, customer expectations, operating-model ambitions, regulatory obligations, and sustainability commitments.
- **Boundaries**: which business units, value streams, products, geographies, and systems are in scope.
- **Decision context**: what decisions the analysis will inform (budget allocation, transformation program design, vendor selection, risk acceptance).
- **Stakeholders**: sponsors, capability owners, assessors, finance, risk, and delivery leads. Include those who will carry out the changes, not only those who set the targets.

### Step 2: Establish the Current State Baseline

A trustworthy baseline combines several evidence types:

| Evidence Type | Examples | Strength | Weakness |
| --- | --- | --- | --- |
| Quantitative telemetry | Delivery metrics, system utilization, energy use, data quality scores | Objective, repeatable | May not cover cultural or strategic capabilities |
| Documentary evidence | Policies, architecture diagrams, process definitions, audit reports | Verifiable | May describe intent rather than practice |
| Structured interviews and workshops | Leaders, practitioners, customers | Rich context | Subject to bias and hierarchy effects |
| Surveys | Staff and stakeholder questionnaires | Scales to many respondents | Self-report inflation, ordinal data |
| Observation and sampling | Walkthroughs, process mining, code or ticket sampling | Reveals actual behavior | Time-consuming |

Baseline quality practices:

- Triangulate: require at least two independent evidence types for each important score.
- Record a **confidence rating** for every score (high, medium, low) and the reason for it.
- Calibrate assessors with shared rubrics and sample cases.
- Time-stamp the baseline and note the model version used.

### Step 3: Define the Target State

#### Principles for Good Targets

1. **Strategy-linked**: each target traces to a business objective or obligation.
2. **Specific and observable**: described by criteria that an assessor can verify, not by adjectives such as "world-class".
3. **Time-bound**: given a horizon and, where useful, intermediate milestones.
4. **Differentiated**: set by capability criticality. Capabilities that provide competitive differentiation may need higher targets than commodity capabilities.
5. **Feasible yet ambitious**: challenging relative to the baseline, but supported by a plausible path.
6. **Owned**: assigned to an accountable executive or capability owner.
7. **Measurable by the same instrument as the baseline**, so that gaps compare like with like.

#### Target-Setting Approaches

| Approach | Description | Use When | Risk |
| --- | --- | --- | --- |
| Strategy-derived | Work backward from strategic outcomes to required capabilities | Clear strategic ambition exists | Requires strong strategy articulation |
| Benchmark-based | Align to peer, industry, or best-in-class levels | Competitive parity is the goal | Benchmarks may not fit context; may encourage imitation |
| Capability-criticality | Set higher targets for capabilities that differentiate or carry high risk | Resources are constrained | Needs agreed criticality ratings |
| Compliance-driven | Set the floor from regulation or contractual obligations | Mandatory requirements exist | Treats compliance as the ceiling |
| Constraint-based | Set targets from budget, capacity, and change-absorption limits | Funding or capacity is fixed | May under-reach strategy |
| Outcome-based | Define KPI outcomes (for example lead time, emissions intensity) and infer needed capabilities | Measurable operational data exists | Outcomes may have many causes |

#### Fit-for-Purpose Target Rule

[Inference] An illustrative rule for aligning targets with strategic role:

| Capability Role | Typical Target Posture | Rationale |
| --- | --- | --- |
| Differentiating | High (leading practice) | Source of competitive advantage |
| Core enabling | Medium-high (managed, measured) | Supports differentiators, so failures propagate |
| Commodity or supporting | Medium (defined, reliable) | Efficiency matters, but excellence adds little advantage |
| Compliance-bound | At least the regulatory floor, with evidence | Obligations are non-negotiable |

#### Target State Definition Template

| Field | Content |
| --- | --- |
| Capability or dimension | Name from the assessment model |
| Strategic driver | Objective or obligation the target serves |
| Target level or KPI value | Maturity level and/or measurable KPI threshold |
| Horizon | Date or period |
| Transition milestones | Intermediate targets (for example level 3 at month 12, level 4 at month 24) |
| Acceptance criteria | Observable evidence that proves attainment |
| Owner | Accountable role |
| Assumptions and dependencies | Enablers the target relies on |
| Review trigger | Event or date that prompts re-evaluation |

A well-formed target statement reads: *"Data governance reaches level 4 (managed and measured) across customer and finance domains by month 24, evidenced by documented ownership, automated quality monitoring, and quarterly quality reporting, owned by the Chief Data Officer."*

### Step 4: Measure the Gap

#### Maturity Gap Formulas

For capability or dimension $i$ with current level $C_i$ and target level $T_i$, the shortfall is

$$G_i = \max(T_i - C_i, 0)$$

and the surplus is

$$S_i = \max(C_i - T_i, 0)$$

With importance weights $w_i$, the weighted gap index across $n$ items is

$$GI = \frac{\sum_{i=1}^{n} w_i G_i}{\sum_{i=1}^{n} w_i}$$

Weighted target attainment (how much of the target position is already in place) is

$$A = \frac{\sum_{i=1}^{n} w_i \min(C_i, T_i)}{\sum_{i=1}^{n} w_i T_i}$$

A relative gap, useful for comparing items on different scales, is

$$g_i = \frac{T_i - C_i}{T_i - L_{min}}$$

where $L_{min}$ is the lowest level on the scale.

#### KPI Gap Formulas

For a measured KPI with current value $K_c$ and target value $K_t$:

$$\Delta K = K_t - K_c, \qquad r = \frac{\lvert K_t - K_c \rvert}{K_c} \times 100\%$$

Example: if a carbon-intensity KPI is 20 units today and the target is 14, the required reduction is $r = \frac{20 - 14}{20} \times 100\% = 30\%$.

#### Ordinal-Scale Caution

Maturity levels are ordinal. Averaging levels and computing weighted indices is common practice, but the distance between levels is not guaranteed to be equal. Mitigations:

- Report the **distribution** and the **minimum** alongside averages.
- Use the weighted index for prioritization, not as a precise measurement.
- Where possible, anchor level definitions to measurable criteria.

#### Feasibility and Time to Close

Required improvement velocity to close gap $G_i$ within horizon $H$ (in years) is

$$v_{req} = \frac{G_i}{H}$$

If the organization's observed velocity is $v_{obs}$ (levels gained per year, from past improvement programs), the feasibility ratio is

$$F_i = \frac{v_{obs}}{v_{req}}$$

A value $F_i < 1$ indicates the target is unlikely to be reached within the horizon at the historical pace. The options are to extend the horizon, add capacity, reduce scope, or revise the target. Velocity differs by capability type (technical capabilities often move faster than cultural ones) and is rarely constant, so treat $F_i$ as a planning signal rather than a prediction.

### Visualizing the Gap

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" role="img" aria-labelledby="gap-t gap-d">
<title id="gap-t">Current State versus Target State Gap Chart (svg_diagram)</title>
<desc id="gap-d">Dumbbell chart for six dimensions on a 1 to 5 maturity scale, showing current level as a circle, target level as a square, and the gap between them as a line.</desc>
<rect width="760" height="450" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Current State versus Target State Gap Chart (svg_diagram)</text>
<line x1="200" y1="60" x2="200" y2="360" stroke="#e2e8f0" stroke-width="1" />
<line x1="315" y1="60" x2="315" y2="360" stroke="#e2e8f0" stroke-width="1" />
<line x1="430" y1="60" x2="430" y2="360" stroke="#e2e8f0" stroke-width="1" />
<line x1="545" y1="60" x2="545" y2="360" stroke="#e2e8f0" stroke-width="1" />
<line x1="660" y1="60" x2="660" y2="360" stroke="#e2e8f0" stroke-width="1" />
<text x="200" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#475569">1</text>
<text x="315" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#475569">2</text>
<text x="430" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#475569">3</text>
<text x="545" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#475569">4</text>
<text x="660" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#475569">5</text>
<text x="430" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#475569">Maturity level</text>
<text x="180" y="95" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111827">Strategy</text>
<text x="180" y="145" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111827">Culture</text>
<text x="180" y="195" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111827">Technology</text>
<text x="180" y="245" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111827">Data</text>
<text x="180" y="295" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111827">Operations</text>
<text x="180" y="345" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#111827">Sustainability</text>
<line x1="430" y1="90" x2="545" y2="90" stroke="#dc2626" stroke-width="5" stroke-linecap="round" opacity="0.55" />
<line x1="315" y1="140" x2="545" y2="140" stroke="#dc2626" stroke-width="5" stroke-linecap="round" opacity="0.55" />
<line x1="315" y1="240" x2="545" y2="240" stroke="#dc2626" stroke-width="5" stroke-linecap="round" opacity="0.55" />
<line x1="430" y1="290" x2="545" y2="290" stroke="#dc2626" stroke-width="5" stroke-linecap="round" opacity="0.55" />
<line x1="200" y1="340" x2="430" y2="340" stroke="#dc2626" stroke-width="5" stroke-linecap="round" opacity="0.55" />
<rect x="538" y="83" width="14" height="14" fill="#d95f02" />
<circle cx="430" cy="90" r="8" fill="#2171b5" />
<rect x="538" y="133" width="14" height="14" fill="#d95f02" />
<circle cx="315" cy="140" r="8" fill="#2171b5" />
<rect x="538" y="183" width="14" height="14" fill="#d95f02" />
<circle cx="545" cy="190" r="8" fill="#2171b5" />
<rect x="538" y="233" width="14" height="14" fill="#d95f02" />
<circle cx="315" cy="240" r="8" fill="#2171b5" />
<rect x="538" y="283" width="14" height="14" fill="#d95f02" />
<circle cx="430" cy="290" r="8" fill="#2171b5" />
<rect x="423" y="333" width="14" height="14" fill="#d95f02" />
<circle cx="200" cy="340" r="8" fill="#2171b5" />
<text x="700" y="95" font-family="Arial, sans-serif" font-size="12" fill="#111827">Gap 1</text>
<text x="700" y="145" font-family="Arial, sans-serif" font-size="12" fill="#111827">Gap 2</text>
<text x="700" y="195" font-family="Arial, sans-serif" font-size="12" fill="#111827">Gap 0</text>
<text x="700" y="245" font-family="Arial, sans-serif" font-size="12" fill="#111827">Gap 2</text>
<text x="700" y="295" font-family="Arial, sans-serif" font-size="12" fill="#111827">Gap 1</text>
<text x="700" y="345" font-family="Arial, sans-serif" font-size="12" fill="#111827">Gap 2</text>
<circle cx="250" cy="430" r="7" fill="#2171b5" />
<text x="264" y="434" font-family="Arial, sans-serif" font-size="12" fill="#111827">Current</text>
<rect x="343" y="423" width="14" height="14" fill="#d95f02" />
<text x="364" y="434" font-family="Arial, sans-serif" font-size="12" fill="#111827">Target</text>
<line x1="440" y1="430" x2="480" y2="430" stroke="#dc2626" stroke-width="5" stroke-linecap="round" opacity="0.55" />
<text x="488" y="434" font-family="Arial, sans-serif" font-size="12" fill="#111827">Shortfall (gap)</text>
</svg>

Additional views that suit gap analysis:

- **Radar chart** with current and target polygons for a high-level profile.
- **Gap heatmap** (dimension × unit) colored by shortfall $G_{ij}$.
- **Waterfall chart** showing how initiatives close the index from baseline to target.
- **Priority matrix** (gap size or strategic impact versus effort) to separate quick wins from major programs.

### Step 5: Root Cause Analysis

A gap is a symptom. Closing it requires understanding why it exists. Typical techniques:

- **Five Whys**: repeatedly ask why until a controllable systemic cause appears.
- **Ishikawa (fishbone) diagram**: group causes under People, Process, Technology, Data, Governance, and Environment.
- **Pareto analysis**: identify the few causes that account for most of the gap.
- **Dependency mapping**: reveal capabilities whose weakness holds back others (for example weak data quality limiting analytics maturity).

Common root-cause categories:

| Category | Example Root Causes |
| --- | --- |
| Strategy and governance | Unclear ownership, no decision rights, misaligned incentives |
| Skills and capacity | Missing expertise, hiring constraints, change fatigue |
| Process | Undefined or inconsistently followed practices |
| Technology | Legacy platforms, integration debt, tool sprawl |
| Data | Fragmented sources, unclear definitions, poor quality |
| Culture | Risk aversion, siloed behavior, low psychological safety |
| Funding | Project-based funding that starves sustained capability building |

### Step 6: Prioritize Gaps

Not all gaps deserve equal attention. A simple weighted priority score combines gap size, importance, and effort:

$$P_i = \frac{w_i \, G_i}{E_i}$$

where $w_i$ is the strategic weight (importance or criticality), $G_i$ the gap, and $E_i$ the estimated effort or cost on a relative scale. A higher $P_i$ indicates better return per unit of effort.

Pure score ranking can hide other considerations, so overlay these factors:

| Factor | Consideration |
| --- | --- |
| Dependencies | Foundational capabilities may need to precede dependent ones, even with a lower score |
| Risk and compliance | Mandatory gaps may override scoring |
| Urgency | Time-limited opportunities or regulatory deadlines |
| Quick wins | Low-effort improvements that build momentum and credibility |
| Capacity | Change absorption limits for teams and the organization |
| Interdependent benefits | Initiatives that close several gaps at once |

Prioritization is a judgment aided by a scoring model, so involve decision-makers in reviewing the ranking and document the rationale for overrides.

### Step 7: Design Initiatives and Transition States

Translate prioritized gaps into initiatives:

1. **Define initiatives** that address root causes, not just symptoms.
2. **Link each initiative to gaps** and to the metrics it should move.
3. **Define transition states** (intermediate targets) so progress is measurable and large leaps are broken down.
4. **Sequence** by dependency, risk, and capacity.
5. **Estimate** cost, effort, benefits, and risk, and record assumptions.
6. **Assign ownership** and governance cadence.

#### Gap Register Template

| Field | Description |
| --- | --- |
| Gap ID | Unique identifier |
| Dimension and capability | Location in the assessment model |
| Current level and confidence | Baseline score with evidence rating |
| Target level and horizon | Defined target and date |
| Gap size | $G_i$ and weighted contribution |
| Root causes | Validated causes |
| Impact if unaddressed | Risk, cost, or missed opportunity |
| Priority score | $P_i$ plus overrides |
| Linked initiatives | Actions that close the gap |
| Owner | Accountable role |
| Status and closure date | Open, in progress, closed |

### Example

The following script computes shortfalls, the weighted gap index, target attainment, priority scores, and a simple time-to-close estimate. Effort and weights use relative scales defined by the assessment team, and velocity is an assumed planning value.

```python
import pandas as pd

data = pd.DataFrame(
    {
        "current": [3, 2, 4, 2, 3, 1],
        "target":  [4, 4, 4, 4, 4, 3],
        "weight":  [3, 2, 3, 3, 2, 2],   # strategic importance (1-3)
        "effort":  [2, 4, 3, 3, 2, 3],   # relative effort (1-5)
    },
    index=["Strategy", "Culture", "Technology", "Data", "Operations", "Sustainability"],
)

VELOCITY = 1.0  # assumed levels gained per year

data["gap"] = (data["target"] - data["current"]).clip(lower=0)
data["weighted_gap"] = data["weight"] * data["gap"]
data["priority"] = data["weighted_gap"] / data["effort"]
data["years_to_close"] = data["gap"] / VELOCITY

gap_index = data["weighted_gap"].sum() / data["weight"].sum()
attainment = (
    (data[["current", "target"]].min(axis=1) * data["weight"]).sum()
    / (data["target"] * data["weight"]).sum()
)

ranked = data.sort_values(["priority", "gap"], ascending=False)

print(f"{'Dimension':<16}{'Current':>8}{'Target':>8}{'Gap':>5}{'Priority':>10}{'Years':>7}")
for name, r in ranked.iterrows():
    print(f"{name:<16}{int(r['current']):>8}{int(r['target']):>8}{int(r['gap']):>5}"
          f"{r['priority']:>10.2f}{r['years_to_close']:>7.1f}")
print(f"Weighted gap index: {gap_index:.2f} levels")
print(f"Target attainment: {attainment:.1%}")
```

**Output**

```plaintext
Dimension        Current  Target  Gap  Priority  Years
Data                   2       4    2      2.00    2.0
Strategy               3       4    1      1.50    1.0
Sustainability         1       3    2      1.33    2.0
Culture                2       4    2      1.00    2.0
Operations             3       4    1      1.00    1.0
Technology             4       4    0      0.00    0.0
Weighted gap index: 1.27 levels
Target attainment: 67.2%
```

**Interpretation**:

- **Data** ranks first. It has a large gap (2 levels), high strategic weight, and moderate effort, so it offers the highest return per unit of effort.
- **Culture** and **Sustainability** have the same absolute gap, but Sustainability ranks higher because its effort estimate is lower, which makes it a better candidate for early action.
- **Technology** has no shortfall, so it needs maintenance rather than new investment.
- At the assumed velocity of one level per year, the largest gaps would take roughly two years to close. If the stated horizon were 12 months, the feasibility ratio $F_i$ for those items would be 0.5, which signals that the target, the horizon, or the capacity needs revision.

### Gap Analysis Techniques and Frameworks

| Technique | Purpose | Notes |
| --- | --- | --- |
| Maturity-level gap analysis | Compare assessed versus target level per capability | Main focus of digital maturity programs |
| KPI or performance gap analysis | Compare measured outcomes against targets | Anchored in telemetry and business metrics |
| Architecture gap analysis (for example in TOGAF-style practice) | Compare baseline and target architectures to identify items to add, change, or retire | Uses a gap matrix to map building blocks across states |
| Benchmark gap analysis | Compare against peers or standards | Beware context mismatch |
| Skills gap analysis | Compare required versus available competencies | Feeds hiring, training, and partnering plans |
| Compliance gap analysis | Compare controls against regulatory or standard requirements | Output is a remediation plan with deadlines |
| SWOT and 7S overlays | Contextualize gaps against strengths, weaknesses, and organizational alignment | Qualitative support for prioritization |

### Sustainability Considerations

- **Sustainability as a gap dimension**: include environmental capabilities (for example emissions measurement, energy-aware architecture, circular hardware practices) and social or governance capabilities (for example responsible data use) as explicit dimensions with their own targets.
- **Externally anchored targets**: where an organization has public or contractual commitments (for example emissions-reduction targets based on the Greenhouse Gas Protocol's scope categories), trace digital capability targets back to them. Do not set digital sustainability targets in isolation.
- **Measured KPI targets**: pair maturity targets with quantitative indicators. A software-carbon-intensity-style metric, defined as emissions per functional unit, can anchor KPI gaps with the percentage-reduction formula given earlier.
- **Surplus as waste** [Inference]: surplus ($S_i > 0$) or heavy over-provisioning (idle infrastructure, redundant tooling) consumes energy and money without strategic benefit, so a surplus signals an opportunity to redirect effort.
- **Sustainable change pace**: transformation plans that stack too many simultaneous gap-closure initiatives can exhaust teams. Cap work-in-progress and respect change capacity.
- **Moving targets**: as emission factors, regulations, and technologies evolve, sustainability targets may need revision more frequently than other targets.

### Governance and Data Quality

- **Single source of truth**: maintain the baseline, targets, and gap register in a versioned repository with an audit trail.
- **Change control for targets**: changes to targets must be justified, approved, and dated so trend lines remain interpretable.
- **Cadence**: reassess the baseline on a defined schedule (commonly every 6 to 12 months) [Inference], with lighter KPI updates more often.
- **Linkage to funding**: tie initiatives and budgets to gap closure, and review benefit realization against the intended gap reduction.
- **Transparency**: share the method, assumptions, confidence ratings, and limitations along with the results.

### Common Pitfalls and Anti-Patterns

1. **Vague targets**: "improve data maturity" cannot be verified or closed.
2. **Uniform targets**: setting level 4 everywhere ignores strategic differentiation and wastes resources.
3. **Benchmark worship**: copying peer maturity levels without linking them to strategy.
4. **Weak baselines**: inflated self-assessments lead to understated gaps.
5. **Gap size equals priority**: ignoring criticality, dependencies, and effort.
6. **Symptom fixing**: launching tools or training without addressing the root cause.
7. **Static targets**: failing to update targets when strategy or context changes.
8. **Ignoring surplus**: overlooking over-investment and its opportunity cost.
9. **Unowned gaps**: no accountable owner or funding means no closure.
10. **Analysis without execution**: producing a report that never becomes a roadmap or tracked action plan.
11. **Goodhart effects**: when the score becomes the target, teams may optimize the number instead of the capability. Verify with evidence-based acceptance criteria.

### Quality Checklist

- [ ] Objectives and scope are documented and approved.
- [ ] Baseline scores have evidence, confidence ratings, and a model version.
- [ ] Each target has a strategic driver, horizon, owner, and acceptance criteria.
- [ ] Targets are differentiated by capability criticality.
- [ ] Gap formulas, weights, and ordinal-scale limitations are documented.
- [ ] Root causes are validated with stakeholders.
- [ ] Prioritization considers dependencies, risk, urgency, and capacity, not only scores.
- [ ] Feasibility of each target against horizon and observed velocity has been checked.
- [ ] Initiatives link to specific gaps and metrics, with owners and budgets.
- [ ] Sustainability dimensions are included and anchored to external commitments.
- [ ] A reassessment cadence and a target-change process are defined.

**Conclusion**

Gap analysis and target state definition turn maturity assessments from descriptive scorecards into decision tools. A defensible analysis rests on an evidence-based baseline, clearly specified and strategy-linked targets, transparent gap and priority calculations, and an honest check of feasibility. When gaps are traced to root causes, translated into sequenced initiatives with owners and transition states, and revisited as context changes, the organization gains a realistic route from its present digital maturity to a sustainable, strategically aligned future position.

**Next Steps**

- Validate the current baseline with a second evidence source for the lowest-confidence scores.
- Run a target-setting workshop that classifies capabilities by strategic role.
- Populate a gap register and score priorities with an agreed weighting scheme.
- Test target feasibility against historical improvement velocity.
- Convert the top-priority gaps into initiatives with transition milestones.

**Related Topics**

- Digital maturity model design: dimensions, levels, and rubrics
- Maturity dashboards and visualization (radar charts and heatmaps)
- Roadmap development and initiative sequencing
- Business case development and benefit realization tracking
- Benchmarking and peer comparison methods
- Root cause analysis techniques (Five Whys, Ishikawa, Pareto)
- Capability-based planning and enterprise architecture gap analysis
- Change management and organizational change capacity
- Sustainability target setting and emissions accounting for digital services
- Objectives and key results (OKRs) and balanced scorecards for transformation tracking