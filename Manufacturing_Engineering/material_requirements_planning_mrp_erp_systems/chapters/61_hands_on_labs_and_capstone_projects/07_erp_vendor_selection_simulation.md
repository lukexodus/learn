## ERP Vendor Selection Simulation


### Purpose and Scope

This capstone exercise simulates the structured decision process an organization follows when selecting an ERP system, applied specifically to MRP/manufacturing planning requirements. Learners construct a weighted evaluation framework, score candidate vendor profiles against it, and produce a defensible selection recommendation — reproducing the analytical rigor (and the trade-offs) of a real ERP procurement process without the multi-month timeline. Where prior labs build and operate MRP logic inside a given sandbox, this exercise steps back to the decision that precedes any sandbox's existence: which system, and why.

### The ERP Selection Process Overview

| Phase | Activity |
| --- | --- |
| Requirements Definition | Document functional, technical, and organizational requirements, weighted by business priority |
| Market Scan / Long List | Identify candidate vendors/products fitting the organization's size, industry, and deployment preference |
| RFI/RFP Issuance | Formal request for information/proposal sent to a shortlist |
| Demo and Scripted Scenarios | Vendors demonstrate their system against organization-specific use-case scripts |
| Scoring and Weighted Evaluation | Structured comparison across requirements, using a consistent weighted scorecard |
| Reference Checks and TCO Analysis | Validation with existing customers; total cost of ownership modeling |
| Final Selection and Contract Negotiation | Decision and commercial terms |

**Key Points**

- This lab concentrates on the Requirements Definition, Scoring, and TCO phases, since these are the analytically reproducible steps that can be simulated with structured data; Demo and Reference Check phases are qualitative and organization-specific, and are typically represented in the lab as pre-scored inputs rather than live-simulated activities.

### Step 1: Build the Weighted Requirements Framework

**Requirement categories** relevant to MRP/manufacturing functionality, with illustrative weights reflecting relative business priority (weights sum to 100):

| Category | Weight | Rationale |
| --- | --- | --- |
| Multi-Level BOM & Routing Capability | 15 | Core to the manufacturing planning use case established across this chapter's labs |
| MRP/MPS Planning Engine Flexibility | 15 | Lot-sizing rule support, net-change vs. regenerative processing, multi-plant planning |
| Capacity Planning (CRP) Integration | 10 | Native finite/infinite capacity scheduling capability |
| Total Cost of Ownership (5-yr) | 15 | License/subscription, implementation, and ongoing support costs |
| Implementation Complexity & Timeline | 10 | Internal resourcing burden and time-to-value |
| Integration & API Extensibility | 10 | Connectivity to existing systems (CRM, WMS, e-commerce) |
| Vendor Financial Stability & Roadmap | 10 | Long-term viability risk |
| Industry-Specific Functionality | 10 | Pre-built configuration for the organization's specific manufacturing mode (discrete, process, mixed-mode) |
| User Experience & Training Burden | 5 | Adoption risk and change management cost |

**Key Points**

- Weight assignment is itself a decision requiring stakeholder input across functions (Operations, IT, Finance) — a common lab variant has learners individually weight the same nine categories, then reconcile differences through a structured discussion, directly mirroring the cross-functional negotiation seen in the S&OP scenario planning exercise.

### Step 2: Define Candidate Vendor Profiles

For the simulation, three illustrative anonymized vendor archetypes are scored (representative of common ERP market segments, not specific named products):

**Vendor Alpha** — Large-scale Tier 1 platform, deep manufacturing functionality, high implementation complexity and cost, long track record.

**Vendor Beta** — Mid-market cloud-native platform, strong API extensibility and faster implementation, moderate manufacturing depth, newer market entrant with less industry-specific pre-configuration.

**Vendor Gamma** — Industry-specialized platform (e.g., built specifically for discrete or process manufacturing), strong industry-fit functionality out of the box, narrower ecosystem and smaller vendor scale.

### Step 3: Score Each Vendor

Using a 1–5 scale per requirement category (5 = fully meets requirement), multiplied by category weight, summed to a total weighted score:

| Category | Weight | Alpha Score | Alpha Weighted | Beta Score | Beta Weighted | Gamma Score | Gamma Weighted |
| --- | --- | --- | --- | --- | --- | --- | --- |
| BOM & Routing Capability | 15 | 5 | 75 | 3 | 45 | 4 | 60 |
| MRP/MPS Engine Flexibility | 15 | 5 | 75 | 3 | 45 | 4 | 60 |
| CRP Integration | 10 | 4 | 40 | 3 | 30 | 4 | 40 |
| TCO (5-yr) | 15 | 2 | 30 | 4 | 60 | 4 | 60 |
| Implementation Complexity | 10 | 2 | 20 | 4 | 40 | 3 | 30 |
| Integration & API Extensibility | 10 | 3 | 30 | 5 | 50 | 3 | 30 |
| Vendor Stability & Roadmap | 10 | 5 | 50 | 3 | 30 | 2 | 20 |
| Industry-Specific Functionality | 10 | 3 | 30 | 2 | 20 | 5 | 50 |
| UX & Training Burden | 5 | 2 | 10 | 4 | 20 | 3 | 15 |
| **Total** | **100** |  | **360** |  | **340** |  | **365** |

**Result**: Gamma edges out Alpha and Beta on this illustrative weighting, driven primarily by its industry-specific functionality advantage — but the margin (365 vs. 360 vs. 340) is narrow enough that the lab is designed to demonstrate sensitivity to weighting assumptions rather than produce a definitive, weighting-independent answer.

### Step 4: Sensitivity Analysis

**4a.** Re-run the weighted score using an alternative weighting scheme that prioritizes TCO and implementation speed more heavily (e.g., raising those two categories' combined weight from 25 to 40, proportionally reducing others) — a common real-world scenario when an organization is budget- or timeline-constrained.

| Category | Adjusted Weight | Alpha Weighted | Beta Weighted | Gamma Weighted |
| --- | --- | --- | --- | --- |
| TCO (5-yr) | 22 | 44 | 88 | 88 |
| Implementation Complexity | 18 | 36 | 72 | 54 |
| (Remaining 7 categories, proportionally scaled) | 60 | ~186 | ~144 | ~168 |
| **Total** | **100** | **~266** | **~304** | **~310** |

**Result under this weighting**: the ranking shifts, with Beta and Gamma both surpassing Alpha and converging closer together — directly illustrating how a change in organizational priorities (cost/speed vs. functional depth) can change the "correct" vendor selection outcome even with identical underlying vendor capability scores.

**Key Points**

- This sensitivity step is the pedagogical core of the lab: it demonstrates that ERP vendor selection is not an objective computation but a structured way of making explicit — and stress-testing — the organization's own priorities. A vendor selection scorecard's primary value is forcing those priorities into the open before the decision is made, not producing a single unambiguous "correct" answer.

### Decision Flow Diagram

```mermaid
flowchart TD
    Reqs["Define Weighted Requirements (svg_diagram)"] --> Score["Score Vendors 1-5 per Category"]
    Score --> Weighted["Compute Weighted Totals"]
    Weighted --> Baseline["Baseline Ranking"]
    Baseline --> Sensitivity["Re-Weight: TCO / Speed Priority Scenario"]
    Sensitivity --> Shift{"Ranking Changes?"}
    Shift -->|"Yes"| Discuss["Stakeholder Discussion: Which Priorities Actually Govern?"]
    Shift -->|"No"| Robust["Decision Robust to Weighting Assumptions"]
    Discuss --> TCO["Total Cost of Ownership Deep-Dive"]
    Robust --> TCO
    TCO --> References["Reference Checks"]
    References --> Final["Final Selection Recommendation"]
```

### Step 5: Total Cost of Ownership (TCO) Modeling

**5a.** Build a 5-year TCO model per candidate covering: license/subscription fees, implementation/consulting cost, data migration cost, integration development cost, internal resource allocation (FTE-months), training cost, and ongoing support/maintenance fees.

**5b.** Distinguish one-time (Year 1 implementation-heavy) costs from recurring (Years 2–5 subscription/support) costs, since a cloud-native vendor (Beta) typically shows a flatter cost curve than a Tier 1 platform (Alpha) with heavier upfront implementation cost but potentially lower long-run per-transaction cost — the shape of the cost curve, not just the 5-year total, matters to cash-flow-constrained organizations.

**5c.** [Inference] TCO models built at the proposal stage carry meaningful estimation uncertainty, particularly around implementation timeline and internal resource burden, which are frequently underestimated in vendor-provided estimates; a rigorous exercise should apply a sensitivity range (e.g., ±20–30%) to implementation cost line items rather than treating vendor-supplied estimates as fixed, though the specific uncertainty range used varies by course and is illustrative rather than a documented industry standard.

### Common Lab Errors and Diagnostics

**Key Points**

- **Scoring vendors against generic ERP criteria rather than MRP-specific requirements**: a scorecard imported wholesale from a general ERP evaluation template, without emphasis on multi-level BOM explosion, lot-sizing rule breadth, and CRP integration depth, fails to differentiate vendors on the dimensions most relevant to this course's manufacturing planning focus.
- **Treating the weighted score as the final decision rather than a decision input**: the weighted scorecard is designed to structure and surface trade-offs, not to mechanically dictate the outcome — qualitative factors (reference check findings, cultural fit, risk tolerance for a newer vendor) legitimately override a narrow scoring margin.
- **Omitting the sensitivity analysis step**: presenting only the baseline weighting's result, without testing at least one alternative weighting scheme, misses the central lesson of the exercise and produces false confidence in a numerically precise but assumption-fragile total.
- **Conflating implementation cost with total cost of ownership**: some learners stop the TCO model at the initial implementation quote, omitting Years 2–5 recurring costs, which can substantially change the relative ranking between a lower-upfront-cost cloud vendor and a higher-upfront-cost on-premise/Tier 1 platform.

### Related Topics

**Related Topics**

- Requirements Gathering and Weighted Decision Matrices
- Cloud vs. On-Premise ERP Deployment Trade-offs
- ERP Implementation Methodologies (Big Bang vs. Phased Rollout)
- Total Cost of Ownership Modeling for Enterprise Software
- Change Management and User Adoption Risk in ERP Rollouts
- Capstone: Full ERP Implementation Roadmap from Selection Through Go-Live