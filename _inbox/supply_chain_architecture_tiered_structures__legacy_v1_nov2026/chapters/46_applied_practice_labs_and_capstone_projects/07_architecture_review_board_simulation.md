## Architecture Review Board Simulation


### Simulation Overview

This capstone simulation places participants in the roles of an **Architecture Review Board (ARB)** that evaluates a proposed redesign of a tiered supply chain network and its supporting data architecture. Participants prepare a proposal, review it against principles and quantitative evidence, deliberate under time pressure and new information, and issue a documented decision with conditions.

An **Architecture Review Board** is a governance body that evaluates proposed architecture changes against agreed principles, standards, risk appetite, and strategy, and then issues a decision (binding or advisory) with recorded rationale. Its purpose is to improve decision quality and consistency, not to slow delivery.

A **tiered supply chain structure** classifies suppliers by contractual distance from the buying company. Tier 1 suppliers sell directly to the buyer, Tier 2 suppliers sell to Tier 1, and so on upstream. Visibility and leverage generally fall with depth, while concentration and disruption exposure often rise, which is why architecture decisions about sourcing topology deserve formal review.

**Key Points**

- The ARB reviews **architecture** (structure, dependencies, trade-offs, standards), not day-to-day operational execution.
- Good reviews are evidence-based: they test claims with data, scenarios, and quantitative checks rather than opinion.
- The simulation deliberately introduces ambiguity, conflicting stakeholder interests, and late information to mirror real review dynamics.
- Every number in this simulation is illustrative. Thresholds, weights, and benefit estimates require local calibration and are not benchmarks.

### Learning Objectives

By the end of the simulation, participants can:

- Prepare a review-ready architecture proposal with options, assumptions, and a traceable evidence package.
- Review a supply network architecture across structure, resilience, data, security, compliance, financial, and operability dimensions.
- Apply quantitative checks: supplier concentration, time-to-survive versus time-to-recover, expected loss, break-even probability, and weighted decision matrices with sensitivity analysis.
- Classify findings by severity and distinguish blockers from conditions and observations.
- Reach and document a decision using a structured decision record, including conditions and owners.
- Recognize and counter common governance failure modes such as anchoring, groupthink, and rubber-stamping.

### Scenario Brief

**Company:** Aurelia Medical Devices (fictional), which manufactures infusion pumps for hospitals in three regions.

**Network structure:**

| Tier | Role | Examples |
| --- | --- | --- |
| Tier 3 | Raw-material and component fabrication | Microcontroller (MCU) wafer fab, specialty polymer producer |
| Tier 2 | Sub-assembly and module supply | Printed circuit board assembly (PCBA), motor and sensor modules |
| Tier 1 | Contract assembly and test | Final assembly contractor |
| Distribution | Regional distribution centers and service depots | Three regional DCs |
| Customers | Hospital systems and distributors | Contract-based supply commitments |

**Trigger:** A recent shortage of a single MCU part from one fab caused a four-month backlog. The supply chain architecture team submits a *Resilient Network Program* proposal.

**Proposal options:**

| Option | Description | One-time cost | Annual run cost |
| --- | --- | --- | --- |
| A | Status quo plus larger buffer stock | EUR 0.4M | EUR 0.9M (carrying cost) |
| B | Qualify a second MCU fab and a second polymer source, add multi-source allocation logic and Tier 2 and Tier 3 status feeds | EUR 3.2M | EUR 0.55M |
| C | Option B plus regional nearshore final assembly | EUR 11.0M | EUR 1.4M |

**Ground rules:** The pump line represents about EUR 220M in annual revenue. Component changes in this regulated product require formal change control, verification, and validation, so alternate-source qualification takes months. Participants should consult their quality and regulatory functions in real settings, since this simulation does not substitute for regulatory guidance.

**Assignment:** Produce the five simulation artifacts below.

| ID | Artifact | Owner |
| --- | --- | --- |
| S1 | Proposal package (presenter team) | Lead architect and team |
| S2 | Written reviewer findings | Each reviewer |
| S3 | Decision scorecard and sensitivity analysis | Chair and secretary |
| S4 | Architecture Decision Record (ADR) | Secretary |
| S5 | Conditions register and retrospective | Chair and facilitator |

### Roles and Role Cards

Assign 8 to 12 participants. Role cards contain a public lens and a facilitator-only private concern to create realistic tension. Participants should play their lens, not the stereotype.

| Role | Public lens | Typical questions | Private concern (facilitator-only) |
| --- | --- | --- | --- |
| Chair | Decision quality, fairness, time | Is the evidence enough to decide? | Wants a clear decision today |
| Lead architect (presenter) | Defend the proposal | Why is Option B the right balance? | Fears scope being cut |
| Supply chain risk reviewer | Concentration, disruption scenarios | What fails first and how long does recovery take? | Doubts the disruption probability estimate |
| Procurement and category reviewer | Supplier terms, leverage, alternates | Can we secure capacity and price with the second source? | Existing supplier relationship at risk |
| Logistics reviewer | Lanes, lead times, customs | Does the topology add lane risk? | Concerned about new customs burden |
| Data and integration reviewer | Interfaces, master data, event model | Which systems must change and when? | ERP upgrade timing conflict |
| Security reviewer | Third-party cyber risk, data sharing | What data goes to new suppliers? | New supplier portal has unclear controls |
| Compliance and quality reviewer | Change control, supplier controls, regulatory | What does qualification require? | Believes timeline is optimistic |
| Sustainability reviewer | Due diligence, environmental and human rights risk | Is the new source assessed for adverse impacts? | Second fab has weak disclosure |
| Finance reviewer | Total cost, benefit credibility | Does the expected value justify spend? | Budget cap this year |
| Operations and plant liaison | Operability and change load | Can the plant absorb the transition? | Peak-season conflict |
| Secretary and scribe | Record decision and rationale | Is the rationale recorded accurately? | Neutral |
| Red team (optional) | Challenge assumptions | What if the key assumption is wrong? | Prepared pre-mortem scenarios |

### Session Lifecycle

```mermaid
flowchart TD
    A[Submission and intake] --> B{Completeness check}
    B -->|incomplete| A
    B -->|complete| C[Pre-read and reviewer assignment]
    C --> D[Written reviewer findings]
    D --> E[Live review session]
    E --> F{Decision}
    F -->|Approved| G[Record ADR and baseline]
    F -->|Approved with conditions| H[Conditions tracked to closure]
    F -->|Deferred| I[Return for rework]
    F -->|Rejected| J[Archive rationale]
    H --> G
    I --> A
    G --> K[Post-implementation review]
```

The live session is timed as follows.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 230" width="760" height="230" role="img">
<title>ARB Live Session Timeline (svg_diagram)</title>
<rect x="0" y="0" width="760" height="230" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">ARB Live Session Timeline, 180 Minutes (svg_diagram)</text>
<rect x="65" y="50" width="35" height="60" fill="#d6e4f0" stroke="#2f5d8a" />
<text x="82.5" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">1</text>
<rect x="100" y="50" width="70" height="60" fill="#dcebd6" stroke="#4a7a3a" />
<text x="135" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">2</text>
<rect x="170" y="50" width="52.5" height="60" fill="#f1ead0" stroke="#8a7a2f" />
<text x="196" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">3</text>
<rect x="222.5" y="50" width="157.5" height="60" fill="#f3dcc8" stroke="#a0602a" />
<text x="301" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">4</text>
<rect x="380" y="50" width="52.5" height="60" fill="#e6d6ee" stroke="#6a3a8a" />
<text x="406" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">5</text>
<rect x="432.5" y="50" width="87.5" height="60" fill="#d0ecec" stroke="#2a7a7a" />
<text x="476" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">6</text>
<rect x="520" y="50" width="52.5" height="60" fill="#f0d2d2" stroke="#a03a3a" />
<text x="546" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">7</text>
<rect x="572.5" y="50" width="122.5" height="60" fill="#e8e8e8" stroke="#555555" />
<text x="634" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">8</text>
<text x="65" y="132" font-family="Arial, sans-serif" font-size="11" fill="#111111">0 min</text>
<text x="695" y="132" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">180 min</text>
<text x="65" y="162" font-family="Arial, sans-serif" font-size="12" fill="#111111">1 Opening (10) · 2 Proposal presentation (20) · 3 Clarifying Q and A (15) · 4 Dimension deep-dive (45)</text>
<text x="65" y="184" font-family="Arial, sans-serif" font-size="12" fill="#111111">5 Injects (15) · 6 Deliberation (25) · 7 Decision and conditions (15) · 8 Debrief (35)</text>
<text x="380" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Block width is proportional to minutes allotted</text>
</svg>

**Pre-session timeline (recommended)**

| When | Activity |
| --- | --- |
| T minus 7 days | Presenter team submits the proposal package for intake and completeness check |
| T minus 5 days | Package distributed. Reviewers assigned to dimensions |
| T minus 2 days | Written reviewer findings submitted to the secretary |
| T minus 1 day | Chair consolidates findings into a pre-read digest |
| T | Live session |

### The Proposal Package (S1)

A review-ready proposal contains the following sections. The intake step rejects incomplete packages.

| Section | Contents |
| --- | --- |
| Context and problem | Trigger events, impact, baseline metrics |
| Decision requested | Exact decision, deadline, decision rights |
| Strategic and principle alignment | Which principles are satisfied or waived |
| Current and target architecture | Tier maps, data flows, interfaces, before and after views |
| Options considered | At least three, including do-nothing, with trade-offs |
| Quantitative analysis | Concentration, time-to-survive versus time-to-recover, expected loss, sensitivity |
| Risk register | Risks, mitigations, owners |
| Cost and benefit | One-time and run costs, benefit assumptions |
| Implementation roadmap | Phases, dependencies, change-control milestones |
| Operability | Roles, monitoring, support |
| Open questions and assumptions | Explicit, with owners and dates |

### Architecture Principles and Conformance Check

The ARB tests proposals against a stated set of principles. Example supply chain architecture principles for the simulation:

| # | Principle | Intent |
| --- | --- | --- |
| P1 | No unmitigated single source for critical components | Avoid single points of failure |
| P2 | Visibility in proportion to criticality | Tier 2 and Tier 3 data for critical parts |
| P3 | Standards-based data exchange | Reuse canonical events, identifiers, and open interfaces |
| P4 | Least-privilege data sharing with partners | Limit exposure of commercial and personal data |
| P5 | Verified supplier controls | Due diligence and quality controls before onboarding |
| P6 | Operability by design | Every capability has an owner, monitoring, and run procedures |
| P7 | Reversibility and optionality | Prefer reversible, staged commitments where uncertainty is high |

**Conformance classification:** Compliant, Compliant with waiver (documented, time-boxed), or Non-compliant. A waiver needs a named approver, an expiry date, and a remediation plan.

### Review Dimensions and Checklists

Each reviewer owns one or more dimensions and records findings against these checks.

#### 1. Network Topology and Tier Structure

- Are single points of failure identified at every tier, including sub-tier dependencies shared by multiple Tier 1 or Tier 2 suppliers?
- Is geographic concentration quantified (for example, several suppliers drawing on one fab or one port)?
- Is the second source truly independent (different legal owner, site, and upstream materials), or only nominally separate?
- How does the design change lane count, handoffs, and customs touchpoints?

#### 2. Resilience and Continuity

- Are time-to-survive and time-to-recover compared for each critical component?
- Which disruption scenarios were modeled, and what were the stated probabilities and impacts?
- Are interim measures defined during the qualification period?
- Is there a tested playbook for allocation under shortage?

#### 3. Data and Integration

- Which systems change, and what is the integration sequence and dependency on other programs?
- Are entities (item, supplier, location) mastered with stable identifiers?
- Are latency needs matched to decisions (hourly, daily)?
- What is the event model, and who owns data quality?

#### 4. Security and Third-Party Risk

- What data is shared with new suppliers and portals, and under what access model?
- Are new suppliers assessed for cybersecurity controls?
- What are audit, logging, and incident-notification expectations?

#### 5. Compliance, Quality, and Sustainability

- What change-control, verification, and validation steps apply to the alternate source?
- Are export controls, customs, and trade requirements assessed for the new lanes?
- Has the second source been assessed for human rights and environmental adverse impacts under a recognized due diligence method?

#### 6. Financial

- Is total cost of ownership complete (one-time, run, transition, carrying cost)?
- Are benefits attributable and measurable, and are assumptions stated?
- Is the payback sensitive to the key probability or cost assumption?

#### 7. Operability and Change

- Who runs the new capability, and with what skills and capacity?
- Does the plant, procurement, or logistics team face conflicting peak-load periods?
- What is the rollback or reversal approach?

### Quantitative Review Toolkit

#### Supplier Concentration (HHI)

The **Herfindahl–Hirschman Index (HHI)** measures concentration as the sum of squared percentage shares. For supplier shares $s_i$ of spend or volume for a component:

$$HHI = \sum_{i} s_i^2$$

With shares in percent, the index ranges from near 0 (many small suppliers) to 10,000 (single source). The simulation uses internal bands (these are workshop-defined, not antitrust thresholds): below 2,500 moderate, 2,500 to 5,000 high, above 5,000 critical.

#### Time-to-Survive Versus Time-to-Recover

**Time-to-survive (TTS)** is how long the business can keep operating if a source fails, given inventory and in-transit stock. **Time-to-recover (TTR)** is how long it takes to restore supply from an alternate. The exposure gap is the shortfall period during which the business has no supply:

$$TTS = \frac{I}{\bar{d}} \qquad Gap = \max(0,\ TTR - TTS)$$

where $I$ is usable inventory and $\bar{d}$ is average daily consumption.

**Example: Concentration and exposure gap**

```python
def hhi(shares):
    return sum(s ** 2 for s in shares)

concentration = {
    "MCU":     ([85, 15],     [55, 30, 15]),
    "Polymer": ([60, 40],     [50, 30, 20]),
}
for name, (now, new) in concentration.items():
    print(f"{name:<8} HHI current={hhi(now):>5}  proposed={hhi(new):>5}")

print()
components = [
    ("MCU",     18000,  600, 150, 21),
    ("PCBA",    24000,  400,  90, 45),
    ("Polymer", 90000, 1500,  45, 30),
]
print(f"{'Component':<10}{'TTS_d':>7}{'TTR_now':>9}{'Gap_now':>9}{'TTR_new':>9}{'Gap_new':>9}")
for name, inv, dem, ttr_now, ttr_new in components:
    tts = inv / dem
    print(f"{name:<10}{tts:>7.0f}{ttr_now:>9}{max(0, ttr_now - tts):>9.0f}{ttr_new:>9}{max(0, ttr_new - tts):>9.0f}")
```

**Output**



```
MCU      HHI current= 7450  proposed= 4150
Polymer  HHI current= 5200  proposed= 3800

Component   TTS_d  TTR_now  Gap_now  TTR_new  Gap_new
MCU            30      150      120       21        0
PCBA           60       90       30       45        0
Polymer        60       45        0       30        0
```

Interpretation for reviewers:

- MCU concentration falls from 7,450 (critical band) to 4,150 (high band). The proposal improves the position but does not reach the moderate band, so the ARB should ask whether the 55% lead share is acceptable and what is planned to reduce it.
- The MCU exposure gap today is 120 days. The proposal's assumed 21-day TTR depends on the second fab being **fully qualified**. During the qualification period (months), the current gap persists, so interim buffer stock or other mitigation is a candidate condition.
- PCBA has a 30-day gap today. The proposal list does not state which action closes this gap, which would be a legitimate Major finding.

#### Expected Loss and Break-Even Probability

The expected annual loss from a disruption type with annual probability $p$ and conditional loss $L$ is:

$$EAL = p \times L$$

For the MCU fab disruption, assume $p = 0.08$ per year and conditional loss $L = $ EUR 12M, giving $EAL = 0.08 \times 12 = $ EUR 0.96M per year. With Option B, assume the conditional loss falls to EUR 2M after second-source qualification, so the reduction is $0.08 \times (12 - 2) = $ EUR 0.80M per year.

Over a five-year horizon, with one-time cost $I = $ EUR 3.2M and annual run cost $C = $ EUR 0.55M:

- Benefit: $0.80 \times 5 = $ EUR 4.0M.
- Cost: $3.2 + 0.55 \times 5 = $ EUR 5.95M.
- Net: $4.0 - 5.95 = -$EUR 1.95M on expected value alone.

The **break-even probability** is the annual disruption probability at which expected benefit equals cost, with conditional loss reduction $\Delta L = 10$ (EUR M):

$$p^{*} = \frac{I + 5C}{5 \times \Delta L} = \frac{3.2 + 2.75}{5 \times 10} = 0.119$$

So the proposal breaks even on expected value only if the annual disruption probability is about 11.9% or higher. This is a key review finding: the business case relies on tail-risk avoidance, service-commitment protection, and obligations that are not captured in a simple expected-value calculation. The ARB should require the presenter to test the probability estimate, evidence the conditional loss values, and state non-monetary benefits explicitly. [Inference] Risk-averse organizations often accept negative expected value for catastrophic-loss reduction, but that preference should be an explicit, documented decision.

#### Weighted Decision Matrix with Sensitivity

Weights and scores are recorded for transparency, then perturbed to test robustness. Criteria and base weights: Resilience 30, Cost 25, Time to implement 15, Compliance and security 15, Operability 15. Scores run 1 (poor) to 5 (strong).

**Example: Ranking under base and resilience-heavy weights**

```python
criteria = ["Resilience", "Cost", "Time", "Compliance", "Operability"]
scores = {
    "A": [2, 4, 5, 3, 4],
    "B": [4, 3, 3, 4, 3],
    "C": [5, 2, 2, 4, 2],
}
weight_sets = {
    "base":        [30, 25, 15, 15, 15],
    "resilience+": [40, 15, 15, 15, 15],
}

for label, w in weight_sets.items():
    assert sum(w) == 100
    totals = {k: sum(s * wi for s, wi in zip(v, w)) / 100 for k, v in scores.items()}
    ranking = sorted(totals.items(), key=lambda kv: kv[1], reverse=True)
    print(label, " > ".join(f"{k} ({v:.2f})" for k, v in ranking))
```

**Output**



```
base B (3.45) > A (3.40) > C (3.20)
resilience+ B (3.55) > C (3.50) > A (3.20)
```

Reading the result: Option B ranks first under both weight sets, but its base-case lead over Option A is only 0.05. The ARB should treat the base ranking as a near tie and rely on the qualitative and probabilistic arguments, rather than declaring a numeric winner. Option C overtakes Option A when resilience is weighted more heavily, which shows that the ranking is sensitive to the weights the board chooses and should be debated and recorded openly.

### Findings Taxonomy

Reviewers classify each written finding by severity.

| Severity | Definition | Effect on decision |
| --- | --- | --- |
| Blocker | Violates a principle or creates unacceptable risk without a mitigation path | Cannot approve until resolved |
| Major | Material gap that needs a plan before or during implementation | Becomes a condition or triggers deferral |
| Minor | Improvement that does not change the decision | Tracked as a recommendation |
| Observation | Context or praise, no action needed | Recorded only |

**Finding format**

```text
ID: F-07
Dimension: Resilience and Continuity
Severity: Major
Statement: The proposal assumes a 21-day time-to-recover for MCU but does not
           define interim mitigation during the 9-12 month qualification period.
Evidence: Section 5.2 of the proposal and the exposure table (gap 120 days).
Requested action: Define interim buffer or alternate measure and owner.
```

### Injects (Late Information)

The facilitator introduces injects during the live session to test adaptability.

| # | Inject | Timing | What it tests | Expected ARB response |
| --- | --- | --- | --- | --- |
| 1 | The prospective second fab's parent reports a covenant breach | Block 5 | Due diligence on alternates | Request financial risk assessment, consider a conditional approval gated on review |
| 2 | Quality reports that requalification may take 14 months, not 9 | Block 5 | Schedule realism | Reassess interim exposure, add interim mitigation as a condition |
| 3 | ERP vendor cannot support the multi-source allocation rule before an upgrade in Q3 | Block 5 | Integration dependency | Sequence interface work, identify a manual workaround |
| 4 | A key customer adds a delivery penalty clause to a contract renewal | Block 5 | Value of resilience | Update the benefit case, quantify penalty exposure |
| 5 | An export license delay affects a candidate lane | Block 5 | Scenario risk | Evaluate alternative routing, update risk register |

Use two to three injects per session depending on group size. The chair should explicitly state how each inject changes or does not change the evidence base.

### Facilitation Guide

#### Facilitator Responsibilities

1. Brief participants on roles and the decision rights of the ARB: what decisions it can make, and what it can only recommend.
2. Run the clock. Keep Q and A short and push detailed debate to the deep-dive block.
3. Deliver injects, then ask the chair to restate the decision criteria.
4. Watch for dysfunction (see below) and intervene with questions rather than answers.
5. Lead the debrief using the questions listed at the end.

#### Decision Rules

Agree on the voting rule before the session:

| Rule | Description | Trade-off |
| --- | --- | --- |
| Consensus | Everyone agrees or consents | Slow, can dilute outcomes |
| Consent | No reasoned, unresolved objection | Faster, requires clear objection criteria |
| Chair decides after advice | Chair weighs input and decides | Fast, depends on chair credibility |
| Majority vote | Simple or qualified majority | Clear, can ignore minority risks |

The simulation default is **consent**: a proposal is accepted if no member raises a reasoned objection tied to a principle, a risk, or evidence that remains unaddressed.

#### Decision Outcomes

| Outcome | When to use | Required output |
| --- | --- | --- |
| Approved | No blockers, major findings addressed | ADR and baseline |
| Approved with conditions | Majors can be closed by named owners and dates | ADR, conditions register |
| Deferred | Evidence is insufficient to decide | List of missing items and a resubmission date |
| Rejected | Blocker without a mitigation path | Rationale and what would change the decision |

### Architecture Decision Record (S4)

An **Architecture Decision Record (ADR)** is a short document that captures a significant decision, its context, the options considered, the rationale, and the consequences. It serves as the audit trail.

```text
ADR-0042: Resilient Network Program - Second-Source Strategy
Status: Approved with conditions
Date: 2026-11-17
Decision makers: ARB (chair, 9 members)
Context: Single MCU fab at 85% share caused a four-month backlog. TTS 30 days
         against current TTR 150 days (gap 120 days).
Options considered: A (buffer), B (dual source plus visibility), C (B plus
         nearshore assembly).
Decision: Proceed with Option B, in phases, subject to conditions below.
Rationale: Option B ranked first under base and resilience-weighted scoring.
         Expected value alone is negative (break-even probability 11.9% versus
         assumed 8%); approval rests on tail-risk reduction and customer
         commitments, accepted explicitly by the sponsor.
Conditions:
  C1. Interim MCU buffer plan approved by Supply Chain Risk within 30 days.
  C2. Financial and due diligence assessment of the second fab before contract.
  C3. Integration plan aligned to ERP upgrade, with manual workaround defined.
  C4. Re-present PCBA gap closure plan at the next ARB cycle.
Consequences: Higher carrying and run cost, added supplier governance load,
         improved concentration (MCU HHI 7,450 to 4,150).
Waivers: Principle P1 temporarily waived for MCU until qualification completes
         (expiry 2027-09-30), owner: VP Supply Chain.
Review date: Post-implementation review 6 months after qualification.
Dissent recorded: Finance reviewer noted reliance on tail-risk argument.
```

### Conditions Register and Follow-Up (S5)

| ID | Condition | Owner | Due | Verification | Status |
| --- | --- | --- | --- | --- | --- |
| C1 | Interim MCU buffer plan | Supply chain risk lead | 30 days | Approved plan with funded quantity | Open |
| C2 | Financial and due diligence review of second fab | Procurement and sustainability | Before contract | Signed assessment | Open |
| C3 | ERP-aligned integration plan with workaround | Integration lead | 60 days | Plan accepted by data reviewer | Open |
| C4 | PCBA gap closure plan | Lead architect | Next ARB cycle | Presented and reviewed | Open |

An ARB without condition tracking becomes advisory in practice. The secretary reports condition status at each subsequent ARB meeting, and uncleared conditions past their due date escalate to the sponsor.

### Common Failure Modes

| Failure mode | Symptom | Countermeasure |
| --- | --- | --- |
| Rubber-stamping | Approval with no substantive findings | Require written findings from each reviewer before the session |
| Anchoring | Debate centers on the presenter's preferred option | Review criteria and evidence before discussing a preferred choice |
| Groupthink | Fast agreement, no dissent | Assign a red team role, run a pre-mortem |
| Authority bias | The most senior voice decides | Collect written positions first, have senior members speak last |
| Scope creep | ARB redesigns the solution | Chair redirects to findings and conditions, designers do redesign |
| Late information ignored | Injects change nothing | Chair restates how evidence moved the criteria |
| Analysis paralysis | Endless deferral | Define the minimum evidence to decide and timebox |
| Unowned conditions | Conditions never close | Name owner, date, and verification for every condition |
| False precision | Decisions justified by decimals | Present ranges and sensitivity, record assumptions |
| Gold plating | Proposal includes capabilities not tied to a decision | Link each capability to a principle or decision |

**Pre-mortem technique:** Before deciding, the red team states "It is 18 months from now and this program failed. Why?" and the group records the five most plausible causes. These become risks or conditions.

### Assessment Rubric

| Criterion | Weight | Excellent performance |
| --- | --- | --- |
| Proposal quality (presenters) | 20 | Complete package, options with trade-offs, evidence for claims, explicit assumptions |
| Review depth (reviewers) | 25 | Dimension-specific findings, correct severity, evidence-based, quantitative checks applied |
| Quantitative reasoning | 15 | Correct HHI, exposure gap, expected loss, break-even, and sensitivity interpretation |
| Deliberation and decision | 15 | Clear criteria, handles injects, chosen decision rule applied, dissent recorded |
| Decision record and conditions | 15 | ADR is complete and traceable, conditions have owners, dates, and verification |
| Facilitation and conduct | 10 | Time management, respectful challenge, avoidance of known failure modes |

### Debrief Questions

1. Which finding changed the decision the most, and what evidence supported it?
2. How did the numerical ranking compare with the qualitative judgment, and where did they diverge?
3. What would have made the break-even probability easier to evaluate?
4. Which inject was the hardest to absorb, and why?
5. Did any role dominate or stay silent, and how did the chair respond?
6. What condition is most likely to remain open, and what would close it?
7. What changes to the proposal template or principles would improve the next review?

**Conclusion**

An Architecture Review Board adds value when it converts ambiguous proposals into recorded decisions with clear evidence, explicit trade-offs, and tracked conditions. In this simulation, the decisive skills were reading quantitative indicators correctly (concentration improved but stayed high, the exposure gap persisted during qualification, and expected value alone did not justify the spend), treating near-tied rankings as such, and capturing the actual rationale in a decision record. Governance behavior, quantitative thresholds, and regulatory requirements vary by organization and industry, so adapt the principles, bands, and decision rules to local context.

**Related Topics**

- Architecture decision records and decision logging practices
- Supply chain architecture principles and conformance management
- Single points of failure and supplier concentration analysis
- Time-to-survive and time-to-recover resilience modeling
- Multi-criteria decision analysis and sensitivity testing
- Pre-mortem and red team techniques for governance reviews
- Supplier due diligence and second-source qualification
- Waiver, exception, and condition management in governance
- Business case development for resilience investments
- Post-implementation review and benefit realization