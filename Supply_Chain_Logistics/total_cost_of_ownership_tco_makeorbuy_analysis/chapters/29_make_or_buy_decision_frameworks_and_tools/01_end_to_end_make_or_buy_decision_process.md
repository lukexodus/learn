## End to End Make or Buy Decision Process


### Definition and Scope

The end-to-end make-or-buy decision process is the complete organizational workflow that carries a sourcing question from initial identification through final decision, implementation, and post-decision governance. Where the preceding chapter examined each individual risk category and the mechanics of risk-adjusted comparison in isolation, this topic assembles those components — alongside the non-risk decision inputs (strategic fit, core competency assessment, capacity, cost) — into a single sequential process that an organization actually executes when facing a sourcing decision.

This process is best understood as a **decision pipeline with defined stage gates**, rather than a single analytical calculation. Each stage produces a specific output required by the next stage, and the process is designed so that low-value sourcing decisions can exit early with lightweight analysis, while high-value or high-risk decisions proceed through the full analytical depth developed throughout the risk assessment chapter.

### The Full Process Architecture

```mermaid
flowchart TD
    A[Stage 1: Trigger and Scoping] --> B[Stage 2: Strategic and Core Competency Screen]
    B --> C{Strategic Fit Assessment}
    C -->|Core/Strategic| D[Stage 3a: Make-Biased Analysis Path]
    C -->|Non-Core/Commodity| E[Stage 3b: Buy-Biased Analysis Path]
    D --> F[Stage 4: Nominal TCO Calculation]
    E --> F
    F --> G[Stage 5: Risk Identification Across Categories]
    G --> H[Stage 6: Risk Scoring and Heat Map]
    H --> I[Stage 7: Risk Adjusted TCO Comparison]
    I --> J[Stage 8: Mitigation and Contingency Planning]
    J --> K[Stage 9: Decision and Approval]
    K --> L[Stage 10: Implementation and Transition]
    L --> M[Stage 11: Post Decision Governance and Re Evaluation]
```

Each stage is examined in sequence below, with explicit reference to where previously developed frameworks slot into the overall pipeline.

### Stage 1: Trigger and Scoping

**Key Points**

- Make-or-buy questions arise from heterogeneous triggers, and the trigger type often signals the urgency and scope of analysis required.

Common triggers include: a new product or capability requirement with no existing sourcing arrangement, an existing supplier relationship approaching contract renewal, a cost-reduction initiative prompting review of currently in-house functions, a capacity constraint prompting evaluation of external supplementation, or a risk event (as discussed throughout the prior chapter) forcing an unplanned re-evaluation.

The scoping output of this stage defines: the specific function, component, or capability under evaluation; the decision timeline (routine versus urgent); and an initial materiality estimate (dollar value, strategic importance) used to determine how much analytical rigor the subsequent stages warrant.

### Stage 2: Strategic and Core Competency Screen

**Key Points**

- This stage answers a threshold question that determines *how* the subsequent analysis is framed, not merely *whether* to proceed: is this activity a source of competitive differentiation, or a commodity input?

This screen typically evaluates the candidate function against criteria such as:

| Criterion | Make-Favoring Signal | Buy-Favoring Signal |
| --- | --- | --- |
| Competitive differentiation | Activity is a primary source of the organization's competitive advantage | Activity is undifferentiated relative to competitors |
| Strategic control need | Organization requires tight control over quality, IP, or roadmap | Standardized external solutions are broadly adequate |
| Market maturity | No mature external supplier market exists for this capability | A competitive, mature supplier market exists |
| Internal capability fit | Organization has or can reasonably build required expertise | Capability requires specialized expertise outside organizational focus |

This screen connects directly to the **IP leakage risk tiering** developed earlier: activities identified here as core-differentiating map to Tier 1 IP sensitivity, which should carry forward as a flag into the risk identification stage regardless of how favorably a pure cost comparison might otherwise present the "buy" option.

### Stage 3: Analysis Path Branching

The outcome of Stage 2 determines which analytical posture the subsequent stages adopt, though both paths converge back into the same TCO and risk framework:

- **Make-biased path (Stage 3a)**: applied when the strategic screen favors internal control. Analysis here places heavier emphasis on **internal execution and capacity risk** (from the risk chapter) to honestly test whether the organization's presumed strategic preference for "make" is actually executable, rather than allowing strategic preference to substitute for capability assessment.
- **Buy-biased path (Stage 3b)**: applied when the strategic screen favors external sourcing. Analysis here places heavier emphasis on **vendor lock-in, IP leakage, and regulatory/data risk categories**, since these are the risk categories most likely to erode the apparent efficiency advantage of outsourcing a non-core function.

[Inference: this branching is a structural simplification for process design purposes; in practice, both risk categories are typically evaluated to some degree regardless of which path is initially favored, since the strategic screen is a starting hypothesis rather than a final determination.]

### Stage 4: Nominal TCO Calculation

This stage produces the baseline $TCO_{nominal}$ figure for each viable sourcing alternative, established as the foundational input to the risk-adjusted comparison formula developed previously:

$$TCO_{adjusted} = TCO_{nominal} + \sum_{i=1}^{n} R_i$$

Nominal TCO calculation at this stage should capture the full direct cost picture for each alternative — acquisition/contract cost, implementation and integration cost, ongoing operating cost, and any known transition costs — using standard Total Cost of Ownership methodology independent of risk adjustment, which is deliberately deferred to later stages so that decision-makers can see both the pre-risk and post-risk comparison explicitly.

### Stage 5: Risk Identification Across Categories

**Key Points**

- This stage systematically works through each risk category to determine materiality for the specific sourcing decision at hand, rather than assuming uniform relevance across every decision.

Using the categories developed throughout the risk assessment chapter as a structured checklist:

1. Intellectual Property Leakage and Competitor Creation Risk
2. Vendor Lock-In and Dependency Risk
3. Regulatory and Compliance Risk
4. Data Privacy and Information Security Risk
5. Reputation and ESG Risk
6. Technology Obsolescence Risk
7. Internal Execution and Capacity Risk (for "make" alternatives, or residual internal oversight capacity for "buy" alternatives)

For each category, this stage determines: whether the risk is materially applicable to this specific decision (not every category applies with equal force to every sourcing decision, as noted in the risk-adjusted comparison methodology), and if applicable, produces the initial likelihood and impact estimates that feed both risk scoring and the probability-weighted cost terms ($EIEC$, $SCE$, $ECLC$, $EDIC$, $ERIC$, $EOC$, $EESC$) established in each category's respective section.

### Stage 6: Risk Scoring and Heat Map

This stage applies the composite scoring methodology developed previously, converting the individual likelihood/impact estimates from Stage 5 into a comparable composite risk score and heat map visualization for each sourcing alternative:

$$RS_{total} = \sum_{i=1}^{n} w_i \times RS_i$$

The output of this stage is a documented, visual risk comparison across alternatives, using organization-specific category weights ($w_i$) calibrated to the strategic screen outcome from Stage 2 — for example, a decision that screened as core/strategic in Stage 2 would reasonably weight IP leakage risk more heavily in this stage's weighting scheme.

### Stage 7: Risk-Adjusted TCO Comparison

This stage combines the nominal TCO from Stage 4 with the applicable probability-weighted risk cost terms identified in Stage 5, producing the full risk-adjusted comparison developed in the prior topic, including the accompanying sensitivity analysis across plausible probability ranges to test whether the resulting recommendation is robust to estimation uncertainty in the underlying risk inputs.

### Stage 8: Mitigation and Contingency Planning

**Key Points**

- This stage is not merely documentation of the preceding analysis; it can materially change the outcome of Stage 7 by reducing the $R_i$ terms through planned mitigation, requiring the risk-adjusted comparison to be recalculated with mitigation-adjusted probabilities.

Applying the four canonical response strategies (avoid, reduce, transfer, accept) established previously, this stage designs the specific mitigation controls and contingency plans for each material risk identified in Stage 5, and evaluates candidate mitigations using the net mitigation benefit formula:

$$NMB = (RS_{before} - RS_{after}) \times V_{risk\_unit} - C_{mitigation}$$

Critically, once mitigation investments are selected, the risk-adjusted TCO comparison from Stage 7 should be recalculated using **post-mitigation** probability estimates rather than the raw, unmitigated probabilities, since the final decision should reflect the risk profile the organization will actually operate under, not the unmitigated baseline risk.

### Stage 9: Decision and Approval

**Key Points**

- This stage formalizes the decision through an appropriate governance mechanism, with approval authority scaled to the materiality and risk tier established earlier in the process.

The decision package assembled for approval synthesizes the outputs of every prior stage: the strategic screen result, the nominal and risk-adjusted TCO comparison, the risk heat map, the sensitivity analysis, and the mitigation/contingency plan. Per the tail-risk override principle established in risk scoring, this stage explicitly surfaces any individual Tier 1 catastrophic-impact risk regardless of how favorably the aggregate comparison resolves, requiring documented justification if the decision proceeds despite such a flag.

Approval thresholds typically scale with the materiality estimate established in Stage 1 — routine, low-risk decisions may be approved at a procurement or functional management level, while high-value or high-risk decisions (as flagged by the Stage 6 heat map) escalate to executive or board-level review, consistent with the escalation threshold governance practice established in the risk scoring topic.

### Stage 10: Implementation and Transition

This stage executes the approved decision, incorporating the exit and continuity planning established previously — including formal contract negotiation (embedding the exit provisions, transition assistance obligations, and data portability terms discussed under business continuity and exit planning), and, where the decision involves replacing an existing supplier or internal function, a managed transition following the operational execution steps developed in that topic (transition period, parallel operation where feasible, cutover, closeout).

### Stage 11: Post-Decision Governance and Re-Evaluation

**Key Points**

- The process does not terminate at implementation; it feeds into the ongoing governance cadence established across multiple topics in the risk assessment chapter.

This final stage connects the completed decision back into the organization's standing governance rhythm:

- **Periodic risk re-scoring** — re-applying Stage 5 and Stage 6 at defined intervals or contract renewal points, consistent with the periodic re-scoring cadence established in risk scoring governance, since risk profiles evolve over the relationship lifecycle as documented across vendor lock-in, technology obsolescence, and reputation/ESG risk specifically.
- **Mitigation effectiveness review** — assessing whether implemented mitigations from Stage 8 are achieving their intended risk reduction, consistent with the mitigation effectiveness review practice established previously.
- **Continuity readiness re-assessment** — periodically recalculating the continuity readiness gap ($CRG$) established in business continuity planning, since achievable recovery timelines can shift as a relationship deepens.
- **Feedback into future decisions** — capturing actual outcomes (realized costs, materialized risks, mitigation effectiveness) as inputs to calibrate probability and impact estimates for future make-or-buy decisions, directly addressing the reference-class forecasting principle established under internal execution risk mitigation, which depends on accurate historical track record data to counteract optimism bias in future estimates.

### Process Scaling by Decision Materiality

**Key Points**

- Not every sourcing decision warrants the full eleven-stage process at full depth; applying maximum rigor to low-materiality decisions is itself a form of the resource misallocation failure pattern identified in risk mitigation.

| Materiality Tier | Process Depth | Typical Approval Level |
| --- | --- | --- |
| High (strategic, high-value, or Tier 1 risk flagged) | Full eleven-stage process with quantitative risk-adjusted TCO and sensitivity analysis | Executive or board-level |
| Medium | Abbreviated process — qualitative risk scoring in place of full quantitative modeling, streamlined mitigation planning | Senior functional management |
| Low (routine, low-value, low-risk-tier) | Lightweight screen — Stage 1, 2, and simplified Stage 4 only, with risk categories reviewed as a checklist rather than individually modeled | Standard procurement approval |

[Inference: the specific materiality thresholds separating these tiers are organization-specific and depend on the buyer's scale, risk tolerance, and industry context; there is no universal dollar or risk-score threshold applicable across all organizations.]

### Common Failure Patterns in Process Execution

1. **Skipping the strategic screen** — proceeding directly to cost comparison without first establishing whether the activity is core/differentiating, resulting in commodity-style analysis being applied to a strategically sensitive decision (or vice versa).
2. **Treating risk assessment as a compliance formality** — completing Stages 5 through 8 as documentation exercises after the decision has effectively already been made informally, rather than allowing the analysis to genuinely inform the outcome.
3. **Disconnected stage ownership** — different stages owned by disconnected functional groups (procurement, legal, technical, risk/compliance) without a single accountable process owner ensuring outputs actually flow from one stage to the next.
4. **No feedback loop to Stage 11** — treating implementation (Stage 10) as the process endpoint, neglecting the post-decision governance stage that connects this decision's actual outcomes back into the organization's risk estimation capability for future decisions.
5. **Uniform process depth regardless of materiality** — applying full eleven-stage rigor to routine, low-materiality decisions, consuming organizational bandwidth that would be better allocated to genuinely high-risk or high-value decisions.

### Behavioral and Contractual Caveats

The end-to-end process provides structure and discipline to make-or-buy decision-making, but process compliance alone does not guarantee decision quality; the process is only as reliable as the honesty and rigor of the estimates produced at each stage, particularly the probability and impact assessments feeding Stages 5 through 7. [Unverified: the actual decision-quality improvement attributable to following a structured end-to-end process, relative to less formal decision-making approaches, depends on organizational execution discipline and is not independently guaranteed by the existence of the process itself.] Organizations should therefore treat this process as a framework for structuring judgment and ensuring completeness of consideration, rather than as a mechanical procedure that produces correct decisions independent of the quality of judgment applied at each stage.

**Related Topics**

- Strategic Core Competency Assessment Frameworks
- Risk Adjusted Make or Buy Comparison
- Risk Scoring and Heat Maps
- Risk Mitigation and Contingency Strategies
- Business Continuity and Exit Planning
- Approval Governance and Escalation Threshold Design
- Reference Class Forecasting for Future Decision Calibration
- Internal Execution and Capacity Risk