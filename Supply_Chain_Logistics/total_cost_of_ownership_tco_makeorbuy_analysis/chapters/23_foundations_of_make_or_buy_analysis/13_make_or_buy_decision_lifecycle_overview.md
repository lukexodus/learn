## Make or Buy Decision Lifecycle Overview


### Overview

The make-or-buy decision is not a single point-in-time judgment but a recurring lifecycle with distinct phases, each carrying its own analytical methods, stakeholders, and failure modes. Treating the decision as a one-time event — rather than a process with defined re-entry points — is a primary cause of stale decisions that persist long after their underlying assumptions have expired. This section presents the end-to-end lifecycle, from initial trigger through post-implementation review and potential reversal.

### The Lifecycle at a Glance

```mermaid
flowchart TD
    A[1. Trigger Identification] --> B[2. Scoping and Requirements Definition]
    B --> C[3. Core Competency Classification]
    C --> D[4. Option Generation]
    D --> E[5. TCO and Qualitative Analysis]
    E --> F[6. Stakeholder Review and Decision Rights Application]
    F --> G{Decision}
    G -->|Build| H[7a. Build Execution and Governance]
    G -->|Buy| I[7b. Vendor Selection and Contracting]
    H --> J[8. Implementation and Transition]
    I --> J
    J --> K[9. Post-Implementation Review]
    K --> L{Assumptions Still Valid?}
    L -->|Yes| M[Monitor - Return to Step 9 Periodically]
    L -->|No| A
```

### Phase 1: Trigger Identification

A make-or-buy analysis is initiated by an identifiable trigger event rather than arising spontaneously. Common triggers include:

- **New capability requirement**: A new product feature, regulatory obligation, or operational need for which no existing internal or external solution is in place.
- **Vendor contract expiration or repricing**: An existing "buy" arrangement approaching renewal, often accompanied by a price increase that prompts re-evaluation.
- **Legacy system end-of-life**: An internally built system reaching unsustainable maintenance cost or unsupported technical debt, forcing a rebuild-vs-replace decision.
- **Organizational restructuring**: M&A activity, divestiture, or a shift in strategic focus that reclassifies a capability's core-competency status.
- **Incident-driven reassessment**: A security breach, outage, or compliance failure attributable to a vendor or an internal system, prompting an urgent re-evaluation.

**Key Points**: The trigger determines the urgency and scope of the subsequent analysis — an incident-driven trigger typically compresses the timeline of Phases 2–6 relative to a routine contract-renewal trigger.

### Phase 2: Scoping and Requirements Definition

Before any comparative analysis, the capability in question must be bounded:

- **Functional requirements**: What the system/capability must do, expressed independent of build-or-buy (e.g., "process 10,000 transactions/second with sub-100ms latency" rather than "use vendor X's API").
- **Non-functional requirements**: Availability targets, data residency constraints, compliance obligations (e.g., SOC 2, HIPAA, GDPR), and integration requirements with existing systems.
- **Time horizon**: The planning window over which TCO will be calculated (commonly 3–5 years, though this varies by organizational maturity, as covered under organizational size/maturity considerations).

A poorly scoped requirement set is a common source of later rework: if functional requirements are written with an implicit vendor already in mind, the subsequent "option generation" phase is biased before it begins.

### Phase 3: Core Competency Classification

The capability is classified against the organization's defined (or informally understood) core competencies — the set of activities that constitute genuine competitive differentiation. This classification is typically a qualitative judgment informed by frameworks such as VRIO (Value, Rarity, Imitability, Organization), and its outcome materially shifts the weighting applied in Phase 5.

- **Core and differentiating**: Strong bias toward build, even at a TCO premium, to preserve control and prevent commoditization of the differentiator.
- **Necessary but non-differentiating**: Strong bias toward buy, since capability parity with competitors (via a shared vendor) does not compromise competitive position.
- **Ambiguous/contested**: Requires escalation to the decision-rights framework (Accountable party resolves the classification dispute) before proceeding.

### Phase 4: Option Generation

**Key Points**

Rather than a binary build/buy framing, mature processes generate a spectrum of options:

- **Full build**: Entirely internal development and ongoing maintenance.
- **Full buy (COTS/SaaS)**: Commercial off-the-shelf or Software-as-a-Service, with minimal customization.
- **Buy and customize**: Licensed platform with significant internal customization/extension layered on top.
- **Hybrid/composable**: Internally built orchestration layer around multiple third-party components (e.g., building a proprietary workflow engine that calls out to several vendor APIs).
- **Open-source adopt**: Adoption of an open-source project, which occupies a distinct risk/cost profile from both pure build and pure commercial buy (no license fee, but internal responsibility for patching, security review, and often contribution back upstream).
- **Outsourced build**: Contracting a third-party development firm to build a bespoke solution that becomes internally owned — combining "build" characteristics (IP ownership, custom fit) with "buy" characteristics (external execution, contract-based cost).

Each option carries a distinct TCO profile and risk surface; skipping option generation and comparing only "build" against a single vendor's "buy" offering is a common source of suboptimal decisions, since a hybrid or open-source path may dominate both extremes.

### Phase 5: TCO and Qualitative Analysis

The quantitative core of the lifecycle: constructing the TCO model for each generated option (direct costs, indirect costs, and opportunity costs) and layering qualitative risk factors (vendor lock-in, strategic control, regulatory fit) on top, consistent with the organization's decision-rights-approved weighting scheme.

$$TCO_{\text{option}} = \sum_{t=0}^{T} \frac{C_{\text{direct},t} + C_{\text{indirect},t} + C_{\text{opportunity},t}}{(1+r)^t}$$

where $r$ is the organization-appropriate discount rate (varying by maturity/capital cost, as previously discussed) and $T$ is the defined planning horizon from Phase 2.

### Phase 6: Stakeholder Review and Decision Rights Application

The completed analysis is routed through the applicable governance tier (team-level, departmental, or Architecture Review Board, per the thresholds established in the decision-rights framework). The Accountable party renders the formal decision, informed by Consulted stakeholder input, and the decision is documented per the Decision Record standard (decision statement, rationale, review triggers).

### Phase 7a: Build Execution and Governance

If "build" is selected, execution typically follows standard software delivery governance: resourcing/staffing plan, technical architecture review, milestone-based delivery tracking, and periodic budget-vs-actual reconciliation against the original TCO estimate. `[Inference]` Divergence between estimated and actual build cost during execution is common enough that many organizations build a formal "estimate variance" checkpoint at 25%/50%/75% project completion to trigger early escalation if costs are tracking materially above the original model.

### Phase 7b: Vendor Selection and Contracting

If "buy" is selected, this phase includes formal RFP issuance (for high-value decisions), vendor evaluation against the Phase 2 requirements, contract negotiation (including SLA terms, data ownership clauses, and exit/termination provisions), and the formal security/compliance sign-off gate identified in the decision-rights framework.

**Example**: A negotiated contract should explicitly address **data portability on exit** — the cost and process of extracting organizational data if the relationship terminates — since this term directly determines the real-world switching cost that should have been estimated (even if only approximately) during Phase 5's TCO modeling.

### Phase 8: Implementation and Transition

Covers the operational cutover: for "build," this means deployment and initial production stabilization; for "buy," this means data migration, integration testing, user training, and (where applicable) decommissioning of the system being replaced. Transition risk is frequently underestimated in the original TCO model, particularly parallel-run costs (operating old and new systems simultaneously during validation) and one-time data migration effort.

### Phase 9: Post-Implementation Review

**Key Points**

A formal review, typically conducted 3–12 months after go-live, comparing:

- **Estimated vs. actual TCO**: Did direct, indirect, and opportunity costs track the original model, and if not, why?
- **Realized vs. expected benefit**: Did the capability deliver the functional/non-functional requirements defined in Phase 2?
- **Stakeholder satisfaction**: Did the decision-rights process function as intended, or were there governance friction points to address in future cycles?

This review closes the loop by feeding lessons learned back into the organization's TCO modeling assumptions (e.g., a systematic tendency to underestimate integration cost should adjust the Integration Complexity Multiplier used in future analyses) and by establishing the **review trigger conditions** under which the lifecycle re-enters at Phase 1 — vendor price increase beyond a defined threshold, a core-competency reclassification, or a sustained gap between actual and projected TCO.

### Lifecycle Cadence and Reversibility

`[Inference]` Not every decision proceeds through all nine phases with equal formality every time; a low-value, low-risk decision (per the governance tiering established in the decision-rights framework) may compress Phases 2–6 into an informal team-level discussion, while a high-value, regulated decision proceeds through each phase with full documentation. The lifecycle model above represents the maximal formal case; organizations calibrate the rigor applied to each phase according to the decision's tier.

**Next Steps**

- TCO Model Components: Direct Costs, Indirect Costs, and Opportunity Costs
- Core Competency Identification Frameworks (VRIO Applied to Build/Buy)
- Vendor RFP Design and Evaluation Scorecards
- Contract Exit Clauses and Data Portability Requirements
- Post-Implementation Review Templates and Variance Analysis
- Review Trigger Design for Lifecycle Re-Entry