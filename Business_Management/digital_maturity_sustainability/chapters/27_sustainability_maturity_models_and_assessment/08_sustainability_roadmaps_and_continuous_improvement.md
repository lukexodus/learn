## Sustainability Roadmaps and Continuous Improvement


### Purpose and Scope

A sustainability roadmap is a time-phased plan that turns assessment findings and strategic ambition into objectives, initiatives, milestones, owners, budgets, dependencies, and measures. Continuous improvement is the disciplined cycle of measuring results, learning from them, and adjusting the plan. In a maturity-model context the two form a loop:

1. **Assess** current maturity and benchmark against peers and good practice.
2. **Plan** a roadmap that closes the prioritized gaps.
3. **Execute** initiatives and capture data.
4. **Verify** results and compare them with plan.
5. **Adjust and reassess**, which restarts the loop at a higher baseline.

**Key Points**

- A roadmap is a **managed portfolio**, not a document. It needs owners, funding, decision gates, and data that show whether it is working.
- Good roadmaps are **sequenced by dependency and value**, not by enthusiasm. Data foundations and governance usually come before large capital programs.
- Roadmaps must be **adaptive**. External standards, regulation, technology costs, and peer performance change, so fixed ten-year plans without review gates age badly.
- Continuous improvement works at several speeds: monthly operational control, quarterly roadmap review, annual maturity reassessment, and event-driven replanning.
- Regulatory and standards details in this document reflect public sources as of late October 2026. Verify them before relying on them, because several are in transition.

### Roadmap Types

| Roadmap Type | Typical Question | Typical Anchors |
| --- | --- | --- |
| Maturity roadmap | How do we move up capability levels across governance, data, targets, and supply chain? | Maturity-model gap analysis |
| Decarbonization or transition plan | How do we reach our emissions targets? | Greenhouse gas (GHG) inventory, science-based targets, abatement options |
| Nature and biodiversity | How do we reduce dependencies and impacts on ecosystems? | Impact assessment, site-level plans |
| Circularity and resource use | How do we redesign products and processes to cut material use and waste? | Material flow analysis, product design standards |
| Social and human rights | How do we prevent and remedy adverse impacts on people? | Due diligence processes, supplier engagement |
| Data and digital | How do we build reliable, auditable sustainability data? | KPI registry, pipelines, controls |
| Integrated sustainability roadmap | How do the above fit one strategy and budget? | Materiality assessment, strategy map |

The GHG Protocol is the most widely used accounting standard for corporate emissions inventories. It organizes emissions into Scope 1 (direct), Scope 2 (purchased energy), and Scope 3 (other value-chain emissions).

### From Assessment to Roadmap

#### Inputs

A roadmap draws on several evidence streams:

- Maturity-assessment scores by dimension, current versus target level.
- Peer and best-practice benchmark gaps.
- Materiality results (how sustainability issues affect the business and how the business affects people and the environment).
- Regulatory and customer requirements.
- Risk register and scenario analysis.
- Feedback from ratings, assurance providers, and auditors.

#### Gap Definition

For each maturity dimension $d$, the gap is the difference between the target and current levels:

$$G_d = L_d^{\text{target}} - L_d^{\text{current}}$$

Gaps are an input to prioritization, not a priority list. A large gap in a low-materiality dimension may deserve less effort than a small gap in a critical one.

#### Prioritization

Score each candidate initiative $i$ against weighted criteria $k$ and divide by effort $E_i$:

$$P_i = \frac{\sum_{k} w_k \, s_{i,k}}{E_i}, \qquad \sum_k w_k = 1$$

| Criterion | Question | Illustrative Weight |
| --- | --- | --- |
| Strategic fit | Does it advance material objectives? | 0.30 |
| Risk reduction | Does it reduce regulatory, physical, or reputational risk? | 0.20 |
| Stakeholder and regulatory pull | Is it expected by customers, investors, or regulators? | 0.20 |
| Financial value | Cost savings, revenue, or avoided cost | 0.20 |
| Feasibility | Capability, technology readiness, and organizational readiness | 0.10 |

Weights are a judgment and should be agreed with leadership before scoring. Use the scores as a starting point for discussion, not as a replacement for it.

#### Sequencing and Dependencies

Dependencies determine the minimum duration of the program. If a roadmap is modelled as a network of activities with durations $d_j$, the critical path is the longest dependent chain:

$$T_{\text{program}} = \max_{\text{paths } \pi} \sum_{j \in \pi} d_j$$

Delaying any activity on the critical path delays the whole program. Typical dependency patterns are:

- Governance and ownership precede target-setting.
- A reliable baseline inventory precedes credible targets.
- Targets precede capital allocation.
- Data pipelines precede assured reporting.
- Supplier segmentation precedes supplier engagement programs.

### Roadmap Architecture

#### Horizons

A three-horizon structure balances quick wins with long-term transformation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="100%" role="img" aria-labelledby="hz-title">
<title id="hz-title">Three-Horizon Roadmap Structure (svg_diagram)</title>
<rect x="0" y="0" width="780" height="420" fill="#f8fafc" stroke="#cbd5e1" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#0f172a">Three-Horizon Roadmap Structure (svg_diagram)</text>
<line x1="30" y1="380" x2="750" y2="380" stroke="#475569" stroke-width="2" />
<rect x="40" y="270" width="210" height="110" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="145" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">H1 Foundation</text>
<text x="145" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">0 to 12 months</text>
<text x="145" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Governance and owners</text>
<text x="145" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Baseline and data</text>
<text x="145" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Quick wins</text>
<rect x="285" y="190" width="210" height="190" fill="#bbf7d0" stroke="#166534" stroke-width="2" />
<text x="390" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">H2 Scale</text>
<text x="390" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">1 to 3 years</text>
<text x="390" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Scale initiatives</text>
<text x="390" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Targets and trajectories</text>
<text x="390" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Supplier engagement</text>
<text x="390" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Assured reporting</text>
<rect x="530" y="110" width="210" height="270" fill="#fde68a" stroke="#b45309" stroke-width="2" />
<text x="635" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">H3 Transform</text>
<text x="635" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">3 to 10 years</text>
<text x="635" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Structural transformation</text>
<text x="635" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Capital reallocation</text>
<text x="635" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Business model shifts</text>
<text x="635" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Value-chain decarbonization</text>
<text x="635" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Adaptive re-planning</text>
<polyline points="145,255 390,175 635,95" fill="none" stroke="#334155" stroke-width="2.5" stroke-dasharray="6,4" marker-end="url(#hz-arrow)" />
<text x="700" y="88" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#334155">Rising maturity</text>
<text x="390" y="408" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#334155">Each horizon ends at a stage gate: reassess maturity, benchmark, re-plan.</text>
</svg>

#### Initiative Definition

Every initiative in the roadmap should carry the same fields so that the portfolio can be managed consistently:

| Field | Content |
| --- | --- |
| Objective | The outcome in one sentence |
| KPI links | Which scorecard or maturity measures it moves |
| Baseline and target | Starting value, target value, dates |
| Owner | A single accountable person |
| Budget | Capital and operating cost, with funding source |
| Milestones and gates | Decision points and approval criteria |
| Dependencies | Predecessors and shared resources |
| Risks | Technology, cost, regulatory, supply, and capacity risks, with mitigations |
| Benefit tracking | How and when benefits are verified |

#### Illustrative Roadmap Schedule

```mermaid
gantt
    title Illustrative Roadmap Across Three Horizons
    dateFormat YYYY-MM-DD
    axisFormat %Y
    section Governance
    Assign owners and set review cadence       :g1, 2027-01-01, 120d
    Embed roadmap in planning cycle            :g2, after g1, 365d
    section Data and Digital
    Baseline inventory and data contracts      :d1, 2027-01-01, 240d
    Automate KPI pipelines                     :d2, after d1, 540d
    section Decarbonization
    Efficiency quick wins                      :c1, 2027-03-01, 365d
    Electrification program                    :c2, after c1, 900d
    section Supply Chain
    Supplier segmentation and engagement       :s1, 2027-06-01, 720d
    section Reporting and Assurance
    Assured reporting readiness                :r1, 2028-01-01, 540d
    Annual maturity reassessment               :milestone, m1, 2027-12-31, 0d
```

The schedule is a template. Real durations depend on organization size, procurement lead times, and regulatory timelines.

#### Stage Gates

| Gate | Purpose | Typical Evidence |
| --- | --- | --- |
| G0 Idea | Confirm strategic relevance | Short concept note linked to objectives |
| G1 Feasibility | Test technical and organizational viability | Feasibility study, risk assessment |
| G2 Business case | Approve funding | Cost, benefit, abatement or impact estimates, sensitivity analysis |
| G3 Implementation | Release resources and start | Project plan, owner, monitoring plan |
| G4 Benefits verification | Confirm results | Measured data, comparison with baseline |

### Targets and Trajectories

#### Target Design

Define for each target the metric, the scope or boundary, the base year, the end year, the interim milestones, and whether it is absolute or intensity-based. Absolute targets constrain total impact, whereas intensity targets can be met while totals rise.

#### Trajectory Shapes

For a base value $B$, a target value $T_N$ reached over $N$ years, and time $t$:

- **Linear path:** $T_t = B - \dfrac{B - T_N}{N}\,t$
- **Compound path:** $T_t = B(1-r)^t$, where $r = 1 - \left(\dfrac{T_N}{B}\right)^{1/N}$

Worked example: base emissions of 100 ktCO2e, a 50% reduction over five years.

- Linear path: 90, 80, 70, 60, 50 ktCO2e. Cumulative emissions over the five years are 350 kt.
- Compound path: $r \approx 12.9\%$, giving about 87.1, 75.8, 66.0, 57.4, 50.0 ktCO2e. Cumulative emissions are about 336 kt.

Both paths reach the same end point, but the front-loaded compound path emits roughly 4% less cumulatively. When the climate-relevant quantity is cumulative emissions, early action has measurable value.

#### Marginal Abatement Cost

A marginal abatement cost (MAC) puts different decarbonization options on a common basis. For initiative $i$ with capital cost $C_i$, life $n_i$ years, annual operating savings $S_i$, and annual abatement $A_i$ (in tCO2e):

$$\text{MAC}_i = \frac{C_i \cdot \text{CRF}(r, n_i) - S_i}{A_i}, \qquad \text{CRF}(r,n) = \frac{r(1+r)^n}{(1+r)^n - 1}$$

Here CRF is the capital recovery factor, which converts capital cost into an equivalent annual cost at discount rate $r$. A negative MAC means the initiative saves money in addition to cutting emissions.

**Example**

This sketch ranks fictional initiatives by MAC and tests them against an internal shadow carbon price. All inputs are placeholders. Real analyses also need verified energy baselines, rebound effects, interaction between measures, and grid-factor assumptions.

```python
from dataclasses import dataclass

RATE = 0.08
CARBON_PRICE = 120.0   # EUR per tCO2e, internal shadow price (illustrative)

@dataclass
class Initiative:
    name: str
    capex: float
    life_years: int
    annual_saving: float    # positive = saving, negative = extra cost
    abatement_t: float

def crf(rate: float, n: int) -> float:
    return rate * (1 + rate) ** n / ((1 + rate) ** n - 1)

def annual_cost(i: Initiative) -> float:
    return i.capex * crf(RATE, i.life_years) - i.annual_saving

portfolio = [
    Initiative("LED and controls retrofit", 1_200_000, 12, 250_000, 1_500),
    Initiative("Heat pump boilers",         4_000_000, 20, 100_000, 3_000),
    Initiative("Renewable PPA",                     0, 10, -180_000, 5_000),
    Initiative("Fleet electrification",     3_000_000,  8, 120_000,   800),
    Initiative("Process heat recovery",       900_000, 15, 150_000, 1_100),
]

ranked = sorted(portfolio, key=lambda i: annual_cost(i) / i.abatement_t)

print(f"{'Initiative':<28}{'EUR/t':>8}{'Cum tCO2e':>11}{'<=Price':>9}")
cum = total_cost = 0.0
for i in ranked:
    mac = annual_cost(i) / i.abatement_t
    cum += i.abatement_t
    ok = mac <= CARBON_PRICE
    if ok:
        total_cost += annual_cost(i)
    print(f"{i.name:<28}{mac:>8.1f}{cum:>11,.0f}{'yes' if ok else 'no':>9}")

approved = sum(i.abatement_t for i in ranked if annual_cost(i) / i.abatement_t <= CARBON_PRICE)
print(f"\nApproved abatement: {approved:,.0f} tCO2e/yr at net annual cost EUR {total_cost:,.0f}")
```

**Output**

```text
Initiative                     EUR/t  Cum tCO2e  <=Price
LED and controls retrofit      -60.5      1,500      yes
Process heat recovery          -40.8      2,600      yes
Renewable PPA                   36.0      7,600      yes
Heat pump boilers              102.5     10,600      yes
Fleet electrification          502.6     11,400       no

Approved abatement: 10,600 tCO2e/yr at net annual cost EUR 351,790
```

A MAC ranking is only one lens. Fleet electrification fails the price test here, but it might still be justified by regulation, customer requirements, or expected falling costs. Treat those as explicit overrides with documented rationale, not as exceptions to the model.

#### Standards and Disclosure Context for Transition Plans

Transition-plan expectations are moving, and the roadmap should be designed so that it is useful whichever disclosure regime applies.

- **SBTi.** The Science Based Targets initiative (SBTi) validates corporate climate targets. It published version 2.0 of its Corporate Net-Zero Standard on 11 June 2026. Companies can keep using the current standard through 31 December 2027, with version 2.0 expected to be mandatory for new targets from January 2028. SBTi describes the new version as shifting emphasis from setting targets toward implementing them. Roadmaps should therefore show implementation evidence, not only target statements. [sbti corporate net zero standard version 2 0 published +2](https://sustainability.slaughterandmay.com/post/102n7l4/sbti-corporate-net-zero-standard-version-2-0-published)
- **ISSB.** The International Sustainability Standards Board (ISSB) issues IFRS S1 and S2. IFRS S2 does not mandate a transition plan, but it requires disclosure of material information about climate-related risks and opportunities, including details of the entity's climate-related transition. It requires information about any transition plan an entity has, not the plan itself. The IFRS Foundation published guidance in 2025 on such disclosures, building on materials from the Transition Plan Taskforce and covering both mitigation and adaptation. [www.theaccountant online +2](https://www.theaccountant-online.com/?p=20992)
- **GRI.** The Global Reporting Initiative (GRI) publishes modular reporting standards. GRI 102: Climate Change 2025 has an effective date of 1 January 2027. It includes a disclosure requiring a description of the transition plan, including policies and actions to mitigate climate change. [globalreporting](https://globalreporting.org/pdf.ashx?id=29514)[globalreporting](https://www.globalreporting.org/publications/documents/english/gri-102-climate-change-2025/)
- **EU rules.** The EU's Corporate Sustainability Reporting Directive (CSRD) and its European Sustainability Reporting Standards (ESRS) have been simplified. The Omnibus I directive was published in the Official Journal on 26 February 2026 and entered into force on 18 March 2026, with member states required to transpose the CSRD provisions by 19 March 2027. It also removed the requirement for reasonable assurance of sustainability reports. Summaries of the agreement report that mandatory climate transition plans under the CSRD were removed. Scope estimates vary by source: one summary cites roughly 6,000 of the largest EU companies in scope, while another cites approximately 5,000. A PwC presentation dated 8 September 2026 lists the revised ESRS as adopted on 3 July 2026. Confirm current obligations with counsel, because national transposition and delegated acts continue to evolve. [simplified european reporting standards esrs +5](https://www.zevero.earth/blog/simplified-european-reporting-standards-esrs)

The practical consequence is that a roadmap's value no longer depends on a single mandatory template. A transition roadmap that is board-approved, funded, and evidenced by data remains useful for management, investors, customers, ratings, and any applicable disclosure regime.

### Governance and Delivery

#### Roles

| Role | Responsibilities |
| --- | --- |
| Board or board committee | Approves strategy and major roadmap changes; reviews progress at least annually |
| Executive sponsor | Owns the roadmap and resolves cross-functional conflicts |
| Program office | Maintains the initiative registry, schedule, dependencies, and reporting |
| Initiative owners | Deliver outcomes and report status honestly |
| Finance | Aligns budgets, validates business cases, applies internal carbon price |
| Data and controls team | Maintains KPI definitions, lineage, and assurance readiness |
| Internal audit | Tests controls and verifies benefit claims |

#### Funding Mechanisms

- Capital envelopes ring-fenced for decarbonization and resilience.
- An **internal carbon price** applied in investment decisions, either as a shadow price (used in evaluation) or an internal fee (actually charged to business units) [design choice].
- Sustainability criteria embedded in standard budgeting and capital approval rather than a separate pot only.
- Staged funding released at stage gates against verified progress.

#### Risk and Adaptive Planning

| Risk | Example | Response |
| --- | --- | --- |
| Technology | Heat-pump performance below plan | Pilot first; stage-gate scale-up |
| Cost | Electrification costs rise | Scenario analysis; trigger points for re-evaluation |
| Regulatory | Reporting or target standards change | Monitor changes; keep modular mappings |
| Data | Supplier data unavailable | Phased data requirements; estimates flagged by quality tier |
| Supply chain | Supplier cannot meet requirements | Capability-building support; alternate sourcing |
| Capacity | Too many concurrent initiatives | Portfolio limit; sequencing by critical path |
| Rebound | Efficiency savings offset by higher activity | Track absolute totals alongside intensity |

Use **signposts**, measurable conditions that trigger a plan review, such as a technology cost falling below a threshold or a regulation taking effect. Signposts turn "we will revisit if things change" into an operational mechanism.

### Continuous Improvement Mechanics

#### The Improvement Cycle

The Plan-Do-Check-Act (PDCA) cycle is the standard structure for continual improvement. It underpins ISO 50001 for energy management and is also used in ISO 9001 for quality management and ISO 14001 for environmental management. [ipoint-systems](https://go.ipoint-systems.com/blog/new-standard-iso-50001-for-energy-management-places-increased-demands-on-companies)

```mermaid
flowchart LR
    P["Plan: gap analysis, targets, initiatives, KPIs"] --> D["Do: execute initiatives, capture data"]
    D --> C["Check: KPI review, benchmark, audit, benefit verification"]
    C --> A["Act: adjust plan, standardize wins, escalate blockers"]
    A --> P
    C --> L["Learning register"]
    L --> P
```

| Phase | Sustainability Activities |
| --- | --- |
| Plan | Materiality refresh, gap analysis, target-setting, initiative selection, KPI definition |
| Do | Implement initiatives, train staff, engage suppliers, collect data |
| Check | Review KPIs against trajectory, verify benefits, run internal audits, benchmark against peers |
| Act | Reallocate resources, revise targets or timelines, standardize what works, retire what does not |

#### Management System Anchors

Management-system standards give the improvement cycle an auditable form:

- ISO 50001:2018 requires organizations to demonstrate continual energy performance improvement, but it does not define how much improvement to achieve. The organization sets its own levels. [iso](https://dgn.isolutions.iso.org/standard/69426.html)
- Amendment 1 to ISO 50001:2018, published in 2024, introduced climate action changes. Among other changes, climate change must be considered as an external factor in the context of the organization. [sis](https://www.sis.se/en/produkter/sociology-services-company-organization/company-organization-and-management/management-systems/SS-EN-ISO-500012018A12024/)[ipoint-systems](https://go.ipoint-systems.com/blog/new-standard-iso-50001-for-energy-management-places-increased-demands-on-companies)
- ISO 14001:2015 also has an Amendment 1 from 2024, listed alongside the ISO 50001 amendment in national adoptions. [evs](https://www.evs.ee/en/evs-en-iso-50001-2018-a1-2024-consolidated)

A certified management system is not required to run a roadmap. It is one way to build routines (internal audits, management review, corrective action) that sustain improvement over time.

#### Cadence

| Cycle | Frequency | Focus | Decisions |
| --- | --- | --- | --- |
| Operational | Monthly or continuous | KPI dashboards, alerts, project status | Corrective actions |
| Tactical | Quarterly | Roadmap progress, dependencies, benefits, risks | Resource shifts, gate approvals |
| Strategic | Annual | Maturity reassessment, benchmark refresh, materiality update, target review | Roadmap re-baselining |
| Event-driven | As needed | Regulation change, acquisition, major incident, technology shift | Replanning |

A maturity reassessment is typically annual. How long a level change takes depends on the dimension and the organization's starting point, and a rough planning assumption of 12 to 24 months per level is only an inference from practice, not a standard [Inference].

#### Methods for Improvement

- **Kaizen and lean:** frontline, incremental improvement of processes, including waste, energy, and water.
- **DMAIC (Define, Measure, Analyze, Improve, Control):** structured problem-solving for recurring performance issues.
- **Retrospectives and after-action reviews:** structured learning from completed initiatives.
- **Double-loop learning:** questioning the underlying assumptions and goals, not only the execution. For example, asking whether the right target is being pursued, not only whether the current target is on track.

#### Statistical Monitoring of KPIs

Control charts help distinguish normal variation from real change. For a baseline mean $\bar{x}$ and sample standard deviation $s$, a standardized value is:

$$z_t = \frac{x_t - \bar{x}}{s}$$

Signals are commonly defined as $|z_t| > 2$ or $3$, or as runs of consecutive points on one side of the mean. Real KPIs often have seasonality, weather dependence, and trend, so normalize first, for example by regressing energy use on degree days and production volume.

**Example**

This sketch flags a sustained improvement in energy intensity after an initiative. The data are fictional, and the method assumes a stable baseline with roughly independent observations, which may not hold for real data.

```python
from statistics import mean, stdev

baseline = [100, 102, 98, 101, 99, 103, 97, 100]   # kWh per unit, months 1-8
after = {9: 98, 10: 96, 11: 95, 12: 94, 13: 94, 14: 93}

mu, sd = mean(baseline), stdev(baseline)           # sample standard deviation

for month, value in after.items():
    z = (value - mu) / sd
    if z < -2:
        label = "improvement signal"
    elif z > 2:
        label = "regression signal"
    else:
        label = "within limits"
    print(f"M{month:<3} {value:>4}  z={z:+.1f}  {label}")
```

**Output**

```text
M9     98  z=-1.0  within limits
M10    96  z=-2.0  within limits
M11    95  z=-2.5  improvement signal
M12    94  z=-3.0  improvement signal
M13    94  z=-3.0  improvement signal
M14    93  z=-3.5  improvement signal
```

The shift becomes statistically distinguishable from baseline noise from month 11. A control-chart signal does not prove causation. Confirm with engineering evidence and check that production mix, weather, and metering changes do not explain the shift.

#### Benefit Realization

Track planned versus verified benefits to learn how reliable forecasts are:

$$\text{Realization}_i = \frac{\text{verified benefit}_i}{\text{planned benefit}_i}$$

Values consistently below 1 indicate optimistic business cases or execution problems. Values above 1 can reveal conservative planning. Feed the pattern back into future business-case assumptions.

### Digital Enablement

A roadmap that lives only in slides cannot be tracked or audited. Treat it as a managed dataset linked to KPIs and financial data.

#### Roadmap as Data

```yaml
roadmap:
  version: "2027.1"
  initiatives:
    - id: INI-05
      name: "Process heat recovery"
      objective: "Cut Scope 1 emissions at Site A"
      horizon: H2
      owner: head_of_operations
      kpis: [INT-1]
      baseline: {year: 2025, value: 50.0, unit: ktCO2e}
      target:   {year: 2028, value: 35.0, unit: ktCO2e}
      budget:   {capex_eur: 900000, annual_saving_eur: 150000}
      milestones:
        - {name: "Feasibility approved", gate: G1, due: 2027-03-31}
        - {name: "Business case approved", gate: G2, due: 2027-06-30}
      dependencies: [INI-01]
      benefit_tracking:
        planned_abatement_t: 1100
        verification: "metered fuel use, annual"
```

#### Portfolio Tracking in SQL

```sql
CREATE TABLE initiative (
  id                  TEXT PRIMARY KEY,
  name                TEXT NOT NULL,
  owner               TEXT NOT NULL,
  horizon             TEXT NOT NULL,
  status              TEXT NOT NULL,
  planned_abatement_t NUMERIC NOT NULL,
  verified_abatement_t NUMERIC
);

CREATE TABLE milestone (
  initiative_id TEXT NOT NULL REFERENCES initiative(id),
  name          TEXT NOT NULL,
  gate          TEXT,
  due_date      DATE NOT NULL,
  completed_on  DATE,
  PRIMARY KEY (initiative_id, name)
);

-- Benefit realization, lowest first
SELECT id, name, planned_abatement_t, verified_abatement_t,
       ROUND(100.0 * verified_abatement_t / planned_abatement_t, 0) AS realization_pct
FROM initiative
WHERE verified_abatement_t IS NOT NULL
ORDER BY realization_pct;
```

**Output**

```text
id      | name                       | planned | verified | realization_pct
--------+----------------------------+---------+----------+----------------
INI-03  | Renewable PPA              |    5000 |     4000 |              80
INI-01  | LED and controls retrofit  |    1500 |     1320 |              88
INI-05  | Process heat recovery      |    1100 |     1210 |             110
```

#### Design Principles

- **One initiative registry** linked to the KPI registry, the budget system, and the risk register.
- **Verified benefits ledger** that separates forecast, committed, and verified values.
- **Version control** for roadmap changes with approval history, so re-baselining is visible rather than silent.
- **Automated alerts** for slipped milestones, off-trajectory KPIs, and expiring approvals.
- **Scenario modelling** that lets the team test different cost, price, and regulatory assumptions. Models used for decisions need documented assumptions and review, and results may vary by assumption set.

### Roadmap Quality Checklist

| Check | Question |
| --- | --- |
| Strategic link | Is every initiative tied to a material objective? |
| Baseline | Is there a verified starting point? |
| Ownership | Does each initiative have one accountable owner? |
| Funding | Is the budget committed, conditional, or unfunded, and is that visible? |
| Dependencies | Are critical-path items identified? |
| Evidence | Are benefit verification methods defined in advance? |
| Governance | Are gates, review cadence, and escalation paths defined? |
| Flexibility | Are signposts and re-planning triggers defined? |
| Data | Can progress be measured from governed sources? |
| Communication | Are internal and external claims consistent with verified progress? |

### Common Pitfalls

- **Roadmap as report.** A document without owners, budget, and review does not change behavior.
- **Targets without pathways.** Ambitious end-states with no funded initiatives or interim milestones.
- **Skipping data foundations.** Launching large programs before a reliable baseline exists.
- **Quick wins only.** Early efficiency gains deliver savings, but structural change usually needs longer-lead capital and redesign.
- **Over-reliance on offsets or removals.** Using compensation to substitute for reduction.
- **Ignoring rebound and burden-shifting.** Savings in one area offset elsewhere, or problems moved up or down the value chain.
- **Silent re-baselining.** Changing baselines or targets without disclosure undermines trust.
- **No stop mechanism.** Initiatives that underperform are never retired.
- **Single-point owner dependency.** Knowledge and accountability concentrated in one person.
- **Claims ahead of evidence.** Announcing progress before it is verified, which creates greenwashing risk under consumer-protection and disclosure rules in many jurisdictions. Involve legal review.

### Maturity of Roadmapping and Improvement Practice

The mapping below is an indicative interpretation, not a standard [Inference].

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Initiatives are isolated; no integrated plan; improvement is reactive |
| 2. Reactive | A plan exists mainly to answer customer or regulatory requests; limited tracking |
| 3. Defined | Documented roadmap with owners, milestones, and budget; annual review |
| 4. Managed | Gap-driven prioritization, stage gates, benefit verification, integration with planning and capital budgeting; quarterly reviews |
| 5. Optimizing | Adaptive roadmap with signposts, automated tracking, scenario modelling, systematic learning, and regular maturity-driven replanning |

**Conclusion**

A sustainability roadmap converts assessment findings into a funded, sequenced, and governed portfolio, and continuous improvement keeps that portfolio honest by testing results against plan and adjusting as conditions change. The technical building blocks are gap-driven prioritization, dependency-aware sequencing, defined trajectories and cost-effectiveness analysis, stage gates, verified benefit tracking, and a layered review cadence. Because standards and regulation continue to shift, as the recent changes to SBTi, GRI, ISSB guidance, and EU reporting rules show, the roadmap should be built on data and decision logic that remain useful whichever disclosure template applies. Treat each annual reassessment as the start of the next planning cycle.

**Related Topics**

- Gap analysis methods and maturity-model target setting
- Marginal abatement cost curves and internal carbon pricing
- Science-based and net-zero target-setting standards
- Climate transition plan disclosure under IFRS S2, GRI 102, and EU reporting rules
- Stage-gate and portfolio management for sustainability initiatives
- Plan-Do-Check-Act, DMAIC, and lean improvement methods
- ISO 14001 and ISO 50001 management systems and their 2024 climate amendments
- Statistical process control and weather normalization for energy and emissions KPIs
- Benefit realization management and rebound effects
- Scenario analysis and adaptive planning with signposts
- Sustainability KPI registries, data contracts, and lineage
- Substantiating environmental progress claims