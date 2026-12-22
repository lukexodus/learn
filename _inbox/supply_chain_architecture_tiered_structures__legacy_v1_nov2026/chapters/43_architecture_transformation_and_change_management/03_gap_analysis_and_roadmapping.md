## Gap Analysis and Roadmapping


### Overview

**Gap analysis** is the structured comparison of a supply chain's current architecture (the *baseline*) against the architecture the organization intends to operate (the *target*). It identifies what is missing, misaligned, or obsolete. **Roadmapping** converts those gaps into a sequenced, funded, and governed plan of initiatives that moves the organization through stable intermediate states to the target.

In a tiered supply chain, the exercise is harder than in an internal enterprise architecture. Many of the elements being changed (supplier systems, sub-tier relationships, data quality, contractual terms) sit outside the focal company's direct control. Gap analysis must therefore cover the **extended network** and the **influence mechanisms** (contracts, incentives, technology onboarding) needed to close gaps beyond Tier-1.

### Foundational Concepts (Refreshers)

**Tiered supply chain structure.** A focal company (often called Tier-0, the OEM, brand owner, or buyer) purchases from **Tier-1** suppliers. Tier-1 suppliers purchase from **Tier-2** suppliers, who purchase from **Tier-3** suppliers, and so on down to raw material sources. Most focal companies contract directly only with Tier-1.

**Baseline architecture.** The documented as-is state of processes, data, applications, technology, organization, and network structure.

**Target architecture.** The documented to-be state that satisfies strategic drivers such as resilience, cost, speed, compliance, and sustainability.

**Transition architecture.** A stable, deployable intermediate state between baseline and target. Each delivers incremental value and can be paused at without leaving the network in a broken state. The term comes from enterprise architecture practice (for example, The Open Group Architecture Framework, TOGAF, which uses "transition architectures" and "plateaus").

**Architecture domains** typically assessed in a supply chain gap analysis:

| Domain | Scope in a Tiered Supply Chain |
| --- | --- |
| Network / Structure | Number of tiers, supplier count per tier, geographic footprint, single/dual sourcing, nodes and lanes |
| Business Process | Plan, source, make, deliver, return, collaboration and exception handling across tiers |
| Data / Information | Supplier master data, bill of materials (BOM) depth, part/serial traceability, sub-tier disclosure |
| Application | ERP, SRM, TMS, WMS, supplier portals, planning and control-tower systems |
| Technology / Integration | EDI, APIs, event streaming, network platforms, identity and security |
| Organization / Governance | Roles, decision rights, supplier management model, policies, contracts |
| People / Skills | Analytics, supplier development, change management capability |
| Risk / Compliance | Regulatory due diligence, ESG, trade compliance, continuity planning |

### Gap Analysis

#### Gap Categories

| Category | Description | Typical Tiered Supply Chain Example |
| --- | --- | --- |
| Structural gap | Network shape differs from what strategy requires | Single-source Tier-2 foundry behind multiple Tier-1 suppliers |
| Visibility gap | Cannot see nodes, inventory, or events | Tier-3 raw material origin unknown |
| Data gap | Missing, inconsistent, or non-standard data | Supplier IDs differ across ERP instances |
| Process gap | Process absent, manual, or misaligned | Disruption escalation takes days across tiers |
| Technology gap | Systems cannot support target capability | Batch EDI cannot support real-time event feeds |
| Performance gap | KPI baseline below target | On-time-in-full (OTIF) 88% vs. 95% target |
| Governance / Contractual gap | Obligations do not flow down | No sub-tier disclosure clause in Tier-1 contracts |
| Compliance gap | Regulatory or policy requirement unmet | No traceability to smelter or farm level |
| Skills / Capacity gap | Insufficient capability to operate target state | No team to run supplier risk analytics |
| Resilience gap | Exposure exceeds tolerance | Long lead-time parts with no qualified alternate |

#### Methodology

```mermaid
flowchart TD
    A[Define scope and drivers] --> B[Capture baseline architecture]
    B --> C[Define target architecture]
    C --> D[Compare across domains]
    D --> E[Classify and quantify gaps]
    E --> F[Root cause analysis]
    F --> G[Prioritize gaps]
    G --> H[Define closure options]
    H --> I[Sequence into transition architectures]
    I --> J[Build roadmap and governance]
    J --> K{Review cadence}
    K -->|Context change| B
    K -->|On track| L[Execute and measure]
    L --> K
```

1. **Define scope and drivers.** Fix the product families, tiers, regions, and time horizon. State the business drivers (for example, resilience to single-point failure, regulatory traceability, cost-to-serve reduction). Scope in terms of *spend coverage* or *critical-part coverage*, not "all suppliers."
2. **Capture the baseline.** Document the as-is state with evidence, not opinion (see techniques below).
3. **Define the target.** Express the target as measurable capability levels and KPIs, not only as solutions. "Tier-2 mapped spend of at least 90%" is a target; "buy a visibility platform" is a solution.
4. **Compare across domains.** Build a baseline-versus-target matrix for every domain and tier.
5. **Classify and quantify.** Assign each gap a category, a magnitude (maturity delta, KPI delta, coverage delta), and an owner.
6. **Root-cause.** Separate symptoms from causes (see below).
7. **Prioritize.** Rank by value, risk reduction, urgency, effort, and dependencies.
8. **Define closure options.** For each gap, consider build, buy, partner, contract, or accept-the-gap.
9. **Sequence and roadmap.** Group closures into waves aligned with transition architectures.
10. **Govern and re-baseline.** Revisit gaps on a cadence because both baseline and target move.

#### Baseline Capture Techniques

| Technique | Use | Output |
| --- | --- | --- |
| Supplier mapping / network discovery | Establish who is in Tier-1 through Tier-N | Node-and-edge network model, coverage percentage |
| Value stream mapping | Find delay and waste across tier handoffs | End-to-end lead time and wait-time profile |
| SCOR-style process assessment | Benchmark Plan/Source/Make/Deliver/Return/Enable-type processes (category names vary by SCOR version) | Process-level performance attributes |
| Capability maturity assessment | Score capability on an ordinal scale | Maturity heatmap |
| Application and interface inventory | Document systems and integrations | Interface catalog, integration debt |
| Data profiling and lineage review | Quantify completeness, duplicates, standard conformance | Data quality scorecards |
| Contract review | Check clauses (flow-down, audit rights, disclosure) | Clause coverage matrix |
| Risk assessment (FMEA, exposure mapping) | Identify failure modes and concentration | Ranked risk register |
| Interviews and workshops | Capture tacit knowledge and pain points | Validated issue list |

**Maturity scale used in examples** (a common five-level convention; adapt to organizational standards):

| Level | Name | Meaning |
| --- | --- | --- |
| 1 | Ad hoc | Undocumented, person-dependent |
| 2 | Repeatable | Basic, inconsistent across units |
| 3 | Defined | Standardized and documented |
| 4 | Managed | Measured and controlled |
| 5 | Optimized | Continuously improved, predictive |

#### Defining the Target

Target states are driven by several sources:

- **Strategy:** dual-sourcing for critical parts, regionalization, speed-to-market
- **Resilience policy:** time-to-recover (TTR) and time-to-survive (TTS) tolerances per critical node
- **Regulation:** supply chain due diligence and traceability requirements (for example, German Supply Chain Due Diligence Act, EU due diligence directives, US forced-labor import restrictions). Applicability, scope, and timelines change, so verify current requirements before baselining.
- **Customer commitments:** contractual service levels and sustainability pledges
- **Benchmarks:** peer or industry capability levels

**Key Points**

- Targets should be tier-specific. A uniform "Tier-N digital maturity of 4" is unrealistic because lower-tier suppliers are often small, with limited digital capability.
- Use a **risk-tiered target**: demand higher visibility and capability from nodes that are critical (sole-source, long lead time, high spend, high regulatory exposure).

#### Gap Analysis Matrix

A simplified matrix, modeled on the TOGAF gap-analysis technique, lists baseline elements down the side and target elements across the top, then marks each as retained, changed, eliminated, or new.

| Baseline Element | Target Element | Status | Gap Statement |
| --- | --- | --- | --- |
| Per-plant supplier IDs | Global unified supplier master | Changed | Consolidate and de-duplicate identifiers |
| Batch EDI (daily) with Tier-1 | API/event feeds with Tier-1 | Changed | Upgrade integration pattern |
| Manual spreadsheets for Tier-2 | Network platform with sub-tier disclosure | Eliminated / New | Retire spreadsheets, introduce disclosure workflow |
| None | Supplier risk monitoring service | New | Procure or build monitoring capability |
| Annual supplier audit | Continuous compliance evidence | Changed | Shift to continuous evidence collection |
| Tier-1 contract template v3 | Template with flow-down and disclosure clauses | Changed | Renegotiate at renewal |

A target element with no baseline counterpart is a **new** capability. A baseline element with no target counterpart is a candidate for **decommissioning**, which is easy to forget and leaves redundant cost.

#### Quantifying Gaps

**Maturity gap.** For capability $i$ with current level $C_i$, target level $T_i$, and strategic weight $w_i$:

$$G_i = w_i\,(T_i - C_i)$$



$$G_{total} = \sum_{i=1}^{n} w_i\,(T_i - C_i), \quad \sum_{i=1}^{n} w_i = 1$$

**KPI gap.** For a performance metric:

$$\Delta_{KPI} = KPI_{target} - KPI_{baseline}$$

**Tier visibility coverage.** For tier $k$, with the set of suppliers $S_k$ and the subset mapped (identified and validated) $M_k$, spend-weighted coverage is:

$$V_k^{spend} = \frac{\sum_{s \in M_k} spend_s}{\sum_{s \in S_k} spend_s}$$

Count-based coverage is $V_k^{count} = \frac{|M_k|}{|S_k|}$. Report both, since a few high-spend suppliers can distort either.

**Risk exposure gap.** Failure Mode and Effects Analysis (FMEA) computes a Risk Priority Number from severity $S$, occurrence $O$, and detection difficulty $D$ (each typically scored 1 to 10):

$$RPN = S \times O \times D$$

The gap is the difference between current RPN and the tolerable RPN for a given node.

**Gap closure rate** tracks roadmap progress, where $G_0$ is the initial total weighted gap and $G_t$ is the remaining gap at time $t$:

$$GCR_t = \frac{G_0 - G_t}{G_0}$$

#### Root Cause Analysis

Surface gaps are usually symptoms. Common root causes in tiered structures:

| Symptom | Typical Root Causes |
| --- | --- |
| Tier-2 not visible | No contractual disclosure obligation; Tier-1 treats sub-tier as competitive information; no incentive |
| Late disruption detection | Event data not shared; batch integration; no agreed escalation protocol |
| Inconsistent supplier data | No data owner; multiple ERPs; no global identifier standard |
| Slow supplier onboarding | Heavy onboarding workflow; lack of tiered onboarding paths for small suppliers |
| Traceability failures | Part/lot identifiers not carried through transformation steps |

Use *5 Whys* and fishbone diagrams, and validate causes with data where possible.

#### Prioritization

Rank gaps with a transparent scoring model. A simple composite used in the example below:

$$P_i = \frac{G_i \times R_i}{E_i}$$

where $G_i$ is the weighted gap, $R_i$ is risk reduction (1 to 10), and $E_i$ is estimated effort (for example, person-months). This is one reasonable heuristic [Inference: it is illustrative, and organizations should calibrate scales and weights].

An alternative from agile portfolio practice is **Weighted Shortest Job First (WSJF)**:

$$WSJF = \frac{CoD}{Duration}, \quad CoD = BusinessValue + TimeCriticality + RiskReductionOrOpportunityEnablement$$

where $CoD$ is Cost of Delay.

Other prioritization aids:

- **Impact-effort matrix:** quick wins, major projects, fill-ins, avoid
- **Kraljic segmentation** (strategic, leverage, bottleneck, non-critical items): decide where supplier engagement effort is worth spending
- **Criticality filter:** gaps affecting sole-source or regulated flows take precedence regardless of score

**Prioritization alone is not sequencing.** A lower-priority gap may need to be closed first because others depend on it.

#### Closure Options

| Option | When Appropriate |
| --- | --- |
| Build | Differentiating capability, specialized process |
| Buy / subscribe | Commodity capability (for example, network platforms, risk data feeds) |
| Partner | Capability needed across industry (consortia, shared standards) |
| Contract | Gap is obligation or incentive based (flow-down clauses, service-level agreements) |
| Develop supplier | Supplier capability is the constraint |
| Switch / re-source | Supplier cannot or will not close the gap |
| Accept | Closure cost exceeds risk-weighted benefit; document the acceptance |

#### Worked Example

**Example**

A consumer-electronics OEM (Tier-0) has three supply tiers. It wants to move from a Tier-1-only view to a multi-tier visibility architecture. After assessment, it records five gaps.

| ID | Gap | Domain | Current ($C$) | Target ($T$) | Weight ($w$) | Effort (person-months) | Risk Reduction (1-10) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| G1 | Multi-tier supplier master data | Data | 2 | 4 | 0.25 | 6 | 8 |
| G2 | Tier-2/3 visibility | Network / Process | 1 | 4 | 0.30 | 12 | 9 |
| G3 | Real-time event integration (EDI/API) | Technology | 2 | 4 | 0.20 | 9 | 6 |
| G4 | Supplier risk monitoring | Risk | 2 | 4 | 0.15 | 5 | 7 |
| G5 | Traceability and compliance | Governance | 1 | 3 | 0.10 | 8 | 6 |

Dependencies identified by the architecture team:

- G2 requires G1 (cannot map sub-tiers without a unified supplier identity)
- G3 requires G1 (event feeds need a canonical supplier and part identity)
- G4 requires G2 (risk monitoring needs a mapped network)
- G5 requires G2 (traceability requires the mapped network)

The following Python script scores, ranks, and sequences the gaps into waves using priority as a tie-breaker within each dependency level.

```python
from dataclasses import dataclass
from graphlib import TopologicalSorter


@dataclass(frozen=True)
class Gap:
    gap_id: str
    name: str
    current: int
    target: int
    weight: float
    effort_pm: float
    risk_reduction: int


gaps = [
    Gap("G1", "Multi-tier supplier master data", 2, 4, 0.25, 6, 8),
    Gap("G2", "Tier-2/3 visibility", 1, 4, 0.30, 12, 9),
    Gap("G3", "Real-time event integration (EDI/API)", 2, 4, 0.20, 9, 6),
    Gap("G4", "Supplier risk monitoring", 2, 4, 0.15, 5, 7),
    Gap("G5", "Traceability and compliance", 1, 3, 0.10, 8, 6),
]

# Predecessor map: node -> set of prerequisite nodes
dependencies = {
    "G1": set(),
    "G2": {"G1"},
    "G3": {"G1"},
    "G4": {"G2"},
    "G5": {"G2"},
}

weighted_gap = {g.gap_id: g.weight * (g.target - g.current) for g in gaps}
priority = {
    g.gap_id: weighted_gap[g.gap_id] * g.risk_reduction / g.effort_pm
    for g in gaps
}

for g in sorted(gaps, key=lambda g: priority[g.gap_id], reverse=True):
    print(f"{g.gap_id} | {g.name} | wtd_gap={weighted_gap[g.gap_id]:.2f} "
          f"| priority={priority[g.gap_id]:.3f}")
print(f"Total weighted gap: {sum(weighted_gap.values()):.2f}\n")

sorter = TopologicalSorter(dependencies)
sorter.prepare()
wave = 1
while sorter.is_active():
    ready = sorted(sorter.get_ready(), key=lambda n: priority[n], reverse=True)
    print(f"Wave {wave}: {', '.join(ready)}")
    sorter.done(*ready)
    wave += 1
```

**Output**

```text
G2 | Tier-2/3 visibility | wtd_gap=0.90 | priority=0.675
G1 | Multi-tier supplier master data | wtd_gap=0.50 | priority=0.667
G4 | Supplier risk monitoring | wtd_gap=0.30 | priority=0.420
G3 | Real-time event integration (EDI/API) | wtd_gap=0.40 | priority=0.267
G5 | Traceability and compliance | wtd_gap=0.20 | priority=0.150
Total weighted gap: 2.30

Wave 1: G1
Wave 2: G2, G3
Wave 3: G4, G5
```

(`graphlib` requires Python 3.9 or later. Output formatting may vary slightly by Python version and platform.)

**Interpretation**

- G2 has the highest priority score, but G1 is scheduled first because G2 depends on it. Priority ranks value; sequencing respects dependencies.
- G3 scores low on priority but is cheap to start in Wave 2 alongside G2 because both unblock after G1.
- Gap closure rate, assuming each gap closes fully on completion of its wave:
  - After Wave 1: remaining $G = 2.30 - 0.50 = 1.80$, so $GCR = 0.50/2.30 \approx 21.7\%$
  - After Wave 2: remaining $G = 1.80 - (0.90 + 0.40) = 0.50$, so $GCR = 1.80/2.30 \approx 78.3\%$
  - After Wave 3: $GCR = 100\%$

Partial closure is common in practice, so measure maturity deltas at checkpoints rather than assuming binary completion.

### Roadmapping

#### Roadmap Components

| Component | Purpose |
| --- | --- |
| Vision and target outcomes | Anchor the roadmap to measurable results |
| Themes / workstreams | Group related initiatives (for example, Data Foundation, Visibility, Risk, Compliance, Supplier Enablement) |
| Initiatives and work packages | Concrete deliverables with owners, budgets, and acceptance criteria |
| Transition architectures | Stable plateaus with defined capability and KPI levels |
| Milestones and stage gates | Decision points for continue, adjust, or stop |
| Dependencies | Technical, organizational, and supplier-readiness prerequisites |
| Benefits and KPIs | Value realization measures tied to gaps |
| Resources and funding | Budget, skills, and supplier incentives |
| Risks and assumptions | Known threats to delivery |
| Governance | Decision rights, cadence, escalation, change control |

#### Transition Architecture Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="100%" role="img" aria-label="Baseline to target transition with plateaus">
<title>Baseline to Target Transition Plateaus (svg_diagram)</title>
<rect width="800" height="300" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Baseline to Target Transition Plateaus (svg_diagram)</text>
<text x="405" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Architecture gap = Target - Baseline</text>
<line x1="30" y1="60" x2="780" y2="60" stroke="#555555" stroke-width="1.5" />
<line x1="30" y1="60" x2="30" y2="70" stroke="#555555" stroke-width="1.5" />
<line x1="780" y1="60" x2="780" y2="70" stroke="#555555" stroke-width="1.5" />
<rect x="30" y="80" width="150" height="120" rx="8" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="105" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Baseline (As-Is)</text>
<text x="105" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Tier-1 mapped: 100%</text>
<text x="105" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Tier-2 mapped: 60%</text>
<text x="105" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Tier-3 mapped: 15%</text>
<text x="105" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Batch EDI, siloed data</text>
<rect x="230" y="80" width="150" height="120" rx="8" fill="#fff4d6" stroke="#d98e04" stroke-width="2" />
<text x="305" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Transition 1</text>
<text x="305" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Unified supplier master</text>
<text x="305" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Common tier taxonomy</text>
<text x="305" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Data owners assigned</text>
<text x="305" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Governance in place</text>
<rect x="430" y="80" width="150" height="120" rx="8" fill="#fff4d6" stroke="#d98e04" stroke-width="2" />
<text x="505" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Transition 2</text>
<text x="505" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Tier-1 API/event feeds</text>
<text x="505" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Tier-2 mapped: 75%</text>
<text x="505" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Tier-3 mapped: 30%</text>
<text x="505" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Sub-tier disclosure</text>
<rect x="630" y="80" width="150" height="120" rx="8" fill="#e3f4e6" stroke="#2e8b57" stroke-width="2" />
<text x="705" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Target (To-Be)</text>
<text x="705" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Tier-2 mapped: 90%</text>
<text x="705" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Tier-3 mapped: 50%</text>
<text x="705" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Live risk monitoring</text>
<text x="705" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Traceability compliant</text>
<line x1="182" y1="140" x2="228" y2="140" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="382" y1="140" x2="428" y2="140" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="582" y1="140" x2="628" y2="140" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />

<text x="205" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#1a1a1a`">Wave 1: G1</text>

<text x="405" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#1a1a1a`">Wave 2: G2, G3</text>

<text x="605" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#1a1a1a`">Wave 3: G4, G5</text>

<text x="400" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#1a1a1a`">Each plateau is a stable, deployable state; waves follow dependency order.</text>

</svg>

#### Time Horizons

| Horizon | Typical Span | Focus | Certainty |
| --- | --- | --- | --- |
| Now | 0 to 6 months | Foundations, quick wins, contracts at renewal, pilots | High |
| Next | 6 to 18 months | Core capability build, tier expansion | Medium |
| Later | 18 to 36 months | Optimization, advanced analytics, network-wide scale | Low |

[Inference: these spans are common planning conventions and vary by industry and investment cycle.] Detail should decrease with distance. Commit firmly to "Now," plan "Next," and keep "Later" directional.

#### Sequencing Principles for Tiered Structures

1. **Foundation before function.** Identity, master data, and governance precede analytics, monitoring, and automation.
2. **Cascade by tier, in risk order.** Engage Tier-1 first because Tier-1 is the channel for requirements that flow to Tier-2 and below. Within each tier, start with critical, sole-source, or high-exposure nodes.
3. **Contract alignment with renewal cycles.** Clauses (flow-down, disclosure, audit rights) can be inserted most cheaply at renewal or at new awards. Plan around the contract calendar.
4. **Pilot, then scale.** Prove each capability on a product family or region before network-wide rollout.
5. **Deliver value early.** Each transition architecture should produce visible benefit so supplier and internal sponsorship is sustained.
6. **Minimize supplier burden.** Offer tiered onboarding paths (full integration for strategic suppliers, lightweight portal or spreadsheet channels for smaller ones) so that capability gaps at lower tiers do not stall the roadmap.
7. **Plan decommissioning.** Include retirement of legacy interfaces and spreadsheets as explicit roadmap items.

#### Roadmap Formats

| Format | Best For | Limitation |
| --- | --- | --- |
| Gantt / timeline | Dependency and date communication | Implies false precision for distant work |
| Now-Next-Later | Executive communication, uncertainty | Lacks dates and dependency detail |
| Capability roadmap (heatmap over time) | Showing maturity progression per capability | Does not show initiative detail |
| Swimlane by tier or domain | Showing parallel workstreams | Can become dense |
| Value roadmap | Linking milestones to benefits | Requires reliable benefit estimates |

**Example (Gantt for the worked example)**

```mermaid
gantt
    title Multi-Tier Visibility Roadmap
    dateFormat YYYY-MM
    axisFormat %b %Y
    section Foundation
    Supplier master data and tier taxonomy (G1) :crit, g1, 2027-01, 4M
    Transition 1 reached :milestone, m1, 2027-05, 0d
    section Visibility and Integration
    Tier-2/3 mapping and disclosure (G2) :crit, g2, after g1, 8M
    Tier-1 API and event integration (G3) :g3, after g1, 5M
    Transition 2 reached :milestone, m2, 2028-01, 0d
    section Risk and Compliance
    Supplier risk monitoring (G4) :g4, after g2, 4M
    Traceability and compliance (G5) :g5, after g2, 6M
    Target state reached :milestone, m3, 2028-07, 0d
```

(Mermaid milestone and dependency syntax can vary by renderer version.)

#### Business Case and Benefits Tracking

Evaluate initiatives with Net Present Value (NPV), where $CF_t$ is the net cash flow in period $t$ and $r$ is the discount rate:

$$NPV = \sum_{t=0}^{T} \frac{CF_t}{(1+r)^t}$$

**Example (illustrative):** An initiative costs $1.2M upfront and yields $0.5M per year in avoided disruption and expediting costs for four years, discounted at 10% with end-of-year benefits:

$$NPV = -1.2 + 0.5 \times \frac{1 - 1.1^{-4}}{0.1} \approx -1.2 + 0.5 \times 3.1699 \approx 0.385$$

so NPV is about $0.385M. Risk-avoidance benefits are probabilistic, so state the assumptions explicitly and use ranges rather than point estimates.

Link each initiative to:

- the **gap(s)** it closes
- the **KPI(s)** it moves (for example, Tier-2 spend coverage, mean time to detect disruption, OTIF)
- a **benefit owner** who accepts accountability for realization

#### Governance and Change Management

**Governance elements**

- A steering group with decision rights over scope, funding, and re-sequencing
- A design authority that keeps initiatives consistent with the target architecture
- A supplier council or advisory forum for Tier-1 and strategic supplier input
- A change-control process for roadmap modifications
- Stage-gate criteria: deliverables met, KPI movement verified, adoption evidence, risk review

**Change management in a multi-company context**

| Challenge | Mitigation |
| --- | --- |
| Suppliers see no benefit from participating | Shared benefits, preferred-supplier status, reduced audit burden, cost-sharing for onboarding |
| Data-sharing concerns (competitive sensitivity) | Confidentiality terms, role-based access, aggregated or tiered disclosure |
| Uneven digital capability | Multi-channel onboarding (portal, spreadsheet, API), supplier development support |
| Internal silos (procurement, logistics, IT, sustainability) | Cross-functional program office, single gap register, shared KPIs |
| Fatigue from repeated questionnaires | Consolidate data requests, reuse collected data, align to industry standards |

#### Roadmap Risks

| Risk | Example | Response |
| --- | --- | --- |
| Dependency slippage | Master data delay stalls three downstream initiatives | Buffers, early start on foundation, parallel work where safe |
| Supplier adoption shortfall | Tier-2 response rate below plan | Incentives, contractual levers, alternative channels, re-sourcing option |
| Data quality | Supplier matching errors undermine mapping | Data stewardship, validation loops, confidence scoring |
| Moving target | Regulation, tariffs, or strategy change | Regular re-baselining, modular design, option-preserving choices |
| Scope creep | Adding "all tiers, all parts" | Risk-tiered scope and explicit exclusions |
| Benefit leakage | Capability delivered but unused | Adoption KPIs, process integration, benefit-owner reviews |

#### Roadmap Template

| Item | Content |
| --- | --- |
| Initiative ID / name | G2-INIT-01 Tier-2 mapping for critical parts |
| Gap(s) addressed | G2 |
| Transition architecture | Transition 2 |
| Scope | Critical-part BOM, top 150 Tier-1 suppliers' sub-tiers |
| Owner / sponsor | Head of Supplier Risk / Chief Procurement Officer |
| Dependencies | G1 completed, disclosure clause in contracts |
| Start / finish | 2027-05 to 2028-01 |
| Budget | Per approved business case |
| Success KPIs | Tier-2 spend coverage from 60% to 75% at Transition 2 |
| Risks | Supplier non-response, data matching quality |
| Gate criteria | Coverage verified by sample audit, process owner sign-off |

#### Re-Baselining Cadence

Gap analysis is not one-off. Recommended triggers for refreshing the baseline and re-scoring gaps:

- scheduled review (for example, quarterly for roadmap, annually for target architecture)
- major disruption or near-miss
- merger, acquisition, or divestiture
- regulatory change
- strategic shift (new markets, product lines, sourcing strategy)
- completion of a transition architecture

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Defining the target as a tool | Solution-led, ignores real gaps | Express targets as capabilities and KPIs |
| Ignoring Tier-2 and below | Hidden risk remains | Include sub-tier scope for critical flows |
| Uniform targets across tiers | Unrealistic or wasteful | Risk-tiered, tier-specific targets |
| Prioritizing without dependencies | Stalled or rework-prone roadmap | Dependency graph and wave planning |
| One-time analysis | Stale roadmap | Cadenced re-baselining |
| No decommissioning plan | Parallel running costs persist | Explicit retirement items |
| Optimistic supplier adoption | Delayed benefits | Pilots, adoption KPIs, fallback channels |
| Gaps without owners | No accountability | Named owner per gap and initiative |

### Best Practices

- Keep a single **gap register** with ID, category, domain, tier, baseline value, target value, owner, root cause, closure option, and linked initiative.
- Use evidence-based baselines (data, documents, sampling) rather than self-assessments alone.
- Express every target as a measurable level.
- Distinguish priority (value) from sequence (dependency).
- Design every transition architecture as a stable, valuable plateau.
- Maintain traceability from gap to initiative to KPI to benefit.
- Communicate the roadmap in layers: one-page executive view, detailed view for program managers.
- Budget for supplier enablement as a first-class cost.

**Key Points**

- Gap analysis compares baseline to target across network, process, data, application, technology, organization, and risk domains, and extends past Tier-1 by design.
- Quantification (maturity delta, KPI delta, coverage metrics, RPN) turns opinions into comparable, rankable numbers.
- Roadmaps convert prioritized gaps into dependency-ordered waves that land on stable transition architectures.
- Tiered structures add constraints: indirect control, contract cycles, supplier capability variance, and data-sharing sensitivity.
- Governance, benefit tracking, and re-baselining keep the roadmap valid as conditions change.

**Conclusion**

Effective gap analysis and roadmapping in tiered supply chains turns a broad strategic ambition (resilience, visibility, compliance) into a bounded, evidence-based set of capability gaps and a sequenced plan. The approach holds when targets are measurable and tier-specific, dependencies drive sequencing, supplier engagement is funded and incentivized, and the roadmap is re-baselined as the network and its environment change.

**Related Topics**

- Target Operating Model design for multi-tier supply networks
- Capability maturity modeling for supply chain functions
- Supplier segmentation and tier-specific engagement strategy
- Multi-tier visibility and supplier mapping techniques
- Supplier master data governance
- Contractual flow-down and sub-tier disclosure clauses
- Supply chain risk quantification (FMEA, exposure and time-to-recover analysis)
- Transition architecture and plateau planning
- Benefits realization management and portfolio prioritization (WSJF, NPV)
- Digital supply network platforms and integration patterns
- Change management and supplier development programs