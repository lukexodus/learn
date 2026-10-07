## Managing Requirements Change and Volatility

### Definition and Why This Closes the Requirements Engineering Chapter

Requirements change management is the disciplined process of controlling how, when, and under what authority requirements are added, modified, or removed after an initial baseline has been established — and requirements volatility is the underlying phenomenon (the rate and pattern of such changes) that this process exists to manage. This item closes the chapter deliberately: every technique covered so far (elicitation, specification, ambiguity/testability analysis, formal notation, traceability, test derivation, stakeholder validation) implicitly assumes a requirement exists in some identifiable, versioned state — change management is the activity governing how that state legitimately evolves over time, and every prior technique's V&V value depends on change management functioning correctly, since an untracked requirement change silently invalidates traceability, test derivation, and validation evidence that was established against the requirement's prior state.

### Why Uncontrolled Change Undermines Every Other V&V Activity in This Chapter

```mermaid
flowchart TD
    A["Requirement Changes<br/>(uncontrolled)"] --> B["Traceability Matrix<br/>Now Stale"]
    A --> C["Derived Test Cases<br/>May No Longer Match"]
    A --> D["Prior Validation Evidence<br/>No Longer Applies"]
    A --> E["Ambiguity/Testability Analysis<br/>Must Be Re-Performed"]
    B --> F["Verification Status<br/>Cannot Be Trusted"]
    C --> F
    D --> F
    E --> F
```

This diagram makes explicit a point implicit throughout this chapter: traceability matrices (Requirements Traceability Matrices), derived test cases (Requirements-Based Test Case Derivation), and stakeholder validation (Requirements Validation with Stakeholders) are all snapshots against a specific requirement version. An uncontrolled change — one made without updating the corresponding traceability links, without re-deriving or re-checking affected test cases, and without re-validating with stakeholders where the change is substantive — silently breaks the chain connecting every prior activity to current reality, which is precisely the staleness risk flagged under both Requirements Traceability Matrices and Maintenance-Phase and Regression V&V, here examined as a requirements-engineering process concern in its own right rather than only as a downstream symptom.

### Sources of Requirements Volatility

**Key Points**

- **Elicitation gaps surfacing late**: A requirement change driven by discovering, after baseline, that elicitation missed a stakeholder population or a tacit-knowledge gap (per Requirements Elicitation and Specification Quality) — this is volatility whose root cause lies upstream of the change itself, and a pattern of such changes is diagnostic evidence pointing back at elicitation process quality rather than purely at "requirements instability" as an inherent property of the project.
- **Validation findings post-baseline**: A stakeholder walkthrough or scenario analysis (per Requirements Validation with Stakeholders) conducted after initial baseline surfaces a gap — legitimate, valuable volatility reflecting the validation process working as intended, though ideally minimized by validating thoroughly and early rather than relying on change management to catch validation gaps after the fact.
- **External/environmental change**: Regulatory updates, changes to interfacing systems outside the project's control, or changes to the operational environment (a robot's deployment site changes, altering the applicable environmental envelope) — volatility with a root cause entirely external to the requirements process itself.
- **Design or implementation infeasibility discoveries**: A requirement, though well-formed and validated, proves technically infeasible or prohibitively costly during design or implementation (connecting to the Feasible quality attribute from Requirements-Phase Verification Activities) — triggering a change not because the requirement was wrong, but because it cannot be satisfied as originally specified within project constraints.
- **Scope-driven stakeholder-initiated change**: A stakeholder requests new or modified functionality based on evolving business need, independent of any defect in the original requirements process — the volatility category most directly associated with the "requirements creep" failure pattern flagged under Requirements Elicitation and Specification Quality when it occurs without disciplined change control.

### The Formal Change Control Process

Mature requirements change management operates through a defined, auditable workflow — the specific named process varies by standard (Engineering Change Proposal, Problem Report/Change Request, Configuration Change Board process) but the structural pattern is consistent:

```mermaid
flowchart TD
    A["Change Request Submitted"] --> B["Impact Analysis"]
    B --> C{"Change Control Board<br/>Review"}
    C -->|Approved| D["Requirement Updated<br/>(new version)"]
    C -->|Rejected| E["Change Request Closed<br/>(no action)"]
    C -->|Deferred| F["Logged for Future Baseline"]
    D --> G["Downstream Impact Remediation<br/>(traceability, tests, design, validation)"]
    G --> H["New Baseline Established"]
```

**Change Request submission**: A formal, identified record of the proposed change, its rationale, and its originating source (stakeholder request, validation finding, infeasibility discovery, external change) — the rationale capture is directly connected to the "necessary" and "traceable" quality attributes from Requirements-Phase Verification Activities, ensuring every requirement (including subsequently modified ones) retains a documented justification.

**Impact analysis**: Structurally identical in method to the change impact analysis covered under Maintenance-Phase and Regression V&V, applied here at the requirements level rather than the post-deployment maintenance level — identifying which downstream artifacts (design, code, test cases, traceability links, prior validation evidence) are affected by the proposed change, using the traceability matrix as the primary analytical tool. A change to a requirement with extensive downstream traceability links (many derived design elements, code modules, and test cases) carries proportionally higher impact-analysis and remediation cost than a change to an isolated, lightly-traced requirement — this asymmetry is itself useful information for the Change Control Board's approval decision.

**Change Control Board (CCB) review**: A defined authority (varying in formality from a single technical lead's sign-off on low-criticality projects to a formal multi-stakeholder board with documented voting/approval criteria on regulated programs) evaluates the change request against its impact analysis and either approves, rejects, or defers it — the existence of a defined approval authority is what distinguishes controlled change management from the informal "hallway conversation" volatility pattern flagged as a failure mode under Requirements Elicitation and Specification Quality.

**Downstream remediation**: Following approval, every artifact identified in the impact analysis must be updated — the traceability matrix, affected test cases (potentially requiring re-derivation per Requirements-Based Test Case Derivation), affected design elements, and, where the change is substantive enough to affect stakeholder-facing behavior, re-validation with stakeholders per Requirements Validation with Stakeholders — before the change is considered complete and a new baseline established.

### Requirements Volatility Metrics

Volatility is frequently tracked quantitatively to support both project risk assessment and, at an organizational level, process improvement (directly connecting to the CMMI quantitative process management concepts introduced under Capability Maturity Models and V&V Process Assessment):

$$\text{Volatility Rate} = \frac{\text{Number of Requirements Changed, Added, or Removed in Period}}{\text{Total Requirements Count}}$$

**Key Points**

- **Trend analysis over project phases**: A healthy pattern typically shows volatility concentrated early (during initial elicitation/validation refinement) and declining as the project proceeds toward design and implementation; sustained high volatility late in a project (during or after detailed design) is a stronger risk signal than equivalent volatility during early requirements review, since late-phase changes carry disproportionately higher downstream remediation cost, consistent with the cost-of-defect-discovery-delay principle from Waterfall Lifecycle V&V Activities.
- **Volatility concentration analysis**: Tracking which specific requirements or requirement categories are disproportionately subject to change frequently reveals a specific underlying cause (a stakeholder population under-engaged during elicitation, a technically immature subsystem, an externally-driven regulatory area still evolving) more actionable than an aggregate volatility percentage alone.
- **Volatility as a leading indicator, not merely a lagging metric**: A rising volatility trend detected early can trigger a proactive response (additional stakeholder validation sessions, a dedicated risk-reduction spike per the Spiral model's risk-driven prototyping) before the volatility's downstream cost is fully realized, rather than being used only retrospectively to explain schedule or budget variance after the fact.

### Baselines and Versioning

A **baseline** is a formally identified, frozen snapshot of the requirement set (or a defined subset) at a specific point, against which subsequent changes are tracked and impact-analyzed — the requirements-engineering analog of the configuration management baseline concept referenced under Maintenance-Phase and Regression V&V and Requirements Traceability Matrices. Baselines serve several distinct purposes relevant to this chapter's techniques:

- **A stable reference for traceability**: Traceability links (per Requirements Traceability Matrices) are meaningful only against a specific, identified requirement version — an RTM that does not reference baseline/version identifiers cannot distinguish "this test verifies the current requirement" from "this test verified a now-superseded prior version of the requirement," a distinction that matters considerably during audit or certification review.
- **A defined point for validation sign-off**: Formal validation reviews (per Requirements Validation with Stakeholders) are typically conducted against, and sign off on, a specific baseline — subsequent changes to that baseline, however individually well-justified, technically invalidate the prior validation sign-off for the changed requirements specifically, which is why change control impact analysis must explicitly flag when a change is substantive enough to require re-validation rather than only downstream technical remediation.
- **A rollback/comparison reference**: When a later change proves problematic, a well-maintained baseline history allows precise comparison against the prior known-good state — a capability that depends entirely on baselines having been rigorously version-controlled rather than informally overwritten.

### Managing Volatility in Different Lifecycle Models

Consistent with this curriculum's earlier lifecycle coverage, the *acceptability* and *management approach* for requirements volatility differs structurally by model:

- **Waterfall/V-Model**: Volatility after baseline is treated as an exception requiring formal change control, since the model's fundamental structure assumes a stable baseline drives all downstream sequential work — frequent post-baseline change is treated as a project risk signal in this model specifically.
- **Spiral**: Volatility is expected and structurally accommodated — each spiral cycle's Quadrant 1 (Objectives/Constraints, per Spiral and Incremental Lifecycle Models) explicitly re-examines requirements in light of the prior cycle's risk-resolution findings, meaning change is a designed-in feature of the process rather than an exception to be minimized.
- **Agile/Iterative**: Volatility is embraced by design at the story/backlog level (per Agile and Iterative Development V&V Integration) but still requires disciplined tracking at any layer where formal certification evidence or cross-team commitments depend on a stable baseline — this is precisely why scaled Agile frameworks in regulated contexts introduce a coarser-grained, more Waterfall-like change control cadence layered above fine-grained sprint-level flexibility, as discussed in that item.

### Example: Change Request Impact Analysis and Disposition

**Scenario**: Following initial baseline and validation sign-off, a Change Request is submitted proposing to increase a warehouse robot's maximum autonomous travel speed from 1.2 m/s to 1.8 m/s, based on a stakeholder-identified throughput need.

**Impact analysis findings** (using the requirements traceability matrix as the primary analytical tool):

- Directly affects REQ-201 (max travel speed) and, via traceability, its associated design element (motion control speed limiter), code module, and 4 existing test cases.
- Traceability reveals a *dependent* requirement, REQ-305 ("stopping distance shall not exceed 0.5m under emergency stop"), whose satisfying design was engineered and verified specifically against the 1.2 m/s speed assumption — a dependency not obvious from REQ-201's text alone, surfaced only because the traceability matrix's design-element linkage revealed both requirements trace to related physical braking-system design parameters.
- This dependency escalates the change's impact category from "isolated parameter update" to "cross-requirement re-verification required" — the stopping-distance requirement's prior verification evidence no longer applies at the new speed and must be re-derived and re-tested (per Requirements-Based Test Case Derivation) before the change can be approved as safe, not merely as functionally desirable.

**Change Control Board disposition**: Approved contingent on stopping-distance re-verification at the new speed; the change is not finalized (new baseline not established) until re-verification evidence confirms REQ-305 remains satisfied at 1.8 m/s, or REQ-305's own threshold is separately revisited through its own change request if the original 0.5m target proves infeasible at the higher speed — illustrating how disciplined impact analysis, grounded in accurate traceability, catches a safety-relevant cross-requirement dependency that a less rigorous change process (approving REQ-201's change in isolation) would have missed entirely.

### Related Topics

- Requirements Traceability Matrices
- Maintenance-Phase and Regression V&V — Change Impact Analysis
- Requirements Validation with Stakeholders
- Configuration Management and Baseline Control
- Spiral and Incremental Lifecycle Models — Risk-Driven Requirements Refinement
- Capability Maturity Models and V&V Process Assessment — Quantitative Volatility Tracking
- Agile and Iterative Development V&V Integration — Backlog-Driven Requirements Evolution