## Assessment Scoping and Objective Setting

Assessment scoping and objective setting is the planning stage of a digital maturity assessment. It defines what will be assessed, why, to what depth, and against which success criteria. A **digital maturity assessment (DMA)** is a structured evaluation of how well an organization's strategy, processes, people, data, and technology support creating value through digital means. In a sustainability context, it also evaluates whether those capabilities can be sustained over time and operated responsibly with respect to environmental, social, and institutional impact.

Scoping and objectives are fixed before any data collection because they determine which model fits, who participates, what evidence counts, how long the work takes, and whether the results can inform a decision.

---

### Core Concepts

| Term | Definition |
| --- | --- |
| **Assessment scope** | The explicit boundary of the assessment: which organizational units, capability dimensions, systems, time periods, and ecosystem actors are included or excluded. |
| **Assessment objective** | A statement of the specific decision, insight, or outcome the assessment must deliver. |
| **Capability dimension** | A thematic area scored in the assessment, such as strategy, data, technology, people, or sustainability. |
| **Maturity level scale** | An ordered rating scheme (for example, 1 = Initial to 5 = Optimized) that describes progressively more capable and repeatable practice. |
| **Baseline** | The measured as-is state, used for later comparison. |
| **Target state** | The desired maturity level per dimension, tied to strategy. |
| **Maturity gap** | The difference between target and baseline for a dimension. |
| **Assessment unit** | The smallest entity scored independently, such as a department, process, or system. |
| **Scope creep** | Uncontrolled expansion of the boundary after the assessment has begun. |
| **Assessment charter** | The approved document recording purpose, scope, objectives, governance, method, and constraints. |

**Two meanings of digital sustainability**

1. **Sustainability *of* digital**: the environmental footprint, long-term operability, maintainability, and resilience of digital assets (energy use, e-waste, vendor lock-in, skills continuity, funding continuity).
2. **Sustainability *through* digital**: how digital capabilities help the organization meet its environmental, social, and economic goals (for example, reducing paper and travel through digital workflows).

A scoping decision must state which meaning, or both, is in scope. Conflating them is a common source of ambiguous results.

---

### Why Scoping Determines Assessment Quality

An assessment can only be as useful as the question it was designed to answer. Typical failure modes of weak scoping:

- **Too broad:** Every dimension is scored shallowly, evidence is thin, and recommendations are generic.
- **Too narrow:** Strengths in one unit are mistaken for organizational maturity.
- **Purpose drift:** The assessment starts as a baseline exercise and is later read as a performance appraisal, so respondents inflate their scores.
- **Misaligned model:** A model built for private-sector customer experience is applied to a public-service organization without adaptation.
- **No decision owner:** Findings are produced but nobody is accountable for acting on them.
- **Unbounded sustainability claims:** Environmental claims are made without a defined organizational or operational boundary.

**Key Points**

- Scope answers *what* and *where*. Objectives answer *why* and *what for*. Both must be written down and approved before data collection.
- Scoping is iterative at first and then frozen. Changes after approval go through a documented change-control step.
- Every in-scope item should trace to an objective, and every objective should be answerable from the in-scope items.

---

### The Scoping and Objective-Setting Workflow

```mermaid
flowchart TD
    A[Mandate or trigger identified] --> B[Clarify purpose and decision to inform]
    B --> C[Stakeholder analysis and sponsor confirmation]
    C --> D[Define scope boundaries]
    D --> E[Select or adapt maturity model]
    E --> F[Set objectives and success criteria]
    F --> G[Identify constraints, assumptions, risks]
    G --> H[Estimate effort, schedule, resources]
    H --> I[Draft assessment charter]
    I --> J{Sponsor approves?}
    J -- No --> K[Revise scope or objectives]
    K --> D
    J -- Yes --> L[Freeze scope and baseline plan]
    L --> M[Begin data collection]
    M --> N{Change request?}
    N -- Yes --> O[Change control review]
    O --> L
    N -- No --> P[Proceed to scoring and reporting]
```

---

### Clarifying the Purpose

Different purposes imply different scopes, depths, and levels of rigor.

| Purpose | Typical question | Implication for scope | Recommended depth |
| --- | --- | --- | --- |
| **Baseline** | Where are we today? | Broad coverage, all core dimensions | Standard |
| **Benchmark** | How do we compare with peers? | Must use a model with comparable external data | Standard, with consistent scoring rules |
| **Investment prioritization** | Where should limited funds go first? | Dimensions linked to funding streams | Deep on candidate areas |
| **Progress tracking** | Have we improved since the last cycle? | Same scope and scale as the prior cycle | Repeat of prior depth |
| **Assurance or compliance** | Do we meet a required standard? | Scope defined by the external requirement | Deep, evidence-based |
| **Transformation readiness** | Can we absorb a planned change? | Dimensions tied to the change (culture, skills, data) | Targeted |
| **Sustainability reporting support** | What is our digital footprint and resilience? | Explicit environmental boundary plus operational continuity | Deep on footprint data |

**Practical rule:** Write the purpose as one sentence in the form *"We are assessing X so that [decision-maker] can decide Y by [date]."* If this sentence cannot be written, the assessment is not ready to be scoped.

---

### Defining Scope Dimensions

Scope is defined along several independent dimensions. Each needs an explicit in or out decision with a recorded rationale.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" role="img" aria-label="Assessment Scope Dimensions (svg_diagram)">
<title>Assessment Scope Dimensions (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#1f2937">Assessment Scope Dimensions (svg_diagram)</text>
<line x1="380" y1="210" x2="140" y2="110" stroke="#6b7280" stroke-width="2" />
<line x1="380" y1="210" x2="380" y2="95" stroke="#6b7280" stroke-width="2" />
<line x1="380" y1="210" x2="620" y2="110" stroke="#6b7280" stroke-width="2" />
<line x1="380" y1="210" x2="140" y2="320" stroke="#6b7280" stroke-width="2" />
<line x1="380" y1="210" x2="380" y2="340" stroke="#6b7280" stroke-width="2" />
<line x1="380" y1="210" x2="620" y2="320" stroke="#6b7280" stroke-width="2" />
<rect x="300" y="175" width="160" height="70" rx="10" fill="#1d4ed8" />
<text x="380" y="206" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#ffffff">Assessment</text>
<text x="380" y="226" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#ffffff">Scope</text>
<rect x="40" y="70" width="200" height="60" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="140" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">1. Organizational Boundary</text>
<text x="140" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">units, processes, systems</text>
<rect x="280" y="55" width="200" height="60" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="380" y="81" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">2. Capability Coverage</text>
<text x="380" y="101" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">dimensions to be scored</text>
<rect x="520" y="70" width="200" height="60" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="620" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">3. Depth of Inquiry</text>
<text x="620" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">screening to deep-dive</text>
<rect x="40" y="290" width="200" height="60" rx="8" fill="#fce7f3" stroke="#be185d" />
<text x="140" y="316" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">4. Time Horizon</text>
<text x="140" y="336" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">as-is, to-be, trajectory</text>
<rect x="280" y="310" width="200" height="60" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="380" y="336" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">5. Ecosystem Reach</text>
<text x="380" y="356" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">partners, suppliers, citizens</text>
<rect x="520" y="290" width="200" height="60" rx="8" fill="#ccfbf1" stroke="#0f766e" />
<text x="620" y="316" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">6. Sustainability Boundary</text>
<text x="620" y="336" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">footprint and continuity</text>
</svg>

#### 1. Organizational Boundary

Decide which entities are assessed:

- Whole enterprise or a selected business unit or department
- End-to-end processes (for example, "permit application to issuance") versus functional silos
- Specific systems or platforms versus the whole application portfolio

If the organization is large, use a **representative sampling of units** and state the selection logic (for example, one high-volume, one low-volume, one recently modernized).

#### 2. Capability Coverage

Choose the dimensions to score. A common structure:

| Dimension | Example evidence areas |
| --- | --- |
| Strategy and governance | Digital strategy, decision rights, policy, portfolio management |
| Customer or citizen experience | Service channels, digital service availability, accessibility |
| Process and operations | Workflow digitization, automation, process documentation |
| Data and information management | Data quality, records management, interoperability, data protection |
| Technology and infrastructure | Architecture, cloud posture, cybersecurity, technical debt |
| People and culture | Digital skills, change readiness, leadership sponsorship |
| Sustainability and resilience | Energy and hardware footprint, continuity planning, funding durability, vendor dependency |

Dimensions can be added, merged, or dropped, but the rationale must be recorded. Removing a dimension because "we already know we are weak there" biases the results.

#### 3. Depth of Inquiry

| Depth level | Method | Effort | Confidence |
| --- | --- | --- | --- |
| **Rapid screening** | Short survey or facilitated workshop | Low | Low to moderate |
| **Standard** | Survey plus interviews plus document review | Moderate | Moderate |
| **Deep-dive** | Standard methods plus system inspection, data sampling, and independent validation | High | High |

A common pattern is **screen broadly, then deep-dive selectively** on dimensions where gaps are large or decisions are costly.

#### 4. Time Horizon

- **As-is only:** a snapshot baseline.
- **As-is plus target:** a baseline plus the desired state at a stated date.
- **Trajectory:** repeated cycles, which require freezing the model, scale, and scoring rules so results stay comparable.

#### 5. Ecosystem Reach

Decide whether partners, vendors, shared-service providers, and service recipients are assessed directly, represented through contracts and service-level data, or excluded. For organizations that rely on outsourced hosting or software, excluding the ecosystem can hide significant dependency risk.

#### 6. Sustainability Boundary

For the environmental footprint of digital operations, state the consolidation approach. The Greenhouse Gas (GHG) Protocol describes organizational boundary approaches such as **operational control**, **financial control**, and **equity share**. Choose one and apply it consistently. Also state which emission categories are covered:

- **Scope 1:** direct emissions (for example, on-site generators for a data room)
- **Scope 2:** purchased electricity
- **Scope 3:** other indirect emissions (for example, embodied emissions of purchased hardware, cloud services, and e-waste handling)

If footprint measurement is only partially feasible, record exactly what is measured, what is estimated, and what is excluded.

**Key Points**

- Scope is multi-dimensional. A statement like "assess our digital maturity" is insufficiently bounded.
- Every exclusion is a decision and should have a rationale and an owner.
- Hidden scope (for example, shadow IT or informal data stores) should be explicitly addressed even if the answer is "out of scope for this cycle."

---

### Selecting or Adapting a Maturity Model

The model choice is part of scoping because it fixes the dimensions, scale, and scoring rules.

**Selection criteria**

| Criterion | Question to ask |
| --- | --- |
| **Fit to context** | Was the model designed for organizations like this one (sector, size, public or private)? |
| **Dimension coverage** | Does it include sustainability, data governance, and people dimensions needed by the objectives? |
| **Granularity** | Is the level description specific enough to score consistently? |
| **Benchmark availability** | Are comparable datasets available if benchmarking is an objective? |
| **Validation** | Is there documented use, a published method, or independent review? |
| **Licensing and cost** | Can it be used, adapted, and published as needed? |
| **Adaptability** | Can dimensions be added or removed without invalidating the scale? |

**Examples of reference families** (verify current editions before use, since models are revised over time):

- **CMMI-style staged and continuous models:** capability and maturity levels for process improvement.
- **ISO/IEC 33000-series (process assessment):** a framework for process capability assessment with defined measurement.
- **Industry digital maturity models** (for example, TM Forum's Digital Maturity Model for communications providers): dimension-based models tailored to a sector.
- **Public-sector indices** (for example, the United Nations E-Government Development Index): country-level measures, useful as external reference points rather than internal assessment instruments.
- **Software Carbon Intensity (SCI) specification** from the Green Software Foundation: a method for rating the carbon intensity of software, useful for sustainability-of-digital objectives.

**Adaptation rule:** If a model is modified, document every change (added dimension, reworded level, altered weights) and treat external benchmark comparisons as invalid unless the comparison basis is preserved.

---

### Stakeholder Analysis and Governance

#### Stakeholder Identification

| Stakeholder group | Interest | Typical role |
| --- | --- | --- |
| Executive sponsor | Strategic decision, funding | Approves charter, owns outcomes |
| Assessment lead | Method integrity, delivery | Owns plan and quality |
| Unit or department heads | Fair representation, resource demand | Provide access, nominate respondents |
| IT, data, and security leads | Technical accuracy | Provide evidence, validate findings |
| Frontline staff | Usability, workload | Respondents, process experts |
| Service recipients | Service quality | Source of experience evidence |
| Finance and procurement | Cost, contracts | Provide budget and vendor data |
| External auditors or regulators | Compliance | Define mandatory scope elements |
| Sustainability or facilities lead | Footprint data | Provide energy and hardware data |

#### Power and Interest Grid

|  | **Low interest** | **High interest** |
| --- | --- | --- |
| **High power** | Keep satisfied (periodic briefing) | Manage closely (co-design scope) |
| **Low power** | Monitor | Keep informed (updates, validation sessions) |

#### RACI for the Scoping Phase

| Activity | Sponsor | Assessment lead | Unit heads | Technical leads | Frontline staff |
| --- | --- | --- | --- | --- | --- |
| Define purpose | A | R | C | C | I |
| Set scope boundaries | A | R | C | C | I |
| Select model | I | A/R | C | C | I |
| Set objectives | A | R | C | C | I |
| Approve charter | A | R | I | I | I |
| Control scope changes | A | R | C | C | I |

*R = Responsible, A = Accountable, C = Consulted, I = Informed.*

**Independence and bias controls**

- State whether the assessment is **self-assessment**, **facilitated**, or **independently assessed**. Self-assessment is cheaper but tends toward optimistic scores.
- Where scores affect funding or reputation, introduce evidence requirements and a validation step.
- Document conflicts of interest, for example when an assessor also owns the function being scored.

---

### Setting Objectives

#### The Objective Hierarchy

```mermaid
flowchart TD
    V[Organizational vision and strategy] --> P[Assessment purpose]
    P --> O[Assessment objectives]
    O --> Q[Key questions]
    Q --> M[Metrics and indicators]
    M --> E[Evidence sources]
    E --> D[Decisions and actions]
    D -->|feedback| V
```

Each level must be traceable. An evidence source that supports no question, or a question that supports no objective, indicates scope that can be removed.

#### SMART Objectives

| Criterion | Meaning | Weak example | Strong example |
| --- | --- | --- | --- |
| **Specific** | Clear subject and outcome | "Understand our digital state" | "Establish a baseline maturity score for six capability dimensions across eight departments" |
| **Measurable** | Defined indicator and scale | "Improve data quality" | "Identify the current level (1 to 5) for data management and the gap to a target level of 3.5" |
| **Achievable** | Feasible with resources and access | "Audit every system and process" | "Deep-dive the five highest-volume service processes" |
| **Relevant** | Linked to a decision | "Collect all possible data" | "Inform the next fiscal-year digital investment plan" |
| **Time-bound** | Has a deadline | "Eventually benchmark" | "Deliver findings within 10 weeks of charter approval" |

#### Goal-Question-Metric (GQM)

GQM is a top-down method that derives metrics from goals, so only measurements that serve a purpose are collected.

| Level | Content | Example |
| --- | --- | --- |
| **Goal** | Purpose, object, viewpoint | Evaluate the sustainability of digital records infrastructure from the viewpoint of the IT steering committee |
| **Question** | What must be known | How much energy do on-premises storage systems consume per year? How dependent is records access on a single vendor? |
| **Metric** | Measurable indicator | kWh per year per storage system; count of critical systems with no documented exit plan |

#### Objective Types

| Type | Description | Typical output |
| --- | --- | --- |
| **Diagnostic** | Determine the current state | Baseline scores, strengths, weaknesses |
| **Comparative** | Compare against peers or standards | Benchmark gap analysis |
| **Prescriptive** | Recommend actions | Prioritized roadmap |
| **Monitoring** | Track change over time | Trend report |
| **Assurance** | Verify conformance | Compliance statement |

A single assessment may combine types, but each objective should be explicitly assigned one so success criteria are clear.

#### Quantifying Gaps and Priorities

Let $s_d$ be the current score and $T_d$ the target score for dimension $d$, and let $w_d$ be its weight, with $\sum_d w_d = 1$.

The **maturity gap** for a dimension is:

$$\text{Gap}_d = T_d - s_d$$

The **weighted maturity score** is:

$$M = \sum_{d} w_d \, s_d$$

A simple **priority index** that combines gap size and importance is:

$$P_d = w_d \cdot \text{Gap}_d$$

Weights should be agreed with the sponsor during scoping, not after scores are known, to avoid reverse-engineering results. Treat the priority index as a decision aid and not a precise measurement, since maturity scales are ordinal and arithmetic on them is a convenient approximation.

#### Sustainability Objectives

Sustainability objectives should state which of the two meanings applies and, where relevant, the measurement basis.

For the footprint of a software service, the Software Carbon Intensity formulation is:

$$\text{SCI} = \left( (E \times I) + M \right) \text{ per } R$$

where $E$ is energy consumed by the software (kWh), $I$ is the carbon intensity of the electricity (gCO₂e per kWh), $M$ is the embodied emissions of the hardware attributed to the software, and $R$ is the functional unit (for example, per user, per transaction, or per document processed). Exact definitions and permitted boundaries should be verified against the current specification.

**Example sustainability objectives**

- Establish the annual electricity consumption of on-premises servers and storage that host records systems, with the measurement method documented.
- Identify all business-critical systems that lack a documented continuity and exit plan.
- Assess whether the organization's digital skills and funding model can support the planned systems for at least five years. [Inference: five years is a planning horizon chosen for illustration, not a standard.]

**Key Points**

- Limit the number of objectives. Three to six well-defined objectives are usually more manageable than a long list. [Inference]
- Each objective needs an owner, an indicator, and an expected deliverable.
- Separate **assessment objectives** (what the assessment will produce) from **transformation objectives** (what the organization will later achieve). The assessment does not by itself deliver transformation.

---

### Constraints, Assumptions, Dependencies, and Risks

| Category | Examples | Handling |
| --- | --- | --- |
| **Constraints** | Fixed deadline, limited budget, restricted access to systems, data protection rules | Record and design scope around them |
| **Assumptions** | "Respondents will be released for interviews", "Utility bills are available for 24 months" | Validate early; log for review |
| **Dependencies** | Access to procurement records, availability of facilities data | Assign owners and due dates |
| **Risks** | Score inflation, low response rate, key stakeholder withdrawal, scope creep | Likelihood, impact, mitigation, owner |

**Example risk register extract**

| Risk | Likelihood | Impact | Mitigation | Owner |
| --- | --- | --- | --- | --- |
| Respondents overstate maturity | Medium | High | Require evidence for scores of 4 or above; independent validation sample | Assessment lead |
| Energy data unavailable for hosted systems | Medium | Medium | Use documented estimation method; label as estimated | Facilities lead |
| Sponsor expands scope mid-cycle | Medium | High | Change-control process with impact estimate | Assessment lead |
| Low survey response | Medium | Medium | Targeted follow-up; reduce reliance on survey-only evidence | Unit heads |

---

### Resourcing, Effort, and Sampling

#### Effort Estimation

A rough planning heuristic for the assessment effort is:

$$\text{Effort} \approx U \times D \times h \times k$$

where $U$ is the number of assessment units, $D$ is the number of dimensions, $h$ is the average hours per unit-dimension pair, and $k$ is a depth multiplier. [Inference: this is a planning heuristic, not a validated estimation model; calibrate against past assessments.]

Example: 12 departments, 6 dimensions, 1.5 hours per pair at standard depth ($k = 1$) gives $12 \times 6 \times 1.5 \times 1 = 108$ hours.

#### Survey Sample Size

When a survey of staff is part of the evidence base, the sample size for estimating a proportion is:

$$n_0 = \frac{z^2 \, p(1-p)}{e^2}$$

and with a finite population correction:

$$n = \frac{N \, n_0}{N + n_0 - 1}$$

where $z$ is the z-score for the chosen confidence level, $p$ is the expected proportion (0.5 is the conservative choice), $e$ is the margin of error, and $N$ is the population size.

Example: $N = 400$ staff, 95% confidence ($z = 1.96$), $e = 0.10$, $p = 0.5$:

$$n_0 = \frac{1.96^2 \times 0.25}{0.10^2} \approx 96.04$$



$$n = \frac{400 \times 96.04}{400 + 96.04 - 1} \approx 77.6 \;\Rightarrow\; 78 \text{ respondents}$$

Random sampling assumptions apply. If responses are self-selected or units differ strongly, stratify by unit and treat the margin of error as indicative.

---

### Documenting Scope: The Assessment Charter

#### Charter Template

```markdown
# Digital Maturity Assessment Charter

## 1. Purpose Statement
We are assessing [subject] so that [decision-maker] can decide [decision] by [date].

## 2. Objectives
| ID | Objective | Indicator | Owner | Deliverable |
|----|-----------|-----------|-------|-------------|

## 3. Scope
### 3.1 In Scope
### 3.2 Out of Scope (with rationale)
### 3.3 Sustainability Boundary

## 4. Model and Scoring
- Model and version:
- Scale definition:
- Dimension weights and rationale:
- Adaptations made:

## 5. Method and Evidence
- Data collection methods:
- Minimum evidence rules:
- Validation approach:

## 6. Governance
- Sponsor:
- Assessment lead:
- RACI:
- Escalation path:

## 7. Constraints, Assumptions, Dependencies, Risks

## 8. Schedule and Resources

## 9. Change Control Process

## 10. Approval
```

#### Machine-Readable Scope Definition

Keeping scope in a structured file allows validation and reuse across assessment cycles.

```yaml
assessment:
  id: DMA-2026-01
  purpose: baseline
  decision_supported: "Fiscal-year digital investment plan"
  decision_owner: "Executive sponsor"
  deadline: "2026-12-15"

scope:
  units_in:
    - Records Office
    - Permits and Licensing
    - Treasury
    - Social Services
  units_out:
    - unit: Public Works Field Operations
      rationale: "Separate operational technology assessment planned"
  dimensions:
    - key: strategy_governance
      weight: 0.20
    - key: citizen_services
      weight: 0.25
    - key: data_records
      weight: 0.20
    - key: technology_infrastructure
      weight: 0.15
    - key: people_culture
      weight: 0.10
    - key: environmental_sustainability
      weight: 0.10
  depth:
    default: standard
    deep_dive: [data_records, environmental_sustainability]
  time_horizon: as_is_plus_target
  sustainability_boundary:
    approach: operational_control
    categories: [scope2_electricity, scope3_purchased_hardware]
    excluded: ["Staff commuting"]

model:
  name: "Adapted five-level maturity scale"
  scale: [1, 2, 3, 4, 5]
  adaptations: ["Added environmental sustainability dimension"]

objectives:
  - id: OBJ-1
    type: diagnostic
    statement: "Establish baseline scores for six dimensions across four units"
    indicator: "Score 1-5 per dimension per unit with evidence references"
  - id: OBJ-2
    type: prescriptive
    statement: "Produce a ranked list of improvement priorities"
    indicator: "Priority index per dimension"
```

#### Automated Scope Consistency Check

A short script can catch common scoping errors such as weights that do not sum to one or objectives without owners.

```python
import yaml

with open("scope.yaml", "r", encoding="utf-8") as f:
    cfg = yaml.safe_load(f)

errors = []

# 1. Weights must sum to 1.0
total_weight = sum(d["weight"] for d in cfg["scope"]["dimensions"])
if abs(total_weight - 1.0) > 1e-9:
    errors.append(f"Dimension weights sum to {total_weight}, expected 1.0")

# 2. Deep-dive dimensions must exist in the dimension list
dimension_keys = {d["key"] for d in cfg["scope"]["dimensions"]}
for key in cfg["scope"]["depth"].get("deep_dive", []):
    if key not in dimension_keys:
        errors.append(f"Deep-dive dimension '{key}' is not in scope")

# 3. Every exclusion must have a rationale
for unit in cfg["scope"]["units_out"]:
    if not unit.get("rationale"):
        errors.append(f"Excluded unit '{unit.get('unit')}' has no rationale")

# 4. Every objective must have an indicator
for obj in cfg["objectives"]:
    if not obj.get("indicator"):
        errors.append(f"Objective {obj['id']} has no indicator")

if errors:
    print("Scope validation failed:")
    for e in errors:
        print(f" - {e}")
else:
    print("Scope validation passed.")
```

This is an illustrative sketch. Adapt the schema and checks to the organization's own charter format, and note that YAML parsing behavior can vary by library version.

---

### Worked Example: Municipal Government Baseline

**Context:** A mid-sized municipal government plans its next-year digital investment. The sponsor needs a prioritized view of where to invest across service delivery, records management, and sustainability.

**Purpose statement:** "We are assessing digital maturity across four service units so that the executive committee can decide the next fiscal-year digital investment priorities by mid-December."

**Scope decisions**

| Dimension | Decision | Rationale |
| --- | --- | --- |
| Units | Four service units in scope; field operations out | Operational technology needs a different model |
| Dimensions | Six, including environmental sustainability | Funding decisions depend on footprint and continuity |
| Depth | Standard; deep-dive on data and sustainability | Largest expected gaps and decision impact |
| Time horizon | As-is plus target | Roadmap objective requires a target state |
| Ecosystem | Hosting and software vendors via contract and service data | Direct vendor assessment out of scope |
| Sustainability boundary | Operational control; electricity and purchased hardware | Data availability and control |

**Objectives**

1. **OBJ-1 (diagnostic):** Establish baseline maturity (1 to 5) for six dimensions across four units within 10 weeks.
2. **OBJ-2 (prescriptive):** Rank improvement priorities using weighted gaps.
3. **OBJ-3 (diagnostic):** Document electricity use and continuity risk for systems hosting records.

**Scoring example**

```python
dimensions = [
    # name, weight, actual, target
    ("Strategy & Governance",       0.20, 2.0, 3.5),
    ("Citizen Services",            0.25, 2.5, 4.0),
    ("Data & Records",              0.20, 1.5, 3.5),
    ("Technology & Infrastructure", 0.15, 2.0, 3.0),
    ("People & Culture",            0.10, 2.5, 3.5),
    ("Environmental Sustainability",0.10, 1.0, 3.0),
]

assert abs(sum(d[1] for d in dimensions) - 1.0) < 1e-9

m_actual = sum(w * a for _, w, a, _ in dimensions)
m_target = sum(w * t for _, w, _, t in dimensions)

rows = [(n, w, a, t, t - a, w * (t - a)) for n, w, a, t in dimensions]
rows.sort(key=lambda r: r[5], reverse=True)

print(f"Weighted maturity (current): {m_actual:.3f}")
print(f"Weighted maturity (target) : {m_target:.3f}")
print()
for n, w, a, t, g, p in rows:
    print(f"{n:<28} w={w:.2f}  A={a:.1f}  T={t:.1f}  gap={g:.1f}  P={p:.3f}")
```

**Output**

```text
Weighted maturity (current): 1.975
Weighted maturity (target) : 3.500

Data & Records               w=0.20  A=1.5  T=3.5  gap=2.0  P=0.400
Citizen Services             w=0.25  A=2.5  T=4.0  gap=1.5  P=0.375
Strategy & Governance        w=0.20  A=2.0  T=3.5  gap=1.5  P=0.300
Environmental Sustainability w=0.10  A=1.0  T=3.0  gap=2.0  P=0.200
Technology & Infrastructure  w=0.15  A=2.0  T=3.0  gap=1.0  P=0.150
People & Culture             w=0.10  A=2.5  T=3.5  gap=1.0  P=0.100
```

**Interpretation**

- Data and records management has the highest priority index, driven by a large gap and a substantial weight.
- Environmental sustainability has the joint-largest raw gap (2.0) but ranks fourth because it carries a lower weight. The sponsor should confirm that this weighting reflects intent, since a weighting set before scoring was agreed in the charter and not adjusted afterwards.
- The scores here are illustrative and not drawn from a real assessment.

---

### Common Pitfalls and Mitigations

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Vague purpose | Stakeholders disagree on what "success" means | Written one-sentence purpose approved by sponsor |
| Scope set by convenience | Only easily accessible units included | Document selection logic; include at least one difficult-access unit |
| Model chosen before objectives | Results do not answer sponsor questions | Select model after purpose and objectives |
| Weights adjusted after scoring | Results appear manipulated | Fix weights in the charter |
| Sustainability left implicit | Environmental or continuity topics missing from results | Explicit sustainability boundary and objectives |
| No change control | Scope grows silently | Formal change request with effort and schedule impact |
| Assessment used for appraisal | Respondents inflate scores | State clearly that results are not used for individual or unit performance review, and keep to that commitment |
| Over-ambitious deep-dive | Delays and shallow findings | Screen first, deep-dive selectively |

---

### Scoping Readiness Checklist

- [ ] Purpose stated as a decision-oriented sentence
- [ ] Sponsor identified and committed
- [ ] Stakeholders mapped and engaged
- [ ] Organizational boundary documented, with exclusions justified
- [ ] Capability dimensions selected and weights agreed
- [ ] Depth and time horizon specified
- [ ] Sustainability meaning (of digital, through digital, or both) and boundary defined
- [ ] Model selected, with adaptations recorded
- [ ] Objectives are SMART and traceable to indicators and evidence
- [ ] Constraints, assumptions, dependencies, and risks logged
- [ ] Effort, schedule, and sample sizes estimated
- [ ] Change-control process defined
- [ ] Charter approved and scope frozen

---

### Conclusion

Assessment scoping and objective setting turns an open-ended wish to "measure digital maturity" into a bounded, decision-oriented piece of work. A well-scoped assessment defines its purpose, draws explicit boundaries along organizational, capability, depth, time, ecosystem, and sustainability dimensions, states a limited set of measurable objectives, and records constraints and governance in an approved charter. These foundations determine whether later scoring, benchmarking, and roadmapping produce findings that decision-makers can trust and act on.

**Related Topics**

- Maturity model selection and customization
- Evidence collection methods (surveys, interviews, document and system review)
- Scoring rubrics and scale calibration
- Benchmarking against peers and external indices
- Measuring the environmental footprint of digital operations
- Gap analysis and roadmap prioritization
- Stakeholder engagement and change management for assessments
- Governance and cadence for repeat assessment cycles