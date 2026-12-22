## Architecture Trade Off Evaluation and Review Boards


### Introduction and Scope

Supply chain architecture is the structured description of how a supply network is organized across **layers** (strategic network, process, information and data, application and technology, and physical infrastructure) and **views** (for example sourcing, logistics, risk, and data-flow views). It is also described across **tiers**: Tier-1 suppliers deliver directly to the focal company (the OEM or brand owner), Tier-2 suppliers deliver to Tier-1, and Tier-n suppliers sit further upstream.

Every architectural choice in this space improves some qualities at the expense of others. Two complementary disciplines manage this:

- **Architecture trade-off evaluation** is a structured, evidence-based method for exposing how a design decision affects competing quality attributes, such as resilience, cost, visibility, agility, and compliance.
- **Architecture review boards (ARBs)** are governance bodies that make, ratify, and monitor architectural decisions, so trade-offs are resolved consistently, transparently, and with accountability.

The best-known formal method, the **Architecture Tradeoff Analysis Method (ATAM)**, was developed at the Software Engineering Institute (Carnegie Mellon University) for software-intensive systems. [Inference] Applying ATAM to supply chain architecture is an adaptation: the structure of the method carries over, but scenarios, metrics, and stakeholders must be redefined for physical and multi-enterprise networks.

**Key Points**

- Trade-offs are intrinsic: no supply chain architecture maximizes every quality attribute simultaneously.
- Evaluation turns subjective debate into explicit scenarios, measurable responses, and documented risks.
- Review boards institutionalize evaluation by defining who decides, on what evidence, and under what conditions exceptions are allowed.
- Outcomes depend on organizational context, industry, and data quality, so all numeric thresholds in this material are illustrative.

---

### Why Trade-offs Are Unavoidable in Supply Chain Architecture

| Tension | Attribute A | Attribute B | Typical Tactics for Balancing |
| --- | --- | --- | --- |
| Efficiency vs. resilience | Low inventory, low cost | Surge capacity, redundancy | Dual sourcing for critical parts, targeted safety stock, postponement, flexible capacity contracts |
| Visibility vs. confidentiality | Multi-tier transparency | Protection of supplier IP, pricing, and customer lists | Tiered data-sharing agreements, selective disclosure, aggregated risk attestations, role-based access |
| Centralization vs. autonomy | Control-tower coordination | Local responsiveness | Federated planning with defined decision rights per tier |
| Standardization vs. onboarding speed | Common APIs and data models | Diversity of supplier capabilities | Tiered integration (API for strategic suppliers, portal for small suppliers), adapter layer |
| Agility vs. assurance | Fast supplier onboarding | Thorough compliance and quality vetting | Risk-based onboarding paths |
| Cost vs. sustainability | Lowest landed cost | Emissions, social, and traceability requirements | Total-cost models that price carbon and compliance risk |
| Proximity vs. unit cost | Nearshoring, short lead times | Offshore labor cost advantage | Regional hubs, hybrid footprints |
| Integration depth vs. substitutability | Tight coupling for speed | Ability to replace a supplier | Interface standards, modular contracts, avoiding proprietary lock-in |

---

### Foundations of Trade-off Evaluation

#### Quality Attributes

A **quality attribute** is a measurable property of the architecture that stakeholders care about, beyond functional capability. Common supply chain quality attributes include:

- **Resilience:** the ability to absorb, adapt to, and recover from disruption.
- **Visibility and traceability:** the degree to which the state and provenance of goods are observable across tiers.
- **Agility:** the speed of reconfiguration in response to demand or supply change.
- **Cost efficiency:** total landed and operating cost.
- **Interoperability:** the ease with which partner systems exchange data.
- **Security:** protection against cyber and physical threats.
- **Compliance and sustainability:** conformance to regulation, ethical sourcing, and environmental targets.
- **Scalability:** capacity to grow volume or partner count without redesign.

#### Quality Attribute Scenarios

A **quality attribute scenario** makes a vague requirement testable. It has six parts:

| Part | Meaning | Supply Chain Example |
| --- | --- | --- |
| Source | Origin of the stimulus | A natural event affecting a Tier-2 foundry |
| Stimulus | The event | The foundry halts production |
| Artifact | The part of the architecture affected | The semiconductor sourcing path |
| Environment | Operating conditions | Peak season, normal ordering |
| Response | What the architecture does | Orders reroute to a qualified alternate source |
| Response measure | Quantified target | At least 95% of the production schedule is maintained for 8 weeks |

#### Key Evaluation Terms

| Term | Definition | Example |
| --- | --- | --- |
| **Architectural approach (tactic)** | A design decision or pattern used to achieve a quality attribute | Regional dual sourcing |
| **Sensitivity point** | A parameter or decision to which one quality attribute is highly responsive | Safety-stock level at a Tier-2 buffer drives recovery performance |
| **Trade-off point** | A decision that is a sensitivity point for two or more attributes, in opposite directions | Larger buffers improve resilience but raise working capital and obsolescence exposure |
| **Risk** | An architectural decision that may cause unacceptable consequences against a scenario | Tier-3 raw material is concentrated in one region, with no visibility |
| **Non-risk** | A decision judged sound against the relevant scenarios | Qualified second source for packaging materials |
| **Risk theme** | A recurring pattern across several risks | Poor sub-tier visibility |

#### Utility Tree

A **utility tree** decomposes overall "utility" into quality attributes, then refinements, then concrete scenarios. Each leaf is rated for **business importance** and **technical difficulty** (High, Medium, Low). Scenarios rated High/High receive the most analysis attention.

```mermaid
flowchart TD
    U["Utility: Network Fitness"]
    U --> R["Resilience"]
    U --> V["Visibility"]
    U --> C["Cost Efficiency"]
    U --> K["Compliance"]
    R --> R1["Tier-2 foundry outage: 95% schedule kept for 8 weeks (H,H)"]
    R --> R2["Port closure: reroute within 72 hours (H,M)"]
    V --> V1["Trace a defect lot to Tier-3 source within 4 hours (M,H)"]
    C --> C1["Landed cost within 3% of baseline after redesign (H,M)"]
    K --> K1["Evidence of forced-labor screening for all Tier-2 suppliers (H,H)"]
```

---

### Evaluation Methods

#### ATAM Adapted to Supply Chain Architecture

ATAM defines four phases and nine steps.

| Phase | Participants | Focus |
| --- | --- | --- |
| Phase 0: Partnership and preparation | Evaluation leader, project sponsor | Scope, logistics, team formation, document gathering |
| Phase 1: Evaluation | Evaluation team, project decision makers | Steps 1–6 |
| Phase 2: Evaluation continued | Evaluation team, broader stakeholders | Steps 7–9, with a brief revisit of steps 1–6 |
| Phase 3: Follow-up | Evaluation team, sponsor | Final report, process improvement |

| Step | Name | Supply Chain Interpretation | Output |
| --- | --- | --- | --- |
| 1 | Present the method | Explain evaluation steps and expected outputs | Shared expectations |
| 2 | Present business drivers | Service levels, cost targets, regulatory pressure, risk appetite | Prioritized business goals |
| 3 | Present the architecture | Network layers, tier structure, integration landscape, governance | Agreed architecture description |
| 4 | Identify architectural approaches | Dual sourcing, control tower, regional hubs, EDI/API layer | Approach catalog |
| 5 | Generate the utility tree | Elicit and prioritize quality attribute scenarios | Utility tree with ratings |
| 6 | Analyze approaches | Probe high-priority scenarios against approaches | Risks, non-risks, sensitivity and trade-off points |
| 7 | Brainstorm and prioritize scenarios | Stakeholders (suppliers, logistics, finance, compliance) propose and vote on scenarios | Prioritized scenario set |
| 8 | Analyze approaches (again) | Test the architecture against the newly prioritized scenarios | Additional findings |
| 9 | Present results | Synthesize findings for decision makers | Evaluation report |

```mermaid
flowchart LR
    P0["Phase 0: Preparation"] --> P1["Phase 1: Steps 1-6 with decision makers"]
    P1 --> P2["Phase 2: Steps 7-9 with wider stakeholders"]
    P2 --> P3["Phase 3: Report and follow-up"]
    P3 --> ARB["Architecture Review Board decision"]
```

**Output of an ATAM-style evaluation:** a concise architecture presentation, articulated business drivers, quality requirements expressed as scenarios, a mapping of decisions to those requirements, sensitivity and trade-off points, risks and non-risks, and risk themes.

#### Lightweight Variants

For smaller decisions (a single new regional hub, a new Tier-1 integration), a **lightweight ATAM** compresses the process to a few hours: a short business-driver briefing, 5–8 prioritized scenarios, a focused analysis session, and a one-page findings summary.

#### Complementary Methods

| Method | Purpose | Use When |
| --- | --- | --- |
| **SAAM** (Scenario-Based Architecture Analysis Method) | Evaluates a single quality attribute, often modifiability, using scenarios | Comparing candidate designs on one dominant concern |
| **ARID** (Active Reviews for Intermediate Designs) | Hands-on review of a partial design by its intended users | Early-stage designs, such as a draft supplier-integration interface |
| **CBAM** (Cost Benefit Analysis Method) | Adds cost and benefit to ATAM findings to rank improvement strategies | Choosing among mitigation investments |
| **FMEA** (Failure Mode and Effects Analysis) | Enumerates failure modes with severity, occurrence, and detection ratings | Node-level and process-level risk analysis |
| **Simulation or digital twin** | Models network behavior under disruption | Quantifying resilience for large or complex networks |

CBAM here means the Cost Benefit Analysis Method. It is unrelated to the Carbon Border Adjustment Mechanism, which shares the acronym.

#### Quantitative Techniques

**Weighted utility score.** Each alternative $A$ is scored against $n$ quality attributes. The weights $w_i$ express stakeholder priority and sum to one:

$$U(A) = \sum_{i=1}^{n} w_i \, s_i(A), \qquad \sum_{i=1}^{n} w_i = 1$$

**Pareto dominance.** Alternative $A$ dominates $B$ if $s_i(A) \ge s_i(B)$ for all attributes and strictly greater for at least one. Dominated alternatives can be discarded without debating weights.

**Risk exposure.** For each risk, with probability $P$ and impact $I$:

$$RE = P \times I$$

**Expected annual loss** across $m$ disruption scenarios with probability $p_k$ and loss $L_k$:

$$EAL = \sum_{k=1}^{m} p_k \, L_k$$

**Time-to-Recover and Time-to-Survive.** For node $i$ in the network, $TTR_i$ is the time to restore its function after disruption. $TTS_i$ is the time the network can keep matching supply to demand without it. A simplified impact estimate, where $L$ is loss per unit time, is:

$$\text{Impact}_i = \max(0,\; TTR_i - TTS_i) \cdot L$$

**Supplier concentration (Herfindahl–Hirschman Index).** For supplier market shares $s_i$ expressed as fractions of spend or volume:

$$HHI = \sum_{i=1}^{n} s_i^2$$

For shares of 0.60, 0.30, and 0.10, $HHI = 0.36 + 0.09 + 0.01 = 0.46$. An $HHI$ of 1 means a single source.

**CBAM-style return.** For strategy $j$, benefit $B_j$ is the scenario-weighted utility gain, and cost $C_j$ is implementation cost:

$$ROI_j = \frac{B_j}{C_j}$$



---

### Worked Example: Evaluating a Three-Tier Electronics Supply Network

#### Context

An electronics OEM sources a critical controller module. Tier-1 assembles the module, Tier-2 supplies semiconductors and printed circuit boards, and Tier-3 supplies raw materials such as specialty gases and metals. A recent disruption exposed single-source dependence at Tier-2.

**Business drivers:**

1. Protect revenue from the product line through supply disruptions.
2. Hold landed cost growth to a modest increment.
3. Improve sub-tier traceability for regulatory due diligence.
4. Retain the ability to onboard new regional suppliers quickly.

#### Candidate Architectures

| Option | Description |
| --- | --- |
| **A: Consolidated single-source** | One Tier-1, one Tier-2 per component, lowest cost |
| **B: Dual-source regional** | Two Tier-1 suppliers in different regions, qualified alternate Tier-2 sources |
| **C: Hybrid resilient** | Option B plus a strategic buffer for critical Tier-2 components and a multi-tier visibility platform |

#### Scenario Analysis

**Scenario R1 (Resilience, High/High):** A Tier-2 foundry halts production for 8 weeks while the network must sustain at least 95% of the production schedule.

| Option | Behavior Under R1 | Finding |
| --- | --- | --- |
| A | No alternate path; production stops after existing stock is exhausted | **Risk:** $TTR$ exceeds $TTS$ |
| B | Alternate Tier-2 qualified, but ramp-up takes about 6 weeks | **Sensitivity point:** alternate source ramp-up time |
| C | Buffer covers the ramp-up gap | **Trade-off point:** buffer size (resilience against working capital and obsolescence) |

**Scenario V1 (Visibility, Medium/High):** A defective lot must be traced to its Tier-3 origin within 4 hours.

- Options A and B rely on point-to-point document exchange, so this scenario is a **risk**.
- Option C's visibility platform supports it, provided suppliers accept the data-sharing terms. The **sensitivity point** is supplier participation rate.

#### Weighted Decision Matrix (Base Weights)

Scores run from 1 (poor) to 5 (excellent).

| Attribute | Weight | A | B | C |
| --- | --- | --- | --- | --- |
| Resilience | 0.30 | 1 | 4 | 5 |
| Cost efficiency | 0.25 | 5 | 3 | 2 |
| Visibility | 0.15 | 3 | 3 | 5 |
| Agility | 0.15 | 3 | 4 | 4 |
| Compliance | 0.15 | 3 | 4 | 4 |
| **Weighted score** | 1.00 | **2.90** | **3.60** | **3.95** |

Calculation for C: $0.30(5) + 0.25(2) + 0.15(5) + 0.15(4) + 0.15(4) = 1.50 + 0.50 + 0.75 + 0.60 + 0.60 = 3.95$.

#### Weight Sensitivity Analysis

If leadership shifts priorities to cost (resilience 0.10, cost 0.45, others unchanged at 0.15 each), the scores change:

| Option | Recomputed Score |
| --- | --- |
| A | $0.10(1) + 0.45(5) + 0.45 + 0.45 + 0.45 = 3.70$ |
| B | $0.10(4) + 0.45(3) + 0.45 + 0.60 + 0.60 = 3.40$ |
| C | $0.10(5) + 0.45(2) + 0.75 + 0.60 + 0.60 = 3.35$ |

The ranking reverses. This shows that the decision is highly sensitive to the resilience-versus-cost weighting, so the weights themselves are a governance decision that belongs with the review board and executive sponsors, not with the analysts alone.

#### CBAM-Style Ranking of Mitigation Strategies

Benefit is in scenario-weighted utility points and cost in USD millions (illustrative values):

| Strategy | Benefit $B$ | Cost $C$ | $ROI = B/C$ |
| --- | --- | --- | --- |
| S1: Qualify a second Tier-2 source | 60 | 2.0 | 30 |
| S2: Multi-tier visibility mapping | 45 | 0.9 | 50 |
| S3: Strategic buffer for critical components | 35 | 1.4 | 25 |

Highest ROI is not the sole criterion. S1 and S3 address the same scenario from different angles, and S3 carries obsolescence risk, so sequencing and dependencies still matter.

**Output**

```markdown
ATAM-Style Evaluation Summary: Controller Module Network

Recommendation: Option C (hybrid resilient), subject to conditions.

Trade-off points:
- TP1: Tier-2 buffer size (resilience vs. working capital and obsolescence)
- TP2: Depth of sub-tier data sharing (visibility vs. supplier confidentiality)

Sensitivity points:
- SP1: Alternate Tier-2 qualification and ramp-up time
- SP2: Supplier participation rate in the visibility platform

Risks:
- R1: Tier-3 raw material concentrated in one region with no visibility (Option A/B)
- R2: Buffer parts may become obsolete during a design revision

Non-risks:
- NR1: Packaging materials already dual-sourced

Risk theme: Limited sub-tier visibility.

Conditions for approval: Complete S2 within two quarters; review buffer sizing every 6 months.
```

---

### Architecture Review Boards

#### Purpose and Authority

An **architecture review board** is a standing governance body with delegated authority to:

1. Maintain architecture principles and standards (for example, "no critical component may have a single qualified source without an approved exception").
2. Review significant proposals against those principles and against evaluation evidence.
3. Resolve cross-domain trade-offs that no single function can decide alone.
4. Grant, track, and expire exceptions.
5. Verify that approved architectures are implemented as intended.

The Open Group's TOGAF framework describes a comparable body called the **Architecture Board**, together with architecture compliance reviews and architecture contracts. Many organizations use the equivalent terms "Design Authority" or "Architecture Governance Board".

#### Governance Models

| Model | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Centralized | One enterprise board reviews everything | Consistency, clear accountability | Bottleneck, slow, distant from local context |
| Federated | Domain boards (sourcing, logistics, data) under an enterprise board | Local expertise, parallel reviews | Risk of inconsistent standards |
| Tiered by risk | Review depth scales with decision impact | Efficient; focuses effort | Needs a reliable triage mechanism |
| Advisory | Board recommends; project owners decide | Fast, collaborative | Weak enforcement |
| Authoritative | Board decisions are binding | Strong control | Can become an ivory tower if unchecked |

Many organizations combine a federated structure with risk-tiered review depth. This mirrors the tiered structure of the supply network it governs.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img" aria-label="Tiered Architecture Governance Structure (svg_diagram)">
<title>Tiered Architecture Governance Structure (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Tiered Architecture Governance Structure (svg_diagram)</text>
<rect x="220" y="50" width="320" height="70" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="380" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Enterprise Supply Chain</text>
<text x="380" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Architecture Review Board</text>
<line x1="380" y1="120" x2="100" y2="170" stroke="#374151" stroke-width="1.5" />
<line x1="380" y1="120" x2="290" y2="170" stroke="#374151" stroke-width="1.5" />
<line x1="380" y1="120" x2="480" y2="170" stroke="#374151" stroke-width="1.5" />
<line x1="380" y1="120" x2="670" y2="170" stroke="#374151" stroke-width="1.5" />
<rect x="20" y="170" width="160" height="70" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="100" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Sourcing and Network</text>
<text x="100" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Design Authority</text>
<rect x="210" y="170" width="160" height="70" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="290" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Logistics and</text>
<text x="290" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Fulfillment Authority</text>
<rect x="400" y="170" width="160" height="70" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="480" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Data and Integration</text>
<text x="480" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Authority</text>
<rect x="590" y="170" width="160" height="70" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="670" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Security and</text>
<text x="670" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Compliance Authority</text>
<line x1="100" y1="240" x2="380" y2="300" stroke="#374151" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="290" y1="240" x2="380" y2="300" stroke="#374151" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="480" y1="240" x2="380" y2="300" stroke="#374151" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="670" y1="240" x2="380" y2="300" stroke="#374151" stroke-width="1.5" stroke-dasharray="5,4" />
<rect x="130" y="300" width="500" height="70" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="380" y="328" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Supplier Architecture Council</text>
<text x="380" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Tier-1 and Tier-2 representatives: advisory, standards adoption</text>
<text x="380" y="403" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Solid lines: decision authority. Dashed lines: advisory and feedback.</text>
</svg>

#### Membership and Roles

| Role | Contribution |
| --- | --- |
| Chair (chief supply chain architect) | Runs sessions, owns the decision record |
| Enterprise architect | Alignment with enterprise layers and standards |
| Sourcing and procurement lead | Supplier base, contracts, market constraints |
| Logistics and operations lead | Feasibility, lead time, capacity |
| Data and integration architect | Interfaces, data quality, master data |
| Security and privacy officer | Cyber risk, data protection |
| Compliance and sustainability lead | Regulatory and ESG obligations |
| Finance representative | Total cost, working capital, investment cases |
| Risk management lead | Disruption scenarios, risk register |
| Supplier representatives (advisory) | Practicality and adoption realism; typically non-voting |

#### Charter Contents

A board charter should define:

- **Mission and scope:** which decisions are in scope, such as network design, supplier-integration patterns, and data standards.
- **Decision rights:** voting rules, quorum, tie-breaking, and escalation, often expressed in a RACI matrix.
- **Review triggers:** the criteria that make a proposal require review.
- **Cadence and service levels:** for example, a standing meeting every two weeks and a commitment to decide within a set number of business days of a complete submission.
- **Conflict-of-interest rules:** especially where members come from functions with competing incentives.
- **Records and transparency:** where decisions, rationales, and exceptions are stored.

#### Risk-Based Review Levels

| Level | Trigger Examples | Process | Typical Turnaround |
| --- | --- | --- | --- |
| 0: Self-certification | Change conforms fully to existing standards | Checklist submitted, spot-audited | Immediate |
| 1: Delegated | Moderate impact, one domain | Domain authority decides | Days |
| 2: Full board | Cross-domain, new region, new Tier-1 integration pattern, major single-source exposure | Evaluation evidence plus board session | Weeks |
| 3: Executive | Strategic network redesign, large capital commitment | Board recommendation, executive approval | Per governance calendar |

#### Review Lifecycle

```mermaid
flowchart TD
    A["Submission with architecture description and ADR"] --> B["Triage: assign review level"]
    B --> C{"Level"}
    C -->|"0"| D["Self-certify and log"]
    C -->|"1"| E["Domain authority review"]
    C -->|"2 or 3"| F["Trade-off evaluation: scenarios, risks, sensitivity and trade-off points"]
    F --> G["Board session"]
    E --> H{"Decision"}
    G --> H
    H -->|"Approved"| I["Implement and monitor"]
    H -->|"Approved with conditions"| J["Track conditions with owners and dates"]
    H -->|"Deferred"| K["Request more evidence"]
    H -->|"Rejected"| L["Document rationale"]
    J --> I
    K --> A
    I --> M["Post-implementation conformance review"]
```

#### Decision Outcomes

- **Approved:** proceeds as proposed.
- **Approved with conditions:** proceeds subject to specific, dated, owned conditions.
- **Deferred:** insufficient evidence; the board states exactly what is missing.
- **Rejected:** with documented reasoning, so the rationale can be reused.
- **Exception (waiver) granted:** a time-boxed deviation from a standard, recorded in an exception register with an expiry date and a remediation plan.

#### Architecture Decision Record Template

```markdown
# ADR-0042: Qualify a Second Source for Tier-2 Controller Semiconductors

Status: Proposed | Accepted | Superseded
Date: YYYY-MM-DD
Owner: <name or role>

## Context
Business drivers, constraints, and the scenario(s) that motivate the decision.

## Options Considered
1. Option A: description, quality attribute impact
2. Option B: description, quality attribute impact
3. Option C: description, quality attribute impact

## Decision
The chosen option and the principal reasons.

## Trade-offs Accepted
Which quality attributes are deliberately weakened, and by how much.

## Risks and Sensitivity Points
Items to monitor, with thresholds that would trigger re-evaluation.

## Consequences
Operational, financial, contractual, and data implications.

## Review Date
When this decision must be revisited.
```

#### Review Checklist (Excerpt)

- Are all critical components traced to at least one qualified source, and to Tier-3 where regulation requires?
- Does the proposal state quality attribute scenarios with measurable responses?
- Have sensitivity points and trade-off points been identified and recorded?
- Is supplier concentration ($HHI$) within the policy threshold, or is there an approved exception?
- Are data-sharing terms consistent with confidentiality and privacy requirements?
- Are interface standards respected, or is a deviation justified?
- Is there a monitoring plan with named owners and trigger thresholds?

#### Extending Governance to External Partners

Because the architecture spans legal entities, governance must handle several constraints:

- **Confidentiality:** use non-disclosure agreements and share only the information a decision needs.
- **Competition law:** when suppliers who compete with each other participate in a shared council, legal counsel should review the agenda and information-exchange rules. Requirements vary by jurisdiction.
- **Incentive alignment:** suppliers adopt standards more readily when the benefits (faster payment, forecast access) are explicit.
- **Proportionality:** small suppliers need lightweight options, such as a portal instead of a full API integration.

#### Operating Metrics for the Board

| Metric | Purpose |
| --- | --- |
| Median decision cycle time | Detect bottlenecks |
| Share of decisions with a complete ADR | Measure documentation discipline |
| Open exceptions and their average age | Detect standards erosion |
| Post-implementation conformance rate | Verify that approvals translate into reality |
| Risks that materialized but were not flagged ("escaped risks") | Measure evaluation quality |
| Stakeholder satisfaction, including supplier feedback | Detect ivory-tower behavior |

#### Common Anti-Patterns

| Anti-Pattern | Symptom | Remedy |
| --- | --- | --- |
| Rubber stamp | Nearly all proposals approved without challenge | Require evidence packs; track escaped risks |
| Bottleneck | Long queues, teams bypass the board | Risk-tiered review, delegated authority |
| Ivory tower | Decisions ignore operational reality | Include operations and supplier voices |
| Late review | Board sees a design only after contracts are signed | Engage at concept stage |
| Opinion-driven decisions | Loudest or most senior voice prevails | Use scenarios and quantified criteria |
| Undocumented waivers | Exceptions accumulate silently | Mandatory exception register with expiry |
| No follow-up | Conditions never verified | Conformance reviews and condition tracking |
| Analysis paralysis | Endless evaluation of low-impact choices | Proportional depth by level |

---

### Linking Evaluation to the Board

Evaluation and governance work best as a closed loop:

1. **Evaluate:** the proposal team runs an appropriately scaled evaluation (full ATAM-style, lightweight, or checklist).
2. **Decide:** the board uses the findings, in particular the trade-off points, to make an explicit decision about which attribute to favor. Where the weighting is contentious, as in the weight sensitivity analysis above, the board records the weighting rationale.
3. **Record:** the decision and its accepted trade-offs go into the ADR and a **trade-off register**.
4. **Monitor:** sensitivity points become measurable indicators with thresholds, sometimes called architectural fitness functions.
5. **Revisit:** a breached threshold or a major environmental change (a new regulation, geopolitical shift, or acquisition) triggers re-evaluation.

| Indicator (Fitness Function) | Linked Sensitivity Point | Illustrative Threshold |
| --- | --- | --- |
| $HHI$ for each critical component | Source concentration | At most 0.50 unless an exception is approved |
| Alternate-source qualification lead time | Ramp-up time | At most 6 weeks |
| Share of Tier-2 spend with visible Tier-3 mapping | Supplier participation | At least 80% |
| Buffer coverage in weeks of demand | Buffer size trade-off | Within an agreed band, reviewed every 6 months |

These thresholds are illustrative and should be calibrated to the organization's risk appetite and industry.

---

### Practical Guidance

- **Start with scenarios.** Debates about "resilience" or "visibility" stay abstract until they are written as stimulus and measurable response.
- **Make weights explicit.** Hidden priorities cause the same decision to be relitigated repeatedly.
- **Separate analysis from authority.** Evaluation teams surface facts and risks; the board owns the trade-off decision.
- **Scale effort to impact.** Reserve full evaluation for decisions that are costly, hard to reverse, or cross-domain.
- **Preserve the rationale.** ADRs and the trade-off register let later teams understand why a decision was made, which prevents unintentional reversal.
- **Treat suppliers as stakeholders.** Their constraints are real inputs to architectural feasibility.

**Conclusion**

Architecture trade-off evaluation gives supply chain architects a disciplined way to expose how decisions about sourcing, network topology, integration, and data sharing affect competing qualities. Scenarios, utility trees, sensitivity and trade-off points, and quantitative techniques such as weighted utility, $TTR$/$TTS$, and $HHI$ turn intuition into evidence. Review boards complement this by assigning decision rights, enforcing consistency, tracking exceptions, and verifying implementation. A tiered, risk-proportional governance model, mirroring the tiered structure of the supply network itself, lets organizations apply rigorous evaluation where it matters most without slowing routine change.

**Next Steps**

- Draft an ARB charter and risk-based review-level criteria for a specific supply network.
- Build a utility tree of 10–15 scenarios for a critical product family and rate importance and difficulty.
- Establish a trade-off register and ADR repository with named owners.
- Define fitness functions and thresholds for the top sensitivity points, and automate their measurement where possible.
- Pilot a lightweight ATAM on one upcoming network change and refine the process from the results.

**Related Topics**

- Quality attribute scenarios and utility trees
- Architecture Decision Records and decision logging practices
- Supplier concentration and multi-tier risk mapping
- Time-to-Recover and Time-to-Survive analysis
- Digital twins and simulation for supply network resilience
- TOGAF Architecture Board and compliance reviews
- Architecture principles and standards catalogs
- Exception and waiver management
- Cost Benefit Analysis Method (CBAM) for mitigation prioritization
- Multi-enterprise governance and supplier collaboration councils