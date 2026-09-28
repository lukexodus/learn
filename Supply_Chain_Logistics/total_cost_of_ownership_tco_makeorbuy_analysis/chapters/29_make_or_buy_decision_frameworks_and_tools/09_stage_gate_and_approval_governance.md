## Stage Gate and Approval Governance


### Definition and Scope

Stage gate and approval governance is the formal control architecture that determines who must review and authorize a sourcing decision at each point in its lifecycle, what evidence is required to pass each review, and what happens when a decision fails to meet a gate's criteria. Where the end-to-end make-or-buy decision process defined the sequential *analytical* stages a sourcing decision passes through, and feasibility studies, business cases, and pilots/PoCs defined specific *artifacts and mechanisms* used within that process, this topic addresses the **organizational authority structure** that sits alongside that process: which roles hold decision rights at each stage, what threshold criteria trigger escalation, and how governance scales with the materiality and risk tiers established throughout this material.

This is the governance layer that makes every other framework in this material *enforceable* rather than merely advisory: a rigorous risk-adjusted TCO comparison or a well-designed pilot has limited organizational value if there is no defined authority structure ensuring its findings are actually reviewed by parties with appropriate standing before a sourcing commitment is made.

### The Stage Gate Concept Applied to Sourcing

**Key Points**

- A stage gate is a defined checkpoint at which a sourcing decision cannot proceed to the next phase of investment or commitment without passing a formal review against predefined criteria — directly generalizing the go/no-go gate discipline established under internal execution risk mitigation and pilot/PoC design to the *entire* sourcing decision lifecycle, not only to internal capability builds or limited-scope trials.

```mermaid
flowchart LR
    A[Gate 0: Trigger and Scoping] --> B[Gate 1: Feasibility Confirmed]
    B --> C[Gate 2: Risk Adjusted Analysis Complete]
    C --> D[Gate 3: Pilot or PoC Results Reviewed]
    D --> E[Gate 4: Business Case Approved]
    E --> F[Gate 5: Contract Executed and Implementation Authorized]
    F --> G[Gate 6: Post Implementation Review]
```

Each gate in this sequence maps directly onto artifacts and stages already established: Gate 1 corresponds to the feasibility study output, Gate 2 corresponds to the completed risk-adjusted TCO comparison and risk heat map, Gate 3 corresponds to pilot/PoC decision-rule evaluation (where applicable), Gate 4 corresponds to formal business case approval (Stage 9 of the end-to-end process), and Gate 6 corresponds to the transition into ongoing balanced scorecard monitoring.

### Defining Gate Criteria

**Key Points**

- Each gate should have explicit, predefined pass criteria — connecting directly to the specific analytical outputs required at that stage — rather than functioning as an informal checkpoint subject to inconsistent interpretation by whoever happens to be reviewing.

| Gate | Required Evidence to Pass | Connects to Established Framework |
| --- | --- | --- |
| Gate 1: Feasibility | Documented technical, financial, legal, and schedule viability rating | Feasibility Studies and Business Cases |
| Gate 2: Risk-Adjusted Analysis | Completed $TCO_{adjusted}$ comparison, composite risk heat map, sensitivity analysis | Risk Adjusted Make or Buy Comparison; Risk Scoring and Heat Maps |
| Gate 3: Pilot/PoC (where applicable) | Predefined success criteria met per the documented decision rule | Pilot Programs and Proof of Concept |
| Gate 4: Business Case Approval | Complete business case document with mitigation/contingency plan and any documented tail-risk or non-robust-outcome overrides | Feasibility Studies and Business Cases; Risk Mitigation and Contingency Strategies |
| Gate 5: Implementation Authorization | Executed contract with negotiated exit/continuity provisions in place | Business Continuity and Exit Planning |
| Gate 6: Post-Implementation Review | Initial balanced scorecard baseline established | Balanced Scorecard for Sourcing Evaluation |

### Approval Authority Levels and Escalation Thresholds

**Key Points**

- Approval authority should scale with the materiality and risk tier established through the portfolio prioritization framework, directly extending that framework's spend/risk segmentation into a formal decision-rights structure, rather than treating approval level as a matter of individual preference or organizational habit.

Approval authority is typically structured across ascending organizational levels, with escalation triggered by the composite risk score (from risk scoring) and materiality tier (from portfolio prioritization) established for the specific decision:

| Approval Level | Typical Authority Scope | Triggering Conditions |
| --- | --- | --- |
| Procurement/functional management | Routine, low-materiality, low-risk-tier decisions | Portfolio quadrant: non-critical/routine; composite risk score below defined threshold |
| Senior functional or department leadership | Medium-materiality decisions, moderate composite risk score | Portfolio quadrant: leverage or bottleneck; composite risk score in mid-range |
| Executive leadership | High-materiality or high-composite-risk-score decisions | Portfolio quadrant: strategic; composite risk score above defined threshold |
| Board-level or equivalent governance body | Decisions involving flagged Tier 1 catastrophic risk in any individual risk category, or decisions proceeding despite a non-robust sensitivity/scenario outcome | Explicit tail-risk flag per the risk scoring override principle, or documented strategic-factor override per the total-cost-and-strategic-factors framework |

This escalation structure directly operationalizes two governance principles established earlier in this material: the general proportionality principle (analytical and approval rigor scaling with materiality, as established throughout process scaling and portfolio prioritization), and the specific tail-risk override principle (a catastrophic-impact risk in any individual category warranting escalation regardless of how favorably the aggregate risk-adjusted comparison resolves).

### Gate Failure and Remediation Paths

**Key Points**

- A defined stage gate structure requires equally defined outcomes when a gate is *not* passed, rather than leaving gate failure as an undefined or ad hoc organizational moment.

```mermaid
flowchart TD
    A[Gate Review Conducted] --> B{Criteria Met}
    B -->|Fully Met| C[Proceed to Next Stage]
    B -->|Partially Met| D[Conditional Pass with Defined Remediation Actions and Re-Review Date]
    B -->|Not Met| E[Terminate or Return to Prior Stage for Rework]
    D --> F[Remediation Executed]
    F --> A
```

A **conditional pass** — analogous to the "extend with corrective action" outcome demonstrated in the pilot/PoC worked example previously — allows a decision to proceed with specific, time-boxed remediation requirements and a defined re-review date, rather than forcing a binary pass/fail outcome when results are genuinely mixed. A **termination or return-to-prior-stage** outcome should be treated as a legitimate and expected process result, not an organizational failure, directly consistent with the "low sunk cost early termination" value established for feasibility studies: a gate structure that never terminates any decision is likely applying criteria too permissively to provide genuine governance value.

### Gate Ownership and Review Composition

**Key Points**

- Gate reviews should draw on cross-functional expertise appropriate to the specific gate's evidentiary requirements, rather than being conducted solely within the procurement function that typically originates the sourcing decision.

Consistent with the cross-functional ownership principle established across mitigation, continuity, and business case governance, gate review composition should reflect the specific risk categories and evidence types relevant to that gate: legal/compliance expertise for regulatory feasibility and Gate 1 review; technical/architecture expertise for Gate 2's risk-adjusted analysis where technology obsolescence or integration risk is material; finance for Gate 2's TCO components; and executive or board representation specifically for any gate escalated due to a tail-risk flag, per the approval authority table above.

### Independence and Review Discipline

**Key Points**

- Gate reviewers should have sufficient independence from the specific sourcing decision's advocates to provide genuine scrutiny, directly extending the independent-review discipline established for internal execution risk estimates, weighted scoring weight assignment, and strategic-factor claims throughout this material.

This independence requirement is not merely a procedural nicety; it is the specific mechanism that prevents several failure patterns already identified elsewhere in this material from recurring at the governance layer itself — optimism-bias-driven internal execution estimates, weight manipulation in weighted scoring to justify a predetermined outcome, and unsubstantiated strategic-factor overrides all share the common vulnerability of being self-assessed by the party advocating for a specific outcome. A stage gate structure with genuinely independent reviewers at each checkpoint is the organizational control that catches these failure patterns before they translate into a committed sourcing decision, rather than relying on the good-faith diligence of the original analysis alone.

### Scaling Gate Rigor by Materiality Tier

**Key Points**

- Consistent with the proportionality principle applied throughout this material to analytical depth, feasibility study depth, and business case documentation, the number and rigor of stage gates should scale with the decision's materiality and risk tier, rather than applying the full six-gate structure uniformly to every sourcing decision.

| Materiality Tier | Gate Structure Applied |
| --- | --- |
| High (Strategic/highest-priority) | Full six-gate structure with cross-functional review and executive/board escalation where triggered |
| Medium | Condensed structure — Gates 1, 2, and 4 combined into fewer review points, functional-management-level authority |
| Low (routine/commodity) | Single consolidated gate at the point of procurement approval, informal criteria application |

This tiered structure directly mirrors the process-scaling table established in the end-to-end decision process and the feasibility/business-case scaling table established previously, applying the same proportionality logic specifically to the governance and approval-authority dimension.

### Common Failure Patterns

1. **Gates that exist on paper but are not genuinely enforced** — a documented stage-gate policy that is routinely bypassed under schedule pressure, providing the appearance of governance discipline without its actual risk-mitigation value, directly paralleling the "risk assessment as compliance formality" failure pattern identified in the end-to-end decision process.
2. **Reviewer capture or insufficient independence** — gate reviews conducted by individuals with a direct stake in the sourcing decision's outcome, undermining the independence discipline this governance layer is specifically designed to provide.
3. **Undefined remediation paths for conditional passes** — allowing a "proceed with conditions" outcome without a specific, time-boxed remediation plan and re-review date, effectively converting a conditional pass into an unconditional one by default.
4. **Escalation thresholds not connected to actual risk scores** — approval-level requirements set by decision dollar value alone, without incorporating the composite risk score from risk scoring, reproducing the same spend-only prioritization failure pattern identified under portfolio prioritization, but at the governance-authority level specifically.
5. **Uniform gate rigor regardless of materiality** — applying the full six-gate, cross-functional review structure to routine, low-materiality decisions, consuming organizational governance capacity that the tiered structure is specifically designed to conserve for higher-priority decisions.

### Governance Integration and Continuous Improvement

**Key Points**

- The stage gate structure itself should be periodically reviewed and refined, using the same learning/growth discipline established in the balanced scorecard framework.

1. **Gate effectiveness tracking** — monitoring what proportion of decisions passing each gate subsequently perform as projected (connecting to the balanced scorecard's financial and learning/growth perspectives), identifying whether specific gates are systematically too permissive or too restrictive.
2. **Periodic threshold recalibration** — revisiting the specific composite risk score and materiality dollar thresholds that trigger escalation, ensuring they remain appropriately calibrated as the organization's risk tolerance, scale, or sourcing portfolio composition evolves.
3. **Documented exception and override tracking** — maintaining a record of all tail-risk overrides and conditional passes across the sourcing portfolio, enabling pattern recognition (e.g., a specific risk category being overridden with unusual frequency) that may indicate a threshold miscalibration or a systemic organizational bias.
4. **Integration with portfolio-level re-triage** — ensuring the stage gate structure explicitly connects to the periodic portfolio re-triage cadence established previously, so that a sourcing relationship migrating to a higher-priority tier post-implementation is subject to correspondingly elevated gate scrutiny at its next natural review point, rather than remaining permanently governed at its original approval level.

### Behavioral and Contractual Caveats

A well-designed stage gate and approval governance structure improves decision discipline by ensuring appropriate scrutiny and authority are applied at each stage of the sourcing lifecycle, but the structure's value depends entirely on genuine organizational commitment to enforcing it, including under schedule or political pressure to bypass a gate. [Unverified: the actual effectiveness of any specific stage gate and approval governance structure in improving real-world sourcing outcomes depends on organizational culture and the consistency with which gates are genuinely enforced rather than circumvented, and is not guaranteed by the existence of a documented governance policy alone.] Stage gate and approval governance should therefore be understood as the enforcement mechanism that gives the analytical frameworks established throughout this material their practical organizational effect, rather than as a bureaucratic formality separate from the substance of sound sourcing decision-making.

**Related Topics**

- End to End Make or Buy Decision Process
- Feasibility Studies and Business Cases
- Pilot Programs and Proof of Concept
- Risk Scoring and Heat Maps
- Prioritizing Sourcing Decisions Across a Portfolio
- Balanced Scorecard for Sourcing Evaluation
- Combining Total Cost and Strategic Factors
- Risk Mitigation and Contingency Strategies