## Peer Review and Critique of Architecture Proposals

### Purpose and Scope

Peer review of architecture proposals is the structured quality-assurance step in which a completed architecture documentation package — tier map, classification, concentration-criticality scoring, network design, sourcing blueprint, and governance provisions — is examined by qualified reviewers who were not the original authors, before the proposal proceeds to executive approval. Where the tabletop disruption simulation validates whether the governance and contingency provisions function operationally, peer review validates the analytical integrity of the proposal itself: whether the data, methodology, and logical chain from tier map through to final recommendation are sound, internally consistent, and free of the specific failure modes documented throughout this capstone sequence.

Peer review sits deliberately between package assembly and executive communication in the capstone workflow, because catching a methodological flaw at this stage is materially cheaper than catching it after an executive body has already approved and begun acting on a flawed recommendation.

### Core Review Dimensions

**Key Points**

- **Data integrity review** — are underlying facts (tier assignments, supplier classifications, cost/demand figures) accurate, current, and properly sourced
- **Methodological soundness review** — were the correct analytical techniques applied correctly (HHI calculation, MILP formulation, weighted-criteria normalization)
- **Internal consistency review** — do conclusions in later artifacts (blueprint, network design) actually follow from and remain consistent with earlier findings (tier map, scoring)
- **Bias and pitfall review** — checking specifically against the known failure modes documented in each component exercise
- **Completeness review** — are all required components present and is traceability intact per the documentation package's cross-referencing standard

### Structured Review Checklist by Capstone Component

Rather than an unstructured "does this look right" read-through, effective peer review applies a component-specific checklist derived directly from the pitfalls documented at each stage of the capstone sequence, since these represent the failure modes most likely to actually occur:

| Component | Key Review Questions |
| --- | --- |
| Tier Map | Are node/producer identities distinguished from contracted intermediaries? Is mapping depth justified by criticality rather than uniform? Is a refresh date/version present? |
| Supplier Classification | Are tier and Kraljic segment kept as independent, non-conflated dimensions? Was the conservative-default convention applied to unresolved disagreements? Are service/logistics nodes included, not just BOM materials? |
| Concentration-Criticality Scoring | Is HHI calculated on defensible volume/spend share data? Is time-to-recovery criticality included, not just financial weight? Is centrality computed on a reasonably complete graph? |
| Risk Heat Map | Is aggregation using worst-case rather than average coloring for clusters? Is an as-of date visible? Are composite scores disclosing their weighting? |
| Network Design | Does the scenario set include at least one risk-constrained alternative, not only cost-optimized options? Is sensitivity analysis present for key assumptions? |
| Sourcing Blueprint | Are diversification targets funded with a transition budget? Is transition-period risk explicitly flagged? Is the strategy archetype matched correctly to the Kraljic segment? |
| Weighted Criteria Evaluation | Was normalization applied before weighting? Were weights elicited independent of outcome knowledge? Is a weight-sensitivity analysis included? |
| Visibility Business Case | Is risk-avoidance value presented as a range, not a false-precision point estimate? Is investment scope tied to Priority 1/2 findings rather than uniform across all suppliers? |
| Governance Charter | Is exactly one Accountable role assigned per activity? Is there a charter self-review/sunset clause? |

### Review Procedure

```mermaid
flowchart TD
    A[Assembled Documentation Package Submitted for Review] --> B[Reviewer Assignment<br/>Independent of original authors]
    B --> C[Data Integrity Pass]
    C --> D[Methodological Soundness Pass]
    D --> E[Internal Consistency / Traceability Pass]
    E --> F[Component-Specific Pitfall Checklist Pass]
    F --> G{Findings Identified?}
    G -->|Yes| H[Categorize by Severity]
    G -->|No| I[Approve for Executive Communication]
    H --> J[Critical: Blocks progression - return to author]
    H --> K[Major: Requires revision before approval]
    H --> L[Minor: Note for next refresh cycle]
    J --> M[Author Revises and Resubmits]
    K --> M
    M --> C
    L --> I
```

#### Step 1: Reviewer Independence and Composition

Reviewers should be independent of the artifact's original authorship, and — mirroring the cross-functional composition established in the supplier classification workshop and the governance charter's committee structure — should span the same functional perspectives (procurement/category management, risk/compliance, finance) so that a review conducted from a single functional lens does not miss failure modes visible only from another (e.g., a category-management-only review may not catch an HHI calculation error that a risk/compliance reviewer with quantitative training would flag).

#### Step 2: Data Integrity Review

Verifies that underlying facts trace back correctly to source data per the documentation package's traceability requirements — checking node identifiers are consistent across components, that cited figures (HHI values, cost estimates) match their originating scorecards, and that no artifact's "as-of" date has silently lapsed beyond its defined refresh cadence.

#### Step 3: Methodological Soundness Review

Checks that analytical techniques were applied correctly, not merely that a technique was applied. Common specific checks:

**Example**

A reviewer checking a submitted weighted-criteria evaluation would verify: that "lower is better" criteria (cost, lead time, risk) were correctly inverted during normalization (a common implementation error is applying the same min-max formula uniformly regardless of directionality, which silently reverses the intended preference ordering for cost-type criteria); that weights sum to 1 or 100%; and that the reported composite scores in the results table are arithmetically consistent with the stated weights and normalized inputs when recalculated independently.

#### Step 4: Internal Consistency and Cross-Artifact Review

Validates that the logical chain running through the entire package holds together — that the sourcing blueprint's diversification target is actually derived from (and consistent with) the concentration-criticality scorecard's HHI finding for that same node, that the network design scenario set's risk-constrained option actually addresses the specific geographic concentration flagged in the heat map, and that the governance charter's RACI assignments align with the escalation triggers defined in the engagement playbook rather than defining a parallel, inconsistent escalation path.

#### Step 5: Findings Categorization and Resolution

**Severity categorization:**

- **Critical:** Findings that invalidate the proposal's core recommendation (e.g., an HHI miscalculation that changes a node's Priority classification) — blocks progression to executive communication until resolved.
- **Major:** Findings that materially affect confidence in the recommendation but do not invalidate it outright (e.g., missing sensitivity analysis on a key network design assumption) — requires revision before approval.
- **Minor:** Findings that should be addressed but do not affect the current recommendation's validity (e.g., a stale reference date in an appendix table) — logged for correction at the next scheduled refresh rather than blocking the current cycle.

### Output: Example Review Findings Log

| Finding ID | Component | Severity | Description | Resolution Required |
| --- | --- | --- | --- | --- |
| PR-01 | Concentration-Criticality Scoring | Critical | HHI calculation used total category spend rather than the specific component's spend, understating true concentration | Recalculate and re-assess Priority classification before proceeding |
| PR-02 | Network Design | Major | Scenario set lacks sensitivity analysis on freight cost assumptions | Add sensitivity run before executive submission |
| PR-03 | Governance Charter | Minor | Charter references an outdated organizational title for the Risk Committee chair | Correct in next annual charter refresh |

### Common Pitfalls

- **Reviewers drawn only from the same function as the original authors**, missing failure modes that require a different professional lens (e.g., a purely commercial review missing a network optimization formulation error).
- **Treating peer review as a formality/rubber-stamp step** rather than genuinely applying the component-specific pitfall checklists, allowing known failure modes (unfunded diversification targets, uninverted cost normalization, uniform mapping depth) to pass through unchallenged.
- **No severity categorization**, treating every finding as equally blocking (delaying legitimate proposals over minor issues) or equally dismissible (allowing critical errors to pass alongside genuinely minor ones).
- **Reviewing components in isolation without checking cross-artifact consistency**, catching errors within a single document while missing contradictions between documents that only become visible when reading the package as an integrated whole.
- **No resubmission/re-review loop for Critical and Major findings**, allowing a revised proposal to proceed to executive communication without confirming the original finding was actually resolved rather than merely acknowledged.

**Related Topics**

- Architecture Documentation Package Assembly (traceability standard this review validates)
- Architecture Options Evaluation Using Weighted Criteria (methodological errors most commonly found here)
- Governance Charter and RACI Development (reviewer independence and committee composition basis)
- Executive Communication of Architecture Decisions (next stage after review approval)
- Quality Assurance Frameworks for Analytical Deliverables