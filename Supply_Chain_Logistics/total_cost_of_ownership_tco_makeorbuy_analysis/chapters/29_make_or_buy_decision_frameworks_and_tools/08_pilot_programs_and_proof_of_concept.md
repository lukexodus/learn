## Pilot Programs and Proof of Concept

### Definition and Scope

Pilot programs and proof of concept (PoC) initiatives are structured, limited-scope trial deployments of a sourcing option — either a candidate supplier relationship or an internal capability build — conducted before committing to full-scale implementation. Where the feasibility study addresses whether an option is viable *in principle*, and the risk-adjusted TCO comparison and weighted scoring address which option is preferable *analytically*, a pilot or PoC addresses a distinct question that pure analysis cannot fully resolve: **does this option actually perform as expected when tested against real operational conditions at limited scale, before the organization commits the full resources a complete rollout requires.**

A **proof of concept** typically tests technical or functional viability at minimal scale, often in a controlled or semi-isolated environment, primarily to answer "can this work at all." A **pilot program** typically operates at a larger, more realistic scale within actual operational conditions, primarily to answer "does this work well enough, under real conditions, to justify full commitment." Both serve the same structural purpose within the broader decision framework: converting estimated, judgment-based inputs into observed, evidence-based ones before the point of maximum commitment.

### Position Within the End-to-End Decision Process

**Key Points**

- Pilots and PoCs are not a separate, standalone framework; they are a specific implementation mechanism for the phased-commitment principle established under internal execution risk mitigation, extended to apply equally to "buy" alternatives, not only "make" alternatives.
- Where phased commitment and go/no-go gates were introduced primarily in the context of internal execution risk, pilots and PoCs generalize that same staged de-risking logic to supplier relationships and technology choices more broadly.

```mermaid
flowchart TD
    A[Feasibility Study Confirms Basic Viability] --> B[Business Case Recommends Proceeding]
    B --> C{Full Commitment Warranted Immediately}
    C -->|High Confidence Low Novelty| D[Proceed Directly to Full Implementation]
    C -->|Genuine Uncertainty Remains| E[Design Pilot or Proof of Concept]
    E --> F[Execute Limited Scope Trial]
    F --> G{Results Meet Predefined Success Criteria}
    G -->|Yes| H[Proceed to Full Scale Implementation]
    G -->|No| I[Revise Approach or Terminate Before Full Commitment]
```

This positions the pilot/PoC decision itself as an extension of the Tier assessment established across multiple risk categories: a Tier 1 novel-capability "make" option (per internal execution risk tiering) or a genuinely untested supplier relationship warrants piloting before full commitment, while a Tier 3 established, low-novelty option can reasonably proceed directly to full implementation without this additional staging step.

### When a Pilot or PoC Is Warranted

**Key Points**

- Not every sourcing decision benefits from piloting; the technique carries its own cost and time overhead, and applying it universally regardless of actual uncertainty level is itself a form of the uniform-intensity-regardless-of-tier failure pattern identified elsewhere in this material.

A pilot or PoC is most valuable when specific conditions hold: the sourcing option involves genuine, high-consequence uncertainty that analysis alone cannot resolve (e.g., an unproven integration between systems, a novel internal capability with no organizational track record, a supplier relationship in a market segment with limited public performance history); the cost of a limited-scale trial is substantially lower than the cost of a failed full-scale commitment (asymmetric downside protection); and success or failure can be meaningfully observed within the pilot's limited scope and timeframe (some risks, particularly long-horizon ones like technology obsolescence or accumulated vendor lock-in, cannot be meaningfully tested through a short pilot and require the analytical frameworks established elsewhere instead).

Conversely, a pilot or PoC is generally not warranted for well-established, low-novelty sourcing categories where the relevant uncertainty has already been substantially resolved through the feasibility study and risk-adjusted comparison, since the additional time and cost of piloting would not meaningfully improve decision confidence relative to what disciplined analysis has already provided.

### Designing an Effective Pilot or Proof of Concept

**Step 1: Define Predefined, Measurable Success Criteria**

The single most important design discipline is establishing explicit, quantifiable success criteria *before* the pilot begins, directly analogous to the go/no-go gate criteria established under internal execution risk mitigation. Success criteria should connect to the specific uncertainties the pilot is intended to resolve — for example, if a pilot is testing a candidate supplier's data security practices, success criteria should reference specific, observable security performance indicators rather than a vague overall satisfaction judgment.

**Step 2: Scope the Pilot to Isolate the Genuine Uncertainty**

An effective pilot is scoped narrowly enough to isolate the specific factors genuinely in question, rather than attempting to validate every dimension of the sourcing decision simultaneously. Where multiple risk categories are in question (e.g., both technical integration feasibility and data security practices), the pilot design should specify which uncertainties it is testing and which remain outside its scope, to avoid the false conclusion that a successful pilot has validated dimensions it was never designed to test.

**Step 3: Establish the Decision Rule in Advance**

Consistent with the go/no-go gate discipline established previously, the specific decision that will follow from each possible pilot outcome should be defined before results are observed — full-scale proceed, revise-and-retry, or terminate — rather than determined after the fact, which risks the same optimism-bias-driven rationalization pattern identified under internal execution risk, where advocates for a preferred option interpret ambiguous results favorably.

**Step 4: Extract Estimation Data, Not Just a Go/No-Go Signal**

Beyond the binary success/failure determination, a well-designed pilot should be structured to capture data that improves the accuracy of the broader risk-adjusted comparison — observed execution time versus estimated, observed defect or error rates, observed integration friction — directly feeding the reference-class forecasting discipline established under internal execution risk mitigation and the learning/growth perspective of the balanced scorecard.

```mermaid
flowchart LR
    A[Define Success Criteria] --> B[Scope to Isolate Genuine Uncertainty]
    B --> C[Establish Decision Rule in Advance]
    C --> D[Execute Pilot]
    D --> E[Capture Estimation Data]
    E --> F[Apply Predefined Decision Rule]
    F --> G[Update Risk Adjusted Comparison with Observed Data]
```

### Worked Example: Piloting a Candidate Offshore Development Vendor

Returning to the recurring offshore software development example used throughout this material, suppose the feasibility study and initial risk-adjusted comparison favor the "buy" option, but genuine uncertainty remains about the specific candidate vendor's actual code quality and communication reliability, which the vendor's marketing materials and reference checks cannot fully resolve.

**Pilot Design**

- **Success criteria**: (1) at least 90% of a defined set of pilot deliverables pass internal code review on first submission; (2) average response time to technical queries during the pilot period is under 24 hours; (3) no critical-severity defects introduced into the pilot codebase.
- **Scope**: A single, bounded, non-critical feature module, deliberately isolated from the organization's core production systems, over a defined 8-week period.
- **Decision rule (established in advance)**: All three criteria met → proceed to full engagement; two of three met → extend the pilot by 4 weeks with a corrective action plan from the vendor; fewer than two met → terminate discussions and revert to the "make" alternative or a different vendor candidate.
- **Estimation data captured**: Actual defect rates and response times are recorded regardless of outcome, to calibrate the $P_{shortfall}$-equivalent uncertainty for this specific vendor relationship (or, more precisely here, an analogous vendor-performance-risk parameter) feeding the final risk-adjusted comparison.

**Outcome and Integration**

Suppose the pilot results show 92% first-submission pass rate and an average 18-hour response time, but one critical-severity defect was introduced (failing the third criterion). Per the predefined decision rule, this triggers the "extend with corrective action" path rather than either automatic full proceed or automatic termination — avoiding the common failure pattern of post-hoc rationalization in either direction, since the decision rule was fixed before the ambiguous, mixed result was observed. [Inference: the specific criteria, thresholds, and outcome in this worked example are illustrative of the methodology's structure; actual pilot design and results are decision- and organization-specific.]

### Cost-Benefit Framing for the Pilot Decision Itself

**Key Points**

- Whether to conduct a pilot at all is itself a decision that can be evaluated using a structure analogous to the net mitigation benefit formula established under risk mitigation, since a pilot is fundamentally an uncertainty-reduction investment.

$$NPB = P_{avoided\_failure} \times C_{full\_scale\_failure} - C_{pilot}$$

Where:

- $NPB$ = net pilot benefit
- $P_{avoided\_failure}$ = the estimated reduction in probability of a costly full-scale failure attributable to information gained through piloting (i.e., the pilot's ability to surface a problem before full commitment that would otherwise have gone undetected)
- $C_{full\_scale\_failure}$ = the estimated cost of a full-scale failure that piloting could plausibly have prevented, connecting to the same cost terms ($C_{overrun}$, $C_{fallback}$, $C_{remediation}$) established across the individual risk category formulas
- $C_{pilot}$ = the direct cost and opportunity cost of conducting the pilot itself, including the delay to full-scale value realization that piloting necessarily introduces

A positive $NPB$ supports proceeding with a pilot; a negative $NPB$ (e.g., for a well-established, low-novelty sourcing category where $P_{avoided\_failure}$ is minimal) supports proceeding directly to full implementation without the additional time and cost overhead of a staged trial.

### Common Failure Patterns

1. **Undefined or retroactively defined success criteria** — allowing success criteria to be determined or adjusted after observing pilot results, permitting optimism-bias-driven rationalization of ambiguous or unfavorable outcomes, directly undermining the core discipline the pilot is meant to provide.
2. **Pilot scope too narrow or too broad relative to genuine uncertainty** — designing a pilot that either fails to test the actual dimensions in question (testing technical integration when the real uncertainty is vendor communication reliability) or attempts to validate every dimension simultaneously, diluting the pilot's ability to isolate and resolve the specific uncertainty that motivated it.
3. **Treating a successful pilot as fully resolving all risk categories** — concluding that a successful technical PoC has also validated vendor lock-in risk, regulatory compliance, or long-term technology obsolescence exposure, when the pilot was never designed or scoped to test those dimensions, which remain governed by the analytical frameworks established elsewhere in this material.
4. **Piloting when a pilot cannot meaningfully be conducted** — attempting to pilot risks that are inherently long-horizon or low-frequency (accumulated switching costs, rare catastrophic compliance events), where a short-duration limited-scope trial cannot generate meaningful evidence, and where the risk-adjusted TCO and scenario planning frameworks are the more appropriate tools.
5. **Failing to capture estimation data beyond the go/no-go signal** — treating the pilot purely as a pass/fail gate without extracting the quantitative performance data that could calibrate future risk and cost estimates, forfeiting the reference-class forecasting value a well-instrumented pilot can provide.

### Governance Integration

**Key Points**

- Pilot and PoC use should be explicitly considered as part of Stage 3 of the end-to-end decision process (or as a distinct step immediately following feasibility confirmation), rather than treated as an optional, ad hoc addition left to individual project team discretion.

1. **Mandatory pilot consideration for high-novelty decisions** — requiring explicit documented consideration of whether a pilot or PoC is warranted for any decision classified as high-novelty (per the internal execution risk capability-novelty tiering) or involving a previously untested supplier relationship, even if the ultimate decision is not to pilot.
2. **Predefined success criteria as an approval prerequisite** — requiring that pilot success criteria and the associated decision rule be documented and approved before pilot execution begins, preventing retroactive criteria adjustment.
3. **Estimation data feed into the learning/growth perspective** — formally routing pilot-observed performance data into the same reference-class forecasting data store used to calibrate future risk-adjusted comparisons, connecting directly to the balanced scorecard's learning/growth perspective.
4. **Time-boxing the pilot decision** — establishing a maximum pilot duration and explicit checkpoint dates, preventing an indefinitely extended "pilot" from becoming a substitute for a genuine go/no-go decision.

### Behavioral and Contractual Caveats

Pilots and proof of concepts reduce decision uncertainty by generating observed evidence in place of estimated judgment, but a successful limited-scope trial does not guarantee equivalent performance at full scale, since scale-related factors (increased volume, broader integration surface, sustained rather than short-term performance) may not be fully captured within the pilot's necessarily limited scope and duration. [Unverified: the degree to which pilot-scale performance reliably predicts full-scale outcomes varies by sourcing category and the specific nature of the scale-related factors involved, and a successful pilot should not be treated as a guarantee of equivalent full-scale performance without explicit consideration of what changes at scale.] Pilot and PoC results should therefore be integrated as a valuable but not conclusive input to the broader risk-adjusted comparison and business case, rather than treated as a substitute for the full analytical rigor those frameworks provide for risks the pilot's scope was not designed to test.

**Related Topics**

- Internal Execution and Capacity Risk
- Feasibility Studies and Business Cases
- Risk Adjusted Make or Buy Comparison
- Balanced Scorecard for Sourcing Evaluation
- Scenario Planning for Sourcing Strategy
- Risk Mitigation and Contingency Strategies
- Reference Class Forecasting for Future Decision Calibration
- End to End Make or Buy Decision Process