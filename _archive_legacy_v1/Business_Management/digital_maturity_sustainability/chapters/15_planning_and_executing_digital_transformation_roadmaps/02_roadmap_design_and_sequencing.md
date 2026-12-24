## Roadmap Design and Sequencing


### Overview

A **digital transformation roadmap** is a time-phased, outcome-oriented plan that translates a target state into an ordered set of initiatives, milestones, and decision points. Roadmap design decides *what* is on the roadmap and *why*. Sequencing decides *in what order*, *in which time buckets*, and *under which constraints* it is delivered.

In the context of **digital maturity and sustainability**, a roadmap serves three simultaneous purposes:

- **Maturity progression:** raising capability across dimensions such as strategy, data, technology, process, people, and governance.
- **Sustainability of digital operations (Green IT):** reducing the energy, carbon, and e-waste footprint of the organization's own systems.
- **Sustainability through digital:** using digital capabilities to measure and reduce emissions and resource use in the wider organization, and keeping digital investments maintainable and fundable after the project phase ends.

| Term | Definition | Typical Time Scale |
| --- | --- | --- |
| Strategy | Directional choices and target outcomes | 3-5 years |
| Roadmap | Ordered initiatives mapped to time buckets and outcomes | 12-36 months |
| Release/Delivery Plan | Committed scope, dates, owners, budgets | 1-2 quarters |
| Backlog | Fine-grained work items | Weeks to months |

**Key Points**

- A roadmap is a communication and decision tool. It is not a commitment to every date on it.
- Confidence decreases with distance. Near-term items are committed, far-term items are directional.
- Sequencing quality depends on dependency analysis, capacity limits, and value/risk trade-offs, not on priority score alone.
- Sustainability goals need explicit roadmap items (baselining, measurement, decommissioning), not just a theme label.

---

### The Roadmap Design Process

```mermaid
flowchart TD
    A[Strategy and Target Outcomes] --> B[Digital Maturity Baseline]
    B --> C[Gap Analysis per Dimension]
    C --> D[Initiative Identification]
    D --> E[Scoring and Prioritization]
    E --> F[Dependency and Constraint Mapping]
    F --> G[Capacity-Constrained Sequencing]
    G --> H[Packaging per Audience]
    H --> I[Governance and Review Cadence]
    I -->|Re-baseline and re-score| B
```

#### Step 1: Anchor on Outcomes

Define outcomes as measurable changes, not deliverables.

| Weak (output) | Strong (outcome) |
| --- | --- |
| Deploy a records system | Reduce document retrieval time from 3 days to under 4 hours |
| Migrate to cloud | Cut data-center energy use by 30% while maintaining service levels |
| Build a dashboard | Report Scope 2 emissions monthly with at least 90% metered coverage |

#### Step 2: Baseline Digital Maturity

Maturity models typically score each dimension on a scale from *ad hoc* (level 1) to *optimized* (level 5). Record the current score $C_d$ and target score $T_d$ for each dimension $d$.

Weighted gap per dimension:

$$G_d = w_d \,(T_d - C_d), \qquad \sum_d w_d = 1$$

Large weighted gaps identify the capability areas that deserve initiatives first. Maturity levels are usually built on one another, so jumping a dimension two levels at once tends to raise delivery risk. [Inference] Treat one-level-at-a-time progression as a default, not a rule.

#### Step 3: Derive Initiatives from Capability Gaps

Decompose each gap into initiatives using the chain **gap → capability → initiative → epic**. Each initiative should state its outcome, its dependencies, an effort estimate, and an owner.

Include these initiative types explicitly:

- **Foundation initiatives:** identity, data governance, integration platform, security baseline.
- **Value initiatives:** workflow automation, digitization, analytics.
- **Sustainability initiatives:** emissions baselining, energy telemetry, right-sizing, hardware lifecycle policy.
- **Adoption initiatives:** training, change management, support model.
- **Decommissioning initiatives:** retiring legacy systems, which is where many efficiency and footprint gains are realized.

---

### Roadmap Archetypes

| Archetype | Structure | Strengths | Weaknesses | Best For |
| --- | --- | --- | --- | --- |
| Now-Next-Later | Three buckets without dates | Honest about uncertainty, easy to communicate | Weak for budget and deadline commitments | Product-led, uncertain environments |
| Three Horizons (H1/H2/H3) | Core, emerging, and transformational bets | Balances run vs. grow vs. transform | Can hide dependencies between horizons | Portfolio-level strategy |
| Wave-Based | Sequential waves of grouped initiatives | Natural fit for capacity limits and gates | Rigid if waves are time-boxed too tightly | Programs with shared foundations |
| Capability-Based | Rows are capabilities, columns are maturity levels | Directly tied to maturity models | Abstract to non-technical audiences | Maturity-driven programs |
| Milestone/Gantt | Dated tasks and dependencies | Precise, supports funding and procurement | Gives false precision for long horizons | Near-term delivery plans |
| Outcome-Based | Organized by target KPIs | Aligns teams to results | Harder to map to resources | Executive and board views |

A common pattern is to use **Wave-Based or Now-Next-Later** at the program level and **Milestone/Gantt** only for the committed near-term wave.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 370" width="780" height="370" role="img" aria-label="Wave-based roadmap structure">
<title>Wave-Based Roadmap Structure (svg_diagram)</title>
<rect x="0" y="0" width="780" height="370" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Wave-Based Roadmap Structure (svg_diagram)</text>
<rect x="120" y="40" width="200" height="30" fill="#e5e7eb" stroke="#6b7280" />
<text x="220" y="60" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Wave 1 · Committed</text>
<rect x="340" y="40" width="200" height="30" fill="#e5e7eb" stroke="#6b7280" />
<text x="440" y="60" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Wave 2 · Planned</text>
<rect x="560" y="40" width="200" height="30" fill="#e5e7eb" stroke="#6b7280" />
<text x="660" y="60" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Wave 3 · Directional</text>

<text x="10" y="110" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Foundation</text>

<text x="10" y="170" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Efficiency</text>

<text x="10" y="230" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Sustainability</text>

<text x="10" y="290" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Adoption</text>

<rect x="120" y="80" width="200" height="52" fill="#dbeafe" stroke="#1d4ed8" />
<text x="130" y="102" font-family="sans-serif" font-size="12" fill="#111827">I1 Data Governance and Platform</text>
<text x="130" y="120" font-family="sans-serif" font-size="12" fill="#111827">I2 Identity and Access</text>
<rect x="340" y="140" width="200" height="52" fill="#dcfce7" stroke="#15803d" />
<text x="350" y="171" font-family="sans-serif" font-size="12" fill="#111827">I4 Records Digitization</text>
<rect x="560" y="140" width="200" height="52" fill="#dcfce7" stroke="#15803d" />
<text x="570" y="171" font-family="sans-serif" font-size="12" fill="#111827">I5 Workflow Automation</text>
<rect x="120" y="200" width="200" height="52" fill="#fef9c3" stroke="#a16207" />
<text x="130" y="231" font-family="sans-serif" font-size="12" fill="#111827">I3 Energy and Carbon Telemetry</text>
<rect x="340" y="200" width="200" height="52" fill="#fef9c3" stroke="#a16207" />
<text x="350" y="222" font-family="sans-serif" font-size="12" fill="#111827">I6 Cloud Right-Sizing</text>
<text x="350" y="240" font-family="sans-serif" font-size="12" fill="#111827">I7 Sustainability Dashboard</text>
<rect x="560" y="260" width="200" height="52" fill="#fce7f3" stroke="#be185d" />
<text x="570" y="282" font-family="sans-serif" font-size="12" fill="#111827">I8 Training and Change</text>
<text x="570" y="300" font-family="sans-serif" font-size="12" fill="#111827">Adoption</text>
<line x1="120" y1="335" x2="765" y2="335" stroke="#374151" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="120" y="356" font-family="sans-serif" font-size="12" fill="#374151">Planning confidence decreases with distance; scope is re-scored at each review</text>
</svg>

---

### Prioritization Methods

Prioritization produces a *value-ordered* list. Sequencing then reorders that list to respect dependencies and capacity.

#### Weighted Shortest Job First (WSJF)

WSJF ranks work by the ratio of the **cost of delay (CoD)** to the job duration. Items that lose the most value per unit time of delay, and that finish quickly, go first.

$$\text{WSJF}_i = \frac{CoD_i}{D_i}, \qquad CoD_i = BV_i + TC_i + RR_i + SV_i$$

| Symbol | Component | Meaning |
| --- | --- | --- |
| $BV_i$ | Business value | Benefit to users and the organization |
| $TC_i$ | Time criticality | How quickly value decays if delayed (deadlines, mandates, funding windows) |
| $RR_i$ | Risk reduction / opportunity enablement | Risk retired or future options unlocked |
| $SV_i$ | Sustainability value | Emissions, energy, or resource reduction, plus long-term maintainability |
| $D_i$ | Duration (or effort) | Time or size of the job |

Adding $SV_i$ as an explicit term keeps sustainability visible in ranking instead of leaving it as a tie-breaker.

#### RICE

$$\text{RICE}_i = \frac{R_i \times I_i \times C_i}{E_i}$$

$R$ is reach, $I$ is impact, $C$ is confidence (0-1), and $E$ is effort. It suits user-facing capabilities where reach is measurable.

#### Weighted Scoring

$$S_i = \sum_{k} w_k \, s_{ik}, \qquad \sum_k w_k = 1$$

Criteria $k$ might include strategic fit, maturity gap closed, risk, cost, and sustainability impact. Agree on the weights $w_k$ with stakeholders *before* scoring to reduce bias.

#### Financial and Carbon Metrics

Net present value for benefit stream $B_t$ and cost stream $C_t$ at discount rate $r$:

$$NPV = \sum_{t=0}^{T} \frac{B_t - C_t}{(1+r)^t}$$

Marginal abatement cost, the cost per unit of greenhouse gas avoided relative to a baseline:

$$MAC = \frac{C_{\text{option}} - C_{\text{baseline}}}{\Delta GHG}$$

A negative $MAC$ means the option saves money while reducing emissions, so such options are natural early candidates.

For software and services, the Software Carbon Intensity (SCI) specification from the Green Software Foundation defines a rate per functional unit:

$$SCI = \frac{(E \times I) + M}{R}$$

$E$ is energy consumed (kWh), $I$ is grid carbon intensity (gCO2e/kWh), $M$ is embodied emissions, and $R$ is the functional unit (e.g., per transaction or per user).

| Method | Use When | Watch Out For |
| --- | --- | --- |
| WSJF | Many initiatives of different sizes, delay costs matter | Relative scoring needs calibration across scorers |
| RICE | Reach and impact are measurable | Underweights enablers with no direct users |
| Weighted Scoring | Multiple strategic criteria | Weight manipulation, false precision |
| NPV / MAC | Funding decisions, carbon budgets | Benefit estimates are uncertain, and discount rate choice dominates results |
| MoSCoW | Scope negotiation within a wave | Everything tends to become "Must" |

---

### Sequencing

#### Core Sequencing Heuristics

| Heuristic | Rationale | Break It When |
| --- | --- | --- |
| Foundations before features | Identity, data, and integration are prerequisites for many initiatives | A feature is a legal deadline and a stopgap is acceptable |
| Measure before optimize | Reduction targets need a baseline, so emissions and energy telemetry come first | A mandated action does not need a baseline |
| Start long-lead items earliest | Procurement, legislation, and vendor onboarding have fixed durations | Lead time is shorter than the delay it would impose |
| Interleave quick wins | Visible early value sustains sponsorship and funding | The quick win would create throwaway integration work |
| De-risk the most uncertain first | Spikes and pilots reduce uncertainty before large commitments | The risk is cheap to absorb |
| Retire as you replace | Parallel running of legacy systems keeps energy use and cost high | Regulations require retention of the old system |
| Respect change absorption capacity | Users and operations teams can only absorb a limited amount of change at once | Changes affect disjoint populations |
| Align with funding and procurement calendars | Budget cycles are hard constraints, especially in public-sector settings | Alternative funding is available |

#### Dependency Analysis

Model initiatives as a **directed acyclic graph (DAG)**. Nodes are initiatives and edges are "must finish before" relationships. A valid sequence is a **topological ordering** of the DAG. A cycle means the dependencies are mis-specified and must be broken, for example by splitting an initiative into a foundation part and a later extension.

```mermaid
flowchart LR
    I1[I1 Data Governance and Platform] --> I5[I5 Workflow Automation]
    I1 --> I7[I7 Sustainability Dashboard]
    I2[I2 Identity and Access] --> I4[I4 Records Digitization]
    I2 --> I5
    I3[I3 Energy and Carbon Telemetry] --> I6[I6 Cloud Right-Sizing]
    I3 --> I7
    I4 --> I8[I8 Training and Change Adoption]
```

Dependency types to record explicitly:

- **Technical:** one system cannot function without another.
- **Data:** an initiative needs data that another produces.
- **Organizational:** the same team or skill set is needed.
- **Regulatory/financial:** approvals, budget releases, or procurement gates.
- **Adoption:** users need training or process change before the next capability is useful.

#### Critical Path Method (CPM)

The **critical path** is the longest chain of dependent initiatives. It sets the minimum program duration, and any slip on it slips the program. For initiative $j$ with duration $d_j$, predecessor set $P(j)$, and successor set $S(j)$:

$$ES_j = \max_{p \in P(j)} EF_p, \qquad EF_j = ES_j + d_j$$



$$LF_j = \min_{s \in S(j)} LS_s, \qquad LS_j = LF_j - d_j, \qquad \text{slack}_j = LS_j - ES_j$$

For initiatives with no predecessors, $ES_j = 0$. For those with no successors, $LF_j$ equals the project finish time.

**Example** (durations in weeks, dependencies from the diagram above, unconstrained by capacity):

| ID | Initiative | Duration | ES | EF | LS | LF | Slack |
| --- | --- | --- | --- | --- | --- | --- | --- |
| I1 | Data Governance and Platform | 8 | 0 | 8 | 0 | 8 | 0 |
| I2 | Identity and Access | 4 | 0 | 4 | 1 | 5 | 1 |
| I3 | Energy and Carbon Telemetry | 5 | 0 | 5 | 7 | 12 | 7 |
| I4 | Records Digitization | 6 | 4 | 10 | 5 | 11 | 1 |
| I5 | Workflow Automation | 8 | 8 | 16 | 8 | 16 | 0 |
| I6 | Cloud Right-Sizing | 3 | 5 | 8 | 13 | 16 | 8 |
| I7 | Sustainability Dashboard | 4 | 8 | 12 | 12 | 16 | 4 |
| I8 | Training and Change Adoption | 5 | 10 | 15 | 11 | 16 | 1 |

The critical path is **I1 → I5** with a length of 16 weeks. Items with large slack (I3, I6, I7) can be shifted to smooth capacity or align with other constraints without extending the program.

#### Capacity-Constrained Wave Planning

Dependencies define what *can* run, while capacity defines what *should* run together. For wave $W_k$ with effort $e_i$ per initiative, total capacity $C$, and a utilization factor $\rho$ that reserves buffer for operations and unplanned work:

$$\sum_{i \in W_k} e_i \le \rho \cdot C$$

A utilization factor in the range of 70-85% is a common rule of thumb. [Unverified] The right value depends on the organization's volume of run-and-maintain work.

**Greedy wave algorithm:**

1. Compute the set of *ready* initiatives, those whose dependencies are all completed in earlier waves.
2. Sort the ready set by priority score (e.g., WSJF) descending.
3. Add initiatives to the current wave while the effort budget allows. If nothing fits but the ready set is non-empty, take the top item anyway so oversized items do not deadlock the plan.
4. Mark the wave complete, then repeat. If the ready set is empty while work remains, a dependency cycle exists.

---

### Implementation Example

The following TypeScript implements WSJF scoring (with a sustainability term), dependency validation, cycle detection, and capacity-constrained wave planning. Behavior may vary with runtime and library versions, so validate against your own data before relying on it.

```typescript
type Initiative = {
  id: string;
  name: string;
  businessValue: number;       // 1-10
  timeCriticality: number;     // 1-10
  riskOrEnablement: number;    // 1-10
  sustainabilityValue: number; // 1-10
  durationWeeks: number;
  effort: number;              // capacity units consumed per wave
  dependsOn: string[];
};

const score = (i: Initiative): number =>
  (i.businessValue + i.timeCriticality + i.riskOrEnablement + i.sustainabilityValue) /
  i.durationWeeks;

export function planWaves(items: Initiative[], capacityPerWave: number): Initiative[][] {
  const byId = new Map(items.map((i) => [i.id, i]));

  for (const i of items) {
    for (const d of i.dependsOn) {
      if (!byId.has(d)) throw new Error(`Unknown dependency ${d} referenced by ${i.id}`);
    }
  }

  const done = new Set<string>();
  const remaining = new Set(items.map((i) => i.id));
  const waves: Initiative[][] = [];

  while (remaining.size > 0) {
    const ready = [...remaining]
      .map((id) => byId.get(id)!)
      .filter((i) => i.dependsOn.every((d) => done.has(d)))
      .sort((a, b) => score(b) - score(a) || a.id.localeCompare(b.id));

    if (ready.length === 0) {
      throw new Error(`Dependency cycle among: ${[...remaining].join(", ")}`);
    }

    const wave: Initiative[] = [];
    let used = 0;
    for (const i of ready) {
      if (wave.length === 0 || used + i.effort <= capacityPerWave) {
        wave.push(i);
        used += i.effort;
      }
    }

    for (const i of wave) {
      done.add(i.id);
      remaining.delete(i.id);
    }
    waves.push(wave);
  }
  return waves;
}

// ---- Sample data ----
const CAPACITY = 11;
const initiatives: Initiative[] = [
  { id: "I1", name: "Data Governance and Platform",  businessValue: 8, timeCriticality: 7, riskOrEnablement: 9, sustainabilityValue: 4, durationWeeks: 8, effort: 5, dependsOn: [] },
  { id: "I2", name: "Identity and Access",           businessValue: 6, timeCriticality: 6, riskOrEnablement: 9, sustainabilityValue: 2, durationWeeks: 4, effort: 3, dependsOn: [] },
  { id: "I3", name: "Energy and Carbon Telemetry",   businessValue: 5, timeCriticality: 6, riskOrEnablement: 5, sustainabilityValue: 9, durationWeeks: 5, effort: 3, dependsOn: [] },
  { id: "I4", name: "Records Digitization",          businessValue: 7, timeCriticality: 5, riskOrEnablement: 4, sustainabilityValue: 5, durationWeeks: 6, effort: 4, dependsOn: ["I2"] },
  { id: "I5", name: "Workflow Automation",           businessValue: 9, timeCriticality: 6, riskOrEnablement: 3, sustainabilityValue: 4, durationWeeks: 8, effort: 5, dependsOn: ["I1", "I2"] },
  { id: "I6", name: "Cloud Right-Sizing",            businessValue: 4, timeCriticality: 3, riskOrEnablement: 3, sustainabilityValue: 8, durationWeeks: 3, effort: 2, dependsOn: ["I3"] },
  { id: "I7", name: "Sustainability Dashboard",      businessValue: 6, timeCriticality: 4, riskOrEnablement: 4, sustainabilityValue: 8, durationWeeks: 4, effort: 3, dependsOn: ["I1", "I3"] },
  { id: "I8", name: "Training and Change Adoption",  businessValue: 7, timeCriticality: 5, riskOrEnablement: 6, sustainabilityValue: 3, durationWeeks: 5, effort: 2, dependsOn: ["I4"] },
];

planWaves(initiatives, CAPACITY).forEach((w, idx) => {
  const used = w.reduce((s, i) => s + i.effort, 0);
  console.log(
    `Wave ${idx + 1} [effort ${used}/${CAPACITY}]: ` +
      w.map((i) => `${i.id}(${score(i).toFixed(2)})`).join(", ")
  );
});
```

**Output**

```text
Wave 1 [effort 11/11]: I2(5.75), I3(5.00), I1(3.50)
Wave 2 [effort 9/11]: I6(6.00), I7(5.50), I4(3.50)
Wave 3 [effort 7/11]: I8(4.20), I5(2.75)
```

**Reading the result**

- Wave 1 contains the two foundations (I1, I2) and the emissions baseline (I3), consistent with *foundations first* and *measure before optimize*.
- Wave 2 pairs the sustainability optimizations (I6, I7), which are unblocked by I3 and I1, with records digitization (I4).
- I5 has the lowest WSJF score and lands in Wave 3.

**Trade-off visible in the output:** I5 sits on the critical path (I1 → I5) yet is scheduled last because the algorithm sorts by score alone. If each wave lasts as long as its longest member, the plan takes 8 + 6 + 8 = 22 weeks, against a 16-week critical-path lower bound. [Inference] Sorting by ascending slack first, then by score, would likely shorten the plan at the cost of delaying lower-slack-but-higher-score items. Run both orderings and compare before committing.

---

### Machine-Readable Roadmap Schema

Storing the roadmap as structured data allows automated validation, rendering for different audiences, and diffing between versions.

```yaml
roadmap:
  id: dt-2027-2028
  version: 1.0.0
  horizon_months: 24
  review_cadence: quarterly
  capacity_per_wave: 11
  themes: [foundation, efficiency, sustainability, adoption]
  initiatives:
    - id: I3
      name: Energy and Carbon Telemetry
      theme: sustainability
      wave: 1
      horizon: now
      depends_on: []
      score:
        business_value: 5
        time_criticality: 6
        risk_or_enablement: 5
        sustainability_value: 9
      duration_weeks: 5
      effort_units: 3
      confidence: medium
      owner: facilities-it
      outcomes:
        - kpi: metered_energy_coverage_pct
          baseline: 0
          target: 90
          due: 2027-Q1
      gates:
        - name: baseline-signed-off
          criteria: "Scope 2 baseline reviewed by finance and facilities"
    - id: I6
      name: Cloud Right-Sizing
      theme: sustainability
      wave: 2
      horizon: next
      depends_on: [I3]
      duration_weeks: 3
      effort_units: 2
      confidence: medium
      outcomes:
        - kpi: compute_energy_kwh_per_transaction
          baseline: null
          target: "-25% vs. baseline"
          due: 2027-Q3
```

Recommended validation rules for automation:

- Every `depends_on` entry must reference an existing `id`.
- The dependency graph must be acyclic.
- Each wave's summed `effort_units` must not exceed `capacity_per_wave`.
- Every initiative must have at least one outcome KPI with a baseline (or an explicit `null` pending the baseline initiative).
- No initiative may be scheduled in a wave earlier than that of any of its dependencies.

---

### Packaging the Roadmap for Different Audiences

| Audience | View | Content | Time Precision |
| --- | --- | --- | --- |
| Executive / Board | Outcome-based, one page | Target KPIs, investment envelope, major risks | Quarters or years |
| Program Steering | Wave-based with dependencies | Initiatives, gates, benefits, critical path | Months |
| Delivery Teams | Milestone/backlog | Epics, sprints, owners, acceptance criteria | Weeks |
| External (citizens, partners, regulators) | Now-Next-Later | What is changing and when it affects them | Coarse |

**Rolling-wave planning** keeps the roadmap honest. Detail the next wave in full, outline the second wave, and leave later waves directional. At each review, promote the next wave to committed, re-score the remaining initiatives, and update the far horizon.

---

### Governance and Measurement

#### Review Cadence

| Cadence | Purpose | Decisions |
| --- | --- | --- |
| Weekly/Biweekly | Delivery health | Unblock work, re-plan sprint scope |
| Monthly | Wave progress | Adjust within-wave scope, escalate risks |
| Quarterly | Roadmap review | Re-score initiatives, promote or defer items, re-balance capacity |
| Annual | Strategy alignment | Revisit targets, maturity re-assessment, funding envelope |

#### Stage Gates

Define entry and exit criteria per wave, for example:

- **Entry:** dependencies completed, owner assigned, funding released, baseline KPIs captured.
- **Exit:** acceptance criteria met, outcome KPI trending toward target, adoption metrics reviewed, legacy decommissioning confirmed where applicable.

#### Example KPI Set

| Category | KPI | Type |
| --- | --- | --- |
| Maturity | Weighted maturity index per dimension | Lagging |
| Delivery | Percentage of initiatives on schedule, with slack consumed | Leading |
| Value | Benefits realized vs. planned (NPV or cost avoided) | Lagging |
| Adoption | Active users as a percentage of target population | Leading |
| Sustainability | Energy per transaction, emissions per functional unit (SCI), percentage of hardware reused or recycled | Lagging |
| Sustainability of the program itself | Run-cost coverage: share of post-project operating cost with committed funding | Leading |

---

### Sustainability-Specific Sequencing Considerations

1. **Baseline first.** Emissions follow the GHG Protocol scope structure: Scope 1 (direct), Scope 2 (purchased energy), and Scope 3 (value chain). Reduction initiatives without a baseline cannot demonstrate impact.
2. **Mind embodied carbon.** Replacing hardware earlier than needed adds manufacturing emissions and e-waste that operational savings may not offset. Sequence refreshes with lifecycle data in hand.
3. **Plan decommissioning as a deliverable.** A migration that leaves the legacy system running increases footprint instead of reducing it. Give retirement its own milestone and owner.
4. **Design for long-term maintainability.** Prefer open standards, documented interfaces, and exit paths to avoid vendor lock-in that becomes a future sustainability liability. Sequence interoperability work before deep platform commitments.
5. **Secure run funding.** Digital assets decay without operating budgets, skills, and support. Include a run-phase funding item in the wave in which the capability goes live.
6. **Consider carbon-aware execution.** Schedule heavy migrations or batch workloads in lower-carbon-intensity windows where grid data is available. The achievable benefit varies by region and provider.

---

### Common Failure Modes

| Failure Mode | Symptom | Mitigation |
| --- | --- | --- |
| Feature-list roadmap | Initiatives with no outcome or KPI | Require an outcome statement and baseline per initiative |
| Hidden dependencies | Delays discovered mid-wave | Maintain the dependency graph and validate it automatically |
| Overcommitment | Waves exceed capacity, quality drops | Apply the capacity formula with a utilization buffer |
| False precision | Dated commitments 18+ months out | Use Now-Next-Later or quarters for distant items |
| Sustainability as a slogan | A theme label with no baseline or KPI | Add telemetry, baselining, and decommissioning initiatives |
| Big-bang sequencing | One large cutover, high risk | Use incremental delivery, pilots, and parallel runs with a defined end |
| Static roadmap | Roadmap unchanged for a year | Quarterly re-scoring and rolling-wave planning |
| Ignoring adoption | Systems live but unused | Pair every user-facing wave with training and change-support items |

---

**Key Points**

- Design the roadmap from outcomes and maturity gaps, then derive initiatives, then prioritize, then sequence.
- Prioritization ranks by value, while sequencing adds dependencies, capacity, and constraints. Use both.
- Model dependencies as a DAG, compute the critical path, and use slack to decide what can be shifted.
- Include foundation, sustainability baselining, adoption, and decommissioning items explicitly.
- Keep the roadmap alive through rolling-wave planning, stage gates, and quarterly re-scoring.

**Conclusion**

Effective roadmap design and sequencing turns a maturity target into an ordered, capacity-aware delivery path. Priority scores identify what matters most, the dependency graph and critical path determine what must come first, and capacity limits determine what can run together. Treating sustainability as a set of concrete initiatives (baselining, optimization, and decommissioning) with measurable KPIs, rather than as a label, keeps the roadmap aligned with both digital maturity and long-term sustainability goals.

**Related Topics**

- Digital maturity models and assessment methods
- Benefits realization management and business case construction
- Portfolio and capacity management techniques
- Change management and adoption planning
- Stage-gate governance and funding models (project vs. product)
- Technical debt and legacy decommissioning strategy
- Software Carbon Intensity measurement and GHG Protocol accounting
- Risk management and scenario planning for transformation programs
- Strangler fig and incremental migration patterns
- Roadmap tooling and roadmap-as-code automation