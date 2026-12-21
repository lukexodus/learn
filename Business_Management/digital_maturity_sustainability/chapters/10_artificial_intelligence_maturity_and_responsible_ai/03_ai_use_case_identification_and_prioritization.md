## AI Use Case Identification and Prioritization


### Overview

**AI use case identification** is the structured process of discovering, framing, and documenting opportunities where AI (predictive, generative, or agentic) could improve a decision, process, product, or experience. **AI use case prioritization** is the process of comparing those candidates on value, feasibility, risk, adoptability, and cost (including footprint) so that limited data, engineering, and change capacity is directed to the initiatives most likely to deliver sustained, safe, measurable results.

The two activities form a funnel: broad discovery creates a pool of candidates, screening removes poor fits early, scoring and portfolio balancing select a small set to fund, and stage gates release investment as evidence accumulates. The funnel is continuous; use cases are re-scored as data readiness, regulation, model capability, and business priorities change.

In the context of Digital Maturity and Sustainability, this discipline is where strategy meets constraint. It determines whether AI effort follows business outcomes or technology enthusiasm, whether risk is assessed before build rather than after deployment, and whether compute and energy cost are weighed against benefit. It also provides the channel through which AI can be directed at sustainability outcomes such as energy optimization, waste reduction, and emissions estimation.

**Key Points**

- Start from **decisions, processes, and pain points**, not from technology capabilities. "Where could we use an LLM?" tends to produce solutions in search of problems.
- Prioritization is **multi-criteria**: value alone is insufficient. Data fit, risk tier, adoptability, and total cost determine whether a high-value idea is deliverable.
- Use **gating criteria** (no legal basis for data, unacceptable risk, no business owner) in addition to weighted scores, so a high score cannot override a blocking weakness.
- Estimates at the idea stage are uncertain. Express value and cost as **ranges with confidence levels**, and refine them through stage gates.
- Scores support discussion; they do not replace judgment, dependency analysis, or capacity planning.

### Core Concepts and Terminology

| Term | Definition | Notes |
| --- | --- | --- |
| Use case | A specific application of AI to a defined decision, task, or process, with an owner and measurable outcome | Distinct from a technology ("we need an LLM") or a capability ("forecasting") |
| Opportunity backlog | Catalogued list of candidate use cases at any stage | Maintained by an intake process |
| Value hypothesis | Testable statement linking an AI capability to a decision change and a metric | Basis for the business case |
| Feasibility | Likelihood the use case can be delivered technically with available data, skills, and systems | Includes integration effort |
| Adoptability | Likelihood users will change how they work in response to the output | Frequently the decisive factor |
| Risk tier | Classification of potential harm and regulatory exposure | Drives required controls and review depth |
| Gating criterion | A pass/fail condition that must be met regardless of score | Prevents unsafe or unowned work |
| Quick win | Low-effort, low-risk use case delivering value within a short horizon | Builds credibility; should not dominate the portfolio |
| Foundation use case | Initiative that builds reusable assets (data products, features, platform) | Value is indirect and multi-use-case |
| Build / buy / adopt | Develop in-house, procure a product, or configure vendor capability | Changes cost, risk, and readiness profile |
| Pilot purgatory | Many pilots, few reaching production | Often a prioritization and ownership failure |

### The Identification-to-Portfolio Funnel

```mermaid
flowchart LR
    A[Discovery: Pain points, Processes, Data, Strategy] --> B[Intake and Documentation]
    B --> C{Screen: Gating Criteria}
    C -->|Fail| X[Reject or Park with Reason]
    C -->|Pass| D[Score: Value, Feasibility, Risk, Adoptability, Cost]
    D --> E[Portfolio Balancing and Dependency Analysis]
    E --> F[Select and Fund Stage 1]
    F --> G{Gate: Proof of Concept}
    G --> H{Gate: Pilot with Baseline}
    H --> I[Scale and Operate]
    I --> J[Periodic Value Review]
    J -->|Sustained| I
    J -->|Lost value| K[Retire or Rebuild]
    G -->|Fail| X
    H -->|Fail| X
```

### Identification: Where Use Cases Come From

Multiple discovery channels reduce blind spots. Relying on only one (for example, an innovation workshop) tends to over-represent visible, glamorous ideas and under-represent operational value.

| Channel | Method | Typical Output | Watch For |
| --- | --- | --- | --- |
| Strategy-down | Map corporate objectives and OKRs to decisions that influence them | Use cases tied to strategic outcomes | Overly abstract ideas |
| Process-up | Process mining, value stream mapping, and frontline interviews to find repetitive, high-volume, error-prone, or slow steps | Automation and decision-support candidates | Optimizing a process that should be redesigned |
| Pain-point harvesting | Ticket analysis, complaint themes, rework and exception logs, audit findings | Concrete, evidence-backed problems | Symptoms mistaken for root causes |
| Data-out | Review of high-quality, underused data assets for decision value | Candidates with strong data fit | Solutions without a decision owner |
| Customer and product | Journey analysis, product telemetry, support transcripts | Personalization, service, and product features | Privacy and consent constraints |
| Risk and compliance | Controls monitoring, fraud, safety, and regulatory reporting burdens | Detection and assurance use cases | High risk tier and explainability needs |
| Sustainability and operations | Energy, water, waste, logistics, and asset-health data | Efficiency and emissions-reduction use cases | Data quality of environmental sources |
| Technology-in | Review of new model capabilities mapped to existing problems | Opportunities enabled by new tooling | Capability-first thinking; hype |
| Bottom-up crowdsourcing | Idea submission portals, hackathons, champions network | Broad engagement and shadow-AI demand signals | Duplicate and unscoped ideas |
| Peer and market scanning | Industry cases, vendor roadmaps, standards bodies | External reference points | Survivorship bias in published case studies |

#### Discovery Techniques

- **Decision inventory**: list recurring decisions (pricing, credit, routing, staffing, maintenance, procurement) with owner, frequency, data used, cost of errors, and current method. High-frequency, high-cost-of-error decisions with measurable outcomes are strong candidates.
- **Process pain scoring**: rate processes on volume, manual effort, error rate, cycle time, and exception handling.
- **Task decomposition for generative AI**: break roles into tasks and assess each for suitability (drafting, summarizing, classification, extraction, search), recognizing that augmenting tasks usually differs from automating roles.
- **Data asset review**: for each valuable dataset, ask which decisions it could improve.
- **Shadow AI discovery**: what staff are already using AI tools for reveals demand and risk. Treat as input to intake rather than as an enforcement exercise.
- **Pre-mortem**: for each candidate, ask "assume this failed in 18 months; why?" to expose adoption, data, and risk issues early.

#### AI Suitability Screen

Not every problem needs AI. A quick screen avoids unnecessary complexity.

| Question | If "No" |
| --- | --- |
| Is there a clear decision or task that changes based on the output? | Reframe or reject |
| Is the problem poorly served by simple rules, reporting, or process redesign? | Prefer the simpler solution |
| Is relevant data available, legally usable, and sufficiently representative? | Defer; invest in data first |
| Can quality be measured against ground truth or reviewer judgment? | Defer until evaluation is feasible |
| Is the cost of errors tolerable with the planned human oversight? | Re-tier risk or reject |
| Is there a business owner willing to act on results? | Do not proceed |

[Inference] A meaningful share of candidate ideas are better solved by process change, analytics, or rules than by machine learning, and an explicit "simpler alternative" check usually reduces cost and footprint.

### Use Case Documentation: The Canvas

A consistent template makes ideas comparable and surfaces gaps early.

| Field | Content |
| --- | --- |
| Title and ID | Short name and unique identifier |
| Business owner and sponsor | Accountable people |
| Problem and decision | Which decision or task changes, and for whom |
| Value hypothesis | "If we provide [capability] to [users] to inform [decision], then [metric] changes by [amount] in [time] because [mechanism]" |
| Baseline | Current performance and how measured |
| AI approach | Predictive, generative, optimization, agentic; build/buy/adopt; simpler alternative considered |
| Data | Sources, owners, quality, legal basis, sensitivity, representativeness |
| Users and workflow | Where output appears, what action follows, what happens on disagreement |
| Risk tier and concerns | Impact on people, safety, legal exposure, reputation; oversight design |
| Evaluation plan | Metrics, test data, acceptance thresholds |
| Dependencies | Platform, integration, data products, other use cases |
| Cost estimate | Build, run, change, data, governance, estimated footprint |
| Value estimate | Range, benefit type (hard or soft, cashable or not), confidence |
| Timeline | Stage durations and key milestones |
| Reversibility | Rollback or switch-off plan |
| Sustainability angle | Environmental benefit and footprint, if relevant |

**Example**

A structured use case record (illustrative values; field names and numbers are invented):

```yaml
use_case:
  id: UC-0042
  title: Predictive maintenance for chiller units
  business_owner: facilities-operations-manager
  sponsor: coo-office
  decision: Which units to inspect or service in the next 14 days
  value_hypothesis: >
    If maintenance planners receive weekly failure-risk rankings,
    then unplanned downtime hours will fall 20-30% within 12 months,
    because inspections are targeted at degrading units.
  baseline:
    metric: unplanned_downtime_hours_per_month
    value: 120
    source: cmms_work_orders
  approach:
    type: predictive_classification
    sourcing: build
    simpler_alternative_considered: threshold alarms on vibration and temperature
  data:
    sources: [sensor_timeseries, cmms_work_orders]
    quality_status: partial   # sensor gaps on 15% of units
    legal_basis: not_personal_data
  risk_tier: low   # no individual impact; human review before action
  value_range_annual: {low: 150000, high: 400000, confidence: medium}
  cost_range: {build: 180000, run_annual: 60000}
  estimated_footprint: small   # batch scoring weekly
  dependencies: [sensor_data_product, cmms_integration]
  gating:
    owner_named: true
    data_legal: true
    risk_acceptable: true
```

### Prioritization Criteria

| Criterion | Guiding Questions | Typical Scoring Evidence |
| --- | --- | --- |
| Value | How large and certain is the benefit? Is it hard (financial) or soft? Who owns it? | Sized business case, baseline, finance review |
| Strategic fit | Does it support stated corporate priorities and sustainability targets? | Mapping to objectives |
| Data readiness | Is data available, governed, legal, representative, and timely? | Catalog entries, quality metrics, lineage |
| Technical feasibility | Is the approach proven for similar problems? Integration complexity? | Prototype evidence, architecture review |
| Adoptability | Sponsor strength, user readiness, workflow integration | Stakeholder assessment, user research |
| Risk | Consequences of errors, bias, misuse, regulatory tier | Risk tiering, privacy impact screen |
| Cost and effort | Build, run, change, and governance cost; skills needed | Estimates with ranges |
| Time to value | How soon is measurable impact credible? | Stage plan |
| Reuse and platform leverage | Will components serve other use cases? | Dependency mapping |
| Footprint | Compute, storage, and energy relative to simpler approaches | Estimates with disclosed method |
| Reversibility | Can it be rolled back or switched off safely? | Operational design |

#### Gating Criteria (Pass/Fail)

Apply before scoring. A use case failing a gate is parked or redesigned, not ranked.

| Gate | Fail Condition |
| --- | --- |
| Ownership | No named business owner willing to act on and be accountable for results |
| Data legality | No lawful basis or contractual right to use required data |
| Risk acceptability | Risk tier exceeds organizational appetite or prohibited under applicable regulation |
| Evaluability | No feasible way to measure quality before and after deployment |
| Oversight | High-impact decisions with no workable human oversight or appeal path |
| Security and privacy | Unresolved exposure of sensitive data (for example, to external model providers) |

Regulatory prohibitions and high-risk classifications (for example under the EU AI Act, where in scope) depend on jurisdiction and system characteristics and change over time; confirm with legal counsel.

### Scoring Methods

#### Weighted Scoring Model

$$S_u = \sum_{k=1}^{K} w_k \, s_{u,k}, \qquad \sum_{k=1}^{K} w_k = 1$$

where $s_{u,k}$ is the score (for example 1 to 5) of use case $u$ on criterion $k$, and $w_k$ is the weight. Weights are a governance decision and should reflect organizational strategy and risk appetite.

#### Value-versus-Feasibility Matrix

A two-axis view groups candidates into action categories:

| Quadrant | Value | Feasibility | Typical Action |
| --- | --- | --- | --- |
| Prioritize now | High | High | Fund and deliver |
| Strategic bets | High | Low | Invest in enabling data and capability; stage-gate carefully |
| Quick wins | Low to medium | High | Deliver if cheap and low risk; avoid crowding out larger value |
| Deprioritize | Low | Low | Park or reject |

```mermaid
quadrantChart
    title Value versus Feasibility
    x-axis Low Feasibility --> High Feasibility
    y-axis Low Value --> High Value
    quadrant-1 Prioritize now
    quadrant-2 Strategic bets
    quadrant-3 Deprioritize
    quadrant-4 Quick wins
    Predictive maintenance: [0.72, 0.78]
    Demand forecasting: [0.65, 0.70]
    Support ticket summarization: [0.85, 0.40]
    Autonomous procurement agent: [0.25, 0.80]
    Marketing copy generator: [0.80, 0.25]
    Legacy document digitization: [0.30, 0.30]
```

The positions above are illustrative and not derived from data.

#### Risk-Adjusted Expected Value

$$E[B] = p_{\text{tech}} \cdot p_{\text{adopt}} \cdot p_{\text{impact}} \cdot B_{\text{full}}$$

where the probabilities represent chances of technical delivery, user adoption, and realized impact, and $B_{\text{full}}$ is the full-potential benefit. The probabilities are judgment inputs and should be documented and revisited as evidence accumulates.

A simple risk-adjusted value-to-cost ratio supports comparison:

$$RVC_u = \frac{E[B_u]}{TCO_u}, \qquad TCO = C_{\text{build}} + \sum_{t=1}^{T}\left(C_{\text{run},t} + C_{\text{maint},t}\right) + C_{\text{change}} + C_{\text{retire}}$$

#### Other Prioritization Techniques

| Technique | Description | Best Used For | Caveat |
| --- | --- | --- | --- |
| RICE-style (reach, impact, confidence, effort) | Score = (reach × impact × confidence) / effort | Product and feature-oriented use cases | Needs consistent units across candidates |
| WSJF (weighted shortest job first) | Cost of delay divided by job size | Sequencing when delay cost is quantifiable | Cost of delay is hard to estimate |
| MoSCoW | Must, should, could, won't | Coarse triage | Little discrimination within bands |
| Pairwise comparison / AHP | Derive weights from pairwise criteria comparisons | Calibrating weights with stakeholders | Effort grows with criteria count |
| Portfolio optimization | Maximize value subject to budget, capacity, and risk constraints | Larger portfolios with explicit constraints | Depends on estimate quality |
| Real options thinking | Treat early stages as buying information | High-uncertainty bets | Requires disciplined stage gates |

**Example**

An illustrative scoring workflow with gating, risk adjustment, and a capacity-constrained selection (all values invented for demonstration):

```python
import pandas as pd

uc = pd.DataFrame({
    "use_case": ["Predictive maintenance", "Demand forecasting", "Ticket summarization",
                 "Procurement agent", "Marketing copy generator"],
    "value":        [4, 4, 2, 5, 1],
    "feasibility":  [4, 4, 5, 2, 5],
    "data_ready":   [3, 4, 4, 2, 5],
    "adoptability": [4, 3, 4, 2, 3],
    "risk_score":   [4, 4, 4, 2, 4],   # higher = lower risk (safer)
    "cost_score":   [3, 3, 5, 2, 5],   # higher = cheaper
    "footprint_score": [4, 4, 3, 2, 4],# higher = smaller footprint
    "owner_named":  [True, True, True, False, True],
    "risk_acceptable": [True, True, True, True, True],
    "effort_pts":   [8, 6, 3, 13, 2],
    "benefit_full": [400_000, 350_000, 90_000, 900_000, 30_000],
    "p_tech":   [0.8, 0.85, 0.9, 0.5, 0.95],
    "p_adopt":  [0.7, 0.7, 0.8, 0.5, 0.6],
    "p_impact": [0.8, 0.8, 0.7, 0.6, 0.5],
})

weights = {"value": 0.25, "feasibility": 0.15, "data_ready": 0.15,
           "adoptability": 0.15, "risk_score": 0.10, "cost_score": 0.10, "footprint_score": 0.10}

uc["gate_pass"] = uc["owner_named"] & uc["risk_acceptable"]
uc["weighted_score"] = sum(uc[c] * w for c, w in weights.items())
uc["expected_benefit"] = uc["benefit_full"] * uc["p_tech"] * uc["p_adopt"] * uc["p_impact"]

eligible = uc[uc["gate_pass"]].sort_values("weighted_score", ascending=False).copy()

capacity = 15   # available effort points this planning cycle (illustrative)
selected, used = [], 0
for _, r in eligible.iterrows():
    if used + r["effort_pts"] <= capacity:
        selected.append(r["use_case"]); used += r["effort_pts"]

print(uc[["use_case", "gate_pass", "weighted_score", "expected_benefit"]].round(2).to_string(index=False))
print("Selected within capacity:", selected, "| effort used:", used)
```

**Output**

The script flags the procurement agent as failing the ownership gate, so it is excluded despite its high value score, and ranks the remaining candidates by weighted score. It then selects candidates in rank order until the effort capacity is reached. Real selection should also consider dependencies (for example a shared data product), risk concentration, and strategic balance rather than a greedy rule alone.

### Estimating Value and Cost at the Idea Stage

- Express estimates as **ranges** (low, expected, high) with a stated confidence level, and tighten them as stages complete.
- Distinguish **hard versus soft** and **cashable versus non-cashable** benefits. Time saved is non-cashable unless capacity is actually reallocated or removed.
- Anchor value to a **baseline** and a plausible **counterfactual**, and involve finance early to validate unit economics and avoid double counting across initiatives.
- Include **run cost**, **change management**, **data remediation**, **governance**, and **maintenance** in cost, not only build effort.
- For generative AI, estimate usage-based cost (calls, tokens, context size) at expected volume, and check sensitivity to price and usage growth.
- Use **three-point estimation** for effort and benefit:

$$E = \frac{O + 4M + P}{6}$$

where $O$, $M$, and $P$ are optimistic, most likely, and pessimistic estimates. This is a planning approximation, and its value lies in prompting explicit uncertainty.

### Risk and Responsible AI Screening During Prioritization

Risk screening belongs in intake, since retrofitting controls after build is costly.

| Screening Question | Why It Matters |
| --- | --- |
| Does the output materially affect individuals (employment, credit, health, access, safety)? | Raises risk tier and oversight needs |
| Does it process personal or sensitive data? | Privacy impact assessment, lawful basis, minimization |
| Could training or evaluation data encode bias or lack representativeness? | Fairness evaluation required |
| Is the system autonomous or does it take actions via tools? | Permissioning, human approval for high-impact actions |
| Will users or affected people need to know AI is involved? | Transparency obligations |
| Does it rely on third-party models or APIs? | Data exposure, vendor terms, exit planning |
| Can errors be detected, corrected, and reversed? | Reversibility and incident response |
| Does it fall under sector rules or AI-specific regulation? | Compliance workload and prohibited practices |

A preliminary **risk tier** (for example low, medium, high) set at intake determines the depth of later review, documentation, and evaluation. Tier definitions should be documented and mapped to applicable regulation and internal policy. Verify current regulatory classifications with legal counsel.

### Portfolio Construction and Balancing

A set of individually high-scoring use cases may still be a poor portfolio. Consider:

| Portfolio Lens | Question |
| --- | --- |
| Horizon balance | Mix of core efficiency, adjacent growth, and transformational bets |
| Risk balance | Not all high-tier or all low-tier; capacity for oversight of high-tier systems |
| Dependency and reuse | Do several use cases share a data product or platform investment that should be sequenced first? |
| Capacity | Data engineering, platform, security, and change management bandwidth |
| Business unit spread | Avoid concentrating benefit and change burden in one area |
| Learning value | Do early use cases build skills and reusable assets? |
| Footprint | Aggregate compute and energy demand relative to benefit |

| Horizon | Character | Typical Treatment |
| --- | --- | --- |
| Core and efficiency | Proven, near-term, incremental | Larger share; delivery focus |
| Adjacent growth | Extends to new segments or processes | Moderate share; staged |
| Transformational | Uncertain, higher potential | Smaller share; strict stage gates |

The shares are organization-specific governance decisions.

#### Dependency Analysis

```mermaid
flowchart TB
    DP1[Data Product: Sensor Telemetry] --> UC1[Predictive Maintenance]
    DP1 --> UC2[Energy Optimization]
    DP2[Data Product: Orders and Inventory] --> UC3[Demand Forecasting]
    DP2 --> UC4[Procurement Optimization]
    PL[Platform: MLOps and Monitoring] --> UC1
    PL --> UC2
    PL --> UC3
    GV[Governance: Risk Tiering and Review] --> UC1
    GV --> UC3
    GV --> UC4
    FS[Shared Feature Store] --> UC3
    FS --> UC4
```

Shared dependencies argue for sequencing foundation work first and for valuing reuse: a modest use case that unlocks a data product used by several later initiatives can outrank a standalone use case with similar direct value.

### Stage Gates and Funding

Stage-gated funding releases investment as evidence accumulates, reducing the cost of failures.

| Stage | Purpose | Gate Evidence |
| --- | --- | --- |
| Idea and screen | Confirm owner, decision, gating criteria | Canvas complete; gates passed |
| Proof of concept | Test technical signal on real data | Offline evaluation versus baseline and simple alternatives |
| Pilot | Test adoption and impact in workflow | Measured effect with control group or credible counterfactual; user acceptance |
| Scale | Productionize, integrate, and monitor | Monitoring, runbooks, risk review, cost per unit confirmed |
| Operate and review | Sustain value | Usage, outcome metrics, value-to-cost ratio, drift and cost review |
| Retire | Decommission when value or fit is lost | Retirement criteria met; data and artifacts disposed per policy |

Define **kill criteria** up front so that stopping is a normal, expected outcome rather than a failure of the team. Track conversion between stages: a large pilot pool with few reaching production usually indicates weak ownership, data readiness, or integration planning rather than modeling difficulty.

### Build, Buy, or Adopt Considerations

| Option | Advantages | Considerations |
| --- | --- | --- |
| Build | Fit, control, differentiation, data stays in-house | Skills, time, run and maintenance burden |
| Buy (product or SaaS) | Speed, vendor-maintained | Data exposure, lock-in, limited customization, vendor claims need independent evaluation |
| Adopt (configure platform AI features) | Low effort, embedded in workflow | Limited control, feature roadmap dependence |
| Hybrid | Combine foundation models with proprietary data and workflow | Integration and evaluation complexity |

Evaluate vendors on representative organizational data rather than demonstrations, and review data-use terms, security, portability, and exit options. Decision criteria typically include differentiation value, data sensitivity, time to value, internal skills, and total cost.

### Generative and Agentic AI Considerations

| Area | Prioritization Implications |
| --- | --- |
| Task fit | Strong for drafting, summarization, extraction, classification, search, and code assistance; weaker where exactness is mandatory without verification |
| Evaluation | Need task-specific evaluation sets; value claims should rest on measured quality, not demonstrations |
| Grounding | Retrieval-augmented use cases depend on curated, current, access-controlled content |
| Security | Prompt injection, data leakage, and insecure tool use raise risk for agentic designs |
| Autonomy | Action-taking agents need least-privilege permissions, logging, and human approval for high-impact steps |
| Cost | Usage-based pricing can scale unexpectedly; estimate token and call volumes |
| Productivity claims | Time saved is often non-cashable; measure with controlled comparisons where feasible |
| Change | Workflow redesign and training are usually larger than the technical build |

[Inference] Because model capabilities, vendor terms, and attack techniques change quickly, generative and agentic use case assessments typically need more frequent re-scoring than classical machine learning candidates.

### Sustainability Considerations

#### Footprint as a Prioritization Criterion

AI workloads consume compute, storage, and energy. Actual emissions depend on hardware efficiency, data center design, and grid mix, and should be measured where possible rather than assumed. A simplified operational estimate:

$$E_{\text{CO}_2} \approx P \cdot t \cdot \text{PUE} \cdot I$$

where $P$ is average power draw (kW), $t$ is runtime (h), $\text{PUE}$ is power usage effectiveness, and $I$ is grid carbon intensity (kg CO₂e per kWh). This omits embodied hardware emissions and shared-infrastructure allocation. Treat figures as approximate, since methodologies differ. For hosted generative services, per-request energy data are often not disclosed in detail, and publicly cited figures vary widely by model, hardware, and methodology. [Unverified] Avoid planning around any single per-query number.

Practical prioritization practices:

- Require a **model-size and approach justification** at intake, with a documented comparison to simpler methods (rules, regression, gradient-boosted trees, smaller models).
- Include a **footprint estimate** (even coarse: small, medium, large) in the canvas and scoring.
- Prefer **reuse** of pretrained models, features, and platforms over training from scratch where appropriate.
- Design for **efficient serving**: batch where latency allows, autoscale, and avoid idle accelerators.
- Plan **retirement** for unused models, endpoints, features, and experiment artifacts at the outset.
- Watch for **rebound effects**: lower unit cost can raise total usage and offset efficiency gains.
- Use **carbon-aware scheduling** for flexible workloads where possible. [Inference] Savings depend on workload flexibility and the quality of grid intensity data.

#### Identifying Sustainability-Positive Use Cases

| Use Case Family | Environmental Metric | Measurement Note |
| --- | --- | --- |
| Energy and load optimization | kWh saved, tCO₂e avoided | Normalize for weather and production volume |
| Predictive maintenance | Avoided failures, waste, and equipment replacement | Include life-extension effects |
| Route and logistics optimization | Fuel and emissions reduced | Compare with controlled baseline routes |
| Demand forecasting | Reduced overproduction and waste | Link to inventory and disposal data |
| Anomaly detection for water and energy | Leakage and loss avoided | Verify with metering |
| Emissions estimation and Scope 3 data | Coverage and accuracy of emissions data | Document methods, factors, and uncertainty |
| Geospatial and remote sensing | Land use, biodiversity, and climate risk indicators | Validation against ground truth |

Net environmental value of a candidate:

$$\text{Net Benefit}_{\text{CO}_2} = \Delta E_{\text{avoided}} - E_{\text{AI footprint}}$$

Both terms carry uncertainty and should be reported with assumptions. Avoided-emissions estimates are modeled rather than verified reductions, and claims should disclose methods, boundaries, and uncertainty to avoid overstated sustainability claims.

**Example**

An illustrative net benefit comparison for an energy optimization candidate (all parameters invented):

```python
# Avoided emissions from projected electricity savings
kwh_saved_per_year = 150_000
grid_factor_kg_per_kwh = 0.40          # illustrative; varies by region, year, method
avoided_kg = kwh_saved_per_year * grid_factor_kg_per_kwh

# AI footprint: weekly batch scoring plus periodic retraining (assumed values)
avg_power_kw = 1.2
runtime_hours_per_year = 400
pue = 1.3
ai_kg = avg_power_kw * runtime_hours_per_year * pue * grid_factor_kg_per_kwh

print(f"Avoided: {avoided_kg:,.0f} kg CO2e | AI footprint: {ai_kg:,.0f} kg CO2e | Net: {avoided_kg - ai_kg:,.0f} kg CO2e")
```

**Output**

With these assumptions the avoided emissions are far larger than the analytics footprint, so the net benefit is positive. The result depends on the verified savings, the emission factor's source and year, and a boundary that includes sensor hardware and data storage if material. The savings figure should be treated as a projection until measured against a baseline.

### Governance and Operating Model for Intake and Prioritization

| Role | Responsibility |
| --- | --- |
| Executive sponsor | Strategy alignment, funding authority, conflict resolution |
| AI portfolio or value office | Intake process, templates, scoring standards, portfolio reporting |
| Business value owners | Own use case outcomes, decisions, and adoption |
| AI product owners | Roadmap, benefit tracking, user adoption |
| Data and ML teams | Feasibility assessment, delivery |
| Data governance and stewards | Data readiness, lineage, access, and classification |
| Legal, privacy, compliance | Lawful basis, risk tiering input, regulatory mapping |
| Security | Threat assessment, third-party exposure |
| Responsible AI or review board | Risk tiering approvals, high-tier reviews, exceptions |
| Finance partner | Validate baselines, benefits, and attribution |
| FinOps and sustainability | Cost and footprint estimates |

#### Cadence

- **Continuous intake** with a lightweight screening step (days, not months) to avoid driving demand into shadow AI.
- **Monthly or quarterly prioritization forum** to score new candidates and rebalance.
- **Quarterly portfolio review** with finance to fund, accelerate, pause, or stop initiatives.
- **Re-scoring triggers**: change in data readiness, regulation, model capability, vendor pricing, or business priority.

### Metrics and KPIs

| Category | Metric |
| --- | --- |
| Pipeline health | Ideas submitted, screened, and funded; screening cycle time |
| Conversion | Pilot-to-production rate; share of stage-gate stops (healthy portfolios stop some) |
| Quality of estimates | Realized versus estimated value and cost; forecast error trend |
| Delivery | Idea-to-production lead time; time in each stage |
| Adoption | Active users over eligible users; acceptance rate; 12-month durability |
| Value | Validated benefit versus plan; value-to-cost ratio per asset |
| Risk | Share of candidates risk-tiered at intake; share of high-tier systems with oversight design |
| Portfolio | Distribution across horizons, business units, and risk tiers; reuse of shared assets |
| Sustainability | Share of candidates with footprint estimates; estimated energy per use case; retirement rate of unused assets |

$$\text{Pilot-to-Production Conversion} = \frac{\text{Pilots Reaching Production}}{\text{Pilots Started}}, \qquad \text{Estimate Accuracy} = \frac{\text{Realized Benefit}}{\text{Planned Benefit}}$$

### Maturity of the Identification and Prioritization Capability

The following progression is a synthesized, generic model rather than a formal standard.

| Level | Name | Characteristics |
| --- | --- | --- |
| 1 | Ad hoc | Ideas driven by enthusiasm or vendor pitches; no intake; shadow AI likely |
| 2 | Collected | Idea list exists; informal ranking by sponsor influence; little baseline or risk screening |
| 3 | Structured | Standard canvas, gating criteria, weighted scoring, risk tier at intake, named owners |
| 4 | Portfolio-managed | Stage-gated funding, dependency and capacity analysis, benefits register, finance validation, footprint estimates |
| 5 | Optimized | Continuous re-scoring, calibration of estimates against outcomes, portfolio rebalancing on net value including footprint, systematic retirement |

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Impact | Mitigation |
| --- | --- | --- |
| Technology-first discovery | Solutions without problems | Start from decisions, processes, and pain points |
| Ranking by sponsor seniority | Low-value or unadoptable projects | Transparent criteria and scoring |
| Ignoring data readiness | Pilots stall | Gate on data fit; invest in data products first |
| No named business owner | Models without users | Ownership gate before funding |
| Overweighting value, underweighting adoptability | Value never materializes | Include adoptability and change effort explicitly |
| Point estimates presented as facts | False precision | Ranges, confidence levels, and sensitivity analysis |
| Late risk assessment | Costly rework or cancellation | Risk tiering at intake |
| Skipping simpler alternatives | Unnecessary complexity and footprint | Mandatory "simpler alternative" check |
| Quick-win addiction | Portfolio of trivial wins | Balance horizons and include foundation work |
| Pilot purgatory | Cost without scale | Stage gates, kill criteria, and production criteria set at start |
| Double counting benefits | Overstated portfolio value | Attribution rules and finance reconciliation |
| Ignoring run and change costs | Overstated ROI | Full total cost of ownership |
| Vendor-demo-driven selection | Poor fit | Evaluate on representative data |
| One-time prioritization | Stale priorities | Continuous intake and scheduled re-scoring |
| Ignoring footprint and rebound | Wasted resources, overstated sustainability claims | Footprint estimates and net-benefit framing |
| Blocking all intake with heavy process | Shadow AI growth | Lightweight screening and sanctioned tools |

### Implementation Roadmap

1. **Define principles**: value definitions, risk appetite, gating criteria, and evidence standards agreed with finance, legal, and risk.
2. **Create templates**: use case canvas, scoring rubric, risk screening questionnaire, and stage-gate checklist.
3. **Stand up intake**: lightweight submission and screening process with defined service levels.
4. **Run discovery**: combine strategy-down, process-up, data-out, and bottom-up channels; include shadow AI signals.
5. **Screen and document**: apply the suitability screen and gating criteria; complete canvases for survivors.
6. **Score and calibrate**: use multiple scorers, calibrate weights with stakeholders, and record rationale.
7. **Analyze dependencies and capacity**: sequence foundation work and check team bandwidth.
8. **Select and fund Stage 1**: small tranches with kill criteria.
9. **Measure**: capture baselines before delivery; design experiments or controlled comparisons.
10. **Review the portfolio** quarterly with finance and business owners; rebalance, stop, or scale.
11. **Learn**: compare realized versus estimated value and cost, and refine scoring and estimation practices.
12. **Retire**: decommission low-value assets and dispose of data and artifacts according to policy.

### Practical Checklist for a Candidate Use Case

1. Business decision, owner, and sponsor identified.
2. Value hypothesis written with metric, magnitude range, mechanism, and timeframe.
3. Baseline captured and counterfactual method chosen.
4. Simpler alternatives considered and documented.
5. Data sources identified with owners, quality status, lawful basis, and representativeness assessed.
6. Preliminary risk tier assigned; oversight and reversibility designed.
7. Gating criteria passed (ownership, data legality, risk, evaluability, security).
8. Total cost of ownership estimated, including run, change, governance, and footprint.
9. Risk-adjusted value and sensitivity analysis completed.
10. Dependencies and reuse opportunities mapped.
11. Adoption plan and workflow integration outlined.
12. Stage gates, kill criteria, and success metrics agreed.
13. Evaluation plan and acceptance thresholds defined.
14. Sustainability angle and footprint estimate recorded.

**Conclusion**

AI use case identification and prioritization determines whether an organization's AI effort converges on outcomes that matter or disperses into disconnected pilots. Effective practice combines multiple discovery channels anchored in decisions and processes, a consistent canvas, pass/fail gating on ownership, data legality, risk, and evaluability, transparent multi-criteria scoring with uncertainty ranges, and portfolio construction that accounts for dependencies, capacity, and balance. Stage-gated funding with defined kill criteria limits the cost of failure, while value tracking and calibration of past estimates improve future decisions. Treating risk screening, total cost, and environmental footprint as intake criteria, rather than later checks, supports responsible and sustainable AI adoption. Scoring models, regulatory classifications, vendor terms, and model capabilities vary by organization and change over time, so validate criteria and estimates through pilots, calibrated evidence, and legal and finance review.

**Related Topics**

- AI Readiness and Adoption Assessment
- AI Maturity Models
- Analytics Value Realization
- Responsible AI Principles and Risk Tiering
- AI Governance Frameworks and Operating Models
- Data Products and Data Contracts
- MLOps and LLMOps Maturity
- Generative AI Evaluation, Grounding, and Security
- Green AI and Carbon-Aware Computing
- Regulatory Landscape for AI (NIST AI RMF, ISO/IEC 42001, EU AI Act)