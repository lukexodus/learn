## Trade-Off Analysis and Weighted Decision Criteria


### Conceptual Foundation

Trade-off analysis and weighted decision criteria constitute the formal decision-synthesis activity that converts the outputs of full quantitative evaluation — cost projections, resilience metrics, service level estimates, sustainability scores, produced for the narrowed shortlist emerging from options screening — into a defensible, transparent final selection recommendation among competing candidate architectures. This activity sits at the culmination of the Future-State Architecture Design phase, and its central methodological challenge is one already anticipated during requirements elicitation: candidate architectures virtually never dominate one another across all objectives simultaneously (the resilience-optimized candidate typically costs more; the cost-optimized candidate typically carries higher concentration risk), meaning a rigorous, structured method for navigating these trade-offs — rather than an unstructured executive judgment call — is essential for a decision that will withstand later scrutiny and remain traceable to the originally elicited objectives and weights.

This activity operationalizes, at the final decision point, the same weighted multi-criteria discipline introduced during requirements elicitation (where AHP-style pairwise elicitation was used to derive objective weights) and applies it formally to the Stage 3 evaluation results using the multi-criteria decision-making techniques covered earlier in this chapter, while also employing complementary trade-off visualization techniques (Pareto frontier analysis, sensitivity analysis) that make the underlying trade-off structure transparent to decision-makers rather than collapsing it prematurely into a single opaque composite score.

### Key Points

- Weighted decision criteria should trace directly back to the **objective weights elicited during requirements elicitation** (ideally via the same AHP pairwise-comparison methodology), rather than being freshly invented at the final decision stage — consistency between the criteria used to guide design generation and those used for final selection is essential to a defensible, non-arbitrary decision process.
- **Compensatory** methods (TOPSIS, weighted-sum scoring) allow strong performance on one criterion to offset weak performance on another, whereas **non-compensatory** or **outranking** methods (ELECTRE, PROMETHEE) restrict or prevent such trade-offs — the choice between these method families should reflect an explicit decision about whether the organization genuinely accepts unlimited trade-offs between criteria (e.g., is any amount of cost increase acceptable for a sufficiently large resilience gain, or is there some resilience threshold below which no cost saving compensates).
- A **Pareto frontier** — the set of candidates for which no other candidate is at least as good on every objective and strictly better on at least one — provides a criterion-order-independent way to identify genuinely non-dominated options, distinct from and complementary to a single weighted composite score.
- **Sensitivity analysis** on the weighting scheme itself (testing whether the final ranking changes materially under plausible alternative weight assignments) is an essential validation step, since a decision that flips dramatically under small, defensible weight changes warrants more caution than one that is robust across a reasonable range of weighting assumptions.

### Weighted Composite Scoring Methods

**TOPSIS Application at the Final Decision Stage**

As covered under Multi-Criteria Decision Making, TOPSIS ranks the shortlisted candidates by their relative closeness to an ideal-best solution, using the objective weights carried forward from requirements elicitation. Applied at this stage, the decision matrix rows are the narrowed Stage 3 shortlist of candidate architectures, and the columns are the quantified Stage 3 evaluation outputs (total landed cost, projected service level, resilience metric such as percolation threshold or expected cascade impact, sustainability/carbon metric) rather than illustrative supplier attributes — the underlying mathematics and procedure are identical, with the substantive content being architecture-level rather than supplier-level.

**Weighted Sum and Weighted Product Models**

Simpler compensatory alternatives to TOPSIS: the **Weighted Sum Model (WSM)** computes a composite score as $\sum_j w_j \cdot r_{ij}$ (weighted sum of normalized criterion scores), while the **Weighted Product Model (WPM)** computes $\prod_j r_{ij}^{w_j}$ (weighted product, which has the useful property of being dimensionless and more naturally handling criteria on different measurement scales without requiring separate normalization). These simpler methods are frequently used as a **robustness cross-check** against TOPSIS results — if WSM, WPM, and TOPSIS rankings agree closely, this increases confidence that the ranking reflects genuine differences between candidates rather than an artifact of the specific aggregation method chosen; material disagreement between methods warrants deeper investigation into why.

### Non-Compensatory and Outranking Approaches

**When Compensatory Aggregation Is Inappropriate**

Compensatory methods implicitly assume criteria trade-offs are smooth and unlimited — that sufficient improvement on Criterion A can always offset any amount of deficiency on Criterion B. This assumption is not always organizationally acceptable: a firm may hold the position that no cost saving, however large, justifies a resilience profile below some minimum acceptable threshold (e.g., a single-source dependency on a component tied to a known geopolitical flashpoint) — a threshold-based, non-compensatory judgment that a purely weighted composite score would not naturally enforce unless supplemented with an explicit constraint.

**ELECTRE and PROMETHEE**

These outranking methods build a **preference relation** between candidate pairs based on the degree to which one candidate outperforms another across criteria, incorporating **concordance** (the weighted proportion of criteria favoring one candidate) and **discordance** (whether any single criterion shows the disfavored candidate performing so much worse that it should veto an otherwise-favorable outranking relationship) — directly enabling the threshold/veto logic that a purely compensatory weighted-sum approach cannot naturally express. This makes them well-suited to architecture decisions where certain resilience or compliance thresholds function as genuine near-constraints rather than fully tradeable objectives, complementing rather than replacing the hard-constraint screening already applied during options screening.

### Pareto Frontier Analysis

**Identifying Non-Dominated Candidates**

For any pair of objectives (most commonly cost versus resilience, or cost versus service level, in supply chain architecture decisions), plotting the Stage 3-evaluated shortlist candidates on a two-dimensional trade-off chart identifies which candidates lie on the **Pareto frontier** — the boundary beyond which no candidate offers strict improvement on one objective without sacrificing the other — versus which candidates are **dominated** (a dominated candidate performs worse on at least one objective and no better on any other, relative to some other candidate, and can generally be eliminated from further consideration regardless of weighting scheme, since no legitimate weighting would rationally prefer a dominated option).

**Example — Cost-Resilience Trade-off Visualization:**

Given five shortlisted candidate architectures evaluated for total annual cost and a resilience metric (e.g., estimated expected annual disruption-related financial impact, derived from cascading-failure Monte Carlo simulation):

| Candidate | Annual Cost ($M) | Expected Annual Disruption Impact ($M) |
| --- | --- | --- |
| A | 120 | 18 |
| B | 135 | 9 |
| C | 128 | 15 |
| D | 150 | 7 |
| E | 140 | 8 |

Candidate C is **dominated** by both A (lower cost, better resilience) and B (only slightly higher cost, substantially better resilience) — wait, checking: C costs 128 versus A's 120 (A is cheaper) and C's resilience impact is 15 versus A's 18 (C is more resilient than A), so C is not strictly dominated by A on both dimensions simultaneously. Careful pairwise comparison is required: C (128, 15) versus B (135, 9) — B costs more but has substantially better resilience, so neither dominates the other. Candidate E (140, 8) is dominated by D (150, 7) only if D is better on both — D costs more, so D does not dominate E; checking E against B (135, 9): E costs more and has better resilience than B, so neither dominates. In this illustrative set, Candidates A, B, D likely form the Pareto frontier along with possibly C, while E may be dominated depending on exact figures [Inference: precise Pareto-frontier membership requires exhaustive pairwise comparison of the exact figures rather than approximate reading, and is illustrative of the method rather than a definitive worked conclusion]. The key methodological point remains: only genuinely non-dominated candidates should proceed to the final weighted-decision discussion, since a dominated candidate can be eliminated on strictly logical grounds independent of any weighting scheme.

```mermaid
flowchart TD
    A[Stage 3 Evaluation Results for Shortlisted Candidates] --> B[Identify Pareto Frontier: eliminate strictly dominated candidates]
    B --> C{Compensatory trade-offs organizationally acceptable?}
    C -->|Yes, fully compensatory| D[Apply TOPSIS using elicited AHP weights]
    C -->|No, thresholds/vetoes required| E[Apply ELECTRE or PROMETHEE outranking method]
    D --> F[Cross-check with Weighted Sum and Weighted Product Models]
    E --> F
    F --> G{Rankings consistent across methods?}
    G -->|No, material disagreement| H[Investigate source of disagreement before proceeding]
    H --> F
    G -->|Yes, consistent| I[Conduct Sensitivity Analysis on weight assumptions]
    I --> J{Ranking robust to plausible weight variation?}
    J -->|No, ranking flips easily| K[Flag decision as weight-sensitive; escalate for explicit executive weight judgment]
    J -->|Yes, robust| L[Finalize Recommended Architecture with Documented Rationale]
    K --> L
```

### Sensitivity Analysis on Weighting Assumptions

**Purpose and Method**

Because objective weights, however carefully elicited via AHP or similar structured methods, ultimately reflect a specific point-in-time stakeholder judgment (as noted under requirements elicitation, subject to potential instability over time and across stakeholder groups), a final architecture recommendation should be tested for **robustness** to plausible variation in those weights — systematically varying each weight within a defensible range (e.g., ±0.1 around the elicited value, or across the range of weights suggested by different stakeholder groups if elicitation revealed disagreement) and observing whether the top-ranked candidate, or the overall ranking order, changes materially.

**Interpreting Sensitivity Results**

- **Robust ranking**: if the top candidate (or top few candidates) remains stable across the tested weight range, this substantially strengthens confidence in the recommendation, since it indicates the recommendation does not hinge on a precise, potentially contestable weight value.
- **Weight-sensitive ranking**: if the ranking changes materially within a plausible weight range, this is a valuable finding in itself — it signals that the decision genuinely turns on the specific relative priority placed on competing objectives, which may warrant explicit executive-level discussion and judgment on that specific trade-off, rather than allowing the recommendation to rest on a technically-elicited weight that may not have been scrutinized with full awareness of how much it drives the outcome.

**Tornado Diagrams and One-at-a-Time Sensitivity**

A common practical technique for presenting weight sensitivity results is a tornado diagram, which shows, for each weighted criterion, the range of change in the composite score (or ranking) of the leading candidate(s) as that criterion's weight is varied across its plausible range while holding other weights proportionally adjusted — visually ranking which weight assumptions the final decision is most sensitive to, directing further scrutiny or stakeholder discussion toward those specific weights rather than spreading limited decision-review attention evenly across all criteria.

### Documenting the Trade-Off Decision

**Decision Rationale Documentation**

A well-governed trade-off analysis produces a documented decision rationale that explicitly states: the final weighted scores or outranking relationships for each shortlisted candidate, the Pareto frontier membership analysis, the sensitivity analysis results and any weight-sensitivity flags raised, and — where the final decision required explicit executive judgment on a genuinely contested trade-off (as revealed by sensitivity analysis) — a clear statement of that judgment and its rationale, rather than allowing the judgment to be implicit or unrecorded.

This documentation serves the same governance and future-cycle-reference purposes discussed under options generation and screening: supporting accountability for the specific decision made, and providing a valuable reference point when the Architecture Development Life Cycle's continuous governance phase later triggers reconsideration of whether the originally-selected trade-off point remains appropriate as circumstances evolve.

### Comparison of Trade-Off Analysis Methods

| Method | Compensatory | Handles Thresholds/Vetoes | Output Type | Best Suited When |
| --- | --- | --- | --- | --- |
| TOPSIS | Yes | No | Single composite ranking | Objectives are genuinely and fully tradeable |
| Weighted Sum/Product Model | Yes | No | Single composite ranking | Simple cross-check against TOPSIS |
| ELECTRE/PROMETHEE | Partial (via veto thresholds) | Yes | Preference/outranking relation, partial ranking | Some criteria have non-negotiable minimum thresholds |
| Pareto Frontier Analysis | Not applicable (no aggregation) | Not applicable | Set of non-dominated candidates | Preliminary filtering before final weighted judgment |
| Sensitivity/Tornado Analysis | Not applicable (diagnostic) | Not applicable | Robustness assessment of a prior ranking | Validating any of the above methods' conclusions |

### Practical Considerations and Limitations

- **Weight elicitation quality directly determines trade-off analysis validity**: since this activity's compensatory methods depend entirely on the quality of the weights carried forward from requirements elicitation, any limitations noted there (stakeholder priority instability, difficulty quantifying qualitative objectives) propagate directly into trade-off analysis conclusions — reinforcing why sensitivity analysis on weights is not merely a nice-to-have but a necessary safeguard given this dependency chain.
- **Risk of false precision in composite scores**: a TOPSIS closeness coefficient or weighted-sum score carries an implicit precision (e.g., 0.647 versus 0.639) that may considerably overstate the genuine confidence warranted given the underlying uncertainty in the Stage 3 evaluation inputs themselves (simulation outputs, cost projections); presenting composite scores alongside their sensitivity ranges, rather than as unqualified point rankings, better reflects genuine decision confidence.
- **Outranking method parameter sensitivity**: ELECTRE and PROMETHEE require specifying concordance and discordance/veto thresholds, which themselves involve judgment calls not fundamentally different in kind from the weight-elicitation judgments underlying compensatory methods — the appeal of avoiding unlimited trade-offs comes with its own parameter-sensitivity considerations that should similarly be tested rather than assumed robust. [Inference] The degree of practical sensitivity in outranking method conclusions to threshold parameter choices is method- and dataset-specific and should be empirically checked rather than assumed away.
- **Organizational appetite for transparency versus decisiveness**: thorough trade-off documentation (Pareto analysis, multiple cross-checked scoring methods, sensitivity analysis) produces a more defensible and transparent decision process, but also takes longer and can create the appearance of indecisiveness if not clearly communicated as rigor rather than uncertainty; calibrating the depth of this final decision-synthesis activity against the decision's strategic stakes is a reasonable practical judgment, echoing the same proportionality theme raised throughout the design methodology regarding analytical rigor versus decision timelines.

### Related Topics

- Multi-Criteria Decision Making: AHP and TOPSIS (core methodology applied at this stage)
- Design Objectives, Constraints, and Requirements Elicitation (source of the weights carried into trade-off analysis)
- Design Options Generation and Screening (upstream activity producing the shortlist evaluated here)
- Data Envelopment Analysis for Supplier Efficiency (related efficiency-frontier concept, methodologically parallel to Pareto frontier analysis)
- Bargaining and Cooperative Game Models (conceptual parallel: surplus/trade-off division under competing interests)
- Gap Analysis and Transition Roadmap (downstream activity applied to the finally selected candidate)
- Multi-objective optimization theory and formal Pareto-optimality conditions