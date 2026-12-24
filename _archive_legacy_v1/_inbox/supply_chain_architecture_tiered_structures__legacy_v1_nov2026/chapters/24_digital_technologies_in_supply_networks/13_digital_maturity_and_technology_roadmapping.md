## Digital Maturity and Technology Roadmapping


### Learning Path

The material is ordered so that each step depends only on the ones before it:

1. **Vocabulary and the core problem.** A technology investment succeeds only if the organization and its partners are ready to use it, so "readiness" must be defined first.
2. **A concrete contrast.** Two companies buy the same technology. One sequences it and one does not.
3. **Maturity models.** These give a common scale and language for current state and target state.
4. **Assessment.** Evidence-based scoring, gap analysis, and dependency rules.
5. **Roadmapping.** Turning gaps into sequenced initiatives.
6. **Prioritization and investment math.** Scoring, NPV, staged funding, and critical-path logic.
7. **Network lens.** In a tiered supply network, maturity is uneven across tiers, and the roadmap must include partners.
8. **Governance, risk, and measurement.** These keep the roadmap alive and honest.

### Prerequisites

| Term | Definition |
| --- | --- |
| **Tiered supply network** | A structure in which materials flow through supplier tiers (Tier-3 → Tier-2 → Tier-1) to a manufacturer or brand owner, then through distribution nodes to customers. Each tier has its own systems and capabilities. |
| **Digital transformation** | Changing processes, data, and operating models through digital technology, not only installing software. |
| **Capability** | An organizational ability to do something repeatedly, built from process, data, technology, and people. Example: multi-tier shipment visibility. |
| **Maturity model** | A staged scale describing how reliably and sophisticatedly an organization performs a capability. |
| **Maturity level** | A position on that scale, for example Level 1 (ad hoc) to Level 5 (optimized or adaptive). |
| **Data foundation** | Governed master data (materials, suppliers, locations), shared identifiers, and data quality controls on which applications depend. |
| **Master data** | Core reference records (item, supplier, customer, site) reused across systems. |
| **Integration** | Moving data between systems, through EDI (Electronic Data Interchange), APIs, files, or event streams. |
| **Pilot / proof of concept** | A limited trial that tests whether a technology works in context. |
| **Technology Readiness Level (TRL)** | A nine-level scale (originating at NASA) from basic principles observed (1) to proven in operational use (9). |
| **Roadmap** | A time-phased plan linking business drivers, capabilities, initiatives, and technologies. |
| **Initiative** | A funded unit of change with a goal, owner, scope, and duration. |
| **Dependency** | A relationship where one initiative cannot start or deliver value until another is complete. |
| **NPV / IRR / payback** | Net Present Value, Internal Rate of Return, and the time to recover an investment. |
| **Stage gate** | A decision checkpoint where funding and scope are reviewed before the next phase. |
| **Governance** | Decision rights, forums, and rules for prioritizing, funding, and controlling initiatives. |

### Concrete Starting Point: Same Technology, Two Plans

**Example**

A Tier-1 supplier of electronic components wants better visibility and predictive delivery dates across 300 suppliers. Both of the following companies buy a supply chain control tower platform (software that aggregates shipment and inventory events). Figures are illustrative assumptions.

| Dimension | Company A: technology first | Company B: maturity first |
| --- | --- | --- |
| First step | Purchases the platform and launches a pilot | Assesses maturity across data, integration, process, people, and partners |
| Finding | Not assessed | Master data is inconsistent, few suppliers send electronic shipment notices, planners work from spreadsheets |
| Pilot result | Predicted arrival times are unreliable because inputs are incomplete or late | Pilot is deferred until foundations improve |
| Adoption | Planners keep using spreadsheets because they do not trust the tool | Planners help define data rules and are trained before launch |
| Sequence | Platform first, data fixes later | Data governance, supplier connectivity wave 1, then platform, then predictive features |
| Typical outcome [Inference] | Pilot stalls, benefits unrealized, platform underused | Slower start, then stable scaling |

**Principle extracted:** a technology's value depends on prerequisites: data quality, process discipline, integration, skills, and partner readiness. A roadmap is therefore a sequencing of capabilities by dependency and value, not a shopping list of technologies. A maturity assessment is the tool that reveals which prerequisites are missing.

### Core Principles

1. **Capabilities before technologies.** Define the business capability needed, then choose enabling technology.
2. **Foundations before applications.** Advanced analytics and automation inherit the quality of the data and processes beneath them.
3. **Right level, not highest level.** The target maturity for each capability should follow strategy and economics. Maximum maturity everywhere is rarely justified.
4. **Sequence by dependency and value.** Initiatives that unlock many others, or that deliver early benefit, move first.
5. **Network maturity is bounded by weak links.** In a tiered network, end-to-end capability depends on the least connected tiers.
6. **Fund in stages.** Small, reversible commitments with explicit gates reduce the cost of being wrong.
7. **Measure outcomes, not deployments.** Counting systems installed says little. Track business results and adoption.
8. **Keep the roadmap alive.** Technology, regulation, and strategy shift, so review the roadmap on a regular cadence.
9. **People and governance are part of the plan.** Skills, ownership, and change management are initiatives, not afterthoughts.

### Maturity Models

#### A Generic Scale

The scale below is an illustrative synthesis for teaching, not a published standard. Real models define levels per capability.

| Level | Label | Typical characteristics |
| --- | --- | --- |
| 1 | Ad hoc / manual | Spreadsheets, email, person-dependent processes, little integration |
| 2 | Digitized / foundational | Core systems in place (ERP, TMS, WMS), siloed data, standard reports |
| 3 | Integrated | Systems connected within the enterprise, governed master data, common metrics |
| 4 | Connected and predictive | Data shared with partners, analytics for forecasting and exceptions, event-driven visibility |
| 5 | Adaptive / autonomous | Closed-loop decisions, simulation, automated re-planning within guardrails |

**Example capability ladder: supply visibility**

| Level | Visibility practice |
| --- | --- |
| 1 | Status by email and phone |
| 2 | Carrier portals and ERP status, Tier-1 only |
| 3 | Integrated platform with Tier-1 data and standard milestones |
| 4 | Event-based multi-tier visibility with predictive arrival estimates |
| 5 | Automated exception handling and re-planning |

#### Published Frameworks

| Framework | Focus | Notes |
| --- | --- | --- |
| CMMI (Capability Maturity Model Integration) | Process maturity | Five maturity levels from initial to optimizing. Originated in software engineering and used more broadly |
| acatech Industrie 4.0 Maturity Index | Manufacturing company development | Six stages: computerization, connectivity, visibility, transparency, predictive capacity, adaptability |
| Smart Industry Readiness Index (SIRI) | Factory-level readiness | Organized around process, technology, and organization building blocks [Unverified: pillar and dimension counts; confirm with the current publication] |
| ASCM Digital Capabilities Model (DCM) | Supply network digital capability | Treats the supply chain as a network of six level-1 capabilities and the information flows among them, and supports assessment at one node or across all nodes. It defines 38 level-2 digital capabilities and is organized around a network rather than a hierarchy. Deloitte and ASCM released it in 2019. |
| ASCM SCOR Digital Standard (SCOR DS) | Supply chain process, metric, and practice reference | Extends SCOR V12 with digital capabilities, sustainability metrics, agility, resilience, and an Orchestrate process area. It allows organizations to engage at three levels depending on their digital maturity. |
| NASA TRL | Technology readiness | Nine levels. Applies to the technology itself, not the organization [www.ascm.org +4](https://www.ascm.org/corporate-transformation/dcm) |

**Distinction to keep clear:** organizational maturity (can we use this reliably?) and technology readiness (does this technology work in operational settings?) are separate questions. A roadmap needs both.

#### Assessment Dimensions

| Dimension | Example evidence |
| --- | --- |
| Strategy and value | Documented digital goals linked to business targets, funded roadmap |
| Data | Master data governance, data quality metrics, shared identifiers (GS1 GTIN, GLN, SSCC where applicable) |
| Process | Standardized processes, documented exceptions, cross-functional ownership |
| Technology and architecture | System inventory, integration patterns, technical debt, cloud and security posture |
| People and skills | Analytics skills, change capacity, role definitions, adoption rates |
| Organization and governance | Decision rights, funding model, stage gates, benefit tracking |
| Partners and ecosystem | Supplier connectivity, data-sharing agreements, onboarding approach |
| Security and compliance | Access control, third-party risk, regulatory readiness |

### Assessment Method

1. **Scope:** choose functions, nodes, regions, and tiers to cover.
2. **Select a model and scale:** adopt a published model or tailor a generic one. Define each level in observable terms.
3. **Gather evidence:** interviews, system inventories, data profiling, process observation, sample transactions. Self-reported scores tend to run high, so evidence matters [Inference].
4. **Score with a rubric:** assign levels per capability and dimension, citing evidence.
5. **Calibrate:** compare scores across teams and sites for consistency.
6. **Set targets:** choose target levels from strategy, competitive need, and cost.
7. **Gap analysis:** weigh each gap by importance and by its effect on other capabilities.
8. **Validate with stakeholders:** confirm findings and ownership before roadmapping.

#### Maturity Profile Visual

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" role="img" aria-labelledby="t4">
<title id="t4">Maturity Profile: Current vs Target (svg_diagram)</title>
<rect x="0" y="0" width="760" height="520" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#0f172a">Maturity Profile: Current vs Target (svg_diagram)</text>
<polygon points="380.0,240.0 406.0,255.0 406.0,285.0 380.0,300.0 354.0,285.0 354.0,255.0" fill="none" stroke="#cbd5e1" stroke-width="1" />
<polygon points="380.0,210.0 432.0,240.0 432.0,300.0 380.0,330.0 328.0,300.0 328.0,240.0" fill="none" stroke="#cbd5e1" stroke-width="1" />
<polygon points="380.0,180.0 457.9,225.0 457.9,315.0 380.0,360.0 302.1,315.0 302.1,225.0" fill="none" stroke="#cbd5e1" stroke-width="1" />
<polygon points="380.0,150.0 483.9,210.0 483.9,330.0 380.0,390.0 276.1,330.0 276.1,210.0" fill="none" stroke="#cbd5e1" stroke-width="1" />
<polygon points="380.0,120.0 509.9,195.0 509.9,345.0 380.0,420.0 250.1,345.0 250.1,195.0" fill="none" stroke="#94a3b8" stroke-width="1.5" />
<line x1="380" y1="270" x2="380.0" y2="120.0" stroke="#cbd5e1" />
<line x1="380" y1="270" x2="509.9" y2="195.0" stroke="#cbd5e1" />
<line x1="380" y1="270" x2="509.9" y2="345.0" stroke="#cbd5e1" />
<line x1="380" y1="270" x2="380.0" y2="420.0" stroke="#cbd5e1" />
<line x1="380" y1="270" x2="250.1" y2="345.0" stroke="#cbd5e1" />
<line x1="380" y1="270" x2="250.1" y2="195.0" stroke="#cbd5e1" />
<polygon points="380.0,150.0 483.9,210.0 483.9,330.0 380.0,390.0 289.1,322.5 289.1,217.5" fill="#fde68a" fill-opacity="0.25" stroke="#d97706" stroke-width="2" stroke-dasharray="6 4" />
<polygon points="380.0,180.0 432.0,240.0 457.9,315.0 380.0,360.0 328.0,300.0 341.0,247.5" fill="#60a5fa" fill-opacity="0.35" stroke="#1d4ed8" stroke-width="2" />
<text x="386" y="244" font-family="Arial, sans-serif" font-size="10" fill="#475569">1</text>
<text x="386" y="214" font-family="Arial, sans-serif" font-size="10" fill="#475569">2</text>
<text x="386" y="184" font-family="Arial, sans-serif" font-size="10" fill="#475569">3</text>
<text x="386" y="154" font-family="Arial, sans-serif" font-size="10" fill="#475569">4</text>
<text x="386" y="124" font-family="Arial, sans-serif" font-size="10" fill="#475569">5</text>
<text x="380" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Strategy</text>
<text x="528" y="184" text-anchor="start" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Data</text>
<text x="528" y="362" text-anchor="start" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Process</text>
<text x="380" y="444" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Technology</text>
<text x="232" y="362" text-anchor="end" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">People</text>
<text x="232" y="184" text-anchor="end" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Partners</text>
<rect x="250" y="476" width="22" height="12" fill="#60a5fa" fill-opacity="0.35" stroke="#1d4ed8" stroke-width="2" />
<text x="280" y="487" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Current</text>
<rect x="380" y="476" width="22" height="12" fill="#fde68a" fill-opacity="0.25" stroke="#d97706" stroke-width="2" stroke-dasharray="4 3" />
<text x="410" y="487" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Target</text>
</svg>

The widest gaps in this illustrative profile sit in Data and Partners, which is typical of organizations whose internal systems are ahead of their data governance and supplier connectivity [Inference].

#### Weighted Maturity and Gap Priority

For dimension $i$ with weight $w_i$, current score $c_i$ and target $t_i$:

$$M_{current} = \sum_i w_i c_i, \qquad M_{target} = \sum_i w_i t_i, \qquad G_i = w_i\,(t_i - c_i)$$

**Example**

```python
from functools import lru_cache

dims = {
    "Strategy":   (0.15, 3.0, 4.0),   # (weight, current, target)
    "Data":       (0.25, 2.0, 4.0),
    "Process":    (0.20, 3.0, 4.0),
    "Technology": (0.15, 3.0, 4.0),
    "People":     (0.15, 2.0, 3.5),
    "Partners":   (0.10, 1.5, 3.5),
}
current = sum(w * c for w, c, t in dims.values())
target = sum(w * t for w, c, t in dims.values())
print("current", round(current, 3), "target", round(target, 3))

gaps = sorted(((round(w * (t - c), 3), n) for n, (w, c, t) in dims.items()),
              key=lambda x: (-x[0], x[1]))
print(gaps)

# Effective maturity: a capability is held to at most one level above its prerequisites
caps = {"Data quality": 2, "Integration": 3, "Visibility": 3, "Predictive analytics": 4}
prereq = {
    "Visibility": ["Data quality", "Integration"],
    "Predictive analytics": ["Visibility", "Data quality"],
}

@lru_cache(None)
def effective(c):
    base = caps[c]
    ps = prereq.get(c, [])
    if not ps:
        return base
    return min(base, min(effective(p) for p in ps) + 1)

print({c: effective(c) for c in caps})
```

**Output**



```
current 2.45 target 3.875
[(0.5, 'Data'), (0.225, 'People'), (0.2, 'Partners'), (0.2, 'Process'), (0.15, 'Strategy'), (0.15, 'Technology')]
{'Data quality': 2, 'Integration': 3, 'Visibility': 3, 'Predictive analytics': 3}
```

The weights, scores, and targets are assumptions. Data has the largest weighted gap (0.50), so data governance would head the roadmap.

#### Prerequisite-Aware (Effective) Maturity

A self-assessed score can overstate real capability when prerequisites are weak. A simple heuristic is:

$$M_{eff}(c) = \min\Big(M(c),\ \min_{p \in P(c)} M_{eff}(p) + 1\Big)$$

where $P(c)$ is the set of prerequisite capabilities of $c$. In the example, predictive analytics is self-rated 4, but its prerequisite data quality is 2, so its effective maturity is 3. The "one level above prerequisites" rule is a rule of thumb for teaching [Inference], not an established standard. Its value is that it surfaces hidden dependencies.

**Key Points**

- Maturity models give a shared language, but the scale must be defined by observable evidence.
- Targets should follow strategy and cost, not an urge to reach the top level.
- Prerequisite checks prevent overstating readiness.

### Technology Roadmapping

#### What a Roadmap Contains

A technology roadmap links several layers across time. Multi-layer approaches in the roadmapping literature (for example the "T-Plan" method from Cambridge) connect market and business drivers, products or services, technology, and resources.

| Layer | Question | Example |
| --- | --- | --- |
| Business drivers | Why act? | Reduce stockouts, meet traceability rules, cut expedite cost |
| Capabilities | What must the organization be able to do? | Multi-tier visibility, integrated planning |
| Initiatives | What work delivers each capability? | Master data cleanup, supplier connectivity wave 1 |
| Technologies | What enables the initiatives? | Integration platform, control tower, analytics |
| Resources and funding | What does it take? | Budget, skills, vendor contracts |
| Risks and assumptions | What could change the plan? | Regulatory shifts, vendor viability |

**Time structure options:**

- **Now / Next / Later:** commit detail to the near term, keep later items provisional.
- **Three horizons:** Horizon 1 improves the core, Horizon 2 builds emerging capabilities, Horizon 3 explores options.
- **Waves:** groups of initiatives delivered together because they share dependencies.

#### The Roadmapping Process

```mermaid
flowchart TD
    A["1. Strategic drivers and target operating model"] --> B["2. Baseline maturity assessment"]
    B --> C["3. Capability gap list"]
    C --> D["4. Candidate initiatives and technologies"]
    D --> E["5. Technology readiness and vendor evaluation"]
    E --> F["6. Prioritize: value, effort, risk, dependency"]
    F --> G["7. Sequence into waves"]
    G --> H["8. Resourcing and funding by stage gate"]
    H --> I["9. Execute and track benefits"]
    I --> J{"Review: drivers, technology, or regulation changed?"}
    J -->|Yes| B
    J -->|No| I
```

#### Technology Readiness and Radar

Evaluate candidate technologies for readiness before committing a date to the roadmap.

| TRL range | Meaning | Roadmap treatment |
| --- | --- | --- |
| 1–3 | Concept and early proof | Monitor, no commitment |
| 4–6 | Validated in lab or relevant environment | Small pilot, explicit exit criteria |
| 7–8 | Demonstrated and qualified in operational conditions | Scale in stages |
| 9 | Proven in operations | Adopt, standardize |

A "technology radar" classification (adopt, trial, assess, hold) is a common way to record the current stance on each technology. Revisit it on a fixed cadence.

**Selection criteria:** fit with capability need, integration effort, support for open standards and APIs, security posture, scalability, total cost of ownership, vendor viability, lock-in and exit terms, and verified references.

#### Illustrative Wave Structure

This is an example, not a prescription. Durations depend on organization size and starting point.

| Wave | Purpose | Example initiatives |
| --- | --- | --- |
| 0: Foundations (0–6 months) | Fix the base | Data governance, master data cleanup, integration architecture, security baseline, skills plan |
| 1: Connect (6–18 months) | Integrate internally and with key partners | Integrated planning platform, supplier connectivity wave 1, standard milestones |
| 2: Predict (12–30 months) | Add analytics on trusted data | Control tower visibility, predictive arrival estimates, demand sensing |
| 3: Orchestrate (24–48 months) | Close the loop | Automated exception handling, scenario simulation, ecosystem data sharing |

### Prioritization and Investment Math

The calculations below use illustrative inputs. Real decisions need organization-specific data and sensitivity analysis.

#### Weighted Scoring

$$S_k = \sum_j w_j\, s_{kj}$$

Score each initiative $k$ against criteria $j$ (strategic fit, value, risk reduction, effort, dependency leverage). Weights should be agreed before scoring to limit bias.

#### Weighted Shortest Job First (WSJF)

WSJF ranks work by cost of delay divided by duration:

$$WSJF = \frac{V + T + R}{D}$$

where $V$ is business value, $T$ is time criticality, $R$ is risk reduction or opportunity enablement, and $D$ is duration (or size). Scores are usually relative values.

**Example**

| Initiative | $V$ | $T$ | $R$ | $D$ | WSJF |
| --- | --- | --- | --- | --- | --- |
| A | 8 | 5 | 3 | 4 | 4.0 |
| B | 5 | 8 | 5 | 2 | 9.0 |
| C | 13 | 3 | 8 | 10 | 2.4 |

B ranks first despite lower raw value because it is short and time-critical. C ranks last because it is large. WSJF is a heuristic and can undervalue large foundational work, so pair it with dependency analysis.

#### Net Present Value, IRR, and Payback

$$NPV = \sum_{t=0}^{n} \frac{CF_t}{(1+r)^t}$$

**Example**

An initiative costs $1.2M at $t=0$ and returns $0.5M, $0.7M, $0.8M, and $0.8M in years 1 to 4. The discount rate is $r = 10\%$.

- NPV ≈ $0.98M.
- IRR ≈ 40.7%.
- Simple payback: cumulative cash flow reaches zero at the end of year 2, so 2.0 years.
- Discounted payback: cumulative discounted cash flow is −$0.167M after year 2 and +$0.434M after year 3, so about 2.3 years.
- Risk-adjusted: if only 70% of benefits are realized, NPV falls to about $0.33M.

Benefits in digital programs are often indirect, shared across functions, or realized only after process change. Present ranges and state assumptions rather than a single number [Inference].

#### Staged Funding (Option Value of a Pilot)

Let $P$ be pilot cost, $R$ be rollout cost, $B$ be the value of benefits if the pilot succeeds, and $p$ the probability of success.

$$EV_{upfront} = -P - R + pB, \qquad EV_{staged} = -P + p\,(B - R), \qquad EV_{staged} - EV_{upfront} = (1-p)R$$

**Example**

$P = \$0.2$M, $R = \$3.0$M, $B = \$6.0$M, $p = 0.5$.

- Upfront commitment: $-0.2 - 3.0 + 3.0 = -\$0.2$M.
- Staged: $-0.2 + 0.5 \times (6.0 - 3.0) = +\$1.3$M.
- Difference: $(1 - 0.5) \times 3.0 = \$1.5$M.

Staging pays when the pilot genuinely informs the rollout decision and the rollout can be stopped. It does not help if the pilot is too small to be informative or if the organization will scale regardless of results.

#### Dependency-Aware Sequencing and Critical Path

Initiatives form a directed acyclic graph. The earliest finish of an initiative is its duration plus the latest finish among its prerequisites.

```mermaid
flowchart LR
    I1["I1 Master data cleanup<br/>6 mo"] --> I2["I2 Supplier connectivity wave 1<br/>9 mo"]
    I1 --> I3["I3 Integrated planning platform<br/>12 mo"]
    I2 --> I4["I4 Control tower visibility<br/>8 mo"]
    I3 --> I4
    I4 --> I5["I5 Predictive ETA and demand sensing<br/>6 mo"]
    I2 --> I6["I6 Supplier connectivity wave 2<br/>12 mo"]
    I5 --> I8["I8 AI exception management<br/>6 mo"]
    I7["I7 Workforce upskilling<br/>18 mo"] --> I8
```

**Example**

```python
from functools import lru_cache

inits = {
    "I1 Master data cleanup": (6, []),
    "I2 Supplier connectivity wave 1": (9, ["I1 Master data cleanup"]),
    "I3 Integrated planning platform": (12, ["I1 Master data cleanup"]),
    "I4 Control tower visibility": (8, ["I2 Supplier connectivity wave 1",
                                        "I3 Integrated planning platform"]),
    "I5 Predictive ETA and demand sensing": (6, ["I4 Control tower visibility"]),
    "I6 Supplier connectivity wave 2": (12, ["I2 Supplier connectivity wave 1"]),
    "I7 Workforce upskilling": (18, []),
    "I8 AI exception management": (6, ["I5 Predictive ETA and demand sensing",
                                       "I7 Workforce upskilling"]),
}

@lru_cache(None)
def finish(n):
    duration, prereqs = inits[n]
    start = max((finish(p) for p in prereqs), default=0)
    return start + duration

def start(n):
    return max((finish(p) for p in inits[n][1]), default=0)

for n in inits:
    print(n, start(n), finish(n))

def critical_path(n):
    prereqs = inits[n][1]
    if not prereqs:
        return [n]
    driver = max(prereqs, key=finish)
    return critical_path(driver) + [n]

last = max(inits, key=finish)
print("end", finish(last))
print(critical_path(last))
```

**Output**



```
I1 Master data cleanup 0 6
I2 Supplier connectivity wave 1 6 15
I3 Integrated planning platform 6 18
I4 Control tower visibility 18 26
I5 Predictive ETA and demand sensing 26 32
I6 Supplier connectivity wave 2 15 27
I7 Workforce upskilling 0 18
I8 AI exception management 32 38
end 38
['I1 Master data cleanup', 'I3 Integrated planning platform', 'I4 Control tower visibility', 'I5 Predictive ETA and demand sensing', 'I8 AI exception management']
```

The program takes 38 months, and the critical path runs through the integrated planning platform. Supplier connectivity wave 1 (finishing at month 15) has 3 months of slack, and workforce upskilling (finishing at month 18) has 14 months of slack against its use in I8. Accelerating I3 shortens the program, while accelerating I2 alone does not. Durations are assumptions, and real plans add resource constraints.

**Key Points**

- Rank initiatives by value and cost of delay, then correct the ranking for dependencies.
- Staged funding converts a large bet into a sequence of smaller, informed decisions.
- The critical path shows where schedule effort pays off.

### Tiered Network Implications

#### Why Network Maturity Is Different

A company can raise its own maturity, but end-to-end capability (visibility, traceability, collaborative planning) depends on data from suppliers several tiers deep. Sub-tier suppliers are often smaller, use different systems, and sell to many customers with competing requirements.

**End-to-end data availability.** If the probability that a tier supplies usable data for a product is $a_t$, and tiers act independently, the chance that complete data is available through all tiers is:

$$A_{chain} = \prod_{t} a_t$$

**Example**

Tiers 1, 2, 3 supply usable data with probabilities 0.9, 0.7, and 0.4.

- $A_{chain} = 0.9 \times 0.7 \times 0.4 = 0.252$.
- Raising Tier-3 from 0.4 to 0.7 gives $0.9 \times 0.7 \times 0.7 = 0.441$.
- A broader lift of Tier-2 to 0.8 and Tier-3 to 0.6 gives $0.9 \times 0.8 \times 0.6 = 0.432$.

The weakest tier dominates, and effort is usually best focused where improvement per unit of effort is largest. Independence is a simplifying assumption, and real partners' data gaps often correlate.

**Regulatory pull is making this concrete.** From 18 February 2027 the EU battery passport is mandatory for electric-vehicle batteries, light-means-of-transport batteries, and industrial batteries above 2 kWh placed on the EU market. In a European Commission industry survey discussed in July 2026, only 15% of respondents said they felt very confident that the required passport data would be available within their value chain by February 2027. That gap is a network maturity gap, not a software gap. The Commission's indicative timeline points to the first Ecodesign for Sustainable Products Regulation delegated act, covering iron and steel, around the end of 2026. On due diligence, the amended Corporate Sustainability Due Diligence Directive covers only EU companies with more than 5,000 employees and more than €1.5 billion net turnover, and applies from 26 July 2029. Commentators note that the effects of the Omnibus changes extend beyond the in-scope companies. I cannot verify developments after the most recent sources I reviewed, so check current regulatory status before planning. [Why the EU Is About to Miss Its Own Battery Passport Deadline—While Industry's Stays Fixed +4](https://battery-tech.net/why-the-eu-is-about-to-miss-its-own-battery-passport-deadline-while-industrys-stays-fixed/)

#### Segmenting Suppliers for Digital Onboarding

Not every supplier should be onboarded the same way. Segment by criticality to the network and by current digital capability.

```mermaid
flowchart TD
    A["Supplier"] --> B{"Critical to continuity or compliance?"}
    B -->|Yes| C{"Digitally capable today?"}
    B -->|No| D{"High spend or many shared parts?"}
    C -->|Yes| C1["Integrate: API or EDI, event data, joint roadmap"]
    C -->|No| C2["Assist: funded onboarding, templates, training, dual-source plan"]
    D -->|Yes| D1["Connect: portal or web EDI, standard data set"]
    D -->|No| D2["Light touch: simple portal or file upload"]
```

**Onboarding ladder (example):**

| Level | Connection method | Typical data |
| --- | --- | --- |
| A | Email and spreadsheets | Periodic status |
| B | Web portal | Order confirmations, shipment notices, certificates |
| C | EDI or file exchange | Orders, advance ship notices, invoices |
| D | API and event streaming | Real-time inventory, capacity, shipment events |

Common data standards include GS1 identifiers (GTIN for trade items, GLN for locations, SSCC for logistic units), GS1 EPCIS for event-based traceability, and EDI message sets such as X12 or EDIFACT. Sector data spaces (for example Catena-X in automotive) aim to share data under agreed rules [Unverified: scope, adoption, and technical details vary and change].

#### Coordinating Roadmaps Across Tiers

- **Publish a minimum data set and a standard** so each supplier builds once, not once per customer.
- **Share cost and benefit.** Funding, shared platforms, or longer contracts can offset supplier burden. Mandates without support risk non-compliance or supplier exit.
- **Start with lighthouse suppliers** to prove the approach and create reference patterns.
- **Define data-sharing agreements** covering ownership, confidentiality, and permitted use before technical integration.
- **Avoid portal fatigue.** Suppliers serving many customers resist separate portals for each. Interoperability reduces duplication.
- **Include a fallback.** For critical suppliers who cannot mature in time, plan dual-sourcing or inventory buffers.

**Key Points**

- Network capability is limited by the least connected tiers, so partner readiness belongs in the roadmap.
- Supplier segmentation matches the onboarding effort to criticality and capability.
- Regulation can fix dates that the roadmap must absorb.

### Governance, Operating Model, and Change

#### Stage Gates

| Gate | Decision | Evidence |
| --- | --- | --- |
| G0: Idea | Explore? | Strategic fit, rough value |
| G1: Business case | Fund a pilot? | Capability gap, value and cost range, prerequisites, risks |
| G2: Pilot | Proceed to scale? | Pilot results against predefined exit criteria, adoption signals |
| G3: Scale | Release rollout funding by wave | Integration readiness, change plan, support model |
| G4: Operate | Continue, optimize, or retire? | Benefit realization against baseline |

#### Roles

| Role | Responsibility |
| --- | --- |
| Executive sponsor | Owns value and removes cross-functional obstacles |
| Steering committee | Approves priorities, funding, and gates |
| Architecture board | Sets integration, security, and data standards |
| Data owners and stewards | Define and maintain data quality rules |
| Initiative lead | Delivers scope, schedule, and benefits |
| Business process owner | Owns process change and adoption |
| Supplier relationship lead | Manages partner onboarding and agreements |

#### Operating Practices

- **Data governance** with named owners and measurable quality rules (accuracy, completeness, timeliness, consistency, uniqueness).
- **Architecture principles** such as open standards, API-first integration, reusable data products, and avoiding point-to-point sprawl [Inference: common practice, not universal].
- **Security and compliance by design**, including third-party risk and relevant frameworks (for example ISO/IEC 27001 or the NIST Cybersecurity Framework).
- **Change management** using a structured approach (such as ADKAR or Kotter's steps), with training, role redesign, and adoption tracking.
- **Benefit tracking** owned by the business, not only by the technology team.
- **Quarterly roadmap reviews** to reflect new technology, regulation, and results.

### Implementation Lifecycle

1. **Align on strategy and drivers:** write down the business outcomes and constraints (service, cost, resilience, compliance).
2. **Assess current maturity and prerequisites:** use evidence, not opinion.
3. **Set target maturity by capability:** justify each target.
4. **Build the initiative portfolio:** include data, process, skills, and partner initiatives, not only software.
5. **Evaluate technology readiness and vendors:** use criteria and a technology radar.
6. **Prioritize and sequence:** scoring, WSJF, dependency graph, critical path.
7. **Fund in stages:** define gate criteria and exit conditions up front.
8. **Execute wave by wave:** deliver value early, measure adoption.
9. **Reassess maturity on a schedule:** typically annually, or after major change.

**Checkpoint 1:** A team rates its "predictive analytics" capability at 4, but its data quality is 2 and its visibility is 3. Using the prerequisite rule above, what is its effective maturity?

**Answer:** Visibility has effective level 3 (limited by integration at 3, plus one). Predictive analytics is limited by the minimum prerequisite plus one: $\min(4, \min(3, 2) + 1) = 3$. Data quality is the binding constraint.

### Performance Indicators

| KPI group | Examples |
| --- | --- |
| Progress | Maturity score trend by capability, initiatives delivered on time, share of roadmap funded |
| Foundation health | Master data completeness and accuracy, integration coverage, interface error rate |
| Adoption | Active users of new tools, share of decisions made in the system, manual workaround rate |
| Network reach | Share of spend or critical suppliers connected by level, visibility depth by tier, data timeliness |
| Business value | Forecast accuracy, on-time in-full, inventory days, expedite cost, planner productivity, cash-to-cash cycle |
| Risk and compliance | Supplier data-readiness against regulatory dates, security findings, audit results |

### Risks and Failure Modes

| Risk | Description | Mitigation |
| --- | --- | --- |
| Pilot purgatory | Successful pilots never scale [Inference: widely reported by practitioners] | Define scale criteria at G1, fund wave-based rollout, assign business owners |
| Technology-first buying | Platform chosen before capability and data readiness | Gap analysis before vendor selection |
| Data debt | Poor master data undermines every application | Data governance as Wave 0, quality KPIs |
| Over-ambitious targets | Level 5 everywhere, at high cost | Set targets by strategy and economics |
| Self-assessment inflation | Scores overstated | Evidence-based rubrics, calibration, prerequisite checks |
| Integration sprawl | Point-to-point links multiply | Architecture principles, reusable interfaces |
| Vendor lock-in | Hard to exit or integrate | Open standards, contract exit terms |
| Weak change management | Tools launched without adoption | Training, role changes, adoption metrics |
| Supplier burden | Requirements exceed small suppliers' capacity | Tiered onboarding, funding, shared standards |
| Regulatory shifts | Dates and scope change | Regular review, modular design |
| Benefit overstatement | Business case ignores adoption and process change | Range-based estimates, post-implementation reviews |
| Cybersecurity exposure | More connections widen attack surface | Security baseline, third-party risk management |
| Stale roadmap | Plan ignores new conditions | Quarterly reviews, explicit assumptions |

**Checkpoint 2:** Why might a staged pilot be worth more than a single large commitment even when the final rollout is the same?

**Answer:** Staging avoids spending the rollout cost if the pilot fails. The value of that protection is $(1-p)R$, where $p$ is the probability of success and $R$ is the rollout cost, provided the pilot is informative and the rollout can actually be stopped.

### Emerging Developments

- **Network-oriented reference models.** The SCOR Digital Standard appeared in September 2022 as a restructured model with three engagement levels. ASCM's Digital Capabilities Model maps each of its digital capabilities to SCOR Digital Standard elements. Adoption levels vary by organization and sector [Unverified]. [supplychainbrain](https://www.supplychainbrain.com/technology/all-technology/article/15876338/the-supply-chain-has-a-new-paradigm)[ascm](https://www.ascm.org/corporate-transformation/dcm)
- **Passport-style regulation.** Digital product passports under the EU battery rules, and later under Ecodesign rules for other product groups, turn tier-level data readiness into a compliance requirement. Product-specific timelines are set by delegated acts and may change.
- **Data spaces and shared standards.** [Inference] Sector data-sharing initiatives may reduce duplicated supplier onboarding, but their scale and neutrality are still developing.
- **AI-enabled planning and exception handling.** [Speculation] AI agents may automate more of the sense-and-respond loop, which would raise the importance of data quality, guardrails, and governance, not lower it.
- **Composable and modular architecture.** [Inference] Smaller, replaceable components may make roadmaps more reversible, at the cost of more integration management.
- **Continuous maturity assessment.** [Inference] Instrumented processes can supply ongoing measurement instead of occasional surveys, but I cannot verify how widely this is practiced.

**Checkpoint 3:** A buyer wants full multi-tier traceability by a fixed regulatory date. Tier-1, Tier-2, and Tier-3 suppliers supply usable data with probabilities 0.95, 0.80, and 0.50. What is the chance that complete data is available, and where should effort go first?

**Answer:** $0.95 \times 0.80 \times 0.50 = 0.38$. Tier-3 is the weakest link. Raising it to 0.80 gives $0.95 \times 0.80 \times 0.80 = 0.608$, a larger gain than any equal-sized improvement elsewhere. The assumption of independence should be checked against real data.

**Conclusion**

Digital maturity assessment tells an organization where it actually stands on the capabilities its strategy needs. Technology roadmapping then turns the gaps into sequenced, funded initiatives. The central ideas are that foundations come before advanced applications, targets should be set by strategy and economics, and sequencing should respect dependencies and the critical path. In a tiered supply network, partner readiness is part of the plan, because end-to-end capability is limited by the least connected tiers. Staged funding, clear governance, benefit tracking, and regular review keep the roadmap realistic as technology and regulation change.

**Related Topics**

- Supply Chain Control Towers and Multi-Tier Visibility
- Master Data Management and Data Governance
- Supplier Onboarding and Collaboration Platforms
- Integration Architecture: EDI, APIs, and Event-Driven Design
- GS1 Standards, EPCIS, and Traceability
- Digital Product Passports and Regulatory Traceability
- Business Case Development and Benefits Realization
- Change Management and Digital Skills Development
- Cybersecurity and Third-Party Risk in Supply Networks
- Enterprise Architecture and Technology Portfolio Management
- Supply Chain Resilience and Risk Mapping
- SCOR Digital Standard and Performance Benchmarking